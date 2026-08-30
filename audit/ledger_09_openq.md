# Register 9 — Open questions (genuine external blockers only)

| ID | Question | Why external | What would settle it |
|----|----------|--------------|----------------------|
| OQ-1 | Full WEMIX$ (lend sibling) internal pool-registration authorization — is there any non-owner path to register a minting pool? | WEMIX$ is a separate protocol (the exploited sibling); wemixscan verified source is EGRESS-BLOCKED (policy 502) and Sourcify has no 1111 entry; decompiler output too noisy for its bespoke registry to assert a negative. Behaviorally, mint is not outsider-reachable (reverts for random+owner). | wemixscan/verified source of 0x8e81… or a full clean decompile of its pool registry. NOTE: even if a path existed, it drains WEMIX$ pools whose real value is dust + bridges paused; big target value unaffected. |
| OQ-2 | Are the admin EOAs (factory owner 0x2c40, breaker 0x95Fb, WEMIX$ owner 0x7a90) the same keys compromised on 2026-07-26? | requires attacker-address attribution / off-chain intel | on-chain: these are distinct addresses from each other; theft capability of Weswap admin = none (only pause). Immaterial to the theft verdict. |

Note: wemixscan.com / api.wemixscan.com / rpc.wemix.com are blocked by egress policy (502 CONNECT). api.wemix.com (RPC) works and was used for all live reads/fork. Explorer verified-source is therefore unavailable; contracts recovered by runtime decompilation + behavioral fork tests.
