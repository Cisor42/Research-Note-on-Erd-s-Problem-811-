# A rooted dichotomy at energy one

Use the graphon hypotheses and notation in CLASS3.md through the definition
of B, dropping the common triangle family hypothesis entirely. Thus W is
balanced, the rainbow six-cycle density is zero and the symmetrized E is one.

**Result (computer-assisted).** Exactly one of these alternatives holds.

* There is a parity cut with three crossing colours, up to null sets.
* Almost every x has F = B(x,x) of degrees (5,5,5,5,5,5). In particular
  each pair belongs to exactly two members of F. The labelling of F
  may depend on x.

This rules out even positive measure of Class 3 roots. No existence
claim is made for the second alternative.

## Conditioning on a root

Use the strong row support argument, the sum over a third letter and
the positive-edge argument in CLASS3.md. These need no common family.
Thus each B chooses one triple per complementary pair and has pair
codegrees at most three. All three-step orders on exactly two letters
of codegree three vanish. At a positive a-edge, all pairs containing
a have codegree less than three in its endpoint family. Write L accepts
P + t if for every unordered pair ij in P the following holds for i,j,t.
Three distinct letters must form a member of L, two distinct letters
must have codegree below three, and one letter is unrestricted.

For typical fixed x use states of y

    (a, X, B) = (positive colour on xy, supp M_xy, B(x,y)),
    M_xy(i,j) = (T_i T_j + T_j T_i)(x,y) / 12.

Count a state as realized if its y-set has positive measure. Sets for
different a may overlap. There are finitely many states. Each M is
symmetric doubly stochastic, so X is a nonempty union of symmetrized
permutation supports. F must accept X + a by the diagonal triangle
integrals at x. This is the only rooted family used to generate X.

Let (s,Z,C) be a second state at z and t a positive colour on yz.
Write Y for the analogous support on yz and D for B(y,z). Necessarily

    st in X, at in Z, as in Y,
    B accepts Z + t and Y + s,
    C accepts X + t and Y + a,
    D accepts X + s and Z + a.

Indeed two successive positive edges require their two-step integral
to be positive for almost every such triangle. Appending an edge to
a supported pair in either order gives the three-step tests. For example
a zero integral for an order from x to z forces its two-step integrand
times the last edge to vanish for almost every y. Use Tonelli for each
order and take the common full-measure sections. Also no choice of
one pair each from X,Y,Z covers the six letters. Otherwise the three
two-step paths, oriented as needed and integrated over independent
middle points, give positive rainbow density. This last implication
is for almost every x,y,z, sufficient after conditioning.

In rooted.c the variable y is an upper mask on Y. Intersect the two
acceptance masks for Y and remove every completion of a six-letter
matching. Check that as remains and every row has an entry. For each
possible t we also test that some admissible D works. These relaxations
only add possible partners. Any two realized states must be partners
for some t, including a state with itself, since the two sets can be
sampled independently. This does not sample the literal diagonal.

## Witnesses and deletion

For each realized first state take a typical y in its set. Vary z and
all positive choices of s,t. The following unions must be complete.

1. Both s and t range over six colours by balance.
2. The unordered st cover X by the definition of M_xy.
3. The Z cover all 21 pairs since every M_xz entry integrates to 1/6.
4. The distinct triples from Z + t cover B, and those from Z + s
   cover F. Split each positive ordered product just before its last
   edge from z to y or x. The acceptance tests give containment,
   so counting ten bits in each union suffices.

For reproducibility, candidates first checks both endpoint family
tests on X for each st in X. If only one orientation occurs, the
two endpoint tests together still give both checks. It also checks
a necessary condition for self partnership. The preliminary keep
uses for Z the union of all symmetrized permutation supports accepted
by F with s and B with t. This contains every possible Z, so failing
coverage even there suffices to delete.

The C pass uses all four requirements. Only representatives under
the stabilizer of F are tested. All tests commute with relabelling
and the initial pool and each simultaneous update are invariant.
The driver checks orbit membership and disjointness. In the small
remaining cases, hypothesize a realized state i and restrict to its
partners. Repeatedly delete states lacking witnesses in the restricted
pool, omitting only the F coverage test. If i dies, delete i globally.
Induction preserves every realized state. In particular no uniform
choice of B(y,y) or B(z,z) has entered any step.

| Root degrees | Orbit size | After preliminary tests | After C passes | Conclusion |
| --- | ---: | ---: | ---: | --- |
| 444666, all low present | 20 | 22305 | 1470 | every state respects parity |
| 444666, all low absent | 120 | 36606 | 1728 | zero after anchoring |
| 555555 | 12 | 246468 | 125178 | unresolved, no anchor pass |
| 355557 | 180 | 15136 | 0 | excluded |
| 246666 | 90 | 3576 | 0 | excluded |
| 066666 | 6 | 241 | 16 | zero after anchoring |

The union of the six disjoint orbits is checked against the full
enumeration of 428 families. A typical root must have realized states.

## From one typical parity root to the whole graphon

For a parity root let c be zero on low colours and one on high colours.
The finite check gives c(a) xor c(s) xor c(t) = 0 for every surviving
state and every st in X. At almost every y choose the least a positive
on xy and assign y side c(a). This is measurable. For almost every
y,z and every positive t on yz, the two chosen labels a,s satisfy
st in X. Thus c(t) is the xor of the two sides. Balance gives side
masses one half. Conversely in such a cut every odd-crossing triple
has zero triangle density, so almost every diagonal family is the
even family. This proves exclusivity. In the regular alternative the
codegree claim follows by the degree formula in CLASS3.md.

## Replay and scope

From stageB-20261220 with the Lean 4.36 Windows bin on PATH run

    clang -O3 -fno-builtin -shared -nostdlib -fuse-ld=lld rooted.c -o "$env:TEMP\rooted.dll" '-Wl,--entry,entry'
    python -B rooted.py "$env:TEMP\rooted.dll"

Compare with rooted.txt. Integer masks use at most 21 bits. Only the
small cases allocate a square output array, with n at most 2000.
The parity check includes all six states of the uniform two-block
model. From the repository root run lake build. Rooted811.lean proves
the abstract sequential sweeps, anchored sweeps and cut extraction on
a relation allowing exceptional pairs. Take the loop index type empty
for the unused global return condition of Profile811. The graphon
translation, enumeration and matching of executable tests to the
proof are outside Lean. This does not settle OneThreshold.
