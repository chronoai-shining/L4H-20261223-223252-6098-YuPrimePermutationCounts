import Count

set_option maxRecDepth 8192
set_option maxHeartbeats 5000000

def Yu.Fast.masks : Array Nat := #[0, 4527190, 78957422, 89150548, 189048474, 68178244, 245841134, 328784, 16931364, 5525780, 187475162, 262468, 77177706, 16782416, 152224556, 4543508, 174166210, 84164928, 157454038, 20976640, 212881964, 72680516, 2982426, 68161604, 51275032, 16843856, 78778476, 1393744]

def Yu.Fast.allowed : Option Nat → Nat → Bool
  | none, _ => true
  | some a, b => (masks[a]?.getD 0).testBit b

theorem Yu.Fast.allowed_eq (a : Option Nat) (b : Nat)
    (ha : ∀ v ∈ a, v ≤ 27) (hb : b ≤ 27) : allowed a b = Count.ok a b := by
  cases a with
  | none => rfl
  | some v =>
    have hv : v ≤ 27 := ha v (by simp)
    interval_cases v <;> interval_cases b <;> decide

def Yu.Fast.total : Nat → Option Nat → List Nat → Nat
  | 0, _, _ => 1
  | k + 1, a, xs =>
      ((xs.filter (allowed a)).map fun b => total k (some b) (xs.erase b)).sum

theorem Yu.Fast.total_eq (k : Nat) (a : Option Nat) (xs : List Nat)
    (ha : ∀ v ∈ a, v ≤ 27) (hxs : ∀ x ∈ xs, x ≤ 27) :
    total k a xs = Count.total k a xs := by
  induction k generalizing a xs with
  | zero => rfl
  | succ k ih =>
    have filters : xs.filter (allowed a) = xs.filter (Count.ok a) :=
      List.filter_congr fun b hb => allowed_eq a b ha (hxs b hb)
    rw [total, Count.total, filters]
    congr 1
    apply List.map_congr_left
    intro b hb
    have hbb : b ∈ xs := (List.mem_filter.mp hb).1
    exact ih (some b) (xs.erase b) (by simpa using hxs b hbb)
      (fun v hv => hxs v (List.mem_of_mem_erase hv))

theorem Yu.Fast.exact_count (n : Nat) (hn : n ≤ 27) :
    yuCount n = total n none (List.range' 1 n) := by
  rw [Count.exact_count]
  symm
  exact total_eq n none _ (by simp) (by
    intro x hx
    have bounds := (List.mem_range'.mp hx)
    omega)
