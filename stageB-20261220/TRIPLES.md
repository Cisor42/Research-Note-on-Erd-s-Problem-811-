# Nine three-colour equalities suffice

Assume the balanced six-colour graphon and zero rainbow C6 density of
COEXIST.md. For each triple S average the six ordered products of its
T_i = 6 W_i and take the operator norm on real mean-zero L2. If at
least nine of the twenty norms are one, there is a parity cut. Thus
the number is either at most eight or exactly twenty. Sharpness is open.

## Choose one sign for each attaining triple

Suppose there is no cut. As in SUPPORT.md, the compact self-adjoint
average at norm one gives a unit eigenvector with eigenvalue +1 or -1.
Every order sends it to the same signed vector by equality in the unit
ball. Partial products for a subset agree by a common isometric
completion on those vectors. Each letter toggles membership on their
span (norm equality implies T_i^2 v = v on each applicable input).
Simultaneous diagonalization on this span gives a common mean-zero
eigenfunction with signs. Its absolute value is invariant along edges.
If nonconstant, a proper level split needs at least 3/6 on each side,
forcing all three colours internal, hence a cut. Normalize to a balanced
binary sign. Three identical actions also saturate a half and give a cut.

Choose one such sign per attaining triple. No two chosen signs agree up
to negation, since four fixed actions imply a cut by COEXIST.md.
Also no pair of colours can act alike on two chosen signs. Indeed the
joint sign atoms are permuted by the same translation for both colours,
with equal source and target masses by stationarity. Each positive atom
then has mass at least 2/6 by capacity. Distinct balanced signs up to
negation have four positive joint atoms, impossible.

Call a colour active if it flips at least one sign among its assigned
triples. On the joint sign atoms of all its assignments it acts by a
fixed nonzero translation. The atoms occur in equal-mass pairs and
each has mass at least 1/6. With m <= 3 pairs there are at most
2^(m-1) different flipped signs up to negation (one orientation per
pair). A preserved balanced sign requires a union of pairs of mass
1/2. This requires m=2 with both pairs of mass 1/2, since for m=3
all pairs weigh 1/3. Thus an active colour preserves at most one
assigned sign, and then flips at most two. Otherwise it flips at most four.

## An ordered flip/preserve pair occurs at most twice

Suppose i flips and j preserves three chosen signs on triples with
distinct third colours. On these three signs alone the preceding
orientation count forces three pairs of cells of mass 1/6 each.
Colour i fills the opposite cell in its pair and j fills its own cell,
meaning W is one on those rectangles. The four remaining colours
connect different pairs only. Call the pairs orbits 1,2,3.

Label the two cells per orbit by a bit b. The four possible flipped
signs up to negation have bit functions b + [r=k] on orbit r, for
k=0,1,2,3, modulo two. Relabel bits so the missing orientation is 0.
Name each third colour by its orientation k=1,2,3 and the remaining
colour 0. Write e_k for its action bit for k nonzero. On an edge
from r to t its bit change must be

    e_k + [r=k] + [t=k]  (mod 2).

For each external colour integrate its stochastic transitions between
orbits, dividing by the common orbit mass. This symmetric loopless
three-by-three matrix has row sums one, hence each off-diagonal entry
is 1/2. For each ordered orbit pair each specified bit change has
total capacity one in the same units (one target cell per source cell).
If just one action differed, take the two agreeing indices as r,t.
All three changes would coincide, exceeding capacity. So the actions
are a common e. The two endpoint indices saturate change e+1.
Consequently colour 0 must have change e on every orbit pair.

Here the lift needs pointwise control. At a typical point in orbit r
write a,b,c,d for the probabilities under colours 0,r,u,t of going
to orbit t, where u is the other orbit. The two target cells give
a+c=b+d=1. Looking towards u gives (1-a)+(1-d)=1.
Thus a=b and c=d=1-a. These identities apply with any orbit names.

Choose an ordered orbit pair 1,2 with positive colour 0 flow and
name the third orbit 3. Follow

    orbit    1 -> 2 -> 3 -> 2 -> 1
    colour      0    1    2    3

At the first arrival in 2, positive reverse probability for 0 towards
1 implies positive probability for 1 towards 3. At 3, positive reverse
probability for 1 towards 2 gives the same probability for 2 towards
2. At the second visit to 2, positive reverse probability for 2 towards
3 gives the same probability for 3 towards 1. Each implication uses
the pointwise identities above. More precisely, each restricted path
measure has an endpoint density. Its next endpoint density vanishes
where reverse probability to the preceding orbit is zero, by symmetry
and nonnegativity. Hence positive total mass survives every step.
The four changes are e,e,e+1,e, so the final cell is opposite the
initial one. The full rectangles of i then j close every such cell
pair with positive integrated weight, contradicting zero density.

## Count

Let p count inactive colours and q count active ones preserving an
assigned sign. Let x count triples with two preservers, y those with
two flippers. Counting flip incidences and distinct majority pairs gives

    x + 2y <= 4(6-p) - 2q
    x <= choose(p,2) + q
    y <= choose(6-p,2).

For p=0 all preservation incidences give 2x+y <= q. For p=1 each
x triple uses an active preserver. Among y triples with inactive
preserver, each of the five possible flippers can occur at most twice
with that preserver by the ordered-pair lemma, giving at most five
such triples. Hence x+y <= q+5. Splitting p=0,...,6 now gives x+y <= 8.
Conversely a cut supplies one common sign for all twenty triples.

Triple811.lean checks the last arithmetic implication, integral scaled
transport identities and Boolean action test. The graphon arguments
and the use of the earlier four-action theorem are paper proofs.
The result gives no lower bound on attainment from zero density alone.
