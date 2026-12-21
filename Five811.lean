import Profile811

namespace Five811

def sub (a b c d e f g h i j : Prop) : Prop :=
  (a → f) ∧ (b → g) ∧ (c → h) ∧ (d → i) ∧ (e → j)
def compatible (a b c d e f g h i j : Prop) : Prop :=
  ¬ sub a b c d e f g h i j ∧ ¬ sub f g h i j a b c d e ∧
  ((a ∧ f) ∨ (b ∧ g) ∨ (c ∧ h) ∨ (d ∧ i) ∨ (e ∧ j) ↔
    (¬a ∧ ¬f) ∨ (¬b ∧ ¬g) ∨ (¬c ∧ ¬h) ∨ (¬d ∧ ¬i) ∨ (¬e ∧ ¬j))

set_option maxHeartbeats 5000000
theorem noFive (a b c d e f g h i j k l m n o : Prop) :
    compatible a b c d e b f g h i →
    compatible a b c d e c g j k l →
    compatible a b c d e d h k m n →
    compatible a b c d e e i l n o →
    compatible b f g h i c g j k l →
    compatible b f g h i d h k m n →
    compatible b f g h i e i l n o →
    compatible c g j k l d h k m n →
    compatible c g j k l e i l n o →
    compatible d h k m n e i l n o →
    False := by
  unfold compatible sub
  grind (splits := 24)

end Five811
#print axioms Five811.noFive
