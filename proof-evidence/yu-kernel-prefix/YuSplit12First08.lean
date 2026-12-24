import YuCore

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000

theorem yuSplit12First08 : Yu.Core.total 11 (some 8) [1, 2, 3, 4, 5, 6, 7, 9, 10, 11, 12] = 666 := by
  decide +kernel
