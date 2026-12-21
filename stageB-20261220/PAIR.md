# Both opposite pairs must carry a deficit

Assume the four equal cells and complementary path supports with
endpoint loops of SPLIT.md. For **each** opposite pair there is a
target in that pair and a colour whose pure set to it weighs strictly
less than 1/6. Thus deficits cannot be confined to two opposite cells.
There is no numerical gap claimed here for the second pair.

Use units of 1/6 throughout. Cells weigh 3/2. A stochastic colour
row needs at least one unit of support. A row sent into a unit set
fills it with density one in these units. If all rows on a unit set
X do this to a unit set Y, symmetry gives the reverse filling as well.
Write P(i,t) for the pure set to t, p(i,t) for its mass, and B(i,t)
for the split at centre t. Work modulo null sets throughout.

Suppose all pure masses for targets in one opposite pair D are at
least one. For each target these six sets are disjoint by the column
sum 3/2, so they all weigh one and cover the space. Call the other
pair C. At every point each D target has residual split flow 1/2.
Each split uses one target in each pair, so its D portion is at most
half. Say it is even if exactly half, skew otherwise. A hole means
a target has no pure row there. Each hole in C needs at least two
split rows since its residual is 3/2.

## Coordinates and a full event

Fix a triple with p(i,c)<1 for some c in C, writing its other colours
j,k. Such a triple exists by EMPTY.md (or GAP.md). We will prove
rigidity for **any** such triple. Let c* be opposite c. The four
supports of this triple can be labelled as follows:

    centre       c       c*      a       a*
    support     b,x     b*,y    b*,x    b,y

Here {x,y}=D={a,a*} and {b,b*}=C. In particular b may be c or c*.
This follows from the four supports 12,13,24,34 and complementation
at opposite centres. For a colour r let u_r,v_r be twice the integrated
flow to D on B(r,c),B(r,c*) respectively. Since a D target receives
1/2 in split flow from each colour, the corresponding weights on
B(r,a),B(r,a*) are 1-u_r,1-v_r. Each weight is bounded by the
mass of its event. Each event centred in D weighs at most one:
a companion sends the event to a pure set of mass one by Forced rows
of SPLIT.md, so use stationarity. In particular weight one forces a
unit event of even splits.

Neither j nor k can split at c since this would require p(i,c)>=1.
Thus B(j,a) and B(k,a) are unit events of even splits. On either
event the two companion rows have fixed cell distributions, as they
fill prescribed unit pure sets to a.

At a point with any even split its C target has a pure row. Otherwise
the remaining unit needed there would require two splits of C portion
at least half and strictly below one, hence two even splits. These
would need a full unit of D flow when only half remains. Thus all
other splits use the opposite support. There is either a single even
one or two skew ones. In the latter case they are in different
triples, since two splits with identical support in one triple would
force the third row into two disjoint pure sets to the same centre.

At least one of B(j,a),B(k,a) has a split companion in this triple.
Otherwise all three P sets of this triple to a are confined to single
cells (the pure companion rows fill them). The even split would also
require a lone split in the other triple at a, since the two path neighbourhoods at a are complements, forcing two more
confined sets to a. Five disjoint unit sets cannot be confined in
four cells of size 3/2.

## No skew partner on a full event

Let r be the chosen colour among j,k, s its split companion and t
the remaining colour. On X=B(r,a) the s split is at a*. Its event
has mass at most one so X=B(s,a*) and has mass one. The t row is
pure. The r row fills P(t,a*) with an even distribution on b*,x.
The s row fills P(t,a) with its fixed distribution on b,y.

On B(r,a*) the s row fills P(t,a*) and so splits at a. Conversely
on B(s,a) the r row fills P(t,a) and so splits at a*. Hence these
two events coincide, including when empty.

