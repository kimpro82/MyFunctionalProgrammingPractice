#!/usr/bin/env bash
# Build the project, then run either a file or the dedicated Aesop trace example.
set -euo pipefail
export PATH="$HOME/.elan/bin:$PATH"
lake --quiet build

trace=false
stats=false
file=""
for arg in "$@"; do
  case "$arg" in
    --trace) trace=true ;;
    --stats) stats=true ;;
    *)
      if [[ -n "$file" ]]; then
        echo "Usage: $0 [--trace] [LeanFile.lean]" >&2
        exit 2
      fi
      file="$arg"
      ;;
  esac
done
file="${file:-Main.lean}"

if [[ "$trace" == true ]]; then
  printf '%s\n' "=== Aesop Detailed Search Trace ==="
  lake env lean -D trace.aesop=true --run TraceSearch.lean |
    sed -E 's/^info: [^:]+:[0-9]+:[0-9]+: //'
  printf '\n'
fi

if [[ "$stats" == true ]]; then
  printf '%s\n' "=== Aesop Search Statistics ==="
  lake env lean -D trace.aesop.stats=true --run TraceSearch.lean |
    sed -E 's/^info: [^:]+:[0-9]+:[0-9]+: //'
  printf '\n'
fi

lake env lean --run "$file" |
  sed -E 's/^info: [^:]+:[0-9]+:[0-9]+: //'
