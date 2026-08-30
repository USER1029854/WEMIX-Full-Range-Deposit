# Register 7 — Failure sites (atomic unit = EVM transaction)

| ID | Site | Atomic unit | What survives a failure | Verdict |
|----|------|-------------|-------------------------|---------|
| FAIL-1 | Pair LP transfer -> userInfoContract.updateUserInfo(to) low-level call, return IGNORED | tx | if hook reverts... actually call success unchecked; on hook revert the ret is ignored but does LP transfer proceed? call is AFTER balance update+Transfer event; hook cannot roll back balances (ignored). Malicious hook -> at worst DoS of the token that set it (griefing), cannot steal | griefing only; setter empty-whitelist gated |
| FAIL-2 | Pair.swap flash callback weswapV2Call (external call to `to`) | tx | reentrancy locked (store_e); K rechecked after | SAFE |
| FAIL-3 | Router TransferHelper.transferFrom / .transfer success checked (require ret) | tx | reverts whole tx on failure | SAFE |
| FAIL-4 | fee-on-transfer token in a pair | tx | swap K check would revert (received < expected); no partial value leak | SAFE (revert) |
