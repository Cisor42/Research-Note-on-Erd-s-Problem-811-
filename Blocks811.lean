import Mixed811

/-! Finite sign and capacity steps of stageB-20261220/BLOCKS.md.
A sign is encoded by its flip bit. -/
namespace Blocks811

def entry (a x y : Bool) := xor a (xor x y)

/-- Three fixed components. Only their three off-diagonal signs occur. -/
theorem fixedThree : ∀ p q r : Bool,
    let a := xor p (xor q r)
    let y := xor a p
    let z := xor a q
    entry a false y = p ∧ entry a false z = q ∧ entry a y z = r :=
  by decide +kernel

/-- Swapped 1,2 with common residual sign b, and optional fixed 3.
The first two equations also cover the two-component transposition. -/
theorem swapped : ∀ b l r p q : Bool, xor b r = xor l b →
    let x := xor l p
    let y := xor l q
    entry l x x = l ∧ entry l y y = r ∧
    entry l x false = p ∧ entry l y false = q :=
  by decide +kernel

/-- Two fixed components. Either both AB routes cover all signs,
or the ordinary signs can be synchronized. Missing diagonal entries
may be filled by copying the one that occurs. -/
theorem fixedTwo : ∀ l r p : Bool,
    (∀ target : Bool, xor (!l) p = target ∨ xor p (!r) = target) ∨
    (entry l false false = l ∧ entry l (xor l p) (xor l p) = r ∧
     entry l false (xor l p) = p) := by decide +kernel

/-- Integer capacity check, with masses in units of 1/(3*n). -/
theorem capacity (x y n : Nat) (total : x + y = 3*n)
    (left : n < x) (right : n < y) : x < 2*n ∧ y < 2*n := by omega

#print axioms fixedThree
#print axioms swapped
#print axioms fixedTwo
#print axioms capacity
end Blocks811
