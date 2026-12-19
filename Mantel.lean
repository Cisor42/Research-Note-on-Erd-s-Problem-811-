/-!
# Finite Mantel reduction and odd-cut degree count (paper §§2.1–2.2)

Use any list V enumerating the vertices once. All edge counts below are
ordered, so internal edges count twice and triangles count six times.
The identities work even for repeated entries and loops. No step uses
a graph limit or the conjectured completion of a misplaced edge.
-/
namespace Mantel811
variable {α : Type}

def total (f : α → Nat) : List α → Nat
  | [] => 0
  | x :: xs => f x + total f xs

def bit (p : Bool) : Nat := if p then 1 else 0

def size (V : List α) (p : α → Bool) := total (fun x => bit (p x)) V

def opp (p : α → Bool) := fun x => !(p x)

def edges (V : List α) (G : α → α → Bool) (p q : α → Bool) :=
  total (fun x => total (fun y => if p x && q y then bit (G x y) else 0) V) V

def triangles (V : List α) (G : α → α → Bool) :=
  total (fun x => edges V G (G x) (G x)) V

def Regular (V : List α) (G : α → α → Bool) (d : Nat) :=
  ∀ x ∈ V, size V (G x) = d

private theorem congrTotal {f g : α → Nat} (V : List α)
    (h : ∀ x ∈ V, f x = g x) : total f V = total g V := by
  induction V with
  | nil => rfl
  | cons x xs ih =>
    simp only [total]
    rw [h x (by simp), ih (by intro y hy; exact h y (by simp [hy]))]

private theorem plus (f g : α → Nat) (V : List α) :
    total f V + total g V = total (fun x => f x + g x) V := by
  induction V with
  | nil => rfl
  | cons x xs ih => simp only [total]; omega

private theorem scale (f : α → Nat) (V : List α) (d : Nat) :
    total f V * d = total (fun x => f x * d) V := by
  induction V with
  | nil => simp [total]
  | cons x xs ih => simp only [total, Nat.add_mul, ih]

private theorem swap (f : α → α → Nat) (U V : List α) :
    total (fun x => total (f x) V) U =
      total (fun y => total (fun x => f x y) U) V := by
  induction U with
  | nil => simp only [total]
           induction V with
           | nil => rfl
           | cons y ys ih => rw [total, Nat.zero_add]; exact ih
  | cons x xs ih => simp only [total, ih, plus]

theorem size_split (V : List α) (p : α → Bool) :
    size V p + size V (opp p) = V.length := by
  unfold size
  induction V with
  | nil => rfl
  | cons x xs ih =>
    simp only [total, List.length_cons]
    have : bit (p x) + bit (opp p x) = 1 := by cases h : p x <;> simp [bit, opp, h]
    omega

theorem degree_sum (V : List α) (G : α → α → Bool) (p : α → Bool)
    {d : Nat} (h : Regular V G d) :
    edges V G p p + edges V G p (opp p) = size V p * d := by
  unfold edges size
  rw [plus, scale]
  apply congrTotal
  intro x hx
  rw [plus, ← h x hx]
  unfold size
  rw [Nat.mul_comm, scale]
  apply congrTotal
  intro y _
  cases hp : p x <;> cases hq : p y <;> simp [opp, hq, bit]

theorem flip (V : List α) (G : α → α → Bool) (p q : α → Bool)
    (sym : ∀ x y, G x y = G y x) : edges V G p q = edges V G q p := by
  unfold edges
  rw [swap]
  apply congrTotal
  intro y _
  apply congrTotal
  intro x _
  rw [sym x y, Bool.and_comm]

theorem degree_other (V : List α) (G : α → α → Bool) (p : α → Bool)
    {d : Nat} (sym : ∀ x y, G x y = G y x) (h : Regular V G d) :
    edges V G (opp p) (opp p) + edges V G p (opp p) = size V (opp p) * d := by
  have hh := degree_sum V G (opp p) h
  have eq : opp (opp p) = p := by funext x; simp [opp]
  rw [eq, flip V G (opp p) p sym] at hh
  exact hh

private theorem average (f : α → Nat) (V : List α) (h : V.length > 0) :
    ∃ x ∈ V, V.length * f x ≤ total f V := by
  have lo : ∀ (U : List α) (a : Nat), (∀ x ∈ U, a ≤ f x) →
      U.length * a ≤ total f U := by
    intro U a
    induction U with
    | nil => simp [total]
    | cons x xs ih =>
      intro hx
      have ha := hx x (by simp)
      have hb := ih (by intro y hy; exact hx y (by simp [hy]))
      simp only [List.length_cons, Nat.add_mul, Nat.one_mul, total]
      omega
  suffices ∃ x ∈ V, ∀ y ∈ V, f x ≤ f y by
    obtain ⟨x, hx, hm⟩ := this
    exact ⟨x, hx, lo V (f x) hm⟩
  induction V with
  | nil => simp at h
  | cons x xs ih =>
    by_cases e : xs = []
    · subst xs; exact ⟨x, by simp, by simp⟩
    obtain ⟨z, hz, hmin⟩ := ih (by simp [List.length_pos_iff, e])
    by_cases l : f x ≤ f z
    · refine ⟨x, by simp, ?_⟩
      intro y hy
      rcases List.mem_cons.mp hy with rfl | h'
      · exact Nat.le_refl _
      · exact Nat.le_trans l (hmin y h')
    · refine ⟨z, by simp [hz], ?_⟩
      intro y hy
      rcases List.mem_cons.mp hy with rfl | h'
      · omega
      · exact hmin y h'

/-- Exact averaging form of Theorem 2.1, with d = 3n.
The last two identities give twice the internal edge count on the other
side and the number of missing cross edges, respectively. -/
theorem mantel (V : List α) (G : α → α → Bool) (d : Nat)
    (len : V.length = 2*d + 1) (sym : ∀ x y, G x y = G y x)
    (h : Regular V G d) :
    ∃ x ∈ V, size V (G x) = d ∧ size V (opp (G x)) = d + 1 ∧
      (2*d + 1) * edges V G (G x) (G x) ≤ triangles V G ∧
      edges V G (opp (G x)) (opp (G x)) = edges V G (G x) (G x) + d ∧
      d * (d+1) - edges V G (G x) (opp (G x)) = edges V G (G x) (G x) + d := by
  obtain ⟨x, hx, bound⟩ := average (fun x => edges V G (G x) (G x)) V (by omega)
  have a := h x hx
  have b : size V (opp (G x)) = d + 1 := by
    have := size_split V (G x)
    omega
  have left := degree_sum V G (G x) h
  have right := degree_other V G (G x) sym h
  rw [a] at left
  rw [b, Nat.add_mul, Nat.one_mul] at right
  rw [len] at bound
  refine ⟨x, hx, a, b, bound, by omega, ?_⟩
  rw [Nat.mul_add, Nat.mul_one]
  omega

/-- On the larger side of any odd cut there are at least d ordered
internal edges, hence at least ⌈d/2⌉ undirected edges for simple G. -/
theorem odd_cut (V : List α) (G : α → α → Bool) (p : α → Bool) (d : Nat)
    (len : V.length = 2*d + 1) (sym : ∀ x y, G x y = G y x)
    (h : Regular V G d) (large : d < size V p) :
    d ≤ edges V G p p := by
  have s := size_split V p
  have gap := Nat.mul_le_mul_right d (show size V (opp p) + 1 ≤ size V p by omega)
  rw [Nat.add_mul, Nat.one_mul] at gap
  have := degree_other V G p sym h
  have := degree_sum V G p h
  omega

#print axioms mantel
#print axioms odd_cut
end Mantel811
