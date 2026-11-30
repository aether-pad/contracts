# Vendored dependencies

A subset of each dependency, copied in so a fresh clone builds with no
submodules and no network. Each file keeps its own SPDX license header.

| Folder | Upstream | Version | What is here | License (per file header) |
| --- | --- | --- | --- | --- |
| `forge-std/` | foundry-rs/forge-std | v1.16.2 | `src/` | MIT OR Apache-2.0, MIT |
| `openzeppelin-contracts/` | OpenZeppelin/openzeppelin-contracts | v5.7.0 | `contracts/` | MIT (`LICENSE`) |
| `solmate/` | transmissions11/solmate | | `src/` | AGPL-3.0-only, MIT |
| `v4-core/` | Uniswap/v4-core | v4.0.0, the deployed version | `src/` | BUSL-1.1, MIT, GPL-2.0-or-later |
| `v4-periphery/` | Uniswap/v4-periphery | | `LiquidityAmounts` only | GPL-2.0-or-later, MIT |
| `infinity-core/` | pancakeswap/infinity-core | 3891d0c | `src/` | GPL-2.0-or-later, MIT (`LICENSE`) |
| `infinity-periphery/` | pancakeswap/infinity-periphery | b22d04b | `LiquidityAmounts` only | GPL-2.0-or-later, MIT |
