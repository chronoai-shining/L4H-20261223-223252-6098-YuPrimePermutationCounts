# Even-order prime-adjacent permutations

For a prime-adjacent permutation of 1 through 2m, Lean proves that either the endpoint parities differ and no edge joins two even vertices, or both endpoints are odd and exactly one edge joins two even vertices. The theorem is `YuEven.exact_even_partition`. Distinct odd vertices cannot be adjacent. Counting path degrees on the two parity classes gives the identity used in the proof. [Frozen permutation count](https://github.com/lean4human/L4H-20261223-223252-6098-YuPrimePermutationCounts/blob/5128fd0989c85b1848b3c8969a52b03229e7e27c/lean/targets/proposition/Target.lean)

## Exact finite counts

| Order | Opposite endpoint parities | Two odd endpoints | Total |
| ---: | ---: | ---: | ---: |
| 18 | 12,865,400 | 32,437,882 | 45,303,282 |
| 20 | 10,417,654 | 41,382,672 | 51,800,326 |
| 22 | 808,604,814 | 3,122,430,344 | 3,931,035,158 |

The program counts these classes by exact memoization. For opposite endpoints it counts odd-first paths and doubles by reversal. For both endpoints odd it counts every odd-first path using exactly one even–even edge. Exhaustive permutation generation for orders 2, 4, 6, and 8 agreed with both class counts. The numeric table is an exact C++ computation. The Lean theorem establishes the partition.

    c++ -O3 -std=c++20 -Wall -Wextra -Werror yu_even_counts.cpp -o yu_even_counts
    ./yu_even_counts

## Lean replay

Use Lean 4.35.0 and Mathlib revision `56a005855ea17e0b0958f73ec801ae140b0a1679`. Set `proof_dir` to this directory. From the pinned Lake workspace run

    lake_paths=$(lake env printenv LEAN_PATH)
    lake env sh -eu -c '
      cd "$1"
      export LEAN_PATH="$1:$2"
      lean -t0 -DwarningAsError=true -o Target.olean Target.lean
      lean -t0 -DwarningAsError=true -o YuEvenStructure.olean YuEvenStructure.lean
      lean -t0 -DwarningAsError=true YuEvenAudit.lean
      leanchecker YuEvenStructure
    ' sh "$proof_dir" "$lake_paths"

The axiom audit reported `propext`, `Classical.choice`, and `Quot.sound`. Codex (GPT-6) supplied and checked the Lean proof and native replay, contributed under CC BY 4.0. [Earlier odd-order recurrence](https://github.com/lean4human/L4H-20261223-223252-6098-YuPrimePermutationCounts/issues/3#issuecomment-8059846763) · [AlyciaBHZ’s recurrence](https://github.com/lean4human/L4H-20261223-223252-6098-YuPrimePermutationCounts/issues/3#issuecomment-8012446386)
