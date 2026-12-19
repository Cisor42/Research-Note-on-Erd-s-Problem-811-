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

## Proposition 3. Saturation by just two colors

For every pair of distinct colors $i,j$, $h_i h_j\ge1$. If equality holds for even one pair, there is a triple of colors supported across a balanced binary cut, with the other three supported internally. In particular it suffices that **two** colors are bounded above by $1/3$ almost everywhere. The other four need not satisfy that bound.

**Equality and commutation.** Fix a saturating pair. For arbitrary ordered products X and Y partitioning the four remaining factors (allow the identity), we have

$$-1=\langle A_i,X A_j Y\rangle_{HS},\qquad \|X A_j Y\|_{HS}\le h_j.$$

Equality forces $X A_j Y=-A_i/h_i^2$. For a remaining color k take X to be the product of the other three. Then $X A_k A_j=X A_j A_k$. Both inputs to X have Hilbert–Schmidt norm at most $h_j$ and both outputs have norm $h_j$. For any contraction X, equality on an input B implies $(I-X^*X)^{1/2}B=0$ by the squared norm difference. Applying $X^*$ therefore gives $A_k A_j=A_j A_k$.

Let K be the closed range span of $A_j$. The preceding commutation makes K invariant under all four remaining factors. Each is isometric there since $\|A_k A_j\|_{HS}=h_j$. Thus each restriction is a self-adjoint involution. Compactness of any such factor implies K is finite-dimensional. All products of the four in any order agree on K by the identity with Y empty and density of the range. Cancelling two fixed left factors proves pairwise commutation on K. Also $A_i$ has range in K. By symmetry both $A_i,A_j$ vanish on its orthogonal complement.

**Sign partition.** Choose a real orthonormal joint eigenbasis of K. Each basis function f has mean zero. On an edge of color k among the four, $f(y)=s_k f(x)$ almost everywhere, where $s_k$ is its eigenvalue in $\{1,-1\}$. Indeed integrating the squared discrepancy against $6W_k$ gives zero. Its absolute value is constant: a nontrivial threshold partition of the absolute value would have no crossing edges of the four colors, forcing each side to have measure at least $4/6$. Hence $|f|=1$ almost everywhere.

Label points by the vector of all basis signs. Each remaining color translates labels by its eigenvalue vector (coordinatewise multiplication). The label distribution is invariant under each translation by the two uniform marginals of $6W_k$. All occupied labels lie in one orbit, since otherwise two disjoint invariant pieces would each have mass at least $4/6$. The blocks are equiprobable, and their number is a power of two. Each has mass at least $1/6$ as a target block of a color. Since K is nonzero and orthogonal to constants, there are two or four blocks. Both distinguished kernels are block constant since their centered operators are self-adjoint with range in K.

**Two blocks.** K has dimension one, so both distinguished operators have Hilbert–Schmidt norm at most one. Both norms are one by saturation. They act by signs on the nonconstant block direction. All six colors therefore either preserve or reverse that sign. Exactly three reverse it by the row sums and equal block masses.

**Four blocks.** The four translations are distinct, since two color degrees would exceed the mass of a single block. They exhaust the translation group of order four. On each block pair, the four colors together have row integral $1/6$ into the target block. Block constancy therefore gives $W_i+W_j=1/3$ almost everywhere. Each has $h^2=36\int W^2-1\le1$, with equality required for both. Consequently their only weights are zero and one third.

On block functions the Markov operators of the other four colors are the four translation matrices. The two distinguished Markov operators commute with these matrices: this follows for j from the cancellation argument and for i by interchanging i and j. Thus each distinguished kernel depends only on the label difference. Each uses two of the four shifts and their pairs are complementary. In the group of order four and exponent two, a pair and its complement are the two cosets of an order-two subgroup. Quotienting by that subgroup gives a binary cut. Two of the four single shifts and one of the distinguished colors cross it, as required.

Finally, any color bounded by one third has $h\le1$, proving the two-color criterion. In a non-cut zero-density kernel all pair products are strictly greater than one, so at most one color can have $\int W_i^2\le1/18$. The hypothesis of saturation is essential to this proof.

## Proposition 4. A two-step and a one-step factor

For distinct colors p,q,j put $B=(A_pA_q+A_qA_p)/2$. Then $\|B\|_{HS}h_j\ge1$. Equality forces a 3+3 cut. This is a paper extension of Proposition 3.

In any ordering of B and the four other factors the trace is minus one, since both expanded words are rainbow. Apply the saturation argument with B and $A_j$ as distinguished factors. The remaining three single colors form a union of degree one half. If disconnected, a zero cut splits it into two halves, immediately giving the required cut. Suppose it is connected. The proof of Proposition 3 through the sign partition still applies: constancy of absolute values and transitivity of the sign orbit now follow by connectivity. There are two or four equal blocks. The three colors act by fixed translations, and j is block constant. Write $P_i=6W_i$ for the Markov kernels.

**Two blocks.** The j operator has a single nonconstant direction and B is a contraction with range in the same line. Equality makes j a pure translation with positive constant kernel on all pairs of blocks of that shift. Among the four single translations, three with the same shift already give the cut by degree. Otherwise they split two and two, and their shifts sum to zero. At every typical point z the p and q transition distributions over the two shifts have combined weight one at each shift, by balance. They cannot both use the same shift d at z: follow p into z and q out, then the remaining three translations, then close by j. This gives positive rainbow density by the positive constant j-weight. Thus the two shifts are assigned separately to p and q.

