# Four equal cells with complementary path supports

Use QUOTIENT.md for one complementary pair S,R. Suppose the four cells
have mass 1/4 and the two allowed graphs including loops are the path
12,23,34 with loops at 1,4 and its full complement (including diagonal).
This also describes the equal four-cell case for a strict/strict pair at E=1.
Indeed each H is then 0 or 2. A leaf without a loop could reach only one cell of mass 1/4,
whereas each row needs support mass 1/2. Thus all leaves in
both paths have loops and internal vertices have none. The forbidden
rectangles now force each allowed rectangle to be full for its H.
Row masses give w1+w2=w1+w3=w2+w4=1/2. These alone allow unequal
weights, so in this E=1 application retain the equal-cell hypothesis.

For either graph write D(c) for the two neighbours including loops.
The four sets are 12,13,24,34 in some order. Each has a unique common
neighbour c of its two members. The complementary set is D(c*) where
the involution * exchanges 1 with 4 and 2 with 3 in both graphs.

## Forced rows

For colour i let q_i(x) be the distribution on the four cells after
one stochastic T_i step. Write P(i,c) for points with q_i concentrated
at c. The support of q_i is either a singleton or exactly one D(c).
In the latter case write x in B(i,c) and call i split at x.

Indeed for a triple i,j,k in either order, at almost every x the
support of q_i(x) times the cell support of the j,k walk from x lies
in the allowed graph. This follows by integrating the forbidden
i,j,k paths and reversing the first edge. Both supports are nonempty.
Thus on B(i,c) both j,k and k,j walks land surely in c. In particular
j sends these points into P(k,c), and k sends them into P(j,c).
Positive measure of B(i,c) forces both pure sets to weigh at least
1/6 since T_j,T_k have densities at most six.

## Saturation under a coverage condition

Suppose in EACH triple for EACH c at least two of the three B(i,c)
have positive measure. Then all 24 pure sets have mass at least 1/6.
Pointwise the six q rows sum to 3/2 at each cell. At most one pure
colour per cell is possible, hence at most four pure colours in total.
Integration forces equality everywhere a.e. and every pure set weighs
exactly 1/6. The two split colours must cover all four residual halves,
so each splits evenly and their supports are disjoint. In particular
on B(i,c), the j row fills P(k,c) with density six and conversely for k.

## If all 24 split sets have positive measure

Call P(k,c) confined if contained modulo null sets in a single cell.
On B(i,c), j is pure iff P(k,c) is confined, by the full density
statement. Since i cannot be accompanied by two splits, for each c
at least two of the three pure sets in its triple are confined (apply
this to all i). Pure sets of different colours at the same c are
disjoint. Two confined ones cannot fit together in one cell. Thus
each triple has exactly two confined sets at c and the four confined
sets across both triples occupy different cells.

Write k for the exceptional unconfined colour at c, and i,j for
the others. On B(i,c) the other split is j, necessarily at c*.
At c* this forces P(k,c*) unconfined by the same criterion, giving
B(i,c)=B(j,c*) modulo null sets. Their k rows fill both P(j,c)
and P(i,c*), so these pure sets coincide. Swapping i,j gives the
second coincidence. On B(k,c) only k splits within this triple.

In particular both confined sets at c are paired with pure sets
at c*. On B(k,c), i and j are pure in two different cells d,e.
We show these must be opposite. Every *confined* pure occurrence in this triple
comes in an opposite pair by the coincidences above. A lone pure
occurrence must therefore be unconfined. On B(i,c) the lone pure k
targets the cell containing P(j,c), namely d (the target of i on
B(k,c)). Thus k is exceptional at d as well, and likewise at e.
So P(i,d) and P(j,e) are confined, forcing e=d*.
To locate P(i,d), use
P(i,c*)=P(j,c) inside d. By symmetry the flow from d to c* in
colour i is at least 1/6. Since split rows send at most half, some
points of c* are pure towards d, forcing P(i,d) inside c*.
The same argument puts P(j,e) in c*. Thus B(k,c) lies in c*.
The remaining split belongs to the other triple and has centre c
because its support is the complement. It too must be the exceptional
colour there. Consequently both triples have the same single-split
region B(k,c) for their respective exceptions at each c.

These are necessary conditions only. Split811.lean checks scaled
capacity arithmetic. The graphon implications are paper arguments.
