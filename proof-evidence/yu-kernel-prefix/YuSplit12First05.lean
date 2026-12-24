import YuCore

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000

theorem yuSplit12First05 : Yu.Core.total 11 (some 5) [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12] = 2454 := by
  decide +kernel
