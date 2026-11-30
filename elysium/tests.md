# Elysium: the 16 launch types, tested on mainnet

Both runs used `script/TypeTests.s.sol` against the live deployment in [`deployment.json`](deployment.json): one plainly labelled test coin of each launch type, launched, bought and sold so fees built up, then every type's own claim, payout, credit, buyback or settle, and finally a graduation. Amounts were tiny on purpose. Every transaction below ended with status 1.

| Phase | What it does | Run 1 | Run 2 |
| --- | --- | ---: | ---: |
| launch | the 16 launches (run 1 also lists the test cause and the bridge call first) | 18 txs, blocks 13,277,216-13,277,407 | 16 txs, blocks 13,289,560-13,289,722 |
| trade | a buy and a sell of each coin through `AetherRouter`, with approvals | 48 txs, blocks 13,278,496-13,279,007 | 48 txs, blocks 13,290,791-13,291,307 |
| payout | each type's claim, payout, credit, buyback, account settle, the platform and hot-wallet sweeps (run 1 also links the test account) | 22 txs, blocks 13,279,603-13,280,419 | 21 txs, blocks 13,291,887-13,292,106 |
| graduate | the Liquidity coin graduates, its pot is added as locked liquidity, the tester sells out | 4 txs, blocks 13,280,700-13,280,731 | 4 txs, blocks 13,292,337-13,292,369 |

The deploy itself is six transactions from the deployer at nonces 0-5, starting at block 13,275,827 (listed in [`deployment.json`](deployment.json)).

## Run 1

