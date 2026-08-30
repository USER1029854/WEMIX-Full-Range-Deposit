# Register 8 — Anomalies (each chased to resolution)

| ID | Anomaly | Resolution |
|----|---------|------------|
| ANOM-1 | DefiLlama module wemix-fi/index.js, wemix-lend, wemix-v3 folders ABSENT from DefiLlama-Adapters main HEAD (only wemix-staking, wemix-liquid-staking remain) | DefiLlama serves stale/cached modules; derivation done on-chain instead (deployment truth). Not a security issue. |
| ANOM-2 | Only 3/58 pairs paused (1 WWEMIX/WEMIX$, 6 TIPO/WEMIX$, 47 CROW/WEMIX$); rest live | These 3 are exactly the WEMIX$<->real-asset (WWEMIX,CROW) bridges. WEMIX froze the bridges that connect the compromised WEMIX$ to real value, leaving alt/USDC.e pools live. Containment of the sibling hack. Remaining WEMIX$->realasset routes go through dust pairs (max extractable ~ tens of $). |
| ANOM-3 | Weswap Pair is 18KB (vs ~4KB canonical UniV2): Ownable+Pausable+whitelist+userInfoContract hook | Custom WEMIX.Fi "Weswap" fork. All extras are pause/analytics; none add a reserve-moving path. Core math verified intact by fuzz. |
| ANOM-4 | heimdall decompiled swap/mint/burn as having an onlyWhitelist(factory.whitelist) gate; whitelist(router)=false | HALLUCINATION: empirically swap reverts INSUFFICIENT_INPUT (not whitelist) for all callers; DEX is live. whitelist actually gates only updateUserInfoContract. Corrected by behavioral test. |
| ANOM-5 | WEMIX$ supply 19.76M carries +5.23M unbacked from 2026-07-26 hack | Confirmed compromised issuer; separate protocol (lend sibling). Not outsider-mintable; big target value not exposed. Reported as uncovered exposure. |
| ANOM-6 | obfuscated getter fopwCDKKK() in pair | benign renamed getter; no state-changing effect; irrelevant to value. |
| ANOM-7 | pair bytecode contains byte 0xf4 | inside PUSH data, NOT a real DELEGATECALL (opcode-accurate scan: 0 sites). Pairs are non-proxy, non-delegatecall. |
| ANOM-8 | $73k WWEMIX frozen in paused pair 1 | frozen behind breaker EOA (griefing/frozen), not stealable; skim/sync/burn leak nothing on paused pair. |
