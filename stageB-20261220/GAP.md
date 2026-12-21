# A numerical gap for complementary four-cell paths

In the equal-cell setting of SPLIT.md with the two complementary
paths and endpoint loops, **some P(i,c) has measure < 3999/24000**.
Thus the split i rows supply more than 2001/24000 of the flow into c.
Neither companion colour can split at centre c, by Forced rows in
SPLIT.md. The argument allows empty centres. This is a paper proof.

## Units and a common threshold

Measure sets and stationary flows in units of 1/24000. Cells weigh
6000. A stochastic colour row needs at least 4000 units for total
probability one. All sets and rows below are understood modulo null
sets. Suppose all pure masses p(i,t) are at least 3999. The six sets
for a fixed target are disjoint, hence each weighs at most 4005.
At most four rows are pure at each point. The integral of four minus
the number of pure rows is at most 24. Outside a bad set of mass at
most 24 there are four pure colours targeting distinct cells and two
splits each contributing half to each of two cells, by the column
totals 3/2. The split supports are complementary. In the same triple
their centres are opposite, and in different triples they coincide.

Write B(i,c) here for **good** points split at centre c, of mass s(i,c).
For target t the two centres a,b whose supports contain t give

    s(i,a)+s(i,b) = 12000 - 2 p(i,t) - 2 badflow(i,t)
                  in [3942,4002].

The four sums use all choices of one centre from each opposite pair,
since the four supports are 12,13,24,34. Opposite masses differ by
at most 60. For each colour take the minimum on each opposite pair.
Of these twelve minima at most six are at most 620, by the sum bound.
One of the seven intervals (g,g+60], g=200,260,...,560, avoids them all.
Fix it. Call a colour active on a pair if the minimum exceeds g+60.
Otherwise both masses are at most g+60 <= 620, and both masses on
the other pair are at least 3322. Each active mass exceeds 260.
Equal masses have equal activity. If two colours have equal masses
at a centre, their minima on the other pair differ by at most 60,
so they also have the same activity there.

## Stable row information

Call P(j,c) concentrated if at least 4000 of it lies in one cell,
its location. At most 5 then lies elsewhere. Two distinct concentrated
sets for the same target cannot have the same location.

On B(i,c) the k row goes into P(j,c) by SPLIT.md. Its distribution
on cells is fixed there: either concentrated at one cell or even on
a pair. Two different such distributions would require at least
6000 units in P(j,c) by taking coordinatewise maxima and multiplying
by 4000. In particular it is pure iff P(j,c) is concentrated, with
the indicated location. This test holds even on small positive sets.
If k splits throughout B(i,c), this set equals B(k,c*) because on
the latter the i row also has fixed distribution. Thus companion splits within one triple have the same activity.
This equality does not automatically compare different triples.

For a triple with at least two active colours i,j on a pair, at least
two pure sets are concentrated at each centre c. Indeed on B(i,c)
at least one of P(j,c),P(k,c) is concentrated since three splits
cannot coexist, and similarly on B(j,c). If P(i,c),P(j,c) were both
unconcentrated, k would split on both sets, contradicting the fixed
i distribution on B(k,c*). With just one active colour it must split
alone within its triple, so both companions are concentrated.

Where exactly two are concentrated at both centres and activity is
nonempty, the exceptional colour k is the same at both centres.
Indeed a sole active colour is exceptional. Otherwise a concentrated
active i forces the other concentrated j to split with it, forcing k
exceptional at c* as well. In this double case

    X=B(i,c)=B(j,c*),   Y=B(j,c)=B(i,c*),
    U=P(j,c) intersect P(i,c*),   V=P(i,c) intersect P(j,c*).

The k rows on X,Y go entirely to U,V respectively. Hence both
intersections weigh at least 4000, their two constituent locations
agree, and the intersections themselves have at least 3995 in those
locations. In fact the k rows are pure, so at least 4000 is there.
Write t,e for these distinct locations. The exceptional colour, if
split at c, splits alone within the triple.

## Both triples active on both pairs

Exactly two pure sets per triple are concentrated at each centre by
the four location slots. Each triple has a double pair. If only k is
active on one pair, i,j are active on the other. Neither can be the
exception there, since its two companions would have equal masses
and therefore equal activity on the first pair. The exception is
then fixed throughout.

Each triple places its two concentrated sets for centre c in one
opposite pair, inducing a permutation of the two pairs. Here are
the details, including the errors. A concentration of P(i,a) in b
forces the location of P(i,b), if concentrated, to be a. By symmetry
at least 4000 units flow back. A different location allows at most
3000 from good split rows plus 24 from bad points and 5 from leakage.

With a fixed exception, the two location maps f,g of the remaining
colours are therefore involutions. On a double pair {c,c*} they
satisfy f(c)=g(c*) and f(c*)=g(c). If one image lies in this pair
both do by involutivity, and otherwise both lie in the other pair.
Bijectivity gives the same pair permutation for both maps.

If the exception varies, both pairs are double. On X the lone pure
colour k targets t. It must be exceptional at t: otherwise all but
at most 5 of P(k,t) have a pure mate by the intersection bound,
whereas X weighs more than 260. Similarly k is exceptional at e.
Thus P(i,t) and P(j,e) are concentrated in c* by reversing U and V.
They overlap by at least 2000. Since P(i,t) has all but at most 5
paired with P(j,t*), disjointness of different j targets gives e=t*.
The return locations give the inverse pair assignment. Moreover
exchange of the two pairs forces the exception to be fixed.

