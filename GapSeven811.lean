import Seven811

namespace GapSeven811

-- A conditional path density is at most every edge marginal.
-- These polynomial implications use scaled nonnegative integers.
theorem path (t a b c : Nat) (ha : t ≤ a) (hb : t ≤ b) (hc : t ≤ c) :
    t*t*t ≤ a*b*c := Nat.mul_le_mul (Nat.mul_le_mul ha hb) hc

theorem cycle (t a b c d e f : Nat) (ha : t ≤ a) (hb : t ≤ b) (hc : t ≤ c)
    (hd : t ≤ d) (he : t ≤ e) (hf : t ≤ f) :
    t*t*t*(t*t*t) ≤ a*b*c*(d*e*f) :=
  Nat.mul_le_mul (path t a b c ha hb hc) (path t d e f hd he hf)

-- The support implication follows from the cubic constraint.
theorem dominated (u q k : Nat) (h : u*u*u ≤ k*q) (z : q=0) : u=0 := by
  apply Classical.byContradiction
  intro hu
  have hp : 0 < u := Nat.pos_of_ne_zero hu
  have := Nat.mul_pos (Nat.mul_pos hp hp) hp
  simp [z] at h
  omega

-- On any rectangle, disjoint quotient supports and no missing
-- original mass on the union force exact binary block integrals.
theorem binary {q r : Prop} {u v w : Nat} (hw : 0<w)
    (h : u+v=2*w) (hu : ¬ q → u=0) (hv : ¬ r → v=0)
    (dis : ¬ (q ∧ r)) :
    (q ∧ ¬ r ∧ u=2*w ∧ v=0) ∨ (r ∧ ¬ q ∧ v=2*w ∧ u=0) := by
  by_cases hq : q
  · have hr : ¬ r := fun hr => dis ⟨hq,hr⟩
    have := hv hr
    exact Or.inl ⟨hq,hr,by omega,this⟩
  · have := hu hq
    have hr : r := by
      apply Classical.byContradiction
      intro hn
      have := hv hn
      omega
    exact Or.inr ⟨hr,hq,by omega,this⟩

end GapSeven811
#print axioms GapSeven811.path
#print axioms GapSeven811.cycle
#print axioms GapSeven811.dominated
#print axioms GapSeven811.binary
