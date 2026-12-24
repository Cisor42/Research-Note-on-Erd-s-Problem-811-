import FivePair811

namespace RowSix811

-- If the forced set for one tag contains all possibilities for another,
-- any surplus has zero mass. This applies in either direction.
theorem surplus (forced possible extra quota : Nat)
    (lo : quota ≤ possible) (hi : forced ≤ quota)
    (inc : possible + extra ≤ forced) : extra = 0 := by omega

variable {F P C : Type}

-- In the deterministic case, occ f p means a positive intersection of
-- endpoint class f and sampled mask p. A row is indexed by endpoint class.
theorem table (occ : F → P → Prop) (tag : P → F → C)
    (existsMask : ∀ f, ∃ p, occ f p)
    (sym : ∀ f p g q, occ f p → occ g q → tag p g = tag q f)
    (sep : ∀ f g, f ≠ g → ∃ p h, occ h p ∧ tag p f ≠ tag p g) :
    ∃ pick : F → P, (∀ f, occ f (pick f)) ∧
      (∀ f g, tag (pick f) g = tag (pick g) f) ∧
      (∀ f g, tag (pick f) = tag (pick g) → f = g) := by
  let pick := fun f => Classical.choose (existsMask f)
  have hp : ∀ f, occ f (pick f) := fun f => Classical.choose_spec (existsMask f)
  refine ⟨pick, hp, fun f g => sym f _ g _ (hp f) (hp g), ?_⟩
  intro f g eq
  apply Classical.byContradiction
  intro ne
  obtain ⟨p,h,ho,diff⟩ := sep f g ne
  apply diff
  rw [sym h p f _ ho (hp f), sym h p g _ ho (hp g), eq]

-- Branching on one unmet requirement loses no realizing subfamily.
theorem branch (real allowed need : F → Prop) (adj : F → F → Prop)
    (sub : ∀ f, real f → allowed f)
    (pair : ∀ f g, real f → real g → adj f g)
    (hit : ∃ f, real f ∧ need f) :
    ∃ f, allowed f ∧ need f ∧ real f ∧
      ∀ g, real g → allowed g ∧ adj f g := by
  obtain ⟨f,h,t⟩ := hit
  exact ⟨f,sub f h,t,h,fun g hg => ⟨sub g hg,pair f g h hg⟩⟩

end RowSix811
#print axioms RowSix811.surplus
#print axioms RowSix811.table
#print axioms RowSix811.branch
