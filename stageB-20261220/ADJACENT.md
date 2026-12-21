# Two adjacent deficit targets

Assume the setting of PAIR.md, with exactly two targets having a
deficit (some pure mass below one, in units of 1/6). They must be
adjacent in the square of possible split supports 12,13,24,34.
Write V for these two targets, U for the other two. In each of the
following tables a support names the two cells a split can reach.

The two triples can be called G,H and the labels chosen so that

    U={a,b}, V={d,e}, X={a,d}, Y={b,e}

    centre     a   b   d   e
    G          U   X   Y   V
    H          V   Y   X   U

Indeed for U=12,34,13,24 respectively take (a,b,d,e) equal to
(1,2,3,4), (4,3,2,1), (3,1,4,2), (2,4,1,3); G is the path with
loops at 1,4 in the first two cases and its complement in the last two.

**Conclusion.** No triple can have deficits at both targets. Thus each target has deficits in exactly one triple and the triples differ.

## Row counts and one-sided restrictions

Each colour has pure mass one towards a and b, and each point has
residual split inflow 1/2 to each of a,b. For any colour put u equal
to the mass of its U splits (always even). Twice its integrated
flow to a on X splits and to b on Y splits are both 1-u. In particular
absence of X or Y splits forces u=1 and excludes both cross supports.

If H has a deficit at e, its two companion colours cannot split at
centre e, so they have u=0. They both split on X and hence all three
pure sets of H to d have mass at least one by Forced rows of SPLIT.md.
This proves that H cannot be deficient at both targets. In fact each
companion has a unit event of even X splits: it sends 1/2 to a and
at least as much to d on X, and can send at most 1/2 to d by all
splits combined. This excludes V for it. Its Y event also weighs
one and is even by the cap of one for events centred at b. Thus the
two companions have pure mass one at every target.

## Both deficits in G

Take a deficient colour i at d. Its companions j,k cannot split
on Y, hence both have unit U events and no cross splits. These U
events are disjoint since two colours of one triple cannot use the
same split support at a point. Since G is deficient at e, at most
one G colour l can use V. Any G event on V weighs at most 3/2 by sending it into a companion pure set at e.

All U events are mutually disjoint, even across triples. At any U split the other splits use V, since both residual halves
on a,b are exhausted. There is at least one V split and at most
one per triple. On each of the j,k unit U events, the two G companion
rows fill fixed pure sets at a, so their distributions are constant.
Call a U event paired if it has a G companion on V and single otherwise.

They cannot both be single. That would confine all three G pure sets
at a. On a single event an H colour must split on V, so its two
companions are pure and fill two H sets at a. This would require
five disjoint confined unit sets. Both paired would force the same G colour to split on V over two
disjoint units, exceeding 3/2. Thus exactly one is paired, say j,
and k is single.

The single k event confines two G pure sets at a (i,j) and requires
a single H split on V, necessarily even since d,e must each receive a half. Exactly two H pure sets to a are confined by
the four location slots. The H split is therefore unique in colour,
since its two companions must fill confined sets. Its unit event
already exhausts its capacity at centre a. In particular no H colour
can split on V at any other G U event. On the j event the paired
G colour l must therefore split evenly on V.

Suppose i splits on U anywhere. Its companion rows go to the pure
sets at a of k and j respectively. The latter is confined, so k
cannot split. Since there is no available H split, j would have to
split on V. But l was the partner of j and cannot be j itself.
Thus i has no U event. Its X event is even of mass one by the cap
at centre b, and its Y event supplies at least 1/2 to e. Its deficit
at d requires a contribution beyond the 1/2 from X, so l=i.
The unit of even V splits already supplies 1/2 to each of d,e.
Consequently both pure masses of i are at most 1/2. Neither j nor k
has any V or cross split, so both have pure mass 3/2 at each of d,e.

## The other triple cannot absorb both shortages

In fact p(i,d)>0. The X event and the paired unit of V supply one
unit to d together. Any remaining V event has mass at most 1/2,
and sends strictly less than this upper bound to d since it splits.
Thus H must have a deficit at d: otherwise the two pure sets of j,k
of mass 3/2, the positive i mass and three H masses at least one
would exceed six. By the first part H has no deficit at e. The same
count at e forces all three H pure masses there to equal one and
p(i,e)=0.

At least two H colours therefore have unit U events by the deficit
at d (the two companions cannot use X). On each event both H
companion distributions are fixed because the H centre is e and
all H pure sets to e have unit mass. At most half a unit of G V is
available away from the paired j event, and that event already
uses U. Thus on each of these two H U events a positive part has
no G V. There the only remaining split is an even H V. By the fixed
distributions the same H colour splits evenly on V throughout that
unit event.

These two H V events and the earlier single H V event over k use
three disjoint units. Each H colour has capacity one on V by the
centre a. Thus every H colour uses exactly a unit of even V and
cannot use any more V. As its pure mass to e is one this exhausts
its split flow to e, excluding Y. All three H colours must therefore
have unit U events. On the third H U event no H V remains available,
and the remaining G V cannot cover a unit. This contradiction
excludes simultaneous deficits in G.
