# Stage B. A rigidity bound for mixed kernels

This is a paper proof, separate from the Lean development. Use the conventions of [the revision](REVISED.md). Write $J$ for the constant-one kernel and let

$$A_i=6W_i-J,\quad h_i=\|A_i\|_{HS},\quad P=\sum_i\int W_i^2.$$

Use real operators on the probability space. Each $A_i$ is symmetric, kills constants on either side and has operator norm at most one by the Markov contraction inequality. The identities $\sum_i A_i=0$ and $\sum_i h_i^2=36P-6$ follow from balance.

## Proposition 1. The lower endpoint

If the rainbow six-cycle density vanishes, then $P\ge 1/3$. Equality holds precisely for a balanced two-part cut with three colors uniformly mixed on crossing pairs and the other three uniformly mixed on internal pairs.

For every permutation of the colors, expanding the cycle integral gives

$$0=6^6 t_{i_1\ldots i_6}=1+\operatorname{tr}(A_{i_1}\cdots A_{i_6}).$$

Indeed all mixed words contain an adjacent J and A cyclically. The trace formula follows by pairing two three-step kernels in Hilbert–Schmidt inner product. The absolute trace is bounded by $H=\prod h_i$ by Cauchy–Schwarz and submultiplicativity. Therefore

$$1\le H\le ((36P-6)/6)^3.$$

The equality classification follows from the stability proof below with zero error. Conversely the displayed cut model has P equal to one third and an odd number of required crossings. In particular **if every color weight is bounded by one third**, then $P\le 1/3$ pointwise after summation and integration, so this case is classified.

## Proposition 2. An explicit neighborhood

Suppose $P\le 1/3+\varepsilon$ where $0\le\varepsilon\le10^{-70}$ and rainbow density vanishes. Put $\delta=20\varepsilon$. Then $1\le H\le(1+6\varepsilon)^3\le1+\delta$. Since $\sum h_i\ge6$, each $|h_i-1|\le6\sqrt\varepsilon$ by summing squared deviations. Normalize $U_i=A_i/h_i$.

For any distinct i,j place them first in the trace identity. Cauchy–Schwarz on the first two and the remaining four factors gives

$$\|U_i U_j\|_{HS}\ge H^{-1},\qquad \|U_i U_j\|_{HS}^2\ge 1-2\delta.$$

Choose a real unit eigenfunction f of the compact self-adjoint $U_0$ at maximum absolute eigenvalue. It has mean zero. Its squared eigenvalue is at least $1-2\delta$ by the pair bound. In an eigenbasis of $U_0$, the sum of the remaining squared eigenvalues is at most $2\delta$. Expanding $\|U_i U_0\|_{HS}^2$ in that basis and using $\|U_i\|_{op}\le1$ gives $\|U_i f\|^2\ge1-4\delta$ for every i, including zero.

Write $a_i=\langle f,U_i f\rangle$. The off-diagonal block from f to its orthogonal complement and its transpose both contribute to the squared Hilbert–Schmidt norm. Hence $1\ge 2\|U_i f\|^2-a_i^2$, giving $|a_i|\ge 1-8\delta$. For $Q=f\otimes f$ and $s_i=\operatorname{sign}(a_i)$,

$$\|A_i-s_i Q\|_{HS}\le |h_i-1|+\sqrt{2-2|a_i|}\le24\sqrt\varepsilon.$$

Since the six A sum to zero and the sign sum is an even integer of magnitude at most $144\sqrt\varepsilon$, exactly three signs are negative. Take those colors as S. Then $D_S=2W_S-J=\sum_{i\in S}A_i/3$ is within $24\sqrt\varepsilon$ of $-Q$ in Hilbert–Schmidt norm. Both kernels have Hilbert–Schmidt norm at most one. Telescoping the three factors in the trace and using the signed identity in Section 7 gives

$$t(K_3,W_S)\le9\sqrt\varepsilon<10^{-30}/216.$$

At equality $P=1/3$, $A_i=s_iQ$ and $|f(x)f(y)|\le1$ almost everywhere by nonnegativity for both signs. As f has unit norm and mean zero, it is plus or minus one with equal probabilities, proving Proposition 1.

## Scope

Every graphon limit of arbitrarily large finite counterexamples must therefore have $P>1/3+10^{-70}$ by the finite triangle floor and continuity of triangle densities. P itself need not be cut-continuous. We apply the bound directly to the limiting kernels. Deterministic kernels have P equal to one. This leaves the high-concentration case open.

A separate useful restriction follows by using operator norms on the middle four factors. For every pair i,j, $1\le h_i h_j\prod_{k\ne i,j}\|A_k\|_{op}$. It is valid because every order has zero rainbow density. In particular all four-factor products are at least $1/5$ since $h_i^2\le5$. This alone need not force any one color to split into components.
