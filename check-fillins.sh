#!/bin/sh
# Pre-send check: fail if any [[FILL-IN marker remains in the given handoff file(s).
# Usage: ./check-fillins.sh handoff.md [more.md ...]
# Exit codes: 0 no markers, 1 markers found, 2 usage error or unreadable file.
set -eu
if [ "$#" -lt 1 ]; then
  echo "usage: $0 FILE [FILE ...]" >&2
  exit 2
fi
status=0
for f in "$@"; do
  if [ ! -r "$f" ]; then
    echo "cannot read: $f" >&2
    exit 2
  fi
  if grep -n '\[\[FILL-IN' "$f"; then
    echo "FAIL: $f still has [[FILL-IN]] markers (lines above)" >&2
    status=1
  else
    echo "ok: $f"
  fi
done
exit "$status"
