#!/usr/bin/env bash
# Re-runnable audit command log — WEMIX Full Range Deposit (Weswap V2)
set -e
export PATH="/tmp/.foundry/bin:$PATH"
export ETH_RPC_URL=https://api.wemix.com
RPC=https://api.wemix.com
PIN=121821051
R=0x80a5A916FB355A8758f0a3e47891dc288DAC2665   # router
F=0xe1F36C7B919c9f893E2Cd30b471434Aa2494664A   # factory
# 1. derive core
cast call $R "factory()(address)"                       # -> 0xe1F3..664A
cast call $R "WWEMIX()(address)"                         # -> 0x7d72..1C5f
cast call $F "allPairsLength()(uint256)"                 # -> 58
# 2. enumerate pairs / tokens / reserves / pause  (batched)
python3 enum_pairs.py
# 3. authority + live-state probes
cast call $F "owner()(address)" --block $PIN
cast call $F "breaker()(address)" --block $PIN
cast call --from 0x00000000000000000000000000000000DeaDBeef $F "addToWhitelist(address)" 0x00000000000000000000000000000000DeaDBeef --block $PIN  # revert onlyOwner
cast call --from 0x00000000000000000000000000000000DeaDBeef 0x8e81fcc2d4a3baa0ee9044e0d7e36f59c9bba9c1 "mint(address,uint256)" 0x00000000000000000000000000000000DeaDBeef 1000000000000000000000000 --block $PIN  # revert 'Address does not exist'
# 4. decompile
/tmp/heimdall decompile 0x8e81fcc2d4a3baa0ee9044e0d7e36f59c9bba9c1 --rpc-url $RPC -o decompile/WEMIXD --include-sol -d
/tmp/heimdall decompile 0x00caec2e118abc4c510440a8d1ac8565fec0180c --rpc-url $RPC -o decompile/PAIR --include-sol -d
/tmp/heimdall decompile $R --rpc-url $RPC -o decompile/ROUTER --include-sol -d
# 5. fork PoCs / invariants (all pass)
cd fork
forge test -vv --match-contract Probe
forge test -vvv --match-contract Inv       # 256-run fuzz: swap K, add/remove no-profit, no-fee reverts
forge test -vv --match-contract FlashPause # flash must repay; paused reverts; createPair
forge test -vv --match-contract PausedLeak # paused skim/sync/burn leak nothing
