import LocalSeven811

namespace ExplicitSeven811
set_option exponentiation.threshold 610

-- Denominators are symbolic to avoid expanding the iteration.
def nextScale (L : Nat) := (10^9*L)^600

theorem dimensions (m : Nat) (h : m ≤ 7) :
    1 + m + 12*m*m ≤ 596 := by
  have p := Nat.mul_le_mul (Nat.mul_le_mul_left 12 h) h
  omega

theorem margin (L D : Nat) (h : 10 ≤ L)
    (det : D ≤ (10^7*L)^596) : 5000*D < nextScale L := by
  let a := 10^9*L
  have ha : 5000 < a := by unfold a; omega
  have hp : 0 < a := by omega
  have hb : D ≤ a^596 := Nat.le_trans det
    (Nat.pow_le_pow_left (by unfold a; omega) _)
  calc
    5000*D ≤ 5000*a^596 := Nat.mul_le_mul_left _ hb
    _ < a*a^596 := Nat.mul_lt_mul_of_pos_right ha (Nat.pow_pos hp)
    _ = a^597 := by rw [Nat.pow_succ a 596, Nat.mul_comm]
    _ ≤ a^600 := Nat.pow_le_pow_right hp (by decide)

theorem detZero (L D num : Nat) (h : 10 ≤ L)
    (det : D ≤ (10^7*L)^596) (budget : num * nextScale L ≤ 5000*D) :
    num=0 := by
  have := margin L D h det
  apply Classical.byContradiction
  intro hn
  have := Nat.mul_le_mul_right (nextScale L) (show 1 ≤ num by omega)
  omega

-- In units where one has size n and the small threshold has size s.
theorem cover (n s u v : Nat) (hn : 0 < n) (hs : 10^15*s ≤ n)
    (sum : 2*n ≤ u+v+s) (miss : v ≤ 216*(3*s+14*s)) :
    10000*u > 216*(3*n+140000*s) := by omega

theorem halfRow (n s m : Nat)
    (upper : 2*m ≤ n + (1 + 216*(3+14))*s)
    (lower : n ≤ 2*m + (1 + 216*(3+14)+6*7)*s) :
    2*m ≤ n+5000*s ∧ n ≤ 2*m+5000*s := by omega

-- A disconnected component and another each have mass >= 1/3.
theorem connected (n s flow : Nat) (hn : 0 < n) (hs : 10^18*s ≤ n)
    (expansion : n ≤ 9*10^11*flow) (leak : flow ≤ 4000*s) :
    False := by omega

-- With n the scaled lower bound on overlap, at most count cells, and
-- eighth mass h, every cell after the seventh is bounded by h.
theorem tail (n tailMass count h : Nat)
    (lo : n ≤ 6^6 * (12 * tailMass))
    (hi : tailMass ≤ (count-7)*h) :
    n ≤ (12 * 6^6) * ((count-7)*h) := by omega

end ExplicitSeven811
#print axioms ExplicitSeven811.dimensions
#print axioms ExplicitSeven811.margin
#print axioms ExplicitSeven811.detZero
#print axioms ExplicitSeven811.cover
#print axioms ExplicitSeven811.halfRow
#print axioms ExplicitSeven811.connected
#print axioms ExplicitSeven811.tail
