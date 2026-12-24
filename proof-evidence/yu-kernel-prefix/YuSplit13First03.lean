import YuCore

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000

theorem yuSplit13First03 : Yu.Core.total 12 (some 3) [1, 2, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13] = 2090 := by
  decide +kernel
