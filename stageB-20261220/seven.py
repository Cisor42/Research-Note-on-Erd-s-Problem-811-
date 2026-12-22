"""Exact seven-cell obstruction. Build seven.c first, see SEVEN.md."""
from math import gcd
import sys

from itertools import permutations, combinations, product
I=range(7)
def compatible(x,y):
    return x&y not in (x,y) and (bool(x&y)==(x|y!=127))
def gen(r=()):
    i=len(r)
    if i==7:
        yield r
        return
    v=sum(((x>>i)&1)<<j for j,x in enumerate(r))
    for x in range(v,128,1<<i):
        if 2<=x.bit_count()<=5 and all(compatible(x,y) for y in r):
            yield from gen(r+(x,))
def classes():
    seen=set()
    for r in gen():
        if r in seen:continue
        yield r
        for p in permutations(I):
            z=tuple(sum((r[i]>>j&1)<<k for k,j in enumerate(p)) for i in p)
            seen.add(z)
            seen.add(tuple(x^127 for x in z))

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
allmask=(1<<28)-1
def restrictions(r):
    tbl=[[allmask]*28 for _ in edges]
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
def realizable(r,b):
    def mul(x,y):
        out=[]
        for t in x:
            u=0
            for i in bits(t):u|=y[i]
            out.append(u)
        return out
    a=[0]*7
    for x,y,z in permutations(map(adj,b)):
        a=[i|j for i,j in zip(a,mul(mul(x,y),z))]
    return tuple(a)==r

from functools import cache
@cache
def adj(x):
    v=[0]*7
    for j in bits(x):
        a,c=edges[j]
        v[a]|=1<<c
        v[c]|=1<<a
    return v
def union(seq):
    out=0
    for v in seq:out|=v
    return out

cc=sorted(covers(tuple(I)))
def twin(r,i):
    return tuple(x|((x>>i&1)<<6) for x in r+(r[i],))
import ctypes as ct,os
lib=ct.CDLL(os.path.abspath(sys.argv[1]))
def boxes7(r):
    def arr(t):return (ct.c_uint*len(t))(*t)
    out=(ct.c_uint*3000000)()
    n=lib.enumerate7(arr(sum(restrictions(r),[])),arr(touch),arr(cc),len(cc),out,1000000)
    assert n>=0
    return [tuple(out[j:j+3]) for j in range(0,3*n,3) if realizable(r,out[j:j+3])]
def shapes():
    import six
    for r in six.classes():
        done=set()
        for i in six.I:
            if i in done:continue
            yield twin(r,i)
            for p in permutations(six.I):
                z=tuple(sum((r[a]>>j&1)<<k for k,j in enumerate(p)) for a in p)
                if z==r or z==tuple(x^63 for x in r):done.add(p[i])
    distinct=list(classes())
    assert len(distinct)==48
    for r in distinct:
        if feasible(r,()):yield r

@cache
def diff(s,t):return tuple((t>>i&1)-(s>>i&1) for i in I)
@cache
def hall(x):
    v=adj(x)
    return tuple(sorted({diff(s,union(v[i] for i in bits(s))) for s in range(1,128) if s&~union(v[i] for i in bits(s))}))
@cache
def rowtest(row):
    hs=set()
    for s in range(1,64):
        k=s.bit_count()
        u=union(row[i] for i in bits(s))
        if u!=127:hs.add(tuple(6*(u>>i&1)-k for i in I))
    return tuple(sorted(hs))

def feasible(r,b):
    # Variables v_i=w_i-1, followed by one slack per constraint.
    # Rows (d,t,c) mean d * basic = t + c dot nonbasic.
    rows=[]
    non=list(I)
    basic=[]
    def add(h):
        d=1;t=sum(h);c=[0]*7
        for j,k in enumerate(h):
            if not k:continue
            if j in non:c[non.index(j)]+=k*d
            else:
                e,s,f=rows[basic.index(j)]
                c=[e*x+k*d*y for x,y in zip(c,f)]
                t=e*t+k*d*s
                d*=e
        if t>=0 and min(c)>=0:return True
        g=gcd(d,t,*c)
        basic.append(7+len(rows))
        rows.append((d//g,t//g,[x//g for x in c]))
        while True:
            i=min((i for i,(_,s,_) in enumerate(rows) if s<0),key=basic.__getitem__,default=None)
            if i is None:return True
            e,s,f=rows[i]
            j=min((j for j,y in enumerate(f) if y>0),key=non.__getitem__,default=None)
            if j is None:return False
            a=f[j];f=f[:];f[j]=-e
            for l,(d,t,c) in enumerate(rows):
                if i==l or not c[j]:continue
                k=c[j];c[j]=0
                c=[a*x-k*y for x,y in zip(c,f)]
                t=a*t-k*s
                d*=a
                g=gcd(d,t,*c)
                rows[l]=(d//g,t//g,[x//g for x in c])
            rows[i]=(a,-s,[-x for x in f])
            non[j],basic[i]=basic[i],non[j]
    for x in r:
        for sign in (1,-1):
            if not add(tuple(sign if x>>j&1 else -sign for j in I)):return False
    for x in sorted(b,key=int.bit_count):
        for h in hall(x):
            if not add(h):return False
    for row in zip(*(adj(x) for x in b)):
        for h in rowtest(tuple(sorted(row))):
            if not add(h):return False
    return True

def combine(a,b):
    return [x+y for x in a for y in b if x[0]|x[1]|x[2]|y[0]|y[1]|y[2]==allmask]

def verify():
    total=left=0
    for i,r in enumerate(shapes()):
        a,b=[boxes7(t) for t in (r,tuple(127^x for x in r))]
        cand=combine(a,b)
        z=[u for u in cand if feasible(r,u)]
        print(i,*r,':',len(a),len(b),len(cand),len(z),flush=True)
        total+=len(cand)
        left+=len(z)
        for u in z:
            assert r[0]==r[6] and all(adj(x)[0]==adj(x)[6] for x in u)
            # Independently check the coarse products after identifying 6 with 0.
            import six
            def coarse(x):
                return sum(1<<j for j,(a,c) in enumerate(six.edges) if adj(x)[a]>>c&1)
            rel=tuple(x&63 for x in r[:6])
            assert six.realizable(rel,tuple(map(coarse,u[:3])))
            assert six.realizable(tuple(x^63 for x in rel),tuple(map(coarse,u[3:])))
    assert (i+1,total,left)==(21,15434,18)
    print("checked",i+1,total,left)

if __name__=="__main__":
    if not __debug__:raise RuntimeError("assertions required")
    verify()
