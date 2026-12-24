import YuCoreBridge
import YuSplit12First01
import YuSplit12First02
import YuSplit12First03
import YuSplit12First04
import YuSplit12First05
import YuSplit12First06
import YuSplit12First07
import YuSplit12First08
import YuSplit12First09
import YuSplit12First10
import YuSplit12First11
import YuSplit12First12

set_option maxRecDepth 8192
set_option maxHeartbeats 2000000

theorem yuSplit12 : yuTable[12]? = some (yuCount 12) := by
  rw [Yu.Core.exact_count _ (by decide)]
  change yuTable[12]? = some (List.sum [
    Yu.Core.total 11 (some 1) [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    Yu.Core.total 11 (some 2) [1, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    Yu.Core.total 11 (some 3) [1, 2, 4, 5, 6, 7, 8, 9, 10, 11, 12],
    Yu.Core.total 11 (some 4) [1, 2, 3, 5, 6, 7, 8, 9, 10, 11, 12],
    Yu.Core.total 11 (some 5) [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12],
    Yu.Core.total 11 (some 6) [1, 2, 3, 4, 5, 7, 8, 9, 10, 11, 12],
    Yu.Core.total 11 (some 7) [1, 2, 3, 4, 5, 6, 8, 9, 10, 11, 12],
    Yu.Core.total 11 (some 8) [1, 2, 3, 4, 5, 6, 7, 9, 10, 11, 12],
    Yu.Core.total 11 (some 9) [1, 2, 3, 4, 5, 6, 7, 8, 10, 11, 12],
    Yu.Core.total 11 (some 10) [1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 12],
    Yu.Core.total 11 (some 11) [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12],
    Yu.Core.total 11 (some 12) [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]])
  rw [yuSplit12First01]
  rw [yuSplit12First02]
  rw [yuSplit12First03]
  rw [yuSplit12First04]
  rw [yuSplit12First05]
  rw [yuSplit12First06]
  rw [yuSplit12First07]
  rw [yuSplit12First08]
  rw [yuSplit12First09]
  rw [yuSplit12First10]
  rw [yuSplit12First11]
  rw [yuSplit12First12]
  rfl
