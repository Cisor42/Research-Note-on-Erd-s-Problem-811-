"""Verify the regular branch. Pass the compiled library and optionally --emit."""
import rooted as r
from rooted import V,E,ts,fs,arr,lib,oks,edges,hit,bit,union,permutations,sys
from pathlib import Path
from functools import cache

P=list(permutations(V))
def search(states,m):
 tri=arr([21+20*d+ts.index({i,j,s}) if len({i,j,s})==3 else 61
          for d in range(2) for s in V for i,j in E])
 pm=arr([v for p in P for v in [*p,*[E.index(tuple(sorted((s,p[s])))) for s in V],
                                union(bit(s,p[s]) for s in V)]])
 tar=arr([k for a,x,j in states for k in [*[1+(s!=t) for s,t in E],
          *[2*(t in f) for f in (r.F,fs[a][j]) for t in ts]]])
 n=len(states)
 out=arr([0]*(62*n))
 lib.weight(n,m,tri,pm,tar,out,200)
 return {v:[z-10000 for z in out[62*i+1:62*i+62]]
         for i,v in enumerate(states) if out[62*i]}

# Independent integer verifier. No call to the weight search in replay.
@cache
def matchings(mask):
 return [p for p in P if all(mask&bit(i,p[i]) for i in V)]
def verify(v,w,m):
 assert len(w)==61
 a,x,j=v
 pair=dict(zip(E,w[:21]))
 f=dict(zip(ts,w[21:41]))
 b=dict(zip(ts,w[41:]))
 target=sum(pair[tuple(sorted((i,k)))] for i in V for k in V)
 target+=2*sum(f[t] for t in r.F)+2*sum(b[t] for t in fs[a][j])
 costs={}
 for s in V:
  for t in V:
   z=m[6*s+t]
   if not z:continue
   assert x&bit(s,t)
   c={(i,k):pair[i,k]+f.get(frozenset((s,i,k)),0)+b.get(frozenset((t,i,k)),0)
      for i,k in E}
   costs[s,t]=min(sum(c[min(i,k),max(i,k)] for i,k in enumerate(p))
                  for p in matchings(z))
 scores=[sum(costs[s,p[s]] for s in V) for p in P
         if all((s,p[s]) in costs for s in V)]
 assert not scores or min(scores)>target, v
 return min(scores)-target if scores else None

def run(gs,emit,path):
 lines=[] if emit else iter(path.read_text().splitlines())
 while gs:
  reps=[g[0] for g in gs]
  states=reps+[v for g in gs for v in g[1:]]
  n=len(states)
  m=arr([0]*(36*len(gs)))
  lib.check(n,len(gs),arr([u for v in states for u in v]),oks,edges,
            arr([hit(t,x) for a,x,j in states for t in V]),m,2)
  if len(gs)==8:
   import ast
   text=(Path(__file__).resolve().parents[1]/'Weighted811.lean').read_text(encoding='utf8')
   rows=ast.literal_eval(text.split('def terminal : List (List Nat) :=')[1].split('theorem')[0].strip())
   assert rows==[[sum(1<<t for t in V if m[36*i+6*s+t]) for s in V] for i in range(8)]
  if emit:
   dead=search(reps,m)
   lines.append(str(len(dead)))
   lines.extend(' '.join(map(str,(*v,*w))) for v,w in dead.items())
  else:
   dead={}
   for _ in range(int(next(lines))):
    row=list(map(int,next(lines).split()))
    dead[tuple(row[:3])]=row[3:]
  assert dead and dead.keys()<=set(reps)
  gaps=[verify(v,dead[v],m[i*36:i*36+36]) for i,v in enumerate(reps) if v in dead]
  gs=[g for g in gs if g[0] not in dead]
  print('orbits',len(reps),'no matching',gaps.count(None),'minimum gap',
        min((v for v in gaps if v is not None),default=None),
        'left',len(gs),sum(map(len,gs)),flush=True)
 if emit:
  with path.open('x') as f:f.write('\n'.join(lines)+'\n')
 else:assert next(lines,None) is None
 print('regular excluded')

if __name__=='__main__':
 assert sys.argv[2:] in ([],['--emit'])
 r.rid=0
 r.F=list(r.cases.values())[0]
 assert all(sum(i in t for t in r.F)==5 for i in V)
 run(r.test(),bool(sys.argv[2:]),Path(__file__).with_suffix('.txt'))
