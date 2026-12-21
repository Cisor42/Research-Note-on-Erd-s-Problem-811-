# Deficits must reach two different target cells

Keep the **equal** four cells and complementary paths with endpoint
loops from SPLIT.md. For any target c, in probability units,

    sum over all i and t != c of max(1/6 - p(i,t),0) > 1/7200000.

In particular, choose the target of the largest deficit from GAP.md
(above 1/24000). Some entry at a different target then has deficit
above 1/129600000. The colour may be the same. SPREAD.md gives a
larger bound outside a triple-target combination but allowed the
second entry to be at c.

## The two paths out of a single hole

Use 24000 units and d(i,t)=4000-p(i,t) as in SPREAD.md. Suppose the
positive deficits off c sum to R <= 1/300. Let C={c,c*}, D the other
opposite pair, and R0,R1 the contributions at c* and D respectively.
Each off-c pure set weighs between 4000-R and 4000+R since the
surpluses at a target cannot exceed its positive deficits.

Let E be the points with a hole off c (no pure row to some such
target), of mass at most R. Outside E either there are two even
splits or the only hole is c. On this latter set A, as proved in
SPREAD.md, the parallel splits to {c,x}, x in D, belong to different
triples. Both give c more than half and together give it 3/2.
The third split to {c*,y}, y the other member of D, is even.

For a colour i consider one of its two centres a whose split support
is {c,x}. Write B(i,a) here for the actual split event off E.
Put X_i=mass B(i,a), U_i=mass B(i,a*), and let W_i be twice the
flow from B(i,a) to x. Thus X_i-W_i=2h_i where h_i is the integral
over B(i,a) of the excess probability to c above 1/2. It is nonnegative.
Let b be the other centre reaching c and put M=mass B(i,b*).
The two splits at a*,b* are even. If e(i,t) denotes actual split
flow to t on E, stationarity gives

    W_i + M = 12000 - 2p(i,x)  - 2e(i,x),
    U_i + M = 12000 - 2p(i,c*) - 2e(i,c*).

In particular U_i <= W_i + 2F(i,a), with

    F(i,a) = max(d(i,c*),0) + max(-d(i,x),0) + e(i,x).

## Companions force both inclusions

Within a triple i,j,k use an unordered edge {i,j} at a if off E
there is positive mass where i splits at a and j at a*, or vice
versa. Suppose the first order occurs. The even j row must go into
the actual P(k,a) by Forced rows of SPLIT.md. This set therefore
contains at least 2000 units in each of c*,y. Since a* has support
{c*,y}, **a itself is not c***, but it could be c. In that case the
off-c upper bound on p(k,a) needs a separate check.

For every colour k its signed contribution to C minus D from splits
is nonnegative outside E, and at least -R after integration. Since
this integral is d(k,c)+d(k,c*)-sum over D of d(k,t), we obtain
d(k,c) >= -R-R0-R1 = -2R. Thus p(k,a) <= 4000+2R in all cases.
No single cell of P(k,a) can hold a whole row. Any row forced into
it uses both c* and y (the mass outside either is at most 2000+2R).
Consequently every i split at a forces a j split at a*, and every
j split at a forces an i split at a*. Both use the **same** P(k,a).
This gives X_i <= U_j and X_j <= U_i.

At a fixed a let V be the nonisolated colours in the triple. For
each i in V the events B(j,a) over its neighbours j are pairwise
disjoint: two members of a triple cannot split with identical
support, by SPLIT.md's forced rows (the third row would require two
pure colours to the same target). Their union is contained in
B(i,a*). Summing gives

    sum_V X_i <= sum_V degree(i) X_i <= sum_V U_i
              <= sum_V (X_i - 2h_i + 2F(i,a)).

This handles a vertex with X_i=0 and several neighbours as well.
In particular the sum of h_i on V is bounded by the sum of F there.

## Charge each point once

At each point in A take the parallel colour in the triple containing
the third, even split. Its centre a and that of the even split are
opposite. Up to null sets this edge occurs, so the chosen colour
belongs to V. Charge the excess h at this point to its term h_i.
The other parallel colour sends 1-h to c. Summing over the two
triples and the two possible a for each gives total charge Z with

    Z <= 2R0 + R1 + sum over all i and x in D of e(i,x) <= 4R.

Indeed the first term in F can occur twice per colour, the second
once per target x. On E the total split flow into D is one plus
the number of holes in D, so the last sum is at most R+R1.
No matching assumption on the edges is needed.

## Reduction to the error bounds of SPREAD.md

Reclassify the other parallel row (probability 1-h to c) as pure to
c wherever h <= 1/1000. Discard E and the remaining points of A
from the split count, retaining their actual pure labels. Discarded
mass is at most R+1000 Z <= 4001/300 < 20.01. Only bookkeeping
changes. On retained points the two remaining splits have complementary
supports with probabilities in [.499,.501]. Total pure leakage is
at most Z <= 4/300 < .02. Every retained split still forces its
companions into the corresponding actual pure sets.

Here the reclassified row can belong to either triple. For each
colour let a be the mass where it was selected for reclassification
before discarding, r the discarded portion of that mass, and l the
integral of h on that portion. Its signed split contribution on A
is a minus twice its selected charge plus twice its charge as the
other parallel row. Outside A the integral has magnitude at most R.
The three off-c terms in the signed identity each cost at most R.
Thus for d=d(i,c),

    a-2Z-4R <= d <= a+2Z+4R-2l.

In the notation of SPREAD.md, p'=4000-d+a-r and the discarded split
flow u to c satisfies r-l <= u <= 20.01. Since 2Z+4R <= .04,

    p' <= 4000.08,     3999.96 <= p'+u <= 4020.09.

The same bounds hold at other targets directly. Half the two split
masses at any target differs from 6000-p'-u by at most Z, since
on each retained point of A the change in the parallel pair is h
in opposite directions. The same [3942,4002] interval follows.
All hypotheses of the transfer argument in SPREAD.md, starting at
"Checking the transfer", now hold. That argument uses the total
leakage and the classified patterns, independently of the triple
of the adjusted row, and yields the contradiction.

Target811.lean checks local scalar bounds and the finite incident
sum estimate. The graphon proof is on paper. No unequal-cell version
or exclusion of deficits at multiple targets is claimed.
