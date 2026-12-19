# Rainbow six-cycles in balanced colorings

Research revision · 20 December 2026 · Erdős problem 811, six-cycle case

## Abstract

A counterexample on $6n+1$ vertices with $n\ge10^{31}$ must have more than $10^{-30}n^3$ ordered triangles in every three-color union. We give local restrictions on possible limits and a paper argument excluding a globally isolated color. The existence of a sparse triple remains open. Lean 4 verifies the finite reduction. The graphon arguments are paper proofs and the small-model classification is an exact Python computation.

## 1. Finite reduction

Each vertex of a complete graph on $N=6n+1$ vertices has exactly $n$ neighbors in each of six colors. A rainbow six-cycle has six distinct colors and vertices. For a triple S of colors write G for their union and $t_S$ for its ordered triangle count. Internal edge counts below are directed.

**Theorem 1.** If $n\ge10^{30}$ and a cut has at most $10^{-30}n^2$ internal G-edges in total, a rainbow six-cycle exists.

Here is a guide to [the checked proof](Completion.lean). Minimize the internal count. Write B for the smaller part and A for the larger. Subtracting degree sums shows that A has an internal edge and $0\le 3n-|B|\le10^{-25}n$. Moving one vertex shows that every vertex has at least $3n/2$ crossing G-neighbors. Some internal edge uv in A has one endpoint v of internal degree at most $n/2$. Otherwise the neighbors of a nonisolated vertex alone contribute more than $n^2/4$ internal incidences.

Reserve the color of uv. Of the other two S-colors, one occurs at least $n/4$ times from u into B. The remaining color occurs at least $n/2$ times from v into B. Denote the endpoint sets by X and Y. In B let T consist of edges of colors outside S. Including the diagonal, at most $10^{-24}n^2$ ordered T-edges are missing. Discard from X and Y vertices missing more than $10^{-19}n$ T-neighbors. Both sets still have size at least $n/5$.

Some color in T has at least $n^2/1000$ edges between copies of X and Y. Count alternating monochromatic three-step walks by their middle edge. Edges incident with a row or column of degree below $n/20000$ number at most $6n^2/20000$. Each remaining edge gives at least $(n/20000)^2$ walks. At most $(3n)^3$ have coincident endpoints. Averaging over at most $9n^2$ pairs leaves distinct $x\in X,y\in Y$ with at least $10^{-16}n^2$ monochromatic walks.

Put $m=|B|$. If no rainbow T-path joins these endpoints in three steps, count all $m^2$ intermediate pairs. Missing edges account for at most $2m10^{-19}n+10^{-24}n^2$. Each of the three possible equal-color pairs costs at most $mn$ by the degree bound. A monochromatic walk is counted three times. Thus

$$m^2+2\cdot10^{-16}n^2\le 2m10^{-19}n+10^{-24}n^2+3mn,$$

contradicting $3n-m\le10^{-25}n$. A rainbow three-step walk with distinct endpoints is simple, since an immediate reversal repeats a color. Close it via v and u.

**Corollary 2.** In a counterexample with $n\ge10^{31}$ one has $10^{30}t_S>n^3$ for every S.

Choose a vertex whose G-neighborhood has at most $t_S/N$ internal incidences by averaging. It has size $3n$, so the other side has exactly $3n$ more internal incidences by degree subtraction. If $10^{30}t_S\le n^3$, the sum satisfies Theorem 1.

## 2. Balanced kernels and local identities

On a standard probability space take symmetric nonnegative kernels $W_i$ summing to one, each with row integral $1/6$. All identities and supports below are understood almost everywhere. A word denotes the product of its kernels by integral composition. Assume that every rainbow six-cycle integral vanishes.

