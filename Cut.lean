import Common

/-! A minimum-internal-edge cut of the three-color union supplies an internal
edge with sufficiently many cross edges of the two remaining colors. -/

namespace Cut811
open Mantel811
variable {V : Type}

private theorem minimum {T : Type} (f : T → Nat) (p : T) :
    ∃ q, ∀ r, f q ≤ f r := by
  suffices ∀ n, ∀ s, f s = n → ∃ q, ∀ r, f q ≤ f r from this _ p rfl
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro s hs
    by_cases h : ∃ r, f r < n
    · obtain ⟨r,hr⟩ := h
      exact ih (f r) hr r rfl
    · exact ⟨s, fun r => Nat.le_of_not_lt fun hh => h ⟨r,hs ▸ hh⟩⟩

private theorem zero (L : List V) : total (fun _ => 0) L = 0 := by
  induction L with
  | nil => rfl
  | cons x xs ih => simp [total, ih]

private theorem pos (L : List V) (f : V → Nat) (x : V) (hx : x ∈ L)
    (h : 0 < f x) : 0 < total f L := by
  induction L with
  | nil => simp at hx
  | cons y ys ih =>
    rw [total]
    rcases List.mem_cons.mp hx with rfl | hh
    · omega
    · have := ih hh
      omega

private theorem witness (L : List V) (f : V → Nat) (h : 0 < total f L) :
    ∃ x ∈ L, 0 < f x := by
  induction L with
  | nil => simp [total] at h
  | cons x xs ih =>
    rw [total] at h
    by_cases hx : 0 < f x
    · exact ⟨x,by simp,hx⟩
    obtain ⟨y,hy,fy⟩ := ih (by omega)
    exact ⟨y,by simp [hy],fy⟩

def deg (L : List V) (G : V → V → Bool) (p : V → Bool) (u : V) :=
  size L (fun y => p y && G u y)

private theorem row (L : List V) (G : V → V → Bool) (p : V → Bool) (u : V) :
    total (fun y => if p y then bit (G u y) else 0) L = deg L G p u := by
  unfold deg size
  congr 1
  funext y
  cases h : p y <;> simp [bit,h]

private theorem partition (L : List V) (G : V → V → Bool) (p : V → Bool) (x : V) :
    deg L G p x + deg L G (opp p) x = size L (G x) := by
  unfold deg size
  induction L with
  | nil => rfl
  | cons y ys ih =>
    simp only [total]
    cases h : p y <;> simp [opp, h, bit] at * <;> omega

private def cost (L : List V) (G : V → V → Bool) (p : V → Bool) :=
  edges L G p p + edges L G (opp p) (opp p)

private theorem invert (p : V → Bool) : opp (opp p) = p := by
  funext y
  simp [opp]

private theorem orient (L : List V) (G : V → V → Bool) (p : V → Bool)
    (n : Nat) (len : L.length = 6*n+1) :
    ∃ q, 3*n < size L q ∧ ∀ r, cost L G q ≤ cost L G r := by
  obtain ⟨q,hq⟩ := minimum (cost L G) p
  by_cases h : 3*n < size L q
  · exact ⟨q,h,hq⟩
  have := size_split L q
  refine ⟨opp q,by omega,?_⟩
  intro r
  have eq : cost L G (opp q) = cost L G q := by
    unfold cost
    rw [invert,Nat.add_comm]
  rw [eq]
  exact hq r

private theorem move (L : List V) (G : V → V → Bool) (p q : V → Bool)
    (x : V) (hp : p x = true) (hq : q x = false) (eq : ∀ y, y ≠ x → p y = q y)
    [DecidableEq V] (r : V → Bool) :
    edges L G q r + size L (fun y => decide (y=x)) * deg L G r x = edges L G p r := by
  suffices ∀ U : List V,
      total (fun u => total (fun y => if q u && r y then bit (G u y) else 0) L) U +
      size U (fun y => decide (y=x)) * deg L G r x =
      total (fun u => total (fun y => if p u && r y then bit (G u y) else 0) L) U from this L
  intro U
  unfold size
  induction U with
  | nil => simp [total]
  | cons z zs ih =>
    simp only [total, Nat.add_mul]
    by_cases h : z = x
    · subst z
      simp only [hq,hp,Bool.false_and,Bool.true_and,Bool.false_eq_true,ite_false,
        zero, decide_true]
      rw [row]
      simp only [bit, ↓reduceIte,Nat.one_mul] at *
      omega
    · simp only [eq z h, h, decide_false]
      simp only [bit, Bool.false_eq_true, ite_false, Nat.zero_mul] at *
      omega

