"""Generate a Lean certificate for an odd Yu count using the paired recurrence."""

from argparse import ArgumentParser
from collections import defaultdict
from functools import cache
from math import isqrt
from pathlib import Path


def is_prime(value):
    return value > 1 and all(value % d for d in range(2, isqrt(value) + 1))


def vertices(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


parser = ArgumentParser(description=__doc__)
parser.add_argument("n", type=int)
parser.add_argument("cutoff", type=int)
parser.add_argument("batch_cost", type=int)
parser.add_argument("output", type=Path)
args = parser.parse_args()
n = args.n
if not 1 <= n <= 27 or n % 2 == 0:
    parser.error("n must be a positive odd order at most 27")
args.output.mkdir(parents=True, exist_ok=True)
prefix = f"YuPair{n}"
all_vertices = (1 << (n + 1)) - 2
adjacency = [
    sum(1 << b for b in range(1, n + 1)
        if (a + b) % 2 == 1 and is_prime(a * b + 1))
    for a in range(n + 1)
]


def branches(a, mask):
    for b in vertices(mask & adjacency[a]):
        rest = mask ^ (1 << b)
        yield [(c, rest ^ (1 << c)) for c in vertices(rest & adjacency[b])]


@cache
def values(a, mask):
    visits, count = 1, int(mask == 0)
    for branch in branches(a, mask):
        visits += 1
        for child in branch:
            subvisits, subcount = values(*child)
            visits += subvisits
            count += subcount
    return visits, count


def expression(a, mask):
    return f"Yu.Core.pairedTotal {mask.bit_count() // 2} {a} {list(vertices(mask))}"


def theorem_name(a, mask):
    return f"{prefix}V{a}S{mask:x}"


states = set()


def visit(a, mask):
    state = (a, mask)
    if state in states:
        return
    states.add(state)
    if values(a, mask)[0] > args.cutoff:
        for branch in branches(a, mask):
            for child in branch:
                visit(*child)


roots = [(a, all_vertices ^ (1 << a)) for a in range(1, n + 1, 2)]
for root in roots:
    visit(*root)

by_size = defaultdict(list)
for state in sorted(states):
    by_size[state[1].bit_count()].append(state)

known = {}
module_count = 0


def emit(batch):
    global module_count
    module = f"{prefix}Batch{module_count:04d}"
    module_count += 1
    imports = {"YuPairedCore"}
    body = ["", "set_option maxRecDepth 8192", "set_option maxHeartbeats 0", ""]
    for a, mask in batch:
        visits, count = values(a, mask)
        body.append(f"theorem {theorem_name(a, mask)} : {expression(a, mask)} = {count} := by")
        if visits <= args.cutoff:
            body.append("  decide +kernel")
        else:
            arms = list(branches(a, mask))
            sums = ["List.sum [" + ", ".join(expression(*child) for child in arm) + "]"
                    for arm in arms]
            body.append("  change (List.sum [\n    " + ",\n    ".join(sums) + f"]) = {count}")
            children = sorted({child for arm in arms for child in arm})
            imports.update(known[child] for child in children)
            rewrites = ", ".join(theorem_name(*child) for child in children)
            body.append(f"  (simp only [{rewrites}]; rfl)")
        body.append("")
        known[a, mask] = module
    (args.output / f"{module}.lean").write_text(
        "\n".join([f"import {name}" for name in sorted(imports)] + body)
    )


for _, entries in sorted(by_size.items()):
    batch = []
    cost = 0
    for state in entries:
        predicted = min(values(*state)[0], args.cutoff)
        if batch and cost + predicted > args.batch_cost:
            emit(batch)
            batch = []
            cost = 0
        batch.append(state)
        cost += predicted
    if batch:
        emit(batch)

imports = {"YuPaired"} | {known[root] for root in roots}
terms = ",\n    ".join(expression(*root) for root in roots)
data = [
    *[f"import {name}" for name in sorted(imports)],
    "",
    f"theorem yuPaired{n} : yuTable[{n}]? = some (yuCount {n}) := by",
    f"  rw [Yu.Core.exact_paired_count {n // 2} (by decide)]",
    f"  change yuTable[{n}]? = some (List.sum [\n    {terms}])",
    "  simp only [" + ", ".join(theorem_name(*root) for root in roots) + "]",
    "  rfl",
]
(args.output / f"{prefix}Result.lean").write_text("\n".join(data) + "\n")
print(f"Order {n}: {len(states)} paired states in {module_count} batches")
print("Count:", sum(values(*root)[1] for root in roots))