**Bowties.** Fix the colors of two complementary rainbow triangles sharing a center. In a finite counterexample the four outer vertices determine at most one center. Their spoke colors distinguish the outer vertices, and two distinct centers give a simple rainbow cycle by traversing one base edge on each half. Thus at most $N^4$ configurations occur per assignment ([Lean](Bowtie.lean)). For kernels integrate the four spoke factors over the center to obtain F. Weight $F^2$ by the two base kernels and integrate over the outer vertices. Dropping four factors bounded by one gives a rainbow cycle density as upper bound. The weighted first moment therefore vanishes too. At almost every center the active triples contain no complementary pair.

**Links.** Call a triple active at x when the rooted rainbow triangle integral summed over orders is positive. On a c-edge xy use the common active triples at x and y containing c to define a link on the other five colors. Almost every pair of spoke colors a,b outside c, when distinct, must form a link edge. Indeed integrating the forbidden product over the inactive roots gives zero by Tonelli, and there are finitely many triples. With $K_{ab}=W_aW_b$ denoting composition,

$$\sum_{a\ne c}K_{aa}(x,y)+\sum_{\{a,b\}\in L_c(x,y)}(K_{ab}+K_{ba})(x,y)=2/3+K_{cc}(x,y).$$

This is the integral of $(1-W_c(x,z))(1-W_c(y,z))$. [Local.lean](Local.lean) checks the finite inclusion-exclusion step under the support hypothesis.

**Reachability.** For nonempty S let $R_S(x)$ be the positivity set of the sum of word kernels using S exactly once. For $k=|S|\ge2$,

$$k\,\mu(R_S(x))\ge\sum_{c\in S}\mu(R_{S\setminus\{c\}}(x)).$$

For each c the predecessor set sends its measure divided by six in c-mass into the target set by positivity and Tonelli. Each target receives at most $k/6$ in total. For singletons use $\mu(R_{\{c\}})\ge1/6$ directly. This removes the original ceiling and improves the denominator from six to k. [Local.lean](Local.lean) verifies the discrete capacity inequality. Addition modulo six on six equal atoms disproves the original ceiling already for a singleton.

## 3. Excluding a globally isolated color

Suppose a fixed c occurs in no positive-density rainbow triangle. For almost every triple, a c-edge and an a-edge with $a\ne c$ force the third support to lie in $\{a,c\}$. This follows by integrating all forbidden products. We use the standard component decomposition of a symmetric nonnegative kernel into countably many connected positive-measure blocks and a zero part. Connected means there is no measurable cut into two positive pieces with zero cross integral. For a direct construction, take a countable dense family of zero-cut sets in the measure metric (the measure algebra is separable). Partition by their membership patterns. Almost every positive edge has equal patterns at its ends, so only positive-mass fibers carry edges by Fubini. Each such fiber is connected since any split would extend to a zero-cut set distinguishable in measure from every family member.

Assume first that the c-kernel is connected. Call U a module if almost every outside point has c-kernel on U identically zero or identically one. A proper module of positive measure has mass at most $1/6$, by connectivity and the row integral. Two modules overlapping in positive measure have a module as union, since outside values agree on the overlap.

Fix $a\ne c$ and a typical point z. Let X consist of points u for which zu has zero c-weight and some weight outside $\{a,c\}$. Its measure is at most $5/6$. Each positive connected component U of $W_a$ restricted to X is a module. To see this, consider an external w and an a-edge uv in U with vw supporting c. Then uw supports only a or c. If uw supported a, the edge zw could not support c by the outside color on zu. Also the outside color on zv together with c on vw forces zw to support only that color or c. Thus w belongs to X, and an a-edge from U to w contradicts the zero cross integral for almost every such pair. Consequently uw is pure c. Reversing u and v gives the same implication. For almost every external w, the subset of U seeing w in c has no a-edge to its complement. Connectivity makes it null or full, and in the latter case purity follows because almost every vertex in U has positive internal a-degree.

