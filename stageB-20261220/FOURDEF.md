# A forbidden assignment of four deficits

Work as in INCIDENCE.md, with no clean-target assumption. For any
target a, name the triple having a loop there G and the other H.
Use the same coordinates as ONECLEAN.md:

    U=ab, V=de, X=ad, Y=be
    centre     a   b   d   e
    G          U   X   Y   V
    H          V   Y   X   U

**Claim.** G cannot have deficits at both a,b while H has deficits
at both d,e. Further deficits are allowed. Equivalently one cannot
select two adjacent deficient targets for one triple with both
remaining targets deficient in the other. Indeed the two centres
in one triple reaching a are exactly the corresponding adjacent
pair, and the complementary centres do so in the other triple.
Choose the name G on the side whose pair contains a.

## Saturation at a propagates

The two-sided equality in INCIDENCE.md applies to a. The four U,X
events, one per support per triple, partition the space into four
parts of mass 3/2 with even splits. For each such event on colour i
at centre z, its two companions have pure mass 3/2 to z and can
never split towards z.

In G the U and X events use the same colour i: X reaches a, where
both companions of the U colour are saturated. Thus those companions
cannot split to either a or b, leaving only V. In H call the X colour
l and the U colour r. Only l can split to d and only r can split to
e. In particular H Y must be r and H V would require l=r.

On either X event, b needs a split reaching it. No U can occur, so
this requires Y. On G X only H can supply Y, since i is busy and
its companions cannot split to b. Hence H Y has used its entire
capacity 3/2 (stationarity into any companion pure set). On H X
therefore G must supply Y, by i. In both cases b receives a single
split and so receives a half. Thus both Y events are even. They
use their full capacity and occur nowhere else.

Now G Y forces both companions of i to have pure mass 3/2 to d.
They cannot use V either. On G U a V split is needed to reach d,
so H supplies it, proving r=l. On H U it is then G that must supply
V. These V events weigh 3/2, leaving no further V. They split evenly
as each is the only split towards d at its points. The two colours
i and l split everywhere, the other four are always pure.

## The four pure colours cannot coexist

In either triple let s be the always split colour, j,k the other two.
For each centre t the event B(s,t) weighs 3/2. The j rows there
go into P(k,t), which also weighs 3/2. The reverse j rows on P(k,t)
therefore land entirely in B(s,t) by stationarity and symmetry.
If B(s,t) meets a cell positively, the reverse flow to that piece
is positive. A pure j row sending to it sends its entire unit into
that piece. Each positive piece thus weighs at least one, so there
is just one. Each B(s,t) is a whole cell. Similarly each P(k,t) is
a whole cell by using the forward rows, and likewise P(j,t).

Thus the four pure colours act by permutations, involutions by
symmetry. Write J,K for those of j,k. For an input cell x the split
centre f(x) satisfies f(x)=K(J(x))=J(K(x)) by the forced rows.
Write D(t) for the two neighbours of t in this triple's path with
endpoint loops. The s row from cell x has support D(f(x)) on labels.
In order j,s,k the resulting support from x is exactly

    K(D(f(J(x)))) = K(D(K(x))).

It must lie in D(x), and equality follows by size. Thus K is an
automorphism of the path. Interchanging j,k gives the same for J.
The other triple has the complementary path and hence the very same
automorphisms. There are only two (identity and reversal, determined
by the image of one endpoint). Yet all four pure colours must send
each input to four distinct cells, since two would exceed the column
capacity 3/2. This contradiction proves the claim.
