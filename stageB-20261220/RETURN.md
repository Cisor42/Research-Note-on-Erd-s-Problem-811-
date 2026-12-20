# Excluding two or more split colours at every centre

Use the four equal cells and the complementary paths with endpoint
loops of SPLIT.md. For each triple and centre c count the colours i
with B(i,c) of positive measure. **At least one of the eight counts
is at most one.** This rules out the entire coverage case, including
full coverage. We use only Forced rows and Saturation from SPLIT.md.

Suppose every count is at least two. All assertions about sets are
modulo null sets. Recall the saturation conclusions. Exactly two
colours split at each point, evenly and on complementary supports.
The four pure colours target distinct cells. Each P(i,c) weighs 1/6.
On B(i,c), the j row fills P(k,c) with density six and the k row
fills P(j,c), where i,j,k are the three colours in one triple.
Call a pure set confined if it lies in one cell. Thus on B(i,c)
the j row is pure exactly when P(k,c) is confined.

For each colour i the masses of B(i,c) and B(i,c*) coincide. Indeed
each target cell receives total mass 1/4 by stationarity, of which
1/6 is pure. The two split sets reaching it have masses summing to
1/6. For the four possible supports 12,13,24,34 these equations give
equal masses on complementary supports. In particular occurrence at
c implies occurrence at c*.

## Confinement

Fix one triple and centre. Take two occurring colours i,j. On B(i,c)
at least one of P(j,c),P(k,c) is confined since three splits cannot
coexist. Likewise at least one of P(i,c),P(k,c) is confined. If both
P(i,c) and P(j,c) were unconfined, then on both B(i,c) and B(j,c)
colour k would split at c*. But on B(k,c*) colour i has a fixed
distribution over cells since it fills P(j,c*). It cannot split on
the first positive set and be pure on the second. Thus at least two
pure sets per triple are confined. For a given centre all six pure
sets are disjoint and two confined ones cannot fit in a single cell.
Hence exactly two per triple are confined and all four cells are used.

Now name the exceptional unconfined colour k and the other two i,j.
At least one of i,j occurs, say i. On B(i,c) colour j splits at c*,
so k is exceptional at c* too (i splits on this subset of B(j,c*)).
By opposite masses both i,j occur at both centres. The split rule
gives B(i,c)=B(j,c*) and B(j,c)=B(i,c*). Comparing the full k rows
on each equality gives

    P(j,c) = P(i,c*) inside cell d,
    P(i,c) = P(j,c*) inside cell e.

Here d and e differ. Every confined pure occurrence therefore comes
paired with another one targeting the opposite cell. On B(i,c) the
only pure colour in the triple is k, targeting d. Its pure set P(k,d)
cannot be confined since it has no mate there. Similarly P(k,e) is
unconfined by using B(j,c). Thus k is exceptional at both d and e.

## The two opposite pairs

P(i,c*) inside d sends mass at least 1/6 from d to c* in colour i.
Reversibility gives the same flow back. Split rows alone could send
at most (1/4)/2. Thus P(i,d) meets c* in positive measure and, being
confined, lies inside c*. Likewise P(j,e) is inside c*. But
P(i,d)=P(j,d*) by the preceding pairing at d. As two sets of mass
1/6 in c* overlap, the disjointness of distinct targets for j implies
e=d*.

Write C={c,c*}. Each triple defines a map on the two opposite pairs
by sending C to the pair of cells containing its confined pure sets
for c. The coincidences make this independent of representative.
The reverse flow just proved makes the map an involution. The two
triples have different images at each pair, since their four confined
sets occupy four distinct cells. One triple G thus acts by identity
and the other H by exchange. H has the same exceptional colour at all
four centres, since the exception propagates to both image cells.

## A forbidden return

Fix C and use i,j,k,c,d as above for G. In particular d belongs to C.
At any point with i split and some pure G colour targeting C, the
point itself lies in the union of the cells of C. Indeed H has at least
two pure colours, so at least one is confined (only one colour can be
exceptional). Its mate is also pure. Their targets form an opposite
pair which cannot be C, since a G colour already uses one target in C.
The exchange map for H puts the point inside C.

Apply this to B(i,c), where k is pure towards d. These points are
inside C. Their i rows fill P(k,c*) by B(i,c)=B(j,c*), and send
half their mass outside C since D(c) meets each pair once.
Consequently there is positive i flow from these points to points y
outside C with k pure towards c*. At such y, i cannot split by the
preceding paragraph. But a pure i row returning to C would put y in
a confined P(i,t) for t in C, located inside C by the identity map.
Hence the reverse flow is zero, a contradiction.

Return811.lean verifies the opposite mass arithmetic, confinement
logic, two-pair alternative and final abstract cross-edge implication.
The measure and graphon steps are paper proofs. No exclusion is claimed
for sparse split patterns or unequal cells.
