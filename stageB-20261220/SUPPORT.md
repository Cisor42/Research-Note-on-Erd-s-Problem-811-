# A two-colour support test at a root

**Theorem.** Let W be a balanced six-colour graphon of zero rainbow
C6 density. Write S_i(x)={y:W_i(x,y)>0}. At almost every root x,
μS_i(x)+μS_j(x)≤1 for every distinct i,j. If equality holds on
a positive measure of roots for even one pair, W is a parity cut.

Put T_i=6W_i, symmetric stochastic operators. Fix a typical root x
and two colours i,j, and put I=S_i(x), J=S_j(x). For any product P
of the remaining four operators, each used once, the kernel vanishes
on I×J almost everywhere: otherwise the two edges to x close a
rainbow walk, contrary to the rooted zero density. Thus
P 1_J≤1−1_I and the measure bound follows. Reversibility and the
availability of every order give both directions at equality.

## Norm-preserving paths

Let f=1_I−μI, g=1_J−μJ. At equality Pf=−g and Pg=−f for all
orders. Thus h=f+g has eigenvalue −1 for every order, and f−g
has eigenvalue +1. Both are mean-zero. For either nonzero vector v
with eigenvalue σ, every partial product in distinct letters preserves
its norm by contraction and completion to a full order. Two partial
products with the same subset give the same vector: apply a common
completion on the left and use that a contraction preserving norms
on two vectors preserves their difference (the defect I−P*P is
positive semidefinite). Denote the resulting vector by v_B.
On the span of these 16 vectors each remaining T_c toggles membership
of c in B. This follows in the reverse direction too since equality
in ||T_c w||≤||w|| implies T_c² w=w. Hence these are commuting
involutions there with product σ. Decompose v into joint eigenvectors
with four signs having product σ.

Each such real eigenvector u has constant absolute value almost
everywhere. Indeed along colour c edges, u(y)=s_c u(x) by equality
in conditional Jensen. Any invariant level set of |u| of positive
measure has measure ≥4/6 by the combined degree and total weight
bound, so two disjoint positive level sets are impossible (apply to
a threshold and its complement). Normalize to ±1. Its mean is zero.
The same argument for the product of two sign functions of the same
character gives uniqueness up to sign. Hence only finitely many
possible sign partitions arise from the four operators. All row
identities for them may be imposed before choosing the typical root.

If σ=−1 the four signs sum to ±2. Since Σ T_c=6 times the projection
onto constants, the remaining i,j both have the opposite majority sign
on u by equality in the triangle inequality. This gives a parity cut.
We may thus suppose f+g=0. Then I,J partition the space. Both have
positive measure. Decompose f using σ=+1. Four equal signs are
impossible by the same sum identity, so all characters have two
plus and two minus signs.

## Two independent sign partitions

If two distinct characters occur, take two corresponding sign functions.
Their joint cells are labelled by two bits, with each of the four colours
translating labels by a fixed vector. Opposite characters are impossible:
the product of the functions would be a mean-zero sign flipped by all
four colours, violating the sum identity. Thus the four translations
are all distinct, since the sign rows are balanced, different and not
opposites. All cells have measure 1/4 by stationarity. Each colour
reaches its target cell with degree 1/6. Any prescribed two successive
colours connect almost every pair of points in the corresponding cells
with positive kernel, since 1/6+1/6>1/4.

For each difference d of cell labels, the combined i,j mass to the cell
at difference d is 1/4−1/6=1/12 at every typical vertex. If colours i
and j both occur with positive edge mass at this difference, choose
oriented i and j edges (a,a+d) and (b,b+d), writing labels only.
If a+d≠b, join them cyclically by two disjoint two-letter words:
both required translations are a+d+b, and the four translations
partition into two pairs with any prescribed nonzero sum. This closes
a rainbow cycle with positive density by the preceding positivity.
If d≠0, reversing the j edge can always achieve a+d≠b.
For d=0, both colours occurring would force their source label sets
to be the same singleton, contradicting combined mass in every cell.
Thus each difference belongs to just one colour. Each gets two
differences by the degrees. The two differences assigned to i form
one coset of a subgroup of order two, the other two its complement.
The corresponding binary partition gives the required cut.

## Just one sign partition

Now f is a multiple of a balanced sign, so I,J are the two halves.
For the four remaining colours each edge preserves or swaps halves
as specified by its sign. Assign i and j their respective actions
at x (opposite to one another). For almost every point y opposite
to x, some two distinct remaining colours connect x to y in two
steps with positive kernel: the union of the four neighbourhoods
at each point has measure ≥2/3, and an intermediate neighbour
cannot use the same colour on both edges since x,y are opposite.
After this two-step prefix take a j edge from y and then the other
two remaining colours, closing by i at x. If that j edge has the
wrong action, the last endpoint belongs to I, because the product
of the four signs is +1. Closure then has positive weight, impossible.
Thus j acts correctly at almost every y opposite x. Exchanging i,j
gives the same for i. By symmetry no wrong edge touches that half.
At all other vertices the four colours already use exactly 1/3 of
each side; the crossing one of i,j must therefore use the remaining
1/6 on the opposite side, and the internal one stays internal.
This proves the theorem.

No claim is made that an arbitrary zero-density graphon must attain
the support bound. The test refers to actual positive supports, not
to a graph with small but nonzero walk density.
