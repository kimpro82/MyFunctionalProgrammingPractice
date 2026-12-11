#!/usr/bin/env bash
# Build the project, then run either a file or the dedicated Aesop trace example.
set -euo pipefail
export PATH="$HOME/.elan/bin:$PATH"
lake --quiet build
if [[ "${1:-}" == "--trace" ]]; then
  lake env lean -D trace.aesop=true -D trace.aesop.stats=true --run TraceSearch.lean |
    sed -E 's/^info: [^:]+:[0-9]+:[0-9]+: //'
else
  lake env lean --run "$1" |
    sed -E 's/^info: [^:]+:[0-9]+:[0-9]+: //'
fi