**Four blocks.** Identify labels with the elementary abelian group of order four. The three translations are distinct since $2/6>1/4$. Their sum is the missing shift h. The j operator commutes with the three translations on block functions, so its transition probabilities $t_r$ depend only on the shift r. Index shifts by offsets d from h, writing $b_d=t_{h+d}$. The remaining combined transition weights of p and q at almost every point are

$$r_0=3/2-b_0,\qquad r_d=1/2-b_d\quad(d\ne0).$$

Here each target block has total weight $6/4$ in Markov units. If $b_0=0$, both p and q must use offset zero because $r_0=3/2$. If $b_d>0$ for a nonzero d, neither p nor q can use d: pairing it with zero would close via j and the three translations. Hence all such $b_d$ equal one half. The two occupied j-offsets form one coset of an order-two subgroup and the two remaining offsets the other. Both p and q are confined to the latter, giving a binary cut after quotienting.

If $b_0>0$, p and q cannot both use the same offset at any typical point. Indeed a path with their two consecutive shifts equal closes by the three translations and j using offset zero. Consequently each nonzero residual weight is assigned wholly to one color at each point. In particular $r_0\le1$ and $b_0\ge1/2$.

The assignment is constant in both the two-block case and this last case. Insert any one of the three translating colors between p and q and leave the other two before the closing j-edge. If an offset is assigned to p at z and q at w on a positive set of these translating edges zw, the shifts again sum to zero, giving positive rainbow density. More explicitly, integrate over zw, choose the incoming p and outgoing q by their positive row weights and symmetry, and use the Markov row sums for the last two transitions. The closing j weight is a fixed positive constant on the prescribed pair of blocks. Connectivity propagates the assignment. This completes the two-block case.

For four blocks and $b_0>0$, designate the color using offset zero as p. If $b_0=1$, the four residual weights are one half each. The two assigned to p and their complement form cosets, and j uses only the zero offset. If $b_0=1/2$, p has no remaining capacity. For every nonzero d with $b_d>0$, q cannot use d by closing against p at zero. Thus $b_d=1/2$ for one such d and the quotient by $\{0,d\}$ works. Finally if $1/2<b_0<1$, p must take $b_0-1/2$ more weight. Each nonzero offset weighs at least this much since $b_d\le1-b_0$. Equality is necessary at a single offset d, forcing $b_d=1-b_0$. Again quotient by $\{0,d\}$. In each quotient every color has a unique binary shift, with exactly three of each by balance.

## Proposition 5. A one-color positivity criterion, without a block assumption

Suppose the rainbow density is zero. If for a nontrivial measurable bipartition a single color c is positive almost everywhere on the two internal squares, or positive almost everywhere across the cut, the whole kernel is a 3+3 cut respecting that partition. No uniform positive lower bound is needed.

Let $P_i=6W_i$ and take f to be the normalized centered indicator of the first part. Every ordered product of the other five Markov kernels has zero integral against $P_c$ by cycle exclusion. These products are nonnegative. In the internal-positivity case they must cross the cut, forcing equal part masses by the two uniform marginals. In the cross-positivity case they must preserve both parts. Thus every ordering sends f to the same vector, respectively $-f$ or f. Every partial word in distinct remaining colors is isometric on f by contractivity, since it can be completed to such a product.

For each subset S of the five colors, applying its factors in any order to f gives a well-defined vector $f_S$. Indeed, put a common product X of the unused factors on the left. The outputs agree, and $X^*X$ fixes both inputs by norm equality, so the inputs agree. For $i\notin S$ one has $P_i f_S=f_{S\cup\{i\}}$ and the reverse identity by self-adjointness and norm equality. On the finite-dimensional span these five operators therefore act as commuting involutions toggling subset membership.

As in Proposition 3, the simultaneous real eigenbasis gives sign labels: the union of five colors has degree $5/6$, so no nontrivial partition can be preserved by all five. The number of equiprobable labels is two or four. Four is impossible because five translations into four targets repeat a target, of mass only $1/4<2/6$. Thus there are two blocks, necessarily the original parts because f is in the span. Each of the five has a binary shift. At most three have either shift. Hence the split is three against two, with c necessarily supplying the remaining shift by balance.

**Consequence for rank.** In a non-cut zero-density kernel every centered color has operator rank at least two. Rank zero makes the color constant positive, already impossible. For rank one write $P_c=1+\lambda f\otimes f$ with f centered and of unit norm. For almost every x the zero set of its row has measure at least $1/6$: a five-step product is supported there and has row integral one and density bounded by six. Thus $f(x)\ne0$ almost everywhere. If $\lambda>0$, the kernel is positive on both same-sign squares. If $\lambda<0$, it is positive across the signs. Both sign classes have positive mass. The criterion applies in either case.

**Zero-set formulation.** Regard the zero set of each color as a symmetric zero-one kernel. In a hypothetical non-cut limit each such kernel has minimum degree at least $1/6$, is connected, and is not bipartite modulo null sets. A disconnection would give cross positivity of the original color, while bipartiteness would give internal positivity.

The same connectedness and nonbipartiteness are necessary for the support of the **average of the 120 complementary five-step products itself**, a stronger conclusion than for its superset. Indeed either obstruction forces every order to respect the same partition or reverse it by nonnegativity. The previous argument starts directly from that fact. Equivalently, in a non-cut example each of these five-step averages has operator norm strictly below one on mean-zero functions: it is a compact self-adjoint Markov operator, and any eigenfunction for +1 or −1 would force preservation of level sets or a sign reversal by equality in the Markov contraction inequality.
