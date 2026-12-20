"""Exact enumeration of the pointwise spectral inversion at R=1."""
from itertools import combinations,product
from collections import Counter
from fractions import Fraction as F
V=range(6)
T=list(map(frozenset,combinations(V,3)))
P=T[:10]
assert all(0 in t for t in P)
H=[[(-1)**len(p&s) for s in P] for p in P]
def inv(A):
    n=len(A)
    b=[[F(x) for x in row]+[F(i==j) for j in range(n)] for i,row in enumerate(A)]
    for i in range(n):
        k=next(k for k in range(i,n) if b[k][i])
        b[i],b[k]=b[k],b[i]
        b[i]=[x/b[i][i] for x in b[i]]
        for j in range(n):
            if j!=i:b[j]=[x-b[j][i]*y for x,y in zip(b[j],b[i])]
    return [row[n:] for row in b]
L=inv(H)
hist=Counter()
for b in product((-1,1),repeat=10):
    u=[sum(x*y for x,y in zip(row,b)) for row in L]
    assert all(sum(x*y for x,y in zip(row,u))==w for row,w in zip(H,b))
    if max(map(abs,u))>=1:hist['large']+=1;continue
    assert sum(map(abs,u))>=2
    if max(map(abs,u))>=F(3,4):hist['medium']+=1;continue
    assert max(map(abs,u))<=F(1,2)
    if sum(map(abs,u))>3:
        assert sum(map(abs,u))==5;hist['five']+=1;continue
    X=[sum((1-2*(i in s))*v for s,v in zip(P,u)) for i in V]
    q=sum(v*v for v in u)
    assert max(X)<=F(24,7)*(q-F(5,8))
    hist[(str(q),str(max(X)))]+=1
assert F(13,16)**3<F(3,4)**2
assert F(5,2)**3<2**4
assert F(7,9)**3>F(1,4)
print(hist)
