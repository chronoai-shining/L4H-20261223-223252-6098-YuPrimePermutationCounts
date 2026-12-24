import YuCore

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000

theorem yuSplit12First04 : Yu.Core.total 11 (some 4) [1, 2, 3, 5, 6, 7, 8, 9, 10, 11, 12] = 628 := by
  decide +kernel
