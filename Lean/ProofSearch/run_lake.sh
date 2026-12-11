#!/usr/bin/env bash
set -euo pipefail
export PATH="$HOME/.elan/bin:$PATH"

trace=false
stats=false
file=""
while (($#)); do
  case "$1" in
    --trace) trace=true ;;
    --stats) stats=true ;;
    --run)
      (($# >= 2)) && [[ "$2" != --* ]] || {
        echo "Usage: $0 [--trace] [--stats] [--run LeanFile.lean]" >&2
        exit 2
      }
      file="$2"
      shift
      ;;
    *)
      echo "Usage: $0 [--trace] [--stats] [--run LeanFile.lean]" >&2
      exit 2
      ;;
  esac
  shift
done

run_aesop() {
  printf '=== %s ===\n' "$1"
  lake env lean -D "$2=true" --run TraceSearch.lean |
    sed -E 's/^info: [^:]+:[0-9]+:[0-9]+: //'
  printf '\n'
}

lake --quiet build BinaryExistence BinaryUniqueness SearchTuning
[[ "$trace" == false ]] || run_aesop "Aesop Detailed Search Trace" trace.aesop
[[ "$stats" == false ]] || run_aesop "Aesop Search Statistics" trace.aesop.stats
[[ -z "$file" ]] || lake env lean --run "$file" |
  sed -E 's/^info: [^:]+:[0-9]+:[0-9]+: //'
