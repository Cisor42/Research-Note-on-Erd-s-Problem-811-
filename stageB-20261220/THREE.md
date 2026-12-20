# Ordered complementary three-step kernels at equality

Use a balanced graphon on a standard probability space, with notation
as in ENERGY.md. Put T_i=6W_i=J+A_i and
K_ijk=A_i A_j A_k=T_i T_j T_k−J for ordered distinct indices.
The following energy is separate from the two-step Q:
R=(1/120) Σ_{ordered distinct i,j,k} ||K_ijk||²_HS.

**Proposition.** In the absence of rainbow C6 homomorphisms, R≥1.
At R=1 the colours commute. Every nonconstant, nonzero joint
eigenvalue tuple is either supported on two coordinates (opposite
values), or is a multiple of a balanced ±1 vector. The ordered
three-step kernels factor through a common *finite* measurable
partition. The latter conclusion concerns these kernels, without
assuming that the original W_i factor through that partition.

For each two complementary ordered triples p,q the nonnegative
kernels 1+K_p and 1+K_q have zero inner product by closing the
walk with the reversed order. Thus ⟨K_p,K_q⟩=−1, and
the mean of ||K_p+K_q||² over all such pairs is 2R−2.
At equality K_p=−K_q, so permuting orders changes nothing.
Moreover their pointwise product (1+K_p)(1+K_q)=0 gives K_p=±1
almost everywhere. For distinct i,j,k we have [A_i,A_j]A_k=0.
Since Σ A_i=0,
[A_i,A_j]A_j=−Σ_{k≠i,j}[A_i,A_k]A_j=0,
and similarly with A_i on the right. Thus the commutator kills the
ranges of A_i and A_j, hence also its own range. A skew-adjoint
operator squaring to zero vanishes.

Simultaneously diagonalize. For each tuple all complementary triple
products are opposite. A zero coordinate forces at most two nonzero
coordinates. Otherwise exchanging one index across the partition
shows the two exchanged entries have equal squares. The sum-zero
condition completes the classification. If the six-coordinate tuples
are indexed with multiplicity by l, write λ_li=a_l s_li with a_l>0.
Then Σ_l a_l^6=1 and Σ_l a_l²≤5 by the norm identities.
In particular the remaining sign spectrum is nonempty.

**Finiteness.** In fact for a product T_i T_j T_k the family of
possible rows is precompact in essential supremum norm: the input
rows of T_i have L² norm ≤√6, the middle operator is compact on L²,
and the last operator sends L² continuously into L∞ with norm ≤√6.
A full-measure family of rows taking only values 0 and 2 is therefore
finite, since distinct rows have distance 2. Intersect the finitely
many row partitions over all orders (classes are measurable using
L² distance). Symmetry gives the corresponding column statement.
The sign spectrum is finite since every such joint eigenfunction is
in the range of any one K_p.

**Additional constraints for further elimination.** Write f_l for
the orthonormal real eigenfunctions of the sign spectrum. Then
K_p(x,y)=Σ_l a_l³ (∏_{i in p} s_li) f_l(x)f_l(y).
Their common operator square gives Σ_l a_l^6 f_l(x)²=1 almost
everywhere by taking squared row norms. The fraction of columns where
two rows disagree is independent of p by polarization.
For distinct i,j put
D_ij=Σ_l a_l⁴ s_li s_lj f_l⊗f_l,
V_i=Σ_l a_l⁵ s_li f_l⊗f_l.
These kernels have magnitude at most one: apply T_k to K_ijk for
D_ij and T_j T_k to K_ijk for V_i. In fact
D_ij=1 on the positive support of T_i T_j and V_i=1 on that of T_i.
Indeed in either case the inner product with the indicated stochastic
kernel is Σ_l a_l^6=1. In particular max_i V_i=1 almost everywhere.
For any signs s with three plus and three minus entries, the kernel
Σ s_i W_i is bounded by one in magnitude. Its norm squared bounds
Σ_l a_l² (Σ_i s_i s_li/6)² by one.

The remaining gap is to exclude multiple sign eigenfunctions, or
force an exact cut independently of their number. If there is just
one, a=1, its normalized f has |f|=1 by the row identity, and equality
Sf=f with S=Σ s_i W_i enforces the cut since E S(x,y)f(x)f(y)=1.
The proof does not give an upper bound R≤1 for general zero-density
kernels.
