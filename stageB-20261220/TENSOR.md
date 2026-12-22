# Four necessary configurations at arbitrary energy

Use the hypotheses and notation of ROOTED.md except for E=1. Assume
balance and zero rainbow six-cycle density. At a pair x,y let F consist
of the unordered distinct triples with H_ijk(x,y)>0. Write H for the
average over the six orders of products of T_i=6 W_i, also for repeated
letters. Use the continuous row version for the diagonal.

**Theorem.** For almost every x,y, and separately at x,x for almost
every x, F contains a relabelling of at least one of the following:

| Name | Required triples | Pairs missed by these triples |
| --- | --- | --- |
| A | 024 035 125 134 | 01 23 45 |
| B | 015 024 034 123 124 134 | 25 35 45 |
| C | 014 015 023 025 034 123 124 | 35 45 |
| D | 012 013 014 023 024 034 123 124 134 234 | 05 15 25 35 45 |

These are minimal configurations for the constraints below. They may
overlap in larger supports. In particular F has at least four members.
Its missed pairs form a matching or a star, allowing the empty graph.
If a colour is absent then F contains every triple on the other five
colours and nothing else. In that case D is forced, since each extra
triple would be complementary to one already present. This last
conclusion allows a different absent colour at different roots.

## Constraints and the diagonal

Put h=H/6. The array is nonnegative, symmetric in three indices, and

    sum_k h_ijk = 1   for every pair i,j, including i=j.

Indeed sum T_k=6J and every T preserves constants. For each complementary
pair of distinct triples at most one is active by the zero rainbow
integral. These finite identities extend to the diagonal by continuity
on the strong L2 row support as in CLASS3.md. Neither equality in the
energy bound nor positivity of one member of each pair is needed.

We need one strict condition. There is a colour a such that h_iia>0
for every i, including a. At a typical pair take any positive edge
colour a. This follows from positivity of the order T_i squared times
T_a, proved in CLASS3.md.

For a diagonal proof define K_i(x,z)=(T_i T_i)(x,z). For typical x the
set of z for which all K_i(x,z)>0 has positive measure. Indeed the
inner products of the rows are continuous and at the profile of x
each squared norm is at least one. Every neighbourhood of this profile
has positive mass. Since the colours sum to one there is some common
a with positive integral of W_a(z,x) on that set. Thus every order
T_i T_i T_a has positive diagonal value at x. This argument does not
require observing a loop colour at an individual point.

## Necessity in the finite array problem

Let L sum h over unordered distinct triples, M sum the six h_iii and
R sum the 30 h_iij with i different from j. Summing the 15 off-diagonal
and six diagonal pair equations separately gives

    15 = 3L + R,      6 = M + R,      3L = 9 + M > 9.

A multiset of six pairs covering each allowed distinct triple at
least twice therefore rules out a family. In fact 2L <= 6 by the six
pair equations and nonnegativity. Here are the seven maximal excluded
families up to permutation, with cover multisets in the last column.

| Index | Allowed distinct triples | Pairs |
| --- | --- | --- |
| 0 | 014 015 024 025 034 045 124 145 | 04 04 05 05 14 14 |
| 1 | 014 023 024 025 034 035 123 234 | 04 04 05 05 23 23 |
| 2 | 014 023 045 125 135 234 | 04 04 15 15 23 23 |
| 3 | 013 014 015 034 035 045 134 135 145 | 03 04 05 13 14 15 |
| 4 | 012 013 014 015 023 024 025 034 035 045 | 01 01 02 03 04 05 |
| 5 | 012 013 014 015 023 024 025 034 035 123 | separate argument |
| 6 | 012 013 014 015 023 024 025 123 124 125 | 01 01 02 02 12 12 |

For index 5 sum the seven equations at 14 15 24 25 34 35 45. Their
distinct terms are bounded by the equations at 04 and 05, contributing
at most two. Their repeated terms occur in the five equations at
11 22 33 44 55 and contribute strictly less than five. Indeed if the
marked colour a is nonzero then h_aaa is omitted, and if a=0 then
h_110 is omitted. This contradicts the sum seven.

## Sufficiency for the array constraints only

The driver checks a positive integer array on each minimal configuration
including all 36 repeated multisets. The common pair sums are respectively
10, 42, 42 and 26. Divide by that sum. To insert a new distinct triple
give it weight epsilon, subtract epsilon/2 from both repeated multisets
on each of its three pairs, and add epsilon to each of its three
monochromatic entries. This preserves every pair equation. For finitely
many insertions take epsilon sufficiently small. All repeated entries
remain positive. This realizes every complementary-free superset at
the level of the stated equations, even with all six marks. It says
nothing about existence of a graphon realizing the array.

## Consequences involving another endpoint

Fix a typical x. Let A_ij be the set of y where the pair ij is missed
and let R_ij be the set of z where M_xz(i,j)>0, using the two-step
matrix of ROOTED.md. For almost every (y,z) in A_ij times R_ij the
only possible colours on yz are i and j. Otherwise appending the
other colour to the two-step path makes a forbidden triple positive,
by Tonelli. Each set R_ij has positive measure by the integral 1/6.
Thus if A_ij has positive measure, both sets have measure at most 1/3
by balance. A missed pair at the diagonal alone also bounds the mass
of R_ij by 1/3, by the diagonal integral at x.

For any simultaneous missed-pair pattern on a positive measure set
of y, the intersection of the corresponding R sets sends all weight
to those y in the intersection of the colour pairs. In particular for
a matching of two or more missed pairs the corresponding R sets are
pairwise disjoint up to null sets. For two incident missed pairs a
positive measure intersection forces both that intersection and the
common y set to have mass at most 1/6. The analogous restrictions on
z hold for a fixed typical diagonal root by the same integral argument.

## Replay and proof scope

Run python -B tensor.py here and lake build from the repository root
with Lean 4.36. The driver first builds the upward closures of the
four configurations and downward closures of the seven exclusions
with relabellings. It checks disjointness and a total of 3^10 = 59049
families. A second traversal uses integer masks with complementary
indices i and 19-i and checks both boundaries by single-bit changes.
The traversals share the input templates. Counts are 20858 admitted
and 38191 excluded. Only 938 of the 1024 fully oriented families pass.

Tensor811.lean proves the seven scaled natural-number contradictions
from the pair equations and a mark, using explicit equation sums.
The real inequalities are proved above. The driver checks the Lean
source against its generator. Use --emit only with no existing Lean file.
The exhaustive cover, array witnesses and graphon arguments are outside
Lean. The result does not settle OneThreshold.
