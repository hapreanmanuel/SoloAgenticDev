#!/usr/bin/env bash
# Runs every template test. Exits non-zero if any fails.
cd "$(dirname "$0")" || exit 1
rc=0
for t in decisions-check.sh acceptance-tests.sh triggers.sh effort.sh; do
  echo "== $t"
  bash "$t" || rc=1
done
exit $rc