For almost every a-edge uv, a set of z of measure at least $1/3$ sees both endpoints with positive weight outside $\{a,c\}$ by the union bound on the four excluded color masses. Neither zu nor zv can then support c. Hence both endpoints lie in X. First sample countably many independent z. For a typical a-edge, the probability that no sampled set $X_z$ contains both endpoints after k draws is at most $(2/3)^k$. Fubini applied to this measurable membership test gives a fixed sequence covering almost every a-edge. Only now decompose the countably many restrictions. In each restriction almost every a-edge lies inside one component, so no joint measurability of the choice of components is needed. Repeat for all five a. This yields countably many modules of mass at most $1/6$ covering almost every non-c edge internally.

Merge modules along chains of positive overlap. Every finite connected union has mass at most $1/6$ by induction, since adjoining one module gives mass at most $1/3$ before applying the proper-module bound. Exhaust each chain component by increasing finite connected unions. The resulting sets are pairwise disjoint modulo null sets and of mass at most $1/6$. This contradicts the non-c row mass $5/6$.

Thus c is disconnected. Each positive component has mass at least $1/6$, with no zero part by balance. Almost every external point sees the component in one pure non-c color: across a c-edge the two external supports must be the same singleton, and connectivity propagates this. The component therefore has mass at most $1/6$. There are six equal components, internally pure c, with each pair monochromatic by symmetry and Fubini. Between them each of the five remaining colors forms a perfect matching.

Any two matchings form a six-cycle. The remaining edges are two triangles and three diameters, and each matching must leave each odd triangle at least once. With just three diameters among the three matchings, each uses exactly one, determining its other edges. This gives uniqueness up to relabeling. In the model on infinity and the residues modulo five, color $\{\infty,i\}$ by i and ij by $(i+j)/2$. The cycle through residues in cyclic order is rainbow. Inserting a c-step within its starting part gives positive rainbow six-cycle density, a contradiction. This argument requires a **globally** absent color. A color absent only at individual roots is insufficient.

## 4. A four-color comparison

For balanced four-color kernels suppose rainbow four-cycle density vanishes. For almost every x,y the unordered distinct color pairs of positive two-step mass form an intersecting family, since disjoint pairs would give a rainbow cycle. It is contained in a star or in a triangle. Let Q be their total mass, counting both orders. A star gives $Q\le1/2$ by the central color's two marginals. In the triangle case the omitted color occurs only paired with itself, giving $Q\le3/4$. The mean is $1-4(1/4)^2=3/4$, so equality holds almost everywhere.

The centered rows $(W_i(x,\cdot)-1/4)_i$ therefore have zero inner product for almost every pair. Integrating over any measurable square gives zero squared norm for the row integral over that set. Integrating each coordinate over arbitrary rectangles now gives $W_i=1/4$ almost everywhere, contradicting zero rainbow density. This proves positivity. A separate [exact certificate](CERTIFICATES.md) gives the quantitative bound $3/56$ by adding two antisymmetric square terms and checking all 4096 labeled colorings.

## 5. Exact finite checks and scope

Run [enumerate811.py](enumerate811.py) with ordinary Python and assertions enabled. Choosing one of each of ten complementary pairs gives 1024 maximal families. Applying every color permutation partitions them into 13 orbits of sizes 6, 6, 12, 20, 20, 60, 60, 90, 90, 120, 180, 180, 180.

In a deterministic six-part equal-weight model each row is a permutation. Relabel colors uniquely to fix row zero. One generator fills the upper triangle in all ways respecting unused row colors. The other covers the array with six disjoint symmetric permutation matrices, enumerating all involutions with the prescribed value at zero. The two sets agree exactly. Following color permutations beginning with zero from each part counts directed closed walks, allowing repeated parts.

| Walk count | Models | Complementary bowtie | Loop and complementary five-walk |
|---:|---:|---|---|
| 0 | 120 | no | no |
| 32 | 60 | no | yes |
| 72 | 180 | yes | yes |
| 104 | 90 | yes | yes |
| 120 | 6 | no | yes |

