import YuCore

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000

theorem yuSplit13First09 : Yu.Core.total 12 (some 9) [1, 2, 3, 4, 5, 6, 7, 8, 10, 11, 12, 13] = 2144 := by
  decide +kernel
