#!/bin/sh
set -eu
cd "$(dirname "$0")"
export ELAN_TOOLCHAIN="$(cat lean-toolchain)"
if [ "${SKIP_CACHE:-0}" != 1 ]; then
    modules=$(awk '/^import Mathlib[.]/ {print $2}' Ford823.lean Ford824.lean | sort -u)
    lake exe cache get $modules
fi
log=$(mktemp)
trap 'rm -f "$log"' EXIT
if ! sh verify-ford823.sh > "$log"; then
    cat "$log"
    exit 1
fi
cat "$log"
grep -Fqx "'Window.FordInterval.ford_8_23' depends on axioms: [propext, Classical.choice, Quot.sound]" "$log"
grep -Fq "accepted Ford823 (" "$log"
if ! sh verify-ford824.sh > "$log"; then
    cat "$log"
    exit 1
fi
cat "$log"
grep -Fqx "'Window.FordTable.ford_8_24' depends on axioms: [propext, Classical.choice, Quot.sound]" "$log"
grep -Fq "accepted Ford824 (" "$log"
echo 'All checks passed.'
