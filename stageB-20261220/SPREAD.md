# Deficits cannot be confined to one triple at one target

Use the equal cells and the two complementary paths with endpoint
loops of SPLIT.md. Fix either triple G, with complement H, and any
cell c. Write p(i,t) for the mass of points whose colour i row goes
entirely to cell t. In probability units the claim is

    sum over (i,t) outside G x {c} of max(1/6-p(i,t),0) > 1/2400000.

In particular, after taking a largest deficit (greater than 1/24000
by GAP.md), there is another greater than 1/50400000 outside its
triple-target combination. This need not be a different target or
a different triple individually. This proof uses exact cell equality.

## Signed flow

Use total mass 24000 as in GAP.md and write d(i,t)=4000-p(i,t),
now signed. Suppose the sum R of the positive parts outside G x {c}
is at most 0.01 in these units. At each point say a target has a hole
if no colour is pure to it. Its hole mass is the sum of the six signed
deficits there, since no two pure rows can use the same target.
Thus at each target other than c total surplus is at most total
positive deficit there. Let E consist of points with a hole away
from c. Its mass is at most R. Let A consist of points with just
the hole c.

Write C={c,c*} and D for the other opposite pair. Each split row
reaches one cell in C and one in D. Its signed contribution is flow
to C minus flow to D. Pure rows contribute zero by convention.
By stationarity the integral for each colour is

    I_i = d(i,c)+d(i,c*) - sum over t in D of d(i,t).

With no holes, each split is even and contributes zero. On A there
are three splits. Exactly two reach c, with combined probability 3/2.
The third supplies the residual half to c* and a half to one target
in D, exhausting that target. Hence the first two have identical
support. They belong to different triples: if in the same triple
they would have the same centre a, forcing the remaining colour of
that triple to go to points where both are pure to a, impossible.

Let the G member of these two rows send 1-z to c. Then 0<z<1/2,
and its H counterpart sends 1/2+z to c. The H signed contribution
on A is exactly 2z. Write Z for the integral of z over A and L for
the total surplus among H at c. Adding the H integrals gives

    2Z - 3R <= sum over H of I_i <= R-L.

The left loss is from E. On the right, the negative terms from D
can gain at most the positive deficits there, all counted in R.
Consequently Z <= 0.02 and L <= 0.04.

## Change only the bookkeeping

Discard E and the part of A where z>1/1000 from the split count.
The discarded mass is at most 20.01. On the retained part of A
classify the G row sending 1-z to c as pure to c. No transition is
changed. Call these points and the no-hole points good. At every
good point the four classified pure targets are distinct and the
two remaining splits have complementary supports and probabilities
between .499 and .501. Total actual flow of classified pure rows
away from their designated targets is at most .02. On discarded
points keep actual pure labels.

Write P' for the enlarged pure sets, p' for their masses and u for
the discarded actual split flow of the given colour to the given
target. Uniformly,

    p' <= 4000.08,    3999.96 <= p'+u <= 4020.09.

Indeed outside G x {c} use R, L and the discarded mass. For i in G
let a be the mass of A where i is the G member, and z_i the integral
of z on that part. By the formula for I_i,

    |d(i,c) - (a-2z_i)| <= 4R.

The three other targets each cost at most R and E costs at most R.
If r is the discarded part of a, then p'=4000-d(i,c)+a-r and
u >= r-z_i. These give the bounds.

## Checking the transfer of GAP.md

Here are the details needed to apply the two cases of that proof.
Use B only for retained splits, and actual transition probabilities
throughout. A retained split still forces each companion into the
corresponding **actual** pure set by SPLIT.md, even if a companion
has been reclassified.

* The two good split masses reaching a target sum to a number in
  [3942,4002]. Indeed half this sum differs from 6000-p'-u by at
  most .02: reclassification moves z from one row between the two
  targets, offset by the change from half on the other row. Thus
  use exactly the common threshold of GAP.md, with active masses
  above 260, inactive at most 620 and their opposites at least 3322
  on the other pair of centres.
* Call P' concentrated if at least 3996 units lie in one cell.
  Leakage is below 5. For rows forced into a common P', their
  classified pattern is unique. A classified pure row needs at least
  3996 units in its label and a split at least 1996 in each of two
  cells. Incompatible patterns exceed 4000.08. In particular a forced
  row is classified pure exactly when the set is concentrated.
  Thus the confinement count, companion matching, singleton and double
  arguments of GAP.md apply to these patterns. Double intersections
  still contain at least 4000 in common **actual** pure sets because
  the same stochastic row is forced into both. At least 3996 is in
  their shared location. A lone classified pure row on a double
  occupies more than 260 units, greater than any mate leakage.
* Reversing a concentration sends at least 3996-.02 back. A wrong
  return location allows at most .501 times 6000 plus 24+5+.02.
  Two concentrations in one cell overlap by at least 1992. These
  estimates retain both permutation arguments. In the case where
  both triples are active on both pairs, the four leaks still cost
  at most 20. The outgoing lower bound is .499 times (|X|-20);
  the return bound is 24+20+10+.02. This is impossible for |X|>260.

For completeness, consider the inactive-pair case of GAP.md, using
its notation L={d,d*}, X,Y,U,V,t,e (here L denotes a pair, not the
surplus above). The single split of mass at least 3322 still exceeds
three inactive masses. The location of B(k,d) inside d* is exact:
its i row must hit the actual intersection of P(j,d) and P(i,d*)
of mass at least 4000, since the rest of P(j,d) has mass below 5.
The same holds with d,d* exchanged.

If a target a in L is missed by t,e, on P'(k,a) each of i,j has at
most 1264 units not classified pure, counting the discarded set.
Each of X,Y sends a fixed one of i,j entirely into P'(k,a).
For a cell meeting X in mass m >= 1, let b be the mass in P'(k,a)
classified pure for this reverse colour towards that cell, and s
the unclassified mass for it. Reversing the flow of size m gives

    m <= (b+s)m/4000 + .02.

Indeed all other pure labels together can leak at most .02. Hence
b+s >= 3920 (even 3880 suffices). Two such cells would need at
least 2 times 3880 minus 1264 units in P'(k,a), impossible.
Thus all but at most 3 of X lies in one cell, and likewise for Y.
Neither t nor e can lie in L since each P'(k,d),P'(k,d*) requires
at least 1996 in each of two cells by the split rows. Now the four
occupied cells each hold at least 3322 units disjoint from X:
on X colour k is classified pure and i,j split. Even 3322-3 of X
cannot fit. This proves {t,e}=L.

The rest of the inactive-pair argument uses the equality of the two
single events on L and the common threshold, which concern only
classified patterns. The other triple must place its two everywhere
concentrated colours for the opposite targets inside L. At most 20
of X can be outside L. But X lies in P'(k,t), which has at least
1996 units outside L. This would give |X| <= 4000.08-1996+20,
again impossible.

Spread811.lean checks the scaled local and aggregate inequalities,
including the reverse leakage estimate in weakened form. The
measurable proof and its use of GAP.md are on paper. This does not
exclude large deficits in several triple-target combinations.
