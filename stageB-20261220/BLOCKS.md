# Disconnected two-step support on an all-mixed half

Use FOUR.md and MIXED.md throughout. Fix one of the original halves X,
with conditional probability measure. Write H=A+B=1-U, P=A-B and
V=U_i-U_j on X. Lowercase signs below are ordinary numbers in {1,-1}.

**Theorem.** Suppose almost every root in X is mixed, and there is a
measurable set of measure strictly between zero and one with zero
U squared kernel to its complement. Then there is a global parity cut.
No hypothesis on mixing in the other half is needed. Disconnection
here is stronger than the existence of some pairs of zero codegree.

## 1. At most three components

Let T=3U as a Markov operator. Split X into a maximal partition into
positive-measure invariant sets for T squared. Such a partition exists:
the kernel of T squared is bounded by 3 (one factor is bounded by 3
and the other has row integral one), so every positive invariant set
has mass at least 1/3. There are two or three parts X_r of masses p_r.
On each part any bounded function fixed by T squared is constant a.e.:
the integral of its squared difference across the kernel is zero,
and a nontrivial level cut would refine the partition.

The image T 1_{X_r} is fixed by T squared, lies in [0,1], and has
both integral and squared norm p_r by self-adjointness. It is therefore
an indicator. The images form a partition into as many nonempty
unions of parts as there are parts. Thus T permutes the parts by
an involution pi preserving masses. U from X_r goes only to X_{pi(r)}.
If a part has mass 1/3 its allowed U block is filled with ones.

## 2. Choosing signs within components

Call two rows linked if their U codegree is positive. At a.e. linked
pair, their P signs agree or are opposite on their common H support,
by the mixed root argument at the start of LIFT.md. Each P row has
absolute value H almost everywhere: for a typical mixed root the
A and B images of each of its two residual neighbour sets are
disjoint by G=0 on the corresponding squares in MIXED.md. Almost
every vertex belongs to such sets in the measure sense by U regularity.

For each r choose a part other than X_{pi(r)} as an anchor. On the
anchor the P rows of X_r are full sign functions. Linked rows there
are identical up to sign. Normalize each by choosing the sign of
its first nonzero coefficient in a fixed countable orthonormal basis
of the anchor L2 space. The normalized rows agree along T squared,
so all their coefficients are constant a.e. in X_r by maximality.
This gives a measurable sign s(x) on X_r. For linked rows the
normalized P rows s(x)P(x,.) now agree in sign wherever both are
nonzero, since the relative sign is determined on the anchor.

On every full H block X_r times X_t (t different from pi(r)), the
same invariance and symmetry give
    P(x,y)=a_rt s(x)s(y),  a_rt=a_tr.
Indeed s(x)P(x,y) is independent of x there and P(x,y)s(y)
independent of y. On the residual block the mixed-root properties
give V(x,y)=b_r s(x)s(y) U(x,y), b_r=b_{pi(r)}. Here are details:
at a typical root x, almost every pair of its U neighbours has
relative sign on their anchor equal to the product of their two
residual labels (+1 for i and -1 for j). The mixed-root properties
give this directly for that root, even without evaluating a
codegree at a prescribed intermediate point. Thus the residual label
at (x,y) is b(x)s(x)s(y). Symmetry gives b(x)=b(y) along U.
It is therefore constant on each T squared component and across
paired components.

## 3. The partially filled blocks

It remains to assign an ordinary sign on X_r times X_{pi(r)} when
p_r>1/3. For two rows in X_r the integral of the product of their
H rows over X_{pi(r)} equals p_r-2/3 plus their U codegree. Since
p_r is at most 2/3, positive overlap implies linkage. By Fubini,
s(x)P(x,y)/H(x,y) is therefore independent of x wherever defined
on this block, for almost every y: pairs with zero overlap contribute
zero when weighted by the two H entries. By symmetry, the normalized
edge sign P(x,y)s(x)s(y)/H(x,y) depends only on either endpoint.
Denote the resulting vertex signs by h(x),h(y); they agree on H
edges of this block. The within-block H row mass p_r-1/3 is positive.

