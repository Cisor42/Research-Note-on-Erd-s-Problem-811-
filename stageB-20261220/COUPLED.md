# Common-root obstruction at arbitrary energy

Use the balanced kernels of TENSOR.md, with no energy assumption. Call
a support minimal if it is exactly a relabelling of A, B, C or D in
that note. The active family at x,y consists of the distinct triples
L with H_L(x,y)>0. Write a strict extension for a family containing
a minimal configuration and at least one more triple.

**Theorem (computer assisted).** In a zero-rainbow graphon, for almost
every root x a positive measure of y have strict extensions. If any
minimal family of type A, B or C occurs with positive measure in that
row, the measure of strict extensions is at least 1/6. In general
there is an absolute positive lower bound, also with a uniform positive
threshold on the required entries. A finite version holds at every
vertex of sufficiently large balanced counterexamples.

## External root formulation

Keep the balanced six-colour graphon on the ordinary vertices. The root
may be specified by any measurable functions f_i in [0,1] summing to one,
each of integral 1/6. Use 6 f_i on the first step of each T product from
the root. Require only H_L(x,y) H_{L complement}(x,y)=0 almost everywhere
for each complementary pair. This follows at typical roots by the
nonnegative cycle integrals in the original problem.

The pair equations of TENSOR.md hold by balance. For almost every y
each a with f_a(y)>0 is a mark, meaning H_iia(x,y)>0 for every i.
Indeed the order a,i,i equals T_i squared applied to 6 f_a at y.
If this vanished on a positive part of the positive set of f_a,
restrict f_a to that part to get a nonzero g. Then
0 <= ||T_i g||^2 <= <g,T_i^2 f_a> = 0 contradicts preservation of
the integral. Thus the four-configuration theorem applies. Also
every H_L integrates to one in y and is bounded by six.

## Two endpoints must share one distribution

Fix typical endpoints y,w of families F,G from this root. They can
be sampled independently, including from the same positive-measure
class. Choose z uniformly and tags s,t independently conditional on z
with probabilities W_s(y,z), W_t(w,z). Use M_xz of ROOTED.md with the
external first step. It is symmetric doubly stochastic and each entry
has z-average 1/6. For each tag pair integrate M_xz against the tag
probability and divide by its integral if positive. The resulting
matrix is doubly stochastic. Decompose it into permutation matrices.

Thus we have a distribution on columns (p,s,t), with p a permutation.
For each i with k=p(i), the three distinct letters i,k,s, if distinct,
must form a member of F. Likewise i,k,t must be allowed by G. Indeed
a positive entry in the integrated matrix witnesses an ordered product
by appending its tag. Conversely, all positive H entries, including
repeated multisets, must be hit by positive columns in the corresponding
tag group. This follows by splitting off the last edge in a positive
order, summing over the other tag and using nonnegativity in the
decomposition. Both directions merely test positivity. No measurable
choice of decompositions over z is needed.

A column counts its six unordered pairs i,p(i) with multiplicities,
one s and one t. Its mean multiplied by six is

    b = (1 per loop, 2 per nonloop, 1 per s, 1 per t).

These are 33 coordinates. Equality of two encoded columns preserves
both hit sets. The following relaxation is used: require this mean,
all active hits, and at least one common mark per endpoint (possibly
different between the endpoints). No joint realizability beyond
these conditions is assumed.

## Integer certificates and row coverage

The file coupled.txt has 607 rows for the driver order of family pairs.
Choose the first representative, vary the second modulo its partner's
stabilizer, and use exchange of endpoints between types. This procedure
does not need to quotient by exchange within a type. Every row starts
with two type indices starting at zero and a twenty-bit support in
lexicographic triple order for the second family. The remaining fields
are the certificate kind and its integer vector.

* 200 mass exclusions have a functional nonnegative on all columns
  and negative on b.
* 399 face exclusions have a functional nonnegative on all columns
  and zero on b. Only zero-score columns may carry mass. Their union
  of hits fails a required triple or admits no mark at one endpoint.
* 8 surviving representatives have nonnegative integer column weights
  of positive sum. The verifier checks the normalized mean and all
  required hits. These are witnesses only for the relaxation.

After restoring all labels and both endpoint orders the following
counts are for one fixed first family. The last column counts the
union of active triples among all compatible minimal partners.

| First | A | B | C | D | Covered |
| --- | ---: | ---: | ---: | ---: | ---: |
| A | 2 | 0 | 0 | 0 | 8 |
| B | 0 | 1 | 2 | 0 | 15 |
| C | 0 | 2 | 3 | 0 | 16 |
| D | 0 | 0 | 0 | 6 | 20 |

