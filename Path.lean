import Common

/-!
Endpoint version of the three-step estimate. We count ordered pairs of
interior vertices. The equal-color losses are bounded directly by one
color degree per row or column, without requiring a regular restriction.
-/
namespace Near811
open Erdos811 Mantel811
namespace PathCount

variable {α : Type}

private theorem add (L : List α) (f g : α → Nat) :
    Mantel811.total (fun i => f i + g i) L = Mantel811.total f L + Mantel811.total g L := by
  induction L with
  | nil => rfl
  | cons a l ih => simp only [Mantel811.total, ih]; omega

private theorem constant (L : List α) (n : Nat) :
    Mantel811.total (fun _ => n) L = L.length * n := by
  induction L with
  | nil => simp [Mantel811.total]
  | cons a l ih => simp [Mantel811.total, ih, Nat.add_mul, Nat.add_comm]

private theorem factor (L : List α) (f : α → Nat) (n : Nat) :
    Mantel811.total (fun i => n * f i) L = n * Mantel811.total f L := by
  induction L with
  | nil => simp [Mantel811.total]
  | cons a l ih => simp only [Mantel811.total, ih, Nat.mul_add]

private theorem swap (U V : List α) (f : α → α → Nat) :
    Mantel811.total (fun x => Mantel811.total (f x) V) U =
      Mantel811.total (fun y => Mantel811.total (fun x => f x y) U) V := by
  induction U with
  | nil => simp [Mantel811.total, constant]
  | cons x xs ih => simp only [Mantel811.total, ih, add]

private theorem mono (L : List α) {f g : α → Nat} (h : ∀ i ∈ L, f i ≤ g i) :
    Mantel811.total f L ≤ Mantel811.total g L := by
  induction L with
  | nil => exact Nat.le_refl _
  | cons i l ih =>
    exact Nat.add_le_add (h i (by simp)) (ih fun j hj => h j (by simp [hj]))

private theorem filter_len (B : List α) (p : α → Bool) :
    size B p = (B.filter p).length := by
  unfold size
  induction B with
  | nil => rfl
  | cons i b ih => rw [Mantel811.total, ih]; cases hi : p i <;> simp [hi, bit, Nat.add_comm]

variable {n : Nat} {g : Vert n → Vert n → Fin 6}

private def hit (g : Vert n → Vert n → Fin 6) (u : Vert n) (c : Fin 6) (v : Vert n) :=
  bit (decide (u ≠ v ∧ g u v = c))

private theorem hits (hg : Balanced n g) (B : List (Vert n)) (nd : B.Nodup)
    (u : Vert n) (c : Fin 6) : Mantel811.total (hit g u c) B ≤ n := by
  let p := fun v => decide (u ≠ v ∧ g u v = c)
  have h : (B.filter p).length ≤ ((List.finRange (6*n+1)).filter p).length := by
    apply List.Nodup.length_le_of_subset (nd.filter p)
    intro v hv
    exact List.mem_filter.mpr ⟨List.mem_finRange _, (List.mem_filter.mp hv).2⟩
  change size B p ≤ n
  rw [filter_len]
  exact Nat.le_trans h (Nat.le_of_eq (hg.2 u c))

private theorem repeat_bound (hg : Balanced n g) (B : List (Vert n)) (nd : B.Nodup)
    (u : Vert n → Vert n) (c : Vert n → Fin 6) :
    Mantel811.total (fun i => Mantel811.total (hit g (u i) (c i)) B) B ≤ B.length * n := by
  rw [← constant]
  exact mono B (fun i _ => hits hg B nd (u i) (c i))

private theorem per_pair (hg : Balanced n g) (T M : Vert n → Vert n → Bool)
    (loop : ∀ i, T i i = false) (d : Fin 6)
    (hm : ∀ i j, M i j = true → T i j = true ∧ g i j = d)
    (x y i j : Vert n)
    (bad : ¬ (T x i = true ∧ T i j = true ∧ T j y = true ∧ [g x i,g i j,g j y].Nodup)) :
    1 + 2 * bit (M x i && M i j && M j y) ≤
      bit (!(T x i)) + bit (!(T i j)) + bit (!(T j y)) +
      hit g i (g x i) j + hit g y (g x i) j + hit g j (g j y) i := by
  have sym := hg.1
  have hi : T i j = true → i ≠ j := by intro h he; subst j; simp [loop] at h
  have hj : T j y = true → y ≠ j := by intro h he; subst y; simp [loop] at h
  have z : M x i && M i j && M j y = true →
      hit g i (g x i) j = 1 ∧ hit g y (g x i) j = 1 ∧ hit g j (g j y) i = 1 := by
    simp only [Bool.and_eq_true]
    rintro ⟨⟨h₁,h₂⟩,h₃⟩
    obtain ⟨_,hx⟩ := hm _ _ h₁
    obtain ⟨hij,hi'⟩ := hm _ _ h₂
    obtain ⟨hjy,hj'⟩ := hm _ _ h₃
    simp [hit,bit,hi hij,Ne.symm (hi hij),hj hjy,hx,hi',hj',sym y j,sym j i]
  by_cases h : (M x i && M i j && M j y) = true
  · obtain ⟨e,f,k⟩ := z h
    rw [e,f,k,h]
    simp only [bit,ite_true]
    omega
  have zero : bit (M x i && M i j && M j y) = 0 := by simp [bit,h]
  rw [zero]
  by_cases h₁ : T x i = true
  · by_cases h₂ : T i j = true
    · by_cases h₃ : T j y = true
      · simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, List.nodup_nil] at bad
        by_cases a : g x i = g i j
        · have e : hit g i (g x i) j = 1 := by simp [hit,bit,hi h₂,a]
          omega
        by_cases b : g x i = g j y
        · have e : hit g y (g x i) j = 1 := by simp [hit,bit,hj h₃,b,sym y j]
          omega
        have c : g i j = g j y := by grind
        have e : hit g j (g j y) i = 1 := by simp [hit,bit,Ne.symm (hi h₂),sym j i,c]
        omega
      · have e : bit (!(T j y)) = 1 := by simp [bit,h₃]
        omega
    · have e : bit (!(T i j)) = 1 := by simp [bit,h₂]
      omega
  · have e : bit (!(T x i)) = 1 := by simp [bit,h₁]
    omega

