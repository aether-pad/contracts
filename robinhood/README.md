# Robinhood Chain

> **Coming soon.** The Aether contracts are not deployed on Robinhood Chain yet. Trading Robinhood Chain coins works today at [aether-app.xyz](https://aether-app.xyz); launching opens here once the contracts are deployed and every launch type has been tested on mainnet, as on [Elysium](../elysium/README.md).

| | |
| --- | --- |
| Chain id | 4663 |
| Gas | ETH |
| DEX | Uniswap v4 |
| Build | the default (Uniswap v4) build: `forge build` |

## Expected addresses

These are the addresses the deploy will make, from the deployer's nonces 0-5. They come from a rehearsal of the whole deploy, and all sixteen launch types, on a local fork of this chain. If the deployer sends anything else first, they move; this file is updated if that ever happens.

| Contract | Expected address |
| --- | --- |
| Factory | `0xa2c7fC6DB0CE4727a442cb27D4D3565437e996D4` |
| Router | `0x8D470bC0E99CB76CbBBeDCA24a184b162B585E04` |
| Fee vault | `0x6Ff9dc9AFEB658E0a333F381F24b62d78a2E9134` |
| Escrow | `0x969609572Bb1BAdDC7aFb9254C9F5f2407b39f0F` |
| Hook | `0xf8b00c3C2a10Cbef2bfbd40fd795C78Ec6D378eC` |
| Locker | `0x1732E34dDa8F14191579B59B4c55c3363ad8661C` |
| Token deployer | `0xe5d1a06f60D804ABB5316BA0D49558a35404256B` |
| Token implementation | `0x566f1C59B2768B1ab84e5Ce407B3DA8b12Ff04dC` |

DEX the deploy wires to: PoolManager `0x8366a39CC670B4001A1121B8F6A443A643e40951`, Permit2 `0x000000000022D473030F116dDEE9F6B43aC78BA3`. Deployer `0x9f5D27Ae05C499EE9CCB40835fAf9eA5f49E4761`. Machine-readable: [`expected.json`](expected.json).

## Notes

Robinhood Chain's sequencer sets block timestamps, which decide the anti-sniper steps. Its Universal Router reads six-field swap params; use `variants/v4/UniversalRouterLib.sol`'s encoding.

## ABIs

[`abi/`](abi/) holds the ABIs of the eight contracts from the Uniswap v4 build, the build this chain will use.
