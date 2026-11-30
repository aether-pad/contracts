# Elysium

> **Live** since 2026-11-30, block 13,275,827. All 16 launch types tested on
> mainnet twice ([`tests.md`](tests.md)). Not audited.

Elysium is Kinetiq's Layer 2 for Hyperliquid: an Arbitrum Orbit chain that
settles to HyperEVM, chain id **99901**, gas coin **HYPE**. It is the first
chain Aether launches on, and the chain every Aether page opens on. Launch a
coin at [aether-app.xyz/launch](https://aether-app.xyz/launch).

| | |
| --- | --- |
| Chain id | 99901 (`0x1863d`). Not the older "Elysium" chains 1338/1339. |
| Gas | HYPE |
| Public RPC | `https://rpc.elysium.kinetiq.xyz` |
| Explorer | [elyscan.live](https://elyscan.live); Kinetiq's own at [elysium.kinetiq.xyz](https://elysium.kinetiq.xyz) |
| Build | the default (Uniswap v4) build: `forge build` |

## Aether contracts

The record of the deploy is [`deployment.json`](deployment.json): every
address, the start block and the six deploy transactions.

| Contract | Address | Sourcify |
| --- | --- | --- |
| Factory | [`0xa2c7fC6DB0CE4727a442cb27D4D3565437e996D4`](https://elyscan.live/address/0xa2c7fC6DB0CE4727a442cb27D4D3565437e996D4) | [exact match](https://repo.sourcify.dev/99901/0xa2c7fC6DB0CE4727a442cb27D4D3565437e996D4) |
| Router | [`0x8D470bC0E99CB76CbBBeDCA24a184b162B585E04`](https://elyscan.live/address/0x8D470bC0E99CB76CbBBeDCA24a184b162B585E04) | [exact match](https://repo.sourcify.dev/99901/0x8D470bC0E99CB76CbBBeDCA24a184b162B585E04) |
| Fee vault | [`0x6Ff9dc9AFEB658E0a333F381F24b62d78a2E9134`](https://elyscan.live/address/0x6Ff9dc9AFEB658E0a333F381F24b62d78a2E9134) | [exact match](https://repo.sourcify.dev/99901/0x6Ff9dc9AFEB658E0a333F381F24b62d78a2E9134) |
| Escrow | [`0x969609572Bb1BAdDC7aFb9254C9F5f2407b39f0F`](https://elyscan.live/address/0x969609572Bb1BAdDC7aFb9254C9F5f2407b39f0F) | [exact match](https://repo.sourcify.dev/99901/0x969609572Bb1BAdDC7aFb9254C9F5f2407b39f0F) |
| Hook | [`0x1bfdA8EEBfA7fFF39e36c6797d9D1dbb7216f8ec`](https://elyscan.live/address/0x1bfdA8EEBfA7fFF39e36c6797d9D1dbb7216f8ec) | [exact match](https://repo.sourcify.dev/99901/0x1bfdA8EEBfA7fFF39e36c6797d9D1dbb7216f8ec) |
| Locker | [`0x1732E34dDa8F14191579B59B4c55c3363ad8661C`](https://elyscan.live/address/0x1732E34dDa8F14191579B59B4c55c3363ad8661C) | [exact match](https://repo.sourcify.dev/99901/0x1732E34dDa8F14191579B59B4c55c3363ad8661C) |
| Token deployer | [`0xe5d1a06f60D804ABB5316BA0D49558a35404256B`](https://elyscan.live/address/0xe5d1a06f60D804ABB5316BA0D49558a35404256B) | [exact match](https://repo.sourcify.dev/99901/0xe5d1a06f60D804ABB5316BA0D49558a35404256B) |
| Token implementation | [`0x566f1C59B2768B1ab84e5Ce407B3DA8b12Ff04dC`](https://elyscan.live/address/0x566f1C59B2768B1ab84e5Ce407B3DA8b12Ff04dC) | [exact match](https://repo.sourcify.dev/99901/0x566f1C59B2768B1ab84e5Ce407B3DA8b12Ff04dC) |

All eight are also verified on Kinetiq's explorer. The ABIs are in
[`abi/`](abi/), from the v4 build.

## The DEX

Elysium has Uniswap's own v4 deployment, at a non-canonical address: the
canonical `0x000000000004444c5dc75cB358380D2e3dE08A90` has no code there. The
PoolManager's runtime bytecode is byte-identical to v4-core v4.0.0 apart from
its own address, so the hook works exactly as on every other v4 chain and the
v4 build needs no change.

| Contract | Address |
| --- | --- |
| PoolManager | `0xE2e105d3F7209A9DA11f83cCf3E7398a753823F1` |
| V4 Quoter | `0x379F556c5a748BD7Cc9baF0F7A344094Ac1814f5` |
| Universal Router 2.2.0 | `0x1B341FDD55d56F8E08409A2C25DDFad93Eb03C1a` |
| PositionManager | `0x1d1C51b9d07fD27d36412A2b66CC23D19Eb3E518` |
| StateView | `0x27eD73aE0652fdCf71d6793412A7525f32bE9dfE` |
| Permit2 (canonical) | `0x000000000022D473030F116dDEE9F6B43aC78BA3` |

Sources: Uniswap's v4 deployments page and Kinetiq's Elysium contract list,
each address then checked on chain.

## Pairs

| Token | Address | Decimals | As a pair |
| --- | --- | ---: | --- |
| HYPE | native | 18 | the default pair |
| kHYPE | `0x248888D396A546A69A188f3Deb476964e581E9d0` | 18 | yes, passed every routing fork test |
| USDH | `0x87E904A076fb98eEd283AE3e3410507ce95A9326` | 6 | works, but almost no USDH exists on Elysium yet |
| WHYPE | `0xbA876237B0F021A6c6D852d6c26E107997cC5E81` | 18 | no: it is the native coin under a second currency |

Kinetiq warns that look-alike WHYPE and USDC tokens exist on Elysium. Use only
the addresses above. kHYPE and USDH are bridge tokens: their code can be
upgraded by whoever controls Kinetiq's bridge, a quote-token risk described in
[SPEC.md, section 11](../SPEC.md#11-open-risks-for-the-audit).

## Chain facts that matter

- About 110 ms blocks. The anti-sniper window steps per whole second of
  `block.timestamp`, so it works as on other chains. No Aether contract uses
  `block.number`.
- The block gas limit is the Nitro value, so launches and deploys fit easily.
- Cancun opcodes (transient storage) are available; the PoolManager uses them.

## Try it

```bash
forge test                                                              # local suite, v4 build
AE_FORK=true forge test --match-contract ElysiumChainFork               # deploy + trade on a fork of Elysium
AE_FORK=true forge test --match-contract RoutingForkElysium             # every route, HYPE, kHYPE and USDH
cast call 0xa2c7fC6DB0CE4727a442cb27D4D3565437e996D4 "admin()(address)" --rpc-url https://rpc.elysium.kinetiq.xyz
```
