#!/usr/bin/env bash
# Runs templates/checks/acceptance-tests.sh against throwaway git repos. Each case builds a main
# branch, points origin/main at it, adds the pull request's commits on a feature branch and runs the
# check with BASE_REF=main, as GitHub does for a pull request.
set -u
source "$(dirname "$0")/lib.sh"

check="$repo_root/templates/checks/acceptance-tests.sh"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

# new_repo NAME: creates an empty repo with one commit on main and cds into it.
new_repo() {
  repo="$work/$1"
  mkdir -p "$repo" && cd "$repo" || exit 1
  git init -q -b main
  git config user.email test@example.com
  git config user.name Test
  git config commit.gpgsign false
  git config core.autocrlf false
  echo base > README.md
  git add -A && git commit -qm "Base"
}

# task FILE PATH...: writes a task file whose Acceptance tests section lists each PATH as written.
task() {
  local file=$1; shift
  mkdir -p "$(dirname "$file")"
  { printf '# Task\n\n- **Status:** Tested\n\n## Acceptance tests\n\n'
    for p in "$@"; do printf -- '- %s\n' "$p"; done
    printf '\n## Evidence\n'; } > "$file"
}

# put FILE [TEXT]: writes TEXT (default: a changing line) to FILE.
put() { mkdir -p "$(dirname "$1")"; printf '%s\n' "${2:-$RANDOM$RANDOM}" > "$1"; }

commit() { git add -A && git commit -qm "$1"; }

# start_pr: freezes main as the base and starts the feature branch.
start_pr() { git update-ref refs/remotes/origin/main main; git checkout -qb feature; }

# expect pass|fail NAME [TEXT]: runs the check; a fail must print TEXT.
expect() {
  local out rc
  out=$(BASE_REF=main run_check "$check" "$repo" 2>&1); rc=$?
  if [ "$1" = pass ]; then
    if [ $rc -eq 0 ] && ! grep -q '::error' <<<"$out"; then pass "$2"; else fail "$2" "exit $rc"$'\n'"$out"; fi
  else
    if [ $rc -ne 0 ] && grep -qF -- "${3:-::error}" <<<"$out"; then pass "$2"
    else fail "$2" "exit $rc, expected: ${3:-::error}"$'\n'"$out"; fi
  fi
  cd "$work" || exit 1
}

link() { printf '[%s](/%s)' "$1" "$1"; }

# --- Passing cases

new_repo no-task; start_pr
put src/app.py; commit "Change code"
expect pass "no task file touched"

new_repo tests-then-code; start_pr
task tasks/001-signup.md "$(link src/test/signup_test.py)"; put src/test/signup_test.py
commit "Acceptance tests for task 001"
put src/signup.py; commit "Implement signup"
expect pass "implementer changes only code"

new_repo test-writer-fix; start_pr
task tasks/001-signup.md "$(link src/test/signup_test.py)"; put src/test/signup_test.py
commit "Acceptance tests for task 001"
put src/test/signup_test.py; commit "Acceptance tests for task 001"
expect pass "matching test writer commit fixes its own test"

new_repo moved-to-done; start_pr
task tasks/001-signup.md "$(link src/test/signup_test.py)"; put src/test/signup_test.py
commit "Acceptance tests for task 001"
put src/signup.py; mkdir -p tasks/done; git mv tasks/001-signup.md tasks/done/001-signup.md
commit "Implement signup"
expect pass "task moved to tasks/done, code only"

new_repo shared-helper; start_pr
task tasks/001-signup.md "$(link src/test/helper.py)"; task tasks/002-login.md "$(link src/test/helper.py)"
put src/test/helper.py; commit "Acceptance tests for task 001"
put src/test/helper.py; commit "Acceptance tests for task 002"
expect pass "helper listed by two tasks, changed by either task's test writer"

new_repo subject-suffix; start_pr
task tasks/001-signup.md "$(link src/test/signup_test.py)"; put src/test/signup_test.py
commit "Acceptance tests for task 1: fix the fixture"
expect pass "test writer commit with suffix and unpadded number"

new_repo plain-merge
task tasks/001-signup.md "$(link src/test/signup_test.py)"; put src/test/signup_test.py
commit "Acceptance tests for task 001"
git checkout -qb feature; put src/signup.py; echo "Passes." >> tasks/001-signup.md; commit "Implement signup"
git checkout -q main; put src/test/signup_test.py; commit "Acceptance tests for task 001"
git checkout -q feature; git merge -q --no-edit main
git update-ref refs/remotes/origin/main main
expect pass "plain merge brings a test change from main"

# --- Failing cases

