#!/usr/bin/env bash
set -euo pipefail
file_path="$(jq -r '.tool_input.file_path // empty')"
cd "${CLAUDE_PROJECT_DIR:?}"
relative_path="${file_path#"$PWD"/}"
[[ "$relative_path" =~ ^(src|tests)/.*\.tsx?$ && -f "$relative_path" ]] || exit 0

if ! output="$(./node_modules/.bin/eslint --max-warnings 0 "$relative_path" 2>&1)"; then
  head -n 30 <<<"$output" >&2
  exit 2
fi
