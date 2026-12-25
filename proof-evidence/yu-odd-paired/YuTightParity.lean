import YuParity

namespace Yu.Core

def requiredColor (last : Option ℕ) (v : ℕ) : Bool :=
  oddStep v == (canPrecedeOdd last == 1)

def alternateTotal : ℕ → Option ℕ → List ℕ → ℕ
  | 0, _, _ => 1
  | k + 1, last, xs =>
      (((xs.filter (allowed last)).filter (requiredColor last)).map fun b =>
        alternateTotal k (some b) (xs.erase b)).sum

private theorem canPrecedeOdd_cases (last : Option ℕ) :
    canPrecedeOdd last = 0 ∨ canPrecedeOdd last = 1 := by
  cases last with
  | none => exact Or.inr rfl
  | some a => unfold canPrecedeOdd; split <;> simp

private theorem odd_edge_preceded_by_even {last : Option ℕ} {b : ℕ}
    (lastBound : ∀ a ∈ last, a < 28) (bBound : b < 28)
    (distinct : ∀ a ∈ last, a ≠ b) (edge : allowed last b = true)
    (bOdd : oddStep b = true) : canPrecedeOdd last = 1 := by
  cases last with
  | none => rfl
  | some a =>
    by_cases aOdd : oddStep a = true
    · have bad : ∀ x y : Fin 28, x.val ≠ y.val → oddStep x.val = true →
          oddStep y.val = true → allowed (some x.val) y.val = false := by decide +kernel
      have noEdge := bad ⟨a, lastBound a (by simp)⟩ ⟨b, bBound⟩
        (distinct a (by simp)) aOdd bOdd
      change allowed (some a) b = false at noEdge
      simp [edge] at noEdge
    · simp [canPrecedeOdd, aOdd]

private theorem split_after_step {last : Option ℕ} {xs : List ℕ} {b : ℕ}
    (lastBound : ∀ a ∈ last, a < 28) (bound : ∀ x ∈ xs, x < 28)
    (fresh : ∀ a ∈ last, a ∉ xs) (inFilter : b ∈ xs.filter (allowed last))
    (tight : 2 * oddVertices xs = xs.length + canPrecedeOdd last) :
    if requiredColor last b then
      2 * oddVertices (xs.erase b) = (xs.erase b).length + canPrecedeOdd (some b)
    else
      2 * oddVertices (xs.erase b) > (xs.erase b).length + canPrecedeOdd (some b) := by
  have h := List.mem_filter.mp inFilter
  have hlen := List.length_erase_of_mem h.1
  have hpos := List.length_pos_of_mem h.1
  have hcount := List.countP_erase oddStep xs b
  by_cases bOdd : oddStep b = true
  · have hlast := odd_edge_preceded_by_even lastBound (bound b h.1)
        (fun a ha eq => fresh a ha (eq.symm ▸ h.1)) h.2 bOdd
    have after : canPrecedeOdd (some b) = 0 := by simp [canPrecedeOdd, bOdd]
    simp [h.1, bOdd] at hcount
    simp only [requiredColor, bOdd, hlast, beq_self_eq_true, ite_true, after, hlen]
    unfold oddVertices at tight ⊢
    omega
  · have after : canPrecedeOdd (some b) = 1 := by simp [canPrecedeOdd, bOdd]
    simp [bOdd] at hcount
    rcases canPrecedeOdd_cases last with hlast | hlast
    · simp [requiredColor, bOdd, hlast, after, hlen, oddVertices] at tight ⊢
      omega
    · simp [requiredColor, bOdd, hlast, after, hlen, oddVertices] at tight ⊢
      omega

private theorem sum_filter_order {α : Type*} (xs : List α) (p : α → Bool) (f : α → ℕ) :
    (xs.map fun x => if p x then f x else 0).sum = ((xs.filter p).map f).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih => cases hx : p x <;> simp [hx, ih]

/-- When the odd vertices fill all their possible positions, every move alternates. -/
theorem total_eq_alternate_of_tight (xs : List ℕ) (last : Option ℕ)
    (lastBound : ∀ a ∈ last, a < 28) (bound : ∀ x ∈ xs, x < 28)
    (distinct : xs.Nodup) (fresh : ∀ a ∈ last, a ∉ xs)
    (tight : 2 * oddVertices xs = xs.length + canPrecedeOdd last) :
    total xs.length last xs = alternateTotal xs.length last xs := by
  induction hlen : xs.length generalizing xs last with
  | zero => rfl
  | succ n ih =>
    simp only [total, alternateTotal]
    rw [← sum_filter_order (xs.filter (allowed last)) (requiredColor last)
      (fun b => alternateTotal n (some b) (xs.erase b))]
    congr 1
    apply List.map_congr_left
    intro b hmem
    have hb := (List.mem_filter.mp hmem).1
    have newLength : (xs.erase b).length = n := by
      rw [List.length_erase_of_mem hb, hlen]
      simp
    have newBound : ∀ x ∈ xs.erase b, x < 28 :=
      fun x hx => bound x (List.mem_of_mem_erase hx)
    have newDistinct := distinct.erase b
    have newFresh : ∀ a ∈ (some b : Option ℕ), a ∉ xs.erase b := by
      simpa using distinct.not_mem_erase (a := b)
    have newLastBound : ∀ a ∈ (some b : Option ℕ), a < 28 := by
      simpa using bound b hb
    have nextCondition := split_after_step lastBound bound fresh hmem tight
    cases hcolor : requiredColor last b with
    | false =>
      simp only [hcolor, Bool.false_eq_true, ite_false] at nextCondition ⊢
      rw [← newLength]
      exact total_zero_of_parity _ _ newLastBound newBound newDistinct newFresh nextCondition
    | true =>
      simp only [hcolor, ite_true] at nextCondition ⊢
      exact ih _ _ newLastBound newBound newDistinct newFresh nextCondition newLength

#print axioms total_eq_alternate_of_tight

end Yu.Core
