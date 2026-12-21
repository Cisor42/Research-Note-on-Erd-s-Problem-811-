"""Exact support test for complementary paths. Python 3.10+, no packages."""
from collections import defaultdict
from functools import cache
from itertools import combinations, product

# a,b,d,e in order along the first path. Sets are four-bit masks.
P = (1, 2, 4, 8)
G = (3, 5, 10, 12)
H = G[::-1]
C = range(6)


def chambers():
    # Integral vertices and dimension <= 3, see PROFILES.md.
    out = {}
    for den in range(1, 5):
        for i, j, k in combinations(range(1, 6*den), 3):
            w = i, j-i, k-j, 6*den-k
            rotations = []
            for _ in range(4):
                a, b, d, e = w
                rotations.append(tuple((v//den, bool(v % den))
                                       for v in (a,b,d,e,a+b,a+d)))
                w = d, a, e, b  # quarter-turn exchanges the two triples
            if rotations[0] == min(rotations):
                out.setdefault(rotations[0], (w, den))
    return list(out.values())


def labels(s):
    return tuple(p for p in P if p & s)


def bits(s):
    while s:
        bit = s & -s
        yield bit.bit_length()-1
        s ^= bit


def mask(indices):
    out = 0
    for i in indices:
        out |= 1 << i
    return out


@cache
def common(path, s):
    out = 15
    for t, nbr in zip(P, path):
        if t & s:
            out &= nbr
    return out


@cache
def cross(i, v):
    j, k = (z for z in range(3*(i//3), 3*(i//3)+3) if z != i)
    path = G if i < 3 else H
    return j, k, common(path, v[k]), common(path, v[j])


def solve(w, den, loops=True):
    tests = [(s, sum(t for t,p in zip(w,P) if p&s))
             for s in range(1,15) if s not in (6,9)]
    @cache
    def fits(v):
        for s, bound in tests:
            need = den * sum((r & s) == r for r in v)
            if need > bound:
                return False
            if need == bound and any(r & s and r & ~s for r in v):
                return False
        return True

    def triples(path):
        choices = tuple(p for p,t in zip(P,w) if t >= den)
        choices += tuple(s for s,t in zip(path,w) if t >= den)
        return [v for v in product(choices, repeat=3)
                if all(t >= 2*den or v.count(s) <= 1 for s,t in zip(path,w))]

    def diagonal(a, v):
        for i in C:
            if a & v[i]:
                j,k,f,g = cross(i,v)
                if not (v[j] & ~f or v[k] & ~g):
                    return True
        return False

    rows = [v+u for v,u in product(triples(G),triples(H))
            if fits(tuple(sorted(v+u)))]
    states = [(a,v) for a in P for v in rows if diagonal(a,v)]
    live = (1 << len(states))-1
    cell = {a:mask(i for i,(b,v) in enumerate(states) if b==a) for a in P}
    hit = {(i,a):mask(t for t,(b,v) in enumerate(states) if v[i]&a)
           for i in C for a in P}
    @cache
    def sub(i,s):
        return mask(t for t,(b,v) in enumerate(states) if not (v[i]&~s))

    needs, near = [], []
    internal = [[],[]]
    orbits = defaultdict(int)
    for index,(a,v) in enumerate(states):
        key = a, tuple(sorted(v[:3])+sorted(v[3:]))
        orbits[key] |= 1 << index
        req, any_edge, inside = [], 0, [0,0]
        for i in C:
            j,k,f,g = cross(i,v)
            other = hit[i,a] & sub(j,f) & sub(k,g)
            for b in labels(v[i]):
                edge = other & cell[b]
                req.append(edge)
                any_edge |= edge
                if loops:
                    for q in labels(v[j]):
                        inside[i//3] |= edge & hit[k,q]
                    for q in labels(v[k]):
                        inside[i//3] |= edge & hit[j,q]
        needs.append(req)
        near.append(any_edge)
        for z in range(2):
            internal[z].append(inside[z])

    def prune(pool):
        while pool:
            left = pool
            for i in bits(pool):
                if not all(req & left for req in needs[i]):
                    left ^= 1 << i
            if left == pool:
                if loops and any(not any(tbl[i]&pool for i in bits(pool))
                                 for tbl in internal):
                    return 0
                return pool
            pool = left
        return 0

    counts = [len(rows), len(states)]
    while live:
        old = live
        live = prune(live)
        counts.append(live.bit_count())
        for orbit in orbits.values():
            if not live & orbit:
                continue
            assert live & orbit == orbit
            root = orbit & -orbit
            if not (root & prune(live & near[root.bit_length()-1])):
                live ^= orbit
        if live == old:
            break

    counts.append(live.bit_count())
    final = {key for key, orbit in orbits.items() if live & orbit}
    return counts, final


def verify():
    cases = chambers()
    assert len(cases) == 187
    survivors = []
    for idx,(w,n) in enumerate(cases):
        counts, final = solve(w,n,loops=not all(n<t<2*n for t in w))
        print(idx,n,*w,':',*counts,'orbits',len(final),flush=True)
        if final:
            survivors.append(idx)
            assert w == w[::-1] and all(n<t<2*n for t in w)
            assert len(final) == 8
            for a,v in sorted(final):
                q = P.index(a)
                assert [s for s in v[:3] if s not in P] == [H[q]]
                assert [s for s in v[3:] if s not in P] == [G[q]]
                print("row",a,*v)
    assert survivors == [42]
    print("verified", len(cases), "cases, terminal case", survivors)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("run without -O")
    verify()
