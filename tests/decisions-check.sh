#!/usr/bin/env bash
# Runs templates/decisions-check.yml on fixtures/decisions/base.md as changed by each line of
# fixtures/decisions/cases.txt. A pass case must exit 0 with no error; any other case must exit
# non-zero and print its expected text.
set -u
source "$(dirname "$0")/lib.sh"

template="$repo_root/templates/decisions-check.yml"
step="Check docs/decisions.md"
fixtures="$repo_root/tests/fixtures/decisions"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

out=$(run_step "$template" "$step" "$work" 2>&1)
if [ $? -eq 0 ]; then pass "no decisions file"; else fail "no decisions file" "$out"; fi

mkdir -p "$work/docs"
while IFS='|' read -r name expect expr; do
  case "$name" in '#'* | '') continue ;; esac
  name=$(trim "$name"); expect=$(trim "$expect"); expr=$(trim "$expr")
  sed -e "$expr" "$fixtures/base.md" > "$work/docs/decisions.md"
  out=$(run_step "$template" "$step" "$work" 2>&1); rc=$?
  if [ "$expect" = pass ]; then
    if [ $rc -eq 0 ] && ! grep -q '::error' <<<"$out"; then pass "$name"; else fail "$name" "$out"; fi
  elif [ $rc -ne 0 ] && grep -qF -- "$expect" <<<"$out"; then pass "$name"
  else fail "$name" "exit $rc, expected: $expect"$'\n'"$out"; fi
done < "$fixtures/cases.txt"

summary
