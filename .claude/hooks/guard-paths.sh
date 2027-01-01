#!/usr/bin/env bash
set -euo pipefail
shopt -s nocasematch

file_path="$(jq -er '.tool_input.file_path // .tool_input.notebook_path')" ||
  { echo "guard: no file path in the hook input, so blocking" >&2; exit 2; }
project_dir="${CLAUDE_PROJECT_DIR:-$PWD}"
relative_path="${file_path#"$project_dir"/}"
relative_path="${relative_path#./}"

case "$relative_path" in
  .env.example) exit 0 ;;
  *..*|.env|.env.*|.claude/*|.github/*|scripts/verify.sh|*eslint.config.*|tsconfig.json|vitest.config.ts|ruff.toml|mypy.ini)
    echo "Blocked: $relative_path is a guardrail or secret file. Fix the code instead. If the rule itself is wrong, stop and ask the human." >&2
    exit 2 ;;
esac
