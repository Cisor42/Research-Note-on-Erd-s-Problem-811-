# From a single root to a six-cell certificate

Use the graphon or diagonal-filled finite conventions of NEAR.md.
For a typical root x form the doubly stochastic matrices
M_xy(i,j)=6∫ W_i(x,z)W_j(y,z) dz.
Suppose for some root with balanced row the measurable quantity
δ(x)=1−∫ max_π Σ_i M_xy(i,π(i))/6 dy
is at most 1/3000. (All row and section identities used below must hold
at the chosen root, as they do on a common full-measure set.)

**Conclusion.** Zero rainbow homomorphism density implies an exact parity
cut. For n≥10^8 in an ordinary balanced colouring there is an injective
rainbow C6. More generally, for δ(x)<1/108 the reconstructed template
is Latin, and every non-cut template, including Class 3, gives a specific
ordered rainbow homomorphism lower bound (1−108δ(x))/6^6.

## Reconstruction

Lift each vertex z to (z,i) with label probabilities W_i(x,z),
leaving all edge kernels unchanged. The six cells each have mass 1/6.
For each y choose the first maximizing permutation π_y; its prediction
for the edge to (z,i) is π_y(i). Its error probability on random ordered
edges is δ(x). In each ordered cell pair sample two independent endpoints
and their actual edge colour. The two predictions, one from each end,
are independent given the cell pair. Call them P,Q and call the actual
colour C. A constant chosen by taking an independent sample P' from
the law of P errs with probability
Pr[C≠P'] ≤ Pr[C≠Q]+Pr[Q≠P'] = Pr[C≠Q]+Pr[Q≠P]
≤ Pr[C≠P]+2 Pr[C≠Q]. The modal actual colour does at least as well.
Taking the least mode resolves ties symmetrically. Thus the resulting
symmetric table has total error d≤3δ(x).

If d<1/36, a missing colour in a row would cost at least 1/36
by row balance, so the table is Latin. In a rainbow closed walk in
the table each unordered cell edge is used at most once, by distinct
colours. Sample six independent points in the indicated cells.
The sum of the six failure probabilities is ≤36d even with repeated
cells, by the preceding distinctness. This proves the asserted bound.
For d≤1/1000 and n≥10^8 one can avoid all vertex collisions by the
union bound 15·6/n conditionally on the cells, since the largest
conditional atom of an original vertex in a cell is ≤6/n.

## Cut table

The script latin.py normalizes the first row by colour names, then
fills a most constrained upper-triangle slot with every legal colour,
reflecting entries and enforcing row uniqueness. Thus the search is
exhaustive. It checks all 456 tables. For each of the 120 with zero
rainbow walks it verifies a parity partition and the following fact:
for each triple (internal or crossing), any starting cell reaches each
admissible final cell exactly twice among the six orders of the triple.

Use that partition on the lifted space. In the three-step argument
of NEAR.md the ideal table therefore gives R=2αβ/36 for arbitrary
endpoint weights supported on the required sides: the two intermediate
cells each cost 1/6. To lower bound the actual R retain only table
walks and subtract the losses at each of the three positions.
For a fixed position and order the two other ideal factors integrate
to at most 1/36 for fixed endpoints of the lost edge, by Latin row
and column uniqueness, dropping endpoint weights. Each colour occurs
twice at that position, so the total loss is ≤3·2d/36=d/6.
Thus R≥2/(36·16²)−1/6000>3·10^(-6).

Use the reassignment proof in NEAR.md with D≤d≤1/1000. The sides
here are exactly equal. The exceptional measure 24(d+2/n) remains
less than (1−1/n)/12, and the tied-side lower bound remains >1/16.
On the lift exclude original vertex coincidences, whose unconditional
cost is unchanged. The final assignment uses original row preferences
and is independent of the extra label. Hence it descends to the original
space, giving the claim.

## Scope

This excludes proximity to a permutation at one root in the indicated
integrated metric. It does not show that a prescribed triangle support
family forces that proximity. In particular a Class 3 triangle support
alone has not been excluded.
