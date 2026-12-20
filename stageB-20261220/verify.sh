#!/bin/sh
set -eu
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
for name in check signs latin examples hyperplanes; do
    result="$name"
    if [ "$name" = check ]; then result=checks; fi
    python3 "$name.py" > "$work/$result.txt"
    diff -u "$result.txt" "$work/$result.txt"
    echo "$name passed"
done
