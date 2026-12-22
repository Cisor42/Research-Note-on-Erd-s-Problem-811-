# Six cells force a new coarse path

Use QUOTIENT.md and PROFILES.md. Assume a balanced graphon of zero
rainbow six-cycle density, symmetrized energy E=1, and one complementary
pair whose two centered norms are below one. Suppose a partition into
six positive cells separates this pair.

**Conclusion.** Replacing the colours by their rectangle averages
creates a positive ordered three-step integral on a cell pair forbidden
to its triple. In particular the averaged graphon has positive rainbow
density. More generally this holds for any averaging on at most six
cells under E=1 in the absence of a parity cut. Indeed zero after
averaging would imply separation for every pair, at least two pairs
are strict on both sides by TRIPLES.md, and PROFILES.md excludes at
most five cells. We do not assert that separation itself is impossible
on six cells.

**Quantitative version.** If the six cells are equal, a new forbidden
path can be chosen with all three rectangle colour averages at least
1/120. In one intermediate cell, some outer colour has zero row mass
to its specified target on at least 1/240 of the cell, although its
average to that target is at least 1/120 in the units below.

## Half-mass rows

Use total mass six, cell masses w_i, kernels W_i summing to one and
having row integral one. An allowed symmetrized three-step kernel now
equals 1/3 on its rectangles and zero elsewhere by E=1 and separation.
The two symmetric relations are complements, each row having neighbour
mass three. Identical rows would allow merging by symmetry, contrary to
PROFILES.md. A singleton half-mass set would leave only itself and its
complement as possible rows. Thus every row has size two to four.
Distinct rows are incomparable and have nonempty intersection exactly
when they have nonempty common omission.

Run python six.py (Python 3.10+, assertions enabled). The transcript
is six.txt. The generator adds one symmetric row at a time with those
tests, skipping only simultaneous relabelings and complementation.
Bits from low to high index cells 0 through 5. The four representatives
are the lines labelled rows in the transcript. In each, the six masses
have the form (x,y,z,z,y,x) with x+y+z=3. Indeed the first two rows
give equality of masses 2 and 3. In the first three representatives
row 2 then gives equality of 1 and 4 and row 5 gives equality of 0
and 5. In the fourth, rows 2,3 give equality of 0 and 1 and rows 4,5
give equality of 4 and 5. The three equations 2a+c=a+2e=2c+e=3
then give equality of all masses (a,c,e index 0,2,4).

## Exact support search

For a contradiction suppose no new forbidden path appears. Use as
supports the symmetric sets of positive rectangle averages, one per
colour. For each triple, all six products of these supports lie in
its relation and their union is the entire relation since an original
positive integral gives a coarse walk. Each support meets every vertex.
All six supports together cover all 21 unordered pairs including loops.

We enumerate maximal triples of such supports for each side separately.
The following details explain completeness of the computation.

* Index unordered edges by combinations with replacement. For every
  forbidden four-vertex sequence the table in restrictions bans its
  three edges in every assignment to three colours. For fixed first
  and second masks p,q the largest possible third mask m is exactly
  the intersection of the permitted masks over their Cartesian product.
* A minimal cover of the vertices is a disjoint union of stars and
  singleton loops. Each edge must have a private endpoint, so a loop
  is isolated and non-loop edges cannot join two non-leaves. The
  recursion covers chooses the component of the least remaining
  vertex and all possible centres, ignoring the duplicate orientation
  on a single edge.
* Start with every pair of minimal covers for p,q having m a cover.
  Enlarge either by one edge at a time, intersecting m with the new
  restrictions, keeping only covers. Sorting the first two masks is
  harmless. Every maximal triple sorted p <= q <= m is reached, since
  one may grow its first two masks from subcovers while the third
  always contains the intended m. Retain it when no enlargement keeps
  m fixed. The third is already maximal. Test exact relation coverage
  by Boolean products. Enlarging a genuine triple cannot lose any
  originally reached cell pair.
* Combine opposite triples whose union covers all edges. This gives
  2601, 5, 150 and 92 candidates respectively. The masks are upper
  bounds, so a listed edge need not have positive mass.

## Two capacity tests

