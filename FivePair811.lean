import Coupled811

namespace FivePair811

-- At equality all three directed choices of last letter attain their caps.
theorem splitCap (a b c q : Nat) (ha : a ≤ q) (hb : b ≤ q) (hc : c ≤ q)
    (full : a+b+c = 3*q) : a=q ∧ b=q ∧ c=q := by omega

-- Six classes each need at least one sixth of the total mass.
theorem partition (a b c d e f q : Nat)
    (total : a+b+c+d+e+f=q) (ha : q ≤ 6*a) (hb : q ≤ 6*b) (hc : q ≤ 6*c)
    (hd : q ≤ 6*d) (he : q ≤ 6*e) (hf : q ≤ 6*f) :
    6*a=q ∧ 6*b=q ∧ 6*c=q ∧ 6*d=q ∧ 6*e=q ∧ 6*f=q := by omega

-- Equality fixes the whole mass on a set of measure one sixth.
theorem saturate (inside outside q : Nat) (full : inside=q)
    (total : inside+outside=q) : outside=0 := by omega

theorem mark (triple repeated rest q : Nat) (hit : 0 < repeated)
    (sum : triple+repeated+rest=q) : triple < q := by omega
end FivePair811
#print axioms FivePair811.splitCap
#print axioms FivePair811.partition
#print axioms FivePair811.saturate
#print axioms FivePair811.mark
