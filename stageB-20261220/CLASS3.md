# A global Class 3 obstruction at symmetrized energy one

Use the probability-space conventions of GAPSEVEN.md. Assume a balanced
six-colour graphon W with zero rainbow six-cycle density and E=1.
After one global relabelling, suppose every positive rainbow triangle
integral has colour set in

    F = 013 024 035 045 125 134 145 234 235 345.

**Theorem.** These hypotheses are inconsistent. This is the P5 (Class 3)
family of REVISED.md, up to relabelling. The result allows mixed edges,
arbitrary vertex spaces in the standard graphon setting and noncommuting
operators. It needs a common family across all roots. It does not treat
arbitrary mixtures of rooted families or remove the energy hypothesis.

For the relabelling claim, call 0,1,2 low and 3,4,5 high, according to
triangle degrees 4 and 6. In a choice of one triple from each complementary
pair, the codegree of i,j is (degree(i)+degree(j)-6)/2, by counting
triples containing neither. If the all-low triple occurs, all low pairs
are used up and the family is the parity family. Otherwise the all-high
triple occurs, and each low pair chooses exactly one high colour.
Complementation determines the other triples. If high h occurs in k
of the three choices, its degree is 1+k+3+k = 4+2k, so the choices
are a bijection. This gives the displayed representative.

## Pointwise constraints, including the diagonal

Write T_i=6W_i. For a multiset of three letters write H for the average
of all six ordered products, retaining multiplicities. For distinct
letters the two complementary averages have product zero almost
everywhere by nonnegativity, reversal and zero rainbow density.
The energy identity in GAPSEVEN.md gives sum two almost everywhere.
Thus each takes values zero and two. Define B(x,y) to consist of the
ten triples taking value two.

For the diagonal, use the law of the six bounded L2 rows at a random
point. Each ordered product has a version given by the inner product
of the first row with the middle operator applied to the last row.
This is continuous on pairs of profiles in the strong L2 topology.
The row law has full measure on its support by separability. The
complementary identities therefore hold throughout the product of
the supports, since every open neighbourhood there has positive
product measure. This includes the diagonal. The integral of a
diagonal value of H is exactly the corresponding symmetrized triangle
density. Consequently B(x,x)=F almost everywhere, since F already
chooses one triple from each complementary pair.

For any two distinct letters i,j, summing H over all choices of
the third letter gives six, since sum T_i=6J and all factors preserve
constants. This also holds on the profile diagonal, by the same
continuity argument. If d_ij counts members of B containing i,j then

    H_iij + H_ijj = 6 - 2 d_ij.

Thus d_ij <= 3. At equality every repeated order on just these two
colours vanishes. On the diagonal this excludes all triangles using
exactly two distinct high colours. Together with F this gives the
test good in class3.py.

For almost every edge of positive colour a, no pair containing a
can have codegree three in B(x,y). Indeed T_i squared applied to a
nonnegative function f is positive almost everywhere on {f>0}.
Otherwise restrict f to its positive set of failure, obtaining g
nonnegative with positive integral but
0 <= ||T_i g||^2 <= <g,T_i^2 f> = 0, contrary to preservation of
integral. Use f=T_a(.,y) and Fubini. This proves the restriction
using the order i,i,a. There are 143 candidate families per edge
colour, indexed from zero in the driver.

## Pair records and safe elimination

For almost every x,y form the symmetric doubly stochastic matrix

    M_xy(i,j) = (T_i T_j + T_j T_i)(x,y) / 12.

Its support X is encoded on 21 unordered pairs including loops.
The row sums follow by summing over j. For a positive edge colour
a, each supported pair i,j must give an allowed triangle a,i,j.
This follows by integrating over the middle vertex, including for
mixed edges. Every matrix support is a union of symmetrized permutation
supports by doubly stochastic decomposition. Conversely the uniform
average of the corresponding symmetrized permutations realizes that
support. The driver starts with all such unions.

