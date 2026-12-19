# Exact certificates for two claims in the original note

## 1. Six-step walk traces

Use a probability space and symmetric kernels summing to one with each row integral $1/6$. For a six-letter word take its cycle integral, averaging over all permutations of the colors and the dihedral action on positions. The coordinates are **orbit means**. Orbit sums give the same dimension by diagonal rescaling. No corresponding claim is made for a vector retaining the original color labels.

[trace_rank.py](trace_rank.py) groups all $6^6$ words by first-occurrence relabeling, rotation and reversal, giving 37 coordinates. For each five-letter prefix u, form the row $r_u$ counting the six orbits of the words uc with multiplicities. For every profile z,

$$r_u z = 6^{-5}.$$

Indeed summing the last kernel gives the constant one, leaving a five-edge path whose integral follows by successive leaf integration. Dihedral averaging does not change a cycle integral, and relabeling commutes with the color sum. Subtract the first equation from all others to get homogeneous constraints. Exact rational elimination gives rank 24. Appending the unit row selecting the rainbow coordinate increases rank to 25. A cut coloring with three crossing colors has zero rainbow coordinate by parity. The two **linear span** dimensions are therefore at most 13 and 12.

To certify attainment, use six equal parts split into two triples. On each allowed block start with three weights 100 and perturb two colors oppositely by a signed two-by-two checkerboard and its transpose. Every row sum remains 300 per color. The verifier checks symmetry, nonnegativity, degrees and total weight. Divide weights by 300 to obtain kernels. For integer matrices with common row sum d on m parts the kernel entries are $mM_{ij}/(6d)$, so a raw product trace differs from the integral by the common multiplier $(6d)^6$. Scaling each witness row separately preserves rank. The script checks the path marginals in raw units and uses exact fractions throughout.

Fourteen such cut profiles have rank 12. The constant balanced profile increases rank to 13. Both bounds are attained. Thus, modulo universal homogeneous identities, **every linear functional vanishing on all cut profiles is a multiple of the rainbow coordinate**. This does not classify individual zero-rainbow kernels or rule out inequalities, nonlinear tests or rooted statistics.

## 2. A rational four-color certificate

Sample four independent vertices 0,1,2,3 and draw the six edge colors independently conditional on the vertices, using their kernel probabilities. All kernels have row integral $1/4$. Let R indicate a rainbow cycle 01230. The [integer verifier](four.py) establishes

$$168\,\mathbb E R \ge 9,$$

hence the probability is at least $3/56$. This is a lower bound. Attainment by a graphon is not claimed.

**Balance term.** Canonicalize colors in order of first appearance starting from zero. Let t be the canonical pattern on edges 01,02,12,03. For a pattern p in the weight table of the script, define

$$B_p=4[ t=p ]-m_p[ t_{1:3}=p_{1:3} ],$$

where the subscript denotes the first three entries and $m_p$ is one for a repeated last color or four minus the number of distinct prefix colors for a new one. Conditional on the sampled triangle, edge 03 is uniform by balance and independence of vertex 3. Thus $B=\sum b_p B_p$ has mean zero for the integer weights in the script.

**Square terms.** For each pair of distinct perfect matchings of the four colors take the difference of their membership indicators on a spoke pair. Evaluate the same function on (02,12) and (03,13), multiply, then sum over the three matching pairs to get F. For the matrices A and B in the script (call the second matrix D here), let $H_M$ be the product of their two spoke evaluations averaged over the six color permutations sending the color of 01 to zero. Conditional on vertices 0,1 and their edge color, the two spoke pairs are independent and identically distributed. Every such product therefore has nonnegative expectation, including for antisymmetric matrices.

**Finite inequality.** For each labeled coloring, the average over the 24 vertex permutations of

$$168R-9+3B-36F-16H_A-12H_D$$

is nonnegative. The script sums over permutations and multiplies by six to clear denominators. The only values are 0, 1728, 3456 with multiplicities 2368, 1152, 576. Vertex exchangeability and the preceding expectations give the claimed bound. This certificate was reconstructed independently. It uses more terms than the single square displayed in the original manuscript.
