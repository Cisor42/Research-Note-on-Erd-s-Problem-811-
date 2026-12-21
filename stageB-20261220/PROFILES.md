# Complementary paths with arbitrary positive cell masses

## Statement

Let six symmetric measurable kernels W_i between zero and one sum to
one, with row integrals one on a space of mass six (equivalently use
T_i = 6 W_i on probability space). Partition into four positive cells
a,b,d,e, of masses w. Group the colours into triples G and H. Assume
every ordered product using each colour of a triple once is supported
on the corresponding symmetric relation, modulo null sets.

* G has path a-b-d-e and loops at a,e.
* H has path d-a-e-b and loops at d,b.

Allowed rectangles need not be occupied. Assume each triple has at
least one positive within-cell three-step integral somewhere, possibly
in just one order. **This configuration is impossible.** If all four
masses are strictly between one and two, the within-cell assumption
can be dropped. This is a computer-assisted support proof.

For each triple with centered norm below one as in TRIPLES.md, the
return condition is automatic. Without returns, the symmetrized
stochastic average exchanges the two sides of a bipartition. Their
masses agree by stationarity, giving a mean-zero eigenfunction at -1.

## Row constraints

At a typical point x record its cell and the six nonempty sets of
labels reached with positive row integral. Positive-measure classes
of this finite record are called realized states. Write D(c) for the
two neighbours of c in the relevant relation. Use P(i,c) for the set
of points with i-support exactly {c}. Its mass is at most w_c by
stationarity.

For distinct i,j,k in one triple, the i-support at x times the
two-step jk-support at x lies in the relation. Indeed integrate the
product of the two row masses to any forbidden pair of cells over x.
By reversal this is a forbidden three-step integral, hence zero.
The same holds in reverse companion order. Thus each support is
either a singleton (pure) of mass at least one, or a pair D(c)
(split). In the latter case the two labels have unique common
neighbour c. Both companion orders end in c, so j goes entirely into
P(k,c) and k into P(j,c), by nonnegativity. In particular w_c >= 1.
Two splits with the same centre in a triple require w_c >= 2, since
the third colour would have to reach points with two pure rows to c.
The test allows such repetitions at and above two.

For each label set J the number of supports contained in J cannot
exceed w(J) because the six row measures sum to the underlying
measure. Inequality is strict if some support straddles J. We omit
the tests on {b,d} and {a,e}, which only weakens the filter.

Two realized states must admit some middle colour i on their
rectangle, even for a state paired with itself. Each i-support must
contain the other source label. Moreover the j-support at one end
times the k-support at the other must lie in the relation, in both
orders. Otherwise the positive middle-edge integral weighted by the
two positive outer row masses gives a forbidden product by Tonelli.
These checks are necessary even when edges are mixed. Each state
needs such a partner for every colour and every label that colour
reaches. A within-cell return also requires an admissible middle edge
with intersecting outer supports for that triple.

## Exhausting real masses by integer tests

The tests depend only on the integer parts and integrality flags of

    a, b, d, e, a+b, a+d

where letters now denote masses. All other tested sums follow by
complementation in six. For each feasible signature, relax its strict
unit intervals to closed intervals and keep its equalities. The
resulting bounded polytope has integral vertices. Indeed use the
two by two table with rows (a,b),(d,e) as a flow from two row nodes
to two column nodes, with supply arcs from a source and discharge
arcs to a sink, total six. All arc bounds are integral. At a
fractional vertex the fractional edges have no node of degree one
by integral balance. An undirected cycle of them permits small
opposite flow perturbations, a contradiction. The auxiliary flows
are determined by the table.

Take affinely spanning vertices, at most four since the dimension
is at most three. Their mean satisfies every original strict
inequality, including positivity, since no such boundary contains
the whole polytope. This gives a representative of denominator at
most four. The relabeling (a,b,d,e) -> (d,a,e,b) exchanges the
relations and preserves the tests. Taking the least signature under
its powers leaves 187 cases.

## Finite elimination

Run python profiles.py without -O and compare with profiles.txt.
Bits 1,2,4,8 denote a,b,d,e. After the case index, denominator and
four numerators, the counts give rows, states after the self test,
sizes after successive global pruning passes and final size, then
the number of surviving orbits.

