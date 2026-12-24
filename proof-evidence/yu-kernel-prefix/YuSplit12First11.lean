import YuCore

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000

theorem yuSplit12First11 : Yu.Core.total 11 (some 11) [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12] = 3276 := by
  decide +kernel
