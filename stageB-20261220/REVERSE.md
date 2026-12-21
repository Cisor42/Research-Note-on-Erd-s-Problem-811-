# Reverse assignment and three distinct targets

Use ADJACENT.md and ORIENT.md. Suppose G is deficient at e and H
at d. Choose such colours i and l respectively. Every G pure mass
to d and every H pure mass to e is at least one. Only i can split
on V in G (centre e). Both H companions of l have unit U events
since the H centre d is X. All references to events mean positive
mass, and statements about rows hold almost everywhere.

## Two budgets

For any G colour z the X splits send (1-u_z)/2 to a and hence at
least that much to d. Its V contribution to d is therefore at most
u_z/2. Similarly each H colour w can contribute at most u_w/2 to
e via V, by counting Y. Recall the pointwise facts from ORIENT.md.
With U there are one or two V splits and no cross splits. Without
U, any V requires two V splits. Two splits on V must be in different
triples.

We prove that every V is paired evenly with U, and the total mass
of H V events equals the total mass of H U events.

If G has no U, then u_i=0 precludes any G V by the first budget.
Every U must have exactly one V, and no other V is possible. This
gives both claims.

## When G uses U

Some H U must be accompanied by an H V, since H U has mass at
least two and the G V event has mass at most 3/2 by sending it to
a companion pure set at e. On an H V the two H companion rows fill
prescribed unit pure sets to a. In particular at least one H pure
set to a is unconfined, since its filling row uses U somewhere.

There is also an H V on a G U event. If u_i>0, use i's own U event
where no G V is possible. If u_i=0, the first budget excludes G V
everywhere, so use any G U. Here both H companions are pure and
fill their unit sets to a. Thus exactly two H sets to a are confined.
Denote by r the colour of the remaining set. On every G U with an
H V that V must be r.

On the U event of r no H V can occur. Otherwise the U row of r
would fill the pure set to a of the third H colour, which is confined.
Thus the U event of r requires an even i V. Conversely the U event
of i requires an even r V. Applying the two budgets gives

    u_r/2 <= flow of i V to d <= u_i/2,
    u_i/2 <= flow of r V to e <= u_r/2.

Equality holds. Since every V sends strictly positive probability to
both d and e, neither i nor r has any further V. No other G U can
occur: it would now require r on V. All remaining H U events must
pair with a single even H V, and no V can occur without U because
this would require i. The exchange of i and r uses equal masses,
proving both claims also in this case.

## Closing the two-target case

The total H V flow to e now equals the sum of the H budgets u_w/2.
Equality in every budget forces all H Y splits even. Every G Y split
is also even, since any shortfall towards b would require a second
Y from H which cannot itself supply the full residual half. Thus i
sends (1-u_i)/2 to e via Y and u_i/2 via V (also zero via V when
G has no U). This contradicts its deficit.

By PAIR.md at least two distinct targets have deficits. They cannot
be just an opposite pair. ADJACENT.md, ORIENT.md and this argument
exclude just two adjacent targets. Hence **at least three different
target cells have a pure mass below 1/6** in the equal four-cell
complementary paths setting. No assertion about the fourth target
or a numerical lower bound at the third is made here.
