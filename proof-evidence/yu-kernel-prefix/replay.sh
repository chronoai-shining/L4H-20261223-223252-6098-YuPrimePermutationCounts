#!/bin/sh
set -eu
if [ "$#" -lt 1 ]; then
    printf '%s\n' 'Usage: replay.sh /path/to/Count.lean [14] [15] [16] [17] [18]' >&2
    exit 2
fi
count_source=$1
shift
evidence=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
root=$(CDPATH= cd -- "$evidence/../.." && pwd)
actual=$(shasum -a 256 "$count_source" | awk '{print $1}')
expected=$(cat "$evidence/Count.sha256")
if [ "$actual" != "$expected" ]; then
    printf '%s\n' 'Count.lean does not match the recurrence proof used for this checkpoint.' >&2
    exit 1
fi
replay=$(mktemp -d)
trap 'rm -r "$replay"' EXIT
cp "$root/lean/targets/proposition/Target.lean" "$replay/Target.lean"
cp "$count_source" "$replay/Count.lean"
cp "$evidence"/*.lean "$replay/"
cd "$replay"
dependency_path=${LEAN_PATH:?Set LEAN_PATH to the pinned Mathlib environment}
export LEAN_PATH="$replay:$dependency_path"
toolchain=leanprover/lean4:v4.35.0
compile() {
    lean "+$toolchain" -j1 --trust=0 -DwarningAsError=true -o "$1.olean" "$1.lean"
}
compile Target
compile Count
compile YuFastCount
compile YuCore
compile YuCoreBridge
for order in 12 13; do
    for leaf in YuSplit"$order"First*.lean; do
        compile "${leaf%.lean}"
    done
    compile "YuSplit$order"
    leanchecker "+$toolchain" "YuSplit$order"
done

for order in "$@"; do
    set --
    case "$order" in
        14) cutoff=2500; batch_cost=35000 ;;
        15) cutoff=1500; batch_cost=40000 ;;
        16) cutoff=1600; batch_cost=50000 ;;
        17) cutoff=1100; batch_cost=42000; compile YuParity; set -- --parity ;;
        18) cutoff=850; batch_cost=48000; compile YuParity; set -- --parity ;;
        *) printf '%s\n' "Unsupported memoized order: $order" >&2; exit 2 ;;
    esac
    python3 "$evidence/generate_memo_certificate.py" "$order" "$cutoff" "$batch_cost" "$replay/memo$order" "$@"
    (
        cd "$replay/memo$order"
        while IFS="$(printf '\t')" read -r digest name; do
            actual=$(shasum -a 256 "$name" | awk '{print $1}')
            if [ "$actual" != "$digest" ]; then
                printf '%s\n' "Certificate source mismatch: $name" >&2
                exit 1
            fi
        done < "$evidence/order$order-hashes.tsv"
        export LEAN_PATH="$PWD:$LEAN_PATH"
        for batch in YuMemo"$order"Batch*.lean; do
            compile "${batch%.lean}"
        done
        compile "YuMemo${order}Result"
        leanchecker "+$toolchain" "YuMemo${order}Result"
    )
done
