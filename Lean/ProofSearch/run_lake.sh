#!/usr/bin/env bash
# Build the project, run the requested Lean file, and hide source-location prefixes.
set -euo pipefail
export PATH="$HOME/.elan/bin:$PATH"
lake --quiet build
lake env lean --run "$1" | sed -E 's/^info: Main\.lean:[0-9]+:[0-9]+: //'
