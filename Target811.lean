import Spread811

namespace Target811

-- Effective weight of the split reaching c,x versus mass of the
-- opposite split.  The same other mass b appears in both equations.
theorem opposite (n r w b u ex ey px py : Nat)
    (fx : w+b+2*ex+2*px = 12000*n)
    (fy : u+b+2*ey+2*py = 12000*n)
    (xlo : 4000*n ≤ px+r) (xhi : px ≤ 4000*n+r)
    (ylo : 4000*n ≤ py+r) (yhi : py ≤ 4000*n+r)
    (bx : ex ≤ r) (byy : ey ≤ r) :
    w ≤ u+6*r ∧ u ≤ w+6*r := by omega

-- The companion inclusions and the two opposite bounds close a chain.
-- h is the integrated excess above a half on the first split.
theorem chain (r x y u v w t h : Nat)
    (forward : x ≤ v) (backward : y ≤ u)
    (iw : u ≤ w+6*r) (jt : v ≤ t+6*r)
    (jhalf : t ≤ y) (ihalf : w+2*h=x) : h ≤ 6*r := by omega

-- Local weighted bound for one unordered pair. The budgets f,g
-- are the positive opposite deficit, target surplus and omitted flow.
theorem cost (x y u v w t h k f g : Nat)
    (first : x ≤ v) (second : y ≤ u)
    (iw : u ≤ w+2*f) (jt : v ≤ t+2*g)
    (xi : w+2*h=x) (yj : t+2*k=y) : h+k ≤ f+g := by omega

theorem charge (n w b u ex ey px py deficit surplus : Nat)
    (fx : w+b+2*ex+2*px = 12000*n)
    (fy : u+b+2*ey+2*py = 12000*n)
    (sx : px ≤ 4000*n+surplus) (dy : 4000*n ≤ py+deficit) :
    u ≤ w+2*(deficit+surplus+ex) := by omega

-- Sum the incident bounds on the nonisolated colours of a triple,
-- padding by zeros. u,v,w are the three opposite masses.
theorem incident (x y z u v w h k l f g j : Nat)
    (cover : x+y+z ≤ u+v+w)
    (i1 : u+2*h ≤ x+2*f) (i2 : v+2*k ≤ y+2*g)
    (i3 : w+2*l ≤ z+2*j) : h+k+l ≤ f+g+j := by omega

-- In a two-edge star the two leaves can both send to the centre.
theorem star (x y z u v w : Nat)
    (centre : y+z ≤ u) (left : x ≤ v) (_right : x ≤ w) :
    x+y+z ≤ u+v+w := by omega
-- Units of 1/300 of a 24000-unit model.
theorem totalLoss (n r rc rd surplus omitted z : Nat)
    (small : r ≤ n) (partition : rc+rd ≤ r) (s : surplus ≤ rd)
    (e : omitted ≤ r+rd) (cover : z ≤ 2*rc+surplus+omitted) :
    z ≤ 4*n ∧ 1000*z+r ≤ 6003*n ∧ 2*z+4*r ≤ 12*n := by omega
-- a is the mass where a colour is the larger parallel contributor.
-- Its signed flow differs from a by at most twice the rounding loss
-- plus the exceptional mass. The three other targets cost 3*r.
theorem restored (n r d a z rejected loss u : Int)
    (small : r ≤ n) (zl : 0 ≤ loss) (zh : z ≤ 4*n)
    (lo : a-2*z-4*r ≤ d) (hi : d+2*loss ≤ a+2*z+4*r)
    (rl : 0 ≤ rejected) (ul : rejected-loss ≤ u) (uh : u ≤ 6003*n) :
    let pure := 1200000*n-d+a-rejected
    pure ≤ 1200024*n ∧ 1199988*n ≤ pure+u ∧
      pure+u ≤ 1206027*n := by
  dsimp
  omega

end Target811
#print axioms Target811.opposite
#print axioms Target811.chain

#print axioms Target811.cost
#print axioms Target811.charge
#print axioms Target811.incident
#print axioms Target811.star
#print axioms Target811.totalLoss
#print axioms Target811.restored