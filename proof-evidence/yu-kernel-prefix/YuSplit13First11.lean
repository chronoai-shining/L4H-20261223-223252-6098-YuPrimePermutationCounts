import YuCore

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000

theorem yuSplit13First11 : Yu.Core.total 12 (some 11) [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 13] = 2992 := by
  decide +kernel
