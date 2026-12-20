import Threshold
/-! Discrete sign steps of stageB-20261220/LIFT.md.
false denotes preservation and true denotes a flip. The analytic
existence of the overlap witnesses is separate from these lemmas. -/
namespace Mixed811

theorem triangle (a b c : Bool) :
    xor (xor a b) (xor b c) = xor a c := by
  cases a <;> cases b <;> cases c <;> rfl

/-- Pair signs are synchronized by a reference row. A triple can be
certified with a common column, or with a fourth row meeting the
three pair intersections in possibly different columns. -/
theorem synchronize {X : Type} (o : X) (e : X -> X -> Bool)
    (symm : ∀ y, e o y = e y o) (witness : ∀ x y z : X,
      (Exists fun a : Bool => Exists fun b : Bool => Exists fun c : Bool =>
         e x y = xor a b ∧ e y z = xor b c ∧ e x z = xor a c) ∨
      (Exists fun w : X => e x y = xor (e w x) (e w y) ∧
         e y z = xor (e w y) (e w z) ∧ e x z = xor (e w x) (e w z))) :
    Exists fun s : X -> Bool => ∀ x y, e x y = xor (s x) (s y) := by
  refine Exists.intro (fun x => e x o) ?_
  intro x y
  change e x y = xor (e x o) (e y o)
  rcases witness x o y with h | h
  · obtain ⟨a,b,c,h1,h2,h3⟩ := h
    rw [h3,h1,← symm y,h2,triangle]
  · obtain ⟨w,h1,h2,h3⟩ := h
    rw [h3,h1,← symm y,h2,triangle]

/-- The three possible two-letter closures for two residual crossing
edges whose sign changes agree. -/
theorem pairing : ∀ x y z w a : Bool,
    xor x y = xor z w ->
    (xor x z = true ∧ xor y w = true) ∨
    (xor x w = a ∧ xor z y = a) ∨
    (xor x w = (!a) ∧ xor z y = (!a)) := by decide +kernel

theorem relabel : ∀ alpha beta : Bool,
    xor (xor alpha beta) beta = alpha ∧
    xor (xor alpha beta) (!beta) = (!alpha) := by decide +kernel

#print axioms synchronize
#print axioms pairing
#print axioms relabel
end Mixed811
