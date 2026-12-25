# Paired recurrence for Yu’s odd-order counts

For any permitted adjacent pair of distinct odd entries, their product plus one would be even and greater than two. So a valid permutation cannot have consecutive odd entries. At an odd order there is one more odd vertex than even vertex, and the odd vertices fill all the available gaps around the even vertices. The resulting sequence begins and ends with odd vertices and alternates. After the first vertex, a recurrence step can choose an even vertex and the following odd vertex together.

Lean checks `Yu.Core.exact_paired_count` at every odd order through 27. The theorem identifies the admitted `yuCount` with this paired recurrence. The three reported axioms are `propext`, `Classical.choice` and `Quot.sound`. [Frozen target](https://github.com/lean4human/L4H-20261223-223252-6098-YuPrimePermutationCounts/blob/5128fd0989c85b1848b3c8969a52b03229e7e27c/lean/targets/proposition/Target.lean) · [AlyciaBHZ’s recurrence](https://github.com/lean4human/L4H-20261223-223252-6098-YuPrimePermutationCounts/issues/3#issuecomment-8012446386) · [Order-18 certificate](https://github.com/lean4human/L4H-20261223-223252-6098-YuPrimePermutationCounts/issues/3#issuecomment-8034374518)

The independent C++ computation gives 4, 817,516, 4,998,932 and 59,441,320 at orders 5, 17, 19 and 21. These values agree with the frozen table. At order 19, Lean verifies `yuPaired19` against the admitted table and `yuPairedOrder19Exact` gives `yuCount 19 = 4998932`. The certificate uses 113,546 shared states in 239 batches. Both declarations passed independent kernel replay with only the three axioms above. Regenerating all 240 Lean files reproduced their SHA-256 digests.

## Replay the reduction and order 19

Use the pinned Lean 4.35.0 and Mathlib environment. Save the code from AlyciaBHZ’s linked comment as `Count.lean`. The command checks its SHA-256 against the earlier checkpoint before compiling.

    mathlib_path=$(cd lean/environment && lake env printenv LEAN_PATH)
    LEAN_PATH="$mathlib_path" sh proof-evidence/yu-odd-paired/replay.sh /path/to/Count.lean /path/to/a-new-replay-directory

Append `19` to the last command to regenerate the certificate, check its source manifest, and replay both order-19 declarations.

The C++ check builds with `clang++ -O3 -Wall -Wextra -Werror -std=c++20 count_odd_paths.cpp -o count_odd_paths`. From the same directory as that source, run `./count_odd_paths`.

The new proof source and replay are contributed under CC BY 4.0.
