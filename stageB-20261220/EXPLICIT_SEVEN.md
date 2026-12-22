# An explicit obstruction for each complementary pair

Use the notation of LOCAL_SEVEN.md and probability measure. For a
balanced W, choose **one** complementary pair S,R. Write Q for the
rectangle average on any partition into at most seven positive cells,
and put

    b = ||H_S(W)+H_R(W)-2J||_HS,
    Omega(Q) = integral H_S(Q)(x,y) H_R(Q)(x,y) dx dy,
    L_0 = 10,    L_(j+1) = (10^9 L_j)^600,    xi = 1/L_7.

**Theorem.** If b <= xi^2 and Omega(Q) < xi^12, there is a 3+3
assignment on the original space with ordered error D <= 10^(-8).
The cut need not be constant within cells. No global rainbow or energy
assumption is used. The bound is deliberately very small.

Assume all such errors exceed 10^(-8). By LOCAL_SEVEN.md both centered
operator norms of the pair on W are at most 1-10^(-11). We derive a
forbidden instance of TWO_TABLES.md. In this argument the stochastic
three-step products use T_i=6W_i. Individual rectangle averages q_i
of the original colours are between zero and one.

## Choose a scale and keep strong edges

At least one cell has probability at least 1/7. One of the seven
disjoint intervals [1/L_(j+1),1/L_j), 0 <= j < 7, therefore contains
no cell probability. Fix such a j and put

    L=L_j,    t=1/L,    s=1/L_(j+1).

Keep the m cells of mass p_a >= t. The discarded mass is below 7s.
We have xi <= s < t and s <= 10^(-18). Between kept cells put
colour i in its support mask when q_i(a,b) >= s. Mark it compulsory
if q_i(a,b) >= 1/10000.

Take the union of the six ordered three-step relations on these masks
on each side. They cannot overlap. On any kept rectangle with a mask
walk, one ordered product of Q contributes at least 216 t^2 s^3
before the order average. Overlap would give
Omega(Q) >= 36^2 t^6 s^6 >= xi^12. Repeated cell labels pose no
problem because the sampled vertices are independent.

On a kept rectangle let u,v denote the averages of H_S(W),H_R(W).
By Cauchy-Schwarz, |u+v-2| <= b/t <= s. If a side has no mask walk,
its average is at most

    216 (3s+14s) = 3672s.

Indeed the two intermediate vertices have total discarded probability
at most 14s by a union bound. Conditional on all four cell labels, a
missing step has conditional mean below s and other W factors are
at most one. This argument applies to the original kernels even when
the three factors are dependent. Likewise with no compulsory walk
the bound is 216 (3/10000+14s).

It follows that each rectangle belongs to exactly one side. On that
side the average is at least 2-3673s, greater than the last bound, so
a walk of compulsory edges exists. In particular removing optional
edges later cannot change the two prescribed relations.

## Half-mass rows and connectivity

For either side let N(a) be its kept neighbours. On kept rectangles
the average differs from twice the relation indicator by at most
3673s. The kernel is at most six on the discarded part. Integrating
out of each kept cell gives

    |2 sum_(b in N(a)) p_b - 1| <= (3673+42)s <= 5000s.

Every component therefore has mass at least 1/3. If there were two or
more, take a component A. Its original outward integral to the whole
complement is at most (3672+42)s. But testing the centered operator
on 1_A-p(A) bounds that flow below by

    10^(-11) p(A)(1-p(A)) >= 10^(-11)/9 > 4000s.

Thus both relations are connected, including after ignoring loops.

## Linear correction with fixed supports

Seek new probabilities P_a and tables Z,Y satisfying TWO_TABLES.md.
Use the following integer-coefficient constraints with all variables
between zero and one.

* Sum P to one, L P_a >= 1, and require twice the sum of P over each
  prescribed neighbourhood to equal one.
* Require 6 sum_b Z_iab = 1, sum_i Z_iab = P_b,
  6 sum_b Y_iab = P_a, and Y_iab = Y_iba.
* Set both entries to zero off the corresponding mask. Require
  Y_iab <= Z_iab <= L Y_iab everywhere. For each compulsory entry
  require 10000 L Z_iab >= 1.

These last inequalities enforce common support, which is symmetric
by Y. All compulsory walks remain, and each support is a subset of
its mask. We need not solve a nonlinear system forcing Y_iab=P_a Z_iab.

An approximate point uses P=p on kept cells and Z_iab=p_b q_i(a,b),
Y_iab=p_a Z_iab on mask entries, both zero elsewhere. Every displayed
constraint has additive violation at most 5000s **after** the indicated
integer scaling. Indeed normalization loses at most 7s, row sums
before multiplication by six lose at most 7s+s, and a sum over
colours loses at most 6s. Coupling, compulsory bounds, symmetry and
all zero entries hold exactly. The neighbourhood errors were bounded
above.

