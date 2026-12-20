# A sufficient threshold using symmetrized two-step energy

Use the conventions of NEAR.md. On real L² put J=projection on constants,
A_i=6W_i−J (kernel operators), B_ij=(A_i A_j+A_j A_i)/2 for i≠j.
These centered self-adjoint operators are contractions by Jensen and
balance. Define Q=(1/15) Σ_{i<j} ||B_ij||_HS². Put ε=10^(-15).

**Theorem.** If Q≤1+ε and every ordered normalized six-cycle density
(integral with factors 6W_i) is ≤ε, there is a parity cut with D≤10^(-8).
Thus under Q≤1+ε, zero rainbow density implies exact parity rigidity.
For ordinary balanced graphs under that energy bound, n≥144·10^15
suffices for an injective rainbow C6 by the collision estimate in ODD.md
(which uses no group action) and NEAR.md.

This is an independently defined threshold. No equivalence to a named
repository predicate is assumed. The number 1 is attained by the
uniform split model with weights 1/3 for each allowed colour.

## Simultaneous alignment

Write e for a colour pair and b_e=||B_e||_HS. For every perfect matching
e,g,h on the six colours,
1−ε ≤ −tr(B_e B_g B_h) ≤ b_e b_g b_h.
Indeed 6W_i=J+A_i and all mixed products vanish, so averaging over the
three within-pair flips gives the first inequality. All b_e are positive.
Set C_e=B_e/b_e. Multiplying the 15 products gives
(∏ b_e)^3 ≤ (1+ε)^(45/2) by AM–GM. Therefore each matching satisfies
|tr(C_e C_g C_h)| ≥ (1−ε)^15/(1+ε)^(45/2) ≥ 1−40ε
by Bernoulli. Also b_e<4. The operator norm of every C_e is ≥1−40ε,
using |tr(XYZ)|≤||X||op ||Y||HS ||Z||HS.
Choose a unit top eigenvector u_e in absolute value, P_e its line
projection. Write B_e=λ_e P_e+R_e. Then |λ_e|≤1 and
||R_e||HS≤4√(80ε)≤36√ε.

For disjoint e,g, ||C_g C_e||HS²≥1−80ε by the trace bound, while
the part off the top input line of C_e contributes at most 80ε.
Hence ||C_g u_e||²≥1−160ε, giving
|⟨u_e,u_g⟩|²≥1−240ε by the spectral decomposition of C_g.
For any two pairs the same conclusion holds with 960 in place of
240: use an intermediate disjoint pair and the triangle inequality
for ||P_e−P_g||HS=√(2−2|⟨u_e,u_g⟩|²).

In the matching trace expansion the term with only R_e and two
line projections has magnitude ≤36√ε·√(240ε)≤576ε since
R_e u_e=0. The same holds for either other single remainder.
Each double remainder costs ≤1296ε and the triple ≤36³ε^(3/2).
The total is <6000ε. Consequently |λ_e|≥1−7000ε for every e.
Take f=u_{01}. Then |⟨f,B_e f⟩|≥1−9000ε for all e, by the
960ε squared projection loss and ||R_e||op≤1 on the orthogonal
complement. This is |⟨A_i f,A_j f⟩|. Also Jf=0.

## Rounding

Let g=A_0 f and s_0=1. For i≠0 choose s_i as the sign of ⟨g,A_i f⟩.
Then ||g||²≥1−18000ε and ||A_i f−s_i g||²≤18000ε.
Since Σ_i A_i=0, |Σ s_i| ||g||≤6√(18000ε)<1, so three signs
are positive. Sample independent x,y and a colour c with probabilities
W_i(x,y). We have E[g(x)s_c f(y)]≥1−18000ε by conditioning on c
and using Jf=0. Thus E(g(x)−s_c f(y))²≤36000ε.
Independence gives E|g| E|f|≥1−18000ε, and both factors are ≤1.
Replacing g,f by their signs G,F (ties positive) costs ≤36000ε
in mean square each. The squared triangle inequality gives
Pr[G(x)≠s_c F(y)]≤81000ε.
By symmetry Pr[G(x)F(x)≠G(y)F(y)]≤162000ε.
The less frequent value of GF has mass at most that probability,
since 2p(1−p)≥p for p≤1/2. Let σ be its majority value.
Then Pr[s_c≠σ F(x)F(y)]≤243000ε<10^(-8). Assign the sides by F
and declare s_i=−σ crossing. This proves the theorem.
