import Split811

namespace Return811

-- The two possible assignments of opposite pairs are complementary.
theorem identitySide (f g : Bool → Bool)
    (inv : ∀ a, f (f a) = a) (diff : ∀ a, g a ≠ f a) :
    ((∀ a, f a = a) ∧ (∀ a, g a = !a)) ∨
    ((∀ a, g a = a) ∧ (∀ a, f a = !a)) := by
  have h := inv false
  have hh := inv true
  have h0 := diff false
  have h1 := diff true
  cases hf : f false <;> cases ht : f true <;>
    cases hg : g false <;> cases hu : g true <;>
    simp [hf,ht,hg,hu] at h hh h0 h1 <;>
    first | left; constructor <;> intro a <;> cases a <;> simp [hf,ht,hg,hu] <;> done
          | right; constructor <;> intro a <;> cases a <;> simp [hf,ht,hg,hu]

-- inside = source cell in the fixed pair C, occupied = a G pure
-- target in C, split = i is split. hp counts pure H colours.
theorem locate (inside occupied split : Prop) (hp : Nat)
    (need : split → 2 ≤ hp)
    (swap : occupied → 2 ≤ hp → inside)
    (occ : occupied) (sp : split) : inside :=
  swap occ (need sp)

-- A positive cross edge cannot have the required reverse row.
theorem noCross {X : Type} (inside occupied split : X → Prop)
    (hp : X → Nat) (edge : X → X → Prop)
    (need : ∀ x, split x → 2 ≤ hp x)
    (swap : ∀ x, occupied x → 2 ≤ hp x → inside x)
    (reverse : ∀ x y, edge x y → inside x → ¬ split y → inside y)
    (x y : X) (ox : occupied x) (sx : split x) (oy : occupied y)
    (xy : edge x y) (out : ¬ inside y) : False := by
  have ix := locate _ _ _ _ (need x) (swap x) ox sx
  apply out
  by_cases sy : split y
  · exact locate _ _ _ _ (need y) (swap y) oy sy
  · exact reverse x y xy ix sy

-- Marginal split masses. Opposite centres have the same mass.
theorem opposite (a b c d n : Nat) (h1 : a+b=n) (h2 : a+c=n)
    (h3 : b+d=n) : a=d ∧ b=c := by omega

-- i and j both occur. If their two pure sets were unconfined,
-- k would split at the opposite centre in both cases. The i row
-- there has a fixed split status, giving a contradiction.
theorem twoConfined (a b c : Prop) (ab : a ∨ b) (ac : a ∨ c)
    (bc : b ∨ c) : (a ∧ b) ∨ (a ∧ c) ∨ (b ∧ c) := by
  rcases ab with ha|hb
  · rcases bc with hb|hc
    · exact .inl ⟨ha,hb⟩
    · exact .inr (.inl ⟨ha,hc⟩)
  · rcases ac with ha|hc
    · exact .inl ⟨ha,hb⟩
    · exact .inr (.inr ⟨hb,hc⟩)

theorem fixedStatus (a b c s : Prop)
    (first : ¬ b → s) (second : ¬ a → ¬ s)
    (iRow : b ∨ c) (jRow : a ∨ c) :
    (a ∧ b) ∨ (a ∧ c) ∨ (b ∧ c) := by
  apply twoConfined _ _ _ _ jRow iRow
  by_cases ha : a
  · exact .inl ha
  · by_cases hb : b
    · exact .inr hb
    · exact False.elim (second ha (first hb))

end Return811
#print axioms Return811.opposite
#print axioms Return811.twoConfined
#print axioms Return811.fixedStatus
#print axioms Return811.identitySide
#print axioms Return811.locate
#print axioms Return811.noCross