Replace each equality by two inequalities. Allow common additive
slack r on the right of each inequality, retaining the variable box
and 0 <= r <= 1, and minimize r. This compact nonempty polytope has
a minimizing vertex. A nonsingular square subsystem of active rows
there has dimension at most 1+m+12m^2 <= 596 and integer entries at
most 10000 L in absolute value, including the slack column. Its
absolute determinant D_0 satisfies

    D_0 <= 596! (10000 L)^596 <= (10^7 L)^596,
    5000 D_0 < (10^9 L)^600 = 1/s.

All right sides are integers. By Cramer's rule any positive optimum
would be at least 1/D_0 > 5000s, contradicting the approximate point.
Thus zero slack is attained. The corrected tables now meet all
hypotheses of TWO_TABLES.md, which is impossible.

## Implications for rainbow six-cycles

For a zero-rainbow graphon with no parity cut, NEAR.md gives the
required strict lower bound on all cut errors. By the energy identity
in GAPSEVEN.md the mean of b^2 over the ten pairs is 2(E(W)-1).
Consequently:

* If E(W) <= 1+xi^4/20 then **every** complementary pair has
  Omega(Q) >= xi^12 on **every** partition of size at most seven.
  In particular rho(Q) >= xi^12/6^6, since the mean of the ten
  overlaps is 6^6 rho(Q).
* If one such Q has rho(Q)=0 then every b > xi^2, so
  E(W) > 1+xi^4/2. This makes the near-equality exclusion explicit.
* In the first case any such averaging has cut-norm error at least
  xi^12/6^7 in some colour. Expand the difference of one pair's
  overlaps into its ordered cycles. On the original graphon all have
  zero integral. In each unscaled cycle telescope the six edge
  changes. Conditioning on the four other vertices leaves two [0,1]
  test functions against the changed edge, bounded by the rectangle
  cut norm by layer cake. Restoring 6^6 proves the claim.

## A lower bound on mass outside seven refined cells

Assume b <= xi^2 for this pair and every cut error exceeds 10^(-8).
Let a finite partition P separate this pair as in QUOTIENT.md.
Refine P by all indicators of positive one-step row mass to each
parent cell in each colour. **Outside any seven cells of the
refinement there is probability at least**

    eta = xi^12 / (12 * 6^6).

This also applies to fewer than seven chosen cells. To prove it,
take any nonempty collection of at most seven positive refined cells,
call their union U and let e=1-mu(U). Give each chosen cell its own
label, assigning the rest of the space to one of those labels.
Average over the resulting partition to get Q.

Fix one of the unscaled rainbow words represented in Omega(Q).
Draw six cycle labels independently according to their probabilities.
For each edge separately draw fresh independent endpoints conditional
on their two labels and evaluate the original W colour there. The
expected product is exactly the cycle integral in Q. Each of the
twelve sampled endpoints has the original marginal measure. The
probability of any endpoint outside U is at most 12e.

On the event of no outside endpoints the product is zero a.s.
Indeed, given the labels, if its restricted expectation were positive,
all six required rectangle integrals between the chosen cells would
be positive. Each three-edge half then gives an actual positive walk
integral between the corresponding P cells. The first and last edges
put their adjacent middle vertices in the appropriate positive
neighbourhood sets a.e. throughout their refined cells, making the
positive middle edge lift by Tonelli. This contradicts separation.
This argument allows repeated labels and does not require the part
of the original graphon on U to be balanced.

Consequently Omega(Q) <= 6^6 * 12e. The theorem proves the stated
lower bound. For m positive parent cells the refinement has at most
m * 2^(6m) cells, so its eighth largest mass is at least
eta / (m * 2^(6m) - 7) whenever the hypotheses hold. This is a
bound for the specified one-step refinement, not a lower bound on
every positive cell of an arbitrary partition.

## Finite convention

For diagonal-filled balanced complete graphs with n >= 10^8 and no
injective rainbow cycle, NEAR.md also gives the cut error lower bound.
The pairwise theorem applies unchanged. To use the first energy
criterion in this case replace E(W)-1 by E(W)-1+6^6 rho(W) to include
collisions. No global proof that small energy gives a sufficiently
accurate seven-cell approximation has been obtained.

ExplicitSeven811.lean checks the dimension, determinant margin,
integer numerator argument and scaled error comparisons. LOCAL_SEVEN.md
and TWO_TABLES.md detail the other inputs. The measure estimates,
existence of a minimizing vertex, determinant argument and transfer
to the finite enumeration are paper proofs.
