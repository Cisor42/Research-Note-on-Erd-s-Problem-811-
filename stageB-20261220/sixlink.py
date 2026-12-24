"""Replay six-support certificates and the odd-cycle tests in SIXLINK.md."""
if not __debug__:raise RuntimeError('enable assertions')
from coupled import *
A=cores[0]
small=orbit(A)
five={f|{t} for f in small for t in T if t not in f and U-t not in f}
six={f|{t} for f in five for t in T if t not in f and U-t not in f}|orbit(cores[1])
def reps(fs):
 left=set(fs)
 while left:
  f=min(left,key=code);yield f
  left-=orbit(f)
R=list(reps(six))
S=[A,A|parse("045")]+R
def walk():
 for i in [0,1,7,3,2,4,5,6]:
  f=S[i];l=tagp(f)
  for j in range(2,8):
   if i>=2 and (len(orbit(S[j])),j)<(len(orbit(f)),i):continue
   for g,n in orbs(f,orbit(S[j])):
    yield i,j,g,n,vs(l,g)
def emit(path):
 with path.open('x') as stream:
  for i,j,g,n,v in walk():
   cat,w=classify(v,S[i],g)
   d=gcd(*w)
   print(i,j,code(g),cat,*(x//d for x in w),file=stream,flush=True)

def verify(path):
 counts=Counter()
 sizes=Counter()
 lines=iter(path.read_text().splitlines())
 for i,j,g,n,v in walk():
  a,b,num,kind,*values=next(lines).split()
  assert (int(a),int(b),int(num))==(i,j,code(g))
  w=list(map(int,values))
  counts[kind]+=1
  if kind=='ok':
   assert len(w)==len(v) and min(w)>=0 and sum(w)>0
   assert all(6*sum(x*u.count(k) for x,u in zip(w,v))==sum(w)*target[k] for k in range(33))
   live=[u for u,x in zip(v,w) if x]
   sizes[i,j]+=n
  else:
   assert len(w)==33
   z=[sum(w[k] for k in u) for u in v]
   goal=sum(x*y for x,y in zip(w,target))
   assert min(z)>=0
   if kind=='mass':
    assert goal<0
    continue
   assert kind=='face' and goal==0
   live=[u for u,x in zip(v,z) if not x]
  def valid(side,f):
   hits={tuple(sorted((*pairs6[e],u[6+side]-21-6*side))) for u in live for e in u[:6]}
   return all(tuple(sorted(t)) in hits for t in f) and any(
     all(tuple(sorted((k,k,s))) in hits for k in V) for s in V)
  assert (valid(0,S[i]) and valid(1,g))==(kind=='ok')
 assert next(lines,None)==None
 print(counts)
 for i in range(8):
  print(i,[sizes[i,j] if i<2 or (len(orbit(S[i])),i)<=(len(orbit(S[j])),j) else
           sizes[j,i]*len(orbit(S[j]))//len(orbit(S[i])) for j in range(2,8)])

def odd():
 assert len(R)==6 and len(six)==2070
 assert sum(map(len,map(orbit,R)))==2070
 assert all(sum(i in t for t in f)>0 for f in six for i in V)
 allf=small|five|six
 a=frozenset(range(3));d=U-a
 inside=[f for f in allf if all(e|{3} in f for e in E if e<a)]
 assert len(inside)==12
 assert all(d in f and all(len(t&d)!=2 for t in f) for f in inside)
 assert not any(parse('015 125 235 345 045')<=f for f in allf)
 print('triangle',Counter(R.index(next(g for g in R if f in orbit(g)))+2 for f in inside))
 invol=[p for p in permutations(V) if all(p[p[i]]==i for i in V)]
 assert len(invol)==76
 print('involutions',Counter(sum(i==p[i] for i in V) for p in invol))
def rel(p,f):
 return frozenset(frozenset(p[k] for k in t) for t in f)
def graph(fam):
 # Use all prior small pair exclusions as well.
 import fivepair
 nbr=[set() for f in S]
 for i in [0,1]:nbr[i].update(fivepair.edges[S[i]])
 for line in Path(__file__).with_suffix('.txt').read_text().splitlines():
  a,b,num,kind,*_=line.split()
  if kind!='ok':continue
  f=S[int(a)];g=frozenset(t for j,t in enumerate(T) if int(num)>>j&1)
  for p in permutations(V):
   v=rel(p,g)
   if v==S[int(b)]:nbr[int(b)].add(rel(p,f))
   if rel(p,f)==f:nbr[int(a)].add(v)
 index={f:i for i,f in enumerate(fam)}
 adj=[0]*len(fam)
 for i,f in enumerate(S):
  for p in permutations(V):
   j=index[rel(p,f)]
   if adj[j]:continue
   adj[j]=sum(1<<index[rel(p,g)] for g in nbr[i])
 assert all(b>>j&1 for j,b in enumerate(adj))
 return adj
def allowedtags(p,f):
 return [s for s in V if all(i==s or k==s or {i,k,s} in f for i,k in enumerate(p))]
def matching():
 fam=sorted(small|five|six,key=code)
 perfect=[p for p in permutations(V) if all(i!=p[i] and p[p[i]]==i for i in V)]
 assert len(perfect)==15
 tags=[[sum(1<<j for j,f in enumerate(fam) if s in allowedtags(p,f)) for s in V] for p in perfect]
 triples=[sum(1<<j for j,f in enumerate(fam) if t in f) for t in T]
 from functools import reduce
 from operator import and_,or_
 out=Counter()
 adj=graph(fam)
 actions=[]
 for g in permutations(V):
  def move(p):
   q=[0]*6
   for i in V:q[g[i]]=g[p[i]]
   return perfect.index(tuple(q))
  actions.append([move(p) for p in perfect])
 seen=set();surv=Counter()
 def bits(b):
  while b:
   yield (b&-b).bit_length()-1
   b&=b-1
 for n in range(15,6,-1):
  for sub in combinations(range(15),n):
   if sub in seen:continue
   group={tuple(sorted(a[i] for i in sub)) for a in actions}
   seen.update(group)
   cand=reduce(and_,(reduce(or_,tags[i]) for i in sub))
   if not all(cand&t for t in triples):continue
   if any(not r&cand for i in sub for r in tags[i]):continue
   out[n]+=len(group)
   needs=triples+[r for i in sub for r in tags[i]]
   while cand:
    checks=sorted([cand&r for r in needs],key=int.bit_count)
    reduced=sum(1<<j for j in bits(cand) if all(adj[j]&r for r in checks))
    if reduced==cand:break
    cand=reduced
   def fit(left,domain,pool):
    if not all(pool&r for r in needs):return False
    if not left:return True
    i=min(left,key=lambda u:domain[u].bit_count())
    for j in bits(domain[i]):
     other=left-{i}
     ds={u:domain[u]&adj[j]&reduce(or_,(tags[i][t] for t in V if tags[u][t]>>j&1),0) for u in other}
     if all(ds.values()) and fit(other,ds,pool&adj[j]):return True
    return False
   if cand and fit(set(sub),{i:cand for i in sub},cand):surv[n]+=len(group)
  print(n,out[n],surv[n],flush=True)
if __name__=='__main__':
 odd()
 path=Path(__file__).with_suffix('.txt')
 if sys.argv[1:]==['--emit']:emit(path)
 else:assert len(sys.argv)==1
 verify(path)
 matching()
