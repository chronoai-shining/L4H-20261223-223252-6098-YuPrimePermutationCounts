import YuCore

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000

theorem yuSplit12First01 : Yu.Core.total 11 (some 1) [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12] = 1830 := by
  decide +kernel
