# A two-table version of the finite obstruction

This is the finite input to EXPLICIT_SEVEN.md. It drops the global
rainbow hypothesis and uses weaker data than actual rectangle averages.

Let at most seven vertices have positive probabilities p_a summing to
one. For each of six colours i let M_i be a symmetric support relation.
Require two nonnegative arrays Z,Y with exactly these supports for each
colour, satisfying

    sum_b Z_iab = 1/6,       sum_i Z_iab = p_b,
    sum_b Y_iab = p_a/6,     Y_iab = Y_iba.

There is no assumption that Y_iab=p_a Z_iab. Fix complementary triples
S,R. For each take the union of the six ordered three-step relations
using M. Suppose the resulting two relations are disjoint, cover every
ordered pair, have all row neighbourhoods of mass 1/2, and are both
connected after ignoring loops.

**Claim.** These data are impossible.

The next paragraphs check the transfer of the earlier finite proofs.
Use masses w=6p and local rows 6Z. A colour row has mass one and is
bounded at b by w_b. For each colour the flow 36Y has both marginals
w, and its positive edges are exactly the same as those of Z. Thus
for any source subset U the target neighbourhood has mass at least
w(U). Equality excludes all incoming edges there from outside U.
The six local rows together fill each target to w_b, irrespective of
the flow values.

## Four distinct rows, including duplications

Identify equal rows of the first three-step relation, which also
identifies equal columns by symmetry and equal rows of its complement.
Use the classes only as labels at this stage. The two reduced
off-diagonal graphs are connected and edge disjoint. Fewer than four
classes are impossible by the edge count in QUOTIENT.md and the
half-mass condition. Five distinct rows are impossible by Five811
as in PROFILES.md. For four classes the graphs are paths with endpoint
loops, by the same half-mass argument as PROFILES.md. In detail,
without a loop a leaf needs a neighbour of mass three. The vertex at
distance two already sees that neighbour and also sees the positive
fourth class. Each leaf has a loop, leaving none for internal vertices
because they are leaves of the other path.

Here the four-label argument in PROFILES.md is applied directly on
the original vertices, without averaging them within labels.

* All support and common-neighbour conditions follow by composing
  actual edges and reversing them. Every two vertices, including a
  vertex with itself, admit some colour by the local row sums. A
  positive return required by the test exists because the labelled
  relations are attained. Every required colour and target label
  admits a partner. This verifies the state and pruning rules.
* If P(i,c) consists of vertices sending colour i solely to label c,
  its mass is at most w_c by the flow. A split forces both companion
  orders into its centre by support alone. Each companion pure set
  thereby reached has mass at least one by the local row bound. Two
  pure rows at one vertex into c require w_c >= 2 by the local sums.
  The subset capacity tests, including strictness for straddling
  rows, use Z. Thus the 187-case transcript applies unchanged.
* In the surviving family the unit pieces in single labels come from
  6Z, and the mass equalities and exhaustion of incoming columns come
  from 36Y. Specifically all of c* sends one companion to the pure
  set of the other to c. That set has mass at least w_(c*) and at
  most w_c, which agree. Every positive piece of it must receive
  from c* by saturation. Since the companion is pure on each source
  vertex, a label containing such a piece contains mass at least one
  of it. Identical support is enough to transfer the saturation
  information to the local rows. The distinct-colour count,
  propagation along the path and automorphism contradiction in
  PROFILES.md then apply.

## Six and seven distinct rows

Six distinct rows on six vertices are covered by six.py. In each
triple enlarge the colour supports to a maximal triple producing
no forbidden path. Every allowed pair must still be attained.
The two families of capacity inequalities follow from 36Y and 6Z,
respectively. The 18 survivors force w_b=1 throughout. A sole target
then takes the local unit and excludes the other five colours there.
At the reverse endpoint symmetry of supports and the local sums
force the same unit, since the other five are absent there too.
This justifies both directions of the shrink operation even without
symmetry of the values of Z. Twelve survivors lose a row. In the
other six, the new terminal assertion in six.py checks both triples:
from vertex 0 the six orders under the forced masks have counts
0,0,0,0,2,4 up to a permutation of the targets. This reaches at most
two targets, whereas the prescribed row has three. Thus even the
last cases fail for this individual complementary pair. The old
terminal check for a rainbow walk is unnecessary here.

Seven vertices with six or seven distinct rows are covered by
seven.py and seven.c. The same two capacity tests are all that is
used by the integer tableau in SEVEN.md. With seven distinct rows
none survive. With six distinct rows the 18 survivors have twin
vertices in every upper mask. Merge those two vertices. For source
class A and target class B put

    Z'_iAB = sum_(a in A) p_a sum_(b in B) Z_iab / p(A),
    Y'_iAB = sum_(a in A,b in B) Y_iab.

These arrays still have common support, symmetric Y' and all the
required sums with masses p(A). The upper-mask merge of Seven811
prevents new forbidden three-step paths, while every allowed path
has an image. Connectivity persists. This yields the already excluded
six-vertex case, proving the claim.

The enumeration dependencies are profiles.py, six.py and the
seven.py driver with seven.c. See their companion notes for the
integer proofs and verification commands. The two-table transfer
is a paper argument.
