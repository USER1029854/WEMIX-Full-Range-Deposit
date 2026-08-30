# Register 1 — Inventory (pinned block 121,821,051 / WEMIX3.0 chainId 1111)

Target derived from DefiLlama `wemix-full-range-deposit` -> module `wemix-fi/index.js` (registries/uniswapV2.js).
DefiLlama attributes TVL = priced-token reserves summed across the Weswap V2 factory's pairs.
The "Full Range Deposit" product == the Weswap V2 (Uniswap-V2-fork) DEX.

| ID | Component | Address | Holds | Proxy | Source | On-disk |
|----|-----------|---------|-------|-------|--------|---------|
| INV-1 | WeswapRouter | 0x80a5A916FB355A8758f0a3e47891dc288DAC2665 | no value (pass-through) | no (no EIP1967) | decompiled | decompile/ROUTER/ |
| INV-2 | WeswapFactory | 0xe1F36C7B919c9f893E2Cd30b471434Aa2494664A | authority (owner/whitelist/breaker/feeTo) | no | selectors+behavioral | decompile/FACTORY.bin |
| INV-3 | WeswapPair (x58, identical bytecode sha256 e05f6ddd…) | 58 addrs (evidence/pairs.json) | VALUE: ~$824k reserves | no (no EIP1967, no DELEGATECALL) | decompiled | decompile/PAIR/ |
| INV-4 | WEMIX$ stablecoin (backing dep of many pairs) | 0x8e81fcc2d4a3baa0ee9044e0d7e36f59c9bba9c1 | issuer of held asset | no | decompiled | decompile/WEMIXD/ |
| INV-5 | userInfoContract (x per-pair, e.g. 0xE03eeE16…) | 55 distinct | analytics hook (no value authority) | no | code-size only | (behavioral) |
| INV-6 | WWEMIX (wrapped native, held) | 0x7d72b22a74a216af4a002a1095c8c707d6ec1c5f | held asset | no | mint=deposit only | evidence/tokmeta.json |
| INV-7 | USDC.e (held, $586k) | 0x44bB111010DfFfb3695F9a1B66aa879976199e7b | held asset | no | external (bridged) | — |
| INV-8 | Held game tokens: CROW 0x770d…0289, CROM 0x4a9a…7247, DRACO 0x01fa…bb99, HYDRA 0xa261…0e23, DSB 0xcbf4…f549 | see tokmeta | held assets, paired w/ USDC.e | no | mint role-gated (verified) | evidence/altcoin_mint.txt |

Admin key holders (all EOAs, codesize 0):
- Factory owner = 0x2c405F711F4Ad96555Bc764D62c2919Be8f1A98e (EOA)
- Factory feeToSetter = 0x1d029F02fe00e1E21818c482CAF7BA9fAdC65080 (EOA); feeTo = 0x0fBe2fabD93B3aFBC8Cc6663c8882329da2BdA85
- Factory breaker = breakerSetter = 0x95FbC6ca0467a2d4AA1d728B68B9D02034479634 (EOA)
- WEMIX$ owner = 0x7a907b9df3f4843522b905758c2f542c9c028e4d (EOA)
