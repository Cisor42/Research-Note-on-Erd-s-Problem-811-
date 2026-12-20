# Balanced six-colour difference kernels on finite abelian groups
Independent proof draft, 2026-12-20. No dependency on repository lemmas.

**Theorem.** Let G be a finite abelian group with uniform probability measure.
Let six even functions w_i in [0,1] sum pointwise to one and each have mean 1/6.
For the kernels w_i(y−x), rainbow C6 homomorphism density vanishes iff there
is an index-two subgroup H such that three colours are supported in H
and the other three in its other coset. This includes fractional weights.

**Fourier step.** Write λ_i(χ)=6 E_g w_i(g) Re χ(g), real by evenness.
For any ordering, the cycle integral multiplied by 6^6 is the value at
zero of the normalized convolution of the six functions 6w_i. This follows
by choosing the first five differences freely. Fourier inversion gives
Σ_χ ∏_i λ_i=0 under the vanishing hypothesis. The trivial term is 1.
Write e(χ)=Σ_i λ_i²/6. By Parseval, Σ_{χ≠1} e(χ) ≤ 5 since w_i²≤w_i.
Some nontrivial χ with e>0 therefore satisfies −∏λ_i ≥ e/5.
For L=Σ|λ_i|/6, AM–GM and Cauchy give
e/5 ≤ ∏|λ_i| ≤ L^6 ≤ L^4 e.
Hence L>2/3 since 16/81<1/5.

If χ²≠1, put u=|Re χ|. Orthogonality gives E u²=1/2 and
E u⁴=(3+1_{χ⁴=1})/8. From
(1−u)(2u−1)²(u+2)=2−9u+11u²−4u⁴ ≥ 0
we get L≤E u≤2/3. Thus χ has order two. The λ_i sum to zero and
have magnitude at most one. Both signs must occur at least three times
since each sign carries total magnitude 3L>2. Put H=ker χ and h=|H|.

**Majority supports.** Each colour has mass h/3 (counting measure).
Write δ_i=(1−|λ_i|)/2 for the fraction on the wrong side, where its
designated side is the coset with χ equal to the sign of λ_i.
The two triples have equal sums of δ_i by balance, and the total is
3(1−L)<1. Each triple thus has sum <1/2. The positive support A_i
on the designated side has size at least (1−δ_i)h/3. On any union of
s fibres of size h/t the combined mass of any colours is at most sh/t.

Suppose δ_i>0 and fix a wrong-side point b of positive weight. The sum
of the other five A_j lies on the same side as −b, by parity, and
misses −b by the convolution identity and positivity. Translate those
sets individually into H. Let K≤H stabilize their sum and t=[H:K]≥2.
Write r_j for the number of K-cosets occupied by A_j. In H/K every
partial sum has trivial stabilizer (a period persists under addition).
Kneser's addition theorem iterated four times gives
Σ r_j−4 ≤ t−1. Also Σ r_j ≥ t Σ(1−δ_j)/3 >4t/3, so t<9.

Truncate r_j to s_j=min(r_j,ceil(t/3)). The sum of s_j is at most t+3.
On each side Σ max(0,t−3s_j)<t/2 since each term is at most tδ_j.
Sorting separately within the two groups gives the complete table below
(direct loops in check.py). Except at t=3 the listed rows use the full budget t+3,
so r_j=s_j for those rows. At t=3, at most one r_j exceeds one.

| t | two colours | three colours |
|---|---|---|
|2|1,1|1,1,1|
|3|1,1|1,1,1|
|5|1,2|1,2,2|
|7|2,2|2,2,2|

For t=2 two of the three singleton projections coincide. Their majority
mass exceeds (2−1/2)h/3=h/2, impossible. For odd t, in each side of G/K
negation has a unique fixed point (doubling on H/K is invertible).
Use that point as origin on the side. Thus singleton projections on the
same side coincide. At t=3 the three-colour side has at least two
singletons, with mass >h/2 in capacity h/3, impossible. On odd-order
quotients the symmetric pairs have the form {a,−a}.
For t=5,7 there are t−2 pairs. If any two centered pairs differ their
sum has four elements, and every additional pair increases size by at
least one until full, since a nonzero difference generates the prime
group. That fills the quotient, impossible. So all centered pairs agree.
Two on the three-colour side then carry combined mass >h/2 within
2h/t<h/2. This final contradiction proves all δ_i vanish.
Conversely three outside differences cannot sum with three inside
differences to zero. QED.

Reference for the only sumset theorem used: M. DeVos, A short proof of
Kneser's addition theorem for abelian groups, https://arxiv.org/abs/1303.3539 .
The result concerns homomorphisms, allowing repeated vertices. It does not
by itself settle injectivity in finite graphs or arbitrary balanced graphons.
