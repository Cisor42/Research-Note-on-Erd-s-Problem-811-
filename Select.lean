import Common
namespace Near811
open Mantel811
open Erdos811 (Vert union3)
variable {V : Type}

private theorem sumSub (f : V → Nat) {X B : List V} (h : X.Sublist B) :
    total f X ≤ total f B := by
  induction h with
  | slnil => exact Nat.le_refl _
  | cons a _ ih => simp only [total]; omega
  | cons_cons a _ ih => simp only [total]; omega

private theorem pairsSub (M : V → V → Bool) {X Y B : List V}
    (hx : X.Sublist B) (hy : Y.Sublist B) : pairs X Y M ≤ pairs B B M := by
  apply Nat.le_trans (sumSub (fun i => size Y (M i)) hx)
  suffices ∀ L : List V, pairs L Y M ≤ pairs L B M from this B
  intro L
  unfold pairs
  induction L with
  | nil => exact Nat.le_refl _
  | cons i L ih =>
    rw [total, total]
    exact Nat.add_le_add (sumSub _ hy) ih

private theorem one_diag [DecidableEq V] (x : V) (L : List V) (nd : L.Nodup)
    (f : V → Bool) : size L (fun y => decide (x = y) || f y) ≤ size L f + 1 := by
  unfold size
  induction L with
  | nil => simp [total]
  | cons i L ih =>
    rw [List.nodup_cons] at nd
    rw [total, total]
    by_cases e : x = i
    · subst i
      have he : total (fun y => bit (decide (x = y) || f y)) L = size L f := by
        have aux : ∀ K : List V, x ∉ K →
            total (fun y => bit (decide (x = y) || f y)) K = total (fun y => bit (f y)) K := by
          intro K
          induction K with
          | nil => intro; rfl
          | cons y K h =>
            simp only [List.mem_cons,not_or]
            intro hk
            simp [total,hk.1,h hk.2]
        exact aux L nd.1
      unfold size at he
      rw [he]
      simp [bit]
      omega
    · simpa [e, Nat.add_assoc] using Nat.add_le_add_left (ih nd.2) (bit (f i))

def rest {n : Nat} (g : Vert n → Vert n → Fin 6) (a b c : Fin 6) (x y : Vert n) :=
  !(decide (x = y) || union3 g a b c x y)

theorem missing_bound {n : Nat} (g : Vert n → Vert n → Fin 6)
    (a b c : Fin 6) (B : List (Vert n)) (nd : B.Nodup)
    (len : B.length ≤ 3*n) (hn : 10^30 ≤ n)
    (few : 10^25 * pairs B B (union3 g a b c) ≤ n^2) :
    10^24 * pairs B B (fun i j => !(rest g a b c i j)) ≤ n^2 := by
  have h : ∀ L : List (Vert n), pairs L B (fun i j => !(rest g a b c i j)) ≤
      pairs L B (union3 g a b c) + L.length := by
    intro L
    simp only [pairs, rest, Bool.not_not]
    induction L with
    | nil => simp [total]
    | cons i L ih =>
      rw [total, total,List.length_cons]
      have := one_diag i B nd (union3 g a b c i)
      omega
  have hh := h B
  have hn' := Nat.mul_le_mul_right n hn
  rw [Nat.pow_two] at few ⊢
  omega

def goodPart (T : V → V → Bool) (B X : List V) (n : Nat) :=
  X.filter fun x => decide (10^19 * size B (fun i => !(T x i)) ≤ n)

theorem good_large (T : V → V → Bool) (B X : List V) (n : Nat)
    (hn : 10^30 ≤ n) (sub : X.Sublist B) (large : n ≤ 4 * X.length)
    (few : 10^24 * pairs B B (fun i j => !(T i j)) ≤ n^2) :
    n ≤ 5 * (goodPart T B X n).length := by
  let m := fun x => size B (fun i => !(T x i))
  have h : ∀ L : List V, L.length * n ≤
      (goodPart T B L n).length * n + 10^19 * total m L := by
    intro L
    unfold goodPart
    induction L with
    | nil => simp
    | cons x L ih =>
      rw [List.filter_cons,List.length_cons, Nat.add_mul, Nat.one_mul, total,Nat.mul_add]
      change (L.length*n+n ≤ (if decide (10^19 * m x ≤ n) then
        x :: L.filter _ else L.filter _).length * n + _)
      split
      · rw [List.length_cons,Nat.add_mul,Nat.one_mul]; omega
      · rename_i hh
        simp at hh
        omega
  have hx := h X
  have hs := sumSub m sub
  change 10^24 * total m B ≤ n^2 at few
  have hl := Nat.mul_le_mul_right n large
  rw [Nat.pow_two] at few
  apply Nat.le_of_mul_le_mul_right _ (show 0 < n by omega)
  rw [Nat.mul_assoc]
  rw [Nat.mul_assoc] at hl
  omega

def shade (T : V → V → Bool) (g : V → V → Fin 6) (d : Fin 6) (i j : V) :=
  T i j && decide (g i j = d)

theorem dense_shade (T : V → V → Bool) (g : V → V → Fin 6)
    (B X Y : List V) (n : Nat) (subx : X.Sublist B) (suby : Y.Sublist B)
    (lx : n ≤ 5*X.length) (ly : n ≤ 5*Y.length)
    (few : 10^24 * pairs B B (fun i j => !(T i j)) ≤ n^2) :
    ∃ d, n^2 ≤ 1000 * pairs X Y (shade T g d) := by
  have row (i : V) : Y.length = size Y (fun j => !(T i j)) +
      size Y (shade T g 0 i) + size Y (shade T g 1 i) + size Y (shade T g 2 i) + size Y (shade T g 3 i) + size Y (shade T g 4 i) + size Y (shade T g 5 i) := by
    clear suby ly
    induction Y with
    | nil => rfl
    | cons j Y ih =>
      have h : 1 = bit (!(T i j)) + bit (shade T g 0 i j) + bit (shade T g 1 i j) + bit (shade T g 2 i j) + bit (shade T g 3 i j) + bit (shade T g 4 i j) + bit (shade T g 5 i j) := by
        unfold shade
        generalize T i j = t
        generalize g i j = c
        revert t c
        decide
      simp only [size,total,List.length_cons] at ih ⊢
      omega
  have all : X.length * Y.length = pairs X Y (fun i j => !(T i j)) +
      pairs X Y (shade T g 0) + pairs X Y (shade T g 1) + pairs X Y (shade T g 2) + pairs X Y (shade T g 3) + pairs X Y (shade T g 4) + pairs X Y (shade T g 5) := by
    clear subx lx
    induction X with
    | nil => simp [pairs,total]
    | cons i X ih =>
      simp only [pairs,total,List.length_cons,Nat.add_mul,Nat.one_mul] at ih ⊢
      have := row i
      omega
  have cap := pairsSub (fun i j => !(T i j)) subx suby
  have lo := Nat.mul_le_mul lx ly
  rw [Nat.mul_assoc, Nat.mul_left_comm X.length 5, ← Nat.pow_two] at lo
  apply Classical.byContradiction
  intro h
  have bad (d : Fin 6) := Nat.lt_of_not_le (fun hd => h ⟨d,hd⟩)
  have h0 := bad 0
  have h1 := bad 1
  have h2 := bad 2
  have h3 := bad 3
  have h4 := bad 4
  have h5 := bad 5
  omega
end Near811
