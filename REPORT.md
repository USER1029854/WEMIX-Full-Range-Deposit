# Adversarial Audit — WEMIX Full Range Deposit (Weswap V2 DEX)

- **Target:** DefiLlama `wemix-full-range-deposit` → the **Weswap V2 (Uniswap-V2-fork) DEX** on WEMIX3.0 (chainId 1111)
- **Pinned state:** block **121,821,051** (Sun 2026-08-30 01:53:54 UTC); dollar figures re-read at head **121,823,643**
- **Live value in scope:** ~**$824k** (DefiLlama), reconciled on-chain: **586,877 USDC.e** + ~99k WWEMIX + ~393k CROW across 58 pairs
- **Family under test:** `UPGRADE-OLD-DEPLOYMENT-LIVE-AUTHORITY`; decisive check = diff vs. the exploited sibling `wemix.fi-lend` (WEMIX$ unauthorized-mint, 2026-07-26) at the guard that incident turned on
- **Instrument:** WEMIX mainnet fork (Foundry) at the pinned block; 11 executable tests, all reads/PoCs on-fork only

---

## 1. FINDINGS

**No outsider-reachable on-chain theft path was found.** Zero `UNPROVEN` structural defects remain over live funds. Two out-of-scope exposures are documented in §3 (they are the true residual risk and the verdict does **not** claim they are safe).

There are no economic, unauthorized-access, or value-transfer findings that clear the reachability gate (§8 of the method). Every candidate was killed with cited code / an executed fork test — see §2 kills.

---

## 2. VERDICT — CLEAN (theft mandate), with denominators

The system parts with value only through a **closed set of 10 exit classes** (Register 2). Every exit has Q1 (authorization/identity), Q2 (amount/backing), Q3 (does-the-check-hold) answered with a citation or an executed test:

| Exit | Q1 | Q2 | Q3 | Killed by |
|------|----|----|----|-----------|
| Pair.swap | permissionless (empirical) | K-bounded, 0.3% fee | K check holds | fuzz 256 runs `assertGe(K)` + no-fee reverts |
| Pair.mint (LP issuance) | permissionless | deposit-backed | reads real balances | add/remove no-profit fuzz |
| Pair.burn | needs owned LP | proportional | — | no-over-withdraw fuzz; reverts w/o LP |
| Pair.skim / sync | permissionless | only excess (0) | — | skim gains 0; safe even when paused |
| Pair LP transfer + updateUserInfo hook | permissionless | moves only LP | hook ret ignored, can't move reserves | code + behavioral |
| Router swap/add/remove | permissionless | pass-through | pulls msg.sender only | router ABI has no arbitrary-`from` |
| Factory admin (owner-gated: whitelist/breaker/feeTo; createPair permissionless) | onlyOwner EOA / open createPair | none move reserves; createPair only makes empty pair | — | **pair has no reserve-moving admin fn**; owner = pause/fee/hook only |
| Pair pause/unpause | onlyBreaker EOA | freeze | — | griefing only (§8 out of scope) |
| WEMIX$.mint (backing) | needs registered pool | unbacked stablecoin | pool-registry guard present | not outsider-reachable (reverts random+owner) |
| Game-token mints (CROW/CROM/HYDRA/DSB) | minter role | — | — | role reverts for outsider |

**Denominator reconciliation:** exits enumerated = 10 classes over **58 pairs (identical bytecode, single sha256), 1 factory, 1 router, 1 backing token**; all 10 have all three questions answered with citations. Numerator == denominator ⇒ **verdict is COMPLETE, not partial**, for the Weswap deployment itself.

### Why the sibling's bug does NOT reproduce here (the decisive check)
The `wemix.fi-lend` incident was an **unauthorized mint of WEMIX$ via compromised owner authority** — issuance with the backing guard bypassed. The Weswap "Full Range Deposit" contracts **issue only LP tokens**, and that issuance is **deposit-backed and constant-product-enforced** (Register 6 INV-CONSERV, INV-K, INV-LP — all HOLD on the fork). The Weswap pair exposes **no admin/owner/arbitrary mint** and **no admin function that moves reserves**; the owner/breaker EOAs can only pause, set fees, gate the analytics hook, and create pairs. The guard the incident turned on (issuance-vs-backing) is **present and intact** here; it was not removed. The "old deployment with live authority" is real (the DEX is live, 55/58 pairs tradeable, holds $824k, admins are EOAs) but that authority is **structurally incapable of theft** — only of griefing.