private theorem bound (g : Vert n → Vert n → Fin 6) (hg : Balanced n g)
    (B : List (Vert n)) (nd : B.Nodup) (T M : Vert n → Vert n → Bool)
    (loop : ∀ i, T i i = false) (d : Fin 6)
    (hm : ∀ i j, M i j = true → T i j = true ∧ g i j = d) (x y : Vert n)
    (bad : ¬ ∃ i ∈ B, ∃ j ∈ B, T x i = true ∧ T i j = true ∧ T j y = true ∧
      [g x i,g i j,g j y].Nodup) :
    B.length * B.length + 2 * pairs B B (fun i j => M x i && M i j && M j y) ≤
      B.length * size B (fun i => !(T x i)) + pairs B B (fun i j => !(T i j)) +
      B.length * size B (fun j => !(T j y)) + 3 * (B.length * n) := by
  have h := mono B (f := fun i => Mantel811.total
    (fun j => 1 + 2 * bit (M x i && M i j && M j y)) B)
    (g := fun i => Mantel811.total (fun j =>
      bit (!(T x i)) + bit (!(T i j)) + bit (!(T j y)) +
      hit g i (g x i) j + hit g y (g x i) j + hit g j (g j y) i) B)
    (fun i hi => mono B fun j hj =>
      per_pair hg T M loop d hm x y i j fun hp => bad ⟨i,hi,j,hj,hp⟩)
  simp only [add,constant,Nat.mul_one,factor] at h
  have h₁ := repeat_bound hg B nd (fun i => i) (g x)
  have h₂ := repeat_bound hg B nd (fun _ => y) (g x)
  have h₃ := repeat_bound hg B nd (fun j => j) (fun j => g j y)
  rw [swap B B (fun i j => hit g j (g j y) i)] at h
  unfold pairs size
  change Mantel811.total (fun j => Mantel811.total (fun i => hit g j (g j y) i) B) B ≤ B.length * n at h₃
  dsimp only at *
  omega

private theorem surplus (n m u v w p : Nat)
    (hn : 10^30 ≤ n) (len : m ≤ 3*n) (near : 10^25 * (3*n - m) ≤ n)
    (miss : 10^24 * w ≤ n^2) (gx : 10^19 * u ≤ n) (gy : 10^19 * v ≤ n)
    (many : n^2 ≤ 10^16 * p) :
    m*u + w + m*v + 3*(m*n) < m*m + 2*p := by
  have scale (k a : Nat) (h : k*a ≤ n) : k*(m*a) ≤ 3*(n*n) := by
    have t := Nat.mul_le_mul len h
    rw [Nat.mul_left_comm, Nat.mul_assoc 3] at t
    exact t
  have h₁ := scale _ _ gx
  have h₂ := scale _ _ gy
  have h₃ := scale _ _ near
  rw [Nat.mul_sub, Nat.mul_left_comm m 3] at h₃
  have hp := Nat.mul_pos (show 0 < n by omega) (show 0 < n by omega)
  simp only [Nat.pow_two] at miss many
  omega
end PathCount

open PathCount
theorem rainbow_path {n : Nat} (g : Vert n → Vert n → Fin 6) (hg : Balanced n g)
    (B : List (Vert n)) (sub : B.Sublist (List.finRange (6*n+1)))
    (T M : Vert n → Vert n → Bool) (loop : ∀ i, T i i = false) (d : Fin 6)
    (hm : ∀ i j, M i j = true → T i j = true ∧ g i j = d) (x y : Vert n) (_hne : x ≠ y)
    (hn : 10^30 ≤ n) (len : B.length ≤ 3*n) (near : 10^25 * (3*n - B.length) ≤ n)
    (miss : 10^24 * pairs B B (fun i j => !(T i j)) ≤ n^2)
    (gx : 10^19 * size B (fun i => !(T x i)) ≤ n)
    (gy : 10^19 * size B (fun i => !(T i y)) ≤ n)
    (many : n^2 ≤ 10^16 * pairs B B (fun i j => M x i && M i j && M j y)) :
    ∃ i ∈ B, ∃ j ∈ B, T x i = true ∧ T i j = true ∧ T j y = true ∧ [g x i,g i j,g j y].Nodup := by
  apply Classical.byContradiction
  intro bad
  have h := bound g hg B (sub.nodup (List.nodup_finRange _)) T M loop d hm x y bad
  exact Nat.not_le.mpr (surplus n B.length _ _ _ _ hn len near miss gx gy many) h

#print axioms rainbow_path
end Near811
