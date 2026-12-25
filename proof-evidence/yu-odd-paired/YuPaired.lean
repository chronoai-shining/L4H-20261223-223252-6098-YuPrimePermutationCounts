import YuAlternateBridge
import YuPairedCore

namespace Yu.Core

private theorem requiredColor_some (a : ℕ) :
    requiredColor (some a) = oppositeColor a := by
  funext b
  unfold oppositeColor
  change requiredColor (some a) b = (oddStep a != oddStep b)
  cases ha : oddStep a <;> cases hb : oddStep b <;>
    simp [requiredColor, canPrecedeOdd, ha, hb]

theorem alternate_eq_paired (k a : ℕ) (xs : List ℕ) :
    alternateTotal (2 * k) (some a) xs = pairedTotal k a xs := by
  induction k generalizing a xs with
  | zero => rfl
  | succ k ih =>
    rw [show 2 * (k + 1) = 2 * k + 1 + 1 by omega]
    simp only [alternateTotal, pairedTotal, requiredColor_some, ih]

theorem exact_paired_count (k : ℕ) (bound : 2 * k + 1 ≤ 27) :
    let xs := List.range' 1 (2 * k + 1)
    yuCount (2 * k + 1) =
      ((xs.filter oddStep).map fun first => pairedTotal k first (xs.erase first)).sum := by
  rw [exact_alternate_count _ bound (by omega)]
  simp [alternateTotal, allowed, requiredColor, canPrecedeOdd, alternate_eq_paired]

#print axioms exact_paired_count

end Yu.Core
