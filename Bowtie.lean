namespace Erdos811
variable {V : Type} (χ : V → V → Fin 6)

def Rainbow : Prop :=
  ∃ x y z w u v : V, [x,y,z,w,u,v].Nodup ∧
    [χ x y, χ y z, χ z w, χ w u, χ u v, χ v x].Nodup

def Balanced (n : Nat) (g : Fin (6*n+1) → Fin (6*n+1) → Fin 6) : Prop :=
  (∀ x y, g x y = g y x) ∧
  ∀ x c, ((List.finRange (6*n+1)).filter fun y => decide (x ≠ y ∧ g x y = c)).length = n

def C6Question : Prop :=
  ∃ N : Nat, ∀ n ≥ N, ∀ g : Fin (6*n+1) → Fin (6*n+1) → Fin 6,
    Balanced n g → Rainbow g

def Fan (a b c d e f : Fin 6) (x y z u v : V) : Prop :=
  x ≠ y ∧ x ≠ z ∧ x ≠ u ∧ x ≠ v ∧
  χ x y = a ∧ χ y z = b ∧ χ x z = c ∧
  χ x u = d ∧ χ u v = e ∧ χ x v = f

variable {χ} {a b c d e f : Fin 6}

theorem unique_center (sym : ∀ i j, χ i j = χ j i) (free : ¬ Rainbow χ)
    (cols : [a,b,c,d,e,f].Nodup) {x w y z u v : V}
    (h : Fan χ a b c d e f x y z u v) (k : Fan χ a b c d e f w y z u v) :
    x = w := by
  apply Classical.byContradiction
  intro ne
  apply free
  refine ⟨x,y,z,w,u,v,?_,?_⟩
  · simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil,
      List.nodup_nil, not_false_eq_true, not_or] at cols ⊢
    unfold Fan at h k
    grind
  · obtain ⟨_,_,_,_,ha,hb,_,_,he,hf⟩ := h
    obtain ⟨_,_,_,_,_,_,hc,hd,_,_⟩ := k
    rw [ha,hb,sym z w,hc,hd,he,sym v x,hf]
    exact cols


noncomputable def count (xs : List V) (P : V → Prop) : Nat := by
  classical
  exact (xs.filter (fun x => decide (P x))).length

theorem bound_one (xs : List V) (P : V → Prop) (nodup : xs.Nodup)
    (h : ∀ x y, P x → P y → x = y) : count xs P ≤ 1 := by
  classical
  unfold count
  generalize he : xs.filter (fun x => decide (P x)) = ys
  have hy := nodup.filter (fun x => decide (P x))
  rw [he] at hy
  have hp : ∀ x ∈ ys, P x := by
    intro x hx
    rw [← he] at hx
    exact of_decide_eq_true (List.mem_filter.mp hx).2
  match ys with
  | [] => simp
  | [_] => simp
  | x :: y :: zs =>
    have eq := h x y (hp x (by simp)) (hp y (by simp))
    subst y
    simp at hy

def total (xs : List V) (g : V → Nat) := (xs.map g).sum

theorem total_le (xs : List V) (g : V → Nat) (b : Nat) (h : ∀ i, g i ≤ b) :
    total xs g ≤ xs.length * b := by
  unfold total
  induction xs with
  | nil => simp
  | cons i is ih =>
    simp only [List.map_cons,List.sum_cons,List.length_cons,Nat.add_mul,Nat.one_mul]
    have := h i
    omega

theorem bowtie_bound (xs : List V) (nd : xs.Nodup)
    (sym : ∀ i j, χ i j = χ j i) (free : ¬ Rainbow χ)
    (cols : [a,b,c,d,e,f].Nodup) :
    (total xs fun y => total xs fun z => total xs fun u => total xs fun v =>
      count xs fun x => Fan χ a b c d e f x y z u v) ≤ xs.length ^ 4 := by
  have eq : xs.length ^ 4 = xs.length * (xs.length * (xs.length * (xs.length * 1))) := by
    simp [Nat.pow_succ,Nat.mul_assoc]
  rw [eq]
  repeat' first | apply total_le | intro
  apply bound_one xs _ nd
  exact fun _ _ hx hw => unique_center sym free cols hx hw

#print axioms bowtie_bound
end Erdos811
