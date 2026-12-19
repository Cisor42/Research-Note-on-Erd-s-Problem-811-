import Mantel

/-! Counting forms of the corrected reachability and link identities. -/
namespace Local811
open Mantel811
variable {A B : Type}

private theorem add (L : List A) (f g : A → Nat) :
    total (fun x => f x + g x) L = total f L + total g L := by
  induction L with
  | nil => rfl
  | cons x xs ih => simp only [total,ih]; omega

private theorem zero (L : List A) : total (fun _ => 0) L = 0 := by
  induction L <;> simp_all [total]

private theorem swap (L : List A) (K : List B) (f : A → B → Nat) :
    total (fun x => total (f x) K) L = total (fun y => total (fun x => f x y) L) K := by
  induction L with
  | nil => simp [total,zero]
  | cons x xs ih => simp only [total,ih,add]

private theorem cap (L : List A) (f : A → Nat) (d : Nat) (h : ∀ x ∈ L, f x ≤ d) :
    total f L ≤ L.length*d := by
  induction L with
  | nil => simp [total]
  | cons x xs ih =>
    have := h x (by simp)
    have := ih (fun i hi => h i (by simp [hi]))
    rw [total,List.length_cons,Nat.add_mul,Nat.one_mul]
    omega

/-- Rows index (last color, predecessor) pairs. K lists reachable targets.
Each row sends d units. Each column accepts at most k*d units. -/
theorem step_up (L : List A) (K : List B) (f : A → B → Nat) (k d : Nat)
    (pos : 0 < d) (row : ∀ x ∈ L, total (f x) K = d)
    (col : ∀ y ∈ K, total (fun x => f x y) L ≤ k*d) :
    L.length ≤ K.length*k := by
  have eq : total (fun x => total (f x) K) L = L.length*d := by
    clear col
    induction L with
    | nil => simp [total]
    | cons x xs ih =>
      rw [total,row x (by simp),ih (fun y hy => row y (by simp [hy])),
        List.length_cons,Nat.add_mul,Nat.one_mul,Nat.add_comm]
  apply Nat.le_of_mul_le_mul_right _ pos
  rw [← eq,swap,Nat.mul_assoc]
  exact cap K _ _ col

/-- For a fixed base edge of color c, p and q flag c-spokes.
Allowed encodes the diagonal and ordered link edges outside c. -/
theorem link (L : List A) (p q allowed : A → Bool) (d : Nat)
    (hp : size L p = d) (hq : size L q = d)
    (support : ∀ x ∈ L, allowed x = true ↔ p x = false ∧ q x = false) :
    size L allowed + 2*d = L.length + size L (fun x => p x && q x) := by
  have h : size L allowed + size L p + size L q =
      L.length + size L (fun x => p x && q x) := by
    clear hp hq
    unfold size
    induction L with
    | nil => rfl
    | cons x xs ih =>
      have e := support x (by simp)
      have := ih (fun y hy => support y (by simp [hy]))
      have localEq : bit (allowed x) + bit (p x) + bit (q x) = 1 + bit (p x && q x) := by
        revert e
        generalize allowed x = a
        generalize p x = b
        generalize q x = c
        cases a <;> cases b <;> cases c <;> decide
      simp only [total,List.length_cons] at this ⊢
      omega
  omega

#print axioms step_up
#print axioms link
end Local811
