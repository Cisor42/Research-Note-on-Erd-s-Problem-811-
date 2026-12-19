import Completion

namespace Near811
open Erdos811 Mantel811

/-- A single fixed threshold replaces the universal precision in SparseTriple. -/
def OneThreshold : Prop :=
  ∃ N : Nat, ∀ n ≥ N, ∀ g : Vert n → Vert n → Fin 6,
    Balanced n g → ¬ Rainbow g →
    ∃ a b c : Fin 6, a ≠ b ∧ a ≠ c ∧ b ≠ c ∧
      10^30 * triangles (List.finRange (6*n+1)) (union3 g a b c) ≤ n^3

theorem from_threshold (h : OneThreshold) : C6Question := by
  obtain ⟨N,small⟩ := h
  refine ⟨N + 10^31, ?_⟩
  intro n hn g hg
  apply Classical.byContradiction
  intro free
  obtain ⟨a,b,c,ab,ac,bc,t⟩ := small n (by omega) g hg free
  exact Nat.not_le_of_lt (triangle_floor g hg (by omega) free a b c ab ac bc) t

theorem specialize_sparse (h : SparseTriple) : OneThreshold :=
  h (10^30) (by decide)

#print axioms from_threshold
#print axioms specialize_sparse
end Near811
