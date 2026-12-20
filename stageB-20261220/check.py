"""Exact checks of the small quotient calculations. Python >=3.9."""
from itertools import combinations_with_replacement as multisets, product, combinations
from fractions import Fraction as Q
assert Q(2,3)**4 < Q(1,5)
assert Q(1,3)**4 < Q(1,5)
for t in range(2,9):
    # truncate each projected support at ceil(t/3), never increasing its cost
    sizes=range(1,(t+2)//3+1)
    rows=[]
    for a,b in product(multisets(sizes,2),multisets(sizes,3)):
        if sum(a+b)>t+3:continue
        if any(2*sum(max(0,t-3*x) for x in side)>=t for side in [a,b]):continue
        rows.append((a,b))
    print(t,rows)
    assert rows==({2:[((1,1),(1,1,1))],3:[((1,1),(1,1,1))],5:[((1,2),(1,2,2))],7:[((2,2),(2,2,2))]}.get(t,[]))
for t,k in [(5,3),(7,5)]:
    pairs=[{a,t-a} for a in range(1,1+t//2)]
    bad=[]
    for ids in multisets(range(len(pairs)),k):
        S={0}
        for j in ids:S={(a+b)%t for a in S for b in pairs[j]}
        if len(S)<t:bad.append(ids)
    assert bad==[(j,)*k for j in range(len(pairs))]
    print(t,'nonfull',bad)
# coefficient vectors low to high
def mul(x,y):
    v=[0]*(len(x)+len(y)-1)
    for i,a in enumerate(x):
        for j,b in enumerate(y):v[i+j]+=a*b
    return v
assert mul(mul([1,-1],[1,-4,4]),[2,1])==[2,-9,11,0,-4]
print('PASS')
for e in [Q(4,9),Q(5,6)]:
    slack=(Q(16,81)*e)**2-((9*e+Q(3,2))/30)**3
    print('squared endpoint slack',e,slack)
    assert slack>0
assert 1-5*Q(16,81)==Q(1,81)
assert (6*6+3*36)*81==11664
print('odd bound PASS')
# Untruncated support sizes, including the one unit of slack at t=3.
for t in range(2,9):
    rows=[]
    for a,b in product(multisets(range(1,t+1),2),multisets(range(1,t+1),3)):
        if sum(a+b)>t+3:continue
        if any(2*sum(max(0,t-3*x) for x in side)>=t for side in [a,b]):continue
        rows.append((a,b))
        if t==3:assert b.count(1)>=2
        else:assert max(a+b)<=(t+2)//3
    assert len(rows)=={2:1,3:3,5:1,7:1}.get(t,0)
    print('raw',t,rows)
