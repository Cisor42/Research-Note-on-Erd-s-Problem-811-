import Common

namespace Near811
open Erdos811 Mantel811

/-- Reserve two distinct spoke colors and leave all three complementary
colors for the path inside B. The first endpoint may be atypical. -/
theorem spokes {n : Nat} (g : Vert n → Vert n → Fin 6) (hg : Balanced n g)
    (B : List (Vert n)) (sub : B.Sublist (List.finRange (6*n+1)))
    (a b c : Fin 6) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (u v : Vert n) (hu : u ∉ B) (hv : v ∉ B)
    (edge : union3 g a b c u v = true)
    (du : 3*n ≤ 2 * size B (union3 g a b c u))
    (dv : 5*n ≤ 2 * size B (union3 g a b c v)) :
    ∃ r s : Fin 6, (r = a ∨ r = b ∨ r = c) ∧ (s = a ∨ s = b ∨ s = c) ∧
      [g u v,r,s].Nodup ∧ n ≤ 4 * (B.filter fun x => decide (g u x = r)).length ∧
      n ≤ 4 * (B.filter fun x => decide (g v x = s)).length := by
  let F (w : Vert n) (d : Fin 6) := (B.filter fun x => decide (g w x = d)).length
  have drop (w : Vert n) (hw : w ∉ B) (d : Fin 6) :
      (B.filter fun x => decide (w ≠ x ∧ g w x = d)).length = F w d := by
    apply congrArg List.length
    apply List.filter_congr
    intro x hx
    have h : w ≠ x := fun eq => hw (eq.symm ▸ hx)
    simp [h]
  have cap (w : Vert n) (hw : w ∉ B) (d : Fin 6) : F w d ≤ n := by
    rw [← drop w hw d]
    exact Nat.le_trans (sub.filter _).length_le (Nat.le_of_eq (hg.2 w d))
  rw [degree3 g a b c ab ac bc, drop u hu a, drop u hu b, drop u hu c] at du
  rw [degree3 g a b c ab ac bc, drop v hv a, drop v hv b, drop v hv c] at dv
  have ua := cap u hu a
  have ub := cap u hu b
  have uc := cap u hu c
  have va := cap v hv a
  have vb := cap v hv b
  have vc := cap v hv c
  have h : g u v = a ∨ g u v = b ∨ g u v = c := (of_decide_eq_true edge).2
  rcases h with h | h | h
  · by_cases e : n ≤ 4 * F u b
    · exact ⟨b,c,by simp,by simp,by simp [h,ab,ac,bc],e,show n ≤ 4 * F v c by omega⟩
    · exact ⟨c,b,by simp,by simp,by simp [h,ab,ac,Ne.symm bc],
        show n ≤ 4 * F u c by omega,show n ≤ 4 * F v b by omega⟩
  · by_cases e : n ≤ 4 * F u a
    · exact ⟨a,c,by simp,by simp,by simp [h,Ne.symm ab,ac,bc],e,show n ≤ 4 * F v c by omega⟩
    · exact ⟨c,a,by simp,by simp,by simp [h,Ne.symm ab,Ne.symm ac,bc],
        show n ≤ 4 * F u c by omega,show n ≤ 4 * F v a by omega⟩
  · by_cases e : n ≤ 4 * F u a
    · exact ⟨a,b,by simp,by simp,by simp [h,ab,Ne.symm ac,Ne.symm bc],e,show n ≤ 4 * F v b by omega⟩
    · exact ⟨b,a,by simp,by simp,by simp [h,Ne.symm ab,Ne.symm ac,Ne.symm bc],
        show n ≤ 4 * F u b by omega,show n ≤ 4 * F v a by omega⟩

#print axioms spokes
end Near811
