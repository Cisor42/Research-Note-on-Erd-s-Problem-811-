# The size-five alternative at arbitrary energy

Use the external root of COUPLED.md with complementary products zero.
Count a labelled family only if its endpoint set has positive measure.
Then either a positive measure of endpoints have at least six active
triples, or almost every endpoint has exactly five and at least seven
different labelled families occur. If any size-four family occurs,
the measure with at least six is at least 1/6.

## Cover check

By TENSOR.md sizes four and five come from A = 024 035 125 134 and
its admissible one-triple extensions. The driver checks that the
orbits of A and A plus 045 exhaust these 390 families. The letter B
in fivepair.py denotes the latter, not the size-six core of TENSOR.md.

Use the two-tag test of COUPLED.md on the small families. Of 208
representatives 54 fail the mass test and 85 fail the face test.
Keep the remaining 69 as possible edges, regardless of whether they
are realizable. The neighbourhoods including self have sizes 86 and
127 respectively. All occurring small families are pairwise adjacent.

For a chosen anchor, recursively add a neighbour covering a missing
triple with fewest available choices and intersect the candidates with
its neighbourhood. Skip earlier alternatives within the same loop:
any covering clique contains a first such choice in the search order.
Stop at coverage. Thus every covering clique containing the anchor
contains a reported subcover. Counts describe search leaves, not all
supersets. There is no cover containing A. In that case one of the
twenty H entries vanishes on the entire small part up to null sets,
so its integral one and upper bound six give the claimed 1/6.

Otherwise if there are only small families, all have size five and
they cover all twenty triples by the same integral. Relabel one to B.
No search leaf uses fewer than six families. If exactly six occur
they themselves must be a reported leaf. Every family has a private
triple in that leaf, checked directly. Each such triple has integral
one and is supported within its own class, so all six class masses
are 1/6. Every private triple attains six almost everywhere in its
class. The pair sum six forbids sharing a pair with another active
triple there. This eliminates 7305 of 7312 six-family leaves. The
other seven have at least twelve private triples in total.

## The last seven leaves

No mark can lie in a private triple: pairing that mark with a second
letter of the triple would require a positive repeated term in an
already saturated pair equation. In each remaining class exactly
one letter lies outside all its private triples. Thus the external
row is pure on each class. Six leaves repeat a forced letter, violating
balance. In the last leaf all six letters occur, so name the classes
U_i by their letters. The driver checks that every unordered distinct
pair belongs to some private triple.

For each such pair ij choose a typical endpoint y attaining six on
a private triple L containing it. Splitting by last letter s gives

    H_L(x,y) = 2 sum_{s in L} integral T_s(y,z) M_xz(L minus s) dz.

Each integral is at most one. For s outside ij in L, M_xz(i,j)=1
almost everywhere on the positive set of W_s(y,z), of measure at
least 1/6. Its mean is exactly 1/6, so it vanishes elsewhere. This
does not presume that the three neighbourhoods cover the space.
Every off-diagonal entry is therefore binary, and stochasticity gives
the same for loops. M_xz is a symmetric permutation matrix.

Before symmetrizing, the entry is six times the integral of W_j(z,.)
over U_i. These numbers are in [0,1], hence coincide with their binary
symmetrization. Thus z sees the classes in pure colours described by
an involution. As in COUPLED.md symmetry makes this permutation depend
only on the class of z. The resulting table d satisfies d(i,j)=d(j,i)
and d(i,d(i,j))=j. The driver fills the first empty cell with each
possible colour, propagating all permutations of the three letters,
which is exactly closure under these two identities. There are 480
tables. For every endpoint class b, paths through classes i,j give
the words i,d(i,j),d(j,b). Every table gives eight distinct rainbow
triples at every b, contradicting five.

## Replay and boundaries

Run python -B fivepair.py here. The two certificate files use the
COUPLED.md order and format on the new representatives. Only negative
decisions are required for the cover graph. Additional zero functionals
in fiveface.txt give an optional diagnostic, unused in the theorem.
For a selected finite list of endpoints condition on all their tags,
then decompose the conditional two-step matrix as in COUPLED.md.
Each pair projection must score zero. Intersect the permitted permutation
masks for each tag and across endpoints. The six tag-wise maxima of
directed nonloop counts must sum to at least 30 by the uniform pair
means. Passing this test does not prove existence of a common law.

Lake build checks four scaled arithmetic steps in FivePair811.lean.
Enumeration, graphon arguments and certificate replay remain outside
Lean. No general size-six bound or OneThreshold proof is claimed.
