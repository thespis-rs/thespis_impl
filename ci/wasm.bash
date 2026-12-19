#!/usr/bin/bash

# fail fast
#
set -e

# print each command before it's executed
#
set -x

export RUSTFLAGS="-D warnings"

# --no-default-features turns off not_wasm, so the examples, which don't build for wasm, are skipped.
#
wasm-pack test --headless --firefox --release -- --no-default-features
wasm-pack test --headless --firefox           -- --no-default-features
