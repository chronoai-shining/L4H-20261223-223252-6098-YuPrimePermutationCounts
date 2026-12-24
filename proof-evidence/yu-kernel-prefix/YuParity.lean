import YuCore
import Mathlib.Data.List.Count

namespace Yu.Core

def oddStep (a : Nat) : Bool := a % 2 == 1

def oddVertices (xs : List Nat) : Nat := xs.countP oddStep

def canPrecedeOdd : Option Nat → Nat
  | none => 1
  | some a => if oddStep a then 0 else 1

private theorem odd_pair_finite :
    ∀ a b : Fin 28, a.val ≠ b.val → oddStep a.val = true → oddStep b.val = true →
      allowed (some a.val) b.val = false := by decide +kernel

private theorem overflow_after_edge {last : Option Nat} {xs : List Nat} {b : Nat}
    (lastBound : ∀ a ∈ last, a < 28)
    (vertexBound : ∀ v ∈ xs, v < 28) (fresh : ∀ a ∈ last, a ∉ xs) (included : b ∈ (xs.filter (allowed last)))
    (overflow : 2 * oddVertices xs > xs.length + canPrecedeOdd last) :
    2 * oddVertices (xs.erase b) > (xs.erase b).length + canPrecedeOdd (some b) := by
  have h := List.mem_filter.mp included
  have lengthErase := List.length_erase_of_mem h.1
  have lengthPositive := List.length_pos_of_mem h.1
  have countErase := List.countP_erase oddStep xs b
  by_cases bOdd : oddStep b = true
  · have lastEven : canPrecedeOdd last = 1 := by
      cases last with
      | none => rfl
      | some a =>
        by_cases aOdd : oddStep a = true
        · have aBound := lastBound a (by simp)
          have distinct : a ≠ b := fun eq => fresh a (by simp) (eq.symm ▸ h.1)
          have impossible := odd_pair_finite ⟨a, aBound⟩ ⟨b, vertexBound b h.1⟩ distinct aOdd bOdd
          change allowed (some a) b = false at impossible
          exact (Bool.noConfusion (impossible.symm.trans h.2))
        · simp [canPrecedeOdd, aOdd]
    have after : canPrecedeOdd (some b) = 0 := by simp [canPrecedeOdd, bOdd]
    simp [h.1, bOdd] at countErase
    unfold oddVertices at overflow ⊢
    rw [lastEven] at overflow
    rw [lengthErase, after, countErase]
    omega
  · have after : canPrecedeOdd (some b) = 1 := by simp [canPrecedeOdd, bOdd]
    simp [bOdd] at countErase
    unfold oddVertices at overflow ⊢
    rw [lengthErase, after, countErase]
    omega

theorem total_zero_of_parity (xs : List Nat) (last : Option Nat)
    (lastBound : ∀ a ∈ last, a < 28)
    (vertexBound : ∀ v ∈ xs, v < 28)
    (distinct : xs.Nodup) (fresh : ∀ a ∈ last, a ∉ xs)
    (overflow : 2 * oddVertices xs > xs.length + canPrecedeOdd last) :
    total xs.length last xs = 0 := by
  induction hlen : xs.length generalizing xs last with
  | zero =>
    have empty : xs = [] := List.length_eq_zero_iff.mp hlen
    subst xs
    simp [oddVertices] at overflow
  | succ n ih =>
    rw [total]
    apply List.sum_eq_zero_iff_forall_eq_nat.mpr
    intro value hv
    obtain ⟨next, hnext, rfl⟩ := List.mem_map.mp hv
    have inList := (List.mem_filter.mp hnext).1
    have nextLength : (xs.erase next).length = n := by
      rw [List.length_erase_of_mem inList, hlen]
      simp
    apply ih (xs := xs.erase next) (last := some next)
    · simpa using vertexBound next inList
    · intro v hv
      exact vertexBound v (List.mem_of_mem_erase hv)
    · exact distinct.erase next
    · simpa using distinct.not_mem_erase (a := next)
    · exact overflow_after_edge lastBound vertexBound fresh hnext overflow
    · exact nextLength

theorem parity_zero_some (a : Nat) (xs : List Nat) (aBound : a < 28)
    (bound : xs.all (fun v => decide (v < 28)) = true)
    (distinct : xs.Nodup) (fresh : a ∉ xs)
    (overflow : 2 * oddVertices xs > xs.length + canPrecedeOdd (some a)) :
    total xs.length (some a) xs = 0 := by
  apply total_zero_of_parity xs (some a) _ _ distinct _ overflow
  · simpa using aBound
  · intro v hv
    exact of_decide_eq_true (List.all_eq_true.mp bound v hv)
  · simpa using fresh

end Yu.Core
