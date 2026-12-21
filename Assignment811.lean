import Incidence811

namespace Assignment811

inductive Mark where
  | g | h | both
  deriving DecidableEq, Repr
open Mark

set_option maxHeartbeats 1000000

-- g and h mean exclusive, both means shared.
-- Ordered a,b,d,e on the G path. These hypotheses are respectively
-- the exclusive end edges and the four complementary square edges.
theorem oppositeExclusive : ∀ a b d e : Mark,
    ¬ (a=g ∧ b=g) → ¬ (d=g ∧ e=g) →
    ¬ (a=h ∧ d=h) → ¬ (b=h ∧ e=h) →
    ¬ (a≠h ∧ b≠h ∧ d≠g ∧ e≠g) →
    ¬ (a≠h ∧ d≠h ∧ b≠g ∧ e≠g) →
    ¬ (b≠h ∧ e≠h ∧ a≠g ∧ d≠g) →
    ¬ (d≠h ∧ e≠h ∧ a≠g ∧ b≠g) →
    (a=g ∧ e=g) ∨ (b=g ∧ d=g) ∨ (a=h ∧ e=h) ∨ (b=h ∧ d=h) := by
  intro a b d e; cases a <;> cases b <;> cases d <;> cases e <;> simp

-- An exclusive opposite pair excludes further exclusive targets in
-- that triple (end edges). A shared third target propagates to the
-- fourth. All four deficient in that triple were excluded separately.
theorem finish : ∀ a b d e : Mark,
    ((a=g ∧ e=g) ∨ (b=g ∧ d=g) ∨ (a=h ∧ e=h) ∨ (b=h ∧ d=h)) →
    ¬ (a=g ∧ b=g) → ¬ (d=g ∧ e=g) →
    ¬ (a=h ∧ d=h) → ¬ (b=h ∧ e=h) →
    (a=g → e=g → (b=both ↔ d=both)) →
    (b=g → d=g → (a=both ↔ e=both)) →
    (a=h → e=h → (b=both ↔ d=both)) →
    (b=h → d=h → (a=both ↔ e=both)) →
    ¬ (a≠h ∧ b≠h ∧ d≠h ∧ e≠h) →
    ¬ (a≠g ∧ b≠g ∧ d≠g ∧ e≠g) →
    (a=g ∧ b=h ∧ d=h ∧ e=g) ∨ (a=h ∧ b=g ∧ d=g ∧ e=h) := by
  intro a b d e; cases a <;> cases b <;> cases d <;> cases e <;> simp

-- a clean. H cannot have both d and e. ONECLEAN supplies the second
-- restriction. Incidence at d and b gives the last two.
theorem oneClean : ∀ b d e : Mark,
    ¬ (d≠g ∧ e≠g) → (e=g → d=h) →
    ¬ (d=g ∧ b≠h ∧ e≠h) → ¬ (b=h ∧ e≠g) →
    (b=g ∧ d=g ∧ e=h) ∨ (b=g ∧ d=h ∧ e=g) ∨
    (b=h ∧ d=h ∧ e=g) ∨ (b=both ∧ d=g ∧ e=h) ∨
    (b=both ∧ d=h ∧ e=g) := by
  intro b d e; cases b <;> cases d <;> cases e <;> simp

-- Every full even event forces a deficit at each target reached.
-- p = pure mass, m = mass of the event, n = one unit.
theorem propagate (n p m : Nat) (pos : 0<n)
    (full : 2*m=3*n) (flow : 2*p+m ≤ 3*n) : 4*p ≤ 3*n ∧ p<n := by
  omega

-- A unit row confined to a whole cell excludes two other confined
-- unit rows there. Two available labels cannot serve four colours.
theorem endpoints : ∀ a b c : Bool, a=b ∨ a=c ∨ b=c := by decide

end Assignment811
#print axioms Assignment811.oppositeExclusive
#print axioms Assignment811.finish
#print axioms Assignment811.oneClean
#print axioms Assignment811.propagate
#print axioms Assignment811.endpoints