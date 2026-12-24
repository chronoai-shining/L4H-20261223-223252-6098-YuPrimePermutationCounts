#!/bin/sh
set -eu
if [ "$#" -ne 1 ]; then
    printf '%s\n' 'Usage: replay.sh /path/to/Count.lean' >&2
    exit 2
fi
evidence=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
root=$(CDPATH= cd -- "$evidence/../.." && pwd)
actual=$(shasum -a 256 "$1" | awk '{print $1}')
expected=$(cat "$evidence/Count.sha256")
if [ "$actual" != "$expected" ]; then
    printf '%s\n' 'Count.lean does not match the recurrence proof used for this checkpoint.' >&2
    exit 1
fi
replay=$(mktemp -d)
trap 'rm -r "$replay"' EXIT
cp "$root/lean/targets/proposition/Target.lean" "$replay/Target.lean"
cp "$1" "$replay/Count.lean"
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
