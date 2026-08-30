#!/usr/bin/env bash
# Verify every manifest-referenced file exists & is non-empty; count deployment-behavior claims on reference-only.
cd "$(dirname "$0")"
fail=0
echo "== path existence check =="
python3 - <<'PY'
import json,os,sys
m=json.load(open("manifest.json"))
bad=0; refonly=0
for claim,meta in m["claims"].items():
    tag=meta["tag"]
    for f in meta["files"]:
        ok = os.path.exists(f) and os.path.getsize(f)>0
        if not ok:
            print("MISSING/EMPTY:",f,"  <=",claim[:50]); bad+=1
    # a claim about deployed BEHAVIOR must not rest on 'reference' alone
    if tag=="reference" and not claim.startswith(("CONTEXT:","LEAD:")):
        print("REFERENCE-ONLY BEHAVIOR CLAIM:",claim[:60]); refonly+=1
print(f"\nmissing_or_empty={bad}")
print(f"deployment_behavior_claims_on_reference_only={refonly}  (MUST be 0)")
sys.exit(1 if (bad or refonly) else 0)
PY
