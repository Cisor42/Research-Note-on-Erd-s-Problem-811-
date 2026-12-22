"""Exact six-cell support classification. See SIX.md. Python 3.10+."""
from itertools import permutations, combinations, product
I=range(6)
def compatible(x,y):
    return x&y not in (x,y) and (bool(x&y)==(x|y!=63))
def gen(r=()):
    i=len(r)
    if i==6:
        yield r
        return
    v=sum(((x>>i)&1)<<j for j,x in enumerate(r))
    for x in range(v,64,1<<i):
        if 2<=x.bit_count()<=4 and all(compatible(x,y) for y in r):
            yield from gen(r+(x,))
def classes():
    seen=set()
    for r in gen():
        if r in seen:continue
        yield r
        for p in permutations(I):
            z=tuple(sum((r[i]>>j&1)<<k for k,j in enumerate(p)) for i in p)
            seen.add(z)
            seen.add(tuple(x^63 for x in z))

from itertools import combinations_with_replacement
edges=list(combinations_with_replacement(I,2))
def bits(m):
    while m:
        b=m&-m
        yield b.bit_length()-1
        m-=b
touch=[sum(1<<k for k,e in enumerate(edges) if i in e) for i in I]
def covers(left):
    if not left:yield 0;return
    for k in range(len(left)):
        for t in combinations(left[1:],k):
            a=(left[0],)+t
            for i in (a if k>1 else a[:1]):
                for rest in covers(tuple(x for x in left if x not in a)):
                    yield sum(1<<edges.index(tuple(sorted((i,j)))) for j in a if j!=i or k==0)|rest
allmask=(1<<21)-1
def restrictions(r):
    tbl=[[allmask]*21 for _ in edges]
    for i,j,k,l in product(I,repeat=4):
        if r[i]>>l&1:continue
        t=[edges.index(tuple(sorted(e))) for e in ((i,j),(j,k),(k,l))]
        for a,b,c in permutations(t):tbl[a][b]&=~(1<<c)
    return tbl
def meet(t,m):
    v=allmask
    for j in bits(m):v&=t[j]
    return v
def fix(tbl,p):
    return [meet(t,p) for t in tbl]
def full(m):return all(m&t for t in touch)
def seeds(r):
    tbl=restrictions(r)
    cc=sorted(covers(tuple(I)))
    for ix,p in enumerate(cc):
        t=fix(tbl,p)
        for q in cc[ix:]:
            m=meet(t,q)
            if full(m):yield p,q,m

def boxes(r):
    tbl=restrictions(r)
    from functools import lru_cache
    @lru_cache(None)
    def ext(y):return fix(tbl,y)
    todo=set(seeds(r))
    seen=set()
    while todo:
        p,q,m=todo.pop()
        seen.add((p,q,m))
        maximal=True
        for x,y in ((p,q),(q,p)):
            for j in bits(allmask^x):
                z=x|1<<j
                a=m&ext(y)[j]
                if full(a):
                    node=(min(z,y),max(z,y),a)
                    if node not in seen:todo.add(node)
                if a==m:maximal=False
        if maximal and q<=m:yield p,q,m

def realizable(r,b):
    def mul(x,y):
        out=[]
        for t in x:
            u=0
            for i in bits(t):u|=y[i]
            out.append(u)
        return out
    a=[0]*6
    for x,y,z in permutations(map(adj,b)):
        a=[i|j for i,j in zip(a,mul(mul(x,y),z))]
    return tuple(a)==r

from functools import cache
@cache
def adj(x):
    v=[0]*6
    for j in bits(x):
        a,c=edges[j]
        v[a]|=1<<c
        v[c]|=1<<a
    return v
def union(seq):
    out=0
    for v in seq:out|=v
    return out
def abc(s):
    return tuple((s>>i&1)+(s>>(5-i)&1) for i in range(3))
def sub(x,y):
    return tuple(i-j for i,j in zip(x,y))
@cache
def hall(x):
    v=adj(x)
    return {sub(abc(union(v[j] for j in bits(s))),abc(s)) for s in range(1,64)}
def constraints(b):
    h=set().union(*(hall(x) for x in b))
    for row in zip(*(adj(x) for x in b)):
        for s in range(1,64):
            k=s.bit_count()
            h.add(tuple(3*t-k for t in abc(union(row[j] for j in bits(s)))))
    return h

