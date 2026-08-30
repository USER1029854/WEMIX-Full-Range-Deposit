# Register 5 — Guards + dollar price to defeat/acquire (live state @pin)

| ID | Guard | Protects | Price to defeat/acquire | Who can change / how fast | Verdict |
|----|-------|----------|-------------------------|---------------------------|---------|
| GUARD-1 | swap constant-product K check (997/1000 fee) | all pair reserves ~$824k | ∞ (math sound; fuzzed; no-fee reverts) | immutable (no proxy) | HOLDS |
| GUARD-2 | mint/burn deposit-backing (balance vs reserve) | LP conservation | ∞ (fuzzed no-profit) | immutable | HOLDS |
| GUARD-3 | reentrancy lock (store_e) on swap/mint/burn + flash K recheck | reserves | ∞ (flash must repay) | immutable | HOLDS |
| GUARD-4 | Pausable (breaker-gated) | freezes trading per pair | acquire breaker EOA key 0x95Fb (off-chain) | breaker EOA; instant | griefing lever only; cannot steal |
| GUARD-5 | Factory onlyOwner (addToWhitelist/setBreaker/createPair/setFeeTo) | hook-setter, pause authority, protocol fee | acquire owner EOA key 0x2c40 (off-chain) | owner EOA; instant | even if acquired: NO reserve-drain capability |
| GUARD-6 | onlyWhitelist (updateUserInfoContract) — factory.whitelist(caller), currently EMPTY | who can set LP analytics hook | acquire owner (to whitelist self) | owner EOA | hook cannot move reserves; moot |
| GUARD-7 | WEMIX$ mint pool-registry ("Address does not exist") | WEMIX$ issuance / backing | not outsider-reachable; needs owner-registered pool (EOA 0x7a90) | WEMIX$ owner EOA | key-compromise lever (sibling hack); §8 out of scope; contained |
| GUARD-8 | game-token minter roles (CROW/CROM/HYDRA/DSB) | USDC.e in their pairs | not outsider-reachable (role reverts) | token admins | HOLDS for outsiders |
