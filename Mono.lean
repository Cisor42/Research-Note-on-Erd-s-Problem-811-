import Common

/-!
# Extracting many monochromatic three-step walks

Count the walks by their middle edge. Discard middle edges whose first
or second endpoint has low degree. No iterative trimming is required.
-/
namespace Near811
open Mantel811

variable {V : Type}

private theorem mono {U : List V} {f g : V → Nat} (h : ∀ i ∈ U, f i ≤ g i) :
    total f U ≤ total g U := by
  induction U with
  | nil => exact Nat.le_refl _
  | cons x xs ih =>
    exact Nat.add_le_add (h x (by simp)) (ih (fun i hi => h i (by simp [hi])))

private theorem same {U : List V} {f g : V → Nat} (h : ∀ i ∈ U, f i = g i) :
    total f U = total g U := by
  exact Nat.le_antisymm (mono (fun i hi => Nat.le_of_eq (h i hi)))
    (mono (fun i hi => Nat.le_of_eq (h i hi).symm))

private theorem mul (d : Nat) (U : List V) (f : V → Nat) :
    d * total f U = total (fun i => d * f i) U := by
  induction U with
  | nil => simp [total]
  | cons i is ih => simp only [total, Nat.mul_add, ih]

private theorem add (U : List V) (f g : V → Nat) :
    total f U + total g U = total (fun i => f i + g i) U := by
  induction U with
  | nil => rfl
  | cons i is ih => simp only [total]; omega

private theorem const (d : Nat) (U : List V) :
    total (fun _ => d) U = U.length * d := by
  induction U with
  | nil => simp [total]
  | cons i is ih => simp only [total, List.length_cons, Nat.add_mul, Nat.one_mul, ih]; omega

private theorem upper {U : List V} {f : V → Nat} {d : Nat} (h : ∀ i ∈ U, f i ≤ d) :
    total f U ≤ U.length * d := by
  rw [← const]
  exact mono h

private theorem swap (U W : List V) (f : V → V → Nat) :
    total (fun i => total (f i) W) U =
    total (fun j => total (fun i => f i j) U) W := by
  induction U with
  | nil => simp [total, const]
  | cons i is ih => simp only [total, ih, add]

private theorem swap4 (U W A B : List V) (f : V → V → V → V → Nat) :
    total (fun x => total (fun y => total (fun a => total (f x y a) B) A) W) U =
    total (fun a => total (fun b => total (fun x => total (fun y => f x y a b) W) U) B) A := by
  calc
    _ = total (fun x => total (fun a =>
        total (fun b => total (fun y => f x y a b) W) B) A) U := by
      apply same; intro x _
      rw [swap W A]
      apply same; intro a _
      rw [swap W B]
    _ = _ := by
      rw [swap U A]
      apply same; intro a _
      rw [swap U B]


private def rect (U W : List V) (f : V → V → Nat) :=
  total (fun i => total (f i) W) U

private theorem rect_add (U W : List V) (f g : V → V → Nat) :
    rect U W f + rect U W g = rect U W (fun i j => f i j + g i j) := by
  unfold rect
  simp only [add]

private theorem rect_mul (d : Nat) (U W : List V) (f : V → V → Nat) :
    d * rect U W f = rect U W (fun i j => d * f i j) := by
  unfold rect
  simp only [mul]

private theorem rect_le {U W : List V} {f g : V → V → Nat}
    (h : ∀ i ∈ U, ∀ j ∈ W, f i j ≤ g i j) : rect U W f ≤ rect U W g :=
  mono (fun i hi => mono (h i hi))

private theorem low (U W : List V) (F : V → V → Nat) (n : Nat) :
    10000 * rect U W (fun i j => if 10000 * total (F i) W < n then F i j else 0) ≤ U.length * n := by
  unfold rect
  rw [mul]
  apply upper
  intro i _
  by_cases h : 10000 * total (F i) W < n
  · simpa [h] using Nat.le_of_lt h
  · simp [h, const]

private def p3 (X Y : List V) (F : V → V → Nat) (x y : V) :=
  rect Y X (fun a b => F x a * F b a * F b y)

