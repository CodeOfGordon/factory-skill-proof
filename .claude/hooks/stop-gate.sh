#!/usr/bin/env bash
set -euo pipefail
hook_input="$(cat)"
[[ "$(jq -r '.stop_hook_active // false' <<<"$hook_input")" == "true" ]] && exit 0

cd "${CLAUDE_PROJECT_DIR:-$(git rev-parse --show-toplevel)}"
if ! output="$(scripts/verify.sh 2>&1)"; then
  { echo "scripts/verify.sh failed. Fix this before you stop:"; tail -n 40 <<<"$output"; } >&2
  exit 2
fi