| # | Type | Test coin | Launch transaction |
| ---: | --- | --- | --- |
| 0 | creator | [`0x96aB8b37d1f9FA75dd1289E14B6783b3CFfD4979`](https://elyscan.live/address/0x96aB8b37d1f9FA75dd1289E14B6783b3CFfD4979) | [`0x1b9404e6…f0e92104`](https://elyscan.live/tx/0x1b9404e682d6a7755a062c3b2a2e8b2c747292e16dfe16a9e09f6a99f0e92104) |
| 1 | team | [`0x53C083cC176070c9359e2DC208A2870EC0139933`](https://elyscan.live/address/0x53C083cC176070c9359e2DC208A2870EC0139933) | [`0x89f38771…e0766a13`](https://elyscan.live/tx/0x89f38771d26fc05ec3f4d1281da93ee72226ed50e854e320b2c511c0e0766a13) |
| 2 | treasury | [`0x27fEAB08257bC8b2567E2d9B7Cba1415EA52c76a`](https://elyscan.live/address/0x27fEAB08257bC8b2567E2d9B7Cba1415EA52c76a) | [`0x2adf7c61…24ba0c55`](https://elyscan.live/tx/0x2adf7c61d6d5ad344b4ccbc3eb8881433308f04a02c5dbf5fbcd8f5524ba0c55) |
| 3 | holders | [`0xF26DfC1aD15eCdAfdac6b0B66556e0680c0ECB45`](https://elyscan.live/address/0xF26DfC1aD15eCdAfdac6b0B66556e0680c0ECB45) | [`0x068facc7…a10efc5d`](https://elyscan.live/tx/0x068facc7a9f3a66b431edd4be924c12b939a16d95cb60a97d1104ebfa10efc5d) |
| 4 | buyback | [`0x9414EAc9ED9B5850D3b0084A2a9Be79dE7764f1F`](https://elyscan.live/address/0x9414EAc9ED9B5850D3b0084A2a9Be79dE7764f1F) | [`0xb9e14b40…fe6901bf`](https://elyscan.live/tx/0xb9e14b40753dfdfec293bda934b16e8cb20ec2797166b491d4e88e5ffe6901bf) |
| 5 | burn | [`0x410b98127585f9139FEDBfC220E9A99ceDA753D3`](https://elyscan.live/address/0x410b98127585f9139FEDBfC220E9A99ceDA753D3) | [`0x04bdc0e9…6ef00095`](https://elyscan.live/tx/0x04bdc0e9d7d28d2a45b861df0143441c18e866af1c80d8e53aba891f6ef00095) |
| 6 | liquidity | [`0xd7431F5C74B9A23451aa82c0260FF4425AC818Ed`](https://elyscan.live/address/0xd7431F5C74B9A23451aa82c0260FF4425AC818Ed) | [`0x91577ed1…a4a30962`](https://elyscan.live/tx/0x91577ed1b83ecb23a6246cad4f5718f4d6106d6e1854bf6fcf85eadba4a30962) |
| 7 | cashback | [`0x5437C322e39205FdA27f06EEe8323694BaC2BEBD`](https://elyscan.live/address/0x5437C322e39205FdA27f06EEe8323694BaC2BEBD) | [`0x8236417c…c772110f`](https://elyscan.live/tx/0x8236417c91dd1f313f4d0da8f1da2c45b7394850a95ea53e26687e18c772110f) |
| 8 | top10 | [`0xa460028d4aC798eB52f1A8dC1AFCafF4b3424799`](https://elyscan.live/address/0xa460028d4aC798eB52f1A8dC1AFCafF4b3424799) | [`0xc5a8eab7…1e7e4f4c`](https://elyscan.live/tx/0xc5a8eab7b2b8d73ab8607b75c433a53f77ae71f53fc6c0d4bff042cb1e7e4f4c) |
| 9 | cause | [`0x6cc272aFc961a6927F693a18c8f5d10116156fAb`](https://elyscan.live/address/0x6cc272aFc961a6927F693a18c8f5d10116156fAb) | [`0x33af0713…09eaad92`](https://elyscan.live/tx/0x33af0713bf853b882e7753fc912f5831c5ddbdfa6a447f48b89da57509eaad92) |
| 10 | person | [`0xf2E137598F398afE0Dd066d40925F6C18925DA2D`](https://elyscan.live/address/0xf2E137598F398afE0Dd066d40925F6C18925DA2D) | [`0x96118005…800ff3cc`](https://elyscan.live/tx/0x96118005e2467d4e2e1e96acbdfed9cacf2354647c778a1d58e77eb4800ff3cc) |
| 11 | repo | [`0xAE2E0f698969D6552e48ecc2B158F099f198BE52`](https://elyscan.live/address/0xAE2E0f698969D6552e48ecc2B158F099f198BE52) | [`0x5c376c9c…fc5906af`](https://elyscan.live/tx/0x5c376c9cf5c7bd7df0eaaa7178c739dffef88bc380629e89fab2fc8efc5906af) |
| 12 | fork | [`0x50e093606ddEcc69aD01E54eb5B72435e5c684cf`](https://elyscan.live/address/0x50e093606ddEcc69aD01E54eb5B72435e5c684cf) | [`0xac81c232…cdabb9c4`](https://elyscan.live/tx/0xac81c232fc01bb9b654f5f4b2747bb48687d686c0a8191dde9abb1a8cdabb9c4) |
| 13 | bagwork | [`0x41ba24B9Eb4015E79f67Ce26cA05655c9707A043`](https://elyscan.live/address/0x41ba24B9Eb4015E79f67Ce26cA05655c9707A043) | [`0x35bde786…7c229ae4`](https://elyscan.live/tx/0x35bde786bf93b46072b6f1147928e382e4d120619e1e7ce30be93d927c229ae4) |
| 14 | jackpot | [`0xf60f7E6efD72dc3146d009Db8d1CA3AB9871B8c3`](https://elyscan.live/address/0xf60f7E6efD72dc3146d009Db8d1CA3AB9871B8c3) | [`0xb49d0fec…5dd93220`](https://elyscan.live/tx/0xb49d0fecdd820c5d486ac1a68df2a3fc98494a0701f680a7878a38aa5dd93220) |
| 15 | crosschain | [`0x71f797Ba97a5f74B11CB11270D88F48446B06Fc7`](https://elyscan.live/address/0x71f797Ba97a5f74B11CB11270D88F48446B06Fc7) | [`0xf9e0f7d0…fe2208d8`](https://elyscan.live/tx/0xf9e0f7d0fdafb7ebf71127b91d3ee238efe282da7dbd7229ab07ade4fe2208d8) |

Graduation: [`0x3678d938…`](https://elyscan.live/tx/0x3678d938b3c01f9be6e36a85af6967ed5fc680baec4e6684dc34977ccf8cfb7f), [`0xe3137ccf…`](https://elyscan.live/tx/0xe3137ccf03b186ee692f3c0801d0968900db204aacd7458305eb0d32e5e181eb), [`0x79360b95…`](https://elyscan.live/tx/0x79360b950819757a981534aa1e49410092829bbae3983cc2072e0c51d953db48), [`0x4b65d0e5…`](https://elyscan.live/tx/0x4b65d0e50d3e3024463047846593bacef98d5d38c7b091b5159fc2cb42c742da).

## Run 2

| # | Type | Test coin | Launch transaction |
| ---: | --- | --- | --- |
| 0 | creator | [`0xdE1627a8960BcD5CddCEB8867caeFCBd4AC61007`](https://elyscan.live/address/0xdE1627a8960BcD5CddCEB8867caeFCBd4AC61007) | [`0xaf67b780…62831103`](https://elyscan.live/tx/0xaf67b780c28309e8c356c0ccc5fd4dd407f1ad9d69b689ad4ab047c462831103) |
| 1 | team | [`0x20d88d522C41D1e5A5b7d04f00493025211E0719`](https://elyscan.live/address/0x20d88d522C41D1e5A5b7d04f00493025211E0719) | [`0x67d72b11…7cc4ab95`](https://elyscan.live/tx/0x67d72b112986b59caf49a69dfd6f60d1a76500bcaa9c95849bd371947cc4ab95) |
| 2 | treasury | [`0x57EAf997F2688C708fe13d6997Ab44964551c1BA`](https://elyscan.live/address/0x57EAf997F2688C708fe13d6997Ab44964551c1BA) | [`0xaba538b9…29977646`](https://elyscan.live/tx/0xaba538b934761f9b2236281c08b8d88bde10ba4d80389e406d8857de29977646) |
| 3 | holders | [`0x4f8Af366d6c764AB19f95384AE3Cf56FB03be2F7`](https://elyscan.live/address/0x4f8Af366d6c764AB19f95384AE3Cf56FB03be2F7) | [`0xbe70e07c…faaee90d`](https://elyscan.live/tx/0xbe70e07c47728d660438ddf3b00b673249e36684e47a0d36d065f826faaee90d) |
| 4 | buyback | [`0xb6415c50eAeE89508Ce52E94d6A4060AE6e3f017`](https://elyscan.live/address/0xb6415c50eAeE89508Ce52E94d6A4060AE6e3f017) | [`0x5b97d629…9a1fb690`](https://elyscan.live/tx/0x5b97d6296dd2199660e583391b6d7950ab283f6728fbc0628a62158c9a1fb690) |
| 5 | burn | [`0xCad13eD4ad8CF3274EA6353aDF270A590bB015B5`](https://elyscan.live/address/0xCad13eD4ad8CF3274EA6353aDF270A590bB015B5) | [`0xffbb80ef…0959ef2a`](https://elyscan.live/tx/0xffbb80efbb06071a5ec46a1c4d333a7437e00b7c9884425ab7b47bcd0959ef2a) |
| 6 | liquidity | [`0x54C9f114575F79a0812444173058C1fd46758b55`](https://elyscan.live/address/0x54C9f114575F79a0812444173058C1fd46758b55) | [`0x62fa1f5d…b3957ffa`](https://elyscan.live/tx/0x62fa1f5d2d0808e1f081b4e0ff3e89517359bd81bbf877e232f5658eb3957ffa) |
| 7 | cashback | [`0x78147cCbBE76AabbA148032C3D6a5fC993f3c583`](https://elyscan.live/address/0x78147cCbBE76AabbA148032C3D6a5fC993f3c583) | [`0x55be497f…88eda0f2`](https://elyscan.live/tx/0x55be497fa5fb169bace11cd657deb8cff053999b33685ec264bcd21488eda0f2) |
| 8 | top10 | [`0xdE0664E511B2dD479cd3acbbC6Ed01Fc57a3e841`](https://elyscan.live/address/0xdE0664E511B2dD479cd3acbbC6Ed01Fc57a3e841) | [`0x0aad5c76…33af5e72`](https://elyscan.live/tx/0x0aad5c7693026b1d701c98a0c41ba1d4b0fac8fd2583bee524050b3033af5e72) |
| 9 | cause | [`0xc183C8477e16bdde0d34102342d8293cc3573947`](https://elyscan.live/address/0xc183C8477e16bdde0d34102342d8293cc3573947) | [`0xf52dc831…b3362668`](https://elyscan.live/tx/0xf52dc83148072d3b267a6070f21fa7ac5952a45f664bad26b7ab523db3362668) |
| 10 | person | [`0xccdf15B6491427E93dcEdf215E195119c7B0Ff63`](https://elyscan.live/address/0xccdf15B6491427E93dcEdf215E195119c7B0Ff63) | [`0xa40b20bc…96d71577`](https://elyscan.live/tx/0xa40b20bcfdfac0128fac8e8c06fa890a7d3402c3646cd65e91f743c096d71577) |
| 11 | repo | [`0xA8a2A89398b6d9CAa7D7dc4Fbd7A9d4Bb62521bB`](https://elyscan.live/address/0xA8a2A89398b6d9CAa7D7dc4Fbd7A9d4Bb62521bB) | [`0x36eb4805…24c6aa2c`](https://elyscan.live/tx/0x36eb4805418ac3d773c2e2ff1676b2355514374a0e0faad989a8cd2a24c6aa2c) |
| 12 | fork | [`0x50Be3E3A0cB65Bd5DbA568abf033202afcb45686`](https://elyscan.live/address/0x50Be3E3A0cB65Bd5DbA568abf033202afcb45686) | [`0x6646bda8…b170d716`](https://elyscan.live/tx/0x6646bda8144290b827760ba88b30a49c1beb1a5751ea9880349d7311b170d716) |
| 13 | bagwork | [`0x33260c89575CA3dd5FF567e2a13eA319c7E2B2D0`](https://elyscan.live/address/0x33260c89575CA3dd5FF567e2a13eA319c7E2B2D0) | [`0x1bfb023c…2b47f04f`](https://elyscan.live/tx/0x1bfb023c6ffe500aae32b6e00c09e593853251af6e5fe350a62747cd2b47f04f) |
| 14 | jackpot | [`0xe06dF5011c572fd971C2e8860d70Ec823bfA2450`](https://elyscan.live/address/0xe06dF5011c572fd971C2e8860d70Ec823bfA2450) | [`0xfba4a7b3…e8974e78`](https://elyscan.live/tx/0xfba4a7b3c49ff346d7924fb015949a4903ae90e5c2f14ec43a6b2bd6e8974e78) |
| 15 | crosschain | [`0xd524D6F89489E3737d3a289c7e91410ecA715395`](https://elyscan.live/address/0xd524D6F89489E3737d3a289c7e91410ecA715395) | [`0x6e5f453f…e78b772c`](https://elyscan.live/tx/0x6e5f453f434df39ab70c6d1feb5ea9d6b08ff5bec5efa69fa4451c20e78b772c) |

Graduation: [`0x8bd668d6…`](https://elyscan.live/tx/0x8bd668d616a4bbf813ba8e1e9969cf5beec60969146148651476f0235f524cc3), [`0xb314d926…`](https://elyscan.live/tx/0xb314d9268bd96fc6da89daeda9ab83d8b44b71a8d4cba4883697dd0ea736473d), [`0xf1cc784f…`](https://elyscan.live/tx/0xf1cc784f03e7d99388f7a63ec1a344112c7237f8ed945c156c7d844d1fe4730d), [`0x2048616b…`](https://elyscan.live/tx/0x2048616b623a45561d48c81f49651cbccf804156735155d8a202076d31c6d150).

## What was checked

- Every launch made its coin and its pool in one transaction, with the liquidity locked.
- Every coin traded both ways through the router once its anti-sniper window had passed.
- Each type paid along its own path: direct claims (creator, team, the creator half of repo and fork), pushes to a fixed wallet (treasury, cause), pot payouts (holders, top10, bagwork, jackpot, repo), account credits and the Person settle into the escrow, cashback credit and claim, buybacks that burn (buyback, liquidity before graduation, fork's parent), and the burn type's in-trade buy and burn.
- The Crosschain coin's creator claimed its pot on Elysium. The bridge release was not sent: it needs a live bridge quote for the exact amount, and without one the safe default is the creator claim.
- The account link made in run 1 becomes claimable after the 24 hour link delay; that claim is the one step still to come.
