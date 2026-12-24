import YuCore

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000

theorem yuSplit13First08 : Yu.Core.total 12 (some 8) [1, 2, 3, 4, 5, 6, 7, 9, 10, 11, 12, 13] = 0 := by
  decide +kernel
