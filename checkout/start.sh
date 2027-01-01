#!/usr/bin/env bash
# Start Vite dev server on the checkout-assigned port (127.0.0.1 only).
set -euo pipefail
: "${CHECKOUT_ARTIFACTS:?}"
: "${PORT:?}"
: "${LOOP_ROOT:?}"

# shellcheck source=/dev/null
source "${LOOP_ROOT}/scripts/checkout/_lib.sh"

if [[ ! -d node_modules ]]; then
  npm ci --no-audit --no-fund
fi

: >"${CHECKOUT_ARTIFACTS}/pids.txt"
./node_modules/.bin/vite dev --host 127.0.0.1 --port "$PORT" >>"${CHECKOUT_ARTIFACTS}/dev.log" 2>&1 &
echo $! >>"${CHECKOUT_ARTIFACTS}/pids.txt"
wait_for_port "$PORT" 30