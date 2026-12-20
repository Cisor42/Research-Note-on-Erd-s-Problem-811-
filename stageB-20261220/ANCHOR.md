# A mixed anchor with arbitrary intermediate vertices

Throughout assume the four fixed actions and zero rainbow density as in
FOUR.md. On one original half X use conditional probability, d=1/3,
U=U_i+U_j, V=U_i-U_j, H=A+B=1-U and P=A-B.

**Theorem.** Suppose a positive measure of mixed roots x in X have
U squared(x,z)>0 for almost every z in X. Then there is a global
parity cut. In fact X must be almost everywhere mixed. In contrast
to LIFT.md the intermediate points need not be mixed, and the
codegree condition is required only at a positive measure of roots.

## Comparison through pure intermediates

At almost every mixed x and almost every linked z (positive U
codegree), the two P rows have a fixed relative sign on common H
support. The relative sign also equals the product of the residual
labels along almost every two-step U path from x to z.

For a mixed intermediate r this is the within-label and between-label
separation of MIXED.md. For a pure intermediate r with residual label k,
the two residual labels necessarily agree. Since r is a U_k-neighbour
of the mixed root x, FOUR.md gives R_k(x,r)=0. In particular the
order (AB+BA)U_k vanishes there. Thus for almost every z reached
from r by U_k, the A,B rows of x and z cannot have opposite letters
at a common column. This proves the positive relative sign in the
pure case as well. These deductions follow by Fubini on the path
variables. Since the H supports intersect in measure at least 1/3,
the relative sign is unique and both letters cannot occur at the
same point of a common support. Also |V|=U a.e.: positive overlap
of labels would require a mixed root, where the U_i and U_j
neighbourhoods are disjoint by FOUR.md.

## Recovering both kernels from a typical anchor

Fix a typical root x as in the theorem and let O and N be its H and
U supports. They may overlap. Let s(z) be the preceding relative
sign, measurably given by the sign of the P row inner product.
Write p(w)=sign P(x,w) on O and v(w)=sign V(x,w) on N. Then
    P(z,w)=s(z)p(w)H(z,w)   for w in O,
    V(z,w)=s(z)v(w)U(z,w)   for w in N.
For the first identity, column regularity and Fubini ensure the
anchor has unambiguous ordinary letters almost everywhere on O.
For the second, the relative sign applies at almost every common
intermediate w. In particular, it is not necessary to assign a
specific value to s at the single anchor itself.

On O the sign p(w)s(w) is constant along H edges by symmetry.
It must be constant a.e. there: two different sign sets of positive
measure require U=1 between them, so each has size at most d.
Since |O|>=2d, equality throughout is the only possibility. Then
U from either set goes entirely to the other, whereas the anchor's
U row is supported on the complement of O (its H row fills O).
This contradicts positive codegree there. Write p=a s on O.

For almost every w in N, its H neighbourhood inside O has measure
strictly greater than |O|/2. The lower bound |O|-d exceeds |O|/2
if |O|>2d. At |O|=2d the anchor's U row is the
indicator of the complement and positive codegree gives positive
U mass there, leaving less than d U mass in O. Thus any two typical
rows from N share a positive measure of H neighbours in O.
At the mixed root x, MIXED.md gives
    VP(x,t)=PV(x,t),    |VP(x,t)|=UH(x,t)=HU(x,t).
For t in O each nonzero summand of VP has sign v(w)s(w)p(t)
at intermediate w in N. Equality of absolute and unsigned integral
forces v(w)s(w) to agree for every pair of typical intermediates
sharing a positive measure of such t (by Fubini). Consequently
v=b s throughout N up to null sets.

It remains to check the missing blocks. For t in O we now have
VP(x,t)=b p(t) UH(x,t). Equality with PV and the full unsigned
mass force V(w,t)=b s(w)s(t)U(w,t) for almost every w,t in O.
For t in N we have PV(x,t)=a v(t) HU(x,t) and hence
P(w,t)=a s(w)s(t)H(w,t) on N squared by the other equality.
Together with the first two identities and symmetry, these cover
all pairs. Thus Hs=0 by zero P row sums. Integration gives mean
s zero, whence Us=0. Each U label has degree 1/6, so X is all
mixed. The transport in LIFT.md applies.

**Consequence.** In a non-cut candidate each typical mixed root
has a positive measure of zero-codegree partners. Its U support
must have measure at most 2/3, since each partner needs at least
1/3 of the half outside it. This is a support restriction, not
a bound on the number of mixed vertices.

## Variant with a positive measure of missing links

It also suffices that a positive measure of mixed roots x satisfy
both |O|=1 and |L|>2/3, where L is the set of z linked to x by U
squared. This includes roots with some missing links. Fix such a
typical x. Since U(x,.)<1 a.e., |N|>1/3.

At this root the same comparison gives P(z,w)=s(z)p(w)H(z,w)
for z in L and a.e. w. Here p is defined on the whole half: each
column sees H mass from L since its H degree is 2/3. Symmetry gives
p=a s on L since H restricted to L cannot split into two nonempty
sign classes (each would have size at most 1/3). Thus
    P(z,w)=a p(z)p(w)H(z,w) whenever z or w belongs to L.

Any two typical w,w' in N have a common H neighbourhood in L of
measure at least |L|-2/3>0. Applying the VP equality at x on those
columns shows v(w)p(w) is constant b on N. Hence for t in L,
    VP(x,t)=ab p(t) UH(x,t).
Use PV(x,t) at the same root and H(x,.)>0 a.e. to obtain
V(w,t)=ab p(w)p(t)U(w,t) for almost every t in L and almost every w (with w
unrestricted). For almost every t outside L we also have
|PV(x,t)|=HU(x,t)>0. Indeed H(x,.) is positive a.e. and U has
positive column mass. Equality implies p(w)V(w,t)/U(w,t) is
constant on U neighbours w of t. Such neighbours in L have positive
mass since the complement of L has size less than 1/3. Therefore
    V(w,t)=ab p(w)p(t)U(w,t)
on the whole half.

Let m be the mean of p and l=|L|. The zero P row sums on L give
Up=m there, while the integral of Up on X is d m. Consequently
    (l-d)|m| <= d(1-l),   so |m|<d
since l>2/3 and d=1/3. Thus every typical row in L is mixed by
the formula for V. For such a row z, PV(z,t)=b p(z)p(t) HU(z,t)
for almost every t. The equality with VP and full unsigned mass now
imposes P(w,t)=a p(w)p(t)H(w,t) at almost every intermediate w
with U(z,w)>0. Integrating over z in L covers almost every w by
the same degree bound. The earlier completion applies.

In particular a non-cut candidate with pure rows in X must have,
at almost every mixed root, either a positive-measure set where
U(x,.)=1 or at least a third of the half at zero U codegree.
