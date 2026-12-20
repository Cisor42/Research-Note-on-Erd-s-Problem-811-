# Commuting colour operators: a simple joint eigenline is necessary

Assume the six operators commute, in the diagonal-filled normalization of
NEAR.md. Use real L². Simultaneous diagonalization of compact self-adjoint
operators decomposes the mean-zero part, ignoring the common nullspace,
into finite-dimensional joint eigenspaces indexed by their eigenvalue
tuples λ. Write r for the dimension and e=Σ λ_i²/6, with A_i=6W_i−J.
Then Σ r e≤5 by the Hilbert–Schmidt norm bound and
D=1+Σ r ∏ λ_i, in the normalization of ODD.md.

**Bound.** Each r≥2 tuple contributes |∏ λ_i|≤(16/81)e, without a
constant-diagonal or group hypothesis. Thus D≥1/81 if there are no
simple joint eigenlines. On a finite odd vertex set it also suffices
that every product of colour matrices has constant diagonal. Indeed
each joint projection is a polynomial in the matrices by interpolation
on the distinct tuples. A real rank-one projection with constant diagonal
on the mean-zero subspace would give a balanced ± sign on an odd set.
For n>11664 either sufficient condition yields an injective rainbow cycle
by the collision argument in ODD.md.

**Proof.** Let P be the joint projection and L=Σ |λ_i|/6.
Trace the operator Σ sign(λ_i) W_i against P, obtaining rL.
Its kernel is bounded by one in absolute value. Hence
L≤∫|P(x,y)|/r≤1/√r. This suffices for r≥3.
For r=2 write the vector of the two orthonormal eigenfunctions
divided by √2, more precisely v(x)=(f_1(x),f_2(x))/√2.
Then E vvᵀ=I/2 and L≤E|v(x)·v(y)| for independent x,y.
Write v=a(cos θ,sin θ), setting θ=0 when a=0. Put
m=E a and z_k=E a exp(ikθ). We have E a²=1 and
E a² exp(2iθ)=0, so
|z_2|²=|E (1−ma)a exp(2iθ)|²≤1−m².
Multiply the polynomial majorant 9u≤2+11u²−4u⁴ of ABELIAN.md
at u=|cos(θ_x−θ_y)| by a_x a_y and integrate. This gives
9L≤6m²+(7/2)|z_2|²−|z_4|²/2≤6.
AM–GM concludes the bound.

In any zero-density commuting counterexample a simple real mean-zero
joint eigenfunction f of unit norm must therefore have
−∏ λ_i≥e/5 and L≥5^(−1/4)>2/3. Its signs split the colours 3+3.
For S=Σ sign(λ_i)W_i we have Sf=Lf and |S(x,y)|≤1, so
L||f||∞≤||f||₁ and L≤||f||₁². This localizes the outstanding
simple-eigenline case; it does not prove that f has constant modulus.
