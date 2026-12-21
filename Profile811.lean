import Assignment811

/-! Logical soundness of the finite pruning rules in profiles.py.
The executable bitset enumeration itself is separate Python code. -/
namespace Profile811

variable {X R L : Type}

def Covers (S U : X → Prop) := ∀ x, S x → U x

structure Realized (S : X → Prop) (edge : X → X → Prop)
    (need : X → R → Prop) (witness : X → R → X → Prop)
    (loop : L → X → X → Prop) : Prop where
  together : ∀ x y, S x → S y → edge x y
  supply : ∀ x r, S x → need x r → ∃ y, S y ∧ witness x r y
  returns : ∀ l, ∃ x y, S x ∧ S y ∧ loop l x y

variable {S U : X → Prop} {edge : X → X → Prop}
    {need : X → R → Prop} {witness : X → R → X → Prop}
    {loop : L → X → X → Prop}

def keep (need : X → R → Prop) (witness : X → R → X → Prop)
    (loop : L → X → X → Prop) (U : X → Prop) (x : X) :=
  U x ∧ (∀ r, need x r → ∃ y, U y ∧ witness x r y) ∧
    (∀ l, ∃ u v, U u ∧ U v ∧ loop l u v)

theorem keep_sound (h : Realized S edge need witness loop) (hu : Covers S U) :
    Covers S (keep need witness loop U) := by
  intro x hx
  refine ⟨hu x hx, ?_, ?_⟩
  · intro r hr
    obtain ⟨y,hy,hw⟩ := h.supply x r hx hr
    exact ⟨y,hu y hy,hw⟩
  · intro l
    obtain ⟨u,v,a,b,c⟩ := h.returns l
    exact ⟨u,v,hu u a,hu v b,c⟩

-- Deleting one failed state at a time is safe, even within a sweep.
theorem single (h : Realized S edge need witness loop) (hu : Covers S U)
    (x : X) (fail : ¬keep need witness loop U x) :
    Covers S (fun y => U y ∧ y ≠ x) := by
  intro y hy
  exact ⟨hu y hy, fun eq => fail (eq ▸ keep_sound h hu y hy)⟩

-- P is any sequence of sound deletions. First restrict to partners
-- of an assumed root. If that root dies it was not realized.
theorem anchor (h : Realized S edge need witness loop) (hu : Covers S U)
    (P : (X → Prop) → X → Prop) (sound : ∀ V, Covers S V → Covers S (P V))
    (x : X) (fail : ¬P (fun y => U y ∧ edge x y) x) : ¬ S x := by
  intro hx
  exact fail (sound _ (fun y hy => ⟨hu y hy,h.together x y hx hy⟩) x hx)

-- Colour relabeling may change S. It need only preserve realizability
-- and the current candidate pool, not the original colouring.
theorem orbit (actual : (X → Prop) → Prop) (x : X)
    (dead : ∀ T, actual T → Covers T U → ¬T x)
    (sym : ∀ y, edge x y → ∀ T, actual T → Covers T U → T y →
      ∃ V, actual V ∧ Covers V U ∧ V x)
    (hs : actual S) (hu : Covers S U) :
    Covers S (fun y => U y ∧ ¬edge x y) := by
  intro y hy
  refine ⟨hu y hy,fun he => ?_⟩
  obtain ⟨V,hv,hc,hx⟩ := sym y he S hs hu hy
  exact dead V hv hc hx

-- Scaled transport: four positive pieces of total 6n. A whole row
-- cannot be supported in either of two disjoint pieces of one cell.
theorem onePiece (n a b w : Nat) (cap : w<2*n) (fit : a+b ≤ w)
    (ha : n ≤ a) (hb : n ≤ b) : False := by omega

theorem fill (a b c d x y z w : Nat)
    (ha : a ≤ x) (hb : b ≤ y) (hc : c ≤ z) (hd : d ≤ w)
    (mass : a+b+c+d=x+y+z+w) : a=x ∧ b=y ∧ c=z ∧ d=w := by omega

end Profile811
#print axioms Profile811.keep_sound
#print axioms Profile811.single
#print axioms Profile811.anchor
#print axioms Profile811.orbit
#print axioms Profile811.onePiece
#print axioms Profile811.fill