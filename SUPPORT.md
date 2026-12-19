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
