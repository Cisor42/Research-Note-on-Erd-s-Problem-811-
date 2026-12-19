import Mantel
import Bowtie

namespace Erdos811
open Mantel811
variable {n : Nat}
abbrev Vert (n : Nat) := Fin (6*n+1)

def union3 (g : Vert n → Vert n → Fin 6) (a b c : Fin 6) (x y : Vert n) :=
  decide (x ≠ y ∧ (g x y = a ∨ g x y = b ∨ g x y = c))

theorem degree3 (g : Vert n → Vert n → Fin 6) (a b c : Fin 6)
    (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) (x : Vert n) (L : List (Vert n)) :
    size L (union3 g a b c x) =
      (L.filter fun y => decide (x ≠ y ∧ g x y = a)).length +
      (L.filter fun y => decide (x ≠ y ∧ g x y = b)).length +
      (L.filter fun y => decide (x ≠ y ∧ g x y = c)).length := by
  induction L with
  | nil => rfl
  | cons y ys ih =>
    unfold size at *
    simp only [Mantel811.total, List.filter_cons]
    by_cases h : x = y
    · simp [h, bit, union3] at *
      omega
    by_cases ha : g x y = a
    · simp [h, ha, ab, ac, bit, union3] at *
      omega
    by_cases hb : g x y = b
    · simp [h, hb, Ne.symm ab, bc, bit, union3] at *
      omega
    by_cases hc : g x y = c
    · simp [h, hc, Ne.symm ac, Ne.symm bc, bit, union3] at *
      omega
    simp [h, ha, hb, hc, bit, union3] at *
    omega

theorem balanced_mantel (g : Vert n → Vert n → Fin 6) (hg : Balanced n g)
    (a b c : Fin 6) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    let L := List.finRange (6*n+1)
    let G := union3 g a b c
    ∃ x ∈ L, size L (G x) = 3*n ∧ size L (opp (G x)) = 3*n+1 ∧
      (6*n+1) * edges L G (G x) (G x) ≤ triangles L G ∧
      edges L G (opp (G x)) (opp (G x)) = edges L G (G x) (G x) + 3*n ∧
      3*n * (3*n+1) - edges L G (G x) (opp (G x)) = edges L G (G x) (G x) + 3*n := by
  have reg : Regular (List.finRange (6*n+1)) (union3 g a b c) (3*n) := by
    intro x _
    rw [degree3 g a b c ab ac bc, hg.2 x a, hg.2 x b, hg.2 x c]
    omega
  have sym : ∀ x y, union3 g a b c x y = union3 g a b c y x := by
    intro x y
    unfold union3
    rw [hg.1 x y]
    by_cases h : x = y
    · subst y; rfl
    simp [h, Ne.symm h]
  have H := mantel _ _ _ (by rw [List.length_finRange]; omega) sym reg
  rw [show 2*(3*n)+1 = 6*n+1 by omega] at H
  exact H

#print axioms balanced_mantel
end Erdos811
