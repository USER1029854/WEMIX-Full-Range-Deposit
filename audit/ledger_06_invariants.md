# Register 6 — Invariants (executable, checked on fork @121821051)

| ID | Invariant | Status | Evidence |
|----|-----------|--------|----------|
| INV-K | For every swap: reserve0*reserve1 (post) >= (pre) | HOLDS (256 fuzz runs, multiple amounts, 6/18-dec pair) | testFuzz_SwapPreservesK |
| INV-NOFEE | swap giving fee-free output reverts | HOLDS | testSwap_NoFeeReverts |
| INV-LP | addLiquidity then removeLiquidity returns <= deposited (no profit) | HOLDS (256 runs) | testFuzz_AddRemoveNoProfit |
| INV-FLASH | flash swap must repay principal+fee or revert | HOLDS | testFlashSwap_MustRepay |
| INV-SKIM | skim transfers only (balance-reserve), 0 when synced | HOLDS | testSkimStealsNothing / testPausedSkimSyncBurn |
| INV-PAUSE | paused pair reverts swap; skim/sync leak nothing; burn reverts w/o LP | HOLDS | testPausedPair_SwapReverts / testPausedSkimSyncBurn |
| INV-CONSERV | Weswap issues only LP; LP <= reserves backing (no unbacked mint path) | HOLDS (pair has no admin/arbitrary mint; only deposit-backed mint()) | EXIT-2 + fuzz |
| INV-BACKING | pools' WEMIX$ holdings: issuer conservation issued<=backing | VIOLATED at WEMIX$ (sibling hack) but not outsider-exploitable here; big value not in WEMIX$ pairs | NUM-6, ANOM-2 |
