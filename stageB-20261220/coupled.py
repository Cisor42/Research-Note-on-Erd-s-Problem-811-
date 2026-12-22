"""Common-root transport certificates. See COUPLED.md."""
if not __debug__:raise RuntimeError('enable assertions')
from itertools import permutations,combinations,product
V=range(6);T=list(map(frozenset,combinations(V,3)));E=list(map(frozenset,combinations(V,2)));U=frozenset(V)
def orbit(f):
 return {frozenset(frozenset(p[i] for i in t) for t in f) for p in permutations(V)}
def parse(s):return frozenset(frozenset(map(int,t)) for t in s.split())
cores=[parse(s) for s in ('024 035 125 134','015 024 034 123 124 134','014 015 023 025 034 123 124','012 013 014 023 024 034 123 124 134 234')]


def accepts(p,f):
 return [s for s in V if all(i==k or s==i or s==k or {i,k,s} in f for i,k in enumerate(p))]
def tagp(f):
 return [(p,s) for p in permutations(V) for s in accepts(p,f)]
from collections import Counter
def orbs(f,gs):
 def rel(p,g):return frozenset(frozenset(p[i] for i in t) for t in g)
 group=[p for p in permutations(V) if rel(p,f)==f]
 left=set(gs)
 for g in sorted(gs,key=lambda g:sum(1<<T.index(t) for t in g)):
  if g not in left:continue
  orb={rel(p,g) for p in group}
  left-=orb
  yield g,len(orb)
from itertools import combinations_with_replacement
pairs6=list(combinations_with_replacement(V,2))
def vs(l,g):
 return sorted(set(tuple(sorted(pairs6.index(tuple(sorted((i,k)))) for i,k in enumerate(p)))+(21+s,27+t) for p,s in l for t in accepts(p,g)))

