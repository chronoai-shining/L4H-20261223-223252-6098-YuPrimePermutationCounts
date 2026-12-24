import YuCore

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000

theorem yuSplit13First05 : Yu.Core.total 12 (some 5) [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13] = 2288 := by
  decide +kernel