For a pair record (a,X,B) consider any s,t in X observed as colours
from x,y respectively to a third point z. More precisely, for an
unordered pair in X at least one orientation occurs on a positive
measure of choices. The following tests are symmetric under exchanging
the endpoints. Each pair of X followed by t gives a possible three-step
multiset from x to z. For three distinct colours it must belong to
B(x,z). For exactly two colours their codegree there must be below
three. This is the mask test allowed(s,t), where s is the positive
edge colour of x,z. The analogous test holds with endpoints exchanged.
All such path implications hold almost everywhere by Tonelli applied
to the nonnegative product integrals. Only finitely many colour choices
and records occur. In particular we can first take a typical pair,
then a typical third point, then a typical fourth point, without
assuming that a single prescribed point contributes positive mass.

In the search a triangle has edge colours a,b,c on xy,yz,zx and
masks X,Y,Z respectively. The tests in class3.c use the following
necessary conditions.

* X contains b,c and cyclically. No choice of one pair in each of
  X,Y,Z covers all six colours. Such a choice would close a rainbow
  six-cycle by integrating three independent middle vertices.
* The family on xy must allow Y followed by c and Z followed by b.
  Both tests use the same family. Apply this on all three edges.
* For a fourth point with edge colours s,t,u from x,y,z, the pairs
  st,tu,us belong to X,Y,Z. The family on the new edge from x must
  allow X followed by t and Z followed by u. Apply this at all three
  vertices. All colours must occur at each vertex among possible
  extensions by balance. Every supported pair in each original mask
  must occur in some extension, by its defining positive integral.

Mode 0 groups masks by off-diagonal bits, retaining the union of
possible loops. Optional loops may supply witnesses but are excluded
from required coverage and from restrictions on a prospective family.
They cannot participate in a six-colour matching. Mode 1 restores
exact masks. In both modes a required pair without a triangle witness
eliminates its record. Sorting the three base colours is safe because
vertex permutations act as all permutations of the three edges.

Mode 2 tracks the 143 families using five 32-bit words. For each
surviving edge state it requires triangle witnesses for every pair
in its mask and for every distinct triple in its family. It also
requires every pair, including loops, to occur on an adjacent mask
somewhere, since the integral of each entry M_xz(i,j) over z is 1/6.
Positive three-step integrals supply the triple witnesses by splitting
off one edge. The driver need only use necessary conditions. Each
deletion preserves all positive-measure states by induction. Counts
of ordered positions in the sorted triangle tests are diagnostics.
The final state count is 696.

## Terminal obstruction on a 3 edge

Since 345 belongs to F, its triangle density is positive. In particular
there is positive measure of pairs x,y with W_3(x,y)>0 and 45 in
their mask. The surviving possibilities for B(x,y) there are the
three family indices 50, 85, 115 for colour 3. Fix a typical such
pair and write f=B(x,y).

Sample z independently and draw s,t independently conditional on z
with probabilities W_s(x,z), W_t(y,z). Let Y be the mask on x,z
and g=B(x,z). The record (s,Y,g) survives. Y contains the pair 3,t,
since y witnesses this path almost surely in the joint experiment
(by Tonelli before fixing x,y). Y followed by t is allowed by f,
and 45 followed by t is allowed by g. These are precisely the three
filters in columns. No choice of a fourth-point witness is needed at
this stage.

Decompose M_xz into symmetrized permutation matrices supported on Y.
For one permutation p, store the unordered pairs of i,p(i) with
multiplicity. There are 388 different lists. For distinct i,j write
n_ij for the multiplicity of that pair in the list. Its symmetrized
entry is n_ij/2. The following 45 coordinates have zero expectation
when averaging over z,s,t and the convex decomposition.

1. The first ten are 6 times a colour indicator minus one for s and
   t separately, on colours 0 through 4. This uses balance.
2. Next come 3 n_ij - 1 for the fifteen distinct pairs. This uses
   integral M_xz(i,j) dz = 1/6.
