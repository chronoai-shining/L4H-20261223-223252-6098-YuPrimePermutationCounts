#!/bin/sh
set -eu
if [ "$#" -ne 2 ]; then
    printf '%s\n' 'Usage: replay.sh /path/to/Count.lean /path/to/a-new-replay-directory' >&2
    exit 2
fi

evidence=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
root=$(CDPATH= cd -- "$evidence/../.." && pwd)
earlier="$root/proof-evidence/yu-kernel-prefix"
count_source=$1
replay=$2
expected_count=$(cat "$earlier/Count.sha256")
actual_count=$(shasum -a 256 "$count_source" | awk '{print $1}')
if [ "$actual_count" != "$expected_count" ]; then
    printf '%s\n' 'Count.lean differs from the pinned recurrence proof.' >&2
    exit 1
fi

mkdir "$replay"
cp "$count_source" "$replay/Count.lean"
cp "$root/lean/targets/proposition/Target.lean" "$replay/Target.lean"
cp "$earlier"/YuFastCount.lean "$earlier"/YuCore.lean "$earlier"/YuCoreBridge.lean \
   "$earlier"/YuParity.lean "$evidence"/*.lean "$replay/"
cd "$replay"
dependency_path=${LEAN_PATH:?Set LEAN_PATH to the pinned Lake environment}
export LEAN_PATH="$PWD:$dependency_path"
toolchain=leanprover/lean4:v4.35.0
compile() {
    elan run "$toolchain" lean -j1 --trust=0 -DwarningAsError=true -t0 -o "$1.olean" "$1.lean"
}
for module in Target Count YuFastCount YuCore YuCoreBridge YuParity YuTightParity \
    YuAlternateBridge YuPairedCore YuPaired; do
    compile "$module"
done
elan run "$toolchain" leanchecker YuPaired
