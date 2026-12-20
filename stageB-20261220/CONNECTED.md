# The connected all-mixed case

**Theorem.** Under the four fixed actions in FOUR.md, if almost every
vertex on one original half X is mixed, there is a global parity cut.
No restriction on the other half or on the number of zero codegrees
is needed. BLOCKS.md handles the disconnected case. We prove the rest.

Use conditional probability on X. Write U for the total internal
residual, V=U_i-U_j, P=A-B and H=A+B=1-U. Composition uses integration.
Set d=1/3. Assume U squared has no invariant set of intermediate measure.
By MIXED.md and the beginning of BLOCKS.md,
    |V|=U, |P|=H, VP=PV, |VP|=UH=HU=d-U squared
where absolute values and the last subtraction are pointwise.
Indeed almost every root is mixed, and its two residual neighbour
sets are disjoint by FOUR.md. Within either set opposite ordinary
letters cannot meet at a column, so the ordinary letters also have
disjoint support by Fubini and positive U degree.

## 1. A signed linkage with no negative cycle

Call x,z linked if U squared(x,z)>0. Give a linked pair the sign e(x,z)
by comparing the P signs on their common H support, which has measure
at least 1/3. These comparisons agree almost everywhere on that support:
at a common U neighbour w the two residual edge signs give their product
as the comparison, by the same-label and opposite-label rules in
MIXED.md. In particular e is measurable, symmetric, and for almost
all linked pairs it is also the product of the two V signs at almost
every common U neighbour. These statements follow by Fubini, with
the positive common-neighbour integral allowing the comparison.
Write L for the zero-one linkage kernel and E for its signed version.

Suppose a negative cycle of linked pairs occurs on a positive-measure
set of ordered tuples. Take the least such length k>=3. For k=3 the
common H support of all three rows has positive measure: if it were
null, the complements of the H supports, each of measure at most 1/3,
would partition X into thirds. The U rows would then be indicators
of disjoint sets and no pair could be linked. On a common column
the three comparisons multiply to +1.

For k>=4 almost every such cycle is chordless. A chord splits it
into two shorter cycles of opposite signs, and each shorter negative
event pulls back to a null set by Fubini. Fix a typical chordless
tuple, writing vertices 0,...,k-1 cyclically and e_i for its edge
sign from i to i+1. Write B_ij for the sign of (VP)(x_i,x_j)
where nonzero. It is symmetric. For every j other than i and i+1,
    B_ij B_(i+1,j) = e_i.
Indeed take a common U neighbour of i and i+1. Almost all such
neighbours are H neighbours of j with H weight one, since j has
a nonlink to at least one endpoint. The two VP integrals are nonzero
by |VP|=UH. Each has a single path sign by equality in the integral
triangle inequality. The common P factor cancels, proving the relation.
In particular every off-diagonal B used below is defined. All choices
involve only finitely many full-measure conditions on independent
coordinates of a tuple.

Multiply these relations along the path from vertex 1 to k-1 with
j=0. This gives B_01 B_0(k-1) equal to the product of e_1 through
e_(k-2). For the last edge use j=1, and for the first use j=k-1.
Multiplying those two identities gives the same B product equal to
e_(k-1) e_0, contradicting negativity.

## 2. From cycle products to a measurable sign

For positive integers m,n, products of edge signs along two linked
walks between the same endpoints agree for almost all such walks.
Indeed reversing the second gives a cycle in independent coordinates;
length two is immediate by symmetry. Consequently, almost everywhere,
    E^m(x,y) E^n(x,y) = L^m(x,y) L^n(x,y)
for operator powers, by integration. Put K=sum_{n>=1} 2^(-n) L^n
and D the same sum with E. Then |D|=K. Almost every row of K is
positive almost everywhere: its positive set has positive measure
by the degree bound for U squared, and is invariant under L since
KL<=2K. Use connectedness of U squared, which has support L.
Similarly, closing walks from o to x and o to y with a linked edge
xy gives D(o,x) E(x,y) D(o,y)=K(o,x) L(x,y) K(o,y) almost everywhere.
Fix a typical o. The measurable sign s(x)=sign D(o,x) thus satisfies
e(x,y)=s(x)s(y) on links.

For almost every root r, the two signs V(r,x)/U(r,x) and V(r,y)/U(r,y)
at its U neighbours have product s(x)s(y): integrate the linked-pair
statement with weight U(r,x)U(r,y) to avoid pointwise exceptions.
Thus V(r,x)=b(r)s(r)s(x)U(r,x) for some sign b(r). Symmetry makes
b invariant along U and hence along U squared, so it is constant.

## 3. The regular splitting obstruction

Conjugate P,V by multiplication by s. The transformed V is now bU.
Write P' for transformed P. We have P'U=UP' and |UP'|=UH.
The nonnegative kernels B=(H+P')/2 and C=(H-P')/2 commute with U since H does. Their row sums are
constant: applying each kernel to the constant function produces
a fixed vector for 3U, hence for its square, which has only constants
as bounded fixed functions by the level-set argument of BLOCKS.md.
By symmetry and constant degrees B commutes with the constant kernel J, hence also with C=J-U-B. The two products UB and UC have disjoint positive supports.

Suppose both degrees are positive and write them as b0<=c0 with
b0+c0=2d, relabelling B,C if needed. Since UB,UC are symmetric,
    0 = integral (UB)(x,z)(UC)(x,z) = integral U squared(x,z) (BC)(x,z).
The equality follows by cycling the four factors in the trace.
Thus for almost every path x--B--y--C--z the endpoints x,z have
zero U codegree. At such a pair UB+UC=d, so exactly one value is d.
If UC(x,z)=d, almost all U neighbours of z have C(x,.)=1; the
analogous assertion holds for B, using commutation.

If b0<d, UB cannot be d since U<=1. Fix a typical B edge xy.
For almost every z in the C neighbourhood of y, its U row goes
entirely into {w:C(x,w)=1}. The source set has measure at least
c0 and the target at most c0. Equality is necessary by stationarity
of 3U. Thus 3U sends the first set entirely to the second and conversely
by symmetry. The first is invariant under U squared, impossible.

If b0=c0=d, for the same fixed B edge xy the U row at almost every
C neighbour z of y is exactly the indicator of one of the two sets
{w:C(x,w)=1} and {w:B(x,w)=1}. Indeed each has measure at most d.
Both types must occur on positive measure, or the preceding invariant
set argument applies with degree d. These sets are disjoint and both
have measure d. Therefore the positive support of CU(y,.) has measure
2d. Interchanging B and C gives the same conclusion for BU(y,.)
at almost every y, since both row degrees are positive. These supports
are disjoint, contradicting 4d>1.

Hence P'=H or P'=-H. As in LIFT.md the zero row sums of P give Hs=0,
mean s=0 and Us=0. We have exactly the four internal sign actions
required in its transport argument. This finishes the proof.

The result assumes the initial four actions and an all-mixed half.
It does not supply those hypotheses for general counterexamples.
