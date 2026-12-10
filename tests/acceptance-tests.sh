#!/usr/bin/env bash
# Runs templates/acceptance-tests.yml against throwaway git repos. Each case builds a main branch,
# points origin/main at it, adds the pull request's commits on a feature branch and runs the step
# with BASE_REF=main, as GitHub does for a pull request.
set -u
source "$(dirname "$0")/lib.sh"

template="$repo_root/templates/acceptance-tests.yml"
step="Check acceptance test files"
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

# legacy_task FILE PATH...: writes a task file with the old `acceptance tests:` front matter.
legacy_task() {
  local file=$1; shift
  mkdir -p "$(dirname "$file")"
  { printf -- '---\nstatus: Tested\nacceptance tests:\n'
    for p in "$@"; do printf '  - %s\n' "$p"; done
    printf -- '---\n# Task\n'; } > "$file"
}

# put FILE [TEXT]: writes TEXT (default: a changing line) to FILE.
put() { mkdir -p "$(dirname "$1")"; printf '%s\n' "${2:-$RANDOM$RANDOM}" > "$1"; }

commit() { git add -A && git commit -qm "$1"; }

# start_pr: freezes main as the base and starts the feature branch.
start_pr() { git update-ref refs/remotes/origin/main main; git checkout -qb feature; }

# expect pass|fail NAME [TEXT]: runs the check; a fail must print TEXT.
expect() {
  local out rc
  out=$(BASE_REF=main run_step "$template" "$step" "$repo" 2>&1); rc=$?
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

new_repo legacy-pass; start_pr
legacy_task tasks/001-signup.md src/test/signup_test.py; put src/test/signup_test.py
commit "Acceptance tests for task 001"
put src/signup.py; commit "Implement signup"
expect pass "legacy front matter, code only"

new_repo spaces-pass; start_pr
task "tasks/001-signup.md" "$(link 'src/test/my signup test.py')"; put "src/test/my signup test.py"
commit "Acceptance tests for task 001"
put "src/my signup.py"; commit "Implement signup"
expect pass "path with spaces, code only"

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

new_repo legacy-fail; start_pr
legacy_task tasks/001-signup.md src/test/signup_test.py; put src/test/signup_test.py
commit "Acceptance tests for task 001"
put src/test/signup_test.py; commit "Implement signup"
expect fail "legacy front matter, implementer edits test" "changes acceptance test src/test/signup_test.py"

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

new_repo spaces-fail; start_pr
task tasks/001-signup.md "$(link 'src/test/my signup test.py')"; put "src/test/my signup test.py"
commit "Acceptance tests for task 001"
put "src/test/my signup test.py"; commit "Implement signup"
expect fail "path with spaces" "changes acceptance test src/test/my signup test.py"

new_repo spaces-encoded; start_pr
task tasks/001-signup.md '[src/test/my signup test.py](/src/test/my%20signup%20test.py)'
put "src/test/my signup test.py"; commit "Acceptance tests for task 001"
put "src/test/my signup test.py"; commit "Implement signup"
expect fail "path with spaces, percent-encoded link" "changes acceptance test src/test/my signup test.py"

new_repo draft-task; start_pr
task tasks/signup.md "$(link src/test/signup_test.py)"; put src/test/signup_test.py
commit "Acceptance tests for task 001"
expect fail "draft task without a number exempts no commit" "changes acceptance test src/test/signup_test.py. Stop"

new_repo number-prefix; start_pr
task tasks/001-signup.md "$(link src/test/signup_test.py)"; put src/test/signup_test.py
commit "Acceptance tests for task 0012"
expect fail "test writer commit whose number only starts like the task's" "Only a commit named \"Acceptance tests for task 001\""

summary