new_repo edits-test; start_pr
task tasks/001-signup.md "$(link src/test/signup_test.py)"; put src/test/signup_test.py
commit "Acceptance tests for task 001"
put src/test/signup_test.py; commit "Implement signup"
expect fail "implementer edits a listed test" "changes acceptance test src/test/signup_test.py"

new_repo backtick-path; start_pr
task tasks/001-signup.md '`src/test/signup_test.py`'; put src/test/signup_test.py
commit "Acceptance tests for task 001"
put src/test/signup_test.py; commit "Implement signup"
expect fail "listed as a code span" "changes acceptance test src/test/signup_test.py"

new_repo unlist-in-range; start_pr
task tasks/001-signup.md "$(link src/test/signup_test.py)"; put src/test/signup_test.py
commit "Acceptance tests for task 001"
task tasks/001-signup.md; put src/test/signup_test.py; commit "Implement signup"
expect fail "test unlisted from the task file within the pull request" "changes acceptance test src/test/signup_test.py"

new_repo unlist-from-base
task tasks/001-signup.md "$(link src/test/signup_test.py)"; put src/test/signup_test.py
commit "Acceptance tests for task 001"
start_pr
task tasks/001-signup.md; put src/test/signup_test.py; commit "Implement signup"
expect fail "test unlisted from a task file listed on the base branch" "changes acceptance test src/test/signup_test.py"

new_repo wrong-task-number; start_pr
task tasks/001-signup.md "$(link src/test/signup_test.py)"; put src/test/signup_test.py
task tasks/002-login.md "$(link src/test/login_test.py)"; put src/test/login_test.py
commit "Acceptance tests for task 001"
put src/test/signup_test.py; commit "Acceptance tests for task 002"
expect fail "test writer commit for another task" "changes acceptance test src/test/signup_test.py"

new_repo draft-task; start_pr
task tasks/signup.md "$(link src/test/signup_test.py)"; put src/test/signup_test.py
commit "Acceptance tests for task 001"
expect fail "draft task without a number exempts no commit" "changes acceptance test src/test/signup_test.py. Stop"

new_repo number-prefix; start_pr
task tasks/001-signup.md "$(link src/test/signup_test.py)"; put src/test/signup_test.py
commit "Acceptance tests for task 0012"
expect fail "test writer commit whose number only starts like the task's" "Only a commit named \"Acceptance tests for task 001\""

new_repo evil-merge
task tasks/001-signup.md "$(link src/test/signup_test.py)"; put src/test/signup_test.py
commit "Acceptance tests for task 001"
git checkout -qb feature; put src/signup.py; echo "Passes." >> tasks/001-signup.md; commit "Implement signup"
git checkout -q main; put src/other.py; commit "Other work"
git checkout -q feature; git merge -q --no-commit main >/dev/null 2>&1; put src/test/signup_test.py; commit "Merge main"
git update-ref refs/remotes/origin/main main
expect fail "merge commit edits a listed test" "(Merge main) changes acceptance test src/test/signup_test.py"

unsupported="holds a space or an encoded character"

new_repo raw-space; start_pr
task tasks/001-signup.md "$(link 'src/test/my test.py')"; put "src/test/my test.py"
commit "Acceptance tests for task 001"
expect fail "path with a raw space" "path \"src/test/my test.py\" $unsupported"

new_repo encoded-space; start_pr
task tasks/001-signup.md '[src/test/my test.py](/src/test/my%20test.py)'; put "src/test/my test.py"
commit "Acceptance tests for task 001"
expect fail "path with an encoded space" "path \"src/test/my%20test.py\" $unsupported"

new_repo encoded-non-ascii; start_pr
task tasks/001-signup.md '[café.py](/caf%C3%A9.py)'; put "café.py"
commit "Acceptance tests for task 001"
expect fail "path with an encoded non-ASCII character" "path \"caf%C3%A9.py\" $unsupported"

# --- Run locally, with no BASE_REF set

new_repo local-run; start_pr
task tasks/001-signup.md "$(link src/test/signup_test.py)"; put src/test/signup_test.py
commit "Acceptance tests for task 001"
put src/test/signup_test.py; commit "Implement signup"
out=$(env -u BASE_REF bash -c 'cd "$1" && bash "$2"' _ "$repo" "$check" 2>&1); rc=$?
if [ $rc -ne 0 ] && grep -qF "changes acceptance test src/test/signup_test.py" <<<"$out"; then
  pass "local run compares with origin/main by default"
else fail "local run compares with origin/main by default" "exit $rc"$'\n'"$out"; fi
cd "$work" || exit 1

summary
