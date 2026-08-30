# Register 3 — Seams (trust boundaries)

| ID | Sides | Fact crossing | Assumption | Verdict |
|----|-------|---------------|------------|---------|
| SEAM-1 | Pair <- Factory | pause via factory.breaker(); whitelist via factory.whitelist(); feeTo | factory truthful | factory can't move pair reserves; only pause/fee/hook-gate. Cited: PAIR mint/burn/swap read only these. OK |
| SEAM-2 | Pair -> userInfoContract | LP transfer calls userInfoContract.updateUserInfo(to) (low-level call, ret ignored) | hook is trusted analytics | hook cannot move pair reserves; return ignored; no state read back. Setter is whitelist-gated (empty). OK |
| SEAM-3 | Pair reserves <- token.balanceOf | swap/mint/burn measure real balances | tokens honest ERC20 | K enforced on measured balances (fuzz). fee-on-transfer would only revert, not steal. OK |
| SEAM-4 | Pool value <- WEMIX$ issuer | many pairs hold WEMIX$; issuer can mint | WEMIX$ backed 1:1 | WEMIX$ COMPROMISED (sibling hack, supply carries +5.23M). Mint not outsider-reachable. Big value not in WEMIX$ pairs; bridges paused. Contained. See NUM-6/ANOM-2 |
| SEAM-5 | Pool value <- game-token issuers (CROW/CROM/DRACO/HYDRA/DSB) | USDC.e paired w/ these | issuers honest | mints role-gated, not outsider-reachable (verified reverts). OK |
| SEAM-6 | User -> Router (approvals) | router pulls tokens | router pulls from msg.sender only | verified: no arbitrary-`from` function in router ABI. Stale approvals safe. OK |
