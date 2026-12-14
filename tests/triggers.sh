#!/usr/bin/env bash
# Checks when each template runs: on pull requests, skipping drafts until they are marked ready,
# with a job timeout, and with a paths filter that covers the file its step reads. A filter that
# misses that file would skip the check and leave the pull request green.
set -u
source "$(dirname "$0")/lib.sh"

# section FILE KEY: prints the lines of the top-level block KEY, without CRs.
section() { awk -v k="$2:" '{ sub(/\r$/, "") } /^[^ #]/ { on = ($0 == k) } on' "$1"; }

for name in acceptance-tests decisions-check; do
  t="$repo_root/templates/$name.yml"
  on=$(section "$t" on)
  jobs=$(section "$t" jobs)
  if grep -qE '^ +types: \[opened, synchronize, reopened, ready_for_review\]$' <<<"$on"; then
    pass "$name runs when a draft is marked ready"
  else fail "$name runs when a draft is marked ready" "$on"; fi
  if grep -qE '^ +if: github\.event\.pull_request\.draft == false$' <<<"$jobs"; then
    pass "$name skips drafts"
  else fail "$name skips drafts" "$jobs"; fi
  if grep -qE '^ +timeout-minutes: [0-9]+$' <<<"$jobs"; then
    pass "$name has a timeout"
  else fail "$name has a timeout" "$jobs"; fi
done

# The acceptance check reads task files and the files they list anywhere in the repo, so a paths
# filter could skip it while a listed test changes.
if grep -qE '^ +paths(-ignore)?:' <<<"$(section "$repo_root/templates/acceptance-tests.yml" on)"; then
  fail "acceptance-tests has no paths filter"
else pass "acceptance-tests has no paths filter"; fi

# The decisions check reads only the file its step names.
t="$repo_root/templates/decisions-check.yml"
read_file=$(extract_run "$t" "Check docs/decisions.md" | sed -n 's/^file=//p')
filter=$(section "$t" on | awk '/^ +paths:/ { p = 1; next } p && /^ +- / { sub(/^ +- /, ""); print; next } { p = 0 }')
if [ -n "$read_file" ] && [ "$filter" = "$read_file" ]; then
  pass "decisions-check filter is the file it reads"
else fail "decisions-check filter is the file it reads" "reads: $read_file"$'\n'"filter: $filter"; fi

summary
