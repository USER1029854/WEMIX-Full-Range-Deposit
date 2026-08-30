import w3, json
F="0xe1F36C7B919c9f893E2Cd30b471434Aa2494664A"
n=w3.dec_uint(w3.call(F,"allPairsLength()"))
print("allPairsLength:",n)
# 1) all pair addresses
pr=w3.batch_call([(F,"allPairs(uint256)",w3.enc_uint(i)) for i in range(n)])
paddr=[w3.dec_addr(x) for x in pr]
# 2) token0/token1/reserves/totalSupply for each
items=[]
for p in paddr:
    items += [(p,"token0()",""),(p,"token1()",""),(p,"getReserves()",""),(p,"totalSupply()","")]
res=w3.batch_call(items)
pairs=[]
toks=set()
for k,p in enumerate(paddr):
    t0=w3.dec_addr(res[4*k]); t1=w3.dec_addr(res[4*k+1])
    rr=res[4*k+2]; r0=w3.dec_uint(rr,0); r1=w3.dec_uint(rr,1)
    ts=w3.dec_uint(res[4*k+3])
    pairs.append({"i":k,"pair":p,"t0":t0,"t1":t1,"r0":r0,"r1":r1,"ts":ts})
    toks.add(t0); toks.add(t1)
# 3) token metadata
toks=[t for t in toks if t]
mi=[]
for t in toks: mi += [(t,"symbol()",""),(t,"decimals()","")]
mr=w3.batch_call(mi)
tm={}
for k,t in enumerate(toks):
    symraw=mr[2*k]
    sym="?"
    if isinstance(symraw,str) and symraw!="0x":
        x=symraw[2:]
        try:
            off=int(x[0:64],16); ln=int(x[64:128],16); sym=bytes.fromhex(x[128:128+ln*2]).decode('utf-8','replace')
        except Exception:
            try: sym=bytes.fromhex(x).rstrip(b'\x00').decode('utf-8','replace')
            except: sym="?"
    dec=w3.dec_uint(mr[2*k+1]) or 18
    tm[t]={"sym":sym,"dec":dec}
json.dump(pairs, open("evidence/pairs.json","w"), indent=1)
json.dump(tm, open("evidence/tokmeta.json","w"), indent=1)
for pd in pairs:
    m0=tm[pd["t0"]]; m1=tm[pd["t1"]]
    a=pd["r0"]/10**m0["dec"] if pd["r0"] else 0
    b=pd["r1"]/10**m1["dec"] if pd["r1"] else 0
    print(f"{pd['i']:2d} {pd['pair']} {m0['sym']:>10}/{m1['sym']:<10} r0={a:,.2f} r1={b:,.2f}")
print("tokens:",len(tm))
