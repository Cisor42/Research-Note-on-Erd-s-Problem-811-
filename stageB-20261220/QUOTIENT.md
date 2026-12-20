# Separating complementary paths and preserving zero density in a finite quotient

Use the balanced zero-rainbow graphon of TRIPLES.md. Write H_S for
the **uncentered** average of the six stochastic products on triple S.
For each complementary pair H_S H_{S^c}=0 pointwise a.e. (not composition),
by reversal and zero density. Both kernels are symmetric.

A partition separates a pair if on every ordered cell rectangle at
least one of its two kernels is zero a.e. The zero choice may vary.

## Unconditional obstruction to small partitions

Without a parity cut, at least two of the ten complementary pairs have
both norms strictly below one on mean-zero L2, by TRIPLES.md. For each
such pair **every separating partition has at least four positive
cells**. Indeed draw the two simple graphs of positive cross-cell
integrals. Each is connected, since otherwise the centered indicator
of a component is fixed by the corresponding stochastic kernel. Their
edge sets are disjoint. For m >= 2 this requires 2(m-1) <= m(m-1)/2.
One cell is impossible by stochasticity. At four cells both graphs
are trees, each of maximum degree two since the other is connected.
They are complementary spanning four-vertex paths. This concerns
off-diagonal rectangles only. In particular a separate partition of at
most three cells for each of nine pairs suffices to force a cut.

## A sufficient condition for finite separation

Suppose H_S + H_{S^c} >= delta a.e. for a given pair with delta > 0.
Map each typical x to its six L2 rows T_i(x,.) with T_i=6W_i. Their
norms are at most sqrt(6). Take the weak closure in the product of
the six closed balls. This compact metrizable space uses separability
of L2. Each ordered three-step value is a continuous function of two
profiles v,w, namely <v_i,T_j w_k>. Indeed T_j is Hilbert-Schmidt,
so weak convergence on the input gives norm convergence on its image.
On the support of the profile distribution squared, orthogonality
and the gap hold everywhere by continuity and full support. There the
two choices are clopen. Uniform continuity gives a finite partition
of sufficiently small diameter whose pullback separates the pair.

For all ten pairs take a common refinement. In particular this works
at equality of the **symmetrized** energy
E = mean_S ||H_S-J||_HS^2. Indeed E >= 1 and the mean over pairs of
||H_S+H_{S^c}-2J||_HS^2 is 2(E-1) by orthogonality and row sums.
At E=1 the gap is 2. No equality for individual orders is required.

## Exact support lift

Suppose some finite partition P with m positive cells separates all
ten pairs. It need not be the profile partition above. Refine it once
by the 6m sets

    N_i(A) = {y : integral over A of W_i(x,y) dx > 0}, A in P.

Let Q be the positive cells of this refinement, at most m*2^(6m).
Average each W_i separately over every Q rectangle. Symmetry, balance,
nonnegativity and the pointwise sum one survive. This weighted finite
model has exactly the original coarse **positivity** pattern of all
120 ordered three-step kernels integrated over P rectangles.

In detail, a positive original walk integral from A to D gives a
positive term after splitting all four variables into Q cells, hence
three positive rectangle averages. Conversely take a quotient path
U,V,Z,L of colours i,j,k with U inside A and L inside D. Positive
first and last averages imply V lies in N_i(A) and Z in N_k(D)
modulo null sets, by the refinement. On V times Z the middle W_j has
positive integral. Multiplying it by the two strictly positive
endpoint integrals still gives positive integral by Tonelli. This is
the required lift. Thus every forbidden coarse three-step integral
stays zero, ruling out every rainbow six-cycle in the quotient.
For only a subset of pairs separated the same argument preserves their
exclusions, without a claim for other pairs.

Any parity cut of the averaged graphon pulls back. Indeed for any
positive rectangle of a colour, its endpoint cut signs must have fixed
product a.e. on that rectangle. Independence of the two rectangle
coordinates forces each sign constant on its cell. Every cell occurs
in a positive rectangle. Original edges occur only in allowed rectangles.

Conversely if averaging on any finite partition preserves zero rainbow
density, that partition already separates all pairs. Original positive
coarse paths survive averaging and complementary positive quotient
paths on the same rectangle would close. Thus finite separation exactly
characterizes the existence of such a finite averaging. In particular
any counterexample not admitting finite averaging has some complementary
pair with essential infimum of the sum zero.

The quotient may have unequal real masses and mixed edge colours.
It need not preserve E, the gap or operator norms. Finite weighted
rigidity and the case of touching supports remain open. Quotient811.lean
checks the relational lift and edge-count arithmetic. The measurable
and operator arguments above are paper proofs.
