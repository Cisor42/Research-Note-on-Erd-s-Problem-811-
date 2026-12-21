# A pure-mass deficit even with empty centres

In the equal-cell complementary path setting of SPLIT.md, **some
P(i,c) weighs strictly less than 1/6**, without a coverage assumption.
Consequently at this centre only i can occur in its triple (possibly
none occurs), and split i rows supply more than 1/12 of flow to c.
This last flow concerns rows reaching c, not necessarily splits
centred at c.

Assume all pure masses are at least 1/6. As in SPARSE.md they are
exactly 1/6, with two even splits per point and equal split masses
at opposite centres. SPARSE.md handles the case of no empty centre.
Write G,H for the triples. Suppose G has no occurrences on opposite
pair C. On the other pair L={d,d*} every G colour has split mass
1/6 at each centre, since its total split mass is 1/3.

We use the following consequence of equality of masses. If a row on
a set U fills a set V with density six, and U,V each weigh 1/6, the
reverse row on V fills U by symmetry and balance. All statements are
up to null sets.

## Both triples occur on L

At each centre of L at least two G pure sets are confined by the
local confinement proof of RETURN.md. If all three were confined,
every G split there would be alone within G, forcing H to split at
the same centre (complementary supports). But any occurring H centre
has at least two confined sets by the local proof of SPARSE.md,
impossible with only four cells. Thus exactly two G sets are confined.
The exceptional colour splits alone there, so H occurs there too,
with exactly two confined sets. At a fixed centre the four confined
sets occupy distinct cells.

By the double-pair identities of SPARSE.md name the G colours i,j,k
with k exceptional at both d,d*. Put

    X = B(i,d) = B(j,d*)      Y = B(j,d) = B(i,d*)
    U = P(j,d) = P(i,d*)      V = P(i,d) = P(j,d*).

Write t,e for the distinct cells containing U,V respectively.
Each displayed set weighs 1/6. On X the k row fills U, and on Y
it fills V. Therefore X=P(k,t), Y=P(k,e) by equality of masses.
On B(k,d) the i row fills U, so the reverse i row on U fills B(k,d).
Since U=P(i,d*), B(k,d) lies inside d*. Similarly B(k,d*) lies in d.

## The two occupied cells are precisely L

If some a in L is missed by t,e, then P(k,a) is disjoint from X,Y.
On P(k,a) both i and j are pure, since their only split sets are X,Y.
Yet their rows there fill X and Y in some order. Indeed on X the j
row fills P(k,d) and the i row fills P(k,d*), with the two interchanged
on Y. Apply the reverse filling observation. Hence X,Y are confined.
This forces both t,e outside L, since P(k,d),P(k,d*) are unconfined.

Now B(k,d), B(k,d*), U, V occupy four different cells. X is disjoint
from each: k is pure on X and i,j split there. Its mass 1/6 cannot
fit in the remaining 1/12 of any cell, contradicting confinement.
Thus {t,e}=L. In particular X=P(k,t) has positive mass outside L:
the j row on X fills P(k,d) and the j row on Y fills P(k,d*).
Each such row splits over two cells, one in each opposite pair.

## The other triple

H cannot also have an empty pair, since then it would be empty on C
and the same argument would place its confined sets for d inside L,
already occupied by G. If H is active on both pairs, write l for the
exception on L and r,s for the confined colours. On B(k,d) the H
split must be single at d, hence is l. This forces B(l,d) to weigh
at least 1/6 and therefore exactly 1/6 by opposite masses. Thus l
never splits on C. The r,s weights on L agree (both zero for a
singleton, equal by pairing otherwise). They therefore agree on C
and are positive there. Both must be confined on C: if one were
exceptional the other would split together with l, impossible.

For r and s the placement maps on all four cells are involutions by
the reverse-flow argument of SPARSE.md. Both send L into C because
G occupies the two cells in L at each centre of L. Thus both send C
into L. On X all H colours are pure, targeting the three cells other
than t. In particular both targets of C occur and at least one is
used by r or s. This puts X inside L, the final contradiction.

Empty811.lean checks the packing, missed-target alternative and scalar
weight steps. The graphon argument is a paper proof. The case with
a genuine deficit, and unequal cells, remain open.
