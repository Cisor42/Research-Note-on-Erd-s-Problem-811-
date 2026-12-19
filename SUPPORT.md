# Stage B. Support classification on at most eight equal blocks

**Computer-assisted proposition.** For any symmetric balanced six-color graphon constant on each pair of n equal blocks, $1\le n\le8$, zero rainbow six-cycle density implies a 3+3 cut respecting the blocks. Color weights may be arbitrary nonnegative reals. In particular there are no such zero-density models for odd n. Conversely any such cut excludes a rainbow six-cycle by parity.

## Encoding and justification

One block is immediate since all colors have weight one sixth. For the remaining sizes, [support.py](support.py) generates necessary conditions for a non-cut counterexample. We intentionally discard the weights. Unsatisfiability of the relaxation excludes the original models.

1. An edge variable records strict positivity of one color on an unordered pair of blocks, including loops. Every pair has at least one color. At each source block the union of neighbors of any k colors has at least $\lceil nk/6\rceil$ elements by degree and the unit weight capacity of each target. The clauses forbid every larger set of holes.
2. At block zero, if $n\le6$, any t target blocks see at least $\lceil 6t/n\rceil\ge t$ colors, since each color has total row weight $n/6$. Hall gives distinct representatives, normalized by renaming colors. If $n>6$, any k colors reach at least k+1 blocks before removing block zero. Hall after removal gives distinct nonzero targets, normalized by renaming blocks. These are the only symmetry choices.
3. Two-step variables are forced by actual consecutive edges with distinct colors. A first edge followed by such a pair forces a three-step variable for that color triple. Reversal preserves the color set. At any fixed endpoints two complementary triples cannot both occur. Concatenating the walks in opposite directions gives positive rainbow cycle integral, even with repeated block labels. Only forward implications are needed.
4. For a non-cut model, every three-color choice and balanced partition must have a positive violating edge. A cut needs equal sides by the degree condition. Enumerate one side not containing block zero. Candidates already contradicted by a forced root edge require no clause. Odd n cannot have a balanced block partition.

## Reproduction

Run the following with Python 3 and CaDiCaL 2.1.2 on PATH. The solver generates a text LRAT derivation in temporary storage. The Python checker starts with the in-memory clauses and accepts only reverse unit propagation additions with explicit positive hints. It assumes the negation of the proposed clause, requires a forced unit or conflict at each referenced step, and accepts the clause only after conflict. Deletions are ignored since retaining consequences is sound. The run succeeds only upon deriving the empty clause. A timeout is inconclusive. The derivations are regenerated locally rather than stored in Git.

```sh
python support.py 2
python support.py 3
python support.py 4
python support.py 5
python support.py 6
python support.py 7
python support.py 8
```

| Blocks | Variables | Clauses | Checked empty-clause ID in this run |
|---:|---:|---:|---:|
| 2 | 123 | 752 | 920 |
| 3 | 246 | 2133 | 2543 |
| 4 | 410 | 4782 | 5926 |
| 5 | 615 | 9260 | 11173 |
| 6 | 861 | 16354 | 93125 |
| 7 | 1148 | 29980 | 49606 |
| 8 | 1476 | 47202 | 816614 |

Clause IDs may vary with solver behavior. This proof has no uniform approximation or removal bound. Averaging a general graphon onto a partition may create new paths, so an application to arbitrary limits requires a separate argument.

## Unequal positive masses

The same conclusion holds for arbitrary positive masses on up to seven blocks, combining the equal-block result with [unequal.py](unequal.py). Its encoding for masses that are not all equal uses the following extra arguments.

* Sort masses in nonincreasing order. Each proper initial segment of k blocks has mass strictly greater than k/n. In any row it must see at least floor(6k/n)+1 distinct colors, since each color carries mass 1/6. Order colors by their first occurrence in row zero, breaking ties arbitrarily. No matching normalization is used here.
* For a nonempty proper target set U use the Boolean variable gt(U,k) for mass strictly above k/6. It cannot hold simultaneously with gt(complement,6-k). It implies all lower thresholds, and persists upon replacing one member by a heavier block. If the mass is at least k/6, adding one block gives strict inequality because masses are positive.
* For each source and k-element palette S, z records that U sees only S. This forces mass(U) at most k/6. At equality all S-mass is consumed inside U, so its complement sees only the complementary palette. This gives the paired rectangle clause. All these predicates are necessary consequences of any real solution. The encoding need not characterize all realizable mass vectors.
* Test every nontrivial bipartition up to reversal, since equal masses of the two sides need not mean equal cardinalities.

