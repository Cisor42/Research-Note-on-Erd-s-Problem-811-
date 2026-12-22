"""Rooted energy-one necessary conditions. Usage and proof in ROOTED.md."""
if not __debug__:raise RuntimeError("enable assertions")
from itertools import combinations,combinations_with_replacement,permutations,product
V=range(6)
E=list(combinations_with_replacement(V,2))
def bit(i,j):return 1<<E.index(tuple(sorted((i,j))))
U0=frozenset(V)
E0=list(combinations(V,2))
ts=list(map(frozenset,combinations(V,3)))
def families():
 for f in product(*[(a,U0-a) for a in ts[:10]]):
  d=[sum(set(e)<=t for t in f) for e in E0]
  if max(d)<=3:yield f,d
def gen(k):
 sets=set()
 for p in permutations(V):
  if all(good(i,p[i],k) for i in V):sets.add(sum({bit(i,p[i]) for i in V}))
 z={0}
 for x in sets:z.update([a|x for a in z])
 return sorted(z-{0})
def good(i,j,k):
 a={i,j,k}
 return len(a)==1 or (len(a)==2 and sum(a<=t for t in F)<3) or a in F
cases={}
for f,d in families():
 ds=tuple(sum(i in t for t in f) for i in V)
 if ds==tuple(sorted(ds)):cases.setdefault((ds,ts[0] in f),f)
from functools import cache

def bits(x):
 while x:
  yield (x&-x).bit_length()-1
  x&=x-1
def union(xs):
 r=0
 for x in xs:r|=x
 return r
fs=[[g for g,d in families() if all(k!=3 or s not in e for k,e in zip(d,E0))] for s in V]
@cache
def allowed(s,t):
 return [union(1<<j for j,(u,v) in enumerate(E) if len({t,u,v})==1 or {t,u,v} in f or (len({t,u,v})==2 and sum({t,u,v}<=a for a in f)<3)) for f in fs[s]]
A=[[[allowed(s,t)[j] for t in V] for j in range(143)] for s in V]
@cache
def tests(x,s,t):return any(not x&~m for m in allowed(s,t))
def candidates(a):
 for x in gen(a):
  if any(not tests(x,s,t) for s in V for t in V if x&bit(s,t)):continue
  for j,f in enumerate(fs[a]):
   if any(x&bit(a,t) and not (x&~A[a][j][t]) for t in V):
    yield a,x,j

@cache
def perms(s):
 return {sum({bit(i,p[i]) for i in V}) for p in permutations(V) if all(good(s,i,p[i]) for i in V)}
@cache
def poss(a,j,s,t):
 return union(p for p in perms(s) if not p&~A[a][j][t])
@cache
def hit(t,y):
 return union(1<<ts.index({t,i,j}) for h in bits(y) for i,j in [E[h]] if len({t,i,j})==3)
def keep(a,x,j):
 w=[(s,t,y) for s in V for t in V if x&bit(s,t) and (y:=poss(a,j,s,t))&bit(a,t)]
 return union(bit(s,t) for s,t,y in w)==x and union(y for s,t,y in w)==2097151 and union(hit(t,y) for s,t,y in w).bit_count()==10 and len({t for s,t,y in w})==6 and len({s for s,t,y in w})==6
import ctypes as ct,sys
def arr(z):return (ct.c_uint*len(z))(*z)
lib=ct.CDLL(sys.argv[1])
oks=arr([m for s in A for f in s for m in f])
edges=arr(sum(map(list,E),[]))

def rename(p,f):
 return frozenset(frozenset(p[i] for i in t) for t in f)
idx=[{frozenset(f):j for j,f in enumerate(r)} for r in fs]
assert all(len(d)==143 for d in idx)
def groups(states):
 left=set(states)
 G=[p for p in permutations(V) if rename(p,F)==frozenset(F)]
 actions=[(p,[bit(p[i],p[j]) for i,j in E],
           [[idx[p[a]][rename(p,f)] for f in fs[a]] for a in V]) for p in G]
 for v in states:
  if v not in left:continue
  a,x,j=v
  orb={(p[a],sum(e[h] for h in bits(x)),m[a][j]) for p,e,m in actions}
  assert orb<=left
  left-=orb
  yield [v]+sorted(orb-{v})
 assert not left