For A the survivors are itself and the family of its complements.
For any fixed positive-measure A, B or C choose a triple not covered
by the compatible minimal partners. Its H has integral one, is at
most six and vanishes almost everywhere on the minimal part of the
row. This proves the 1/6 bound in those cases.

## No row consisting entirely of D

Suppose almost every endpoint y has family D_a, all ten triples omitting
a single colour a=a(y). Sum the ten pair equations for pairs outside a
in the normalization H (pair sum six). Each active triple is counted
three times. Hence the sum of the twenty distinct H values is at most
20. Its y-average is 20 so equality holds almost everywhere. All
repeated entries on two distinct letters outside a vanish. No colour
other than a can be a mark. Thus f_a(y)=1 and the six label classes
U_i have measure 1/6.

Fix typical z and let Z be the nonloop support graph of M_xz. For
every edge jk of Z and almost every y in U_i, any positive colour t
on yz must satisfy

* if i belongs to jk then t belongs to jk,
* if i does not belong to jk then t differs from i.

These follow by appending t and using D_i. If i has two neighbours
then yz must be pure i throughout U_i. This gives M_xz(i,i)=1 by
the external-root formula, contradicting a nonloop at i. If i has
no neighbours then M_xz(i,i)=1 by stochasticity, forcing pure i
on U_i and ruling out any edge of Z away from i. Therefore Z is
empty or a perfect matching. In the matching case y in U_i must
see z in the matched colour, since another edge rules out i.
In the empty case it sees z in colour i.

Consequently z has a permutation p_z, either identity or a fixed-point-free
involution, describing its pure colours to all six classes. For any
positive-measure permutation types in U_b and U_i, symmetry gives
p_z(i)=p_y(b) by sampling from their product. Fixing a type in each
U_i shows all types in U_b agree on every argument. Write p_b for
the resulting permutation. We have p_b(i)=p_i(b), and for each i
the map b to p_b(i) is a permutation. Some b gives p_b(i)=i, so
p_b must be identity. Relabel it 0.

Now p_i(0)=i and p_i(i)=0. On the other five colours each pair i,j
of distinct letters has a third distinct nonzero letter k=p_i(j).
The involution and symmetry identities give p_i(k)=j and p_j(k)=i.
Thus the ten pairs would partition into threes, impossible.
Coupled811.noTable checks this last obstruction by a direct argument.

## Uniform threshold and finite transfer

For a vector of twenty H values let Q be the maximum, over all minimal
families and one extra triple outside that family, of the minimum on
those required coordinates. This is continuous and in [0,6]. We have
proved integral Q > 0 for every external-root instance with complementary
products zero. In fact for some universal epsilon > 0, if the sum of
integrals of complementary products is at most epsilon, the set where
Q >= epsilon has measure at least epsilon.

Otherwise take a sequence failing with epsilon tending to zero. Use
the nested partitions of CLASS3.md, also refining at level k by the
six unary f_i values rounded down to multiples of 1/k. This costs
uniformly bounded additional branching at each level and gives L1
error at most 1/k for the unary averages. The limiting step averages
give the same balanced graphon and unary constraints by consistency
and L2 convergence. All joint moments of the twenty H values converge:
expand into paths meeting at y, with fresh intermediate vertices for
every factor and a unary weight at each first vertex. The resulting
ordinary edges form a simple graph. The same telescoping bound applies
to those edges, and the unary errors are controlled by L1. Polynomial
approximation on the compact cube gives convergence of integral Q.
In the limit all complementary products vanish almost everywhere by
nonnegativity, yet integral Q is zero, a contradiction.

For N=6n+1 use the loop-filled graphon with W_i=1/6 on diagonal cells.
At any vertex x take its row for f. Each complementary product integral
is bounded by 6^6 times 15/N in the absence of an injective rainbow
cycle through x. Indeed the five sampled vertices and the prescribed
root can collide in at most fifteen ways. Hence for large N at least
epsilon N endpoints have a strict extension witnessed at threshold
epsilon in these scaled three-step kernels. Endpoints equal to x and
walks with repetitions may be discarded at a loss tending to zero
(for distinct fixed endpoints only two intermediate vertices are
sampled). No numerical epsilon is claimed. This does not give a sparse
three-colour union or prove OneThreshold.

## Reproduction

Run python -B coupled.py in this directory. Replay enumerates permutations
and checks the integers directly without calling the optional simplex
search. To regenerate use --emit only in a copy without coupled.txt.
From the repository root run lake build with Lean 4.36. Coupled811
checks the involution contradiction and the scaled zero-score principle.
The transport and compactness arguments, use of TENSOR.md, exhaustive
pair checks and their correspondence with graphons remain outside Lean.
