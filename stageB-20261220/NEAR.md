# An explicit local-to-global lemma near a parity cut

Work with six symmetric [0,1] kernels W_i summing to one with row integrals
1/6 on a probability space. For K_n put W_i=1/6 at loops and otherwise
use the colour indicators, with uniform vertex measure. For a partition
into two sides and a choice of three crossing colours and three internal
colours, let D be the integral over ordered pairs of the total weight of
colours violating the indicated parity.

**Claim.** If D≤10^(-8), zero rainbow C6 homomorphism density implies
an exact parity cut up to null sets (possibly reassigning vertices).
For a balanced ordinary K_n with n≥10^8 the same bound on D forces
an injective rainbow C6.

## Three steps

Each side has measure within D of 1/2: at every point the mass of the
three crossing colours is 1/2 and its discrepancy from the opposite
side's size is bounded by the row's total error. Integrate.

Use one triple of colours. Take four prescribed sides in sequence,
constant for internal colours and alternating for crossing colours.
At the first and last sides take endpoint weights a,b between 0 and 1
with integrals α,β≥1/16. Integrate three-step walks along the four
sides, weighted by a,b. Let T be total weight using the triple, M
the weight using only one colour, and R that using all three.
Inclusion-exclusion gives R=T−E12−E23−E13+2M where Eij
counts equality at those positions. Each Eij≤αβ/12: bound the
remaining edge by one and integrate the two equal-colour edges with
endpoints fixed, getting at most 3·(1/6)^2, also when adjacent.
For adjacent equalities integrate the free end of the equal pair first.
Replacing each triple sum by one on its rectangle costs at most D
per edge, hence T≥αβ(1/2−D)^2−3D≥αβ/4−4D.

Write p_i for the mean of W_i between the probability measures
a/α and b/β (densities relative to the original measure).
Then Σ p_i≥1−D/(αβ) for these three colours. For the monochrome
walk restrict the second and third vertices further with weights
b and a, respectively. This is valid for both side patterns. Thus
M≥α²β² Σ p_i³≥α²β²(1−256D)^3/9.
Indeed the three-edge path integral of a bipartite kernel of mean p
is at least p³: for the probability law with density W/p on its
edge, the integral equals p times the expectation of the product of
endpoint degrees. Jensen on logarithms, then convexity of x log x
for each marginal, gives the assertion (p=0 is immediate).
Consequently R≥2(1−256D)^3/(9·16^4)−4D>3·10^(-6).
For an exactly balanced three-colour system with no loss on the
rectangles, the equality counts each equal αβ/12 and R=2M.

In the finite case we may insist that the four vertices be distinct
and avoid up to two prescribed vertices: the lost mass is at most
(6+8)/n since the sum of colour products on each walk is at most one.
Endpoint weights below use actual nonloop edges in the finite case.

## Reassigning vertices

For each vertex x and colour choose a preferred side of its neighbours
by larger mass, breaking ties consistently. That mass is at least
(1−1/n)/12 in the finite case and 1/12 in the kernel case.

If two colours from the same triple prefer opposite sides at x, take
one edge of each from x into its preferred side. Extend the first by
the remaining colour of this triple, staying on the side for internal
colours and changing sides for crossing colours. The first neighbour
can be chosen with positive mass so this extension has mass ≥1/16:
over all possible first neighbours the integrated deficit from 1/6
is at most D+1/(6n) (omit finite corrections for kernels), so the
exceptional set has measure ≤24(D+1/(6n)). Excluding x from this
extension costs at most 1/n additionally; to include that exclusion
in the preceding bound use 24(D+2/n) instead. This still leaves
positive mass. The extension and the second edge from x now give
endpoint weights of mass ≥1/16 for the other triple. Their sides
are opposite if that other triple crosses and identical otherwise.
Apply the three-step bound, avoiding x and the first neighbour in
the finite case. This closes a rainbow C6. For kernels this argument
applies on any positive-measure set of offending x, by integrating
the positive lower bound and the fixed edge weight (Fubini).

Thus in the absence of such cycles each triple has a common preferred
side at almost every vertex. Assign x to the preferred side of its
internal triple. We also need its crossing preference to be opposite.
If both triples prefer the same side, all six may only weakly prefer
it. In that case each individual mass on it is at most
1/2+D−5(1−1/n)/12. The other side therefore has mass at least
(1−1/n)/6−(1/2+D−5(1−1/n)/12)>1/16 for every colour.
Repeat the preceding construction with the first edge preferred
and the second on the other side, giving the same contradiction.

Finally take any wrong edge xy for this new assignment. Use the
other two colours of its triple, one from x and one from y, into
their preferred sides in the ORIGINAL partition. These sides are
equal for a wrong crossing edge and opposite for a wrong internal
edge. The remaining triple connects them by the three-step bound,
avoiding x,y in the finite case. For kernels integrate over wrong
edges of positive weight. This proves the claim since an exact finite
cut would require both sides to have size (n−1)/2 by cross degrees,
impossible. An empty side is also excluded by those degrees.
