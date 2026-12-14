# Shared helpers for the template tests. Source it; it defines no globals beyond the helpers.

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)

# run_check SCRIPT DIR: runs the check script in DIR the way its workflow does. Prints its output;
# returns its exit code.
run_check() {
  (cd "$2" && bash "$1")
}

passed=0
failed=0

pass() { passed=$((passed + 1)); echo "ok   $1"; }
fail() { failed=$((failed + 1)); echo "FAIL $1"; [ -n "${2:-}" ] && printf '%s\n' "$2" | sed 's/^/     /'; }

summary() {
  echo "$passed passed, $failed failed"
  [ "$failed" -eq 0 ]
}
trim() { local s=${1#"${1%%[![:space:]]*}"}; printf %s "${s%"${s##*[![:space:]]}"}"; }
