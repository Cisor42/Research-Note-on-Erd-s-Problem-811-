"""Exact obstruction for the global P5 family at E=1. See CLASS3.md."""
from itertools import combinations_with_replacement,permutations,product
V=range(6)
E=list(combinations_with_replacement(V,2))
import sys
if not __debug__:raise RuntimeError('use assertions')
def bit(i,j):return 1<<E.index(tuple(sorted((i,j))))

F={'013','024','035','045','125','134','145','234','235','345'}
def good(i,j,k):
    a=set([i,j,k])
    return len(a)==1 or len(a)==2 and min(a)<3 or ''.join(map(str,sorted([i,j,k]))) in F
def gen(k):
    sets=set()
    for p in permutations(V):
        if all(good(i,p[i],k) for i in V):sets.add(sum({bit(i,p[i]) for i in V}))
    z={0}
    for x in sets:z.update([a|x for a in z])
    return sorted(z-{0})
U=[gen(k) for k in V]
import ctypes as ct,os
from functools import reduce
from operator import or_
lib=ct.CDLL(os.path.abspath(sys.argv[1]))
def arr(x):return (ct.c_uint*len(x))(*x)
lib.setup(arr(sum(map(list,E),[])))
diag=sum(bit(i,i) for i in V)
def maximal(l):
    return sorted({reduce(or_,[v for v in l if v&~diag==k]) for k in {x&~diag for x in l}})
states=[maximal(l) for l in U]
from itertools import combinations
U0=frozenset(V)
E0=list(combinations(V,2))
ts=list(map(frozenset,combinations(V,3)))
def families():
    for f in product(*[(a,U0-a) for a in ts[:10]]):
        d=[sum(set(e)<=t for t in f) for e in E0]
        if max(d)<=3:yield f,d
@__import__('functools').cache
def allowed(s,t):
    p=[]
    for f,d in families():
        if any(k==3 for k,e in zip(d,E0) if s in e):continue
        m=0
        for j,(u,v) in enumerate(E):
            if len({t,u,v})==3 and {t,u,v} not in f:continue
            if len({t,u,v})==2 and sum({t,u,v}<=a for a in f)==3:continue
            m|=1<<j
        p.append(m)
    return p
def possible(x):
    return all(any((not (x&~m)) for m in allowed(s,t)) for j,(s,t) in enumerate(E) if x>>j&1 and s!=t) and all(any((not (x&~m)) for m in allowed(t,s)) for j,(s,t) in enumerate(E) if x>>j&1 and s!=t)
assert all(len(allowed(s,t))==143 for s in V for t in V)
farr=arr([m for s in V for t in V for m in allowed(s,t)])
states=[[x for x in l if possible(x&~diag)] for l in states]
for mode in (0,1):
    if mode:
        states=[[s for s in l if any(s&~diag==x&~diag for x in states[i]) and all(any(not s&~m for m in allowed(a,b)) and any(not s&~m for m in allowed(b,a)) for k,(a,b) in enumerate(E) if s>>k&1)] for i,l in enumerate(U)]
    for _ in range(10):
        kill=[set() for i in V]
        for a,b,c in combinations_with_replacement(V,3):
            if not good(a,b,c) or (not mode and a==b==c):continue
            colors=(a,b,c)
            ls=[[x for x in states[t] if x&bit(u,v)] for t,u,v in ((a,b,c),(b,a,c),(c,a,b))]
            assert max(map(len,ls))<=2048
            out=arr([0]*6144)
            lib.check(*map(arr,ls),*map(len,ls),out,bit(a,b),farr,a,b,c,None,None,mode)
            for j,t in enumerate(colors):
                if mode or colors[(j+1)%3]!=colors[(j+2)%3]:
                    kill[t].update(x for k,x in enumerate(ls[j]) if not out[2048*j+k])
        print('masks',mode,*map(len,states),flush=True)
        if not any(kill):break
        states=[[x for x in s if x not in k] for s,k in zip(states,kill)]
