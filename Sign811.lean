import Threshold

/-! Integer certificate for the K5 sign inversion in stageB-20261220/RIGIDITY.md.
Bit k marks the kth edge in lexicographic order on vertices 0,...,4.
The checked quantities are |4 u_e|, 16 q, and |X_i|. -/
namespace Sign811

def gap (a b : Nat) := (a - b) + (b - a)

def check (m : Nat) : Bool :=
  let b0 := (m / 1) % 2
  let b1 := (m / 2) % 2
  let b2 := (m / 4) % 2
  let b3 := (m / 8) % 2
  let b4 := (m / 16) % 2
  let b5 := (m / 32) % 2
  let b6 := (m / 64) % 2
  let b7 := (m / 128) % 2
  let b8 := (m / 256) % 2
  let b9 := (m / 512) % 2
  let k := (b0 + b1 + b2 + b3 + b4 + b5 + b6 + b7 + b8 + b9)
  let v0 := gap (2 + 2 * (b7 + b8 + b9)) k
  let v1 := gap (2 + 2 * (b5 + b6 + b9)) k
  let v2 := gap (2 + 2 * (b4 + b6 + b8)) k
  let v3 := gap (2 + 2 * (b4 + b5 + b7)) k
  let v4 := gap (2 + 2 * (b2 + b3 + b9)) k
  let v5 := gap (2 + 2 * (b1 + b3 + b8)) k
  let v6 := gap (2 + 2 * (b1 + b2 + b7)) k
  let v7 := gap (2 + 2 * (b0 + b3 + b6)) k
  let v8 := gap (2 + 2 * (b0 + b2 + b5)) k
  let v9 := gap (2 + 2 * (b0 + b1 + b4)) k
  let s := (v0 + v1 + v2 + v3 + v4 + v5 + v6 + v7 + v8 + v9)
  let q := (v0 * v0 + v1 * v1 + v2 * v2 + v3 * v3 + v4 * v4 + v5 * v5 + v6 * v6 + v7 * v7 + v8 * v8 + v9 * v9)
  let a := v0 < 4 && v1 < 4 && v2 < 4 && v3 < 4 && v4 < 4 && v5 < 4 && v6 < 4 && v7 < 4 && v8 < 4 && v9 < 4
  let b := v0 < 3 && v1 < 3 && v2 < 3 && v3 < 3 && v4 < 3 && v5 < 3 && v6 < 3 && v7 < 3 && v8 < 3 && v9 < 3
  (!a || 8 <= s) && (!b || 20 <= s || (10 <= q &&
    14 * gap k 5 <= 3 * (q - 10) &&
    14 * gap (1 + 2 * (b0 + b1 + b2 + b3)) k <= 3 * (q - 10) &&
    14 * gap (1 + 2 * (b0 + b4 + b5 + b6)) k <= 3 * (q - 10) &&
    14 * gap (1 + 2 * (b1 + b4 + b7 + b8)) k <= 3 * (q - 10) &&
    14 * gap (1 + 2 * (b2 + b5 + b7 + b9)) k <= 3 * (q - 10) &&
    14 * gap (1 + 2 * (b3 + b6 + b8 + b9)) k <= 3 * (q - 10)))

set_option maxRecDepth 4096
set_option maxHeartbeats 8000000

theorem allMasks : (List.range 1024).all check = true := by decide +kernel

theorem signBound (m : Nat) (hm : m < 1024) : check m = true :=
  (List.all_eq_true.mp allMasks) m (List.mem_range.mpr hm)

#print axioms allMasks
#print axioms signBound
end Sign811
