#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
bin=./node_modules/.bin

"$bin/tsc" -p tsconfig.json
"$bin/eslint" --max-warnings 0 .
"$bin/vitest" run
echo "verify: all checks passed"