ids={(i,x):k for k,(i,x) in enumerate((i,x) for i,l in enumerate(states) for x in l)}
N=len(ids)
lib.setfeat(arr([1<<ts.index({i,j,k}) if len({i,j,k})==3 else 0 for i in V for j,k in E]))
full=(1<<143)-1
need=[[sum(1<<i for i,f in enumerate(fs) if t in f) for t in ts] for s in V for fs in [[g for g,d in families() if all(k!=3 or s not in e for k,e in zip(d,E0))]]]
live=[full]*N
def bitsword(n):return [(n>>(32*l))&0xffffffff for l in range(5)]
def read(k):return sum(D[k+l]<<(l*32) for l in range(5))
for _ in range(20):
    D=arr([v for n in live for v in bitsword(n)+[0]*310])
    count=0
    for a,b,c in combinations_with_replacement(V,3):
        if not good(a,b,c):continue
        ts3=(a,b,c);ls=[[x for x in states[t] if live[ids[t,x]] and x&bit(u,v)] for t,u,v in ((a,b,c),(b,a,c),(c,a,b))]
        assert max(map(len,ls))<=2048
        idxs=arr([v for t,l in zip(ts3,ls) for v in [ids[t,x] for x in l]+[0]*(2048-len(l))])
        count+=lib.check(*map(arr,ls),*map(len,ls),arr([0]),bit(a,b),farr,a,b,c,D,idxs,2)
    old=live.copy()
    for (t,x),n in ids.items():
        if not live[n]:continue
        for j in range(62):
            if j<21 and not x>>j&1:continue
            live[n]&=read(n*315+5*(1+j))|(full^need[t][j-42] if j>=42 else 0)
    print(count,sum(v.bit_count() for v in live),[sum(bool(live[ids[i,x]]) for x in l) for i,l in enumerate(states)],flush=True)
    if old==live or not any(live):break

fs=[[g for g,d in families() if all(k!=3 or s not in e for k,e in zip(d,E0))] for s in V]
labels=[(s,x,j) for (s,x),n in ids.items() for j in range(143) if live[n]>>j&1]
# A high edge of colour 3 reached also through 4 and 5.
# Symmetric pair matrices decompose into symmetrized permutations.
ps=sorted(set(tuple(sorted(E.index(tuple(sorted((i,p[i])))) for i in V)) for p in permutations(V)))
assert len(ps)==388
FF=[t for t in ts if ''.join(map(str,sorted(t))) in F]
def column(s,t,p,f):
    # Every coordinate has required mean zero.
    col=[6*int(i==s)-1 for i in range(5)]+[6*int(i==t)-1 for i in range(5)]
    col.extend(3*p.count(i)-1 for i,e in enumerate(E) if e[0]!=e[1])
    for c,family in ((s,FF),(t,f)):
        for r in family:
            col.append(3*p.count(E.index(tuple(sorted(r-{c}))))-1 if c in r else -1)
    assert len(col)==45
    return tuple(col)
def columns(j):
    result=set()
    for s,y,k in labels:
        for t in V:
            if not (y&bit(3,t)) or y&~allowed(3,t)[j] or not (bit(4,5)&allowed(s,t)[k]):continue
            for p in ps:
                if all(y>>i&1 for i in p):
                    result.add(column(s,t,p,fs[3][j]))
    return sorted(result)

# Sparse integer separating functionals, zero-based coordinates.
dual={
    50:{7:4,15:-4,17:4,20:4,22:5,23:3,24:1,27:-3,28:-3,30:-5,31:3,32:-5,33:-3,34:-1,36:-4,37:4,38:-4},
    85:{4:-1,7:2,11:-2,14:2,21:2,22:1,23:3,27:-3,28:2,30:-1,31:-1,32:-1,33:-3,36:-2,37:-2,38:2},
    115:{13:1,14:2,15:-2,17:-1,20:-1,24:1,26:1,28:-1,31:-1}
}
cases=sorted({j for a,x,j in labels if a==3 and x&bit(4,5)})
assert cases==sorted(dual)
for j in cases:
    cols=columns(j)
    vals=[sum(col[k]*v for k,v in dual[j].items()) for col in cols]
    print('family',j,'columns',len(cols),'minimum',min(vals))
    assert min(vals)>0
