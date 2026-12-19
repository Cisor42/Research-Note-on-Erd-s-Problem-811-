import Bridge

namespace Erdos811
open Mantel811

/-- A finite consequence one would need to deduce by compactness from GUC.
Triangles are ordered. The denominator k is arbitrary. -/
def SparseTriple : Prop :=
  ∀ k : Nat, 0 < k → ∃ N : Nat, ∀ n ≥ N, ∀ g : Vert n → Vert n → Fin 6,
    Balanced n g → ¬ Rainbow g →
    ∃ a b c : Fin 6, a ≠ b ∧ a ≠ c ∧ b ≠ c ∧
      k * triangles (List.finRange (6*n+1)) (union3 g a b c) ≤ n^3

def errors (L : List V) (G : V → V → Bool) (p : V → Bool) :=
  edges L G p p + edges L G (opp p) (opp p) +
    2 * (size L p * size L (opp p) - edges L G p (opp p))

/-- Twice the number of misplaced edges. Only neighborhood cuts are needed. -/
def Completion : Prop :=
  ∃ k : Nat, 0 < k ∧ ∃ N : Nat, ∀ n ≥ N, ∀ g : Vert n → Vert n → Fin 6,
    Balanced n g → ∀ a b c : Fin 6, a ≠ b → a ≠ c → b ≠ c →
    ∀ x, let G := union3 g a b c
         k * errors (List.finRange (6*n+1)) G (G x) ≤ n^2 → Rainbow g

private theorem budget (k n t e : Nat) (large : 18*k ≤ n) (hn : 0 < n)
    (sparse : 2*k*t ≤ n^3) (avg : (6*n+1)*e ≤ t) :
    k * (e + (e + 3*n) + 2*(e + 3*n)) ≤ n^2 := by
  have h1 := Nat.mul_le_mul_left (2*k) avg
  have h2 := Nat.mul_le_mul_right n large
  have h3 : 2*k*(6*n*e) ≤ n^3 := Nat.le_trans
    (Nat.mul_le_mul_left _ (Nat.mul_le_mul_right e (Nat.le_succ _))) (Nat.le_trans h1 sparse)
  have h4 : n*(12*k*e) ≤ n*(n^2) := by
    simpa only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul, show 12 = 2*6 by rfl,
      Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h3
  have h5 := Nat.le_of_mul_le_mul_left h4 hn
  simp only [Nat.mul_add, Nat.mul_left_comm k 2, Nat.mul_left_comm k 3,
    Nat.mul_assoc, Nat.pow_two] at h2 h5 ⊢
  omega

theorem conditional_resolution (sparse : SparseTriple) (complete : Completion) :
    C6Question := by
  obtain ⟨k,hk,N,close⟩ := complete
  obtain ⟨M,small⟩ := sparse (2*k) (by omega)
  refine ⟨N+M+18*k+1, ?_⟩
  intro n hn g hg
  apply Classical.byContradiction
  intro free
  obtain ⟨a,b,c,ab,ac,bc,h⟩ := small n (by omega) g hg free
  obtain ⟨x,_,ha,hb,avg,inside,cross⟩ := balanced_mantel g hg a b c ab ac bc
  apply free
  apply close n (by omega) g hg a b c ab ac bc x
  dsimp only [errors]
  rw [ha,hb,inside,cross]
  exact budget k n _ _ (by omega) (by omega) h avg

#print axioms conditional_resolution
end Erdos811
