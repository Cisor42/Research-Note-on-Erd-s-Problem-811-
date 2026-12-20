# Mixed rows and signed two-step commutation

Continue FOUR.md. Kernels use conditional probability on each half.
All support statements and rows are essential, up to null sets. For a
nonnegative kernel L let L(E) denote the support reached from a set E
by a positive integral. Such images preserve positivity of mass for
regular positive-degree kernels and have measure at least the degree
when entries are at most one. Fix a typical mixed root x. Write
Y = supp U_i(x,.), Z = supp U_j(x,.), F = CD+DC and G = AB+BA.
Both Y and Z have positive measure. FOUR.md gives
C(Y) disjoint from C(Z) and D(Y) disjoint from D(Z),
F at least 1/3 on Y times Z, and F=G=0 on each of Y squared and Z squared.

## The strict missing-set bound

Put L=F(Y) and M=F(Z). These sets lie inside the disjoint supports
of the rows S_i(x,.) and S_j(x,.), respectively. Each has measure at
least 1/3 by the last step of either word. In fact the complement W
of their union has measure strictly less than 1/3.

Otherwise L,M both have measure 1/3. Almost every point of C(Y)
sends its full D mass to L, hence its D row is the indicator of L.
Reversing D gives |C(Y)| at most 1/3, so equality holds and D from L
is exactly to C(Y). Similarly C from L goes exactly to D(Y).
Since Z is contained in L, we get D(Z)=C(Y), C(Z)=D(Y).
Also C(Y) and D(Y) are disjoint by F=0 on Y squared. For any
typical point in W, D avoids C(Y) and C(Z), and C avoids D(Y) and
D(Z). Thus both rows are supported on the same remaining third.
This contradicts C+D at most one and total mass 2/3.

## All four prefix separations

For every letter H in A,B,C,D the two rows
    U_i H + H U_i,    U_j H + H U_j
at x have disjoint positive supports. For C,D this follows by
appending the other crossing colour as in FOUR.md. For A or B
a positive common subdensity, followed by the other internal letter,
would give a common positive support of R_i and R_j of measure at
least 1/3. But their intersection avoids S_i and S_j by complementary
closure and is therefore contained in W. This contradicts strictness.
In particular A(Y) and A(Z) are disjoint and likewise for B. Hence
G is at least 1/3 on Y times Z, by the same two-row argument as for F.

## Signed internal products

Write P=A-B and V=U_i-U_j. Then at almost every mixed x,
    (VP)(x,.)=(PV)(x,.),
    |VP|(x,.)=(U(A+B))(x,.)=1/3-U squared(x,.).
Absolute value here is pointwise. To see the absence of cancellation
in VP, the positive paths use U_i A or U_j B and the negative ones
U_i B or U_j A. Same-label overlaps are excluded by G=0 on Y squared
and Z squared. Different-label overlaps are excluded by the prefix
separations. For comparison with PV, any conflict between the two signs
with the same ordinary letter is again excluded by prefix separation.
A conflict with the same residual label k and opposite ordinary letters
would give a positive path of type A U_k B or B U_k A from x to a
U_k-neighbour of x. For example overlap of U_i A and B U_i gives
B U_i A into Y, contradicting R_i(x,Y)=0. Thus wherever VP is nonzero
every positive-weight path in PV has the same sign as VP. The unsigned
masses agree because U(A+B)=(A+B)U by constant degrees and A+B=1-U
(where 1 denotes the constant kernel). This proves both identities,
including the zero-mass case.

In particular, with d(x) the internal i degree minus internal j degree,
P d vanishes at mixed rows because P kills constants. If almost every
row in one half is mixed then P and V commute on that half. This
alone does not force a cut, and commutation on the pure rows has
not been assumed.