3. For c=s and each triple r in F, then for c=t and each r in f,
   use 3 n_(r minus c) - 1 if c is in r and -1 otherwise. Indeed

       H_r(x,y) = 12 sum_(c in r) integral W_c(y,z) M_xz(r minus c) dz.

   For t the expectation before subtracting one is H_r(x,y)/2.
   For s it is H_r(x,x)/2. Both equal one. The latter is the reason
   for checking the diagonal separately.

Equivalently, for each z,s,t take the convex combination at the
matrix level and integrate those linear coordinates. No measurable
choice of permutation decompositions is necessary.

The driver gives fixed integer linear functionals on these columns.
In the three cases respectively the 148, 148 and 170 distinct columns
have minimum scores 4, 2 and 1. Their mean therefore cannot be zero.
This eliminates the positive 345 triangle and proves the theorem.

## Stability without an explicit constant

Let B_F be the sum of the unscaled triangle densities on distinct
triples outside F, one order each. Write rho for the mean unscaled
rainbow six-cycle density. There exists an absolute delta > 0 such
that every balanced graphon satisfies

    |E-1| + rho + B_F >= delta.

Here is a compactness argument spelling out why the diagonal test is
safe in the limit. For a sequence tending to zero in this display
construct nested finite partitions at levels k=1,2,... on each
space, starting from one cell. At level k refine until each colour
differs from its rectangle average by at most 1/k in rectangle cut
norm. Whenever this fails, split by the two witnessing sets. By
orthogonal projection the squared L2 norm of that colour's average
increases by more than 1/k^2. The other norms do not decrease and
their sum of squares is bounded by six. This gives uniform branching
bounds at each level. Pad with empty children, and by a diagonal
subsequence take limits of the cell masses and all rectangle colour
integrals at all fixed levels.

Realize the resulting tree of masses by nested intervals in [0,1].
The limiting step averages on positive rectangles are consistent
by additivity, balanced by the original row sums, symmetric, and sum
to one. Their L2 limit exists by orthogonality of increments and
bounded squared norms, and retains these properties. For each fixed
simple edge-coloured graph its density on the sequence converges to
that of this limit. Indeed replacing by level k changes the density
by at most the edge count divided by k by telescoping and layer cake
on the two endpoint variables. Step densities converge at each level
by the finite sum formula, ignoring vanishing masses, and L2 convergence
controls the last replacement by L1. All needed quantities here are
linear combinations of simple graph densities and constants. For E
expand each squared norm by joining two three-step paths along their
endpoints with separate internal vertices. No diagonal evaluations
are passed to a limit. The limiting graphon now violates the theorem.

This gives a qualitative gap also for large balanced finite graphs
with no injective rainbow cycle, in the diagonal-filled convention.
There rho tends to zero by the collision bound, so both E tending to
one and all outside triangle densities tending to zero cannot hold
along the same sequence. This does not prove OneThreshold.

## Replay and proof boundary

Run in stageB-20261220 with the Lean 4.36 Windows bin directory on PATH.

    clang -O3 -shared -fno-builtin -nostdlib -fuse-ld=lld class3.c -o "$env:TEMP\class3811.dll" '-Wl,--entry,entry'
    python -B emit_class3.py "$env:TEMP\class3811.dll" --check

The driver uses Python integers and fixed-size unsigned masks in C.
It checks the per-position limits before calling the native routine.
Use assertions. The emitter compares the complete transcript with
class3.txt and the generated rows with ClassThree811.lean. Run lake
build from the repository root. To regenerate a missing Lean file
omit --check. The emitter opens the destination exclusively.

The three Lean theorems check strict positivity on all projected
columns by kernel reduction. Zero coefficients are omitted and the
stored entries are shifted up by one, with the corresponding correction
to both sides of each comparison. Deduplication leaves 75, 74 and 23
projected rows. The executable search, exhaustiveness argument, graphon
identities and compactness proof remain outside Lean.
