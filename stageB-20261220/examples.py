"""Symmetric Latin kernels. Normalized T_i are permutation matrices."""
from latin import generate,V,orders
from itertools import permutations,combinations
from fractions import Fraction as Q
from collections import Counter
# One cut and one non-cut example, R and two-step Q.
def stats(z):
    g=[[r.index(i) for r in z] for i in V]
    def walk(x,p):
        for i in p:x=g[i][x]
        return x
    c=sum(walk(x,p)==x for p in orders for x in V)
    r=Q(sum(sum((6*(walk(x,p)==y)-1)**2 for x in V for y in V) for p in permutations(V,3)),36*120)
    q=Q(sum(sum((3*(walk(x,p)==y)+3*(walk(x,p[::-1])==y)-1)**2 for x in V for y in V) for p in combinations(V,2)),36*15)
    return c,r,q
z=next(z for z in generate() if stats(z)[0]==0)
print(z)
c,r,q=stats(z)
assert c==0 and r==5 and q>1
print('total ordered fixed points',c,'R',r,'Q',q)
# All possible orders for a particular split rule on the same two halves.
# W_i = 1/3 on its parity and 0 elsewhere: K_p is ± the cut sign product.
print('uniform cut R=Q=1')
# Four cells indexed by F_2^2. Colours 0..3 use translations with
# weight 2/3, colours 4..5 split the remaining weight by the low bit.
# Fourier multipliers on the three nonconstant Walsh characters:
def chi(i,j):return (-1)**((i&j).bit_count())
def val(i,j):
    if i<4:return chi(i,j)
    return Q(sum(chi(x,j) for x in range(4) if x%2==i-4),2)
from math import prod
assert all(sum(val(i,j) for i in V)==0 for j in (1,2,3))
assert 1+sum(prod(val(i,j) for i in V) for j in (1,2,3))==0
energies=[sum(prod(val(i,j)**2 for i in p) for j in (1,2,3)) for p in permutations(V,3)]
print('four-cell energies',Counter(energies),'R',Q(sum(energies),120))
