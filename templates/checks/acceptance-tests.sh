#!/usr/bin/env bash
# Fails when a commit of the branch changes a file listed in the Acceptance tests section of a task
# file the branch touches, unless the commit is named "Acceptance tests for task NNN" and NNN is the
# number of a task that lists the file. A file counts as listed if any version of the task file
# lists it, on the base branch or in the branch. A merge commit counts only for what it changes
# itself. Listed paths may hold no spaces or encoded characters.
#
# Run it from the repository root after `git fetch`. It compares HEAD with origin/$BASE_REF, which
# CI sets to the pull request's base branch; locally it defaults to main.
set -e
BASE_REF=${BASE_REF:-main}
set -f
base=$(git merge-base "origin/$BASE_REF" HEAD)
commits=$(git rev-list "$base"..HEAD)
# Every task file a commit touches, under its old and new name.
tasks=$(git -c core.quotePath=false log --no-renames --format= --name-only "$base"..HEAD -- 'tasks/*.md' | sort -u)
# Each path listed by any version of those task files, as "task number<TAB>path".
listed=$(printf '%s\n' "$tasks" | while IFS= read -r task; do
  [ -n "$task" ] || continue
  num=$(basename "$task" | sed -n 's/^\([0-9][0-9]*\)-.*/\1/p')
  for rev in $base $commits; do
    git cat-file -e "$rev:$task" 2>/dev/null || continue
    git cat-file -p "$rev:$task" | awk -v num="$num" '
      { sub(/\r$/, "") }
      /^## / { s = ($0 ~ /^## Acceptance tests[ \t]*$/); next }
      s && /^- / {
        p = substr($0, 3)
        if (match(p, /\]\([^)]*\)/)) p = substr(p, RSTART + 2, RLENGTH - 3)
        gsub(/`/, "", p); sub(/^\//, "", p); sub(/[ \t]+$/, "", p)
        if (p != "") print num "\t" p
      }'
  done
done | sort -u)
if [ -z "$listed" ]; then
  echo "No acceptance tests listed."
  exit 0
fi
bad=$(printf '%s\n' "$listed" | cut -f 2- | grep '[ %]' | sort -u || true)
if [ -n "$bad" ]; then
  printf '%s\n' "$bad" | while IFS= read -r p; do
    echo "::error::Acceptance test path \"$p\" holds a space or an encoded character, which this check does not support. Rename the file and list the new path."
  done
  exit 1
fi
fail=0
for commit in $commits; do
  subject=$(git log -1 --format=%s "$commit")
  own=$(printf '%s\n' "$subject" | sed -n 's/^Acceptance tests for task \([0-9][0-9]*\)\([^0-9].*\)\{0,1\}$/\1/p')
  # For a merge, only files whose result differs from every parent.
  changed=$(git -c core.quotePath=false diff-tree --cc --no-commit-id --name-only -r "$commit")
  for path in $(printf '%s\n' "$listed" | cut -f 2- | sort -u); do
    printf '%s\n' "$changed" | grep -qxF -- "$path" || continue
    owners=$(printf '%s\n' "$listed" | awk -F '\t' -v p="$path" '$2 == p && $1 != "" { printf "%s%s", sep, $1; sep = " " }')
    if [ -n "$own" ]; then for n in $owners; do [ $((10#$n)) -eq $((10#$own)) ] && continue 2; done; fi
    hint=""
    [ -z "$owners" ] || hint=" of task $owners. Only a commit named \"Acceptance tests for task ${owners%% *}\" may change it"
    echo "::error::Commit $commit ($subject) changes acceptance test $path$hint. Stop and ask the developer instead."
    fail=1
  done
done
exit $fail
