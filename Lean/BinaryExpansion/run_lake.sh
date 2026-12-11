#!/usr/bin/env bash
set -euo pipefail
export PATH="$HOME/.elan/bin:$PATH"

file=""
if (($#)); then
  if [[ "$1" != "--run" || $# -ne 2 ]]; then
    echo "Usage: $0 [--run LeanFile.lean]" >&2
    exit 2
  fi
  file="$2"
fi

lake --quiet build BinaryExistence BinaryUniqueness
if [[ -n "$file" ]]; then
  lake env lean --run "$file" |
    sed -E 's/^info: [^:]+:[0-9]+:[0-9]+: //'
fi
