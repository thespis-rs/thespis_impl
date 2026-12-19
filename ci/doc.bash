#!/usr/bin/bash

# fail fast
#
set -e

# print each command before it's executed
#
set -x

# only works on nightly because of features like doc_cfg
#
export RUSTDOCFLAGS="-D warnings"

cargo doc --all-features --no-deps
cargo test --all-features --doc
