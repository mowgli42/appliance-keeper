#!/usr/bin/env bash
# Fast functional check: dev server shell + key routes, then unit tests.
set -euo pipefail
: "${PORT:?}"

base="http://127.0.0.1:${PORT}"

html="$(curl -fsS "$base/")"
echo "$html" | grep -q '__sveltekit_dev'

for path in / /appliances/ /add/; do
  curl -fsS -o /dev/null "$base$path"
done

npm test