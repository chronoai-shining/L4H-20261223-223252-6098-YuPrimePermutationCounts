"""Emit kernel checks sharing subproblems above a specified search size."""
from argparse import ArgumentParser
from collections import defaultdict
from functools import cache
from math import isqrt
from pathlib import Path

parser = ArgumentParser(description=__doc__)
parser.add_argument("order", type=int)
parser.add_argument("cutoff", type=int)
parser.add_argument("batch_cost", type=int)
parser.add_argument("output", type=Path)
parser.add_argument("--parity", action="store_true")
options = parser.parse_args()
n, cutoff, batch_cost = options.order, options.cutoff, options.batch_cost
out = options.output
out.mkdir(parents=True, exist_ok=True)
prefix = f"YuMemo{n}"

def prime(value):
    return value > 1 and all(value % d for d in range(2, isqrt(value) + 1))

adj = [
    sum(1 << b for b in range(1, n + 1) if b != a and prime(a * b + 1))
    for a in range(n + 1)
]

def vertices(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit

def children(a, mask):
    return [(b, mask ^ (1 << b)) for b in vertices(mask & adj[a])]

@cache
def totals(a, mask):
    parts = [totals(b, rest) for b, rest in children(a, mask)]
    return 1 + sum(part[0] for part in parts), int(mask == 0) + sum(
        part[1] for part in parts
    )

def label(a, mask):
    return f"{prefix}V{a}S{mask:x}"

def expression(a, mask):
    return f"Yu.Core.total {mask.bit_count()} (some {a}) {list(vertices(mask))}"

odd_mask = sum(1 << v for v in range(1, n + 1, 2))

def parity_impossible(last, mask):
    return options.parity and 2 * (mask & odd_mask).bit_count() > mask.bit_count() + (1 - last % 2)

states = set()

def visit(a, mask):
    state = (a, mask)
    if state in states:
        return
    states.add(state)
    if not parity_impossible(a, mask) and totals(a, mask)[0] > cutoff:
        for child in children(a, mask):
            visit(*child)

all_vertices = (1 << (n + 1)) - 2
roots = [(a, all_vertices ^ (1 << a)) for a in range(1, n + 1)]
for root in roots:
    visit(*root)

by_size = defaultdict(list)
for state in sorted(states):
    by_size[state[1].bit_count()].append(state)

known = {}
batch_number = 0
for size, entries in sorted(by_size.items()):
    batch = []
    cost = 0
    def emit(batch):
        global batch_number
        module = f"{prefix}Batch{batch_number:04d}"
        batch_number += 1
        imports = {"YuCore"}
        body = [
            "set_option maxRecDepth 8192",
            "set_option maxHeartbeats 3000000",
            "",
        ]
        for a, mask in batch:
            visits, count = totals(a, mask)
            name = label(a, mask)
            body.append(f"theorem {name} : {expression(a, mask)} = {count} := by")
            if parity_impossible(a, mask):
                assert count == 0
                imports.add("YuParity")
                body.append(
                    f"  exact Yu.Core.parity_zero_some {a} {list(vertices(mask))}"
                    " (by decide) (by decide) (by decide) (by decide) (by decide)"
                )
            elif visits <= cutoff:
                body.append("  decide +kernel")
            else:
                arms = children(a, mask)
                imports.update(known[child] for child in arms)
                terms = ",\n    ".join(expression(*child) for child in arms)
                body.append(f"  change (List.sum [\n    {terms}]) = {count}")
                rewrites = ", ".join(label(*child) for child in arms)
                if options.parity:
                    body.append(f"  (simp only [{rewrites}]; rfl)")
                else:
                    body.append(f"  simp only [{rewrites}] <;> rfl")
            body.append("")
            known[(a, mask)] = module
        content = "\n".join(
            [f"import {name}" for name in sorted(imports)] + [""] + body
        )
        (out / f"{module}.lean").write_text(content)

    for state in entries:
        visits = totals(*state)[0]
        predicted = 100 if parity_impossible(*state) else (visits if visits <= cutoff else 25)
        if batch and cost + predicted > batch_cost:
            emit(batch)
            batch = []
            cost = 0
        batch.append(state)
        cost += predicted
    if batch:
        emit(batch)

imports = {"YuCoreBridge"} | {known[root] for root in roots}
terms = ",\n    ".join(expression(*root) for root in roots)
certificate = [
    *[f"import {name}" for name in sorted(imports)],
    "",
    "set_option maxRecDepth 8192",
    "",
    f"theorem yuMemo{n} : yuTable[{n}]? = some (yuCount {n}) := by",
    "  rw [Yu.Core.exact_count _ (by decide)]",
    f"  change yuTable[{n}]? = some (List.sum [\n    {terms}])",
    "  simp only [" + ", ".join(label(*root) for root in roots) + "]",
    "  rfl",
]
(out / f"{prefix}Result.lean").write_text("\n".join(certificate) + "\n")
print(f"Order {n}: {len(states)} shared state checks in {batch_number} batches")
print("Count:", sum(totals(*root)[1] for root in roots))
