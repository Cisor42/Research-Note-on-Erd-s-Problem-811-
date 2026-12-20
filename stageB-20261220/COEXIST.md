# Elimination of coexistence under four fixed actions

**Claim (paper proof).** Assume the setting of FOUR.md: a balanced
zero-rainbow graphon with a partition into equal halves, A,B internal
and C,D crossing. Then there is an exact 3+3 parity cut, possibly
different from the original one. The existence of four fixed actions
for arbitrary graphons is NOT proved.

Use conditional probability on each half X, d=1/3, internal residual
U=U_i+U_j of degree d, H=A+B=1-U and P=A-B, V=U_i-U_j.
A row is mixed if |V1|<d there, where 1 is the constant function.
All assertions are modulo null sets. The proof uses FOUR, MIXED, the
first comparison in ANCHOR, and the all-mixed theorem CONNECTED.

## 1. Two-step transport of imbalance

Fix a typical mixed x and an endpoint z with U squared(x,z)>0.
Write u_x(w)=sign V(x,w) and p_x(w)=sign P(x,w) on their respective
supports U and H, and likewise at z. We have |V|=U by disjointness.
By the first comparison of ANCHOR there is a sign e such that
u_z=e u_x on common U support and p_z=e p_x on common H support,
with ordinary signs unambiguous on that overlap. This comparison
allows pure intermediates and needs only this linked pair.

If UH(x,z)=0, then U squared(x,z)=d, so both U rows are the same
indicator of a set of mass d. Thus V1(z)=e V1(x). Otherwise, by
MIXED, VP(x,z)=PV(x,z) has magnitude UH(x,z)=HU(x,z)>0.
Write t for its sign. The individual products have full magnitude
and constant sign wherever the unsigned integrands are positive.
Thus p_z=t u_x on U_x intersect H_z and u_z=t p_x on H_x intersect
U_z. Here all ordinary letters used are unambiguous: a common H
comparison or one of these full-mass equalities covers each case.

For almost every w these four comparisons give
    V(z,w) + e t P(z,w) = e V(x,w) + t P(x,w).
Indeed on the left the available labels are u_z and e t p_z, on
the right e u_x and t p_x. Every available left label equals every
available right label, and the weights on each side sum to one.
Integrate and use P1=0. Thus V1(z)=e V1(x) also in this case.
In particular no U squared path from a mixed row reaches a pure row.
This step uses the signed product identity at x only.

## 2. No one-step exchange of mixed and pure rows

Write M for mixed rows and Q for pure rows in this half, and suppose
both have positive measure. Every typical vertex sends its entire
U row into one of M,Q: otherwise the integral of U squared over
M times Q would be positive. Partition into four classes by the
vertex's own status and its U target status. By symmetry the two
exchange classes (mixed to pure and pure to mixed) send only to one
another and have the same mass p. Each nonempty class has mass at
least d. If exchange occurs, p is either 1/2 or d, since any leftover
class needs at least d. Denote the exchanging classes by E (mixed)
and T (pure).

If p=1/2 any two E rows share U neighbours in T because 2d>p.
These intermediates are pure, so the comparison sign is +1.
On E squared H is full, and all P rows there are identical signs.
Symmetry makes this block a single ordinary colour, impossible at
degree d<1/2.

If p=d the third class W has mass d. U fills E times T and W squared.
Again E squared has one ordinary colour. The other fills E times W,
so the first fills W times T by regularity. Yet at any typical mixed
root in E its i and j neighbours in T must have opposite ordinary
letters on their common H support by MIXED. Both groups have positive
mass and the common block to W has a single letter. Contradiction.

## 3. Pure classes when exchange is absent

Now U stays within M and within Q. Each pure label class also retains
all its U mass, by symmetry. Every nonempty pure class has measure
at least d. Write m=|M| and q=|Q|. Both are in [d,2d]. H is full
between M and Q. For a typical x in M, on a pure class J of size
less than 2d the function P(x,.) is a single sign. Indeed for z in J,
HU(x,z)=d; equality in PV(x,z) requires P(x,.) to be a single sign
on the U neighbours of z, all of which have the same label.
Any two such neighbourhoods overlap since |J|<2d, and together
these rows cover J by regularity. Thus |J|<=d by ordinary degree.

