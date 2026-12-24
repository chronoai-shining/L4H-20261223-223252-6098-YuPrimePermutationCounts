import YuCore

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000

theorem yuSplit13First06 : Yu.Core.total 12 (some 6) [1, 2, 3, 4, 5, 7, 8, 9, 10, 11, 12, 13] = 0 := by
  decide +kernel
