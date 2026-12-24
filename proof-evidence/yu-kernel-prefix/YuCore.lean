import Std

def Yu.Core.masks : Array Nat := #[0, 4527190, 78957422, 89150548, 189048474, 68178244, 245841134, 328784, 16931364, 5525780, 187475162, 262468, 77177706, 16782416, 152224556, 4543508, 174166210, 84164928, 157454038, 20976640, 212881964, 72680516, 2982426, 68161604, 51275032, 16843856, 78778476, 1393744]

def Yu.Core.allowed : Option Nat → Nat → Bool
  | none, _ => true
  | some a, b => (masks[a]?.getD 0).testBit b

def Yu.Core.total : Nat → Option Nat → List Nat → Nat
  | 0, _, _ => 1
  | k + 1, a, xs =>
      ((xs.filter (allowed a)).map fun b => total k (some b) (xs.erase b)).sum
