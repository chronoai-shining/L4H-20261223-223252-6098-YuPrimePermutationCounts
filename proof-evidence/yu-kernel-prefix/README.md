# Kernel checks for Yu's permutation counts at orders 12 through 18

The checked counts at orders 12 through 18 are 18,200, 17,600, 158,194, 173,100, 2,218,366, 817,516 and 45,303,282. Each theorem certifies the corresponding entry in the admitted `yuTable` against the admitted `yuCount`. Ethan Yu, Alois P. Heinz and Andre Ruiz Loera supplied the source table. AlyciaBHZ proved that a recurrence over remaining vertices agrees with the admitted permutation filter. The independent meet-in-the-middle count gives the same values. [Admitted target](https://github.com/lean4human/L4H-20261223-223252-6098-YuPrimePermutationCounts/blob/5128fd0989c85b1848b3c8969a52b03229e7e27c/lean/targets/proposition/Target.lean) · [Recurrence proof](https://github.com/lean4human/L4H-20261223-223252-6098-YuPrimePermutationCounts/issues/3#issuecomment-8012446386) · [Independent computation](https://github.com/lean4human/L4H-20261223-223252-6098-YuPrimePermutationCounts/issues/2)

`YuFastCount.lean` checks a table of prime adjacencies through vertex 27 and proves that using it gives the same recurrence. The evaluation code in `YuCore.lean` uses only the Lean standard library. `YuCoreBridge.lean` connects it to the previously proved recurrence. Each first-vertex case has its own kernel-checked equality. At orders 12 and 13 the assembly modules sum these disjoint cases and apply the bridge to the frozen target.

To replay, use Lean 4.35.0 and the Mathlib revision pinned in `lean/environment`. Save the Lean code in AlyciaBHZ's linked comment as `Count.lean`. Its SHA-256 is recorded in `Count.sha256`. Once the environment's dependency cache is present, run the following from the repository root. The replay script compiles in a temporary directory and independently kernel-checks the assembly modules. The optional orders 14 through 18 use shared subproblem certificates that the generator reproduces byte for byte. The order-14, order-15 and order-16 assemblies use 3,327, 14,637 and 43,944 checked subproblems, respectively. Order 17 uses 38,028 subproblem equalities. The parity lemma gives 8,925 zero states: two distinct odd vertices cannot be adjacent, and the remaining even vertices must separate the remaining odd vertices. Order 18 uses 358,235 state equalities in 1,404 batches. The generator reproduced all 1,405 sources including the final assembly.

```sh
mathlib_path=$(cd lean/environment && lake env printenv LEAN_PATH)
LEAN_PATH="$mathlib_path" sh proof-evidence/yu-kernel-prefix/replay.sh /path/to/Count.lean 14 15 16 17 18
```

Orders 19 through 27 remain beyond this checkpoint.
