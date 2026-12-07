#!/usr/bin/env bash
# SessionStart hook: fast-forward to the latest upstream before Claude starts coding.
# Never fails the session; stdout is added to Claude's context.
cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0

git rev-parse --is-inside-work-tree >/dev/null 2>&1 || exit 0
git rev-parse --abbrev-ref '@{u}' >/dev/null 2>&1 || { echo "git pull skipped: no upstream configured."; exit 0; }

if out=$(git pull --ff-only 2>&1); then
  echo "git pull --ff-only: $out"
else
  echo "git pull --ff-only FAILED (continuing): $out"
fi
exit 0