target=[1+(i!=k) for i,k in pairs6]+[1]*12
from math import gcd,lcm
def classify(v,f,g):
 a=[[u.count(k) for k in range(33)] for u in v]
 n=len(v);m=33
 h=[[x[i] for x in a]+[int(i==j) for j in range(m)]+[target[i]] for i in range(m)]
 b=list(range(n,n+m));den=1
 def maximise(c,cols):
  nonlocal den
  r=[den*x for x in c]+[0]
  for i,j in enumerate(b):
   if c[j]:r=[x-c[j]*y for x,y in zip(r,h[i])]
  history=set()
  while True:
   if tuple(b) in history:bland=True
   else:bland=False;history.add(tuple(b))
   j=next((j for j in cols if r[j]>0),None) if bland else max(cols,key=r.__getitem__)
   if j is None or r[j]<=0:return r
   i=None
   for l,u in enumerate(h):
    if u[j]>0 and (i is None or (u[-1]*h[i][j],b[l])<(h[i][-1]*u[j],b[i])):i=l
   assert i!=None
   b[i]=j;p=h[i];z=p[j]
   for l,u in enumerate(h+[r]):
    if l==i:continue
    y=u[j]
    if y:row=[(z*d-y*e)//den for d,e in zip(u,p)]
    elif z!=den:row=[(z*d)//den for d in u]
    else:continue
    if l==m:r=row
    else:h[l]=row
   den=z
 cols=list(range(n+m))
 r=maximise([0]*n+[-1]*m,cols)
 def dot(a,b):return sum(x*y for x,y in zip(a,b))
 if r[-1]:
  w=[-den-x for x in r[n:-1]]
  assert dot(w,target)<0 and all(dot(w,u)>=0 for u in a)
  return 'mass',w
 proof=[];live=set();den1=den
 cols=[j for j in cols if r[j]==0]
 def add():
  d={j:h[i][-1] for i,j in enumerate(b) if h[i][-1]}
  assert all(j<n and c>0 for j,c in d.items())
  assert all(sum(a[j][k]*c for j,c in d.items())==den*target[k] for k in range(m))
  live.update(d);proof.append((den,d))
 def full():
  for k,fam in enumerate((f,g)):
   seen={tuple(sorted((*pairs6[i],v[j][6+k]-21-6*k))) for j in live for i in v[j][:6]}
   if any(tuple(sorted(t)) not in seen for t in fam):return False
   if not any(all(tuple(sorted((i,i,s))) in seen for i in V) for s in V):return False
  return True
 add()
 while not full():
  c=[int(j not in live) for j in range(n)]+[0]*m
  r2=maximise(c,cols)
  if r2[-1]==0:
   w=[-x for x in r2[n:-1]]
   for j,u in enumerate(a):
    if dot(w,u)<den*c[j]:
     w=[x+(-dot(w,u)+den)*(-den1-y) for x,y in zip(w,r[n:-1])]
   assert dot(w,target)==0 and all(dot(w,u)>=c[j] for j,u in enumerate(a))
   return 'face',w
  old=len(live);add();assert len(live)>old
 r=lcm(*(z for z,d in proof))
 return 'ok',[sum(d.get(j,0)*(r//z) for z,d in proof) for j in range(n)]
from pathlib import Path
import sys
def code(f):return sum(1<<T.index(t) for t in f)
def fmt(f):return ' '.join(''.join(map(str,sorted(t))) for t in sorted(f,key=T.index))
def rows():
 for i,f in enumerate(cores):
  l=tagp(f)
  for j,g in enumerate(cores[i:],i):
   for h,n in orbs(f,orbit(g)):
    yield i,j,f,h,n,vs(l,h)
def emit(path):
 with path.open('x') as stream:
  for i,j,f,h,n,v in rows():
   cat,w=classify(v,f,h)
   d=gcd(*w)
   print(i,j,code(h),cat,*(x//d for x in w),file=stream)
   if cat=='ok':print(i,j,n,fmt(h),flush=True)

def verify(path):
 lines=iter(path.read_text().splitlines())
 seen=[set() for f in cores]
 counts=Counter()
 for i,j,f,h,n,v in rows():
  a,b,c,cat,*entries=next(lines).split()
  assert (int(a),int(b),int(c))==(i,j,code(h))
  counts[cat]+=1
  w=list(map(int,entries))
  if cat=='ok':
   assert len(w)==len(v) and min(w)>=0 and sum(w)>0
   assert all(6*sum(x*u.count(k) for u,x in zip(v,w))==sum(w)*target[k] for k in range(33))
   live=[u for u,x in zip(v,w) if x]
  else:
   assert len(w)==33
   values=[sum(w[k] for k in u) for u in v]
   goal=sum(x*y for x,y in zip(w,target))
   assert min(values)>=0
   if cat=='mass':
    assert goal<0
    continue
   assert cat=='face' and goal==0
   live=[u for u,x in zip(v,values) if x==0]
  for side,fam in enumerate((f,h)):
   hit=set()
   for u in live:
    tag=u[6+side]-21-6*side
    for e in u[:6]:
     hit.add(tuple(sorted((*pairs6[e],tag))))
   if any(tuple(sorted(t)) not in hit for t in fam):break
   if not any(all(tuple(sorted((k,k,s))) in hit for k in V) for s in V):break
  else:
   assert cat=='ok'
   for p in permutations(V):
    pf=frozenset(frozenset(p[k] for k in t) for t in f)
    ph=frozenset(frozenset(p[k] for k in t) for t in h)
    if pf==f:seen[i].add(ph)
    if ph==cores[j]:seen[j].add(pf)
   continue
  assert cat=='face'
 assert next(lines,None)==None
 print('certificates',counts)
 for i,neighbours in enumerate(seen):
  covered=set().union(*neighbours)
  sizes=[len(neighbours&orbit(g)) for g in cores]
  assert sizes==[[2,0,0,0],[0,1,2,0],[0,2,3,0],[0,0,0,6]][i]
  assert len(covered)==[8,15,16,20][i]
  if i==0:assert neighbours=={cores[0],frozenset(U-t for t in cores[0])}
  print(i,sizes,len(covered),fmt(set(T)-covered))
  if i==3:assert neighbours==orbit(cores[i])
  else:assert len(covered)<20
if __name__=='__main__':
 path=Path(__file__).with_suffix('.txt')
 if sys.argv[1:]==['--emit']:emit(path)
 else:assert len(sys.argv)==1
 verify(path)
