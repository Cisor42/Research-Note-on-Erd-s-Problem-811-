import Gap811

namespace Spread811

-- Units for probabilities are 2*n. Two rows reach c with total
-- probability 3/2. Neither can give a full residual half to the
-- other side. Hence the third row's half cannot be shared with them.
theorem parallel (n a b : Nat) (total : a+b=3*n)
    (ha : a<2*n) (hb : b<2*n) :
    n<a ∧ n<b ∧ (2*n-a)+(2*n-b)=n ∧ 2*n-a<n ∧ 2*n-b<n := by omega

-- If i is one of these two rows, subtract its signed contribution
-- from the single-hole imbalance. Otherwise it contributes zero.
theorem remainder (n a : Nat) (ha : n<a) (hb : a<2*n) :
    2*n-(a-(2*n-a))=2*(2*n-a) ∧ 2*(2*n-a) ≤ 2*n := by omega

-- Outside the one-hole stratum there are m holes off c. The
-- distinguished colour contributes at most one to the imbalance.
theorem several (m u z : Int) (hm : 1 ≤ m) (hu : 0 ≤ u) (hz : z ≤ 1) :
    -(2*m) ≤ u-m-z := by omega

-- Masses below are in hundredths of a 24000-unit model, scaled by n.
-- r is the other positive deficit, l the surplus at c from other
-- colours, s the integrated signed remainder on the one-hole stratum.
theorem budget (n r l s leak rejected ext : Nat)
    (small : r ≤ n) (balance : s+l ≤ r+2*r) (err : leak ≤ s)
    (cut : rejected ≤ 500*s) (other : ext ≤ r) :
    leak ≤ 3*n ∧ l ≤ 3*n ∧ rejected+ext ≤ 1501*n ∧
    l+leak+ext ≤ 4*n := by omega

-- p includes the enlarged pure set and flow on discarded rows.
theorem sums (n p a b : Nat)
    (lo : 400000*n ≤ p+4*n) (hi : p ≤ 401504*n)
    (fl : 2*p+a+b ≤ 1200000*n+6*n)
    (fu : 1200000*n ≤ 2*p+a+b+6*n) :
    394200*n ≤ a+b ∧ a+b ≤ 400200*n := by omega

-- If a source cell has at least one unit, reverse leakage costs
-- at most 120 units of available support there.
theorem twoCells (n a b s : Nat) (pos : 0<n)
    (split : s ≤ 1264*n) (left : 4000*n ≤ a+s+120*n)
    (right : 4000*n ≤ b+s+120*n) (cap : a+b+s ≤ 4005*n) :
    False := by omega

theorem outward (n x u v w : Nat) (big : 260*n < x)
    (src : u ≤ 20*n) (dst : v ≤ 24*n+20*n) (rev : w ≤ 11*n)
    (flow : 499*x ≤ 499*u+1000*(v+w)) : False := by omega

-- Ignore all three entries of G at c. On the single-hole stratum
-- the parallel pair has one colour in each triple. Elsewhere H
-- contributes at worst minus three per point.
theorem groupBudget (n r s surplus z bad ext : Nat)
    (small : r ≤ n) (bal : s+surplus ≤ r+3*r) (skew : s=2*z)
    (cut : bad ≤ 1000*z) (other : ext ≤ r) :
    z ≤ 2*n ∧ surplus ≤ 4*n ∧ bad+ext ≤ 2001*n := by omega

-- Signed deficit d at c, active mass a of the G member of the
-- parallel pair, and loss z on its rows. The other three target
-- terms together and the exceptional stratum cost at most 4*n.
theorem corrected (n d a z rejected loss u : Int)
    (zl : 0 ≤ z) (zh : z ≤ 2*n)
    (lo : a-2*z-4*n ≤ d) (hi : d ≤ a-2*z+4*n)
    (rl : 0 ≤ rejected) (lh : loss ≤ z)
    (ul : rejected-loss ≤ u) (uh : u ≤ 2001*n) :
    let pure := 400000*n-d+a-rejected
    pure ≤ 400008*n ∧ 399996*n ≤ pure+u ∧ pure+u ≤ 402009*n := by
  dsimp
  omega

theorem groupSums (n p a b : Nat) (lo : 399996*n ≤ p) (hi : p ≤ 402009*n)
    (fl : 2*p+a+b ≤ 1200000*n+4*n)
    (fu : 1200000*n ≤ 2*p+a+b+4*n) :
    394200*n ≤ a+b ∧ a+b ≤ 400200*n := by omega

end Spread811
#print axioms Spread811.groupBudget
#print axioms Spread811.corrected
#print axioms Spread811.groupSums
#print axioms Spread811.parallel
#print axioms Spread811.remainder
#print axioms Spread811.several
#print axioms Spread811.budget
#print axioms Spread811.sums
#print axioms Spread811.twoCells
#print axioms Spread811.outward