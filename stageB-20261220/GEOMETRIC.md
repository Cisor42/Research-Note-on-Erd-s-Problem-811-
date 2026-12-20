# Rigidity at the geometric mean of ordered three-step energies

**Theorem.** In the zero rainbow density setting of THREE.md put
G=(∏_p ||K_p||²_HS)^(1/120), over all ordered distinct triples.
Then G≥1, and G=1 forces an exact parity cut. This permits different
norms in complementary triples. It does not require R≤1.

## Equality and common magnitudes

Every ordered complementary pair has inner product −1, so the product
of the norms is ≥1. Averaging logarithms over pairs gives the bound.
At equality every Cauchy inequality is an equality. All orders of a
triple are positive multiples of each other by a common complement.
Reversal is adjoint, so K_p is self-adjoint. Its squared norm is
tr(A_i A_j A_k A_i A_j A_k), unchanged by cycling the three indices.
Together with reversal this identifies all six norms, so all six
products agree. The commutator proof in THREE.md applies.

Simultaneously diagonalize. A line with a zero coordinate again has
at most two nonzero coordinates. On any full line the complementary
products have opposite signs and their absolute ratio depends only on
the ordered pair of triples, since the operators are proportional.
Comparing two such ratios after swapping one index across the split
fixes every ratio of squared coordinate magnitudes independently of
the line. Full lines exist by the inner product. Write their coordinates

    λ_li = a_l b_i s_li,   a_l,b_i>0,   ∏ b_i=1,   s_li=±1.

The sign product is −1 and Σ_i b_i s_li=0. We have Σ_l a_l^6=1
by the complementary inner product, and Σ_l a_l²≤5 by summing
the HS bounds and using Σ b_i²≥6. If B=max b_i, contraction gives
a_l≤1/B, so B⁴≤5. A split 1+5 would require B≥5^(5/6) by AM–GM
on the other five entries. Thus all signs split 3+3.

For p a triple write b_p=∏_{i in p} b_i and U_p=K_p/b_p. It has
unit HS norm, with eigenvalues a_l³ ∏_{i in p}s_li on full lines
and zero elsewhere. Complementary U's are opposite. The nonnegative
kernels 1+b_p U_p and 1−U_p/b_p have disjoint supports, so U_p takes
the two values −1/b_p and b_p, both on positive measure by centering.

## A six-coordinate lemma

If s_li=s_lj for every full line, comparing U's with the same other
two indices gives b_i=b_j. If s_li=−s_lj throughout, the same comparison
gives b_i b_j b_k² b_m²=1 for every pair k,m of the other four indices.
Thus these other four b's are equal, and then b_i=b_j by weighted
sign balance.

Suppose no permanently opposite pair exists. Fix a reference split.
Up to global sign each other split is obtained by swapping a single
entry on each side, since both sides have size three. Such a swap
preserves the weights by weighted balance. Make a graph of these swaps
on six indices. Each nontrivial component has constant weight. A
component of size two gives a permanently opposite pair, impossible.
All isolated vertices must be on the same side (or two would be
permanently opposite); hence they have the same weight by the first
comparison. There cannot be only isolated vertices. With one nontrivial
component and any isolates, subtract its common weight times the
ordinary sign-balance equation from the weighted one. The isolates
on one side must have that very weight. With two nontrivial components
each has size three, and their reference imbalances are nonzero and
opposite, again forcing equal weights. Thus either all b_i=1 or two
permanently opposite coordinates have common weight b and the other
four common weight c, with bc²=1. The optional hyperplanes.py checks
the related rank-four span classification independently.

## The unequal branch

If all b_i=1, R=1 and RIGIDITY.md applies. Otherwise name the special
pair i,j, and let k vary over the four remaining colours. Define
X_k=Σ_l a_l³ s_lk f_l⊗f_l. Then U_ijk=−X_k and b_ijk=1/c³,
so X_k takes values c³ and −1/c³. Their sum over k is zero by
the sign split and the permanently opposite pair. Hence c⁶ belongs
to {1/3,1,3} by counting positive entries pointwise.

For each such k, c Σ_l a_l⁴=∫6W_k X_k≤c³. But
Σ a_l⁴≥B² Σ a_l^6=B². Therefore c=B and equality forces every
a_l=1/c. In the unequal case c⁶=3 and there are exactly three full
orthonormal eigenfunctions. Each of the four ordinary colours acts
on them by signs with two plus and two minus signs on each line.
As in SUPPORT.md the union has degree 2/3, so each sign function has
constant modulus and any two orthogonal ones have distinct characters.
The two-independent-sign argument of SUPPORT.md now forces the cut.
That argument uses only the four sign actions and zero density, not
root support saturation. This completes the proof.

**Corollary.** In fact the unequal branch is impossible. Every exact
cut supplies a common eigenfunction with all six eigenvalues ±1:
take the balanced side sign. It lies on a full joint eigenspace, so
the fixed magnitude ratios give b_i=1 for all i. Equivalently each
ordered K_p has norm at least one on a cut. Thus under zero density
G=1 if and only if R=1. The four-cell example in examples.py illustrates
why a two-bit cut alone need not attain G=1.

### Alternative exclusion by a negative transition probability

In the unequal case the three full eigenfunctions are balanced signs
and the four ordinary colours act by distinct balanced sign rows.
Two rows cannot be opposite since their product function would be
flipped by all four colours, impossible by degree 2/3. There are
only three balanced directions on four coordinates up to reversal.
Thus the product of the first two rows is the third row up to
overall sign. It cannot be the negative row by the same four-flip
obstruction applied to the product of all three functions. Hence
f_1 f_2=±f_3 by uniqueness. All four joint cells of f_1,f_2 have
mass 1/4 by orthogonality and centering. The two special colours
have opposite eigenvalues of magnitude b/c=1/√3 on each function.
Choose the one whose three eigenvalues have negative product.
For each source cell choose the target with the relative signs of
the three functions opposite to the signs of the three eigenvalues.
It exists since the three requested flips have product +1. Expanding
the target indicator in 1,f_1,f_2,f_3 shows its transition probability
is (1−3/√3)/4<0, a contradiction.
