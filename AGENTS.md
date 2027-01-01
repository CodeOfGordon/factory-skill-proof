# PROJECT_NAME: agent instructions

> ONE_LINE_PURPOSE

## Commands
- Check everything: `scripts/verify.sh`

## Rules
- Done means `scripts/verify.sh` passes. Write the failing test first.
- Work on a branch named `agent/<short-name>`, push it, open a PR with `Closes #N`. Never push to `main` or merge.
- Never edit guardrail files (`scripts/verify.sh`, lint and type config, `.claude/`, `.github/`). If a rule is wrong, stop and ask.
- No comments, except a doc comment on an export. Say it with a name, a type or a small function.
- Never commit secrets or `.env` files.
