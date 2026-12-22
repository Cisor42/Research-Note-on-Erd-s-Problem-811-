import Five811

namespace Six811

-- Every positive real solution of the homogeneous rational constraints
-- has a positive rational representative (see SIX.md). Scale by its
-- common denominator. The first two rows are 012 and 013.
theorem reflection (a b c d e f t : Nat)
    (r : a+b+c=t) (s : a+b+d=t)
    (rest :
      ((a+c+e=t ∨ a+d+e=t) ∧ d+e+f=t) ∨
      (a+e+f=t ∧ b+e+f=t ∧ c+d+e=t ∧ c+d+f=t)) :
    a=f ∧ b=e ∧ c=d := by omega

-- The sum of two nonnegative surpluses cannot have only
-- nonpositive coefficients with a strictly negative one.
theorem reject (x y z a b c u v : Int)
    (hx : 0<x) (hy : 0<y) (hz : 0<z)
    (ha : a≤0) (hb : b≤0) (hc : c≤0) (neg : a<0 ∨ b<0 ∨ c<0)
    (hu : 0≤u) (hv : 0≤v) (eq : u+v=a*x+b*y+c*z) : False := by
  have ax := Int.mul_nonpos_of_nonpos_of_nonneg ha (Int.le_of_lt hx)
  have by' := Int.mul_nonpos_of_nonpos_of_nonneg hb (Int.le_of_lt hy)
  have cz := Int.mul_nonpos_of_nonpos_of_nonneg hc (Int.le_of_lt hz)
  rcases neg with h|h|h
  · have := Int.mul_neg_of_neg_of_pos h hx
    omega
  · have := Int.mul_neg_of_neg_of_pos h hy
    omega
  · have := Int.mul_neg_of_neg_of_pos h hz
    omega

theorem uniform (x y z : Nat) (a : 2*x≤y+z)
    (b : 2*y≤x+z) (c : 2*z≤x+y) : x=y ∧ y=z := by omega

-- Safety of the unit-mass propagation at one source. Rows and
-- columns index colours and targets. A full entry exhausts both.
theorem force {X Y : Type} (p allowed : X → Y → Prop)
    (covered : ∀ i j, p i j → allowed i j)
    (existsRow : ∀ i, ∃ j, p i j)
    (exhaust : ∀ i j, (∀ k, p i k → k=j) →
      ∀ l, p l j → l=i)
    (i : X) (j : Y) (only : ∀ k, allowed i k → k=j) :
    p i j ∧ (∀ k, p i k → k=j) ∧ (∀ l, p l j → l=i) := by
  have h : ∀ k, p i k → k=j := fun k hk => only k (covered i k hk)
  obtain ⟨k,hk⟩ := existsRow i
  exact ⟨h k hk ▸ hk,h,exhaust i j h⟩

-- Integer-scaled versions of the thresholds. n is the unit cell mass.
theorem bounds (n loss : Nat) (hn : 0<n) (h : 120*loss ≤ 5*n) :
    3*(8*loss) ≤ n ∧ 6*loss < n := by omega

theorem propagate (n main rest other k : Nat) (row : main+rest=n)
    (cap : main+other ≤ n) (h : 120*rest < k*n) :
    120*other < k*n := by omega

theorem split (n edge left right : Nat) (heavy : n ≤ 120*edge)
    (cover : edge ≤ left+right) : n ≤ 240*left ∨ n ≤ 240*right := by omega

end Six811
#print axioms Six811.reflection
#print axioms Six811.reject
#print axioms Six811.uniform
#print axioms Six811.force
#print axioms Six811.bounds
#print axioms Six811.propagate
#print axioms Six811.split
