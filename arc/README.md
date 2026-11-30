# Arc

> **Coming soon.** The Aether contracts are not deployed on Arc yet. Trading Arc coins works today at [aether-app.xyz](https://aether-app.xyz); launching opens here once the contracts are deployed and every launch type has been tested on mainnet, as on [Elysium](../elysium/README.md).

| | |
| --- | --- |
| Chain id | 5042 |
| Gas | USDC |
| DEX | Uniswap v4 |
| Build | the default (Uniswap v4) build: `forge build` |

## Addresses

No expected addresses yet. They are published here after the deploy has been rehearsed on a fork of this chain. The non-hook contracts will very likely get the same addresses as on Elysium, since the same deployer uses the same nonces; the hook's address is different on every chain.

## Notes

Arc's gas coin is USDC. Native USDC has 18 decimals and its ERC-20 face (`0x3600000000000000000000000000000000000000`) has 6, on one balance. Pools pair with the native side; the ERC-20 face is never listed as a pair.

## ABIs

[`abi/`](abi/) holds the ABIs of the eight contracts from the Uniswap v4 build, the build this chain will use.
