# Seven-cell obstruction and propagation after one split

Assume the setting of SIX.md with seven positive cells separating a
pair whose centered norms are both below one, at E=1 and zero rainbow
density. **Averaging must create a forbidden three-step path for that
pair.** Consequently, without a parity cut, every finite averaging
preserving zero density needs at least eight cells. As in SIX.md, a
new forbidden path closes against an original positive complementary
path after averaging.

For a six-cell separating partition the refinement by all one-step
neighbourhood indicators of QUOTIENT.md therefore has at least eight
positive cells. Indeed this refinement cannot create a coarse forbidden
path, and still separates the same pair. A single binary split in one
cell cannot suffice. At least two cells split, or some cell has at
least three different positive-measure indicator profiles.

## The finite statement used here and in GAPSEVEN.md

Let Q be a balanced weighted step graphon on at most seven positive
cells with zero rainbow density. Suppose for a complementary pair both
graphs of off-diagonal support of its symmetrized products are connected,
both have some within-cell return, and the two supports partition all
cell pairs symmetrically, each row seeing probability mass one half.
Such Q is impossible. **No kernel value on a positive rectangle needs
to be constant across different rectangles.** In particular we do not
need E(Q)=1.

More generally the proof works with the two prescribed half-mass
relations of an original separating partition, provided the averaged
supports stay inside them. Every allowed rectangle is attained since
a positive original integral gives a positive coarse walk. In this
version only the original graphon needs zero rainbow density. The
connectivity and return assumptions follow from strict norms, by
QUOTIENT.md and PROFILES.md.

For clarity, the earlier small cases use exactly these hypotheses.
Connectivity and disjointness rule out two or three cells by edge
counting, and one is impossible. At four cells there are complementary
paths. Each leaf needs a loop by the half-mass row equation as in
PROFILES.md. That support obstruction applies without any energy
assumption. Five distinct rows are impossible by Five811.noFive.
Merging twins of the prescribed relation is safe for reducing its
row classification, but in general it can create new coloured paths.
For five cells reducing to four, apply PROFILES.md to the original
kernels with the merged allowed paths, which requires only their
support containment. Connectivity and a return survive merging.
At six distinct rows use the exact support search and unit-mass
argument of SIX.md, not its quantitative truncation. The proof only
uses half masses, exact coverage, balance, and the impossibility of
an original rainbow walk on six forced full rectangles. If fewer
than six distinct rows occur the preceding cases already apply.

## Verification of the seven-cell search

From this directory on Windows with the Lean toolchain bin on PATH,
run the following commands. The library is a local, single-threaded
integer enumerator, never loaded by Lean.

    clang -O3 -fno-builtin -shared -nostdlib -fuse-ld=lld seven.c -o "$env:TEMP\seven811.dll" '-Wl,--entry,entry'
    python -B seven.py "$env:TEMP\seven811.dll"

On Linux use clang -O3 -fPIC -shared seven.c -o /tmp/seven811.so
and pass /tmp/seven811.so to the script. Only Windows was tested.
Use Python 3.10+ with assertions on. Compare with seven.txt.
Each line gives index, seven row masks, both counts of exact maximal
triples, joint covers, and candidates passing the linear tests.

There are either six distinct rows (one twin pair) or seven.
For twins use each six-row representative and duplicate one vertex,
skipping only duplicates related by an exhibited permutation with
possible complementation. This gives 10 cases. With seven distinct
rows the same incomparability and common omission tests as in SIX.md
give 48 classes. The only skipped row sizes are 0,1,6,7 since a
singleton half leaves at most two distinct rows. Linear half-mass
equations with positive weights leave 11 of these classes.

The supports are bounded above by triples of symmetric edge masks
p,q,m on 28 unordered edges with loops. Each mask covers all vertices.
The symmetric ternary compatibility table is computed by forbidding
every ordering of the three edges of every forbidden four-vertex walk.
The following search avoids enumerating all subsets of 28 edges.

1. For each minimal cover of the first colour (stars and isolated
   loops as in SIX.md), intersect its restrictions to obtain a binary
   relation t between second and third edges. Within the full domains
   q,m, enumerate all intersections B of m with any collection of
   rows of t indexed by q. Discard noncovers since further intersection
   only shrinks them. Recover D as the set of all edges in q compatible
   with all of B, retaining covers. This covers any desired compatible
   rectangle Q times M inside the domains. Take the rows indexed by Q,
   then B contains M and D contains Q.
2. Queue the resulting unordered pairs D,B, with exact deduplication.
   At each node q,m let p be all first edges compatible with q times m.
   This contains the initial cover along that branch. For each edge
   outside p, repeat step 1 inside q,m using just that edge's relation.
   Every child retains compatibility with all of p and gains that edge,
   so at least one domain strictly shrinks. Swapping the domains is
   harmless by symmetry.
3. To see completeness, sort any desired maximal triple P,Q,M by mask
   value. Start with a minimal subcover of P and follow nodes containing
   Q,M up to swap. If p misses an edge of P, choose it in step 2 and
   retain Q,M. Otherwise maximality forces equality of all three masks.
   Thus it suffices to output sorted maximal triples, retaining only
   those whose six Boolean products together give the whole relation.
   A genuine triple can always be enlarged to such a maximal triple.
   Hash collisions compare full keys. Capacity overflow returns failure
   and the driver rejects that run.

Combine opposite sides requiring coverage of all 28 edges. Impose the
same two capacity tests as SIX.md on these upper masks, with seven
weights w. For each colour and source subset U require w(N(U)) >= w(U).
For each source and subset of k colours require 6w(V) >= k sum(w) on
the union V of targets. These homogeneous constraints and the row
half-mass equations allow rescaling all positive weights to be at least
one. Write w_i=1+v_i and require v_i and all slacks nonnegative.

The integer tableau starts with the seven v_i nonbasic. A basic row
has form d*x=t+c dot y with d positive and nonbasic y. Add constraints
one at a time by substitution, skipping tautologies. For negative t,
pivot on a positive coefficient, preserving the same equations by
integer cross multiplication and dividing by common factors. If no
such coefficient exists that row contradicts nonnegativity. If all
constants are nonnegative setting nonbasic variables to zero works.
Only rejection soundness is needed. No floating point or solver
tolerances occur.

Of 15434 covers, 18 survive, all in case 0. Each of their six upper
masks has identical rows at 0 and 6. Thus merging these vertices
creates no forbidden path. Indeed a coarse positive step has a witness
inside its upper mask, and symmetry and identical rows allow replacement
of either endpoint by any representative of its fibre. Consecutive
witnesses can now be joined inside the upper masks. This reasoning
does not assume the actual colour rows are identical. The driver also
rechecks both merged Boolean product unions using six.py. The six-cell
obstruction finishes the proof.

An exploratory second computation by cutting the cone of admissible
mass vectors also gave 18 survivors only in case 0. A separate Python
intersection search reproduced the 845 first-side maximal triples of
case 0. These cross-checks are not dependencies of the stored proof.
Seven811.lean verifies the upper-mask merge, rectangle containment,
pivot identity and sign contradiction. The enumeration and its
completeness proof remain outside Lean.