Use the same commands with unequal.py replacing support.py. The independent positive-hint checker validated the following runs.

| Blocks | Variables | Clauses | Empty-clause ID |
|---:|---:|---:|---:|
| 2 | 381 | 2167 | 2287 |
| 3 | 1392 | 10356 | 11077 |
| 4 | 3952 | 35678 | 38998 |
| 5 | 10065 | 106230 | 114743 |
| 6 | 24235 | 292070 | 313028 |
| 7 | 56462 | 764645 | 1615221 |

## Quantitative corollary for finite counterexamples

Let $N=6n+1$ with $n\ge10^{57}$. Represent a balanced finite counterexample by its equal-vertex step kernels W, assigning all diagonal cells weight $1/6$ per color. **No six-tuple U of symmetric nonnegative kernels summing to one and constant on a common partition into at most eight equal blocks can satisfy**

$$\max_c\|W_c-U_c\|_{\square}\le10^{-56}.$$

Here the norm is the supremum of absolute integrals on measurable rectangles, with a common alignment for all colors. U need not be exactly balanced.

Proof. Put $m\le8$ for the number of blocks and $\eta=10^{-56}$. Integrating over a block times the whole space shows that the sum of each U-color row in matrix units differs from $m/6$ by at most $m^2\eta$. For each ordered rainbow coloring of the cycle, its density in W is at most $15/N$ by vertex collisions. Its density in U is at most $15/N+6\eta$ by telescoping the six edges. For a replaced edge, fixing the other vertices gives two factors bounded in [0,1], one at each end, to which the rectangle bound applies by layer cake.

Mark entries of size at least $10^{-3}$ as heavy. Every cell has a marked color. For k colors in one row, if their marked union had fewer than $\lceil mk/6\rceil$ target blocks, its integer size would be at most $mk/6-1/6$. The unmarked entries contribute at most $6m/1000$ and the row error is at most $6m^2\eta$, jointly less than $1/6$. This is impossible. For $m\le6$ the matching normalization is also valid: if t targets see at most t−1 heavy colors then $t\le (t-1)m/6+6m/1000+6m^2\eta<t$. For $m>6$ use the original matching argument.

No closed rainbow walk can consist of five heavy edges and a sixth of weight at least $10^{-34}$, since its density contribution is at least $10^{-49}/8^6>15/N+6\eta$. For $m=1$ this is already impossible by the row bounds. For larger m the checked equal-block formulas now force a parity cut of the heavy support. In particular m is even.

This cut is unique up to reversal. If two crossing triples are identical then all block labels relative to block zero are fixed by any heavy color on their edges to zero. Complementary triples are impossible by a loop. Otherwise the two binary labels have four possible shifts. The groups of colors for these shifts have sizes 1,1,2,2 in some order. From any occupied label every label must occur, by the marked union bounds. For each fixed shift with k colors, the mass of every target label is at least $k/6$ by varying the source label. A shift with two colors would require four labels each of mass at least one third, an impossibility.

Add any one entry of weight at least $10^{-34}$ to the marked support. It still satisfies all coverage and matching conditions. A rainbow walk could use that added color only once, so the preceding density bound still excludes it. The checked formulas force a cut, which must agree with the unique heavy cut. Thus on the two internal squares the three crossing colors have total U-weight at most $3\cdot10^{-34}$ pointwise. In W the integral over these squares is at most $3\cdot10^{-34}+6\eta$. Assign each original vertex independently to a side with probabilities given by the fractions of its cell on the two sides. The expected number of directed internal crossing-color edges is at most $N^2(3\cdot10^{-34}+6\eta)<10^{-30}n^2$, dropping diagonal terms. Some actual cut satisfies the bound, contradicting [the finite completion theorem](Completion.lean).

The proof only invokes the eight bounded-size support checks. It does not show that arbitrary counterexamples admit such a partition.
