import Coexist811

namespace Triple811

-- p inactive colours, q active colours preserving a chosen sign.
theorem bound (p q x y : Nat) (hp : p ≤ 6)
    (flip : x + 2*y + 2*q + 4*p ≤ 24)
    (samePlus : 2*x ≤ p*(p-1) + 2*q)
    (sameMinus : 2*y ≤ (6-p)*(6-p-1))
    (none : p = 0 → 2*x+y ≤ q)
    (one : p = 1 → x+y ≤ q+5) : x+y ≤ 8 := by
  have h : p=0 ∨ p=1 ∨ p=2 ∨ p=3 ∨ p=4 ∨ p=5 ∨ p=6 := by omega
  rcases h with h|h|h|h|h|h|h <;> subst p <;> simp at * <;> omega

-- Scaled row masses to one external orbit, indexed by 0,r,u,t at r.
theorem ports (a b c d n : Int)
    (ac : a+c=n) (bd : b+d=n)
    (ad : (n-a)+(n-d)=n) :
    a=b ∧ c=d ∧ a=n-c ∧ b=n-d := by omega

-- A symmetric loopless three-orbit transport with equal row sums.
theorem half (a b c n : Int) (h : a+b=n) (i : a+c=n) (j : b+c=n) :
    2*a=n ∧ 2*b=n ∧ 2*c=n := by omega

-- Each pair of the three orientations agrees at one orbit pair
-- where the third differs. A lone different action would align all three.
theorem signs (a b c : Bool)
    (ab : ¬(a=b ∧ a≠c)) (ac : ¬(a=c ∧ a≠b)) (bc : ¬(b=c ∧ b≠a)) :
    a=b ∧ b=c := by
  cases a <;> cases b <;> cases c <;> simp_all

end Triple811
#print axioms Triple811.bound
#print axioms Triple811.ports
#print axioms Triple811.half
#print axioms Triple811.signs