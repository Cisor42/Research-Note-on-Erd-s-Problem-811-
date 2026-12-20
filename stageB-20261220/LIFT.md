# A one-half mixed-codegree criterion

Assume FOUR.md and use MIXED.md. Write X and Y for the original halves.
On X let M be the mixed roots and U the internal residual kernel.

**Theorem.** Suppose for almost every pair x,z in X,
    integral over M of U(x,r) U(r,z) dr > 0.
Then there is an exact 3+3 parity cut, possibly different from X,Y.
There is no codegree assumption on Y.

## Synchronizing signs on X

Write P=A-B on X, H=A+B=1-U. For a mixed r the two sets of U_i
and U_j neighbours have these properties by MIXED.md:

* within either set, two rows cannot use opposite ordinary letters
  at the same column (G vanishes on both squares);
* between the two sets, two rows cannot use the same ordinary letter
  at the same column (the A and B prefix separations).

All such assertions are up to null sets, with independent row and column
variables. By the hypothesis and Fubini, almost every pair of H rows
therefore agrees in letter on its common support or disagrees everywhere
there. The support of each row has measure at least 2/3. The two choices
are exclusive, and letters are unambiguous: a row using both letters
on a positive set would meet a positive measure of other rows there
by column regularity. Denote the agreement sign by e(x,z), a measurable
function (take the sign of the row inner product of P).

We claim the product of the three agreement signs is +1 on almost every
triple. Otherwise fix a typical violating triple. Its three support sets
cannot have positive triple intersection. Their complements therefore
partition X into exact thirds, and each source row has H equal to one
on its support. A fourth typical row cannot meet all three thirds in
positive measure: on each third it would witness the agreement relation
for the two reference rows present there, so the three signs would
multiply to +1. It must therefore miss exactly one third and fill the
other two. These assertions hold for almost every fourth row by choosing
the violating triple using Fubini. Thus almost all U rows are indicators
of one of the three thirds. By column balance each type has mass 1/3.
Different types have zero codegree, a contradiction.

Fixing a typical reference row now gives e(x,z)=s(x)s(z) for a sign s.
On each column all signed rows s(x)P(x,w) agree wherever nonzero.
Hence P(x,w)=s(x)h(w)H(x,w) for a sign h, by column integration.
Symmetry makes h/s constant along H edges. Since H has degree 2/3,
there cannot be two positive invariant sets partitioning X. Thus
P(x,w)=a s(x)s(w)H(x,w) for a fixed sign a.
It follows Hs=0 since P has zero row sums. Integrating shows s has
mean zero, whence Us=0 as well.

The codegree hypothesis implies almost every point is adjacent to a
positive measure of mixed roots. For almost every mixed r the U_i neighbours
have one s sign and the U_j neighbours the other, by the two row
properties above and the positive intersections of H supports.
Thus each label has mass 1/6 there. To conclude that almost every
point is mixed, note that a pure point adjacent to mixed roots is
not ruled out by that observation alone. The following additional
argument handles purity.

For mixed r write V(r,z)=b(r)s(z)U(r,z), with V=U_i-U_j. Then
VP(r,t)=a b(r)s(t) (UH)(r,t). By the signed product identity in
MIXED.md this also equals PV(r,t), with all contributing terms of
the same sign. For almost every H-neighbour w of r we therefore have
    V(w,t)=b(r)s(r)s(w)s(t) U(w,t)
for almost all t. Indeed insert P(r,w)=a s(r)s(w)H(r,w) in PV and
use equality with the full unsigned mass HU=UH. Thus w is mixed
since Us=0, and b(w)s(w)=b(r)s(r). The positive-measure set M is
H-invariant and H has degree 2/3, so M is conull. The same argument
makes b(r)s(r) constant, say alpha. Hence the internal actions of
A,B,i,j on X have signs a,-a,alpha,-alpha on s.

## Transport to the opposite half

All signs below refer to products of endpoint signs. Each prescribed
internal action on X reaches only its indicated sign class. The A and
B degrees are 1/3, and each U label has degree 1/6. In particular AB
has positive kernel almost everywhere between opposite signs by
1/3+1/3>1/2. Thus R_i is positive throughout the pairs of sign
-alpha and R_j throughout those of sign alpha (use AB followed by
the residual edge). Consequently S_i can only use sign -alpha and
S_j sign alpha. The word U_i C D shows that CD from X back to X flips
s: each first vertex of CD has positive U_i degree to sources with
the prescribed sign. Likewise DC flips s. Thus for almost every y
in Y all C neighbours in X have the same sign t(y), and D neighbours
have the opposite sign. This follows by integrating the forbidden
same-sign pairs through y. The two signs t have equal measure by C
regularity. C preserves signs and D flips them relative to s,t.

Every two successive crossing letters among C,D give full support
on the indicated signs by the same 1/3+1/3 bound. The words C U_i D
and C U_j D from X back to X now force the internal residual labels
on Y to have signs alpha and -alpha, respectively (or zero mass).

Write V_i,V_j for the crossing residual restrictions. For almost every
V_i edge (x,y) and V_j edge (z,w), with x,z in X and y,w in Y,
    s(x)t(y) = -s(z)t(w).
To justify this assertion one must allow a choice between the two
possible pairings of the ordinary colours, as detailed below.

Indeed suppose the two edge signs agree. If x,z have opposite signs,
so do y,w. Join x to z by AB in X and y to w by CD via X, closing a
rainbow walk. Otherwise both same-half pairs have equal signs. Join
x to w and z to y with AC and BD if the required sign is a, and AD
and BC if it is -a. Both internal letters act on X. All these
two-letter kernels are positive on the required cells. A positive
measure of violating edge pairs would therefore give positive density.
Since each crossing residual has degree 1/6 at X, both occur and their
signs are fixed, say beta and -beta. Their degrees at Y are also
1/6: on each target sign class of X the total crossing residual
mass from y is 1/2-1/3 by C,D and the two residual actions are opposite.

Finally consider a B edge within Y. To close, join its endpoints
by C A D V_i V_j in that order, starting in Y. CA has full support at sign a. The suffix
D V_i V_j preserves signs and has positive column degree everywhere
by regularity. Consequently the whole five-letter kernel is positive
at almost every pair of sign a by integrating over the intermediate
point after CA. Hence B on Y has sign -a. Swapping A,B proves A
has sign a on Y.

Assign the binary side sign s on X and (alpha beta)t on Y. Then
A,B have opposite fixed actions, C,D have opposite fixed actions,
and i,j have opposite fixed actions, each consistent internally and
across the two original halves. This is an exact parity cut.

**Scope.** A non-cut example satisfying the four initial actions must
have a positive measure of pairs with zero mixed codegree on each
half. No claim of universal mixed codegree positivity is made.
