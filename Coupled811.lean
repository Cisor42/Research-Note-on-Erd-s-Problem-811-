import Tensor811

namespace Coupled811

-- An involutive commutative table on six labels, with identity 0,
-- cannot exist. The other labels need no normalization.
theorem noTable (p : Fin 6 → Fin 6 → Fin 6)
    (comm : ∀ i j, p i j = p j i)
    (inv : ∀ i j, p i (p i j) = j)
    (unit : ∀ i, p 0 i = i) : False := by
  have right (i) : p i 0 = i := (comm i 0).trans (unit i)
  have square (i) : p i i = 0 := by
    have h := inv i 0
    rwa [right] at h
  have inj (i j k) (h : p i j = p i k) : j = k := by
    simpa only [inv] using congrArg (p i) h
  have diff (i j) (a : i ≠ 0) (b : j ≠ 0) (c : i ≠ j) :
      p i j ≠ 0 ∧ p i j ≠ i ∧ p i j ≠ j := by
    refine ⟨fun h => c (inj i i j ((square i).trans h.symm)),
      fun h => b (inj i j 0 (h.trans (right i).symm)), ?_⟩
    intro h
    exact a (inj j i 0 ((comm j i).trans (h.trans (right j).symm)))
  let d := p 1 2
  have hd : d ≠ 0 ∧ d ≠ 1 ∧ d ≠ 2 := diff 1 2 (by decide) (by decide) (by decide)
  let e : Fin 6 := if d = 3 then 4 else 3
  have he : e ≠ 0 ∧ e ≠ 1 ∧ e ≠ 2 ∧ e ≠ d := by unfold e; split <;> omega
  have h₁ := diff 1 e (by decide) he.1 he.2.1.symm
  have h₂ := diff 2 e (by decide) he.1 he.2.2.1.symm
  have h₃ : p 1 e ≠ d := fun h => he.2.2.1 (inj 1 e 2 h)
  have h₄ : p 2 e ≠ d := fun h => he.2.1 (inj 2 e 1 (h.trans (comm 1 2)))
  have h₅ : p 1 e ≠ 2 := fun h => he.2.2.2 (inj 1 e d (h.trans (inv 1 2).symm))
  have h₆ : p 2 e ≠ 1 := by
    have h : p 2 d = 1 := by unfold d; rw [comm 1 2, inv]
    exact fun k => he.2.2.2 (inj 2 e d (k.trans h.symm))
  have h₇ : p 1 e ≠ p 2 e := by
    rw [comm 1 e, comm 2 e]
    exact fun k => (by decide : (1 : Fin 6) ≠ 2) (inj e 1 2 k)
  omega

-- Nonnegative integer certificates also detect a forced face.
theorem zeroFace (xs : List (Nat × Nat))
    (zero : (xs.map (fun u => u.1 * u.2)).sum = 0)
    (x : Nat × Nat) (mem : x ∈ xs) (pos : 0 < x.1) : x.2 = 0 := by
  induction xs with
  | nil => simp at mem
  | cons a xs ih =>
    simp only [List.map_cons, List.sum_cons, Nat.add_eq_zero_iff] at zero
    rcases List.mem_cons.mp mem with h | h
    · subst a
      exact (Nat.mul_eq_zero.mp zero.1).resolve_left (Nat.ne_of_gt pos)
    · exact ih zero.2 h

end Coupled811
#print axioms Coupled811.noTable
#print axioms Coupled811.zeroFace
