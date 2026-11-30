// SPDX-License-Identifier: MIT
pragma solidity 0.8.26;

import {Vm} from "forge-std/Vm.sol";
import {Dex, IDexManager} from "@dex/Dex.sol";
import {AetherFeeVault} from "../../src/AetherFeeVault.sol";
import {AetherEscrow} from "../../src/AetherEscrow.sol";
import {AetherLocker} from "../../src/AetherLocker.sol";
import {AetherHook} from "../../src/AetherHook.sol";
import {AetherFactory} from "../../src/AetherFactory.sol";
import {AetherTokenDeployer} from "../../src/AetherTokenDeployer.sol";
import {AetherRouter, IAllowanceTransfer} from "../../src/AetherRouter.sol";
import {IAetherFeeVault} from "../../src/interfaces/IAetherLaunchpad.sol";

/// @title AetherDeploy
/// @notice Deploys and wires the whole system. Shared by the tests and the deploy script, so both run the same code.
/// @dev Contracts reference each other through immutables. Their addresses are predicted from the deployer's nonce
///      before anything is deployed. Order: AetherRouter (n), AetherFeeVault (n+1), AetherEscrow (n+2),
///      AetherTokenDeployer (n+3, which deploys the token implementation), AetherLocker (n+4, which deploys the hook
///      with CREATE2), AetherFactory (n+5). The AetherLocker and AetherFactory constructors revert if any prediction was wrong. On Uniswap v4 the
///      hook's salt is mined against the predicted locker; on Infinity the mask is 0, so salt 0 is taken.
library AetherDeploy {
    Vm private constant vm = Vm(address(uint160(uint256(keccak256("hevm cheat code")))));

    uint256 internal constant MAX_SALT_ITERATIONS = 1_000_000;

    struct Params {
        IDexManager poolManager;
        address admin;
        address platform;
        address hot;
        address creatorManager;
        address distributor;
        address attester;
        address permit2;
        uint256 reassignNotice;
        uint256 linkDelay;
        address bridgeTarget; // the chain's bridge depository for Crosschain pots, or zero (the admin can list it later)
        bytes4 bridgeSelector;
        uint256 bridgeDataLength;
        uint256 targetFloor;
        uint256 targetCeiling;
        AetherFactory.Config config;
    }

    struct System {
        AetherRouter router;
        AetherFeeVault feeVault;
        AetherEscrow escrow;
        AetherTokenDeployer tokenDeployer;
        AetherLocker locker;
        AetherHook hook;
        AetherFactory factory;
    }

    struct Predicted {
        address router;
        address feeVault;
        address escrow;
        address tokenDeployer;
        address locker;
        address factory;
        address hook;
        bytes32 hookSalt;
    }

    /// @notice Predicts every address `deploy` will produce from `deployer`'s current nonce, and mines the hook salt.
    function predict(Params memory p, address deployer) internal view returns (Predicted memory a) {
        uint64 nonce = vm.getNonce(deployer);
        a.router = vm.computeCreateAddress(deployer, nonce);
        a.feeVault = vm.computeCreateAddress(deployer, nonce + 1);
        a.escrow = vm.computeCreateAddress(deployer, nonce + 2);
        a.tokenDeployer = vm.computeCreateAddress(deployer, nonce + 3);
        a.locker = vm.computeCreateAddress(deployer, nonce + 4);
        a.factory = vm.computeCreateAddress(deployer, nonce + 5);
        bytes32 hookInitHash =
            keccak256(abi.encodePacked(type(AetherHook).creationCode, abi.encode(p.poolManager, a.feeVault)));
        (a.hookSalt, a.hook) = mineHookSalt(a.locker, hookInitHash);
    }

    /// @notice Deploys every contract from `deployer`, whose next six CREATE nonces must be used by nothing else.
    function deploy(Params memory p, address deployer) internal returns (System memory s) {
        Predicted memory a = predict(p, deployer);
        s.router = new AetherRouter(p.poolManager, IAllowanceTransfer(p.permit2));
        s.feeVault = new AetherFeeVault(
            p.poolManager,
            p.platform,
            p.hot,
            a.hook,
            a.factory,
            a.escrow,
            p.creatorManager,
            p.distributor,
            p.reassignNotice
        );
        s.escrow = new AetherEscrow(
            a.feeVault, a.factory, p.attester, p.linkDelay, p.bridgeTarget, p.bridgeSelector, p.bridgeDataLength
        );
        s.tokenDeployer = new AetherTokenDeployer(
            a.factory, a.locker, a.hook, a.feeVault, address(p.poolManager), address(s.feeVault.settlement())
        );
        s.locker = new AetherLocker(p.poolManager, IAetherFeeVault(a.feeVault), a.factory, a.hookSalt);
        s.factory = _deployFactory(p, a);
        s.hook = s.locker.hook();

        require(address(s.router) == a.router, "AetherDeploy: router address");
        require(address(s.feeVault) == a.feeVault, "AetherDeploy: fee vault address");
        require(address(s.escrow) == a.escrow, "AetherDeploy: escrow address");
        require(address(s.tokenDeployer) == a.tokenDeployer, "AetherDeploy: token deployer address");
        require(address(s.locker) == a.locker, "AetherDeploy: locker address");
        require(address(s.factory) == a.factory, "AetherDeploy: factory address");
        require(address(s.hook) == a.hook, "AetherDeploy: hook address");
    }

    function _deployFactory(Params memory p, Predicted memory a) private returns (AetherFactory) {
        return new AetherFactory(
            p.admin, a.locker, a.feeVault, a.tokenDeployer, p.targetFloor, p.targetCeiling, p.config
        );
    }

    /// @notice Finds a salt that gives the hook exactly its permission bits when deployed by `locker`.
    function mineHookSalt(address locker, bytes32 initCodeHash) internal view returns (bytes32 salt, address hook) {
        for (uint256 i; i < MAX_SALT_ITERATIONS; ++i) {
            salt = bytes32(i);
            hook = address(uint160(uint256(keccak256(abi.encodePacked(bytes1(0xff), locker, salt, initCodeHash)))));
            if (uint160(hook) & Dex.HOOK_ADDRESS_MASK == Dex.HOOK_ADDRESS_FLAGS && hook.code.length == 0) {
                return (salt, hook);
            }
        }
        revert("AetherDeploy: no hook salt found");
    }

    /// @notice Settings the tests and the mainnet deploy start from; unlisted ERC-20 quotes refused (the admin lists
    ///         each quote). Targets are passed in: they are per chain, in that chain's native coin.
    function config(uint256 minTarget, uint256 defaultTarget, uint256 maxTarget)
        internal
        pure
        returns (AetherFactory.Config memory)
    {
        return AetherFactory.Config({
            minTarget: uint128(minTarget),
            maxTarget: uint128(maxTarget),
            defaultTarget: uint128(defaultTarget),
            launchFee: 0,
            launchesPaused: false,
            unlistedQuotesAllowed: false
        });
    }
}
