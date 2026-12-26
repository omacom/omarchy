#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

export HOME="$test_tmp/home"
applications="$HOME/.local/share/applications"
mkdir -p "$applications" "$test_tmp/bin"

# Icon helpers are unused when the icon is a plain name.
install_tui() {
  bash "$ROOT/bin/omarchy-tui-install" "$@" >/dev/null
}

install_tui 'Quoted TUI' "bash -c 'dust; read -n 1 -s'" float icon
desktop="$applications/Quoted TUI.desktop"
grep -Fq 'Exec=xdg-terminal-exec --app-id=TUI.float -e "bash" "-c" "dust; read -n 1 -s"' "$desktop" ||
  fail "tui install quotes each launch argument" "$(cat "$desktop")"
pass "tui install quotes each launch argument"

if install_tui 'Broken TUI' "bash -c 'unterminated" float icon 2>"$test_tmp/quote.err"; then
  fail "tui install rejects an unmatched quote"
fi
grep -Fq "Invalid launch command" "$test_tmp/quote.err" ||
  fail "tui install explains an unmatched quote" "$(cat "$test_tmp/quote.err")"
[[ ! -e "$applications/Broken TUI.desktop" ]] ||
  fail "tui install writes no launcher for an invalid command"
pass "tui install rejects an unmatched quote before writing a launcher"
