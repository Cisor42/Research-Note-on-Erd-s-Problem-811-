import Threshold
import LocalSeven811

namespace CutTriangle811
open Mantel811
open Erdos811 (Vert union3)
variable {X : Type}

private theorem mono (L : List X) (f g : X → Nat) (h : ∀ x, f x ≤ g x) :
    total f L ≤ total g L := by
  induction L with
  | nil => exact Nat.le_refl _
  | cons x L ih => exact Nat.add_le_add (h x) ih

private theorem plus (L : List X) (f g : X → Nat) :
    total (fun x => f x + g x) L = total f L + total g L := by
  induction L with
  | nil => rfl
  | cons x L ih => simp only [total, ih]; omega

private theorem constSum (L : List X) (n : Nat) :
    total (fun _ => n) L = L.length*n := by
  induction L with
  | nil => simp [total]
  | cons x L ih => simp only [total, ih, List.length_cons, Nat.succ_mul]; omega

private theorem scale (L : List X) (f : X → Nat) (n : Nat) :
    total (fun x => n*f x) L = n*total f L := by
  induction L with
  | nil => simp [total]
  | cons x L ih => simp only [total, ih, Nat.mul_add]

def same (G : X → X → Bool) (p : X → Bool) (x y : X) : Nat :=
  if p x = p y then bit (G x y) else 0

def wrong (L : List X) (G : X → X → Bool) (p : X → Bool) :=
  total (fun x => total (same G p x) L) L

theorem triangles_le (L : List X) (G : X → X → Bool) (p : X → Bool) :
    triangles L G ≤ 3*(L.length*wrong L G p) := by
  let I := same G p
  have step : ∀ x y z, (if G x y && G x z then bit (G y z) else 0) ≤
      I x y + I x z + I y z := by
    intro x y z
    simp only [I, same, bit]
    cases p x <;> cases p y <;> cases p z <;>
      cases G x y <;> cases G x z <;> cases G y z <;> decide
  calc
    _ ≤ total (fun x => total (fun y =>
        total (fun z => I x y + I x z + I y z) L) L) L := by
      unfold triangles edges
      apply mono
      intro x
      apply mono
      intro y
      exact mono _ _ _ (step x y)
    _ = _ := by
      simp only [plus, constSum, scale, wrong, I]
      omega

-- The finite count needed in the existential conclusion of OneThreshold.
theorem threshold {n : Nat} (hn : 1 ≤ n) (g : Vert n → Vert n → Fin 6)
    (a b c : Fin 6) (p : Vert n → Bool)
    (h : 10^36 * wrong (List.finRange (6*n+1)) (union3 g a b c) p ≤
          93 * (6*n+1)^2) :
    10^30 * triangles (List.finRange (6*n+1)) (union3 g a b c) ≤ n^3 := by
  have ht := triangles_le (List.finRange (6*n+1)) (union3 g a b c) p
  rw [List.length_finRange] at ht
  have hc := Nat.pow_le_pow_left (show 6*n+1 ≤ 7*n by omega) 3
  rw [Nat.mul_pow] at hc
  have hm := Nat.mul_le_mul_left (6*n+1) h
  rw [Nat.mul_left_comm _ (10^36), Nat.mul_left_comm _ 93, ← Nat.pow_succ'] at hm
  change _ ≤ 93 * (6*n+1)^3 at hm
  omega

-- This conclusion uses the repository's existing finite theorem directly.
theorem wrong_floor {n : Nat} (g : Vert n → Vert n → Fin 6)
    (hg : Erdos811.Balanced n g) (hn : 10^31 ≤ n)
    (free : ¬ Erdos811.Rainbow g) (a b c : Fin 6)
    (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) (p : Vert n → Bool) :
    93 * (6*n+1)^2 <
      10^36 * wrong (List.finRange (6*n+1)) (union3 g a b c) p := by
  apply Nat.lt_of_not_ge
  intro h
  exact Nat.not_le_of_lt (Near811.triangle_floor g hg hn free a b c ab ac bc)
    (threshold (by omega) g a b c p h)

end CutTriangle811
#print axioms CutTriangle811.triangles_le
#print axioms CutTriangle811.threshold
#print axioms CutTriangle811.wrong_floor