private theorem middle (X Y : List V) (F : V → V → Nat) :
    rect X Y (p3 X Y F) = rect X Y (fun b a =>
      F b a * total (F b) Y * total (fun x => F x a) X) := by
  unfold p3 rect
  rw [swap4, swap Y X]
  apply same; intro b _
  apply same; intro a _
  dsimp only
  rw [mul]
  apply same; intro x _
  rw [Nat.mul_comm _ (F x a), ← Nat.mul_assoc, mul]

private theorem many (X Y : List V) (F : V → V → Nat) (n : Nat)
    (lx : X.length ≤ 3*n) (ly : Y.length ≤ 3*n)
    (dense : n^2 ≤ 1000 * rect X Y F) :
    n^4 ≤ 250000000000 * rect X Y (p3 X Y F) := by
  let R := fun i j => if 10000 * total (F i) Y < n then F i j else 0
  let C := fun i j => if 10000 * total (fun x => F x j) X < n then F i j else 0
  have lr : 10000 * rect X Y R ≤ 3*n^2 := by
    apply Nat.le_trans (low X Y F n)
    simpa only [Nat.pow_two, Nat.mul_assoc] using Nat.mul_le_mul_right n lx
  have lc : 10000 * rect X Y C ≤ 3*n^2 := by
    have h := low Y X (fun i j => F j i) n
    unfold rect at h
    rw [swap Y X] at h
    apply Nat.le_trans h
    simpa only [Nat.pow_two, Nat.mul_assoc] using Nat.mul_le_mul_right n ly
  have bound : n^2 * rect X Y F ≤
      100000000 * rect X Y (p3 X Y F) + n^2 * rect X Y R + n^2 * rect X Y C := by
    rw [middle]
    simp only [rect_mul, rect_add]
    apply rect_le
    intro i _ j _
    dsimp only [R,C]
    split
    · omega
    split
    · omega
    next hr hc =>
      have h := Nat.mul_le_mul_right (F i j)
        (Nat.mul_le_mul (Nat.le_of_not_gt hr) (Nat.le_of_not_gt hc))
      simpa only [Nat.pow_two, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm, Nat.add_zero,
        Nat.mul_zero, show 100000000 = 10000 * 10000 by rfl] using h
  have a := Nat.mul_le_mul_left (n^2) lr
  have b := Nat.mul_le_mul_left (n^2) lc
  have c := Nat.mul_le_mul_left (n^2) dense
  rw [Nat.mul_left_comm _ 10000, Nat.mul_left_comm _ 3] at a b
  rw [Nat.mul_left_comm _ 1000] at c
  rw [show n^4 = n^2*n^2 by simp [Nat.pow_succ, Nat.mul_assoc]]
  omega

private theorem sub {U W : List V} {f : V → Nat} (h : U.Sublist W) :
    total f U ≤ total f W := by
  induction h with
  | slnil => exact Nat.le_refl _
  | cons _ _ ih => rw [total]; omega
  | cons_cons _ _ ih => exact Nat.add_le_add_left ih _

private theorem diag [DecidableEq V] (x : V) (Y : List V) (h : Y.Nodup) (d : Nat) :
    total (fun y => if x = y then d else 0) Y ≤ d := by
  induction Y with
  | nil => simp [total]
  | cons y ys ih =>
    rw [List.nodup_cons] at h
    rw [total]
    by_cases hy : x = y
    · subst y
      have hz : total (fun z => if x = z then d else 0) ys = total (fun _ => 0) ys := by
        apply same; intro z hz
        have ne : x ≠ z := by intro he; rw [← he] at hz; exact h.1 hz
        simp [ne]
      simp [hz, const]
    · simpa [hy] using ih h.2

