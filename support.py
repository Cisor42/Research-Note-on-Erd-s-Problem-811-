"""Exact support obstruction for equiprobable step kernels.
Run python support.py 6 with CaDiCaL 2.1.2 on PATH.
"""
from itertools import combinations,product,permutations
from pathlib import Path
import sys, subprocess, tempfile
C = range(6)
n = int(sys.argv[1])
if n < 2: raise ValueError('need at least two blocks')
I = range(n)
V={}
clauses=[]
def var(*key):
    return V.setdefault(key,len(V)+1)
def add(*xs): clauses.append(xs)
def e(i,j,c): return var('e',min(i,j),max(i,j),c)
def p(i,j,S): return var('p',min(i,j),max(i,j),tuple(sorted(S)))
anchors = range(min(n,6)) if n<=6 else range(1,7)
for c,i in enumerate(anchors): add(e(0,i,c))
for i in I:
    for j in I:
        add(*(e(i,j,c) for c in C))
    for k in range(1,7):
        for colors in combinations(C,k):
            for holes in combinations(I,n+1-((n*k+5)//6)):
                add(*(e(i,j,c) for c in colors for j in holes))
for i,j in product(I,repeat=2):
    if i>j: continue
    for a,b in permutations(C,2):
        for u in I:
            add(-e(i,u,a),-e(u,j,b),p(i,j,(a,b)))
    for a in C:
        for b,c in combinations([x for x in C if x!=a],2):
            for u in I:
                add(-e(i,u,a),-p(u,j,(b,c)),p(i,j,(a,b,c)))
    for s in combinations(C,3):
        if 0 in s: add(-p(i,j,s),-p(i,j,set(C)-set(s)))
if n%2==0:
    for s in combinations(C,3):
        for part in combinations(range(1,n),n//2):
            if any((c in s)!=(i in part) for c,i in enumerate(anchors)): continue
            add(*(e(i,j,c) for i in I for j in range(i,n) for c in C
                  if (c in s)!=((i in part)!=(j in part))))
def verify(path):
    # Check only RUP additions. Ignoring deletion lines is sound: every
    # retained clause is a consequence of the original formula.
    db = dict(enumerate(clauses,1))
    with open(path,encoding='ascii') as proof:
        for line in proof:
            parts = line.split()
            if parts[1]=='d': continue
            nums=list(map(int,parts))
            end=nums.index(0)
            if nums[0] in db or nums[-1]!=0: raise ValueError('bad id or terminator')
            claim=nums[1:end]
            true={-x for x in claim}
            if any(x in true for x in claim): raise ValueError('tautology')
            for hint in nums[end+1:-1]:
                if hint<=0: raise ValueError('only positive RUP hints accepted')
                unit=0
                for lit in db[hint]:
                    if -lit in true: continue
                    if lit in true or (unit and unit!=lit):
                        raise ValueError(('nonunit hint',nums[0],hint))
                    unit=lit
                if not unit: break
                true.add(unit)
            else: raise ValueError(('missing conflict',nums[0]))
            if not claim:
                print('Verified empty clause',nums[0])
                return
            db[nums[0]]=claim
    raise ValueError('no refutation')

with tempfile.TemporaryDirectory() as folder:
    cnf = Path(folder)/'instance.cnf'
    proof = Path(folder)/'proof.lrat'
    with cnf.open('w',encoding='ascii') as out:
        print('p cnf',len(V),len(clauses),file=out)
        for cl in clauses: print(*cl,0,file=out)
    print(n,len(V),len(clauses),flush=True)
    r=subprocess.run(['cadical','-q','--lrat','--no-binary',str(cnf),str(proof)],
                     capture_output=True,timeout=300)
    if r.returncode!=20: raise RuntimeError((r.returncode,r.stdout[:50],r.stderr[:200]))
    verify(proof)
