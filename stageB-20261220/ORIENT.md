# Excluding G deficient at d and H deficient at e

Use the units, labels and assumptions of ADJACENT.md. Suppose i in
G is deficient at d and l in H at e. Thus all G pure masses to e
and all H pure masses to d are at least one. Write j,k and m,n for
the other colours of G and H. Recall that j,k have unit U events
and no cross splits, while m,n have only unit even X and Y events
and no U or V split (by the one-sided restriction in ADJACENT.md).
Here "only" refers to their splits.

## Pairing of j,k

On any G U event, both G companions fill fixed unit pure sets to a.
At least one of j,k is paired with a G V, since two singles would
confine three G sets and two H sets to a as in ADJACENT.md. If j
is paired with i, P(k,a) is unconfined and P(i,a) confined. Then
k cannot be paired with j (j would fill the confined P(i,a)), nor
with i (the latter would use V on two units while its cap is 3/2).
Thus k is single. The only H V, that of l, must cover this unit,
exhausting its cap at centre a. It follows that i splits evenly on
V over the j event. This supplies all its possible split flow to e,
so it never uses Y and has u_i=1. It now has no cross splits and
no further V, giving p(i,d)=1, a contradiction. The same argument
applies with j,k exchanged.

Hence j,k are paired with each other: once j is paired with k, the
unconfined P(i,a) forces j to use V on the k event. Both V rows
have the same fixed distribution by filling P(i,a). If unequal,
each would require another V throughout both unit events. This
would exceed the unit capacity of l. Thus both are even and both
exhaust their split budgets to e. Only i,l remain available for
further U or V splits.

## No V without U

In the absence of U at a point, let the counts of X and Y splits
be r,s. They each supply a half in total to a,b respectively.
Thus they contribute r-1/2 and s-1/2 to d,e, so 1 <= r,s <= 2.
If V is present then r=s=1 and both targets need one more unit.
There are exactly two V splits, necessarily i and l, and m,n must
supply the X,Y splits since j,k have none.

If this occurred on positive mass, fix which of m,n uses Y.
Throughout that unit Y event the l row is fixed since the H centre
is b, forcing V on the entire event. This also forces i to use V
there. The cap for l is exhausted, so i cannot use U (on an i U
event neither j nor k can supply any further V). Thus i must
contribute at least a half to e via Y and also positive flow via V,
contrary to p(i,e)>=1.

## Opposing inequalities

It follows that the remaining U,V events pair i with l and vice
versa, always evenly. Thus the V masses of i,l are u_l,u_i. The
minimum split contributions to e from i and to d from l give

    (1-u_i)/2 + u_l/2 <= 1/2,
    (1-u_l)/2 + u_i/2 <= 1/2.

So u_i=u_l and equality forces every i Y and l X split to be even.
If i has a skew X (sends less than a half to a), another X is needed
at that point. It cannot be even, and all other possible X rows
are even. Thus i X is even too. Its split contribution to d is
(1-u_i)/2 + u_l/2 = 1/2, contradicting its deficit.

This leaves the reverse assignment G deficient at e and H at d.
