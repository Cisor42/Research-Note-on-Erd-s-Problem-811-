# Explicit stability of the ordered three-step threshold

Set δ=10^(−100000). The constants below are intentionally conservative.

**Theorem.** Suppose R≤1+δ as defined in THREE.md and every ordered
six-cycle integral with factors 6W_i is ≤δ. There exists a 3+3 cut
with error D≤10^(−8). In particular, for the diagonal-filled ordinary
balanced K_n, n≥144/δ and R≤1+δ suffice for an injective rainbow C6.
For zero rainbow graphon density the same energy bound gives exact
parity rigidity. Both conclusions use NEAR.md, and the finite one
also uses the last collision estimate in ODD.md.

## Approximate commutation

Over the 720 pairs of complementary orders, the mean squared HS norm
of K_p+K_q is ≤4δ. Each such sum therefore has HS norm ≤60√δ.
Two permutations of the same triple differ by ≤120√δ in HS norm
by comparison with a common complement. With C=[A_i,A_j] this
gives ||C A_k||_HS≤120√δ for distinct indices. The sum-zero identity
of THREE.md gives ≤480√δ also for k=i,j. Thus
||C²||_HS≤960√δ, so ||C||op≤√960 δ^(1/4) by skew-adjointness.
Also ||C||_1≤10 in trace norm by the HS product bound. Hence
||C||_HS≤(10√960)^(1/2)δ^(1/8)≤10^(−12490).

## Six spectral partitions

Here we use r=10^(−500), γ=r³/100. Work on the mean-zero subspace.
Successively round each current self-adjoint contraction to a step
function of its spectrum, and pinch the remaining operators to the
resulting common blocks (drop cross-block entries). This preserves
self-adjointness, contractivity and the HS bounds ≤√5, and respects
previous blocks. Use spectral boundaries in each positive interval
[jr,(j+1)r], j≥1 up to the unit bound, reflected on the negative
axis. They may be chosen at distance ≥γ from the spectrum: there
are at most 5/r² eigenvalues of magnitude ≥r, and low eigenvalues
are avoided by choosing in the middle half. The forbidden total length
is at most 10γ/r²<r/2. Extend the last interval beyond one if needed.
Round each bin toward zero to its inner boundary and the central bin
to zero, changing operator norm by ≤2r.

If the remaining pairwise commutator HS bound before a step is h,
each pinching changes a remaining operator by ≤h/γ in HS norm:
in the eigenbasis of the current unrounded operator, removed entries
carry spectral differences ≥γ in the commutator. Entries between
different previous blocks already vanish. The new commutators cost
at most h+4h/γ≤10^1504 h by telescoping, using contraction norms.
Thus even six losses leave h≤10^(−3466). Pinching errors in total
are <r. The final commuting finite-rank contractions L_i satisfy
||L_i−A_i||op≤3r, ||L_i||_HS≤√5. Extend by zero on constants.
All products of three distinct factors change by ≤30r in HS norm
by telescoping with another HS factor. Consequently complementary
scalar products of three joint eigenvalues sum to at most 10^(−495)
in absolute value. Here and below this means a sum of two monomials,
not an inner product.

## Retaining the sign spectrum

Use a real simultaneous eigenbasis. Retain a line if some product
of three different coordinates exceeds 10^(−60) in magnitude.
On it every coordinate has magnitude ≥10^(−60)/2 by complementarity.
There are fewer than 10^122 retained lines. All ten complementary
pairs of monomials have opposite signs. Their absolute ratios differ
from one by ≤10^(−313) since each product is ≥10^(−180)/8.
Exchanging two indices and dividing ratios shows that each ratio
of squared coordinate magnitudes differs from one by ≤10^(−310).
The signs split 3+3 since |Σ λ_i|≤18r. Replace each retained tuple by
a_l s_l using the magnitude a_l of its first coordinate and its
six signs. The error per coordinate is ≤10^(−305).

For each triple, on discarded lines the HS norm squared of the
product of L_i is ≤5·10^(−80): factor out the maximum absolute
product to exponent 4/3 and apply Hölder to the remaining 2/3 power.
The replacement errors on retained lines are negligible by the count
above. Define K*_p, u_s, t_s, t, b, X_i, q by the sign formulas of
THREE.md and RIGIDITY.md with just these retained lines. Then
||K*_p−K_p||_HS≤10^(−38). For each i,
Σ_l ||A_i f_l−a_l s_li f_l||₂² ≤10^(−470)
on retained lines, by the same count and operator bounds.

