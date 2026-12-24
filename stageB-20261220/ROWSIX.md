# At least six active triples on a positive fraction of every row

Use the external-root hypotheses of COUPLED.md. No energy equality
is assumed. Write F(y) for the family of distinct triples with positive
symmetrized three-step kernel from the root to y.

**Theorem (computer assisted).** A positive measure of y have at least
six active triples. In fact an absolute epsilon > 0 works both for the
measure and as a lower threshold on the six scaled kernel entries.
For sufficiently large balanced finite graphs the threshold conclusion
holds at every vertex through which there is no injective rainbow C6.

By FIVEPAIR.md a counterexample to the qualitative assertion would
have size five almost everywhere, with at least seven different
positive-measure families. We rule this out. Use B in the notation
of fivepair.py, a size-five family. All 360 possible labels are in
its orbit. Families of measure zero are discarded.

## A single probability space for all tests

At each z decompose the symmetric doubly stochastic M_xz into
permutation matrices. To ensure measurability choose the first
permutation in a fixed order supported on positive entries, subtract
the smallest of its six entries times that permutation matrix, and
continue. Each nonzero remainder has all row and column sums equal
to the same positive number, hence admits another permutation by
Hall's theorem. At least one positive entry disappears per step.
All choices and weights therefore use finitely many measurable tests.

Enlarge z by sampling a permutation according to these weights.
Record p as the multiset of its six unordered pairs with multiplicity.
Configurations differing only by oriented cycles with the same multiset
can be merged. The mean vector of pair counts is b/6, where b counts
one per loop and two per nonloop, by integration and symmetry of M.
In particular every pair occurs and the mean number of nonloops is
five. Keep W on the underlying vertices, ignoring their new coordinates.
Balance in both variables and the endpoint families are unchanged.

For a point y of family f and a point z of mask p, call the positive
colours on yz tags. Let L(f,s) be the possible masks when the tag is s.
The files fivepair.txt and fiveface.txt checked on import give pair
exclusions and zero-score projections as in FIVEPAIR.md. For each
realized partner family g, intersect L(f,s) with maps[f,g][s].
Indeed choose independent typical y,w in f,g and use the same sampled
mask at z for both. Its two tags yield the column with prescribed
mean from COUPLED.md, so a positive-score column on a zero face has
zero probability. Integrating out w and its tag gives the projection,
including for f=g. Relabellings give further valid intersections.
Only finitely many labels and masks are involved. In particular one
may condition simultaneously on the positive cells (F(z),p(z)).

## Covering the search

An occurring family set is a clique of pairwise compatible families
and covers all twenty triples, since every H entry integrates to one.
Relabel one member to B and extend to a maximal clique. The pivoted
Bron-Kerbosch recursion in maximal enumerates all maximal cliques
containing B. It branches on the pivot or a non-neighbour because
otherwise the pivot could be added, or the clique has already been
visited. Restrict to cliques covering all triples. There are 1761.
The relabelling filter keeps 247 starting pools. A skipped pool is
always a permutation image of a kept one. The filter need not remove
every duplicate.

In branch, chosen families are required, and k is an upper bound.
Branch on the first witness for a missing triple, discarding earlier
alternatives only after their branches. After coverage, include or
exclude each remaining family. We use the following necessary tests
before branching, with m the current upper set of masks.

* For an optional f impose only the chosen partners and f itself.
  Every real mask must work for every chosen family, and allow each
  tag somewhere in k by balance at z.
* shrink tests signed integer scores on the 21 pair counts. If six
  times the minimum exceeds the score of b the pool is impossible.
  Equality allows only minimizers. The weight updates are a heuristic
  for choosing tests. Failure to find a test retains the pool.
* For a chosen f and tag s the masks which force s have total mass
  at most 1/6. Those allowing it have mass at least 1/6. If a forced
  set contains an allowed set, even for different choices of f and s,
  the difference has mass zero. This is the single loop in branch.
* Q[f] bounds masks at points of family f. A mask p there must work
  with some q in Q[g] for each chosen g: there must be a common tag
  s with p in L(g,s) and q in L(f,s), by symmetry. Empty cells are
  removed until stable. This only requires compatibility with chosen
  families, including self when chosen.
* Given y in f, every pair must occur in the union over tags, and
  each tag has mass 1/6. Thus the sum of the six conditional maxima
  of the nonloop count is at least 30. Every active triple must have
  an allowed tag and the remaining pair in the same mask, by splitting
  its positive integral at the last edge.

## Exact family sets and the last test

When k is exact, tail reverses the mass comparison. For each possible
real mask p, the endpoint families forcing tag s have total mass at
most 1/6 and the families allowing it have mass at least 1/6. Thus
two real masks cannot have a forced set strictly containing an allowed
set: now every family in k has positive measure. This gives G.

The inner recursion chooses a mutually compatible set of real masks
inside m, branching on still unhit requirements. These are all pairs,
each tag at each family, each active triple at each family, and a
distinction for each pair of different families. For the latter there
must be some mask allowing different tags for the two families. If
none exists their colour rows coincide almost everywhere, giving
identical H entries by the last edge integral. The same signed-score
tests apply to m, and a chosen mask cannot be removed.

Once every requirement is hit, the search retains all remaining
optional masks. It aborts without a conclusion if any family and
remaining mask allow multiple tags. Otherwise each mask specifies
a vector of unique colours indexed by the families. For almost all
points y in a fixed family f the entire colour row is then determined
by f and the masks of the other endpoints. By symmetry, a mask
occurring at y gives the vector of this row on all family classes.
Two different families cannot have the same vector since equal rows
give equal H. Thus we must select distinct vectors, one per family,
forming a symmetric table. The fit recursion exhausts these choices
and aborts if it succeeds. Neither abort occurs. This proves the
qualitative assertion, including the case where the assumed number
of families exceeds the size of an individual subcover.

## Uniform version and replay

Apply the external-root compactness proof in COUPLED.md to the sixth
largest of the twenty H entries, a continuous function on the compact
cube. Its integral is positive by this theorem. A sequence violating
the uniform threshold with vanishing complementary products would
have a limit with zero integral, impossible. The finite collision
bound from COUPLED.md applies unchanged. No effective epsilon or
OneThreshold conclusion is obtained.

From stageB-20261220 run python -B rowsix.py with assertions enabled.
It replays fivepair.py and recomputes all masks from certificates.
The last line must say all-five excluded. Run lake build at repository
root. RowSix811.lean proves the scaled surplus rule, the symmetric
table implication and a witness branching lemma. The graphon analysis,
support translation, exhaustive search and compactness remain outside
Lean.
