#!/bin/sh
# Offline test for check-fillins.sh
set -eu
here=$(cd "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
printf 'done\n' > "$tmp/clean.md"
printf 'x [[FILL-IN - something]]\n' > "$tmp/dirty.md"
sh "$here/check-fillins.sh" "$tmp/clean.md" >/dev/null
if sh "$here/check-fillins.sh" "$tmp/dirty.md" >/dev/null 2>&1; then echo "FAIL: dirty passed"; exit 1; fi
if sh "$here/check-fillins.sh" "$tmp/dirty.md" "$tmp/clean.md" >/dev/null 2>&1; then echo "FAIL: mixed passed"; exit 1; fi
set +e; sh "$here/check-fillins.sh" >/dev/null 2>&1; rc=$?; set -e
[ "$rc" -eq 2 ] || { echo "FAIL: usage rc=$rc"; exit 1; }
if sh "$here/check-fillins.sh" "$here/TEMPLATE.md" >/dev/null 2>&1; then echo "FAIL: TEMPLATE should fail"; exit 1; fi
echo "PASS"
