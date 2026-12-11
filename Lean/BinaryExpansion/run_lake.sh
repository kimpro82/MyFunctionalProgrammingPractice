#!/usr/bin/env bash
export PATH="$HOME/.elan/bin:$PATH"
# lake build
lake env lean --run "$1"
# lake env lean "$1"
