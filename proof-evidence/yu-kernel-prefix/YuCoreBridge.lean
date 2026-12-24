import YuFastCount
import YuCore

theorem Yu.Core.total_eq (k : Nat) (a : Option Nat) (xs : List Nat) :
    total k a xs = Yu.Fast.total k a xs := by
  induction k generalizing a xs with
  | zero => rfl
  | succ k ih =>
    rw [total, Yu.Fast.total]
    have allowed_eq : allowed a = Yu.Fast.allowed a := by cases a <;> rfl
    rw [allowed_eq]
    congr 1
    apply List.map_congr_left
    intro b _
    exact ih (some b) (xs.erase b)

theorem Yu.Core.exact_count (n : Nat) (hn : n ≤ 27) :
    yuCount n = total n none (List.range' 1 n) := by
  rw [total_eq, Yu.Fast.exact_count _ hn]