Suppose s is skew on X. Then v_s>0 since the weight at a* is below
one. Also v_r>0: if v_r were zero, B(r,a*) would be a unit event of
even splits, but there r fills the skew distribution P(t,a).
If b=c, the r split at a supplies 1/2 to c* and that at c* supplies
at least v_r/2 more. Thus p(r,c*)<1, impossible since s occurs at c*.
If b=c*, the s split at a* on X supplies strictly more than 1/2
to c*, so p(s,c*)<1, impossible since r occurs at c*. This proves
evenness.

Consequently P(t,a) and P(t,a*) both have even distributions, with
different supports. We have

    X=B(r,a)=B(s,a*),     Y=B(r,a*)=B(s,a),
    |X|=1,    |Y|=1-u_s=1-v_r,    u_r=v_s=0.

All these events have even splits, including Y if nonempty. Also
P(s,a)=P(r,a*) is confined: the pure t row on X fills both.
The two displayed identities of events always use both directions
of the filling rule, including when Y is empty.

## Where can X lie?

On P(t,a) the s row fills X, and on P(t,a*) the r row fills X,
by reverse filling. These disjoint unit sets see the same distribution
over the cells of X. If X lies in a single cell z, then
P(s,z) contains P(t,a) and P(r,z) contains P(t,a*). This rules out
z in D since P(s,a) and P(r,a*) are confined unit sets whereas
both P(t,a),P(t,a*) are unconfined. If X meets multiple cells, its
distribution must instead be a split common to r and s.

Suppose s=i. If u_s=0 then both its D centres have unit even events
and no splits occur at the other centres. This gives p(i,c)=1.
So u_s=v_r>0. As above the r flow to b* makes p(r,b*)<1.
If b*=c this forbids u_s>0. Otherwise b*=c*, so neither cell in
C can contain X: one of the two required pure sets has mass below
one at each. Hence X has a split distribution. Its centre cannot
be in C since r and s have no common active centre there. Both
P(t,a),P(t,a*) must then lie in X union Y by their reverse rows.
Their total mass two contradicts |Y|<1.

Thus {r,s}={j,k} and t=i. Both r and s have only the two D splits,
even on the two unit events X,Y. In particular each has pure mass
one to **every** cell. On X and Y the i rows are pure, with targets
the locations of the two confined unit sets

    P(s,a)=P(r,a*),     P(r,a)=P(s,a*),

respectively. These locations are distinct. If X or Y has a split
distribution, the reverse argument above (also with X,Y interchanged)
gives X union Y = P(i,a) union P(i,a*), since r,s split only on D
centres. Thus both locations are in D. Otherwise X and Y are each
confined to C, by the single-cell argument. Their pure i targets
cannot be in D since then they would equal unconfined unit sets
P(i,a) or P(i,a*). But this would place X,Y and both displayed
confined sets in C, four disjoint units in mass three. Disjointness
holds because r,s split on X,Y and are pure on the displayed sets.
Therefore both locations are in D in every case.

## Two triples cannot both have this form

Every deficient triple thus needs two confined unit sets to the same
target a in D, located within D. This also holds for a* by the
displayed coincidences. Two such triples cannot coexist since the
four pure sets to one target are disjoint and D has mass three.

The other triple consequently has all pure masses at least one.
It has no skew splits: its two pure masses to C for each colour
sum to at least two, so the total split flow to C is at most one,
whereas the split flow to D equals one and each split favours C
weakly. In the deficient triple only i can be skew, and the only
splits of j,k occur together on X,Y where i is pure. A hole at c
would need at least two splits. If exactly two reach c, both must
be skew. If three reach c all are even, which would require 3/2
split flow to D instead of one. More are impossible. So no hole
exists at c. The pure sets of the other five colours to c each
weigh one (no surplus is possible for the other triple by its
two-target sum and the split flow comparison). This contradicts
p(i,c)<1.

Pair811.lean checks scaled arithmetic for the partner, packing and
final flow arguments. The measurable implications are paper proofs.