def test():
 perms.cache_clear();poss.cache_clear()
 states=[v for i in V for v in candidates(i) if keep(*v)]
 print('start',len(states),flush=True)
 gs=list(groups(states))
 while gs:
  states=[g[0] for g in gs]+[v for g in gs for v in g[1:]]
  n=len(states);out=arr([0]*n)
  h=arr([hit(t,x) for a,x,j in states for t in V])
  cnt=lib.check(n,len(gs),arr([u for v in states for u in v]),oks,edges,h,out,0)
  print('pass',len(gs),cnt,flush=True)
  if cnt==len(gs):break
  gs=[g for g,k in zip(gs,out) if k]
 else:states=[]
 print('stable',len(states),flush=True)
 if not states:return
 if rid==0:
  assert len(states)==125178
  print('regular: anchor pass deferred')
  return gs
 if rid==1:
  assert len(states)==1470
  assert all(sum(i>=3 for i in (a,*E[k]))%2==0
             for a,x,j in states for k in bits(x))
  # The balanced two-block example must survive in all six colours.
  for a in V:
   x=union(bit(i,k) for i,k in E if sum(t>=3 for t in (a,i,k))%2==0)
   b=frozenset(t for t in ts if sum(i>=3 for i in t)%2==int(a>=3))
   assert (a,x,idx[a][b]) in states
  print('all parity, six model states present')
  return
 assert len(states)<=2000
 n=len(states)
 out=arr([0]*(n*n))
 lib.check(n,n,arr([u for v in states for u in v]),oks,edges,arr([hit(t,x) for a,x,j in states for t in V ]),out,1)
 def requests(i):
  a,x,j=states[i]
  near=0
  d=[0]*80
  for k,(s,z,l) in enumerate(states):
   m=out[i*n+k]
   if not m:continue
   b=1<<k;near|=b
   d[s]|=b
   for p in bits(z):d[12+p]|=b
   for t in bits(m):
    d[6+t]|=b
    d[33+E.index(tuple(sorted((s,t))))]|=b
    for p in bits(hit(t,z)):d[54+p]|=b
  return near,[d[k] for k in [*range(33),*(33+p for p in bits(x)),*(54+ts.index(g) for g in fs[a][j])]]
 near,req=zip(*(requests(i) for i in range(n)))
 def prune(pool):
  while pool:
   old=pool
   for i in bits(old):
    if any(not (r&pool) for r in req[i]):pool^=1<<i
   if old==pool:break
  return pool
 pool=(1<<n)-1
 while pool:
  old=pool
  for i in bits(pool):
   if not (1<<i)&prune(pool&near[i]):pool^=1<<i
  print(pool.bit_count(),flush=True)
  if old==pool:break

 print('final',pool.bit_count(),flush=True)

 assert not pool
if __name__=='__main__':
 seen=set()
 for rid in (1,4,0,2,6,7):
  F=list(cases.values())[rid]
  orb={rename(p,F) for p in permutations(V)}
  assert not seen&orb
  seen.update(orb)
  assert len(sys.argv)==2
  assert tuple(sum(i in t for t in F) for i in V)=={
   1:(4,4,4,6,6,6),4:(4,4,4,6,6,6),0:(5,)*6,2:(3,5,5,5,5,7),
   6:(2,4,6,6,6,6),7:(0,6,6,6,6,6)}[rid]
  if rid in (1,4):assert (ts[0] in F)==(rid==1)
  print('root',rid,len(orb),flush=True)
  test()
 assert len(seen)==428
 assert seen=={frozenset(f) for f,d in families()}
 print('verified')
