#!/usr/bin/env bash
# Fail when a tracked file holds a local home path, which would publish a developer's username.
# Matches /Users/<name>/, /home/<name>/ and Claude Code's encoded temp dir name -Users-<name>-.
# Placeholder names (user, someone, runner, example), <USER> and ~ pass.
# Prints only file:line, never the matched text, because CI logs of a public repository are public.
set -euo pipefail
cd "$(git rev-parse --show-toplevel)"
pattern='(/Users/|/home/)[A-Za-z0-9][A-Za-z0-9._-]*/|-Users-[A-Za-z0-9]'
allowed='^(/Users/|/home/)(user|someone|runner|example)/$'
hits=$(git grep -I -n -o -E "$pattern" -- . | while IFS= read -r line; do
  match=${line#*:*:}
  if ! printf '%s\n' "$match" | grep -qE "$allowed"; then
    printf '%s\n' "${line%%:"$match"}"
  fi
done | sort -u) || true
if [ -n "$hits" ]; then
  echo "Local home paths found (replace the user part with <USER>, or use ~ or a relative path):" >&2
  printf '%s\n' "$hits" >&2
  exit 1
fi
echo "No local home paths in tracked files"