## Good rows and pairs

For each representative p let B_p be +1 where 1+K_p≥1+K_q for
a fixed complementary order q, and −1 elsewhere. Both nonnegative
three-step kernels have product integral ≤δ, so the smaller one has
L² norm ≤√δ. Their sum differs from two by ≤60√δ in L².
Hence ||K*_p−B_p||₂≤10^(−37).

Off a set of rows of measure ≤10^(−40) we have simultaneously:
* for all ten representatives the row L² errors to B_p are ≤10^(−14);
* for each i the vector of retained coefficient errors
  (A_i f_l(x)−a_l s_li f_l(x))_l has Euclidean norm ≤10^(−14).

This follows by Markov's inequality. In particular
z(x)=Σ a_l^6 f_l(x)² is within 10^(−12) of one there.
By the row Bessel argument of RIGIDITY.md with the coefficient error,
t≤5+10^(−12), 8t_s+t≤9+10^(−12), and t_s≤1+10^(−12).
On all rows b≤t^(3/4) z^(1/4).

Off a pair set of measure ≤10^(−38) both rows are good and all ten
pointwise errors are ≤10^(−14), again by Markov. Call these good pairs.
Use the exact inverse H⁻¹=(H+2I)/8 on the vector of B_p signs, writing
v for the result. On good pairs |v_s−u_s|≤10^(−12) for every direction.

If some such pair has max |v_s|≥1, the bound
|u_s|≤max_{l in s} a_l √(t_s(x)t_s(y))
gives a_l≥1−4·10^(−12). Then the corresponding signed kernel S_s
(up to overall sign) satisfies ⟨f_l,S_s f_l⟩≥1−5·10^(−12),
using the retained coefficient approximation. Since |S_s|≤1,
(E|f_l|)²≥1−5·10^(−12). Put F=sign f_l. The L¹ difference between
f_l⊗f_l and F⊗F is at most twice ||f_l−F||₂, which alone is too
large. Instead use the weighted error identity
∫ |f_l(x)f_l(y)|(1−F(x)F(y)S_s(x,y)) ≤5·10^(−12).
The measure with |f_l|<1/2 is at most 4||f_l−F||₂²≤4·10^(−11).
Off pairs touching this set the weight is ≥1/4. Thus the error
D=∫(1−F(x)F(y)S_s(x,y))/2 is <10^(−8), as required.

Otherwise the hand classification gives Σ |v_s|≥2 on every good pair.
By the bound √(b(x)b(y)) for Σ |u_s|, the set with b<1.99 has
measure at most 10^(−19), by taking its square. On remaining good
rows t>2.49 (use 1.99⁴>2.49³(1+10^(−12))) and t_s≤0.815.
Moreover ∫ t_s≤0.816: on exceptional rows the square root of t_s
is bounded by one plus the retained coefficient error norm averaged
over colours, whose L² norm is ≤10^(−235). Thus a_l²≤0.816.
Off a pair set of measure ≤10^(−17) we now have
max |u_s|≤0.815√0.816<0.74 and Σ |u_s|<4 by Hölder.
The exact classification applied to v yields
max |u_s|≤0.500001 and max_i X_i≤(24/7)(q−5/8)+10^(−8).

## Integrating the contradiction

Each u_s is a linear combination of K*_p with absolute coefficient
sum ≤2. Hence it is within 2·10^(−37) in L² of a function bounded
by two. On the exceptional pair set its L² norm is therefore
<10^(−7), so its full HS norm is <0.51 and a_l³≤0.51.
Also ∫q=Σ a_l^6=||K*_p||²_HS differs from one by <10^(−35).
The exceptional integral of |max X_i| is ≤Σ_s ∫exceptional |u_s|
<10^(−6). Integrating the preceding linear bound (q≥0) gives
∫max X_i<1.30. But Σ_i ∫W_i X_i differs from Σ a_l⁴ by <10^(−100)
by the retained coefficient bound and Cauchy–Schwarz (Σ a_l^6<2).
Finally Σ a_l⁴≥0.51^(−2/3) Σ a_l^6>1.5, a contradiction. QED.
