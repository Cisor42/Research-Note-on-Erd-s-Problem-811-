# A deficit at a singleton centre

Use the equal cells and complementary looped paths of SPLIT.md.
Suppose each of the eight (triple, centre) choices has at least one
occurring colour, meaning B(i,c) has positive measure. Then **some
choice has just one occurring colour i and its P(i,c) has measure
strictly below 1/6**. Equivalently its split rows supply more than
1/12 of total i flow into cell c, by stationarity.

Indeed if any P(i,c) weighs less than 1/6, neither other colour of
its triple can occur there by Forced rows of SPLIT.md, proving the
claim. Suppose instead every P(i,c) weighs at least 1/6. The saturation
argument now applies directly: at most four pure rows per point, hence
all 24 pure sets weigh exactly 1/6. There are two even splits at each
point. We do not deduce equal pure masses from the split count alone.

## Singletons and doubles

For each colour the split masses agree at opposite centres as in
RETURN.md. Write w_i(C) for the mass at either centre of opposite
pair C. The two w_i values sum to 1/6, since the four pure sets for i
weigh 2/3 in total. A split in a triple which has another split in
that same triple must have the other split at the opposite centre.

There are at least two confined pure sets per triple at each centre.
For two or more occurrences this is exactly the local argument in
Confinement of RETURN.md. For a singleton i, neither companion can
split on B(i,c) since neither occurs at c*. Both companion rows
are pure, so both pure sets they fill are confined. Disjointness
across the six colours leaves exactly two confined sets per triple.
Call the remaining colour exceptional at that centre.

If only one colour occurs, it is the exception at both opposite
centres. Otherwise name the two confined colours i,j and the exception
k. At least one confined colour occurs. As in RETURN.md the other
then splits at the opposite centre, k is exceptional at both, and

    B(i,c)=B(j,c*),  B(j,c)=B(i,c*),
    P(i,c)=P(j,c*),  P(j,c)=P(i,c*).

Call this a double pair. In particular w_i(C)=w_j(C)>0. If k occurs,
it splits alone within the triple.

Each triple has a double pair. Indeed if C has just k occurring, then
on the other pair i,j have weight 1/6 and k has strictly less. Equal
weights of the two confined colours force k exceptional there too.
Thus any triple with a singleton has a fixed exception throughout.

## Placement of the confined sets

For each triple we show that the cells containing the two confined
sets at c form an opposite pair, the same for c*, and that the map
from source pairs to these image pairs is an involution.

If both pairs are double, the proof in The two opposite pairs of
RETURN.md applies within this triple. Explicitly the lone pure k on
B(i,c) targets the cell containing P(j,c), so k is exceptional there
since every confined occurrence has a mate. Likewise for the cell
containing P(i,c). Reverse flow puts the corresponding two return
sets inside c*, and their positive overlap forces opposite targets
by the pure-set coincidences. The return sets also give involutivity.
In particular if the map exchanges pairs, the exception is fixed.

If there is a singleton, write i,j for the two everywhere confined
colours. Let f(t),g(t) be the cells containing P(i,t),P(j,t).
Both maps are involutions: flow from f(t) to t in colour i is at
least 1/6, more than the 1/8 available from split rows in reverse.
Thus P(i,f(t)) meets t and lies there. Likewise for g.
On the double pair {a,b}, f(a)=g(b) and f(b)=g(a). If f(a)=a then
g(b)=a forces g(a)=b, hence f(b)=b. If f(a)=b then f(b)=a.
Interchanging a,b covers any intersection of its image with {a,b}.
Thus the image is either this pair or its complement. Both maps
induce the same permutation of pairs, also on the remaining pair by
bijectivity. No pure-set coincidence on a singleton pair was needed.

## Return obstruction

The four confined sets at a centre occupy distinct cells. Thus one
triple G induces identity on pairs and H exchanges them. H has a
fixed exception. Whenever G has a split, H has at most one split,
so both everywhere confined colours of H are pure, since either
would have to split with a companion if it split at all.

Take a double pair C of G and use i,j,k,c as above. Wherever i splits
and a pure G colour targets C, the point lies inside C. Otherwise
the two pure confined H colours would both target C by exchange,
using both cells and leaving no target there for G.
On B(i,c), k is pure towards the cell containing P(j,c), inside C.
Thus these points lie inside C. Their i rows fill P(k,c*) and send
half their mass outside C. At the outside endpoints k is pure to c*,
so i cannot split by the same location rule. A pure i return to C
is impossible since its two pure sets targeting C are confined inside
C. This contradicts symmetry.

Sparse811.lean checks scalar and logical steps for the singleton,
placement and companion arguments. The graphon proof is on paper.
Empty centres and the actual deficit case remain open.
