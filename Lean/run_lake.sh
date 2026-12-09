#!/usr/bin/env bash
set -euo pipefail

export PATH="$HOME/.elan/bin:$PATH"

if [[ $# -ne 1 ]]; then
  printf 'Usage: %s <LeanFile.lean>\n' "$0" >&2
  exit 2
fi

project_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
lean_file="$1"
if [[ "$lean_file" != /* ]]; then
  lean_file="$PWD/$lean_file"
fi

if [[ ! -f "$lean_file" ]]; then
  printf 'Lean file not found: %s\n' "$lean_file" >&2
  exit 1
fi

cd "$project_dir"
lake --version
lake build
lake env lean --run "$lean_file"
