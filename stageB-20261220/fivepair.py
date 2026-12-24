"""Check the size-four and size-five row alternative. See FIVEPAIR.md."""
from coupled import *
from functools import cache

A=cores[0]
B=A|parse('045')
small=orbit(A)|orbit(B)
assert len(small)==390
assert small==orbit(A)|{a|{t} for a in orbit(A) for t in T if U-t not in a}
def key(p):return tuple(sorted(pairs6.index(tuple(sorted((i,k)))) for i,k in enumerate(p)))
ps=list({key(p):p for p in permutations(V)}.items())
idx={u:j for j,(u,p) in enumerate(ps)}
@cache
def move(p,j):
 return 1<<idx[tuple(sorted(pairs6.index(tuple(sorted((p[i],p[k])))) for a in ps[j][0] for i,k in [pairs6[a]]))]
def check():
 edges={f:set() for f in small}
 maps={}
 path=Path(__file__).with_suffix('.txt')
 dual=iter(path.with_name('fiveface.txt').read_text().splitlines())
 counts=Counter()
 for line,row in zip(path.read_text().splitlines(),rows([A,B]),strict=True):
  i,j,f,h,n,v=row
  a,b,c,cat,*entries=line.split()
  assert (int(a),int(b),int(c))==(i,j,code(h))
  counts[cat]+=1
  w=list(map(int,entries))
  if cat!='ok':
   assert len(w)==33
   values=[sum(w[k] for k in u) for u in v]
   goal=sum(x*y for x,y in zip(w,target))
   assert min(values)>=0
   if cat=='mass':
    assert goal<0
    continue
   assert cat=='face' and goal==0
   live=[u for u,x in zip(v,values) if x==0]
   def fails(side,fam):
    hit={tuple(sorted((*pairs6[e],u[6+side]-21-6*side))) for u in live for e in u[:6]}
    return any(tuple(sorted(t)) not in hit for t in fam) or not any(all(tuple(sorted((k,k,s))) in hit for k in V) for s in V)
   assert fails(0,f) or fails(1,h)
   continue
  assert len(w)==len(v) and min(w)>=0 and sum(w)>0
  assert all(6*sum(x*u.count(k) for u,x in zip(v,w))==sum(w)*target[k] for k in range(33))
  a,b,c,*w=map(int,next(dual).split())
  assert (a,b,c)==(i,j,code(h)) and len(w)==33
  assert sum(x*y for x,y in zip(w,target))==0
  allowed=set()
  for u in v:
   cost=sum(w[l] for l in u)
   assert cost>=0
   if not cost:allowed.add((idx[u[:6]],u[6]-21,u[7]-27))
  for p in permutations(V):
   def rel(g):return frozenset(frozenset(p[k] for k in t) for t in g)
   a,d=rel(f),rel(h)
   edges[a].add(d);edges[d].add(a)
   x,y=[0]*6,[0]*6
   for j0,s,t in allowed:
    mm=move(p,j0);x[p[s]]|=mm;y[p[t]]|=mm
   for e,r in [((a,d),x),((d,a),y)]:
    if e in maps:r=[i&j for i,j in zip(r,maps[e])]
    maps[e]=r
 assert next(dual,None)==None
 print(counts)
 return edges,maps

def rows(types):
 for i,f in enumerate(types):
  l=tagp(f)
  for j,g in enumerate(types[i:],i):
   for h,n in orbs(f,orbit(g)):
    yield i,j,f,h,n,vs(l,h)

edges,maps=check()
cover={t:{f for f in small if t in f} for t in T}
def rec(chosen,pool,missing):
 if not missing:
  yield chosen
  return
 need=min((pool&cover[t] for t in sorted(missing,key=T.index)),key=len)
 for f in sorted(need,key=code):
  pool=pool-{f}
  yield from rec(chosen+[f],pool&edges[f],missing-f)

D={f:[[] for s in V] for f in small}
for f in small:
 for j,(u,p) in enumerate(ps):
  for s in accepts(p,f):
   D[f][s].append((sum(i!=k for i,k in enumerate(p)),1<<j))
 for l in D[f]:l.sort(reverse=True)
def possible(k):
 m=(1<<len(ps))-1
 ls=[]
 for f in k:
  l=maps[f,f].copy()
  for g in k:l=[a&b for a,b in zip(l,maps[f,g])]
  mm=0
  for b in l:mm|=b
  m&=mm
  ls.append((f,l))
 for f,l in ls:
  if sum(next((v for v,b in z if b&m&r),0) for z,r in zip(D[f],l))<30:return False
 return True

def private(k):
 size=0
 for f in k:
  unique=f-set().union(*(g for g in k if g!=f))
  assert unique
  size+=len(unique)
  if any(len(t&r)==2 for t in unique for r in f):return 'cap'
 assert size>=12
 return 'saturated'

six=Counter(private(k) for k in rec([B],edges[B],set(T)-B) if len(k)==6)
assert six=={'cap':7305,'saturated':7}
print(six)
for f in [A,B]:
 results=Counter((len(k),possible(k)) for k in rec([f],edges[f],set(T)-f))
 print(len(f),len(edges[f]),sorted(results.items()))
 if f==A:assert not results
 else:assert min(n for n,ok in results if ok)>=6
from itertools import combinations_with_replacement
def tables(d):
 if len(d)==36:
  yield d
  return
 i,j=next((i,j) for i in V for j in V if (i,j) not in d)
 for k in V:
  a={(s,t):u for s,t,u in permutations((i,j,k))}
  if a.keys().isdisjoint(d):yield from tables(d|a)
def supports(d,b):
 return frozenset(frozenset((i,d[i,j],d[j,b])) for i in V for j in V if len({i,d[i,j],d[j,b]})==3)
cases=Counter()
for k in rec([B],edges[B],set(T)-B):
 if len(k)!=6 or private(k)!='saturated':continue
 marks=[]
 for f in k:
  unique=f-set().union(*(g for g in k if g!=f))
  left=U-set().union(*unique)
  assert len(left)==1
  marks.extend(left)
 if len(set(marks))<6:cases['balance']+=1
 else:
  assert all(any(e<t for t in set().union(*k)
                 if sum(t in f for f in k)==1) for e in E)
  cases['table']+=1
assert cases=={'balance':6,'table':1}
sizes=Counter(tuple(len(supports(d,b)) for b in V) for d in tables({}))
assert sizes=={(8,)*6:480}
print(cases,sizes)
