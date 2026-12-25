import YuCore

namespace Yu.Core

def oppositeColor (a b : Nat) : Bool := (a % 2 == 1) != (b % 2 == 1)

def pairedTotal : Nat → Nat → List Nat → Nat
  | 0, _, _ => 1
  | k + 1, a, xs =>
    (((xs.filter (allowed (some a))).filter (oppositeColor a)).map fun b =>
      let rest := xs.erase b
      (((rest.filter (allowed (some b))).filter (oppositeColor b)).map fun c =>
        pairedTotal k c (rest.erase c)).sum).sum

end Yu.Core
