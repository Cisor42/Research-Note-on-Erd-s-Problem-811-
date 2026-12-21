import Empty811

namespace Gap811

-- One interval index per colour, using a dummy index for no hit.
theorem missing (l : List Nat) (n : Nat) (h : l.length ≤ n) :
    ∃ i, i ≤ n ∧ i ∉ l := by
  induction n generalizing l with
  | zero =>
    have hl : l = [] := List.eq_nil_of_length_eq_zero (by omega)
    exact ⟨0, Nat.le_refl _, by simp [hl]⟩
  | succ n ih =>
    by_cases hit : n+1 ∈ l
    · obtain ⟨i,hi,miss⟩ := ih (l.erase (n+1)) (by
        rw [List.length_erase_of_mem hit]; omega)
      exact ⟨i,by omega,fun m => miss
        ((List.mem_erase_of_ne (show i ≠ n+1 by omega)).mpr m)⟩
    · exact ⟨n+1, Nat.le_refl _, hit⟩

-- Integer masses in any common scaling n of the 24000-unit model.
theorem bounds (n p b a c : Nat) (lo : 3999*n ≤ p) (hi : p+5*(3999*n) ≤ 24000*n)
    (bad : b ≤ 24*n) (flow : 2*p+2*b+a+c=12000*n) :
    p ≤ 4005*n ∧ 3942*n ≤ a+c ∧ a+c ≤ 4002*n := by omega

theorem sameClass (n g a b t : Nat)
    (a1 : 3942*n ≤ a+t) (a2 : a+t ≤ 4002*n)
    (b1 : 3942*n ≤ b+t) (b2 : b+t ≤ 4002*n)
    (ga : a ≤ g ∨ g+60*n < a) (gb : b ≤ g ∨ g+60*n < b) :
    (a ≤ g ↔ b ≤ g) := by omega

theorem extremes (n g a b t : Nat) (gh : g ≤ 560*n)
    (small : a ≤ g) (near : b ≤ a+60*n) (sum : 3942*n ≤ b+t)
    (pos : 0<n) :
    b ≤ 620*n ∧ 3322*n ≤ t ∧ 6000*n < 2*t ∧ g+60*n < t := by omega

-- A pure row cannot return from the wrong pair, except on leak sets.
-- x is the source mass, u the mass outside, v the bad endpoint mass,
-- and w the reverse flow from pure endpoints.
theorem returnImpossible (n x u v w : Nat) (big : 260*n < x)
    (src : u ≤ 20*n) (dst : v ≤ 24*n+20*n) (rev : w ≤ 10*n)
    (balance : x ≤ u+2*(v+w)) : False := by omega

-- In the missed-target argument at most two small split events and
-- the bad set can avoid a pure return for one colour.
theorem missed (n p splitMass : Nat) (pos : 0<n) (upper : p ≤ 4005*n)
    (small : splitMass ≤ 2*(620*n)+24*n)
    (overlap : 8000*n ≤ p+splitMass) : False := by omega

-- Perturb each cell by at most five units. m is the sum of good
-- split masses reaching one cell. Their probabilities need not agree.
theorem perturb (n p b w m : Nat) (lo : 3999*n ≤ p) (hi : p ≤ 4005*n)
    (bad : b ≤ 24*n) (wl : 5995*n ≤ w) (wu : w ≤ 6005*n)
    (fl : 4000*(p+b)+1995*m ≤ 4000*w)
    (fu : 4000*w ≤ 4000*(p+b)+2005*m) :
    3922*n ≤ m ∧ m ≤ 4023*n := by omega

theorem wideClass (n g a b t : Nat)
    (a1 : 3922*n ≤ a+t) (a2 : a+t ≤ 4023*n)
    (b1 : 3922*n ≤ b+t) (b2 : b+t ≤ 4023*n)
    (ga : a ≤ g ∨ g+101*n < a) (gb : b ≤ g ∨ g+101*n < b) :
    (a ≤ g ↔ b ≤ g) := by omega

theorem widePacking (n m : Nat) (pos : 0<n) (big : 3922*n ≤ m+907*n) :
    3015*n ≤ m ∧ 6005*n < 2*m ∧ 3*(907*n) < m ∧
    4005*n+20*n < m+1995*n ∧ 2*(907*n)+24*n < 3995*n := by omega

theorem wideReturn (n x u v w : Nat) (big : 301*n < x)
    (src : u ≤ 20*n) (dst : v ≤ 44*n) (rev : w ≤ 10*n)
    (balance : 1995*x ≤ 1995*u+4000*(v+w)) : False := by omega

end Gap811
#print axioms Gap811.perturb
#print axioms Gap811.wideClass
#print axioms Gap811.widePacking
#print axioms Gap811.wideReturn
#print axioms Gap811.missing
#print axioms Gap811.bounds
#print axioms Gap811.sameClass
#print axioms Gap811.extremes
#print axioms Gap811.returnImpossible
#print axioms Gap811.missed