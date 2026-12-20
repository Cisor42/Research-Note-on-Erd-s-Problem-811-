"""All symmetric Latin tables of order six modulo renaming colours only."""
from itertools import permutations,combinations,product
from collections import Counter
V=range(6)
U=frozenset(V)
orders=list(permutations(V))
tri=list(map(frozenset,combinations(V,3)))
cuts=[frozenset(t for t in tri if len(s&t)%2==0) for s in tri]
def generate():
    z=[[-1]*6 for _ in V]
    used=[set() for _ in V]
    for i in V:
        z[0][i]=z[i][0]=i
        used[0].add(i);used[i].add(i)
    def rec():
        left=[(i,j) for i in V for j in range(i,6) if z[i][j]<0]
        if not left:
            yield tuple(tuple(r) for r in z)
            return
        i,j=min(left,key=lambda e:len(U-used[e[0]]-used[e[1]]))
        for a in sorted(U-used[i]-used[j]):
            z[i][j]=z[j][i]=a
            for k in {i,j}:used[k].add(a)
            yield from rec()
            for k in {i,j}:used[k].remove(a)
            z[i][j]=z[j][i]=-1
    yield from rec()
def path5(edges):
    ns=[{j for e in edges if i in e for j in e if i!=j} for i in V]
    if sorted(map(len,ns))!=[0,1,1,2,2,2]:return False
    seen={next(i for i in V if len(ns[i])==1)}
    for _ in V:seen|=set().union(*(ns[i] for i in seen))
    return len(seen)==5
hist=Counter()
for z in generate():
    assert all(set(r)==U for r in z)
    go=[[r.index(a) for r in z] for a in V]
    def end(x,p):
        for a in p:x=go[a][x]
        return x
    rc=sum(end(x,p)==x for p in orders if p[0]==0 for x in V)
    F={frozenset((z[i][j],z[j][k],z[k][i])) for i,j,k in combinations(V,3)}
    assert all(len(t)==3 for t in F)
    if any(U-t in F for t in F):kind='complementary'
    elif F in cuts:kind='cut'
    elif len(set().union(*F))==5:kind='isolated'
    else:
        kind='P5'
        assert len(F)==10 and min(len(F-c) for c in cuts)==2
        links=[[t-{a} for t in F if a in t] for a in V]
        assert sorted(map(len,links))==[4,4,4,6,6,6]
        assert all(path5(l) for l in links if len(l)==4)
    assert (rc==0)==(kind=='cut')
    if kind=='cut':
        S=next(s for s in tri if all(len(s&t)%2==0 for t in F))
        side=[int(z[0][i] in S) for i in V]
        assert sum(side)==3
        assert all((z[i][j] in S)==(side[i]!=side[j]) for i,j in product(V,repeat=2))
        for x in V:
            for T in (S,U-S):
                assert Counter(end(x,p) for p in permutations(T))==Counter({y:2 for y in V if (side[x]!=side[y])==(T==S)})
    hist[kind,rc]+=1
print(sorted(hist.items()))
assert sum(hist.values())==456 and hist['cut',0]==120 and hist['P5',32]==60
