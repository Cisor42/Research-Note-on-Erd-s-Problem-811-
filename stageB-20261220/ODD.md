# Odd-order transitive symmetry gives a quantitative rainbow bound

Draft theorem, 2026-12-20. This argument allows noncommuting colour operators.

Let a finite group G of odd order act transitively on a finite set X.
Suppose six symmetric kernels w_i on X are invariant under the action,
sum to one, take values in [0,1], and have constant row mean 1/6.
With independent uniform vertices x_0,...,x_5 and cyclic indexing put
D = average over all permutations π of E ∏_{j=0}^5 6w_{π(j)}(x_j,x_{j+1}).
Then **D ≥ 1/81**.

In particular an ordinary balanced six-colouring of K_n with this
colour-preserving action has an injective rainbow C6 whenever n>11664.

## Matching inequality

For nonnegative edge weights b on K6, let F be the sum of products
over the 15 perfect matchings. Then F/15 ≤ (Σ b²/15)^(3/2).
Here is a short independent proof. Maximize on Σ b²=15. A maximum
has F≥15 by taking all weights one. On the face of positive coordinates
the Lagrange equations give ∂_e F=λ b_e there, λ=3F/15 by homogeneity.
At each vertex, sum b_e ∂_e F over incident edges to get F, so each
vertex has incident squared sum 5. Take a largest weight x, with
1≤x≤√5. The four remaining vertices have squared sum 5+x².
Their matching sum is at most (5+x²)/2 by twice-product AM–GM.
Hence 3≤λ≤(5+x²)/(2x)≤3 on that interval. Thus F=15.

## Fourier blocks

Fix o in X and lift to f_i(g)=6w_i(o,go). Indeed x=g o,y=h o
give 6w_i(x,y)=f_i(g⁻¹h). The f_i are real, inversion invariant,
have mean one and sum to six. For unitary irreducibles ρ of degree d
use A_i=E_g f_i(g)ρ(g), Hermitian. Write e=Σ_i tr(A_i²)/6 per block,
and P=average over π of tr(A_{π(1)}...A_{π(6)}).
Fourier inversion at the identity for the convolution, equivalently
the regular character identity, gives D=1+Σ_{ρ nontrivial} d P.
Parseval gives Σ_{ρ nontrivial} d e≤5 because f_i²≤6 f_i.

For degree one, the absolute value of P is ≤(16/81)e by the
|Re χ| polynomial estimate in ABELIAN.md, since no nontrivial
character has order two.

For d>1 we have d≥3 by divisibility of irreducible degrees into
the group order. A nontrivial irreducible is inequivalent to its
complex conjugate: the squaring map is bijective, so the Frobenius–Schur
indicator is zero. Hence e≤5/(2d) by paired Parseval. Moreover, for
every Hermitian matrix Y,
Σ_i (tr A_i Y)² ≤ (3/d) tr(Y²).
Indeed use the real function u(g)=Re tr(ρ(g)Y); Schur orthogonality
and inequivalence to the conjugate give E u²=tr(Y²)/(2d).
Each (E f_i u)²≤E f_i u² by weighted Cauchy, and Σ f_i=6.

## Symmetric products

Set B_ij=(A_i A_j+A_j A_i)/2 and b_ij=||B_ij||_HS.
Average first over flips inside three adjacent pairs. The absolute
trace of a product of three matrices is at most the product of their
Hilbert–Schmidt norms. Uniform permutations induce uniform matchings.
The matching inequality gives
|P| ≤ (Σ_{i≠j} b_ij²/30)^(3/2).

On the real Hilbert space of Hermitian matrices the linear map
Y ↦ (A_iY+YA_i)/2 has squared Hilbert–Schmidt norm
(d tr A_i² + (tr A_i)²)/2: diagonalize A_i, then the eigenvalues
are (a_p+a_q)/2 for ordered pairs p,q with multiplicities.
Apply the covariance inequality in an orthonormal eigenbasis, and
also at Y=I to get Σ_i(tr A_i)²≤3. Consequently
Σ_{i≠j} b_ij² ≤ Σ_{i,j} b_ij² ≤ 9e+9/(2d) ≤ 9e+3/2.

For e≤4/9 use |P|≤∏||A_i||_HS≤e³≤(16/81)e.
On [4/9,5/6] the convex function ((9e+3/2)/30)^(3/2)
lies below the line (16/81)e by checking the endpoints after
squaring. Thus D≥1−5·16/81=1/81.

## Injective cycles

For an ordinary balanced colouring set w_i=1/6 on the diagonal.
Fix an ordering. For each adjacent collision the cost is at most
6/n: the loop factor equals one, four spanning tree factors integrate
to one by row regularity, and the last factor is ≤6. A distance-two
collision with no adjacent collision contributes zero because a
non-loop edge would have two different colours. Each opposite collision
costs at most 36/n by the same spanning tree argument on five variables.
The union bound gives (6·6+3·36)/n=144/n. Positive injective
contribution follows when n>144·81. The symmetry assumption remains
essential to this proof. Nothing here asserts it for arbitrary colourings.

Standard background: finite-group Fourier inversion, Schur orthogonality,
Frobenius degree divisibility and Frobenius–Schur indicator theorem.
