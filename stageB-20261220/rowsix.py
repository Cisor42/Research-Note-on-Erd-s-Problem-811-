"""All-five row exclusion. See ROWSIX.md. Import replays the prerequisites."""
from fivepair import B, V, T, ps, pairs6, edges, maps, target, orbit, code
from itertools import permutations, combinations
from functools import cache
from collections import Counter

families=orbit(B)
adj={f:(edges[f]&families)-{f} for f in families}
def maximal(K,P,X):
 if not P:
  if not X:yield K
  return
 u=max(P|X,key=lambda v:len(P&adj[v]))
 for f in P-adj[u]:
  yield from maximal(K|{f},P&adj[f],X&adj[f])
  P=P-{f};X=X|{f}
def cliques(f):
 for k in maximal({f},adj[f],set()):
  if len(set().union(*k))==20:yield k
def inequivalent():
 seen=set()
 anchored=list(cliques(B))
 print('covering maximal cliques at B',len(anchored),flush=True)
 for k in anchored:
  if frozenset(k) in seen:continue
  for p in permutations(V):
   if frozenset(frozenset(p[i] for i in t) for t in B) not in k:continue
   seen.add(frozenset(frozenset(frozenset(p[i] for i in t) for t in f) for f in k))
  yield k

ks=list(inequivalent())
print('representatives',len(ks),flush=True)
stats=Counter()
ALL=(1<<len(ps))-1
cross=[sum(1<<i for i,(u,p) in enumerate(ps) if e in u) for e in range(21)]
off=[sum(1<<i for i,(u,p) in enumerate(ps) if sum(a!=k for a,k in enumerate(p))>=n) for n in range(7)]
def mask(f,k):
 l=[ALL]*6
 for g in k:
  l=[a&b for a,b in zip(l,maps[f,g])]
 return l

from functools import reduce
import operator
def OR(z):return reduce(operator.or_,z,0)
def AND(z):return reduce(operator.and_,z,ALL)
def coverall(k):return len(set().union(*k))==20
def bits(m):
 while m:
  yield (m&-m).bit_length()-1
  m&=m-1
@cache
def shrink(m):
 if not m:return 0
 u=[(i,ps[i][0]) for i in bits(m)]
 w=[0]*21
 for _ in range(60):
  val=[w[a]+w[b]+w[c]+w[d]+w[e]+w[f] for i,(a,b,c,d,e,f) in u]
  a=min(val);b=sum(x*y for x,y in zip(w,target))
  if 6*a>b:return 0
  if 6*a==b and max(val)>a:return shrink(sum(1<<i for (i,_),v in zip(u,val) if v==a))
  for j in u[val.index(a)][1]:w[j]+=6
  for j in range(21):w[j]-=target[j]
 return m
def tail(k,m,L):
 stats['exact pools']+=1
 def ranges(p):
  r=[sum(1<<j for j,f in enumerate(k) if L[f][i]>>p&1) for i in V]
  return [(b&~OR(r[:i]+r[i+1:]),b) for i,b in enumerate(r)]
 rr={p:ranges(p) for p in bits(m)}
 def compat(p,q):
  return all(not(a!=d and a&d==d or c!=b and c&b==b) for a,b in rr[p] for c,d in rr[q])
 G={p:sum(1<<q for q in bits(m) if compat(p,q)) for p in bits(m)}
 need=cross+[r for f in k for r in L[f]]
 for f in k:
  for t in f:need.append(OR(L[f][s]&cross[pairs6.index(tuple(sorted(t-{s})))] for s in t))
 for f,g in combinations(k,2):
  need.append(OR(L[f][s]&L[g][t] for s in V for t in V if s!=t))
 @cache
 def extend(m,chosen):
  m=shrink(m)
  if chosen&~m:return False
  if not m:return False
  u=min((r&m for r in need if not r&chosen),key=int.bit_count,default=None)
  if u is None:
   stats['covered mask branches']+=1
   if any(sum((r&m).bit_count() for r in l)>m.bit_count() for l in L.values()):
    raise AssertionError(('mixed',len(k),m.bit_count()))
   C={tuple(next(i for i in V if l[i]>>p&1) for l in L.values()) for p in bits(m)}
   if len(C)<len(k):return False
   def fit(rows):
    i=len(rows)
    if i==len(k):return True
    for r in C:
     if r in rows:continue
     if any(r[j]!=s[i] for j,s in enumerate(rows)):continue
     if fit(rows+[r]):return True
    return False
   if fit([]):raise AssertionError(('table',len(k),len(C)))
   return False
  for p in bits(u):
   if extend(m&G[p],chosen|(1<<p)):return True
   m^=1<<p
  return False
 return extend(m,0)
def branch(k,chosen):
 global nodes
 nodes+=1
 if not coverall(k):return False
 mm={f:mask(f,chosen|{f}) for f in k}
 m=AND(OR(mm[f]) for f in chosen)
 while True:
  m&=AND(OR(mm[f][s] for f in k) for s in V)
  m=shrink(m)
  if not all(m&b for b in cross):return False
  if len(chosen)>=3:
   L={f:tuple(b&m for b in mm[f]) for f in k}
   single=[]
   for f in chosen:
    l=L[f]
    for i in V:
     force=l[i]&~OR(l[:i]+l[i+1:])
     single.append((force,l[i]))
   m0=m
   for a,b in single:
    if a:
     for _,d in single:
      if not d&~a:m&=~(a&~d)
   if m!=m0:continue
   Q={f:m for f in k}
   while True:
    change=False
    for f in k:
     q=Q[f]
     for g in chosen:
      q&=OR(a for a,b in zip(L[g],L[f]) if b&Q[g])
     if q!=Q[f]:change=True;Q[f]=q
     if not q and f in chosen:return False
    if not change:break
   mm0=OR(Q.values())
   if mm0!=m:
    m=mm0
    if not m:return False
    continue
   if not all(Q.values()):
    k={f for f in k if Q[f]}
    if not coverall(k):return False
    continue
  def good(f):
   masks=[r&m for r in mm[f]]
   u=OR(masks)
   if not all(u&b for b in cross):return False
   if not all(masks):return False
   if sum(next(i for i in range(6,-1,-1) if off[i]&r) for r in masks)<30:return False
   return all(any(masks[s]&cross[pairs6.index(tuple(sorted(t-{s})))] for s in t) for t in f)
  kk={f for f in k if good(f)}
  if not chosen<=kk or not coverall(kk):return False
  if kk==k:break
  k=kk
 if k==chosen:return len(k)>6 and tail(k,m,L)
 if coverall(chosen):
  f=min(k-chosen,key=code)
  return branch(k,chosen|{f}) or branch(k-{f},chosen)
 missing=set(T)-set().union(*chosen)
 need=min(({g for g in k if t in g} for t in sorted(missing,key=T.index)),key=len)
 for f in sorted(need,key=code):
  if branch(k,chosen|{f}):return True
  k=k-{f}
 return False
nodes=0
for k in ks:
 assert not branch(k,set())
print(nodes,stats)
print('all-five excluded')