For x,z in X_r compare VP and PV by MIXED.md. After cancelling
b_r s(x)s(z) the identity is
    (h(z)-h(x))(1/3-U squared(x,z))=0.
The second factor has strictly positive row integral on X_r because
p_r>1/3. It is zero only if the two U rows are identical indicators
of a third: this follows by equality in the bound on their product
integral. Consequently h cannot take both values on sets of positive
measure in X_r. Otherwise almost every pair across these sets has
identical indicator rows, making almost all rows in X_r identical
indicators, contrary to the positive row integral. The constants
on paired parts agree by the positive within-block H degree.
This supplies the missing a_rt on every nonempty H block.

## 4. The finite sign calculation

By VP=PV, whenever t differs from r,
    b_r a_{pi(r),t} = a_{r,pi(t)} b_t.
Indeed each side in the two-step product integrates a U row against
a full H block, giving the same positive factor 1/3. All signs are
already constant on each block after normalization.

We seek signs d_r and a with a_rt = a d_r d_t on every nonempty
H block. Replacing s on part r by d_r s then gives P=a s(x)s(y) H
globally on X. If there are three parts they all have mass 1/3.
For the identity involution the three edges of a triangle always
admit this form: take a to be their product and d_1=1, d_t=a a_1t
for t=2,3. For the transposition of 1,2 the relation gives
a_11=a_22 since b_1=b_2. The only other entries are a_13,a_23,
so take a=a_11, d_3=1, d_r=a a_r3 for r=1,2.

For two swapped parts the same relation gives a_11=a_22, and the
single edge sign can always be accommodated. For two fixed parts
the relation gives b_1=b_2. If either diagonal H block is empty
or their signs agree we are done with the same sign choice.
We next exclude the only possible obstruction, opposite signs on
two nonempty diagonal H blocks.

## 5. Opposite diagonal signs force forbidden overlap

Here pi is the identity and p_1,p_2>1/3. Write m_r for the integral
of s on X_r, without dividing by p_r. The zero P row sums, divided
by s(x) and then averaged over X_r, give
    a_rr (1-1/(3p_r)) m_r + a_rt m_t=0,  t different from r.
Both diagonal coefficients have modulus less than one. Thus both
means are zero. The original row identities then give Us=0.
Consequently the U row has mass 1/6 to each sign on its own part,
and the H row on its own part has mass (p_r-1/3)/2 to each sign.

From X_1 to X_2 the word AB can pass through either part. Its two
possible endpoint sign products are -a_11 a_12 and -a_12 a_22.
They are opposite. Each is realized on almost every corresponding
pair: one leg is a full block on the required signs, the other has
positive mass on the prescribed intermediate sign by the preceding
calculation. By reversal the same holds for BA in the reverse
direction. Thus both R_i and R_j are positive almost everywhere
across these parts, by prepending the respective internal residual
edge of positive mass. By complementary exclusion both S rows vanish
across the parts. In particular U(CD+DC) vanishes there, so CD+DC
also vanishes there by integrating over starting points within each
part and using the constant U column mass 1/3.

This is impossible. At almost every point of the opposite original
half, the C and D rows into X each have mass 1/3. Their targets must
lie in the same single part, since otherwise CD or DC would cross
the parts. Their combined mass 2/3 exceeds the size of either part.
This excludes opposite diagonal signs.

## 6. Completion

With the adjusted s, Hs=0 by the zero P row sums, giving mean zero
and Us=0. At every typical mixed root the i and j neighbours then
have opposite s signs by their P-row comparison on common support.
Hence V(x,z)=b(x)s(x)s(z)U(x,z). Insert this into the signed row
identity VP=PV of MIXED.md: the full unsigned mass forces b(w)=b(x)
along H edges (equivalently use the H-neighbour propagation in
LIFT.md). Degree 2/3 forces b constant. The four internal sign actions
on X now satisfy the hypotheses of the transport argument in LIFT.md,
which yields the global cut.
