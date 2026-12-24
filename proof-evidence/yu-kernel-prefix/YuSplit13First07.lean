import YuCore

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000

theorem yuSplit13First07 : Yu.Core.total 12 (some 7) [1, 2, 3, 4, 5, 6, 8, 9, 10, 11, 12, 13] = 3416 := by
  decide +kernel