The two triples therefore induce different permutations. Let G act
by identity and H by exchange. H has a fixed exception. At good points
where G splits, both nonexceptional H colours are pure since a lone
H split must be exceptional. Fix a double pair L of G with notation
as above. Outside the cells of L, good points with i split and some
G pure target in L weigh at most 20: otherwise the two nonexceptional
H colours would both target L, except for four leaks of at most 5
(two colours times two targets outside L). This would use three pure
colours for two cells.

In particular at most 20 of X lies outside L since k targets t in L.
The i rows from the rest send half their mass outside L into P(k,c*).
At the receiving end at most 24 bad points and 20 good i-split points
can return, by the same bound. Pure i returns to L from outside weigh
at most 10 by the two locations in L. This contradicts
(|X|-20)/2 > 24+20+10.

## A triple G inactive on one pair C

All its split masses on the other pair L={d,d*} are at least 3322.
The other triple H must be active on L. Indeed at each centre of L
at least two G sets are concentrated. If all three are concentrated,
any G split there is single. Otherwise the exceptional split is single.
Its mass exceeds 3 times 620, so three small H events cannot cover it.
Hence both triples have exactly two concentrated sets there. Use
X,Y,U,V,t,e as above for G at d. The single G split B(k,d) lies
inside d*: its i row goes to P(j,d), all but at most 5 of which lies
in P(i,d*). By reversal a source outside d* cannot send to P(i,d*).
Similarly B(k,d*) lies in d.

Suppose a in L is missed by t,e. On P(k,a), neither X nor Y occurs
since k there targets a. The i and j split sets there each weigh at
most 2 times 620 plus 24, including all bad points. Each of X,Y sends
one of i,j entirely to P(k,a), with a fixed choice for the whole set.
If X met two cells positively, the corresponding reverse colour on
P(k,a) would need at least 4000 units able to reach each of those
cells, by symmetry and the density cap. Their overlap of at least
3995 requires a split, impossible. Thus X and likewise Y each lie in
one cell. Neither t nor e can lie in L: each of P(k,d),P(k,d*) needs
at least 2000 in each of two cells by the split rows from X,Y, so
cannot contain a one-cell set of size 3322. But now B(k,d), B(k,d*),
U,V occupy four different cells with masses there at least 3322.
X is disjoint from each and cannot fit. This proves {t,e}=L.

H cannot be inactive on C as well, since it would need the same
two locations on L. At C the number of active H colours needs care:
a single active H event need not exceed the sum of three small G
events. Instead use the single split on L. Its H colour l is the
exception on L, and B(l,d) contains B(k,d), of mass at least 3322.
Conversely any good l split at d is single within H and must be
matched by the unique possible single G split at d. So the two masses
are equal. The common threshold then makes l inactive on C just like
k. The two other H colours r,s have identical activity on C: either
both were inactive on L or their masses there agree by doubling.
Consequently both are active on C. Both are concentrated there:
if one were not, the split of the other would force a companion
split of l with equal mass. This works even if all three pure sets
are concentrated there.

The location maps of r,s are now involutions by reversal. Both send
L into C since G uses both locations in L. Thus they send C into L.
On X all H colours are pure and together target all cells other
than t. At least one of r,s targets C. Thus at most 20 of X lies
outside L by the four possible leaks. But X lies in P(k,t), which
as above has at least 2000 in a cell outside L. Hence X weighs at
most 4005-2000+20, contradicting 3322.

Gap811.lean checks the finite missing-index lemma, scaled scalar
bounds, activity comparison and two contradiction estimates. It
does not formalize the measurable proof. This is a necessary
condition for the four-cell case, not a general rigidity theorem.

## Extension to unequal cells

The same pure-mass bound holds if each cell weighs between **5995
and 6005** in the same units, i.e. within 1/4800 of 1/4 in probability.
Keep the two complementary path supports with endpoint loops. The
forced-row argument uses only the supports. Here are all changes
needed for the proof above.

* The column total at a point is now the target weight divided by
  4000, still strictly between one and two. The pure bounds and the
  bad mass bound are unchanged. At good points four residual columns
  must be covered by two splits, so their supports are disjoint.
  Each split probability on its support is between 1995/4000 and
  2005/4000. It is fixed by the residual column total.
* For target weight w and sum m of its two good split masses,
  1995 m <= 4000(w-p-badflow) <= 2005 m. Consequently m is in
  [3922,4023]. Use seven intervals of width 101 starting at 200.
  At most six minima are at most 907 since 2 times 907 < 3922.
  Thus g <= 806, inactive masses are at most 907, active masses
  exceed 301, and the opposite of an inactive pair has each mass
  at least 3015. The same-activity test uses width 101.
* Different split supports require at least 4000+1995 units in their
  union, and a different pure distribution also costs at least that
  much. Concentration and leakage bounds are unchanged. Reversing a
  concentration with an incorrect return location allows at most
  6005 times 2005/4000 plus 24+5, below 4000. Two concentrations in
  a cell overlap by at least 1995, still greater than 5.
* For the return obstruction replace the outgoing lower bound by
  (|X|-20) times 1995/4000, greater than 24+20+10. In the inactive
  case 3015 exceeds three times 907. The missed-target reverse split
  bound becomes 2 times 907 plus 24, below 3995. The two cells
  required by a split each receive at least 1995 units of support.
  Thus 3015 exceeds 4005-1995, and two sets of size 3015 cannot
  fit in 6005. The final contradiction uses 3015 > 4005-1995+20.

For unequal cells the resulting split flow into the deficient target
is greater than 1996 units, using the lower cell weight 5995. The
stronger 2001-unit assertion at the start uses exact equality of sizes.