Delete states missing any required partner until stable. If required
returns lack witnesses discard the pool. To test a root restrict to
its possible neighbours and repeat pruning. If the root dies, no
realization containing it was possible since every pair of realized
states must be neighbours. Delete its entire orbit under independent
permutations within triples. The global pool is invariant after each
completed pruning pass (greatest fixed point by monotonicity) and
each orbit deletion. Relabeling a hypothetical realization therefore
justifies testing one representative. Iterate to stability.

Only case 42 survives, with 8928 rows, 13248 states after the self
test, 8784 after initial pruning and ultimately 288 states in eight
orbits. Its representative has equal masses but its signature means
a+b=a+d=3, so the actual masses are (x,3-x,3-x,x), 1<x<2. The eight
rows in the transcript, checked by assertions, imply that in each
source cell u each triple has exactly one split, centered at u*,
where * reverses a,b,d,e. In particular w_u = w_(u*).

## Closing the entire surviving family

Fix a centre c. Each split colour occurring on a realized state in
c* forces its two companion pure sets to c each to occupy mass at
least one **in a single cell each**. Indeed the transition to each
set is by the other companion, itself pure on that state, with row
mass one and density at most one. Different colours' pure sets to c
are disjoint since w_c < 2. Thus at most four colours can be forced
in this way, as no cell holds two disjoint unit pieces. Each triple
already forces two. Variation of the split colour in either triple
would force a fifth. Hence each triple has a fixed split colour for
each centre.

For that triple the whole cell c* now splits at c. By stationarity
each companion pure set to c has mass at least w_(c*) = w_c, hence
exactly w_c. These two colours have exhausted their incoming mass to
c and cannot split towards c. If centres c and t are adjacent, the
split at t reaches c, so it must use the split colour of c. Along
the path this gives a single global split colour s per triple.

Write j,k for its companions. All j rows from c* go into P(k,c)
of equal mass, so by stationarity they fill it. Each cell meeting
P(k,c) in positive mass must receive some such rows, and each of
these pure rows requires mass at least one in that intersection.
Since w_c < 2 only one cell can occur. The four positive sets P(k,c)
partition the space, so each is a whole cell. Likewise for j.
Consequently j,k induce permutations J,K of cells, involutions by
symmetry. The forced orders give f(u)=u*=KJ(u)=JK(u).

In order j,s,k the exact label support from u is K(D(f(J(u)))) =
K(D(K(u))). It is contained in D(u), hence equal by size. Thus K
and similarly J are automorphisms of the path with endpoint loops.
Both complementary paths have the same two automorphisms, identity
and reversal. But the four pure colours across the triples need four
distinct targets at each input, since every mass is below two.
This contradiction finishes the proof.

## At symmetrized energy one

Use QUOTIENT.md. At E=1 the two averages sum to 2 on probability
space and are pointwise disjoint, so on any separating partition
each rectangle is monochromatic for the pair with value 2 on its
chosen side. For a pair with both centered norms below one, four
cells would force complementary paths off the diagonal. A leaf
without a loop would need its sole neighbour to have mass three
in our units. The vertex at distance two from that leaf would then
already see mass three from this neighbour and still have to see the
positive fourth cell, impossible. Thus all leaves have loops, and
the other path excludes all internal loops. The theorem applies.

Five cells are impossible too. Merge any identical rows of the
binary rectangle matrix, also merging identical columns by symmetry.
This would reduce to at most four cells. Otherwise two distinct rows
of mass three cannot contain one another. They intersect if and only
if they also omit a common cell, since intersection and common
omission have equal mass. Five811.noFive proves that no symmetric
five by five Boolean matrix has these pair conditions, including
arbitrary diagonal. Hence **every separating partition for such a
pair needs at least six positive cells**. Without a parity cut at
least two pairs meet the norm condition by TRIPLES.md. In particular
a common separating partition at E=1 with at most five positive
cells forces a cut.

Profile811.lean verifies the abstract pruning implications and two
integer facts. Five811.lean checks the five-row contradiction in Lean.
The Python enumeration, analytic support arguments and their linkage
are outside Lean. No conclusion here removes E=1 from the six-cell
bound, rules out all other loop placements at general energy, or
establishes OneThreshold.
