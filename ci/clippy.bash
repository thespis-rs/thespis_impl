#!/usr/bin/bash

# fail fast
#
set -e

# print each command before it's executed
#
set -x

cargo clippy --tests --examples --benches --all-features -- -D warnings
cargo clippy --tests --examples --benches --no-default-features -- -D warnings
cargo clippy --target wasm32-unknown-unknown --tests --no-default-features -- -D warnings
