import Adjacent811

/-! Scaled scalar implications for INCIDENCE and ONECLEAN.
Flows in the first two lemmas are doubled. -/
namespace Incidence811

theorem point (m n f : Nat) (pos : 0<n)
    (zero : m=0 → f=0) (one : m=1 → f<2*n)
    (cap : f ≤ 3*n) : f < 2*n+m*n := by
  by_cases h : m=0
  · specialize zero h; omega
  by_cases g : m=1
  · specialize one g; omega
  have z := Nat.mul_le_mul_right n (show 2 ≤ m by omega)
  omega

theorem incidence (M S P h n : Nat)
    (rows : 9*n+2*P+2*h=12*n+S)
    (bound : S ≤ M+2*h) (strict : h>0 → S<M+2*h) :
    2*P ≤ M+3*n ∧ (h>0 → 2*P < M+3*n) := by omega

theorem force (a b p q r h n : Nat)
    (lo : 2*(p+q+r) ≤ a+b+3*n)
    (lt : h>0 → 2*(p+q+r) < a+b+3*n)
    (ha : 2*a ≤ 3*n) (hb : 2*b ≤ 3*n)
    (hp : n ≤ p) (hq : n ≤ q) (hr : n ≤ r) :
    2*a=3*n ∧ 2*b=3*n ∧ p=n ∧ q=n ∧ r=n ∧ h=0 := by omega

theorem four (a b c d h n : Nat)
    (cover : 6*n+h ≤ a+b+c+d)
    (ha : 2*a ≤ 3*n) (hb : 2*b ≤ 3*n)
    (hc : 2*c ≤ 3*n) (hd : 2*d ≤ 3*n) :
    h=0 ∧ 2*a=3*n ∧ 2*b=3*n ∧ 2*c=3*n ∧ 2*d=3*n := by omega

-- On an even U, any positive number of Y rows would have to
-- supply either zero or one to b and at most a half to e.
theorem noY (n y b e : Nat) (pos : 0<n) (strict : 0<e)
    (whole : y=n ∨ y=2*n) (toB : b=0 ∨ b=2*n)
    (mass : b+e=2*y) (cap : e ≤ n) : False := by omega

theorem tooSmall (n event cap : Nat) (pos : 0<n)
    (big : 3*n ≤ 2*event) (small : cap ≤ n) (need : event ≤ cap) :
    False := by omega

-- A unit row sent only to a piece bounds the size of that piece.
theorem wholeCell (n x y : Nat) (pos : 0<n)
    (hx : n ≤ x) (hy : n ≤ y) (cap : 2*(x+y) ≤ 3*n) : False := by omega

end Incidence811
#print axioms Incidence811.point
#print axioms Incidence811.incidence
#print axioms Incidence811.force
#print axioms Incidence811.four
#print axioms Incidence811.noY
#print axioms Incidence811.tooSmall
#print axioms Incidence811.wholeCell