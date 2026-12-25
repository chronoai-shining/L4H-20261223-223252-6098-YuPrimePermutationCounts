import Mathlib.Data.List.Permutation
import Mathlib.Data.List.Chain
import Mathlib.Data.Nat.Prime.Defs

def yuAdjacent (l : List ℕ) : Prop :=
  l.IsChain (fun x y => (x * y + 1).Prime)

open scoped Classical

noncomputable def yuCount (n : ℕ) : ℕ :=
  (((List.range' 1 n).permutations').filter (fun l => decide (yuAdjacent l))).length

def yuTable : List ℕ :=
  [1,1,2,2,8,4,40,40,56,88,1288,1040,18200,17600,158194,173100,2218366,
   817516,45303282,4998932,51800326,59441320,3931035158,1206962488,
   57085150898,25000385878,1011984855438,696555511396]

def wishpool_target_prop : Prop :=
  (∀ n : ℕ, n ≤ 27 → yuTable[n]? = some (yuCount n)) ∧
  (∀ l : List ℕ, (l.Perm (List.range' 1 5) ∧ yuAdjacent l) ↔
    l ∈ [[5,2,1,4,3], [5,2,3,4,1], [3,4,1,2,5], [1,4,3,2,5]]) ∧
  ([(5:ℕ),2,1,4].zipWith (fun a b => a * b + 1) [2,1,4,3] = [11,3,5,13])
