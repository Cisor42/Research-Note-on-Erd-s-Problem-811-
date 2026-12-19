import Cut
import Mono
import Path
import Select
import Spokes

namespace Near811
open Erdos811 Mantel811
variable {n : Nat}

private theorem close_cycle (g : Vert n → Vert n → Fin 6) (hg : Balanced n g)
    (a b c r s : Fin 6) (B : List (Vert n)) (u v x y i j : Vert n)
    (hu : u ∉ B) (hv : v ∉ B) (hx : x ∈ B) (hy : y ∈ B) (hi : i ∈ B) (hj : j ∈ B)
    (ne : x ≠ y) (edge : union3 g a b c u v = true)
    (hr : r = a ∨ r = b ∨ r = c) (hs : s = a ∨ s = b ∨ s = c)
    (cols : [g u v,r,s].Nodup) (rx : g u x = r) (sy : g v y = s)
    (p : rest g a b c x i = true) (q : rest g a b c i j = true)
    (t : rest g a b c j y = true) (rain : [g x i,g i j,g j y].Nodup) :
    Rainbow g := by
  refine ⟨u,x,i,j,y,v,?_,?_⟩
  · have sym := hg.1
    simp [rest,union3] at edge p q t
    simp at rain ⊢
    have := sym i j
    grind
  · rw [rx,hg.1 y v,sy,hg.1 v u]
    simp [rest,union3] at edge p q t
    simp at cols rain ⊢
    grind

/-- Any cut with few internal edges of a three-color union suffices. -/
theorem near_cut (g : Vert n → Vert n → Fin 6) (hg : Balanced n g)
    (hn : 10^30 ≤ n) (a b c : Fin 6) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
    (p : Vert n → Bool)
    (small : let L := List.finRange (6*n+1)
             let G := union3 g a b c
             10^30 * (edges L G p p + edges L G (opp p) (opp p)) ≤ n^2) :
    Rainbow g := by
  let L := List.finRange (6*n+1)
  let G := union3 g a b c
  let T := rest g a b c
  have sym (x y) : G x y = G y x := by
    unfold G union3
    rw [hg.1 x y]
    by_cases h : x = y
    · subst y; rfl
    simp [h,Ne.symm h]
  have st (x y) : T x y = T y x := by
    change (!(decide (x = y) || G x y)) = (!(decide (y = x) || G y x))
    rw [sym x y]
    by_cases h : x = y
    · subst y; rfl
    simp [h,Ne.symm h]
  have reg : Regular L G (3*n) := by
    intro x _
    unfold G L
    rw [degree3 g a b c ab ac bc,hg.2 x a,hg.2 x b,hg.2 x c]
    omega
  obtain ⟨B,sub,len,near,few,u,v,hu,hv,edge,du,dv⟩ :=
    find_cut L G n hn List.length_finRange (List.nodup_finRange _) sym
      (by intro i; simp [G,union3]) reg p small
  obtain ⟨r,s,hr,hs,cols,lr,ls⟩ := spokes g hg B sub a b c ab ac bc u v hu hv edge du dv
  have nd := sub.nodup (List.nodup_finRange _)
  have miss := missing_bound g a b c B nd len hn few
  let X := B.filter fun x => decide (g u x = r)
  let Y := B.filter fun y => decide (g v y = s)
  have sx : X.Sublist B := List.filter_sublist
  have sy : Y.Sublist B := List.filter_sublist
  have sx' : (goodPart T B X n).Sublist B := List.Sublist.trans List.filter_sublist sx
  have sy' : (goodPart T B Y n).Sublist B := List.Sublist.trans List.filter_sublist sy
  obtain ⟨d,dense⟩ := dense_shade T g B _ _ n sx' sy'
    (good_large T B X n hn sx lr miss) (good_large T B Y n hn sy ls miss) miss
  have sm (i j) : shade T g d i j = shade T g d j i := by
    unfold shade
    rw [st i j,hg.1 i j]
  obtain ⟨x,hx,y,hy,ne,many⟩ := dense_walk B _ _ _ n (by omega) len nd sx' sy' sm dense
  simp only [goodPart,X,Y,List.mem_filter,decide_eq_true_eq] at hx hy
  have gy : 10^19 * size B (fun i => !(T i y)) ≤ n := by
    simpa only [st y] using hy.2
  obtain ⟨i,hi,j,hj,h1,h2,h3,rain⟩ := rainbow_path g hg B sub T (shade T g d)
    (by intro i; simp [T,rest]) d (by simp [shade]) x y ne hn len near miss hx.2 gy many
  exact close_cycle g hg a b c r s B u v x y i j hu hv hx.1.1 hy.1.1 hi hj ne edge
    hr hs cols hx.1.2 hy.1.2 h1 h2 h3 rain

theorem completion : Completion := by
  refine ⟨10^30,by decide,10^30,?_⟩
  intro n hn g hg a b c ab ac bc x G h
  apply near_cut g hg hn a b c ab ac bc (union3 g a b c x)
  unfold errors at h
  dsimp only [G] at h
  omega

theorem from_sparse (h : SparseTriple) : C6Question :=
  conditional_resolution h completion

/-- Every triple in a large counterexample has positive ordered triangle density. -/
theorem triangle_floor (g : Vert n → Vert n → Fin 6) (hg : Balanced n g)
    (hn : 10^31 ≤ n) (free : ¬ Rainbow g)
    (a b c : Fin 6) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    n^3 < 10^30 * triangles (List.finRange (6*n+1)) (union3 g a b c) := by
  obtain ⟨x,_,_,_,avg,inside,_⟩ := balanced_mantel g hg a b c ab ac bc
  apply Nat.lt_of_not_ge
  intro h
  apply free
  apply near_cut g hg (by omega) a b c ab ac bc (union3 g a b c x)
  dsimp only
  rw [inside]
  have h₁ := Nat.le_trans (Nat.mul_le_mul_left (10^30) avg) h
  have h₂ := Nat.mul_le_mul_right n hn
  rw [Nat.pow_succ n 2, Nat.add_mul, Nat.one_mul, Nat.mul_assoc 6] at h₁
  rw [Nat.pow_two] at h₁ ⊢
  rw [Nat.mul_comm (n*n) n] at h₁
  have h₃ := Nat.mul_le_mul_left n h₂
  rw [Nat.mul_left_comm n (10^31)] at h₃
  apply Nat.le_of_mul_le_mul_left _ (show 0 < n by omega)
  simp only [Nat.mul_add, Nat.mul_left_comm n (10^30), Nat.mul_left_comm n 3]
  omega

#print axioms triangle_floor
#print axioms near_cut
#print axioms completion
#print axioms from_sparse
end Near811
