# Quantitative rigidity from just one complementary pair

Use probability measure, symmetric W_i in [0,1] summing to one with
row integrals 1/6. Put T_i=6W_i. For a triple G let H_G average its
six ordered stochastic products and K_G=H_G-J. For complementary S,R
write

    b = ||H_S+H_R-2J||_HS,
    tau = 1 - ||K_S||_op + b.

**Claim.** If tau <= 10^(-10), a 3+3 assignment has ordered error
D <= 93 tau in the notation of NEAR.md. No rainbow hypothesis is
needed. Interchanging S,R is allowed. In particular if every cut
has error greater than 10^(-8) and b <= 10^(-11), both centered
norms are at most 1-10^(-11).

## One vector controls both triples

The H are symmetric, stochastic and bounded by six. On mean-zero
real L2 take a unit eigenfunction f for the largest absolute eigenvalue
of K_S, using compactness and the positive norm in the hypothesis.
Choose its sign of action sigma in {1,-1}. For G=S set s=sigma and
for G=R set s=-sigma. In both cases

    <f,s H_G f> >= 1-tau.

For R this follows from the HS bound on the sum. Also for either G,
writing G' for the other triple,

    ||H_G||_HS^2 <= <H_G,H_G+H_G'> <= 2 + sqrt(6) b,

by nonnegativity and the initial bound ||H_G||_HS <= sqrt(6).
Thus ||K_G||_HS^2 <= 1+3 tau. If P projects off f on the mean-zero
space, ||P K_G||_HS^2 <= 1+3 tau-(1-tau)^2 <= 5 tau.

## Recovering the six individual actions

Work within one triple. In each ordering denote its signed moves
s T_i by A,B,C, and let M=s H_G. All are self-adjoint contractions.
Use e_ABC = 2(1-<f,ABC f>). The six errors sum to at most 12 tau.
For every ordering we have

    ||ABC f-f||^2 <= e_ABC,
    ||BC f-A f||^2 <= e_ABC,
    ||C^2 f-f||^2 <= 1-||C f||^2 <= e_ABC.

The second estimate expands the square. The last uses contraction
and 2<C f,BA f> <= ||C f||^2+1. Averaging the last estimate gives
mean_A (1-||A f||^2) <= 2 tau.

To control M on A f, group the six orders according to the position
of A. For one permutation A,B,C put u=e_ABC, v=e_BCA, w=e_CAB.
The three squared distances to A f, for the following inputs, satisfy

* ABC A f costs at most v by removing the leading A.
* BCA A f costs at most 2(v+u) via BC f.
* BAC A f costs at most 3(v+w+u) via BA B f and BC f.

For the third estimate the successive comparisons reduce to CA f
versus B f, AB f versus C f, and BC f versus A f. Thus their sum
is at most 5u+6v+3w. Over the six permutations this counts exactly
18 words, one per choice of A and ordering applied to A f. By
convexity and cyclic reindexing,

    mean_A ||M A f-A f||^2 <= 14*12 tau/18.

Consequently mean_A ||P A f||^2 <= 2*14*12 tau/18 + 10 tau.
Adding the mean norm loss bounds the mean of 1-<f,A f>^2 by
31 tau. This holds in both triples. With a_i=<f,T_i f>,

    a = mean_i (1-|a_i|) <= 31 tau.

## Rounding

Choose r_i=sign(a_i). The six a_i sum to zero since sum T_i=6J.
Hence |sum r_i| <= 6a < 2, forcing three signs of each kind.
Let B=sum r_i W_i. This self-adjoint contraction has kernel bounded
by one in absolute value and <f,B f>=1-a. Therefore ||f||_1^2 >= 1-a.
Put
g=sign(f) (assign zeros arbitrarily) and c=||f||_1. Then
||cg-f||^2 = 1-c^2 <= a. The form I-B is positive semidefinite
of norm at most two. Apply the weighted square inequality to
cg=f+(cg-f) in this form, with coefficients 5/2 and 5/3 (their
reciprocals sum to one). Thus

    2 c^2 D = <cg,(I-B)cg>
             <= (5/2)a+(5/3)*2a = (35/6)a.

Since c^2 >= 1-a >= 35/36 we get D <= 3a <= 93 tau.
In particular D < 10^(-8). For zero rainbow density the last step
to an exact cut uses NEAR.md, which may reassign points.

LocalSeven811.lean checks the three word comparisons from the
abstract distance bounds, cyclic counting, and scaled arithmetic
for the projection loss, sign balance and rounding. These are
homogeneous linear arithmetic steps once squared distances and
errors are treated as variables. Their real versions follow by
rational approximation within the finitely many active rational equalities used and
clearing denominators. The operator estimates are paper proofs.

## Direct interface to the finite triangle threshold

For an ordinary balanced K_(6n+1) use uniform measure and fill the
diagonal with W_i=1/6. Suppose some ordered choice of complementary
triples has tau <= 10^(-36). For n >= 1 take the three colours marked
negative in the rounding proof, with their vertices partitioned by g.
Their directed internal edge count I is at most (6n+1)^2 D since
these nonloop entries all count as violations. Thus

    10^36 I <= 93 (6n+1)^2.

Every ordered triangle of this union contains an internal edge.
Summing over its three possible positions gives at most 3(6n+1)I
ordered triangles. Since 6n+1 <= 7n, multiplication by 10^30 gives
at most n^3. This is the numerical conclusion in OneThreshold for
this particular input. The negative colours need not be S or R.

CutTriangle811.lean proves this finite counting step on the actual
repository definitions. Its wrong_floor combines the step directly
with Near811.triangle_floor. Thus for n >= 10^31 and no injective
rainbow cycle, every such triple and every partition violate this
small internal-edge bound. The spectral premise is not proved for
arbitrary colourings. NEAR.md gives stronger numerical constants
by a different argument. The purpose here is to connect the paper
argument to the formal finite threshold.
