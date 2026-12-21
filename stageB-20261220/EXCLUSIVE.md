# Exclusive deficits on the end edge of a path

Under the equal-cell path hypotheses, no triple G can be the sole
deficient triple at both ends of an edge joining a leaf of its own
path to its neighbour. Name those targets e,d with e the leaf.
Use the table of ONECLEAN.md, with no assumption on a or b.

Indeed INCIDENCE.md at e gives even G Y and V events, each of mass
3/2, and no hole at e. The colours of Y and V coincide since V
reaches d where Y has saturated both companions' pure masses. Write
i for that colour and j,k for the companions. Neither j nor k can
ever split towards d or e. At d the same incidence bound requires
at least three units: only i is available there, via V and X, so
X also has mass 3/2. Since its G centre is b, this saturates both
companions' pure masses to b as well. Hence j,k never split, since
only a remains. Also d has no hole by equality.

On the G V event the j rows go entirely to P(k,e), of the same
mass 3/2. This latter set is a whole cell: each positive cell piece
receives flow and must weigh at least one since j is always pure.
Likewise P(j,e) is a whole cell. They occupy two different cells.

On that same event all H splits must avoid d,e, because the even
V uses the residual halves at both. Thus precisely one H split is
needed on U, whose centre in H is e. The two companions in H are
pure and fill their prescribed unit sets to e, which must therefore
be confined. But at most two H pure sets to e can be confined, since
G occupies two cells and the other two can each hold only one such
unit set. This forces a unique H split colour on the G V event,
contradicting its unit capacity at centre e.

## Consequence when all four targets have deficits

Some triple must be the sole deficient triple on **two opposite
targets**, and cannot be sole on any more. Indeed write A,B for the
disjoint sets of targets exclusive to G,H respectively. Neither
can have three elements: any three contain a full end edge of the
corresponding path. If either has two adjacent elements in the split
square, the remaining two have deficits in the other triple,
contrary to FOURDEF.md. Finally if both sets have size at most one,
choose a square edge containing A and avoiding B (each vertex has
two neighbours). G has deficits on that edge and H on its complement,
again impossible. Thus at least one exclusive pair is opposite.
The other two targets have deficits in the other triple and may
also carry additional deficits.

## At most one shared target

If both remaining targets were shared, one triple G would be deficient
at all four targets while H is nondeficient on an opposite pair.
Apply INCIDENCE.md at both H-nondeficient targets. Their G centre
pairs partition the four centres. Hence every G centre supplies an
even event of mass 3/2. For adjacent centres in the G path the two
colours must agree: the split from one reaches the other, where both
companions of that other event are saturated. By connectivity all
four events use a common colour i. The two G companions are pure
everywhere and their pure sets are whole cells by the final argument
of FOURDEF.md.

Choose an H-nondeficient centre z. On B(i,z) the even G row leaves
no other split from G. Use the
two opposite H-nondeficient targets, which have no holes by incidence
equality: the G split at z hits exactly one of them and supplies
its full half. Thus no H split can hit that target. Each H split must
reach the other one, contributing at most a half. If two H splits
occur their supports must be distinct, so each reaches a different
one of the remaining two targets. One of these is already reached
by the G split. Adding a strictly fractional contribution there
to a half cannot give either a half or three halves. There cannot
be three H splits since only two different supports remain.
Consequently exactly one H split occurs, even and complementary.
Its centre is z, its two H companions fill confined unit sets to z,
and the G companions already occupy two whole cells there. As in
the end-edge argument this forces a single H colour for an event
of mass 3/2 at a centre of capacity one, impossible.

## No shared target

In fact even one shared target leads to the preceding case. Suppose
G has the exclusive opposite pair. Each of the two end edges of its
path has one exclusive vertex. If a third vertex is shared, take
the end edge containing it. Both its vertices are G deficient and
one is exclusive. If the exclusive vertex is the leaf, INCIDENCE
at that leaf forces both centres on this edge to have even events
of mass 3/2. The internal centre reaches the other internal vertex,
so the latter receives 3/4 by one split colour and is G deficient
too. If the exclusive vertex is internal, its two neighbours are
the leaf and the other internal vertex. The other internal vertex
is opposite the exclusive vertex, hence also G exclusive. Incidence
at the exclusive vertex forces even events of mass 3/2 at both
neighbours. The other internal vertex reaches the far leaf, making
that leaf G deficient. Either way G is deficient everywhere,
contradicting the preceding section.

Thus in the four-deficient-target case the only two remaining
assignments are GHHG and HGGH in path order, with the letter
recording the unique deficient triple. These are necessary conditions,
not examples.
