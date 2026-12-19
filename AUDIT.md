# Audit of the original note

## Subsequent work

This audit assesses the original PDF. The [revision](REVISED.md) supplies a separate proof for global isolation in Section 3, reviewed independently. The [exact certificates](CERTIFICATES.md) resolve the missing four-color lower bound and symmetrized trace dimensions. The broad strategy exclusions in the PDF remain unsupported.

## Main implication

Conjecture 1.2 (GUC) is explicitly open in the manuscript. For its proposed use one also needs compactness of finite-color graphons in cut distance and continuity of fixed colored homomorphism densities. Here is the missing passage, assuming these standard results.

If SparseTriple fails, fix its offending integer k and take arbitrarily large counterexamples with every triple union having more than $n^3/k$ ordered triangles. Pass to a convergent subsequence of the associated step graphons, filling diagonal cells arbitrarily. Color degrees tend uniformly to $1/6$. The edge and two-edge star densities therefore give zero variance of each limiting degree. Repeated vertices cost $O(1/N)$ in the six-cycle density, where $N=6n+1$. The limit has zero rainbow density but every triple union has triangle density at least $1/(216k)$, contrary to GUC. This compactness step is informal. Reduction.lean proves the subsequent finite implication.

## Theorem 2.1 and odd cuts

Valid. Lean counts oriented internal edges and ordered triangles. The chosen neighborhood satisfies $N\cdot 2e_S(A)\le 6t_3(S)$. On any larger side of a cut the internal S-degree sum is at least $3n$. The original argument in 2.2 then needs a suitable edge and a general path count. A single three-part example cannot establish that count.

## Machine-checked replacement for Theorem 2.2

Completion.lean proves the result for arbitrary cuts with $n\ge10^{30}$ and at most $n^2/(2\cdot10^{30})$ misplaced undirected edges. It minimizes the number of internal S-edges. From an internal S-edge on the larger side it selects two distinct remaining spoke colors with large neighborhoods on the smaller side. After removing endpoints with too many missing complementary edges, a dense color yields many monochromatic three-step walks between some distinct endpoints. Counting repeated colors forces a rainbow path between those endpoints. Distinct endpoints, loop exclusion and distinct edge colors ensure the path is simple. The two spokes and the original edge close it. This discharges Completion in Reduction.lean without using GUC.

## Earlier hand calculation for Theorem 2.2

This is a paper proof. Walk.lean checks the algebraic inclusion-exclusion identity and final numerical comparison. The machine proof above uses different estimates and does not certify the sharper numerical constants below.

Take $\delta=10^{-12}$ and $n\ge 10^{12}$. Minimize the number $D\le\delta n^2$ of misplaced edges over cuts for the given triple S. Write $|B|=m=3n-s$ and $|A|=3n+1+s$ with $s\ge0$. Degree subtraction gives
$2D\ge2e_S(A)\ge3n(1+2s)$, so $s\le\delta n/3$.

For $u\in A$, moving u cannot improve the cut. At least $3n$ incident edges are correctly placed, giving $2d_S(u,B)+s\ge3n$. Some internal S-edge uv has $d_S(v,A)\le n/2$. Otherwise one nonisolated vertex has more than $n/2$ internal S-neighbors and each has internal degree greater than $n/2$, forcing $2D>n^2/4$. Exclude the color of uv. At u one remaining S-color has at least $(m/2-n)/2\ge n/5$ neighbors in B. At v the other has at least $n/2$. Call the two sets X,Y.

On B let $M_i$ be the three complementary adjacency matrices and $T=\sum M_i$. The all-ones matrix J includes loops. At most $m+2D$ entries of T are missing. Each $M_i$ has row and column sums at most n. Count length-three walks from X to Y, and write $[P]$ for the sum of matrix P over $X\times Y$. With R the rainbow count, inclusion-exclusion gives

$$R=[T^3]-\sum_i[M_i^2T+M_iTM_i+TM_i^2]+2\sum_i[M_i^3].$$

Each of the nine subtracted terms is at most $n^2|X||Y|$ by replacing T by J. Each missing ordered edge destroys at most $3m^2$ walks. Thus, putting $B_0=9n^2|X||Y|$,

$$B_0-[T^3]\le(9n^2-m^2)m^2+3(m+2D)m^2\le153\delta n^4.$$

Some i has at least $(|X||Y|-m-2D)/3\ge n^2/100$ edges between separate copies of X and Y. Repeatedly delete vertices of degree below $n/1200$. At most $6n$ vertices are deleted, leaving at least $n^2/200$ edges. Each surviving middle edge gives at least $(n/1200)^2$ walks X–Y–X–Y by extending at both ends. Hence $\sum_i[M_i^3]\ge n^4/288000000$. At most $6m^3\le162\delta n^4$ ordered quadruples repeat a vertex. The rainbow count exceeds this, and the resulting simple path closes through u and v. No prescribed order of the complementary colors is required.

## Further findings

* **3.1.** Fix the six roles of the colors. The four outer vertices are distinct by the four spoke colors. Two distinct centers would produce a simple rainbow six-cycle. Forgetting the center is injective, giving $N^4$ per assignment and at most $36N^4$ overall. For graphons integrate the squared spoke kernel over outer vertices weighted by the two base edges. Dropping four factors bounded by one bounds the integral by a rainbow cycle density, so the weighted first moment also vanishes.
* **3.2.** The identity follows by expansion with the support statements interpreted almost everywhere via Fubini. Pointwise positivity at one tuple alone need not imply positive integral.
* **3.3.** Equality excludes two distinct non-c colors where both residual masses are positive. It does not by itself identify their weights or establish transitivity of c-support. The quotient and its claimed elimination need additional proof. The paper later treats the five-color assertion as conjectural.
* **4.1.** The Markov bound applies separately to each fixed omitted color. The omitted color varies with the pair. An elementary repair uses $Q\le3/4$ and its mean $3/4$, forcing equality almost everywhere. The centered rows $(W_i(x,\cdot)-1/4)_i$ are then orthogonal for almost every pair. Integrating over every measurable square shows the integral of the centered row on each set has zero squared norm. Thus all kernels equal $1/4$ almost everywhere, a contradiction. The claimed sharp rational SDP bound still lacks a checkable dual certificate.
* **5.1.** Remove the ceiling and use almost-everywhere quantifiers. On six equal atoms colored by addition modulo six, from a fixed atom the empty path and any single color each reach mass $1/6$. The displayed ceiling gives 1.
* **5.2–5.3.** The independent script fixes the first row by color relabeling, enumerates symmetric Latin squares, and counts closed walks with the first color fixed. Repeated parts are allowed. It recovers 13 orbits of 1024 families and the table below. This restricted model cannot certify GUC for general graphons.
* **Sections 5–6.** The SVD span, numerical minima and broad impossibility claims lack reproducible certificates in the supplied material. A constant balanced graphon already has zero centered kernels, so a nonzero fixed centered Gram matrix would need extra assumptions. Two paths of two edges each cannot cover all six edges of a four-clique. A memory estimate does not imply a mathematical obstruction.

| Directed rainbow count | Normalized models | Bowtie present | Rooted loop plus complementary five-walk |
|---:|---:|---|---|
| 0 | 120 | no | no |
| 32 | 60 | no | yes |
| 72 | 180 | yes | yes |
| 104 | 90 | yes | yes |
| 120 | 6 | no | yes |
