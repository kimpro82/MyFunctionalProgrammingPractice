#!/usr/bin/env bash
# Build the project, then run either a file or the dedicated Aesop trace example.
set -euo pipefail
export PATH="$HOME/.elan/bin:$PATH"
lake --quiet build BinaryExistence BinaryUniqueness SearchTuning

trace=false
stats=false
file=""
while (($#)); do
  case "$1" in
    --trace)
      trace=true
      shift
      ;;
    --stats)
      stats=true
      shift
      ;;
    --run)
      if (($# < 2)) || [[ "$2" == --* ]]; then
        echo "Error: --run requires a Lean filename." >&2
        echo "Usage: $0 [--trace] [--stats] [--run LeanFile.lean]" >&2
        exit 2
      fi
      file="$2"
      shift 2
      ;;
    *)
      echo "Error: select a Lean file with --run <LeanFile.lean>." >&2
      echo "Usage: $0 [--trace] [--stats] [--run LeanFile.lean]" >&2
      exit 2
      ;;
  esac
done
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

if [[ -n "$file" ]]; then
  lake env lean --run "$file" |
    sed -E 's/^info: [^:]+:[0-9]+:[0-9]+: //'
fi
