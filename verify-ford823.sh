#!/bin/sh
# Compile the full standalone file and replay its declarations in a fresh process.
set -eu
cd "$(dirname "$0")"
export ELAN_TOOLCHAIN="$(cat lean-toolchain)"
lean --version
tmp=$(mktemp -d)
trap 'find "$tmp" -maxdepth 1 -type f -name "Ford823.*" -delete; rmdir "$tmp"' EXIT
LEAN_PATH=$(lake env printenv LEAN_PATH)
export LEAN_PATH
echo "Checking Ford823.lean"
lean -DwarningAsError=true -o "$tmp/Ford823.olean" Ford823.lean
echo "Replaying Ford823"
LEAN_PATH="$tmp:$LEAN_PATH" lean -DwarningAsError=true --run Replay.lean Ford823
