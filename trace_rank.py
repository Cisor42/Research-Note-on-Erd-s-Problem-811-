"""Exact ranks of symmetrized six-step walk profiles. Python 3, no dependencies."""
from itertools import product
from collections import Counter
from fractions import Fraction
from random import Random

C = range(6)
def relabel(w):
    d = {}
    return tuple(d.setdefault(c,len(d)) for c in w)

def orbit(w):
    return min(relabel(v[i:]+v[:i]) for v in (w,w[::-1]) for i in C)

words = list(product(C,repeat=6))
classes = {relabel(w) for w in words}
lookup = {w: orbit(w) for w in classes}
reps = sorted(set(lookup.values()))
index = {w:reps.index(lookup[relabel(w)]) for w in words}
sizes = Counter(index.values())

def rank(rows):
    basis = {}
    for r in rows:
        a = list(map(Fraction,r))
        for i,u in basis.items():
            if a[i]:
                a = [x-a[i]*y for x,y in zip(a,u)]
        if any(a):
            j = next(i for i,x in enumerate(a) if x)
            basis[j] = [x/a[j] for x in a]
    return len(basis)

# Coordinates are averages over color relabeling and dihedral action.
# Summing a free slot in any word gives 1/6^5. Subtract the first equation.
def marginal(w):
    count = Counter(index[w+(c,)] for c in C)
    return [count[j] for j in range(len(reps))]

rows = [marginal(w) for w in sorted({relabel(w) for w in product(C,repeat=5)})]
relations = [[x-y for x,y in zip(r,rows[0])] for r in rows[1:]]
rainbow = [int(i==index[tuple(C)]) for i in range(len(reps))]
print("orbits, homogeneous rank, rank with rainbow", len(reps),rank(relations),rank(relations+[rainbow]))

def multiply(A,B):
    cols = list(zip(*B))
    return [[sum(x*y for x,y in zip(row,col)) for col in cols] for row in A]

def profile(M):
    n = len(M[0])
    assert len(M)==6 and all(len(a)==n and all(len(r)==n for r in a) for a in M)
    d = sum(M[0][0])
    assert d>0 and all(sum(r)==d and min(r)>=0 for a in M for r in a)
    assert all(a[i][j]==a[j][i] for a in M for i in range(n) for j in range(n))
    assert all(n*sum(a[i][j] for a in M)==6*d for i in range(n) for j in range(n))
    two = {(a,b):multiply(M[a],M[b]) for a,b in product(C,repeat=2)}
    three = {(a,b,c):sum(multiply(two[a,b],M[c]),[]) for a,b,c in product(C,repeat=3)}
    out = [0]*len(reps)
    for w in words:
        out[index[w]] += sum(x*y for x,y in zip(three[w[:3]],three[w[5:2:-1]]))
    z = [Fraction(v,sizes[j]) for j,v in enumerate(out)]
    assert all(sum(x*y for x,y in zip(z,r))==6*d**6 for r in rows)
    return z

def cut(seed,h=3):
    # Integral 2x2 zero-margin perturbations, reflected to preserve symmetry.
    rng = Random(seed)
    n = 2*h
    M = [[[100 if (c<3)==(i//h!=j//h) else 0 for j in range(n)] for i in range(n)] for c in C]
    for a,b,start in [(0,h,0),(0,0,3),(h,h,3)]:
        for _ in range(12):
            x,y = rng.sample(range(start,start+3),2)
            i,j = rng.sample(range(a,a+h),2)
            k,l = rng.sample(range(b,b+h),2)
            for u,v,t in [(i,k,1),(j,l,1),(i,l,-1),(j,k,-1)]:
                for c,s in [(x,t),(y,-t)]:
                    M[c][u][v] += s
                    M[c][v][u] += s
    return M

P = [profile(cut(i)) for i in range(14)]
flat = profile([[[1]] for _ in C])
print("cut rank, with flat",rank(P),rank(P+[flat]))
assert len(reps)==37 and rank(relations)==24 and rank(relations+[rainbow])==25
assert all(z[index[tuple(C)]]==0 for z in P)
assert rank(P)==12 and rank(P+[flat])==13
print("Exact linear span dimensions certified: all 13, cut 12.")
