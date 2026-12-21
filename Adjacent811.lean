import Pair811

/-! ADJACENT, ORIENT and REVERSE. One unit weighs n. Flow counts
are doubled in the row budgets. -/
namespace Adjacent811

theorem noCross (n u x y : Nat) (hx : x+u=n) (hy : y+u=n)
    (missing : x=0 ∨ y=0) : u=n ∧ x=0 ∧ y=0 := by omega

-- When U is absent but V is present, x,y are cross counts times n.
theorem withoutU (n x y d e : Nat)
    (hx : n ≤ x) (hy : n ≤ y)
    (dx : x=n ∨ x=2*n) (ey : y=n ∨ y=2*n)
    (hd : 0<d) (he : 0<e)
    (fd : 2*x+d=2*n ∨ 2*x+d=4*n)
    (fe : 2*y+e=2*n ∨ 2*y+e=4*n) :
    x=n ∧ y=n ∧ d=2*n ∧ e=2*n := by omega

-- The paired event contributes a half to d and extra V cannot
-- supply another half. p,q denote the two pure masses.
theorem bothTargets (n more extra p q y : Nat) (pos : 0<n)
    (limit : 2*more ≤ n) (strict : more=0 ∧ extra=0 ∨ extra<2*more)
    (flowD : 2*p+n+n+extra=3*n) (flowE : 2*q+n+y ≤ 3*n)
    (cross : n ≤ y) : 0<p ∧ 2*p ≤ n ∧ 2*q ≤ n := by omega

theorem otherTriple (n p q a b : Nat) (hd : 0<p)
    (capD : 3*n+p+a ≤ 6*n) (capE : 3*n+q+b ≤ 6*n)
    (he : 3*n ≤ b) : a<3*n ∧ b=3*n ∧ q=0 := by omega

-- Four U events (three H and one G single) need four units of
-- partners outside the G paired event.
theorem exhausted (n x y z remG : Nat) (pos : 0<n) (hx : x ≤ n)
    (hy : y ≤ n) (hz : z ≤ n) (hg : 2*remG ≤ n)
    (need : 4*n ≤ x+y+z+remG) : False := by omega

theorem orient (n i l y x : Nat) (ey : n ≤ y+i) (dx : n ≤ x+l)
    (capE : y+l ≤ n) (capD : x+i ≤ n) :
    i=l ∧ y+i=n ∧ x+l=n := by omega

theorem exchange (i r d e : Nat) (loD : r ≤ d) (hiD : d ≤ i)
    (loE : i ≤ e) (hiE : e ≤ r) : i=r ∧ d=r ∧ e=i := by omega

theorem saturate (a b c x y z : Nat) (h1 : x ≤ a) (h2 : y ≤ b)
    (h3 : z ≤ c) (total : x+y+z=a+b+c) :
    x=a ∧ y=b ∧ z=c := by omega

theorem last (n u y p : Nat) (even : y+u=n)
    (flow : 2*p+u+y=3*n) : p=n := by omega

-- Flags for a deficient colour in the indicated triple and target.
theorem adjacent (gd ge hd he : Prop)
    (d : gd ∨ hd) (e : ge ∨ he)
    (g : gd → ge → False) (h : hd → he → False)
    (o : gd → he → False) (r : ge → hd → False) : False := by
  rcases d with u|u <;> rcases e with v|v
  · exact g u v
  · exact o u v
  · exact r v u
  · exact h u v

-- 1,4 and 2,3 are opposite. A flag is one for a deficient target.
theorem three (a b c d : Nat) (ha : a ≤ 1) (hb : b ≤ 1) (hc : c ≤ 1)
    (hd : d ≤ 1) (o1 : 1 ≤ a+d) (o2 : 1 ≤ b+c)
    (ab : a+b=2 → 1 ≤ c+d) (ac : a+c=2 → 1 ≤ b+d)
    (bd : b+d=2 → 1 ≤ a+c) (cd : c+d=2 → 1 ≤ a+b) :
    3 ≤ a+b+c+d := by omega

end Adjacent811
#print axioms Adjacent811.noCross
#print axioms Adjacent811.withoutU
#print axioms Adjacent811.bothTargets
#print axioms Adjacent811.otherTriple
#print axioms Adjacent811.exhausted
#print axioms Adjacent811.orient
#print axioms Adjacent811.exchange
#print axioms Adjacent811.saturate
#print axioms Adjacent811.last
#print axioms Adjacent811.adjacent
#print axioms Adjacent811.three