private theorem off_diag (X Y : List V) (n : Nat) (f : V → V → Nat)
    (hn : 10^20 ≤ n) (lx : X.length ≤ 3*n) (ly : Y.length ≤ 3*n)
    (nd : Y.Nodup) (cap : ∀ x y, f x y ≤ 9 * n^2)
    (h : n^4 ≤ 250000000000 * rect X Y f) :
    ∃ x ∈ X, ∃ y ∈ Y, x ≠ y ∧ n^2 ≤ 10^16 * f x y := by
  classical
  apply Classical.byContradiction
  intro bad
  have bound : 10^16 * rect X Y f ≤ 10 * n^4 := by
    unfold rect
    rw [mul]
    have row : ∀ x ∈ X, 10^16 * total (f x) Y ≤ 3*n^3 + 10^16 * (9*n^2) := by
      intro x hx
      rw [mul]
      have h1 : total (fun i => 10^16 * f x i) Y ≤
          total (fun _ => n^2) Y + total (fun i => if x = i then 10^16 * (9*n^2) else 0) Y := by
        rw [add]
        apply mono
        intro y hy
        by_cases e : x = y
        · rw [ite_eq_left e]
          exact Nat.le_trans (Nat.mul_le_mul_left _ (cap x y)) (Nat.le_add_left _ _)
        · have hb : ¬ n^2 ≤ 10^16 * f x y := fun hh => bad ⟨x,hx,y,hy,e,hh⟩
          rw [ite_eq_right e, Nat.add_zero]
          omega
      apply Nat.le_trans h1
      apply Nat.add_le_add _ (diag x Y nd _)
      rw [const]
      simpa [Nat.pow_succ, Nat.mul_assoc] using Nat.mul_le_mul_right (n*n) ly
    apply Nat.le_trans (upper row)
    apply Nat.le_trans (Nat.mul_le_mul_right _ lx)
    have hc : 270000000000000000 ≤ n := by omega
    have hn' := Nat.mul_le_mul_right (n^3) hc
    rw [show n*n^3 = n^4 by simp [Nat.pow_succ,Nat.mul_assoc]] at hn'
    rw [Nat.mul_add, show 3*n*(3*n^3) = 9*n^4 by
          simp only [Nat.pow_succ, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm,
            show 9 = 3*3 by rfl],
        show 3*n*(10^16 * (9*n^2)) = 270000000000000000 * n^3 by
          rw [show 270000000000000000 = 3*(10^16*9) by rfl]
          simp only [Nat.pow_succ _ 2, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]]
    omega
  have : 0 < n^4 := Nat.pow_pos (by omega)
  omega

theorem dense_walk (B X Y : List V) (M : V → V → Bool) (n : Nat)
    (hn : 10^20 ≤ n) (len : B.length ≤ 3*n) (nd : B.Nodup)
    (sx : X.Sublist B) (sy : Y.Sublist B) (sym : ∀ i j, M i j = M j i)
    (dense : n^2 ≤ 1000 * pairs X Y M) :
    ∃ x ∈ X, ∃ y ∈ Y, x ≠ y ∧ n^2 ≤ 10^16 * pairs B B (fun i j => M x i && M i j && M j y) := by
  let F := fun i j => bit (M i j)
  have lx := Nat.le_trans sx.length_le len
  have ly := Nat.le_trans sy.length_le len
  have eq (x y : V) : p3 X Y F x y = pairs Y X (fun i j => M x i && M i j && M j y) := by
    apply same; intro i _
    apply same; intro j _
    dsimp only [F]
    rw [sym j i]
    cases M x i <;> cases M i j <;> cases M j y <;> rfl
  have cap (x y : V) : p3 X Y F x y ≤ 9 * n^2 := by
    rw [eq]
    have h : ∀ i ∈ Y, size X (fun j => M x i && M i j && M j y) ≤ X.length * 1 := by
      intro i _
      apply upper
      intro j _
      unfold bit
      split <;> omega
    apply Nat.le_trans (upper h)
    rw [Nat.mul_one]
    simpa only [Nat.pow_two, show 9 = 3*3 by rfl, Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
      using Nat.mul_le_mul ly lx
  obtain ⟨x,hx,y,hy,ne,h⟩ := off_diag X Y n (p3 X Y F) hn lx ly (nd.sublist sy) cap
    (many X Y F n lx ly dense)
  refine ⟨x,hx,y,hy,ne,?_⟩
  rw [eq] at h
  apply Nat.le_trans h
  apply Nat.mul_le_mul_left
  unfold pairs
  apply Nat.le_trans (sub sy)
  apply mono
  intro i _
  exact sub sx

#print axioms dense_walk
end Near811
