import Connected811

/-! Discrete mass and sign steps in stageB-20261220/ANCHOR.md.
Masses are in integer units, with total size 3*d. -/
namespace Anchor811

/-- Two H-neighbourhoods with at most d missing entries each meet
inside any set of mass more than 2*d. -/
theorem meet (d l miss₁ miss₂ : Nat) (hl : 2*d < l)
    (h₁ : miss₁ ≤ d) (h₂ : miss₂ ≤ d) : miss₁ + miss₂ < l := by omega

/-- Equality endpoint: positive U mass in the outside third leaves
strictly fewer than d missing entries inside O. -/
theorem boundary (d a b c e : Nat) (ha : a+b=d) (hc : c+e=d)
    (hb : 0 < b) (he : 0 < e) : a+c < 2*d := by omega

/-- A pure sign on the linked set would require (l-d)*d ≤ (3*d-l)*d.
The mass inequality forces strict mixing. -/
theorem strictMix (d l m : Nat) (hl : 2*d < l)
    (h : (l-d)*m ≤ (3*d-l)*d) : m < d ∨ d = 0 := by
  by_cases h0 : d = 0
  · exact Or.inr h0
  left
  apply Classical.byContradiction
  intro hn
  have h1 : 3*d-l < l-d := by omega
  have h2 := Nat.mul_lt_mul_of_pos_right h1 (Nat.pos_of_ne_zero h0)
  have h3 := Nat.mul_le_mul_left (l-d) (Nat.le_of_not_gt hn)
  exact (Nat.not_lt_of_ge (Nat.le_trans h3 h)) h2

/-- Equality of the two path signs at a shared column. -/
theorem agree : ∀ a b p q t : Bool,
    xor a (xor p t) = xor b (xor q t) → xor a p = xor b q := by
  decide +kernel

#print axioms meet
#print axioms boundary
#print axioms strictMix
#print axioms agree
end Anchor811
