#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

export HOME=$test_tmp/home
applications=$HOME/.local/share/applications
mkdir -p "$applications"

write_launcher() {
  local path=$1 name=$2 comment=$3
  cat >"$path" <<EOF
[Desktop Entry]
Name=$name
Comment=$comment
Exec=omarchy-agent --agent kept
EOF
}

migration=$ROOT/migrations/1796063526.sh
[[ -f $migration && $(stat -c %a "$migration") == "644" ]] || fail "the launcher rename migration is a sourced 0644 file"
[[ $(head -n 1 "$migration") == 'echo "Rename the Cursor CLI launcher to Grok Build"' ]] ||
  fail "the launcher rename migration says what it does"
! head -n 1 "$migration" | grep -q '^#!' || fail "the launcher rename migration has no shebang"

write_launcher "$applications/omarchy-agent-cursor-agent.desktop" "Cursor CLI" "Start Cursor CLI in a terminal"
write_launcher "$applications/omarchy-agent-grok.desktop" "Grok Build" "Start Grok Build in a terminal"
# shellcheck disable=SC1090
source "$migration" >/dev/null
[[ $(sed -n 's/^Name=//p' "$applications/omarchy-agent-cursor-agent.desktop") == "Grok Build" ]] ||
  fail "an installed Cursor CLI launcher is renamed to Grok Build"
[[ $(sed -n 's/^Comment=//p' "$applications/omarchy-agent-cursor-agent.desktop") == "Start Grok Build in a terminal" ]] ||
  fail "an installed Cursor CLI launcher comment follows the rename"
[[ $(sed -n 's/^Name=//p' "$applications/omarchy-agent-grok.desktop") == "Grok Build TUI" ]] ||
  fail "an installed Grok Build launcher becomes the Grok Build TUI"
[[ $(sed -n 's/^Exec=//p' "$applications/omarchy-agent-cursor-agent.desktop") == "omarchy-agent --agent kept" ]] ||
  fail "renaming a launcher leaves its command alone"
pass "installed launchers take the Grok Build and Grok Build TUI names"

# shellcheck disable=SC1090
source "$migration" >/dev/null
[[ $(sed -n 's/^Name=//p' "$applications/omarchy-agent-cursor-agent.desktop") == "Grok Build" &&
  $(sed -n 's/^Name=//p' "$applications/omarchy-agent-grok.desktop") == "Grok Build TUI" ]] ||
  fail "running the rename again leaves the new names in place"
pass "the launcher rename is idempotent"

write_launcher "$applications/omarchy-agent-cursor-agent.desktop" "My agent" "Start Cursor CLI in a terminal"
write_launcher "$applications/omarchy-agent-grok.desktop" "Work Grok" "Start Grok Build in a terminal"
# shellcheck disable=SC1090
source "$migration" >/dev/null
[[ $(sed -n 's/^Name=//p' "$applications/omarchy-agent-cursor-agent.desktop") == "My agent" &&
  $(sed -n 's/^Name=//p' "$applications/omarchy-agent-grok.desktop") == "Work Grok" ]] ||
  fail "a launcher someone renamed is left alone"
pass "a launcher someone renamed is left alone"
