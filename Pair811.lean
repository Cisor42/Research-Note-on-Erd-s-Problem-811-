import Target811

/-! Finite implications of stageB-20261220/PAIR.md.
Masses are in units n. Split weights are twice the flow to D. -/
namespace Pair811

-- A cell with residual half to C after an even row cannot be a hole.
-- If it were, the remaining C flow would be one unit and every other
-- split sends >= half there. One more split cannot supply a unit.
theorem noHoleAfterEven (n m : Nat) (pos : 0<n)
    (need : 2 ≤ m) (atMostTwo : m ≤ 2)
    (remainingD : m*n ≤ n) : False := by
  have : m=2 := by omega
  subst m
  omega

-- A unit event is forced at a when a missing c split has zero weight.
theorem full (n u w mass : Nat) (flow : u+w=n) (missing : u=0)
    (cap : mass ≤ n) (half : w ≤ mass) : mass=n ∧ w=mass := by omega

-- X=B(r,a)=B(s,a*), Y=B(r,a*)=B(s,a).
-- q,w are the weights at a* of s,r. If the distribution on X
-- is skew, the copy on Y cannot have full weight, even for empty Y.
-- The flag says b=c. Each positive v forces its companion pure mass
-- at c* to be at least n, leaving at most n in doubled split flow.
theorem partnerEven (n q w vr vs : Nat) (flag : Bool)
    (sx : q+vs=n) (ry : w+vr=n) (copy : q<n → w<n)
    (leaf : flag=true → 0<vs → n+vr ≤ n)
    (inner : flag=false → 0<vr → 2*n-q ≤ n) :
    q=n ∧ vs=0 := by
  cases flag <;> simp at * <;> omega

-- If the remaining reverse distribution is common, its centre is
-- shared by r,s. They have no common C centre. A D centre would
-- put two disjoint unit sets inside X union Y.
theorem excludePartner (n u v m p : Nat) (flag : Bool)
    (deficit : p<n) (balance : u+m=n) (other : v+m=n)
    (zero : u=0 → p=n)
    (inner : flag=false → 0<u → n+v ≤ n)
    (reverse : flag=true → 0<v → p<n → 2*n ≤ n+m) : False := by
  cases flag <;> simp at * <;> omega

-- Two confined unit events plus the two confined pure sets cannot
-- fit in C. The same count excludes two deficient triples in D.
theorem packing (n : Nat) (pos : 0<n) (cap : 4*n ≤ 3*n) : False := by omega

-- In a nondeficient triple split flow to D equals n. The two C
-- targets have combined inflow 3n, forcing equality in all three terms.
theorem balanced (n p q splitC : Nat) (hp : n ≤ p) (hq : n ≤ q)
    (hs : n ≤ splitC) (stationary : p+q+splitC=3*n) :
    p=n ∧ q=n ∧ splitC=n := by omega

-- A hole would have two or three arriving splits. If only one
-- colour can be skew, a second even row forces a full row or the
-- three even rows exceed the budget to D.
theorem lastHole (n a b c : Nat) (strict : a<2*n)
    (evenB : b=n) (hole : a+b+c=3*n)
    (cap : 0<c → (2*n-a)+n+n ≤ 2*n) : False := by omega

end Pair811
#print axioms Pair811.noHoleAfterEven
#print axioms Pair811.full
#print axioms Pair811.partnerEven
#print axioms Pair811.excludePartner
#print axioms Pair811.packing
#print axioms Pair811.balanced
#print axioms Pair811.lastHole