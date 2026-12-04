#!/usr/bin/env bash
# Gap lane: one keyword per run. Cron starts it every 10 minutes; the lock keeps one alive.
set -uo pipefail
cd "$(dirname "$0")/.."
# Put the directory that holds `claude` first: cron's PATH is short, and a failed update can move the binary.
export PATH="${CLAUDE_BIN_DIR:-$HOME/.local/bin}:/usr/local/bin:/usr/bin:/bin"
# Use the account logged in with `claude /login`, not an old token left in the environment.
unset CLAUDE_CODE_OAUTH_TOKEN
exec 9>run-variants.lock
flock -n 9 || exit 0
git pull -q || true
echo "=== variants $(date -u +%FT%TZ)" >> run.log
timeout 3h claude -p "$(cat prompts/gap-lane.md)" --model "${SEO_MODEL:-opus}" --dangerously-skip-permissions >> run.log 2>&1
