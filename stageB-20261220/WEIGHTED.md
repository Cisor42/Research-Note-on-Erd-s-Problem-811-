# Rigidity of the minimum symmetrized energy

**Computer-assisted theorem.** Every balanced six-colour graphon with
zero rainbow six-cycle density and E = 1 has an exact parity cut up to
null sets. In particular, the minimum E among zero-rainbow graphons
is 1, attained by the uniform two-block example. We do not assert that
every colouring respecting a cut has E = 1.

Use the normalizations of GAPSEVEN.md. By ROOTED.md only the regular
branch remains. Fix a typical root x with its diagonal family F of
degrees 555555. Relabel to representative 0. No assumption about the
labelling of any other root is needed. Begin with the 125178 surviving
states of ROOTED.md and its existing necessary partner tests.

## A two-level convex hull

Fix a realized state (a,X,B), and a typical y giving it. For s,t
ranging independently over the six colours set

    R_st = 6 integral W_s(x,z) W_t(y,z) dz,
    D_st = 6 integral W_s(x,z) W_t(y,z) M_xz dz.

Here D_st is a symmetric six by six matrix. For each s,t let U_st
be the union of all Z from remaining partner states (s,Z,C) passing
the tests of rooted.c with colour t on yz. Mode 2 computes exactly
these upper masks. The pool used for partners includes every member
of each surviving orbit. All positive occurrences at almost every z
are covered by the induction in ROOTED.md. Consequently

* R is doubly stochastic by balance and the sum of colours.
* D_st has support contained in U_st and all row and column sums R_st.
  If R_st is positive then U_st contains a permutation. If R_st is
  zero then D_st is zero.
* The sum of D_st over s,t is the all-ones matrix because every M_xz
  entry integrates in z to 1/6.

Choose an outer permutation p in a doubly stochastic decomposition of
R. Conditional on p, for each s choose an inner permutation q_s in
a decomposition of D_st / R_st for t=p(s). Only positive R_st are
used. These choices can be taken independent given p. For each s,i
record one directed entry i to k=q_s(i) in cell (s,p(s)). The expected
count of i to k in cell (s,t) is exactly D_st(i,k).

For the 36 entries count the following 61 coordinates.

1. Count the unordered pair ik including loops (21 coordinates).
2. Count the triple sik if distinct (20 coordinates).
3. Count the triple tik if distinct (20 coordinates).

The expected vector has entries 1 on loops and 2 on nonloops in
the first group. The second and third groups are twice the indicator
vectors of F and B, respectively. Indeed, for a triple L and each
s in L write i,k for the remaining letters. The second expectation is

    sum over s in L and all t of (D_st(i,k) + D_st(k,i))
    = sum over s in L of integral T_s(x,z) 2 M_xz(i,k) dz
    = H_L(x,x).

The last equality uses the factor 1/12 in M and all six orders.
For the third group single out t instead and replace T_s(x,z) by
T_t(y,z), giving H_L(x,y) by symmetry. The diagonal version is the
row inner product of CLASS3.md. All equalities use common typical
sections of finitely many integrals. They require neither a point
atom nor a measurable selection of decompositions over all y.

## Exact separation

For any integer weight vector w, score an entry by adding its pair
weight and the applicable triple weights. For each nonempty cell
minimize the sum over six entries of an inner permutation supported
on U_st. Take the minimum sum of these cell costs over outer
permutations using only nonempty cells. This is the exact minimum
for the relaxed choices, by independence of the six inner choices.
If no such outer permutation exists, R is impossible. Otherwise the
minimum cannot exceed the score of the expected vector. A strict
reverse inequality deletes the state, and by relabelling, its orbit.

| Incoming orbits | No outer permutation | Strict separation | Least strict gap | Remaining states |
| ---: | ---: | ---: | ---: | ---: |
| 2164 | 19 | 2020 | 1 | 6228 |
| 125 | 101 | 16 | 1 | 192 |
| 8 | 8 | 0 | n/a | 0 |

The final eight representatives all lack row s=5. Since a typical
root must have some realized state, the regular branch is impossible.
Together with ROOTED.md this proves the theorem. The energy identity
below gives minimality. On two equal blocks assign 1/3 to each of
three internal or three crossing colours as appropriate. Every H is
two on the side relation of its parity and zero elsewhere. A rainbow
cycle would have three crossings, which is impossible.

## Stability and finite graphs

Put Delta = E - 1 + 6^6 rho, with rho the mean unscaled rainbow
density. By GAPSEVEN.md twice Delta is the mean squared L2 defect
of the ten complementary sums from 2. In particular it is nonnegative.

For every d>0 there exists c(d)>0 such that if every parity assignment
has error D at least d, then

    rho + Delta >= c(d).

Indeed a sequence contradicting this has a balanced graphon limit by
the nested partition construction of CLASS3.md. Both rho and E are
continuous there since their density expansions use simple coloured
cycles and constants. The limit has rho=0 and E=1, hence a cut.
To transfer the cut, the sum of its three crossing kernels is the
indicator of opposite sides almost everywhere. This sum is an L1 limit
of level step functions. By passing to a subsequence with summable
errors and using Fubini, one fixed row of these step functions converges
in L1 to an indicator of one side. Thresholding at 1/2 approximates
this side in measure by a union of cells at a fixed finite level.
Changing sides on measure e increases D by at most 2e. Choose e<d/4.
The error of that fixed cell assignment transfers by convergence of
rectangle integrals, contradicting the original lower bound d.

Take d=10^(-8). By NEAR.md zero-rainbow graphons without a cut
satisfy E >= 1+c(d). For sufficiently large balanced finite complete
graphs with no injective rainbow cycle, use the loop-filled convention
of NEAR.md. They also have D at least d. With N vertices, rho <= 15/N
by a union bound on collisions, hence

    E >= 1 + c(d) - (1+6^6) 15/N >= 1 + c(d)/2

for all sufficiently large N. No effective c(d) is claimed here.
This leaves higher energies open and does not prove OneThreshold.

## Reproduction and proof boundary

From stageB-20261220 with Lean 4.36 Windows bin on PATH run

    clang -O3 -fno-builtin -shared -nostdlib -fuse-ld=lld rooted.c -o "$env:TEMP\rooted.dll" '-Wl,--entry,entry'
    python -B rooted.py "$env:TEMP\rooted.dll"
    python -B weighted.py "$env:TEMP\rooted.dll"

The first transcript is rooted.txt. The second recomputes the regular
pool, checks each round against weighted.txt and compares the final
row masks with Weighted811.lean. The file stores a deletion count
followed by rows a X j and 61 signed weights, repeated for three rounds.
The integer verifier enumerates permutations with Python integers.
It needs only rooted.c, which computes the support tests with unsigned
masks. The search code is optional. To regenerate in a separate copy
without weighted.txt, compile weighted.c instead of rooted.c and add
--emit to the weighted.py command. Search iteratively adds the difference
between a minimizing vector and the target to the weights. Its success
is never used without verification.

Run lake build from the repository root. Weighted811.separate proves
the two-level separation implication for normalized monotone averages
(use real expectations, integer scores embedded into the reals and
low = target+1). Weighted811.emptyRow checks the eight stored masks.
The earlier rooted logic is in Rooted811.lean. The exhaustive computations,
their translation from graphon integrals, doubly stochastic decomposition
and the compactness and stability arguments are outside Lean.
