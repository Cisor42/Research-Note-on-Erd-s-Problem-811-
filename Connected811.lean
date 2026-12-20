import Mixed811

/-! Finite sign transport in CONNECTED.md. A true bit is a negative sign.
The analytic extraction of the witnesses is not formalized here. -/
namespace Connected811

def parity : List Bool → Bool
  | [] => false
  | b :: bs => xor b (parity bs)

/-- The sign at each interior edge is the change of the sign seen from
vertex zero. The list contains the actual interior edge signs. -/
inductive Transport : Bool → List Bool → Bool → Prop
  | empty (a : Bool) : Transport a [] a
  | step {a b c e : Bool} {es : List Bool}
      (eqn : xor a b = e) (tail : Transport b es c) :
      Transport a (e :: es) c

theorem telescope {a c : Bool} {es : List Bool} (h : Transport a es c) :
    parity es = xor a c := by
  induction h with
  | empty a => cases a <;> rfl
  | @step a b c e es eqn _ ih =>
    rw [parity, ih, ← eqn, Mixed811.triangle]

/-- a=B(0,1), c=B(0,k-1), t=B(1,k-1). The remaining two edge
relations close a path of *arbitrary* length. -/
theorem noNegative {a c t first last : Bool} {es : List Bool}
    (h : Transport a es c)
    (left : xor c t = first) (right : xor t a = last) :
    parity (first :: (es ++ [last])) = false := by
  have appendOne (l : List Bool) :
      parity (l ++ [last]) = xor (parity l) last := by
    induction l with
    | nil => cases last <;> rfl
    | cons b bs ih =>
      simp only [List.cons_append, parity, ih]
      cases b <;> cases parity bs <;> cases last <;> rfl
  rw [parity, appendOne, telescope h, ← left, ← right]
  cases a <;> cases c <;> cases t <;> rfl

/-- Integer mass version of the final equal-degree contradiction. -/
theorem capacity (n b c : Nat) (hn : 0 < n)
    (hb : 2*n ≤ b) (hc : 2*n ≤ c) (disjoint : b+c ≤ 3*n) : False := by
  omega

#print axioms telescope
#print axioms noNegative
#print axioms capacity
end Connected811
