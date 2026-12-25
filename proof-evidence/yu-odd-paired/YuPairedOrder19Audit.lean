import YuPair19Result

theorem yuPairedOrder19Exact : yuCount 19 = 4998932 := by
  have h := yuPaired19
  change some (4998932 : ℕ) = some (yuCount 19) at h
  exact (Option.some.inj h).symm

#print axioms yuPaired19
#print axioms yuPairedOrder19Exact
