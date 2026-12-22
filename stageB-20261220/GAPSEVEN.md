# A uniform seven-cell gap near energy one

Use probability measure. Let W be any balanced six-colour graphon,
T_i=6W_i, H_S the mean of its six ordered stochastic products on
triple S, and E the mean of ||H_S-J||_HS squared over all 20 triples.
Write rho for the rainbow density averaged over all 720 orders of the
six W_i (no factor 6 on edges). Let Q be the rectangle average of W
on any partition into at most seven positive cells.

**Uniform bound.** For each d>0 there is c(d)>0 such that if every
assignment of parity sides to whole cells and every choice of three
crossing colours has ordered error D at least d as in NEAR.md, then

    rho(Q) + 20 (E(W) - 1 + 6^6 rho(Q)^(1/6)) >= c(d).

Neither zero rainbow density nor E=1 is assumed in this inequality.
In particular, a zero-rainbow W without a parity cut satisfies the
bound with d=10^(-8) by NEAR.md. Thus whenever Q also has zero
density, E(W) >= 1+c(d)/20. More generally, for E(W) <= 1+c(d)/40
one has rho(Q) >= [c(d)/(2(1+20*6^6))]^6, taking c(d) at most one.
This lower bound concerns averaged models. It does not give a positive
lower bound for rho(W). No numerical value of c(d) is claimed.

## A finite compact minimization

For each size m from one through seven take the following variables.

* Cell probabilities p_a >= 0 summing to one, allowing zeros.
* Symmetric entries q_i(a,b) in [0,1] summing over i to one with
  rows of p-weight 1/6 for every i. Require D >= d for every choice
  of sides of the m cells and crossing triple, computed on p,q.
* Nonnegative u_S(a,b) <= 1 with row sums p_a. Write h_S(a,b)
  for the integral of H_S(Q) on rectangle a,b, a polynomial in p,q
  including both endpoint probabilities. Require

      u_S(a,b)^3 <= 6^6 h_S(a,b).

Minimize, over this finite union of compact sets, the polynomial

    F = rho(Q) + sum_{unordered complementary pairs S,R}
                    sum_{a,b} (u_S(a,b)+u_R(a,b)-2 p_a p_b)^2.

Define c(d) as the smaller of one and the minimum, using one for an
empty domain. The bound below uses only these relaxed constraints.

Suppose F=0. Delete zero-weight cells, which contribute no h or u
by the polynomial inequality. The remaining step model Q is balanced
with zero rainbow density. A parity cut of Q must be constant a.e.
on each cell. Indeed a positive colour on a rectangle forces a fixed
product of signs for independent samples in its two cells, which
forces both signs constant. Every cell has a positive incident colour.
Such a cut would violate the D constraints, even after assigning the
deleted cells arbitrarily. Thus TRIPLES.md gives a pair S,R with
both centered norms strictly below one in Q.

For this pair the h supports are disjoint by zero rainbow density
and constancy on rectangles. Where h vanishes, u vanishes. Since
u_S+u_R=2 p_a p_b, exactly one side occurs on every positive
rectangle and takes all this mass in u. Summing over b gives

    p_a = 2 p_a sum_{b with h_S(a,b)>0} p_b.

Thus the support rows have mass one half on each side. Strictness
implies connectivity and some within-cell return on each side.
SEVEN.md excludes precisely this finite model, including the cases
with fewer cells. In particular the argument does not presume that
E(Q)=1 or that positive entries survive an arbitrary limit. Hence
c(d)>0 by compactness.

## Why the relaxation applies

For the given partition take p,q from Q and u from the rectangle
integrals of H_S(W). The ordered cell error D is unchanged by averaging.
Condition on the cells of independently sampled vertices of a path or
cycle, and on its colour order. The conditional expected product of
the unscaled W entries is at most every corresponding edge mean q_i
because all entries lie in [0,1]. This holds also for repeated cell
labels. Its power equal to the number of edges is therefore at most
the product of the edge means. Jensen's inequality, including an
endpoint rectangle indicator in the path case, gives

    (u_S(a,b)/216)^3 <= h_S(a,b)/216,
    rho(W)^6 <= rho(Q).

No independence of edges sharing a vertex is required. Only the
vertices are independently sampled.

Finally the mean over ten pairs of ||H_S+H_R-2J||_HS squared is

    2(E(W)-1) + 2*6^6 rho(W).

Indeed reversal and averaging the two orders independently counts
all rainbow words when averaged over triples, and each H has row
integral one. On each rectangle Cauchy-Schwarz bounds the squared
integral of the defect by the integral of its square times the
rectangle probability, which is at most one. Summation gives the
displayed uniform bound.

For rational d this is a finite rational polynomial optimization
problem. The proof uses compactness and supplies no efficient rate.
GapSeven811.lean checks the elementary product and zero-support
implications in scaled natural numbers. Jensen, compactness, the
energy identity and use of the earlier support results are paper
arguments. This result leaves unrestricted OneThreshold open.
