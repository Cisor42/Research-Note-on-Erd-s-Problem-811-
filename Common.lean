import Reduction
namespace Near811
open Mantel811
def pairs {V : Type} (X Y : List V) (M : V → V → Bool) :=
  total (fun i => size Y (M i)) X
end Near811