### Kills (candidates rejected with cited evidence)
- *Direct swap/burn/skim drain* → K preserved across 256 fuzz runs; no-fee out reverts; skim gains 0. `fork/test/*`.
- *Admin drain via factory owner/breaker* → pair has no reserve-moving function reachable by factory; verified pairs are non-proxy (no EIP-1967 slot) and contain **0 real DELEGATECALL** sites (opcode-accurate scan) — no implementation-swap drain.
- *Whitelist gate on swap (heimdall-suggested)* → HALLUCINATION; empirically swap is permissionless (ANOM-4).
- *userInfoContract hook reentrancy/arbitrary-callee* → hook is a low-level call with ignored return that cannot move reserves; setter is whitelist-gated and the whitelist is empty.
- *Backing compromise (WEMIX$ mint → drain pools)* → WEMIX$ mint not outsider-reachable; the big value ($587k USDC.e) sits in USDC.e/**game-token** pairs that hold no WEMIX$; WEMIX$↔real-asset bridges (pairs 1,47) are **paused**; residual WEMIX$→real routes pass through dust pairs (max extractable ≈ tens of dollars). Game tokens paired with USDC.e are all mint-role-gated.
- *Router abusing stale user approvals* → router pulls only from `msg.sender` (no arbitrary-`from` in ABI).
- *Flash-swap value extraction* → callback path re-checks K; no-repay reverts.

### Null Report — the three places a missed bug most likely lives (ranked by cost-if-wrong)
1. **The WEMIX$ (lend sibling) pool-registration authorization** (OQ-1, ~cost = WEMIX$-paired pools' real side, contained to low-hundreds-$ by paused bridges, but principle matters). I proved outsiders can't mint today (reverts for random *and* owner) but could not read verified source of the bespoke pool registry (wemixscan egress-blocked; Sourcify empty). *Settle it:* obtain wemixscan verified source or a clean decompile of 0x8e81…'s registry and confirm no permissionless `addPool`.
2. **An existing `userInfoContract` instance behaving maliciously during an LP transfer** (55 distinct hook contracts, not individually audited). I showed the hook cannot move *pair* reserves and its setter is locked, but I did not audit each hook's own logic for a read-only-reentrancy that some *external* consumer might price off. *Settle it:* enumerate consumers that read pair reserves/LP mid-transfer (the lend market is the obvious one, and it is drained/dead).
3. **Token-specific semantics on the ~50 exotic pool tokens** (rebasing/hooks/double-entry). I fuzzed a 6/18-decimal pair and the K-invariant held generically (identical bytecode), and skim proved no cached-reserve drift at the pin, but I did not per-token test all 46 tokens for an ERC-777-style transfer hook that could reenter a swap. *Settle it:* per-token `supportsInterface(ERC777)` / transfer-hook probe + a swap fuzz on each.

---

## 3. Uncovered exposure (out of scope, but the true residual risk — stated so "clean" is not read as "safe")
- **EOA admin keys.** Factory owner (0x2c40…), breaker (0x95Fb…), and WEMIX$ owner (0x7a90…) are all EOAs. A key compromise (the exact mechanism of the 2026-07-26 sibling hack) would let the holder **pause/freeze** the DEX (griefing) and, via the WEMIX$ owner, **mint WEMIX$** — but neither yields theft of the $824k here (pair has no admin drain; WEMIX$ bridges to real value are paused). Private-key/signer compromise is explicitly outside what this on-chain-logic method can find (§8).
- **WEMIX$ is a compromised asset.** Its supply still carries the +5.23M unbacked mint from the hack; some pairs hold it. Its value-integrity is a separate protocol's problem. The Full Range Deposit's exposure to it is **contained** (dust/paused bridges) and its dominant value is not denominated in WEMIX$.
- **$73k WWEMIX is frozen** in paused pair 1 (WWEMIX/WEMIX$): recoverable only by the breaker; frozen ≠ stolen, and not outsider-reachable.

## 4. Off-chain dependencies the safety rests on
- The three EOA admin keys (above) — their custody is the system's real trust anchor.
- WEMIX3.0 validators / the `api.wemix.com` RPC used for all live reads (block/timestamp semantics assumed standard EVM).
- The maintainers' decision to keep the WEMIX$↔real-asset bridge pairs (1,6,47) paused — an off-chain operational choice that currently contains the WEMIX$ compromise.

## 5. Evidence / reproduction
- Ledgers: `ledger_0[1-9]_*.md`. Pinned state: `PINNED.md`. Live re-read: `evidence/head_reread.json`.
- Fork tests (all pass): `fork/test/Probe.t.sol`, `Invariants.t.sol`, `FlashPause.t.sol`, `PausedLeak.t.sol`.
- Decompilations: `decompile/{WEMIXD,PAIR,ROUTER}/`. Pairs/tokens: `evidence/pairs.json`, `evidence/tokmeta.json`.
- Re-runnable command log: `commands.sh`; claim→file map: `manifest.json`.