For one colour and any source subset U, stationarity gives
w(N(U)) >= w(U). For one source cell and any k colours the union V
of their targets has w(V) >= k by the pointwise sum constraint.
The program records both as coefficient vectors against (x,y,z),
multiplying the latter inequality by three and replacing 3k by
k(x+y+z). Positivity rules out a nonzero componentwise nonpositive
vector, including the sum of any two recorded vectors. These two
tests remove 2209 and 621 candidates respectively.

In the remaining 18 cases all three permutations of (-2,1,1) occur.
Their inequalities sum to equality, forcing x=y=z=1. Each colour
matrix is now symmetric doubly stochastic. A sole possible target
takes the whole unit, excluding all other colours on that edge and
all other targets for that colour at both ends. Repeat this implication.
Twelve cases lose a row. In six cases the remaining masks are all
permutations and have a rainbow closed walk from vertex zero. Each
used entry equals one, hence the original colour is one almost
everywhere on its rectangle. Independent sampling in the specified
cells gives positive original rainbow density, a contradiction.
Repeated cell labels are harmless for homomorphism density.

The separate audit on those 18 cases uses permutation matchings
instead of sole-target propagation. At unit masses each positive
entry belongs to a supported permutation by doubly stochastic
decomposition. An edge offered by only one colour must occur in every
permutation of its decomposition, in both directions. Iterating these
constraints gives the same outcomes. This audit shares the initial
enumeration and capacity tests.

Finally, a new forbidden path closes in the averaged model because
the complementary triple already had positive integral on the reverse
rectangle and retains a positive coarse walk there.

## Robustness for unit cells

Retain only averages at least 1/120. Assume again that their products
create no forbidden path. Each colour loses less than 5/120 per row
since at least one target remains. By symmetry the same holds for
columns. For the original
ordered three-step integral between two cells the loss is strictly
less than (5+30+5)/120 = 1/3. Indeed a discarded first edge costs
at most its mass out of the initial cell since subsequent kernels
are stochastic. The last edge is analogous by reversal. A discarded
middle edge costs at most its total mass across all six source cells
since both outer integrals are at most one. These are integral bounds,
with no pointwise assumption on individual rows inside cells.
Consequently every allowed rectangle still has a positive path in
some order after discarding, by the original symmetrized value 1/3.
The six retained masks cover every edge since the six entries sum
to one. Both capacity tests remain valid by integrality of the set
sizes, since the total leakage for any test is below 30/120 < 1.

Thus we reach the same 18 maximal candidates. In quantitative, upper
bounds on each average are in units of 1/120. Start at 120 on a
listed edge, 1 elsewhere. For entry j of one colour at a source let
v be the sum of the other five bounds in its row. The entry is at
least 1-v/120. Every competing colour there and every other entry
of this colour at either endpoint is therefore at most v/120.
Eight sweeps suffice for the recorded checks. Twelve candidates
have a row with bounds summing to less than 120. For each remaining
candidate the program finds a closed six-colour walk whose six
deficit bounds sum to 46 units. The earlier deterministic walk
search here only suggests the walk. The quantitative bounds verify
it independently. On independent sampling of six points in its six
specified cells the expected product of the colours is at least
1-46/120 by the union bound for numbers in [0,1]. This contradicts
zero density.

Take the resulting forbidden coarse path. At almost every positive
middle edge, at least one outer row mass to its specified cell must
vanish, by Tonelli and zero original integral for that order.
The middle edge has mass at least 1/120 and density at most one, so
one of these two zero sets has relative mass at least 1/240.
The corresponding outer rectangle average is at least 1/120.
This proves genuine variation within a cell. In particular refining
by the neighbourhood indicators in QUOTIENT.md must split a cell.

## Verification scope

Six811.lean checks reflection, the coefficient contradiction, equality
of the three masses, a logical propagation rule and scaled arithmetic
for the quantitative bounds. Its integer versions of the homogeneous
linear implications suffice also for real masses by rational density
in rational linear subspaces (keep all active constraints as equations,
use elimination to obtain a rational basis, approximate within the
strict inequalities, then clear denominators). The arguments above
also work directly over the reals. The finite enumeration, its
translation to masks and the graphon arguments remain outside Lean.
The result does not exclude a finer model, remove the energy condition
or prove OneThreshold.
