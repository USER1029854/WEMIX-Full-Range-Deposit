# Register 4 — Numbers (value-bearing quantities)

| ID | Number | Produced by | Verdict (stale/forged/miscomputed/unbounded/unbacked) | Cited evidence |
|----|--------|-------------|-------|----------------|
| NUM-1 | swap output amount | pair swap K formula w/ 0.3% fee (997/1000) | not miscomputed; rounds in pool favor; K non-decreasing | fork/test/Invariants.t.sol testFuzz_SwapPreservesK (256 runs) + testSwap_NoFeeReverts |
| NUM-2 | LP minted | mint(): min(amt*ts/reserve) | bounded, deposit-backed; MINIMUM_LIQUIDITY lock present | testFuzz_AddRemoveNoProfit |
| NUM-3 | burn output | burn(): bal*liq/ts | proportional, not over-withdrawable | testFuzz_AddRemoveNoProfit assertLe |
| NUM-4 | reserves (getReserves) | sync/swap/mint/burn set from balanceOf | consistent w/ balances; skim proves no excess | fork/test/Probe.t.sol testSkimStealsNothing |
| NUM-5 | flash-swap repayment | weswapV2Call callback then K re-check | enforced; no-repay reverts | fork/test/FlashPause.t.sol testFlashSwap_MustRepay |
| NUM-6 | WEMIX$ totalSupply @head = 19,765,366e18 | WEMIX$ mint (pool-gated) | UNBACKED by ~5.23M (sibling hack inflation, still outstanding) — but issuer is a separate protocol; not mintable by outsider | evidence/head_reread.json; web (hack reports) |
| NUM-7 | USDC.e held across pairs @head = 586,876.86 | balanceOf(pair) sum | real; matches DefiLlama USDC.E $576,800 | evidence/head_reread.json |
