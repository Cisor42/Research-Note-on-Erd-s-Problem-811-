import Return811

namespace Sparse811

-- For each colour the two opposite-pair masses sum to n.
-- At a singleton pair only k occurs. At the other pair neither
-- i nor j can be exceptional: its two partners would need equal mass.
theorem singleton (n i j k u v w : Nat)
    (si : i+u=n) (sj : j+v=n) (sk : k+w=n)
    (hi : i=0) (hj : j=0) (hk : 0<k) :
    u=v ∧ w<u ∧ w<v := by omega

-- A singleton split fills the other two confined sets.
-- On a double pair the placement maps of i,j are interchanged.
theorem pairedImage {X : Type} (f g : X → X)
    (hf : ∀ x, f (f x) = x) (hg : ∀ x, g (g x) = x)
    (a b : X) (ha : f a = g b) (hb : f b = g a) :
    (f a = a ∨ f a = b) → f b = a ∨ f b = b := by
  intro h
  rcases h with h|h
  · right
    rw [hb, ← h, ha, hg]
  · left
    rw [← h, hf]

-- If the exchanging triple has at most one split and that split
-- can only be its fixed exceptional colour, both other colours are pure.
theorem bothPure (a b c : Prop) (ab : ¬ (a ∧ b))
    (ac : ¬ (a ∧ c)) (bc : ¬ (b ∧ c))
    (da : a → b ∨ c) (db : b → a ∨ c) : ¬ a ∧ ¬ b := by
  constructor
  · intro h
    exact (da h).elim (fun t => ab ⟨h,t⟩) (fun t => ac ⟨h,t⟩)
  · intro h
    exact (db h).elim (fun t => ab ⟨t,h⟩) (fun t => bc ⟨h,t⟩)

end Sparse811
#print axioms Sparse811.singleton
#print axioms Sparse811.pairedImage
#print axioms Sparse811.bothPure