def shrink(b):
    b=list(b)
    while True:
        old=b[:]
        for i,x in enumerate(b):
            for t in touch:
                y=x&t
                if not y:return None
                if y.bit_count()==1:
                    for j in I:
                        if i!=j:b[j]&=~y
                    for u in touch:
                        if y&u:b[i]&=~(u^y)
        if b==old:return b
def rainbow(b):
    for p in permutations(I):
        v=1
        for i in p:v=union(adj(b[i])[j] for j in bits(v))
        if v&1:return True
    return False

def negative(t):
    return max(t)<=0 and min(t)<0

# Independent matching test on the 18 terminal cases. At unit masses
# every colour admits a permutation, also when not deterministic.
@cache
def matchings(x):
    return [p for p in permutations(I) if all(adj(x)[i]>>p[i]&1 for i in I)]

def terminal(b):
    s=shrink(b)
    if s is None:
        return 0
    assert all(m.bit_count()==1 for x in s for m in adj(x))
    assert union(s)==allmask and rainbow(s)
    # After forced deletions, neither triple covers a three-target row
    # at source 0. This test uses no global rainbow assumption.
    for triple in (s[:3],s[3:]):
        targets=[]
        for order in permutations(triple):
            a=0
            for x in order:
                a=adj(x)[a].bit_length()-1
            targets.append(a)
        assert sorted(targets.count(j) for j in I)==[0,0,0,0,2,4]
    return 1

def audit(b):
    # Alternative: retain only edges belonging to symmetric feasible
    # supports and force any edge offered by just one colour.
    while True:
        cand=[]
        for i,x in enumerate(b):
            req=x&~union(b[j] for j in I if j!=i)
            forced={(a,c) for k in bits(req) for a,c in (edges[k],edges[k][::-1])}
            ps=[p for p in matchings(x) if all(p[a]==c for a,c in forced)]
            if not ps:return False
            cand.append(union(1<<edges.index(tuple(sorted((a,p[a])))) for p in ps for a in I))
        if union(cand)!=allmask:return False
        if tuple(cand)==b:
            assert all(len(matchings(x))==1 for x in b)
            def closes(order):
                a=0
                for x in order:a=matchings(x)[0][a]
                return a==0
            assert any(closes(order) for order in permutations(b))
            return True
        b=tuple(cand)

def quantitative(b):
    # Bounds in units of 1/120. 120 is the trivial upper bound.
    d=[[120 if x>>j&1 else 1 for j in range(21)] for x in b]
    for _ in range(8):
        for i in I:
            for t in touch:
                for j in bits(t):
                    v=sum(d[i][k] for k in bits(t^(1<<j)))
                    for l in I:
                        if i!=l:d[l][j]=min(d[l][j],v)
                    for u in touch:
                        if u>>j&1:
                            for k in bits(u^(1<<j)):d[i][k]=min(d[i][k],v)
    if any(sum(row[k] for k in bits(t))<120 for row in d for t in touch):
        return -1
    best=999
    s=shrink(b)
    for p in permutations(I):
        a=cost=0
        for i in p:
            v=adj(s[i])[a].bit_length()-1
            j=edges.index(tuple(sorted((a,v))))
            cost+=min(sum(d[i][k] for k in bits(t^(1<<j))) for t in touch if t>>j&1)
            a=v
        if a==0:best=min(best,cost)
    return best

def verify():
    total=[]
    for r in classes():
        print("rows",*r,flush=True)
        sides=[]
        for t in (r,tuple(x^63 for x in r)):
            z=list(boxes(t))
            w=[b for b in z if realizable(t,b)]
            print("maximal, exact",len(z),len(w),flush=True)
            sides.append(w)
        counts=[0]*4
        for x,y in product(*sides):
            b=x+y
            if union(b)!=allmask:continue
            h=constraints(b)
            if any(map(negative,h)):
                counts[0]+=1
            elif any(negative(tuple(a+b for a,b in zip(u,v))) for u in h for v in h):
                counts[1]+=1
            else:
                assert set(permutations((-2,1,1)))<=h
                result=terminal(b)
                assert result==audit(b)
                assert quantitative(b)==(46 if result else -1)
                counts[2+result]+=1
        print("single, double, empty, rainbow",*counts,flush=True)
        total.append(counts)
    assert total==[[2000,583,12,6],[5,0,0,0],[112,38,0,0],[92,0,0,0]]

if __name__=="__main__":
    if not __debug__:raise RuntimeError("assertions required")
    verify()
