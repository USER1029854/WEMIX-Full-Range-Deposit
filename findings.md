# findings.md — WEMIX Full Range Deposit (Weswap V2 DEX)

Pinned block 121,821,051 (WEMIX3.0 / chainId 1111). Dollar figures re-read at head 121,823,643.

## Proven findings: NONE
No economic / unauthorized-access / value-transfer finding clears the reachability gate.
Every candidate exit was killed with cited code or an executed fork test (see REPORT.md §2, ledger_02_exits.md).

## UNPROVEN structural defects over live funds: NONE
No established structural defect (mispriced guard on live funds, stale/forged number reaching an exit, unbacked issuance) remains unresolved. In particular:
- Weswap issuance = LP only, deposit-backed, K-enforced (fuzzed). Conservation holds.
- No admin/owner function can move pair reserves (pairs are non-proxy, no delegatecall, no arbitrary mint).
- Backing-asset mint (WEMIX$) and all USDC.e-paired game-token mints are NOT outsider-reachable (verified reverts).

## Out-of-scope exposures (NOT theft findings; documented so "clean" ≠ "safe")
| Exposure | $ at risk (live, re-read @head) | Class | Reachable by outsider? |
|----------|-------------------------------|-------|------------------------|
| EOA admin key compromise (owner 0x2c40 / breaker 0x95Fb) enables PAUSE/freeze | up to full ~$824k could be *frozen* (griefing), $0 *stolen* | key compromise + griefing | No (needs the private key; and yields no theft) |
| WEMIX$ compromised issuer held as backing in some pairs | dominant value NOT in WEMIX$ pairs; WEMIX$↔real bridges paused; residual drain ≈ tens of $ | composed-of / key compromise | No (mint needs owner-registered pool) |
| $73k WWEMIX frozen in paused pair 1 | ~$73k frozen (not stolen) | operational freeze | No (breaker-gated) |

## $ at risk from an in-scope, outsider-reachable on-chain defect: **$0**
