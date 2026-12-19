import Init

/-!
# Rainbow walks in three colors

Fix two endpoints. The weight of a color word is the number of walks with
that word, allowing repeated vertices. We prove the counting identity for
arbitrary natural weights. The regular specialization assumes the marginal
counts explicitly, so does not require a matrix library.
-/

namespace Walk811

inductive Color where
  | a | b | c

open Color

abbrev Weight := Color → Color → Color → Nat

def sum3 (f : Color → Nat) : Nat := f a + f b + f c

def total (w : Weight) : Nat :=
  sum3 fun i => sum3 fun j => sum3 fun k => w i j k

def rainbow (w : Weight) : Nat :=
  w a b c + w a c b + w b a c + w b c a + w c a b + w c b a

def mono (w : Weight) : Nat := sum3 fun i => w i i i

def repeated (w : Weight) (i : Color) : Nat :=
  (sum3 fun k => w i i k) + (sum3 fun j => w i j i) + (sum3 fun j => w j i i)

/-- Each monochromatic walk appears three times among the excluded terms. -/
theorem inclusion_exclusion (w : Weight) :
    rainbow w + sum3 (repeated w) = total w + 2 * mono w := by
  unfold rainbow total mono
  simp only [sum3, repeated]
  omega

/-- For each repeated color, the three choices of repeated positions
each contribute d² in the regular all-ones model. -/
theorem exact_walks (w : Weight) (d : Nat)
    (all : total w = 9 * (d * d))
    (first : ∀ i, (sum3 fun k => w i i k) = d * d)
    (outer : ∀ i, (sum3 fun j => w i j i) = d * d)
    (last : ∀ i, (sum3 fun j => w j i i) = d * d) :
    rainbow w = 2 * mono w := by
  have r (i : Color) : repeated w i = 3 * (d * d) := by
    unfold repeated
    rw [first, outer, last]
    omega
  have h := inclusion_exclusion w
  rw [all, sum3, r, r, r] at h
  omega

end Walk811


#print axioms Walk811.inclusion_exclusion
#print axioms Walk811.exact_walks

/-- Numerical last step of the near-cut repair. N is n^4, B is 9*n^2*|X|*|Y|.
The combinatorial estimates are explicit hypotheses. -/
theorem Walk811.surplus (w : Walk811.Weight) (N B collisions : Nat)
    (positive : 0 < N)
    (lost : 1000000000000 * B ≤ 1000000000000 * Walk811.total w + 153 * N)
    (repeatBound : Walk811.sum3 (Walk811.repeated w) ≤ B)
    (many : N ≤ 288000000 * Walk811.mono w)
    (bad : 1000000000000 * collisions ≤ 162 * N) :
    collisions < Walk811.rainbow w := by
  have := Walk811.inclusion_exclusion w
  omega

#print axioms Walk811.surplus