If Q is one class of size d, let c(x) denote that sign for x in M.
On the internal H part of M the ordinary colour must be the opposite,
since the first colour has exhausted its entire degree. Consequently
H restricted to M, of row mass d, joins only equal c signs. Both signs
occur: across the full block to Q the two U label groups from a mixed
root must exhibit opposite signs. Each c class thus has size d and
H fills its square. U on M goes precisely to the opposite c class,
so all U neighbours of a mixed root have the same c sign, impossible.

## 4. The last third

The remaining case has m=d, q=2d, U full on M squared. There is a
sign s on M with both values of positive measure and a sign b such
that V(x,y)=b s(x)s(y) on M squared and P(x,z)=s(x)h(z) on M times Q
for a sign h. Indeed use one typical mixed root r in M and
s(x)=V(r,x); MIXED gives the common P-row comparison on the full
block to Q. Applying the same comparison with every typical root
forces V(x,.) on M to equal s up to sign; symmetry gives b.
The sign h has mean zero on Q by ordinary row balance.

Let l(z) be the pure residual sign on Q. For x in M and z in Q,
VP(x,z)=b s(x)h(z)d. Comparing PV(x,z) shows that along U edges
zw in Q one has h(w)=b l(z)h(z). If Q had two pure classes of
size d, U would fill both squares. On the class with l=-b this
would require a sign to be opposite to itself on almost every pair,
which is impossible. So Q has one label, say i after renaming the
residual colours and updating b. As h has two classes of mass d,
U from z in Q fills exactly the class with h value b h(z).
H within Q fills exactly the class with value -b h(z).

At any typical z in Q both A and B have positive row mass within Q:
each uses strictly less than d to M since both signs of s occur.
For any typical x in M and either residual label k, start with U_k
to M, reaching a positive set of a fixed s sign. At least one of AB and BA contributes for these x,z,k:
choose the penultimate point in Q with h value -b h(z).
The first ordinary edge to that class has a fixed colour by s h.
The final edge to z has positive mass in the other colour inside
that class by the preceding row observation. Thus R_i and R_j are
both positive almost everywhere on M times Q. By complementarity
S_i and S_j both vanish there. In particular U(CD+DC) vanishes
there, forcing CD+DC to vanish between M and Q since U fills M squared.

At a point of the opposite original half, C,D each have degree d
toward X. Their targets must now lie together in a single one of
M,Q, by integrating the forbidden cross terms in CD+DC. The combined
mass 2d cannot fit in M. Consequently no crossing ordinary edges
reach M, contradicting its positive degree. This excludes coexistence.

## Conclusion

Each original half is either almost entirely pure or almost entirely
mixed. With any all-mixed half apply CONNECTED.md (including BLOCKS
for the disconnected case). Otherwise apply FOUR.md. This proves
the stated conditional claim, not the unrestricted six-cycle conjecture.

## Corollary: the four-step spectral criterion

For a four-element set S of colours put T_c=6W_c on the original
probability space and let K_S be the average over the 24 products of
its four distinct operators. Among balanced zero-rainbow graphons,
being a parity cut is equivalent to norm one on the mean-zero space
for at least one K_S. On a cut all fifteen attain that norm.

Indeed K_S is a compact self-adjoint contraction by reversal symmetry.
Norm one on the mean-zero space yields a real eigenvector of eigenvalue
+1 or -1. Every order must give the same signed output on this vector:
each scalar product with that signed output is bounded by its squared
norm and the average attains the bound. The norm-preserving paths
argument of SUPPORT.md therefore gives a nonzero common mean-zero
eigenvector of the four T_c with eigenvalues in {+1,-1}. Its absolute
value is constant: a nontrivial invariant split would need both parts
of measure at least 4/6. Normalize to a balanced sign.

Four identical actions cannot fit into one half. In a three-one split
the three matching actions use the whole target half, forcing both
remaining colours to take the opposite action. In a two-two split the
theorem above applies. Conversely the cut sign is a common eigenvector
for every colour, hence also for each K_S with eigenvalue of modulus
one. Thus a hypothetical non-cut graphon has all fifteen norms strictly
below one. No uniform numerical gap is asserted.
