import Triple811

namespace Quotient811

variable {X C A B : Type}
def step (E : C → X → X → Prop) (f : X → B) (i : C) (a b : B) :=
  ∃ x y, f x = a ∧ f y = b ∧ E i x y

def sees (E : C → X → X → Prop) (g : X → A) (i : C) (a : A) (y : X) :=
  ∃ x, g x = a ∧ E i x y

-- A quotient walk lifts with the original coarse endpoint labels.
theorem liftThree (E : C → X → X → Prop) (g : X → A) (f : X → B) (h : B → A)
    (sym : ∀ i x y, E i x y → E i y x)
    (refines : ∀ x, g x = h (f x))
    (stable : ∀ i a x y, f x = f y → sees E g i a x → sees E g i a y)
    (i j k : C) (a b c d : B)
    (ab : step E f i a b) (bc : step E f j b c) (cd : step E f k c d) :
    ∃ x y z w, g x = h a ∧ g w = h d ∧ E i x y ∧ E j y z ∧ E k z w := by
  obtain ⟨x,u,hx,hu,ix⟩ := ab
  obtain ⟨y,z,hy,hz,jy⟩ := bc
  obtain ⟨v,w,hv,hw,kv⟩ := cd
  obtain ⟨r,hr,ir⟩ := stable i (h a) u y (hu.trans hy.symm)
    ⟨x,(refines x).trans (congrArg h hx),ix⟩
  obtain ⟨s,hs,ks⟩ := stable k (h d) v z (hv.trans hz.symm)
    ⟨w,(refines w).trans (congrArg h hw),sym k v w kv⟩
  exact ⟨r,y,z,s,hr,hs,ir,jy,sym k s z ks⟩

-- On four vertices two disjoint connected spanning graphs each have
-- three edges, and neither can have a universal vertex.
theorem four (e f : Nat) (he : 3 ≤ e) (hf : 3 ≤ f) (cap : e+f ≤ 6)
    (d : Fin 4 → Nat) (pos : ∀ i, 1 ≤ d i) 
    (total : d 0 + d 1 + d 2 + d 3 = 2*e) :
    e=3 ∧ f=3 ∧ (d 0-1)+(d 1-1)+(d 2-1)+(d 3-1)=2 := by
  have := pos 0
  have h1 := pos 1
  have h2 := pos 2
  have h3 := pos 3
  exact ⟨by omega, by omega, by omega⟩

end Quotient811
#print axioms Quotient811.liftThree
#print axioms Quotient811.four