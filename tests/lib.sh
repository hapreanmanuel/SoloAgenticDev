# Shared helpers for the template tests. Source it; it defines no globals beyond the helpers.

repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)

# extract_run TEMPLATE STEP_NAME: prints the `run: |` block of the named step, de-indented, so the
# test runs the exact script a project copies.
extract_run() {
  awk -v want="$2" '
    function indent(s) { match(s, /^ */); return RLENGTH }
    { sub(/\r$/, "") }
    !found && $0 ~ "^ *- name: " && substr($0, index($0, "- name: ") + 8) == want { found = 1; next }
    found == 1 && /^ *run: \|[ \t]*$/ { found = 2; ri = indent($0); next }
    found == 2 {
      if ($0 ~ /^[ \t]*$/) { print ""; next }
      if (indent($0) <= ri) exit
      if (bi == "") bi = indent($0)
      print substr($0, bi + 1)
    }
  ' "$1"
}

# run_step TEMPLATE STEP_NAME DIR: runs the step's script in DIR the way GitHub runs a `run` step
# with no `shell` set (bash -e). Prints its output; returns its exit code.
run_step() {
  local script
  script=$(mktemp)
  extract_run "$1" "$2" > "$script"
  if [ ! -s "$script" ]; then
    echo "No run block for step \"$2\" in $1" >&2
    rm -f "$script"
    return 99
  fi
  (cd "$3" && bash -e "$script")
  local rc=$?
  rm -f "$script"
  return $rc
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
