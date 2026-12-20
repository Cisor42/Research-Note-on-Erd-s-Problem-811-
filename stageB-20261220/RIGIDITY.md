# Closing the ordered three-step equality case

**Theorem.** If a balanced six-colour graphon has zero rainbow C6 density
and the ordered three-step energy R of THREE.md satisfies R≤1, then it
has an exact 3+3 parity cut. This replaces the multiple-direction gap
in that note. The hypothesis R≤1 remains a restriction.

Use the finite sign spectrum from THREE.md, with a_l>0. The normalized
eigenfunctions f_l have unit L² norm. If any a_l=1 then Σ a_l^6=1
leaves just this one sign eigenfunction and the last paragraph there
concludes. Suppose instead that all a_l<1.

Choose representatives s of the ten balanced sign vectors up to overall
sign by taking their negative sets to be the triples containing colour 0.
Write s_l=η_l s in its direction, η_l=±1. Put
u_s(x,y)=Σ_{l in s} η_l a_l³ f_l(x) f_l(y) and
t_s(x)=Σ_{l in s} a_l² f_l(x)², t=Σ_s t_s.
All identities below hold almost everywhere.

## Local bounds

The signed kernel S_s=Σ_i s_i W_i is bounded by one. On the sign spectrum
its eigenvalues have magnitude a_l within direction s and a_l/3 otherwise,
since distinct directions have dot product ±2. Row Bessel yields
8t_s(x)+t(x)≤9. Likewise t(x)≤5 by applying row Bessel to any A_i:
∫(6W_i(x,y)−1)²dy≤5. Thus t_s≤1, and
|u_s(x,y)|≤max_{l in s} a_l √(t_s(x)t_s(y))<1
(with zero for an empty direction). A second Cauchy bound is
Σ_s |u_s(x,y)|≤√(b(x)b(y)), where b(x)=Σ_l a_l³ f_l(x)².
By Hölder b(x)≤t(x)^(3/4), since Σ_l a_l^6 f_l(x)²=1.

## Exact local inversion

For triples p containing zero, the vector of ten values K_p at (x,y)
has entries ±1. It equals H u with H_{p,s}=∏_{i in p}s_i.
The companion signs.py inverts this integer matrix over the rationals,
checks the inverse by multiplication on each input, and enumerates
all 1024 sign vectors. It uses no assumptions about triangle support.
Here are the successive consequences.

* With max |u_s|<1 we always have Σ |u_s|≥2.
  Hence b(x)≥2 almost everywhere: a positive measure set with b<2
  contradicts the inequality on its square. Thus t(x)≥2^(4/3)>5/2.
* It follows that t_s(x)≤13/16. Integrating gives a_l²≤13/16 too.
  Hence |u_s|≤(13/16)^(3/2)<3/4. Also Σ|u_s|≤5^(3/4)<5.
* The remaining inputs satisfy max |u_s|≤1/2 and, writing
  q=Σ_s u_s² and X_i=Σ_s s_i u_s,
  max_i X_i ≤ (24/7)(q−5/8).

| remaining q | max X_i | count |
|---|---|---|
|5/8|0|12|
|1|1|120|
|3/2|1|90|
|3/2|3|90|

The other 712 inputs are excluded in three disjoint steps, of sizes
220 (maximum at least one), 480 (remaining maximum at least 3/4),
and 12 (remaining absolute sum five).

## Fourth moment contradiction

Orthogonality gives ∫q=Σ_l a_l^6=1. Each u_s has operator norm ≤1/2
since its kernel has that bound, so a_l³≤1/2 and a_l²≤2^(−2/3).
On the other hand,
Σ_l a_l⁴ = Σ_i ∫ W_i X_i ≤ ∫ max_i X_i ≤ 9/7.
Indeed X_i has eigenvalue a_l³ s_li on f_l and no other nonzero
part, while W_i has eigenvalue a_l s_li/6 there. This contradicts
Σ_l a_l⁴ ≥ 2^(2/3) Σ_l a_l^6 = 2^(2/3)>9/7.
This proves the theorem.

The proof requires control of ordered kernels, not just their unordered
average. It gives no unconditional upper bound on R.

## Hand proof of the inversion bounds, independent of code

Index triples through colour 0 by edges of K5. Then H=2A−J_all,
where A is adjacency of the line graph and J_all is the all-ones matrix.
Counting common adjacent edges gives H²+2H=8I, so H⁻¹=(H+2I)/8.
Mark the k negative entries as edges of a graph on five vertices.
Let r_i be its degrees and d_e the number of marked edges disjoint
from e. Direct substitution gives
u_e=(2−k+2d_e)/4, Σu=5−k, X_0=k−5, X_i=1−k+2r_i for i≠0.
Flip all inputs if needed so k≤5; this changes X to −X, so bound |X_i|.

When max |u|<1, the absolute sum is ≥2 for k≤3 by the signed sum,
and for k=5 by odd numerators. For k=4 every u is 0 or ±1/2.
Here Σ d_e=12 and Σ binom(d_e,2)=Σ binom(r_i,2)=a, since two
incident marked edges have one disjoint edge in common and disjoint
marked edges have none. Hence q=(a−1)/2. The five degrees sum to
eight so a≥3, giving Σ|u|=2q≥2.

After strengthening to max |u|<3/4 and Σ|u|<5, lattice spacing
gives max |u|≤1/2. The remaining cases are as follows.

* k=0 violates the absolute sum, and k=1 has some d_e=1, forbidden.
* k=2 requires disjoint marked edges, since adjacent ones give some
  d_e=2. Then q=3/2 and |X_i|≤3.
* k=3 requires d_e≤1 for every edge, an impossible three-edge matching.
* k=4 forbids triangles. A forest is a tree (star, five-vertex path,
  or tree with degrees 3,2,1,1,1). With a cycle it must be a four-cycle
  with isolated vertex. The corresponding a are 6,3,4,4. The star
  violates Σ|u|<5. The path has q=1 and |X_i|≤1. The other two have
  q=3/2 and |X_i|≤3.
* k=5 requires d_e in {1,2}. Neither a triangle nor an independent
  three-set is allowed. Any three neighbours of one vertex would
  contain an edge or be independent, so maximum degree is two,
  also in the complement. The graph is a five-cycle, q=5/8 and X=0.

These cases establish the linear bound without computer assistance.
