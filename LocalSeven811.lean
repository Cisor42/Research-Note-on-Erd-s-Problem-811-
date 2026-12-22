import GapSeven811

namespace LocalSeven811

-- Signed moves A_i = sigma T_i. D represents squared distance.
-- The argument only needs the displayed inequalities on the orbit.
variable {X : Type}

def charge (D : X → X → Nat) (f : X) (a b c : X → X) : Nat :=
  D (a (b (c (a f)))) (a f) + D (b (c (a (a f)))) (a f) +
  D (b (a (c (a f)))) (a f)

theorem words (D : X → X → Nat) (f : X) (a b c : X → X)
    (two : ∀ x y z, D x z ≤ 2*(D x y + D y z))
    (three : ∀ x y z w, D x w ≤ 3*(D x y + D y z + D z w))
    (ca : ∀ x y, D (a x) (a y) ≤ D x y)
    (cb : ∀ x y, D (b x) (b y) ≤ D x y)
    (cc : ∀ x y, D (c x) (c y) ≤ D x y)
    (u v w : Nat)
    (outer : D (b (c (a f))) f ≤ v)
    (back : D (a (a f)) f ≤ v)
    (ab : D (a (b f)) (c f) ≤ w)
    (bc : D (b (c f)) (a f) ≤ u)
    (ac : D (c (a f)) (b f) ≤ v) :
    charge D f a b c ≤ 5*u + 6*v + 3*w := by
  have h₁ := ca (b (c (a f))) f
  have h₂ := two (b (c (a (a f)))) (b (c f)) (a f)
  have h₃ := cb (c (a (a f))) (c f)
  have h₄ := cc (a (a f)) f
  have h₅ := three (b (a (c (a f)))) (b (a (b f))) (b (c f)) (a f)
  have h₆ := cb (a (c (a f))) (a (b f))
  have h₇ := ca (c (a f)) (b f)
  have h₈ := cb (a (b f)) (c f)
  unfold charge
  omega

theorem rotate (x y z u v w : Nat)
    (a : x ≤ 5*u+6*v+3*w) (b : y ≤ 5*v+6*w+3*u)
    (c : z ≤ 5*w+6*u+3*v) : x+y+z ≤ 14*(u+v+w) := by omega

-- All quantities below are averages, except for the sum of 18 errors.
theorem loss (t move dist perp proj : Nat)
    (a : move ≤ 2*t) (b : dist ≤ 14*12*t)
    (c : 18*perp ≤ 2*dist + 18*2*(5*t))
    (d : proj ≤ move + perp) : proj ≤ 31*t := by omega

-- The total signed correlation is zero. A nonbalanced assignment
-- of six signs differs from zero by at least two units.
theorem balance (n t k : Nat) (hn : 0<n) (ht : 10^10*t ≤ n)
    (err₁ : 2*k*n ≤ 6*n+186*t) (err₂ : 6*n ≤ 2*k*n+186*t) :
    k=3 := by
  rcases Nat.lt_trichotomy k 3 with h | h | h
  · have := Nat.mul_le_mul_right n (show 2*k ≤ 4 by omega)
    omega
  · exact h
  · have := Nat.mul_le_mul_right n (show 8 ≤ 2*k by omega)
    omega

theorem roundCut (n t a b d : Nat) (ht : 10^10*t ≤ n)
    (ha : a ≤ 31*t) (hb : 35*d ≤ 36*b) (hd : 12*b ≤ 35*a) :
    d ≤ 93*t ∧ 10^8*d ≤ n := by omega

end LocalSeven811
#print axioms LocalSeven811.words
#print axioms LocalSeven811.rotate
#print axioms LocalSeven811.loss
#print axioms LocalSeven811.balance
#print axioms LocalSeven811.roundCut
