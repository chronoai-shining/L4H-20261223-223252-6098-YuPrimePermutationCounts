import YuCore

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000

theorem yuSplit12First07 : Yu.Core.total 11 (some 7) [1, 2, 3, 4, 5, 6, 8, 9, 10, 11, 12] = 2968 := by
  decide +kernel