Exactly the 120 zero-count models admit a triple whose edges are precisely the crossing edges of a cut. Under the normalization, part i lies opposite part zero exactly when i is in that triple, justifying the cut test. These counts do not cover arbitrary kernels. The [trace certificate](CERTIFICATES.md) establishes linear span dimensions 13 and 12 in the 37 symmetrized coordinates, with the rainbow coordinate accounting for the codimension. Numerical minima and hardware limits remain outside the theorem claims.

## 6. Remaining implication

By compactness of finite-color graphons and continuity of fixed colored densities, arbitrarily large counterexamples would have a limit. Filling the diagonal cells arbitrarily changes fixed densities by a vanishing amount. Edge and two-edge star densities give zero variance of every limiting color degree. The rainbow cycle integral vanishes since repeated vertices cost $O(1/N)$. By Corollary 2 every triple union in this limit has triangle density at least $10^{-30}/216$. Thus it suffices to force one triple strictly below that threshold. The stronger zero-density conjecture remains open. Compactness here is an external mathematical input. The finite Lean reduction needs no graphon machinery.

For the source question and publication context see the [project bibliography](README.md). For the original proof gaps see [the audit](AUDIT.md).

## 7. A fixed-threshold target and a signed formulation

[Threshold.lean](Threshold.lean) checks that for all sufficiently large finite counterexamples it suffices to produce one S with $10^{30}t_S\le n^3$. This only changes the required precision. It does not prove such an S exists.

For a limiting kernel put $D_S=2W_S-1$, where $W_S$ is the sum on S. Every row of $D_S$ has mean zero. Expanding the triangle integral, all terms with one or two D factors vanish. Thus

$$8t(K_3,W_S)=1+\int D_S(x,y)D_S(y,z)D_S(z,x)\,d\mu^3.$$

The complement reverses the sign. Writing $q_S$ for the cubic integral, the smaller triangle density in a complementary pair is $(1-|q_S|)/8$. It suffices to prove $\max_S |q_S|>1-10^{-30}/27$ under rainbow-cycle exclusion. This is still a near-extremal requirement.

There is an exact simultaneous constraint. Average over all twenty triples. For any two colors the mean product of their signs is 1 if identical and $-1/5$ otherwise. Consequently

$$\mathbb E_S\|D_S\|_2^2=\frac{6\sum_i\|W_i\|_2^2-1}{5}.$$

By Cauchy–Schwarz, $|q_S|\le\|D_S\|_2^3$. This last estimate alone gives an upper bound, while the aim requires a lower bound for some triple. A possible next step is to exploit the pointwise vanishing of products of complementary rainbow three-step kernels. Their integral is a sum of rainbow cycle densities, so the products vanish almost everywhere. No deduction of the required lower bound is known here.

## 8. Correction to the Class 3 description

For the 186 normalized models with no rooted complementary bowtie, write F(x) for the rainbow triples at x and U for the union over all roots. The extended enumeration gives the following results. Distances count complementary swaps from U to a nearest parity family, minimizing over all twenty choices of crossing colors.

| Models | Directed count | Each root | Intersection | Union | Swaps | Links of degree-four colors in U |
|---:|---:|---:|---:|---:|---:|---|
| 120 | 0 | 8 | 4 | 10 | 0 | three copies of $K_2\sqcup K_3$ |
| 60 | 32 | 8 | 4 | 10 | 2 | three copies of $P_5$ |
| 6 | 120 | 10 | 10 | 10 | 4 | none |

The Class 3 links here are paths on five vertices, with four edges. The original claim of one swap fails even up to relabeling. A four-edge link on five vertices with degrees 1,1,2,2,2 is either a path or a disjoint edge and triangle. Connectivity distinguishes the cases. The 60 models have rainbow cycles, so this table cannot exclude general kernels with the same family. A global ten-set must not be assigned at every root without proof.
