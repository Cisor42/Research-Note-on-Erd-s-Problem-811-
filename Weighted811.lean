import Rooted811

/-! Two-level separation for finite sets of scores. Probability averages are
used only through monotonicity and preservation of constants. -/
namespace Weighted811

variable {A : Type} [LE A] [Add A] [Zero A]

structure Mean (I : Type) (A : Type) [LE A] where
  avg : (I → A) → A
  const : ∀ a, avg (fun _ => a) = a
  mono : ∀ f g, (∀ i, f i ≤ g i) → avg f ≤ avg g

omit [Add A] [Zero A] in
theorem Mean.lower {I : Type} (m : Mean I A) (f : I → A) (a : A)
    (h : ∀ i, a ≤ f i) : a ≤ m.avg f := by
  have k := m.mono (fun _ => a) f h
  rw [m.const] at k
  exact k

def total {S : Type} (f : S → A) : List S → A
  | [] => 0
  | i :: is => f i + total f is

-- P indexes admissible outer permutations and Q p s the allowed
-- inner permutations for row s under p. The bound may be negative.
theorem separate {P S : Type} {Q : P → S → Type}
    (leRefl : ∀ a : A, a ≤ a)
    (trans : ∀ a b c : A, a ≤ b → b ≤ c → a ≤ c)
    (addMono : ∀ a b c d : A, a ≤ b → c ≤ d → a+c ≤ b+d)
    (outer : Mean P A) (inner : ∀ p s, Mean (Q p s) A)
    (score : ∀ p s, Q p s → A) (bound : P → S → A) (rows : List S)
    (low target : A) (strict : ¬ low ≤ target)
    (cell : ∀ p s q, bound p s ≤ score p s q)
    (gap : ∀ p, low ≤ total (bound p) rows) :
    outer.avg (fun p => total (fun s => (inner p s).avg (score p s)) rows)
      ≠ target := by
  intro eq
  apply strict
  rw [← eq]
  apply outer.lower
  intro p
  apply trans _ _ _ (gap p)
  clear gap eq
  induction rows with
  | nil => exact leRefl _
  | cons s ss ih =>
    exact addMono _ _ _ _ ((inner p s).lower _ _ (cell p s)) ih

-- Row masks in the last round, one per orbit representative.
def terminal : List (List Nat) :=
  [[1,0,0,0,0,0], [1,4,2,0,0,0], [1,0,2,2,0,0], [1,8,16,0,0,0],
   [1,0,0,0,0,0], [1,4,0,0,4,0], [1,0,0,0,0,0], [1,0,0,0,0,0]]

theorem emptyRow (r : List Nat) (h : r ∈ terminal) : r[5]? = some 0 := by
  have k : ∀ v ∈ terminal, v[5]? = some 0 := by decide
  exact k r h

end Weighted811
#print axioms Weighted811.separate
#print axioms Weighted811.emptyRow
