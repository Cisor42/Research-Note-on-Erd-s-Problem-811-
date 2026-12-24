import Coupled811

namespace FivePair811

-- At equality all three directed choices of last letter attain their caps.
theorem splitCap (a b c q : Nat) (ha : a ≤ q) (hb : b ≤ q) (hc : c ≤ q)
    (full : a+b+c = 3*q) : a=q ∧ b=q ∧ c=q := by omega

-- Six classes each need at least one sixth of the total mass.
theorem partition (a b c d e f q : Nat)
    (total : a+b+c+d+e+f=q) (ha : q ≤ 6*a) (hb : q ≤ 6*b) (hc : q ≤ 6*c)
    (hd : q ≤ 6*d) (he : q ≤ 6*e) (hf : q ≤ 6*f) :
    6*a=q ∧ 6*b=q ∧ 6*c=q ∧ 6*d=q ∧ 6*e=q ∧ 6*f=q := by omega

-- One count per saturated triple, charged to off-diagonal pairs.
theorem capacity (n q : Nat) (pos : 0 < q) (pairs : List Nat)
    (budget : 2*pairs.sum = 5*q)
    (charge : n*q ≤ (pairs.map (fun x => 4*x)).sum) : n ≤ 10 := by
  have scale (l : List Nat) : (l.map (fun x => 4*x)).sum = 4*l.sum := by
    induction l with
    | nil => rfl
    | cons x l ih => simp only [List.map_cons, List.sum_cons, ih, Nat.mul_add]
  rw [scale] at charge
  exact Nat.le_of_mul_le_mul_right (show n*q ≤ 10*q by omega) pos

end FivePair811
#print axioms FivePair811.splitCap
#print axioms FivePair811.partition
#print axioms FivePair811.capacity
