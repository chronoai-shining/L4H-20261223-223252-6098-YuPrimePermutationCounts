import YuCoreBridge
import YuSplit13First01
import YuSplit13First02
import YuSplit13First03
import YuSplit13First04
import YuSplit13First05
import YuSplit13First06
import YuSplit13First07
import YuSplit13First08
import YuSplit13First09
import YuSplit13First10
import YuSplit13First11
import YuSplit13First12
import YuSplit13First13

set_option maxRecDepth 8192
set_option maxHeartbeats 2000000

theorem yuSplit13 : yuTable[13]? = some (yuCount 13) := by
  rw [Yu.Core.exact_count _ (by decide)]
  change yuTable[13]? = some (List.sum [
    Yu.Core.total 12 (some 1) [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13],
    Yu.Core.total 12 (some 2) [1, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13],
    Yu.Core.total 12 (some 3) [1, 2, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13],
    Yu.Core.total 12 (some 4) [1, 2, 3, 5, 6, 7, 8, 9, 10, 11, 12, 13],
    Yu.Core.total 12 (some 5) [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13],
    Yu.Core.total 12 (some 6) [1, 2, 3, 4, 5, 7, 8, 9, 10, 11, 12, 13],
    Yu.Core.total 12 (some 7) [1, 2, 3, 4, 5, 6, 8, 9, 10, 11, 12, 13],
    Yu.Core.total 12 (some 8) [1, 2, 3, 4, 5, 6, 7, 9, 10, 11, 12, 13],
    Yu.Core.total 12 (some 9) [1, 2, 3, 4, 5, 6, 7, 8, 10, 11, 12, 13],
    Yu.Core.total 12 (some 10) [1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 12, 13],
    Yu.Core.total 12 (some 11) [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 13],
    Yu.Core.total 12 (some 12) [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 13],
    Yu.Core.total 12 (some 13) [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]])
  rw [yuSplit13First01]
  rw [yuSplit13First02]
  rw [yuSplit13First03]
  rw [yuSplit13First04]
  rw [yuSplit13First05]
  rw [yuSplit13First06]
  rw [yuSplit13First07]
  rw [yuSplit13First08]
  rw [yuSplit13First09]
  rw [yuSplit13First10]
  rw [yuSplit13First11]
  rw [yuSplit13First12]
  rw [yuSplit13First13]
  rfl
