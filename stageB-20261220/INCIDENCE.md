# Split incidence at a target

Work in the four equal cells of SPLIT.md with total mass six. For
a target t and one triple G write M for the sum, over G colours,
of masses of split events whose supports contain t. Write S for
their integrated flow to t and P for the sum of pure masses to t
in the other triple H. Let h be the mass of points with no pure
row to t.

**Incidence bound.** M >= 2P-3, strictly if h>0.

At a point with m such G splits their contribution is at most m/2
if there is a pure row to t, by the residual half. Otherwise it is
strictly less than 1+m/2: for m<=1 each split sends less than one,
and for m>=2 the total of all rows to t is 3/2. Hence S<=M/2+h,
strict if h>0. The G pure mass is 9/2-S and the six pure sets are
disjoint with total mass 6-h. Thus S=P-3/2+h, as needed.

Suppose now that H has no deficit at t. Then M>=3. If the two G
centres reaching t are both deficient in G, each allows at most one
colour to split there by Forced rows in SPLIT.md. Each event has mass
at most 3/2 by stationarity into a companion pure set. Hence

* M=3, h=0, and each H pure mass to t is one.
* Both G events weigh 3/2, and every one of their rows splits evenly
  since the residual to t is 1/2 and S=M/2.
* At each of these two centres both companion pure sets weigh 3/2
  by the same stationarity bound. Those companions never split
  towards that centre as a target.

There is also a two-sided version, with no assumption on P. If
both centres reaching t in each triple are deficient in their
respective triples, then both incidence sums are at most three.
At every point there is at least one split to t, and at a hole
there must be at least two. Therefore their sum is at least 6+h.
Equality forces four events of mass 3/2, a unique split to t almost
everywhere, even splits, and the same companion saturation as above.
The incidence bound and this two-sided conclusion apply also with
four deficient targets.
