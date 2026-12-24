import RowSix811

namespace SixLink811

-- Total contribution from exactly two letters of D and one outside D.
theorem tight (n a b c : Nat) (ha : a ≤ 6*n) (hb : b ≤ 6*n)
    (hc : c ≤ 6*n) (h : a+b+c = 18*n) :
    a=6*n ∧ b=6*n ∧ c=6*n := by omega

-- An incoming colour from the half and an outgoing one to its
-- complement must coincide. A second colour needs one of the sides.
theorem noSplit {C : Type} (other : ∀ i : C, ∃ j, j ≠ i)
    (inside outside : C → Prop) (total : ∀ i, inside i ∨ outside i)
    (same : ∀ i j, inside i → outside j → i=j)
    (i j : C) (hi : inside i) (hj : outside j) : False := by
  obtain ⟨k,hk⟩ := other i
  have e := same i j hi hj
  rcases total k with a|b
  · exact hk ((same k j a hj).trans e.symm)
  · exact hk (same i k hi b).symm

-- Row indicators have target side s or its complement.
-- Symmetry makes the relative orientation constant.
theorem orient {X : Type} (s r : X → Bool)
    (sym : ∀ x y, Bool.xor (r x) (s y) = Bool.xor (r y) (s x))
    (a x : X) : Bool.xor (r a) (s a) = Bool.xor (r x) (s x) := by
  have h := sym a x
  cases h1 : r a <;> cases h2 : s a <;> cases h3 : r x <;>
    cases h4 : s x <;> simp_all

-- Split a permutation along a proper two-colouring of its nonloop
-- edges. Each half keeps alternating edges in both directions.
def half {X : Type} (p : X → X) (q : X → X) (s : X → Bool) (i : X) :=
  if s i then p i else q i

theorem invol {X : Type} (p q : X → X) (s : X → Bool)
    (left : ∀ x, q (p x) = x) (right : ∀ x, p (q x) = x)
    (edge : ∀ x, p x ≠ x → s (p x) ≠ s x)
    (i : X) : half p q s (half p q s i) = i := by
  by_cases e : p i = i
  · have h := left i
    rw [e] at h
    simp [half, e, h]
  have ne : p (q i) ≠ q i := by
    intro h
    rw [right] at h
    exact e (by exact (congrArg p h).trans (right i))
  have a := edge i e
  have b := edge (q i) ne
  rw [right] at b
  cases h : s i <;> simp_all [half]

-- Scale probability by 6 n. Imperfect masks contribute at least
-- two fixed points, and a single perfect matching has mass at most n.
theorem three (n perfect fixed : Nat) (pos : 0 < n)
    (expect : fixed = 6*n) (lower : 2*(6*n-perfect) ≤ fixed)
    (two : perfect ≤ 2*n) : False := by omega

end SixLink811
#print axioms SixLink811.three
#print axioms SixLink811.tight
#print axioms SixLink811.noSplit
#print axioms SixLink811.orient
#print axioms SixLink811.invol
