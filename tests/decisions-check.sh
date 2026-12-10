#!/usr/bin/env bash
# Runs templates/decisions-check.yml against each fixture in fixtures/decisions/. A pass fixture
# must exit 0 with no error; a fail fixture must exit non-zero and print the text in its first-line
# comment, <!-- expect: TEXT -->.
set -u
source "$(dirname "$0")/lib.sh"

template="$repo_root/templates/decisions-check.yml"
step="Check docs/decisions.md"
fixtures="$repo_root/tests/fixtures/decisions"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

check() {
  rm -rf "$work/docs"
  if [ -n "$1" ]; then mkdir -p "$work/docs" && cp "$1" "$work/docs/decisions.md"; fi
  out=$(run_step "$template" "$step" "$work" 2>&1)
  rc=$?
}

check ""
if [ $rc -eq 0 ]; then pass "no decisions file"; else fail "no decisions file" "$out"; fi

for f in "$fixtures"/pass/*.md; do
  check "$f"
  if [ $rc -eq 0 ] && ! grep -q '::error' <<<"$out"; then pass "pass/$(basename "$f")"
  else fail "pass/$(basename "$f")" "$out"; fi
done

for f in "$fixtures"/fail/*.md; do
  expect=$(sed -n '1s/^<!-- expect: \(.*\) -->\r\{0,1\}$/\1/p' "$f")
  check "$f"
  if [ -z "$expect" ]; then fail "fail/$(basename "$f")" "No <!-- expect: ... --> line"
  elif [ $rc -ne 0 ] && grep -qF -- "$expect" <<<"$out"; then pass "fail/$(basename "$f")"
  else fail "fail/$(basename "$f")" "exit $rc, expected: $expect"$'\n'"$out"; fi
done

summary
