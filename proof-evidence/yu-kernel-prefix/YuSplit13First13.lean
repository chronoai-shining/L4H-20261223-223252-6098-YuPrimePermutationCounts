import YuCore

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000

theorem yuSplit13First13 : Yu.Core.total 12 (some 13) [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12] = 2580 := by
  decide +kernel
