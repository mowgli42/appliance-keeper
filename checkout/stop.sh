#!/usr/bin/env bash
# Stop dev server started by checkout/start.sh (idempotent).
set -euo pipefail
art="${CHECKOUT_ARTIFACTS:-}"
[[ -n "$art" && -f "$art/pids.txt" ]] || exit 0

while read -r pid; do
  [[ -n "$pid" ]] || continue
  pkill -TERM -P "$pid" 2>/dev/null || true
  kill -TERM "$pid" 2>/dev/null || true
done <"$art/pids.txt"

sleep 0.5
while read -r pid; do
  [[ -n "$pid" ]] || continue
  pkill -KILL -P "$pid" 2>/dev/null || true
  kill -KILL "$pid" 2>/dev/null || true
done <"$art/pids.txt"