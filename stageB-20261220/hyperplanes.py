"""Exact maximal proper spans in the ten balanced sign directions."""
from itertools import combinations
from fractions import Fraction as F
from collections import Counter
V=range(6)
S=[tuple(1-2*(i in t) for i in V) for t in combinations(V,3) if 0 in t]
def rank(rows):
    m=[list(map(F,r)) for r in rows]
    k=0
    for i in V:
        h=next((h for h in range(k,len(m)) if m[h][i]),None)
        if h is None:continue
        m[h],m[k]=m[k],m[h]
        for j in range(k+1,len(m)):
            c=m[j][i]/m[k][i]
            m[j]=[x-c*y for x,y in zip(m[j],m[k])]
        k+=1
    return k
assert rank(S)==5
seen=set();count=Counter()
for rows in combinations(S,4):
    if rank(rows)!=4:continue
    span=tuple(s for s in S if rank(rows+(s,))==4)
    if span in seen:continue
    seen.add(span)
    pairs=[(i,j,t) for i,j in combinations(V,2) for t in [-1,1] if all(s[i]==t*s[j] for s in span)]
    assert len(pairs)==1
    count[pairs[0][2],len(span)]+=1
print(sorted(count.items()))
assert count=={(1,4):15,(-1,6):15}
