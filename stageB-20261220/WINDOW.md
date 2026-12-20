# A necessary energy window, with both endpoint examples

Use the ordered energy R of THREE.md and the root defect δ(x) of ROOT.md.
For any counterexample to graphon parity rigidity, or an ordinary
balanced K_n without injective rainbow C6 for n≥144·10^100000, we have

    1 + 10^(-100000) < R < 5 − 3/2500.

The lower inequality is STABILITY.md. For the upper inequality, put
L=(1/30)Σ_{i≠j}||A_i A_j||²_HS. Since every A_k is a contraction,
R≤L≤5. For M=M_xy as in ROOT.md, the kernel of A_i A_j equals
6 M_ij−1 and ∫ M_ij=1/6. Thus
∫Σ_{i≠j} M_ij(1−M_ij)=30(5−L)/36.
In each row the diagonal impurity is at most the sum of the others:
if their total is s, their squares sum to at most s². A doubly
stochastic M is a convex combination of permutation matrices, hence
the maximum permutation inner product is at least ⟨M,M⟩.
It follows that ∫δ(x)≤(5/18)(5−L)≤(5/18)(5−R).
If R≥5−3/2500 this gives a root of defect ≤1/3000 and ROOT.md
applies. The same proof gives the stronger upper restriction on L.

Both endpoint energies occur among exact parity graphons. The uniform
split gives R=1. A cut Latin table on equal cells gives R=5, because
each normalized three-step operator permutes six cells and is zero on
functions with zero mean on every cell. The centered product thus has
squared HS norm five. See examples.py for a rational check including
the two-step Q=13/5 on one such table. Interpolating the weights between
these two examples on the same cut preserves balance and zero density.
Continuity realizes every intermediate R. Therefore a universal upper
bound R≤1 for all zero-density graphons is false. Interior energies
alone do not distinguish a new obstruction from an exact cut.
