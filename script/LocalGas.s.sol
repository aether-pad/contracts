// SPDX-License-Identifier: MIT
pragma solidity 0.8.26;

import {Script} from "forge-std/Script.sol";
import {IDexManager} from "@dex/Dex.sol";
import {AetherDeploy} from "./lib/AetherDeploy.sol";
import {AetherFactory} from "../src/AetherFactory.sol";
import {AetherRouter} from "../src/AetherRouter.sol";
import {AetherToken} from "../src/AetherToken.sol";
import {LaunchType, TeamShare} from "../src/interfaces/IAetherLaunchpad.sol";
import {MockERC20} from "../test/utils/MockTokens.sol";

/// @notice Runs launches and swaps as real transactions on a local anvil (chain 31337 only), so `script/local-gas.sh`
///         can read real receipts: intrinsic gas, calldata and refunds included.
contract LocalGas is Script {
    error NotLocal();

    function run() external {
        if (block.chainid != 31337) revert NotLocal();
        uint256 key = vm.envUint("LOCAL_KEY");
        address me = vm.addr(key);
        vm.startBroadcast(key);

        AetherDeploy.Params memory p;
        p.poolManager = IDexManager(vm.envAddress("LOCAL_POOL_MANAGER"));
        p.admin = me;
        p.platform = address(0x1001);
        p.creatorManager = me;
        p.distributor = me;
        p.permit2 = address(0x1003);
        p.reassignNotice = 1 days;
        p.targetFloor = 4 ether;
        p.targetCeiling = 10 ether;
        p.config = AetherDeploy.config(4 ether, 4 ether, 10 ether);
        AetherDeploy.System memory s = AetherDeploy.deploy(p, me);
        MockERC20 q = new MockERC20("Q", "Q", 18);
        q.mint(me, 1_000 ether);
        q.approve(address(s.factory), type(uint256).max);
        s.factory.listQuote(address(q), 4 ether, 4 ether, 10 ether);
        uint64 v = s.factory.configVersion();

        AetherFactory.LaunchParams memory l = _plain(v); // tx: launch
        address token = s.factory.launch(l);
        s.factory.launch{value: 0.05 ether}(l); // tx: launch with first buy
        l.options.launchType = LaunchType.Buyback;
        s.factory.launch{value: 0.05 ether}(l); // tx: launch with first buy, Buyback type

        AetherFactory.LaunchParams memory w = _worst(v, address(q)); // tx: worst case
        s.factory.launch(w);

        vm.stopBroadcast();
        vm.writeFile(".local-gas-token", vm.toString(token));
        vm.writeFile(".local-gas-router", vm.toString(address(s.router)));
    }

    function _plain(uint64 v) internal pure returns (AetherFactory.LaunchParams memory l) {
        l.name = "Aether Test";
        l.symbol = "MKT";
        l.logo = "ipfs://bafkreibme22gw2h7y2h7tg2fhqotaqjucnbc24deqo72b6mkl2egezxhvy";
        l.description = "A coin launched on Aether, with a description of ordinary length for the launch form.";
        l.socials = AetherToken.Socials("https://x.com/aether", "https://t.me/aether", "", "https://aether-app.xyz", "");
        l.target = 4 ether;
        l.configVersion = v;
    }

    /// @dev All metadata at its limit, a 10-wallet team, limits, a lock, a first buy in an ERC-20.
    function _worst(uint64 v, address quote) internal pure returns (AetherFactory.LaunchParams memory l) {
        l.name = _fill(64);
        l.symbol = _fill(32);
        l.logo = _fill(512);
        l.description = _fill(1024);
        l.socials = AetherToken.Socials(_fill(256), _fill(256), _fill(256), _fill(256), _fill(256));
        l.taxBps = 575;
        l.quote = quote;
        l.target = 4 ether;
        l.quoteAmount = 0.01 ether;
        l.configVersion = v;
        l.options.launchType = LaunchType.Team;
        l.options.team = new TeamShare[](10);
        for (uint256 i; i < 10; ++i) {
            l.options.team[i] = TeamShare(address(uint160(0x2000 + i)), 1_000);
        }
        l.options.maxWalletBps = 500;
        l.options.maxBuyBps = 500;
        l.options.limitsWindow = 3600;
        l.options.firstBuyLock = 90 days;
    }

    function _fill(uint256 length) internal pure returns (string memory) {
        bytes memory b = new bytes(length);
        for (uint256 i; i < length; ++i) {
            b[i] = bytes1(uint8(97 + i % 26));
        }
        return string(b);
    }
}
