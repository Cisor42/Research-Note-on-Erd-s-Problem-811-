# Four fixed colour actions

Assume a balanced zero-rainbow graphon has equal halves. Colours A,B
stay internal and C,D cross. Call the remaining colours i,j. Work in
conditional probability on each half. Every row of A,B,C,D has mass
1/3 on its target half, and i+j has mass 1/3 to each half. Use U_i,U_j
for the internal restrictions, U=U_i+U_j. Products of operators below
use conditional measures.

**Proposition.** If almost every vertex has only one positive internal
residual colour, the halves give a parity cut. The choice can initially
depend on the vertex. It also suffices that one of C,D has positive
same-colour two-step kernel almost everywhere on each same-half square.

On each same-half square let R_k sum all orders of A,B,U_k and S_k
all orders of C,D,U_k, for k=i,j. In the second sum U_k acts inside
the half currently visited. R_i and S_j have disjoint positive supports,
as do R_j and S_i by complementary closure. R_i+R_j has positive
integral on every positive-measure rectangle by the three-colour
calculation of NEAR.md, since A+B+U=1. Each S_k has positive support
equal modulo null sets to a countable union of rectangles: a product
of bounded kernels evaluates as an inner product of two measurable
L²-valued maps, and positive inner product is open in the product
of separable Hilbert spaces. Use a countable base and sum over orders.
Thus S_i and S_j have disjoint supports, since a positive overlap would
contain a rectangle where R_i+R_j vanishes.

If C has positive codegrees, the orders U_i D C and U_j D C overlap
on every typical row where both U rows have positive mass: integrate
the product after C using the positive codegree. Hence rows are pure.
The same applies to D by exchanging C,D.

Label each vertex by its internal residual colour. The crossing residual
at that vertex is entirely the other colour by total degree. Thus both
internal and crossing residual edges preserve labels by symmetry. Each
label has the same proportion in each half by crossing regularity.
Suppose both occur. Each proportion is at least 1/3. Write I for the
smaller class, J for the larger, with proportions p,q, and corresponding
internal colours i,j. Every edge between unlike labels in opposite
halves uses C or D.

From a typical I root both C and D send mass at least q−1/3>0 to
the opposite J. The prefixes U_i C and C U_j have disjoint supports
since appending D to both gives disjoint rows of S_i and S_j. Any
positive common subdensity would retain positive integral after D.
On the opposite J the first support has measure at least q−1/3 by
averaging C rows from I with probability weights 3U_i. The second has
measure at least 1/3 by averaging U_j rows from J with the conditional
C weights on J. Both are equalities since the sum cannot exceed q.
The averaged C row thus has integral exactly q−1/3 on J by its unit
upper bound. The same holds for D. These averaged rows sum to one
on J, giving 2(q−1/3)=q, hence q=2/3.

Now U_i is one on each internal I square. The averaged C row therefore
does not depend on the I root and is one on a third of the opposite
half inside J, zero elsewhere. The same holds before averaging for
almost every I root. Denote the designated targets by J_C on each
half and the other third by J_D. By symmetry C from J_C goes entirely
to the opposite I, and D from J_D entirely to the opposite I.
C from J_D therefore goes to the opposite J_D, and D from J_C to
the opposite J_C since the other classes are saturated. Each such
block has weight one. From an I root, U_i C D and U_i D C therefore
cover all J in the starting half. Yet C D U_j ends in J with positive
mass, contradicting disjointness. This proves the proposition.

**Mixed-row constraint.** At a mixed root x write Y,Z for the positive
neighbourhoods of U_i,U_j. C(Y) and C(Z) are disjoint by the prefix
argument, and likewise D(Y),D(Z). Thus F=CD+DC is at least 1/3 on
Y times Z: the two C+D rows have integral 2/3 and values at most one,
and their same-colour overlaps vanish. Hence S_j(x,.) is positive
on Y and S_i(x,.) on Z. Both R_i and S_i vanish on that row over Y,
and R_j,S_j over Z. It follows F and AB+BA vanish on both Y squared
and Z squared by starting the walk with the corresponding U edge.
The general mixed case and existence of four fixed actions remain open.
