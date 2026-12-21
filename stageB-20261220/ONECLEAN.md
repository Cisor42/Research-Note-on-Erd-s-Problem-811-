# One clean target: a forced assignment of the opposite target

Use the labels of ADJACENT.md with a the only nondeficient target.
Choose G as the path with a loop at a and b its other neighbour.
Then d is the other neighbour of b, and e is opposite a. The table is

    centre     a   b   d   e
    G          U   X   Y   V
    H          V   Y   X   U

where U=ab, X=ad, Y=be and V=de. Pure masses to a all equal one.
In this note **do not** assume that b is clean.

**Claim.** G cannot be deficient at d and e while H has no deficit
at e. Equivalently if e is deficient only in G, all deficits at d
are in H.

Suppose otherwise. At target e the G centres d,e are both deficient.
Apply INCIDENCE.md. There is no hole at e. The G splits on Y and V
are even, each on a set of mass 3/2, and all H pure masses to e are
one. The two G split colours coincide: the V split reaches d, and
the two companions of the Y colour already have pure mass 3/2 to
d, excluding any such split. Call the common colour i, the other
two j,k. The latter have pure masses 3/2 to d and e, so can split
only on U. For j and k the required half flow to a and the cap one
at centre a force unit events of even U, and p(j,b)=p(k,b)=1.

H must be deficient at d. Otherwise INCIDENCE.md gives G incidence
at least three there. Only i can split there, on V of size 3/2 and
X of size at most one by the two companion pure masses at b.
Thus at least two H colours cannot use X (centre d), so their U
events each have mass one and are even, using the unit cap at
centre e and their half flow to a.

## Counting the partners

On an even U event the other splits can only be Y or V since the
split half to a is exhausted. The remaining Y contribution to b is
either zero or one. If any Y occurs, their number minus that
contribution is a positive integer sent to e, exceeding its residual
half. Thus only V occurs there. At least one V is required.

The two G U events have fixed companion distributions by the pure
masses to a. At most one is accompanied by i on V since that event
weighs only 3/2. If neither were accompanied, three G pure sets to
a would be confined. A simultaneous H V then has only pure H
companions and confines two more unit sets to a, impossible. So one
G U event uses a unit of i V and the other needs an even H V.

On each of the two unit H U events the H companions have fixed
distributions by the unit pure masses to e. At most half a unit
of i V remains, so on a positive part the unique other split is an
even H V. Hence the same H colour uses even V throughout that unit.

The three required H V units are disjoint since the even U events
are disjoint. Every H colour has V capacity one by its centre a.
Thus each H colour has a unit of even V. This uses all its split
flow to e, forbidding Y.
On the G Y event of mass 3/2, which already supplies the full split
half to e, there can be no V. No even U is possible there, as it
would require V. The G colours j,k and the two H colours with unit
U events can therefore supply no split flow to a there (their U
events exhaust their a budgets). Nor can i, which is using Y.
Thus the last H colour has to provide the residual half to a on
its own. Its split is even, hence cannot be U. This requires an X
event of mass at least 3/2. But the two other H colours have unit
even U and V events, hence pure mass one to d. An H X event at
centre d therefore has mass at most one. This is a contradiction.

Also H cannot be deficient at both d and e: its two companions of
a colour deficient at e cannot use U, so both split on X to supply
their half to a. This forces all H pure masses to d to be at least
one. Since d,e are both deficient somewhere, the remaining cases
in this table are:

* H deficient at e (possibly G too), G alone deficient at d.
* G alone deficient at e, H alone deficient at d.

## Propagating a full split

At a target where one triple has no deficit and both centres of the
other triple are deficient, INCIDENCE forces even mass-3/2 events.
Every target of such an event gets 3/4 from its colour by splits,
forcing pure mass at most 3/4, strictly deficient.

In particular if d is G-only, b and e cannot both be G deficient:
the forced G X at b would reach a. And if b is H-only then e cannot
be H deficient: H centres b,e reaching b would force H U at e to
reach a. Combining with the first section, in order b,d,e the
remaining marks are GGH, GHG, HHG, *GH and *HG, with * meaning a
deficit in both triples. These are necessary conditions only.
