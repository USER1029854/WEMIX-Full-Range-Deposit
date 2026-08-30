# Register 2 — Exits (closed set) + Q1/Q2/Q3

Every path value leaves the Weswap system or a claim is issued. 10 exit classes. Each answered.

| ID | Exit | Q1 Authorization/Identity | Q2 Amount/Backing | Q3 Check enforces invariant? | Verdict |
|----|------|---------------------------|-------------------|------------------------------|---------|
| EXIT-1 | Pair.swap(a0,a1,to,data) | permissionless (empirically: reverts INSUFFICIENT_INPUT for all, no whitelist gate) | out bounded by K: (bal0-Δ)*(bal1)*1e6 >= r0*r1*1e6 with 0.3% fee | YES — K check on measured balances; no-fee out reverts (test) | SAFE (fuzz 256 runs K non-decreasing) |
| EXIT-2 | Pair.mint(to) -> LP | permissionless | LP = min(amt0*ts/r0, amt1*ts/r1); deposit-backed | YES — reads real balances vs reserves | SAFE (add/remove no-profit fuzz) |
| EXIT-3 | Pair.burn(to) | permissionless; needs LP owned | returns proportional bal0*liq/ts, bal1*liq/ts | YES | SAFE (no over-withdraw; reverts w/o LP; blocked when paused) |
| EXIT-4 | Pair.skim(to) | permissionless | sends only (balance-reserve) | YES | SAFE (gains 0; balance==reserve) |
| EXIT-5 | Pair.sync() | permissionless | no transfer out; sets reserves=balance | N/A | SAFE |
| EXIT-6 | Pair LP transfer/transferFrom + updateUserInfo hook | permissionless | moves only LP token; hook is call w/ ignored ret | hook can't move reserves | SAFE |
| EXIT-7 | Router swap/add/removeLiquidity(+WEMIX/+permit) | permissionless; pulls via TransferHelper.transferFrom(msg.sender,...) | pass-through to pair EXIT-1/2/3 | uses msg.sender only (no arbitrary from) | SAFE |
| EXIT-8 | Factory admin: addToWhitelist, removeFromWhitelist, setBreaker(+Setter), setFeeTo(+Setter) [onlyOwner EOA]; createPair [permissionless] | onlyOwner (EOA) / onlyFeeToSetter; createPair open | none move pair reserves; createPair only makes a NEW empty pair | owner cannot drain principal; only pause/fee/hook-gate; createPair harmless | SAFE vs theft (griefing only, EOA-gated) |
| EXIT-9 | WEMIX$.mint(to,amt) [BACKING dep] | msg.sender must be registered WemixDollar pool (reverts "Address does not exist" for random+owner) | unbacked mint of stablecoin | guard present but is the sibling-hack lever (owner-registered pool) | NOT outsider-reachable; key-compromise -> out of scope §8; contained (see ANOM-2) |
| EXIT-10 | Pair.pause()/unpause() | onlyBreaker (factory.breaker, EOA) | freezes swap/mint/burn | breaker-gated | griefing only, out of scope §8 |

Denominator: 58 pairs (identical bytecode), 1 factory, 1 router, 1 backing token. All exits above hold for every pair.
