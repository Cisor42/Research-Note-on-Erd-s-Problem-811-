# Odd cycles in the two-step support force a parity cut

Use the external-root setup in COUPLED.md. Assume that almost every
endpoint has at most six active distinct triples. There is no energy
equality assumption. For a typical intermediate vertex z let X(z) be
the simple graph on the six letters with edges ij for i different
from j and M_xz(i,j)>0.

**Result.** Either the ordinary graphon has a parity cut or X(z) is
bipartite almost everywhere. In the latter case one may sample only
involutions in the common-mask construction of ROWSIX.md. The number
of different perfect matchings of positive probability is bounded below
by three and above by seven, the latter by a computer-assisted test.

## Local test and a half of the vertices

For a typical fixed z, almost every y and every positive tag t on zy,
the family F(y) must contain every distinct triple obtained by adjoining
t to an edge of X(z). This is the usual last-edge Tonelli implication.
By TENSOR.md there are 30 possible families of size four, 360 of size
five and 2070 of size six. Indeed take the complementary-free extensions
of the four-triple core and add the orbit of the minimal six-triple
core. The routine odd checks two facts on this list.

* A five-cycle in X is impossible. Its sixth letter occurs as a tag
  with positive mass and would require the five cycle edges extended
  by that letter, which no listed family contains.
* If X contains the triangle A = 012, put D = 345. A tag t in A
  forces A. A tag t in D forces all three t-extensions of pairs in A.
  For each such t there are twelve possible families, all containing
  D and none containing a triple with exactly two letters in D.

These checks suffice by relabelling. In the triangle case the tags in A
and D cannot coexist at y by complement exclusion. Consequently the
endpoints with D tags form a set S of measure 1/2. On S the nine
triples with exactly two letters in D are absent.

## From the tight sum to the cut

Those nine H entries integrate to nine in total. On the complement
of S they sum to at most 18 by the three pair equations with distinct
letters in D, each of sum six. Equality therefore holds there almost
everywhere. In particular all three-step words using only D and at
least two distinct letters vanish there. This includes repeated
two-letter words. It does not use vanishing of monochromatic words.

Write W for the sum of the three D kernels and f for the analogous
sum on the external first step. Both have mass 1/2 in each row.
Let R consist of ordinary vertices sending no W mass to the complement
of S. Thus W equals one almost everywhere on R times S and zero on
R times the complement. Symmetry gives zero from outside S to R.

Whenever the external row uses a letter i in D at v, almost every
neighbour of v by a different letter j in D must lie in R: otherwise
the prefix i,j could be extended into the complement of S by W.
This follows by integrating the zero words. Since j has row mass 1/6,
v must belong to S up to null sets. Hence f is supported on S and is
one there by its integral.

At a typical z let I and O be the letters in D sending positive mass
from z into S and its complement respectively. Every letter is in at
least one set. For j in I and k in O we must have j=k: otherwise
integrating the prefix from S with external weight f=1, followed by
j to z and k out, gives a forbidden word. If both sets were nonempty,
a different letter could belong to neither. So each W row is exactly
the indicator of S or its complement. By symmetry the relative
orientation is constant almost everywhere, giving a parity cut.
The ordinary graphon need not have been assumed rainbow-free away
from the external root.

## The involution reduction

In the other case X has neither possible odd cycle length on six
vertices. Pick its first proper two-colouring in a fixed order.
Take the measurable permutation decomposition of ROWSIX.md. Each
permutation p in it uses only loops and edges of X. On one side use p,
on the other use its inverse. This is an involution. Swapping sides
gives a second involution, and their equally weighted average is the
symmetrization of p. Since M itself is symmetric this splitting
preserves M, and hence all transport constraints.

There are 76 involutions: one identity, 15 single transpositions, 45
double transpositions and 15 perfect matchings. Expected fixed points
equal one by the six diagonal means. Every imperfect involution has
at least two fixed points, so perfect matchings have probability at
least 1/2. Each one has probability at most 1/6 by any of its edges.
Thus at least three distinct perfect matchings occur. At equality
in the count all three have probability 1/6 and are edge-disjoint.

## More restrictions on the perfect matchings

For each sampled mask p of positive mass and each tag s, some
positive endpoint class f must accept all pairs of p followed by s.
Indeed each ordinary row uses each tag with mass 1/6. Moreover every
realized endpoint class accepts some tag for each such p, by independent
sampling of the endpoint and the lifted point (z,p). Test these
requirements jointly for a set of perfect matchings.

The program enumerates subsets of the fifteen perfect matchings,
modulo simultaneous permutations of the letters. For each set retain
families admitting a tag for every selected matching. Require all
twenty triples covered and each tag of each selected matching witnessed.
Iteratively remove a candidate without a compatible partner for any
of these requirements. Pair compatibility is the necessary condition
from COUPLED.md on the full three-step support, including self tests.
The test only uses perfect matchings as constraints. Other masks are
still permitted as witnesses in the transport certificates.

Finally for each selected matching p choose a family f_p realized on
a positive part of the lifted points of mask p. For two such independent
points with masks p,q the family f_q must accept p with the very same
tag that makes f_p accept q, by symmetry of W. Also the two families
must be compatible. After each choice the surviving endpoint pool must still cover all
twenty triples and supply all positive tag requirements for each
selected matching. The recursion fit tries all assignments and does
not require distinct labels on the two points. Failure is conclusive.
A success is only a necessary test.

| Matching count | Labelled sets after initial coverage | Still possible after fit |
| ---: | ---: | ---: |
| 11 through 15 | 0 | 0 |
| 10 | 6 | 0 |
| 9 | 555 | 0 |
| 8 | 2925 | 0 |
| 7 | 5880 | 540 |

The final test is run only from fifteen down through seven, so it
leaves the cases three through six untreated.

## Replay and scope

Run python -B sixlink.py in stageB-20261220. It imports fivepair.py
to check the old size-four and size-five graph. For the new pairs the
file sixlink.txt uses the format of COUPLED.md, with representatives
in the order S in the driver. The first two are the old size-four and
size-five types. The six new types have orbit sizes 360,180,360,360,
720,90. Generation uses the smaller orbit first for equal support
sizes. The driver checks 4852 certificates with integer arithmetic:
610 mass exclusions, 2052 face exclusions and 2190 witnesses for
the relaxation. The printed table counts surviving labelled partners
of each fixed representative. E.g. type 2, the minimal six-triple
core, permits no size-four partner and only two size-five partners
by orbit double counting. Regenerate with --emit in a separate copy
without sixlink.txt.

Run lake build at the repository root. SixLink811 checks the scaled
tight sum, no-split argument, relative orientation, involution step and lower matching count.
The graphon argument, selection of measurable decompositions, finite
enumerations and interpretation of certificates are outside Lean.

In a limit of arbitrarily large balanced finite counterexamples the
parity alternative is excluded by NEAR.md and the cut transfer from
WEIGHTED.md. Thus for an external root with no more than six active
triples almost everywhere in that limit, the bipartite reduction
applies. This does not exclude the entire size-six branch or prove
OneThreshold.