private theorem improve (L : List V) (G : V → V → Bool) (p : V → Bool)
    (x : V) (hx : x ∈ L) (hp : p x = true) (sym : ∀ i j, G i j = G j i)
    (loop : ∀ i, G i i = false) (opt : ∀ q, cost L G p ≤ cost L G q) :
    deg L G p x ≤ deg L G (opp p) x := by
  classical
  let q : V → Bool := fun y => if y=x then false else p y
  have hq : q x = false := by simp [q]
  have eq : ∀ y, y ≠ x → p y = q y := by intro y h; simp [q,h]
  have eq' : ∀ y, y ≠ x → opp q y = opp p y := by intro y h; simp [opp, eq y h]
  have dp : deg L G q x = deg L G p x := by
    unfold deg
    congr 1
    funext y
    by_cases h : y=x
    · simp [h,loop]
    · rw [eq y h]
  have db : deg L G (opp q) x = deg L G (opp p) x := by
    unfold deg
    congr 1
    funext y
    by_cases h : y=x
    · simp [h,loop]
    · rw [eq' y h]
  have left := move L G p q x hp hq eq p
  have right := move L G p q x hp hq eq q
  rw [dp, flip L G p q sym] at right
  have a := move L G (opp q) (opp p) x (by simp [opp,hq]) (by simp [opp,hp]) eq' (opp p)
  have b := move L G (opp q) (opp p) x (by simp [opp,hq]) (by simp [opp,hp]) eq' (opp q)
  rw [db,flip L G (opp p) (opp q) sym] at b
  have o := opt q
  unfold cost at o
  apply Nat.le_of_mul_le_mul_left (a := deg L G p x) (b := deg L G (opp p) x)
    (c := size L (fun y => decide (y=x))) (by omega)
  exact pos L _ x hx (by simp [bit])

private theorem some_edge (L : List V) (G : V → V → Bool) (p : V → Bool)
    (has : 0 < edges L G p p) : ∃ u ∈ L, p u = true ∧ 0 < deg L G p u := by
  obtain ⟨u,hu,h⟩ := witness L _ has
  cases e : p u with
  | false => simp [e,zero] at h
  | true =>
    simp only [e,Bool.true_and,row] at h
    exact ⟨u,hu,e,h⟩

private theorem low (L : List V) (G : V → V → Bool) (p : V → Bool) (n : Nat)
    (has : 0 < edges L G p p) (small : 4 * edges L G p p < n^2)
    (sym : ∀ i j, G i j = G j i) :
    ∃ u ∈ L, ∃ v ∈ L, p u = true ∧ p v = true ∧ G u v = true ∧
      2 * deg L G p v ≤ n := by
  apply Classical.byContradiction
  intro bad
  have hi (u v : V) (hu : u ∈ L) (hv : v ∈ L) (a : p u = true) (b : p v = true)
      (e : G u v = true) : n ≤ 2 * deg L G p v := by
    have h : ¬ 2 * deg L G p v ≤ n := fun h => bad ⟨u,hu,v,hv,a,b,e,h⟩
    omega
  obtain ⟨u,hu,pu,du⟩ := some_edge L G p has
  obtain ⟨v,hv,h⟩ := witness L _ du
  change 0 < bit (p v && G u v) at h
  have e : p v = true ∧ G u v = true := by
    cases hp : p v <;> cases hg : G u v <;> simp_all [bit]
  have many := hi v u hv hu e.1 pu (by rw [sym]; exact e.2)
  have bound : ∀ U : List V, (∀ y ∈ U, y ∈ L) →
      deg U G p u * n ≤
      2 * total (fun y => total (fun z => if p y && p z then bit (G y z) else 0) L) U := by
    intro U
    induction U with
    | nil => simp [deg,size,total]
    | cons y ys ih =>
      intro sub
      have hy := sub y (by simp)
      have hys := ih (by intro z hz; exact sub z (by simp [hz]))
      have hr : bit (p y && G u y) * n ≤
          2 * total (fun z => if p y && p z then bit (G y z) else 0) L := by
        cases py : p y with
        | false => simp [bit]
        | true =>
          simp only [Bool.true_and, row]
          cases g : G u y with
          | false => simp [bit]
          | true => simpa [bit] using hi u y hu hy pu py g
      unfold deg size at hys ⊢
      simp only [total,Nat.add_mul,Nat.mul_add]
      exact Nat.add_le_add hr hys
  have h1 : deg L G p u * n ≤ 2 * edges L G p p := bound L (by simp)
  have h2 := Nat.mul_le_mul_right n many
  rw [Nat.mul_assoc] at h2
  rw [Nat.pow_two] at small
  omega

private theorem filtered (L : List V) (p q : V → Bool) :
    size (L.filter p) q = size L (fun u => p u && q u) := by
  unfold size
  induction L with
  | nil => rfl
  | cons u us ih =>
    cases e : p u <;> simp [e, total, bit] at * <;> exact ih

private theorem length (L : List V) (p : V → Bool) : (L.filter p).length = size L p := by
  unfold size
  induction L with
  | nil => rfl
  | cons u us ih =>
    cases e : p u <;> simp [e, total, ih, bit, Nat.add_comm] at *

private theorem restricted (L : List V) (G : V → V → Bool) (p : V → Bool) :
    Near811.pairs (L.filter p) (L.filter p) G = edges L G p p := by
  suffices ∀ U : List V, total (fun i => size (L.filter p) (G i)) (U.filter p) =
      total (fun u => total (fun y => if p u && p y then bit (G u y) else 0) L) U from this L
  intro U
  induction U with
  | nil => rfl
  | cons u us ih =>
    cases e : p u with
    | false => simp [e,total,zero,ih]
    | true =>
      simp only [List.filter_cons, e, ↓reduceIte, total, ih, Bool.true_and]
      rw [row, filtered]; rfl

end Cut811
namespace Near811
open Mantel811 Cut811

theorem find_cut {V : Type} (L : List V) (G : V → V → Bool) (n : Nat)
    (hn : 10^30 ≤ n) (len : L.length = 6*n+1) (_nd : L.Nodup)
    (sym : ∀ i j, G i j = G j i) (loop : ∀ i, G i i = false) (reg : Regular L G (3*n))
    (p : V → Bool) (small : 10^30 * (edges L G p p + edges L G (opp p) (opp p)) ≤ n^2) :
    ∃ B : List V, B.Sublist L ∧ B.length ≤ 3*n ∧ 10^25 * (3*n - B.length) ≤ n ∧
      10^25 * pairs B B G ≤ n^2 ∧ ∃ u v, u ∉ B ∧ v ∉ B ∧ G u v = true ∧
      3*n ≤ 2 * size B (G u) ∧ 5*n ≤ 2 * size B (G v) := by
  obtain ⟨q,hq,opt⟩ := orient L G p n len
  have hcost := opt p
  unfold cost at hcost
  have hsplit := size_split L q
  have hn' : 0 < n := by omega
  have hs := degree_sum L G q reg
  have ho := degree_other L G q sym reg
  have gap : 10^25 * (3*n - size L (opp q)) ≤ n := by
    have hl := Nat.mul_le_mul_right (3*n) (show 3*n ≤ size L q by omega)
    have hr := Nat.mul_le_mul_right n (show (3*n - size L (opp q)) + size L (opp q) ≤ 3*n by omega)
    rw [Nat.add_mul] at hr
    rw [Nat.mul_left_comm (size L q) 3] at hs
    rw [Nat.mul_left_comm (size L (opp q)) 3] at ho
    rw [Nat.mul_left_comm (3*n) 3, Nat.mul_left_comm (size L q) 3] at hl
    have h : (3*n - size L (opp q)) * n ≤ edges L G q q := by omega
    apply Nat.le_of_mul_le_mul_right _ hn'
    rw [Nat.mul_assoc]
    rw [Nat.pow_two] at small
    omega
  have edge := odd_cut L G q (3*n) (by omega) sym reg hq
  obtain ⟨u,hu,v,hv,pu,pv,uv,lo⟩ :=
    low L G q n (by omega) (by omega) sym
  have improveU := improve L G q u hu pu sym loop opt
  have pa := partition L G q u
  have pb := partition L G q v
  rw [reg u hu] at pa
  rw [reg v hv] at pb
  refine ⟨L.filter (opp q),List.filter_sublist,?_,?_,?_,u,v,?_,?_,uv,?_,?_⟩
  · rw [length]; omega
  · rw [length]; exact gap
  · rw [restricted]; omega
  · simp [opp,pu]
  · simp [opp,pv]
  · rw [filtered]
    change 3*n ≤ 2 * deg L G (opp q) u
    omega
  · rw [filtered]
    change 5*n ≤ 2 * deg L G (opp q) v
    omega

#print axioms find_cut
end Near811
