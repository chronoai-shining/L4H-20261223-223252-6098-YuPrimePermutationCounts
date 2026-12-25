import Target
import Mathlib.Data.List.Count
import Mathlib.Data.Nat.Prime.Basic

namespace YuEven

def bit (odd : Bool) : Nat := if odd then 1 else 0

def lastColor (head : Bool) : List Bool → Bool
  | [] => head
  | next :: rest => lastColor next rest

def evenEdges (head : Bool) : List Bool → Nat
  | [] => 0
  | next :: rest => bit (!head && !next) + evenEdges next rest

def compatible (a b : Bool) : Prop := ¬ (a = true ∧ b = true)

theorem edge_balance (head : Bool) (tail : List Bool)
    (chain : (head :: tail).IsChain compatible) :
    (head :: tail).countP not + bit head + bit (lastColor head tail) =
      (head :: tail).countP id + 1 + evenEdges head tail := by
  induction tail generalizing head with
  | nil => cases head <;> decide
  | cons next rest ih =>
    rw [List.isChain_cons_cons] at chain
    have step := ih next chain.2
    have zero : bit false = 0 := rfl
    have one : bit true = 1 := rfl
    cases head <;> cases next <;> simp [compatible, lastColor, evenEdges, zero, one] at chain step ⊢ <;> omega

def oddVertex (x : Nat) : Bool := x % 2 == 1

lemma no_odd_edge {x y : Nat} (h : Nat.Prime (x * y + 1)) (hne : x ≠ y) :
    compatible (oddVertex x) (oddVertex y) := by
  rintro ⟨hx,hy⟩
  have even : (x*y+1) % 2 = 0 := by
    simp only [oddVertex, beq_iff_eq] at hx hy
    rw [Nat.add_mod, Nat.mul_mod, hx, hy]
  have two := h.eq_two_or_odd.resolve_right (by omega)
  have unit : x*y = 1 := by omega
  have dx : x ∣ 1 := ⟨y, unit.symm⟩
  have dy : y ∣ 1 := ⟨x, by simpa only [Nat.mul_comm] using unit.symm⟩
  exact hne ((Nat.dvd_one.mp dx).trans (Nat.dvd_one.mp dy).symm)

theorem colors_chain {l : List Nat} (distinct : l.Nodup) (primeChain : yuAdjacent l) :
    (l.map oddVertex).IsChain compatible := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    cases xs with
    | nil => simp
    | cons y ys =>
      simp only [yuAdjacent, List.isChain_cons_cons] at primeChain
      simp only [List.map_cons, List.isChain_cons_cons]
      have hne : x ≠ y := fun eq => (List.nodup_cons.mp distinct).1 (by simp [eq])
      exact ⟨no_odd_edge primeChain.1 hne, ih (List.nodup_cons.mp distinct).2 primeChain.2⟩

theorem balanced_endpoints (head : Bool) (tail : List Bool)
    (chain : (head :: tail).IsChain compatible)
    (balanced : (head :: tail).countP not = (head :: tail).countP id) :
    (evenEdges head tail = 0 ∧ bit head + bit (lastColor head tail) = 1) ∨
    (evenEdges head tail = 1 ∧ head = true ∧ lastColor head tail = true) := by
  have h := edge_balance head tail chain
  rw [balanced] at h
  cases head <;> cases last : lastColor _ tail <;> simp [last, bit] at h ⊢ <;> omega

private theorem range_parity_balance (m : Nat) :
    ((List.range' 1 (2*m)).map oddVertex).countP not =
      ((List.range' 1 (2*m)).map oddVertex).countP id := by
  induction m with
  | zero => rfl
  | succ m ih =>
    have length : 2*(m+1) = 2*m+1+1 := by omega
    have odd : oddVertex (1+2*m) = true := by
      simp [oddVertex]
    have even : oddVertex (1+(2*m+1)) = false := by
      simp [oddVertex]
      omega
    rw [length, List.range'_concat, List.range'_concat]
    simp [odd, even, ih]

theorem exact_even_partition {m x : Nat} {xs : List Nat}
    (perm : (x :: xs).Perm (List.range' 1 (2*m))) (valid : yuAdjacent (x :: xs)) :
    let head := oddVertex x
    let tail := xs.map oddVertex
    (evenEdges head tail = 0 ∧ bit head + bit (lastColor head tail) = 1) ∨
    (evenEdges head tail = 1 ∧ head = true ∧ lastColor head tail = true) := by
  have distinct : (x::xs).Nodup := perm.nodup_iff.mpr List.nodup_range'
  have chain := colors_chain distinct valid
  have ordered := perm.map oddVertex
  have balance := range_parity_balance m
  rw [← ordered.countP_eq not, ← ordered.countP_eq id] at balance
  exact balanced_endpoints _ _ chain balance


end YuEven
