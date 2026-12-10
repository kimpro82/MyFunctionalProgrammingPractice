#!/usr/bin/env bash
set -euo pipefail
export PATH="$HOME/.elan/bin:$PATH"
lake --quiet build
lake env lean --run "$1" | sed -E 's/^info: Main\.lean:[0-9]+:[0-9]+: //'
