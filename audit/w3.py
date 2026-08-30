import json, urllib.request
from Crypto.Hash import keccak
RPC="https://api.wemix.com"
PIN="0x742d77b"  # 121821051
_id=0
def _rpc(method, params):
    global _id; _id+=1
    body=json.dumps({"jsonrpc":"2.0","method":method,"params":params,"id":_id}).encode()
    req=urllib.request.Request(RPC, data=body, headers={"Content-Type":"application/json"})
    for _ in range(4):
        try:
            r=json.loads(urllib.request.urlopen(req, timeout=60).read()); break
        except Exception as e:
            r={"error":str(e)}
    if isinstance(r,dict) and "error" in r: return {"error":r["error"]}
    return r["result"]
def kec(s):
    k=keccak.new(digest_bits=256); k.update(s.encode() if isinstance(s,str) else s); return k.digest()
def selector(sig): return kec(sig)[:4].hex()
def enc_addr(a): return a.lower().replace("0x","").rjust(64,"0")
def enc_uint(n): return hex(n)[2:].rjust(64,"0")
def call(to, sig, args_hex="", block=PIN):
    data="0x"+selector(sig)+args_hex
    return _rpc("eth_call",[{"to":to,"data":data}, block])
def call_raw(to,data,block=PIN): return _rpc("eth_call",[{"to":to,"data":data},block])
def dec_addr(x):
    if not x or x=="0x" or (isinstance(x,dict)): return None
    return "0x"+x[-40:]
def dec_uint(x, i=0):
    if not x or x=="0x" or isinstance(x,dict): return None
    x=x[2:]; word=x[i*64:(i+1)*64]
    return int(word,16) if word else None
def code(a,block=PIN): return _rpc("eth_getCode",[a,block])
def bal(a,block=PIN): return int(_rpc("eth_getBalance",[a,block]),16)
def storage(a,slot,block=PIN):
    s=slot if isinstance(slot,str) else hex(slot)
    return _rpc("eth_getStorageAt",[a,s,block])
def get_str(to,sig):
    r=call(to,sig)
    if isinstance(r,dict) or not r or r=="0x": 
        # try bytes32 symbol
        return None
    x=r[2:]
    try:
        # dynamic string: offset(32) len(32) data
        off=int(x[0:64],16)
        ln=int(x[64:128],16)
        data=x[128:128+ln*2]
        return bytes.fromhex(data).decode('utf-8','replace')
    except Exception:
        try: return bytes.fromhex(x).rstrip(b'\x00').decode('utf-8','replace')
        except: return None
if __name__=="__main__":
    print("chain",_rpc("eth_chainId",[]),"block",int(_rpc("eth_blockNumber",[]),16))

def batch(calls):
    # calls: list of (method, params). returns list of results (or {'error':...})
    global _id
    reqs=[]
    for m,p in calls:
        _id+=1
        reqs.append({"jsonrpc":"2.0","method":m,"params":p,"id":_id})
    body=json.dumps(reqs).encode()
    req=urllib.request.Request(RPC, data=body, headers={"Content-Type":"application/json"})
    for _ in range(4):
        try:
            arr=json.loads(urllib.request.urlopen(req, timeout=90).read()); break
        except Exception as e:
            arr=None; err=str(e)
    if arr is None: return [{"error":err}]*len(calls)
    byid={r["id"]:r for r in arr}
    out=[]
    for r in reqs:
        rr=byid.get(r["id"],{})
        out.append(rr.get("result", {"error":rr.get("error","missing")}))
    return out
def batch_call(items, block=PIN):
    # items: list of (to, sig, args_hex)
    calls=[("eth_call",[{"to":to,"data":"0x"+selector(sig)+args},block]) for (to,sig,args) in items]
    return batch(calls)
