import Anchor811

/-! Finite scalar steps of stageB-20261220/COEXIST.md.
At a column, a,b are V_z and e*t*P_z, c,d are e*V_x and t*P_x.
All weights may be scaled by any common positive integer. -/
namespace Coexist811

theorem transport (a b c d A B C D : Int)
    (pos : 0 < A+B) (mass : A+B = C+D)
    (ac : a*C = A*c) (ad : a*D = A*d)
    (bc : b*C = B*c) (bd : b*D = B*d) : a+b = c+d := by
  have h : (a+b)*(A+B) = (c+d)*(A+B) := by
    calc
      (a+b)*(A+B) = (a+b)*(C+D) := by rw [mass]
      _ = A*(c+d)+B*(c+d) := by
        rw [Int.add_mul, Int.mul_add, Int.mul_add, ac, ad, bc, bd,
            Int.mul_add, Int.mul_add]
      _ = (c+d)*(A+B) := by rw [← Int.add_mul, Int.mul_comm]
  exact Int.eq_of_mul_eq_mul_right (Int.ne_of_gt pos) h

theorem integrate (L : List (Int × Int × Int × Int))
    (col : ∀ r ∈ L, r.1 + r.2.1 = r.2.2.1 + r.2.2.2) :
    (L.map (fun r => r.1)).sum + (L.map (fun r => r.2.1)).sum =
    (L.map (fun r => r.2.2.1)).sum + (L.map (fun r => r.2.2.2)).sum := by
  induction L with
  | nil => rfl
  | cons r rs ih =>
    have head := col r (by simp)
    have tail := ih (fun q h => col q (List.mem_cons_of_mem _ h))
    simp only [List.map_cons, List.sum_cons]
    omega

theorem exchange (n p : Nat) (hp : n ≤ p) (bound : 2*p ≤ 3*n)
    (rest : 2*p = 3*n ∨ 2*p+n ≤ 3*n) : 2*p = 3*n ∨ p = n := by omega

theorem lastThird (n m q : Nat) (total : m+q = 3*n)
    (hm : n ≤ m) (hq : n ≤ q) (small : q < 2*n → q ≤ n) :
    q = n ∨ (m = n ∧ q = 2*n) := by omega

#print axioms transport
#print axioms integrate
#print axioms exchange
#print axioms lastThird
end Coexist811
