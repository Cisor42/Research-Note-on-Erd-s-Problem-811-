import Quotient811

namespace Split811

-- Units of 1/6 for total pure incidence. All variables allow scaling.
theorem saturation (p s n : Nat) (cap : p+s=6*n)
    (pure : 4*n ≤ p) (split : 2*n ≤ s) : p=4*n ∧ s=2*n := by omega

-- In units of 1/2 a cell has capacity three. Two distinct pure
-- colours cannot coexist, and a positive split portion is forced.
theorem portion (p a n : Nat) (hn : 0<n) (h : 2*n*p+a=3*n)
    (ha : a ≤ 2*n) : p=1 ∧ a=n := by
  have hp : p ≤ 1 := by
    apply Nat.le_of_not_gt; intro hlt
    have hle := Nat.mul_le_mul_left (2*n) (show 2 ≤ p by omega)
    omega
  rcases (show p=0 ∨ p=1 by omega) with h0|h1
  · subst p; simp at h; omega
  · subst p; simp at h; omega

-- Each triple needs at least two confined pure sets per centre.
theorem confined (a b : Nat) (ha : 2 ≤ a) (hb : 2 ≤ b) (cap : a+b ≤ 4) :
    a=2 ∧ b=2 := by omega

-- Two confined sets in a block would exceed its mass.
theorem collision (n : Nat) (pos : 0<n) : ¬ (2*n+2*n ≤ 3*n) := by omega

end Split811
#print axioms Split811.saturation
#print axioms Split811.portion
#print axioms Split811.confined
#print axioms Split811.collision