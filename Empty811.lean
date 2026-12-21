import Sparse811

namespace Empty811

-- Each weight is the mass at one centre, in common integer units.
-- A full single on D in the second triple leaves its other two
-- colours with equal, positive weights on C if C is active.
theorem otherPair (r s l a b c n : Nat)
    (hr : r+a=n) (hs : s+b=n) (hl : l+c=n)
    (eq : r=s) (full : l=n) (active : 0<a+b+c) :
    c=0 ∧ 0<a ∧ 0<b := by omega

-- A confined set of size 2n must overlap another such set in its cell.
theorem overlap (n shared : Nat) (pos : 0<n)
    (cap : 2*n+2*n ≤ 3*n+shared) : 0<shared := by omega

-- In a four-cell space with distinct d,d',t,e all cells are occupied.
theorem packed (d d' t e x : Fin 4)
    (dd : d ≠ d') (dt : d ≠ t) (de : d ≠ e)
    (dt' : d' ≠ t) (de' : d' ≠ e) (te : t ≠ e) :
    x=d ∨ x=d' ∨ x=t ∨ x=e := by omega

-- If a D label is missed then both X and Y are confined.
-- Either one targeting D would instead be unconfined.
theorem dichotomy (d d' t e : Fin 4) (dd : d ≠ d') (te : t ≠ e)
    (conf : Prop)
    (miss : ∀ a, (a=d ∨ a=d') → a≠t → a≠e → conf)
    (outside : conf → t≠d ∧ t≠d' ∧ e≠d ∧ e≠d')
    (space : conf → ∃ x : Fin 4, x≠d ∧ x≠d' ∧ x≠t ∧ x≠e) :
    (t=d ∧ e=d') ∨ (t=d' ∧ e=d) := by
  have hn : ¬conf := by
    intro h
    obtain ⟨a,b,c,f⟩ := outside h
    obtain ⟨x,i,j,k,l⟩ := space h
    rcases packed d d' t e x dd a.symm c.symm b.symm f.symm te with u|u|u|u
    · exact i u
    · exact j u
    · exact k u
    · exact l u
  have h := miss d (.inl rfl)
  have g := miss d' (.inr rfl)
  have u : d=t ∨ d=e := by
    by_cases z : d=t
    · exact .inl z
    · exact .inr (Classical.byContradiction fun w => hn (h z w))
  have v : d'=t ∨ d'=e := by
    by_cases z : d'=t
    · exact .inl z
    · exact .inr (Classical.byContradiction fun w => hn (g z w))
  omega

end Empty811
#print axioms Empty811.otherPair
#print axioms Empty811.overlap
#print axioms Empty811.packed
#print axioms Empty811.dichotomy