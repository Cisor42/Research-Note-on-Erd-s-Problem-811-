"""Verify a rational lower bound for the rainbow C4 probability.
No optimizer, floating point arithmetic, or unverified orbit data required.
Edge order: 01,02,03,12,13,23. We scale the inequality by 168.
"""
from itertools import permutations, product, combinations
from collections import Counter

C = range(4)
edges = list(combinations(C,2))
moves = [tuple(edges.index(tuple(sorted((p[i],p[j])))) for i,j in edges)
         for p in permutations(C)]
def canon(w):
    d = {}
    return tuple(d.setdefault(c,len(d)) for c in w)

weights = {"0000":1,"0010":17,"0011":12,"0100":13,"0101":17,
           "0120":17,"0122":12}
def balance(w):
    t = ''.join(map(str,canon((w[0],w[1],w[3],w[2]))))
    ans = 4*weights.get(t,0)
    for p,b in weights.items():
        if t[:3]==p[:3]:
            ans -= b*(1 if p[3] in p[:3] else 4-len(set(p[:3])))
    return ans

# Three partitions into perfect matchings. Equal colors have label -1.
def label(i,j):
    if i==j: return -1
    return j-1 if i==0 else i-1 if j==0 else 5-i-j

A = ((0,0,0,0),(0,0,-1,1),(0,1,0,-1),(0,-1,1,0))
B = ((0,-1,-1,2),(1,0,0,-1),(1,0,0,-1),(-2,1,1,0))

def square_sum(w):
    x,y = label(w[1],w[3]),label(w[2],w[4])
    return sum(((x==a)-(x==b))*((y==a)-(y==b)) for a,b in combinations(range(3),2))

def score(w):
    rb = int(len({w[0],w[3],w[5],w[2]})==4)
    # Average over six bijections taking the base-edge color to 0.
    def term(p):
        i,j,k,l = (p[w[t]] for t in (1,3,2,4))
        return 16*A[i][j]*A[k][l]+12*B[i][j]*B[k][l]
    extra = sum(term(p) for p in permutations(C) if p[w[0]]==0)
    return 6*(168*rb-9+3*balance(w)-36*square_sum(w))-extra

scores = {w:score(w) for w in product(C,repeat=6)}
hist = Counter()
types = set()
for w in scores:
    images = [tuple(w[i] for i in m) for m in moves]
    types.add(min(map(canon,images)))
    slack = sum(scores[v] for v in images)
    if slack<0: raise ArithmeticError((w,slack))
    hist[slack]+=1
assert len(types)==22 and len(scores)==4096
print("4096 labeled colorings, 22 orbits. Scaled slack histogram:",sorted(hist.items()))
