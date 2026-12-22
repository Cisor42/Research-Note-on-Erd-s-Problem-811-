import Profile811

namespace Rooted811
open Profile811

variable {X R L : Type} {S U : X → Prop} {edge : X → X → Prop}
  {need : X → R → Prop} {witness : X → R → X → Prop} {loop : L → X → X → Prop}

def sweep (need : X → R → Prop) (witness : X → R → X → Prop)
    (loop : L → X → X → Prop) (U : X → Prop) : List X → X → Prop
  | [] => U
  | x :: xs => sweep need witness loop
      (fun y => U y ∧ (y = x → keep need witness loop U x)) xs

theorem sweep_sound (h : Realized S edge need witness loop) (hu : Covers S U)
    (xs : List X) : Covers S (sweep need witness loop U xs) := by
  induction xs generalizing U with
  | nil => exact hu
  | cons x xs ih =>
    apply ih
    intro y hy
    exact ⟨hu y hy, fun eq => keep_sound h hu x (eq ▸ hy)⟩

def anchored (edge : X → X → Prop) (need : X → R → Prop)
    (witness : X → R → X → Prop) (loop : L → X → X → Prop)
    (U : X → Prop) (order : X → List X) : List X → X → Prop
  | [] => U
  | x :: xs => anchored edge need witness loop
      (fun y => U y ∧ (y = x → sweep need witness loop
        (fun z => U z ∧ edge x z) (order x) x)) order xs

theorem anchored_sound (h : Realized S edge need witness loop) (hu : Covers S U)
    (order : X → List X) (xs : List X) :
    Covers S (anchored edge need witness loop U order xs) := by
  induction xs generalizing U with
  | nil => exact hu
  | cons x xs ih =>
    apply ih
    intro y hy
    refine ⟨hu y hy, fun eq => ?_⟩
    have hx : S x := eq ▸ hy
    exact sweep_sound h (fun z hz => ⟨hu z hz, h.together x z hx hz⟩) (order x) x hx

-- The link relation may omit exceptional pairs. Labels need not be unique.
theorem cut {V C : Type} (label : V → C → Prop) (link : V → V → C → Prop)
    (cross : C → Bool) (state : V → C → X) (pairs : X → C → C → Prop)
    (existsLabel : ∀ v, ∃ a, label v a)
    (real : ∀ v a, label v a → S (state v a))
    (hu : Covers S U)
    (support : ∀ v w a s t, label v a → label w s → link v w t →
      pairs (state v a) s t)
    (even : ∀ v a s t, label v a → U (state v a) → pairs (state v a) s t →
      cross t = Bool.xor (cross a) (cross s)) :
    ∃ side : V → Bool, ∀ v w t, link v w t →
      cross t = Bool.xor (side v) (side w) := by
  let pick := fun v => Classical.choose (existsLabel v)
  have hp : ∀ v, label v (pick v) := fun v => Classical.choose_spec (existsLabel v)
  refine ⟨fun v => cross (pick v), ?_⟩
  intro v w t ht
  exact even v _ _ _ (hp v) (hu _ (real v _ (hp v)))
    (support v w _ _ _ (hp v) (hp w) ht)

end Rooted811

#print axioms Rooted811.sweep_sound
#print axioms Rooted811.anchored_sound
#print axioms Rooted811.cut
