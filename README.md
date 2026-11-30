<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="brand/lockup-night.png">
    <img src="brand/lockup-day.png" alt="Aether" width="320">
  </picture>
</p>

<p align="center">
  <b>Aether launchpad contracts</b><br>
  Live on Elysium. More chains coming.
</p>

<p align="center">
  <a href="https://aether-app.xyz">aether-app.xyz</a> ·
  <a href="https://aether-app.xyz/launch">Launch a coin</a> ·
  <a href="SPEC.md">Specification</a> ·
  <a href="elysium/README.md">Elysium</a> ·
  <a href="https://github.com/aether-pad/docs">Docs</a>
</p>

> **Not audited.** The contracts are live on Elysium and every launch type has
> been tested there on mainnet, twice. An outside audit is still to come. Read
> [the open risks](SPEC.md#11-open-risks-for-the-audit) before you rely on them.

## What they are

The contracts behind [aether-app.xyz/launch](https://aether-app.xyz/launch).
One transaction makes a coin and opens its pool on the chain's own DEX
(Uniswap v4, or PancakeSwap Infinity on BNB Chain once it is deployed there). The whole supply sits in
two locked positions shaped like a bonding curve. There is no migration:
graduation is a price level, and the pool trades on any route of its DEX from
the first block. Nothing can remove the liquidity.

The pool's own LP fee is 0. Instead the hook takes a trade fee on every buy and
sell, at a tier the launcher picks and that can never change. The coin's share
of that fee goes where its **launch type** says, and the type is written into
the coin at launch. How the fee is taken and booked is in
[SPEC.md, section 5](SPEC.md#5-fees).

| Contract | What it does |
| --- | --- |
| `AetherFactory` | launches coins; holds the settings for future launches, inside hard caps |
| `AetherTokenDeployer` | deploys one small clone per coin |
| `AetherToken` | the ERC-20; its name, picture and terms live in its own bytecode |
| `AetherLocker` | opens and seeds each pool, runs the capped first buy, owns the liquidity forever |
| `AetherHook` | takes the trade fee in all four swap modes, the anti-sniper fee, max buy, graduation |
| `AetherFeeVault` | books every fee per coin and pays it out by launch type |
| `AetherEscrow` | holds what a coin owes an X or GitHub account until its owner signs in; cross-chain releases |
| `AetherRouter` | the site's thin router: one swap per call, exact in or out, native or ERC-20 |

## Chains

- **Elysium** (chain 99901): Live — Uniswap v4. Factory `0xa2c7fC6DB0CE4727a442cb27D4D3565437e996D4`
- BNB Chain: Coming soon
- HyperEVM: Coming soon
- Base: Coming soon
- Ethereum: Coming soon
- Robinhood Chain: Coming soon

## Builds

- `infinity` — PancakeSwap Infinity (BNB Chain)
- `uniswap-v4` — Uniswap v4 (Elysium, Ethereum, etc.)

```bash
FOUNDRY_PROFILE=infinity forge build
```
