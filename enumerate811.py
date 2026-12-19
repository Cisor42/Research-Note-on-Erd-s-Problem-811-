"""Exact enumeration, no dependencies. Normalize by permuting colors so row 0 is 0..5."""
from itertools import permutations, combinations
from collections import Counter

C = range(6)
T = frozenset(C)
P = list(permutations(C))
triples = list(map(frozenset, combinations(C, 3)))
reps = [s for s in triples if 0 in s]
families = {frozenset(s if i >> j & 1 else T-s for j, s in enumerate(reps))
            for i in range(1024)}
assert len(families) == 1024
orbits = []
while families:
    F = next(iter(families))
    orbit = {frozenset(frozenset(p[i] for i in s) for s in F) for p in P}
    assert orbit <= families
    families -= orbit
    orbits.append(len(orbit))
print("family orbits", sorted(orbits))
A = [[-1]*6 for _ in C]
for i in C:
    A[i][0] = A[0][i] = i
cells = [(i,j) for i in range(1,6) for j in range(i,6)]

def squares(k=0):
    if k == len(cells):
        yield [row[:] for row in A]
        return
    i,j = cells[k]
    for c in T-set(A[i])-set(A[j]):
        A[i][j] = A[j][i] = c
        yield from squares(k+1)
        A[i][j] = A[j][i] = -1

def stats(M):
    step = [[row.index(c) for row in M] for c in C]
    def closes(x, word):
        y = x
        for c in word:
            y = step[c][y]
        return y == x
    rc = sum(closes(x,p) for p in (p for p in P if p[0] == 0) for x in C)
    cp = any(all((M[i][j] in s) == ((i in s) != (j in s)) for i in C for j in C)
             for s in triples)
    bow = any(any(closes(x,p) for p in permutations(s)) and
              any(closes(x,p) for p in permutations(T-s)) for s in reps for x in C)
    loop = any(closes(x,p) for x in C for p in permutations(T-{M[x][x]}))
    return (cp,rc,bow,loop)

# Independent generation by exact cover with six symmetric permutation matrices.
# Color c acts by an involution mapping vertex 0 to c.
involutions = [[p for p in P if p[0] == c and all(p[p[i]] == i for i in C)]
               for c in C]
def covers(chosen=()):
    if len(chosen) == 6:
        yield tuple(tuple(next(c for c,p in enumerate(chosen) if p[i]==j)
                          for j in C) for i in C)
        return
    for p in involutions[len(chosen)]:
        if all(p[i]!=q[i] for q in chosen for i in C):
            yield from covers(chosen+(p,))

models = [tuple(map(tuple,M)) for M in squares()]
other = list(covers())
assert len(models) == len(other) == len(set(models)) == len(set(other)) == 456
assert set(models) == set(other)
counts = Counter(map(stats,models))
print("cut, directed, bowtie, rooted loop+5")
for key in sorted(counts):
    print(key, counts[key])
assert len(orbits)==13 and sum(orbits)==1024 and sum(counts.values())==456
assert all(cp==(rc==0) for cp,rc,b,l in counts)

assert sorted(orbits)==[6,6,12,20,20,60,60,90,90,120,180,180,180]
assert counts=={(True,0,False,False):120, (False,32,False,True):60,
                (False,72,True,True):180, (False,104,True,True):90,
                (False,120,False,True):6}
print("Two independent generators agree on all 456 models.")

# Distinguish root families from their union. Degree sequence alone does
# not distinguish a five-vertex path from an edge plus a triangle.
parity = [{t for t in triples if len(s&t)%2==0} for s in triples]
def link_type(F,c):
    L = [t-{c} for t in F if c in t]
    if len(L)!=4: return None
    D = sorted(sum(i in e for e in L) for i in T-{c})
    assert D==[1,1,2,2,2]
    seen = {min(T-{c})}
    for _ in range(4):
        seen |= set().union(*(e for e in L if e&seen))
    return "P5" if len(seen)==5 else "K2+K3"

audit = Counter()
for M in models:
    cp,rc,b,_=stats(M)
    if b: continue
    roots = [{frozenset((M[x][i],M[i][j],M[j][x])) for i in C for j in C
              if len({M[x][i],M[i][j],M[j][x]})==3} for x in C]
    U = set.union(*roots)
    assert len(U)==10 and all(T-t not in U for t in U)
    assert len(set(map(len,roots)))==1
    distance = min(len(U-f) for f in parity)
    types = tuple(sorted(filter(None,(link_type(U,c) for c in C))))
    audit[rc,len(roots[0]),len(set.intersection(*roots)),distance,types]+=1
print(audit)
assert audit=={(0,8,4,0,("K2+K3",)*3):120,
               (32,8,4,2,("P5",)*3):60,
               (120,10,10,4,()):6}
