#!/usr/bin/env bash
export PATH="$HOME/.elan/bin:$PATH"
lean "$1" && printf 'Lean check passed: %s\n' "$1"
