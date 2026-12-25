import YuTightParity
import YuCoreBridge

namespace Yu.Core

private theorem range_odd_tight : ∀ n : Fin 28, n.val % 2 = 1 →
    2 * oddVertices (List.range' 1 n.val) = (List.range' 1 n.val).length + 1 := by
  decide +kernel

/-- The admitted count at odd orders through 27 uses only parity-alternating paths. -/
theorem exact_alternate_count (n : ℕ) (bound : n ≤ 27) (odd : n % 2 = 1) :
    yuCount n = alternateTotal n none (List.range' 1 n) := by
  rw [exact_count n bound]
  have tight : 2 * oddVertices (List.range' 1 n) =
      (List.range' 1 n).length + canPrecedeOdd none :=
    range_odd_tight ⟨n, by omega⟩ odd
  have hbound : ∀ v ∈ List.range' 1 n, v < 28 := by
    intro v hv
    have := List.mem_range'_1.mp hv
    omega
  have result := total_eq_alternate_of_tight (List.range' 1 n) none (by simp) hbound
    List.nodup_range' (by simp) tight
  simpa using result

#print axioms exact_alternate_count

end Yu.Core
