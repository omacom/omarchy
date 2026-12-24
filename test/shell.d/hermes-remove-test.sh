#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
test_home="$test_tmp/home"
mock_bin="$test_tmp/bin"
launcher_dir="$test_tmp/launcher data/applications"
mkdir -p "$mock_bin" "$launcher_dir"

# Keep the remover's process scan away from any installed Hermes Desktop.
sed "s|/opt/hermes-desktop|$test_tmp/package|g" "$ROOT/bin/omarchy-remove-ai-hermes" >"$test_tmp/remover"
for command in systemctl omarchy-pkg-drop omarchy-pkg-missing; do
  printf '#!/bin/bash\nexit 0\n' >"$mock_bin/$command"
  chmod +x "$mock_bin/$command"
done

remove() {
  mkdir -p "$test_home/.hermes/hermes-agent" "$test_home/.local/bin"
  touch "$test_home/.hermes/hermes-agent/.hermes-bootstrap-complete"
  printf '#!/bin/bash\nexec "%s" "$@"\n' "$test_home/.hermes/hermes-agent/venv/bin/hermes" >"$test_home/.local/bin/hermes"
  HOME="$test_home" XDG_CONFIG_HOME= PATH="$mock_bin:$ROOT/bin:$PATH" bash "$test_tmp/remover" </dev/null
  [[ ! -e $test_home/.local/bin/hermes ]] || fail "removal takes the managed command"
}

for launcher_command in "$test_home/.local/bin/hermes desktop" "\"$test_home/.local/bin/hermes\" desktop"; do
  printf '[Desktop Entry]\nType=Application\nExec=%s\n' "$launcher_command" >"$launcher_dir/hermes.desktop"
  XDG_DATA_HOME="$test_tmp/launcher data" remove
  [[ ! -e $launcher_dir/hermes.desktop ]] || fail "removal takes the launcher for the deleted managed command"
done
pass "removal takes quoted and unquoted upstream launchers under XDG_DATA_HOME"

default_launcher="$test_home/.local/share/applications/hermes.desktop"
mkdir -p "${default_launcher%/*}"
printf '[Desktop Entry]\nType=Application\nExec=/usr/local/bin/my-hermes desktop\n[Desktop Action managed]\nExec=%s desktop\n' \
  "$test_home/.local/bin/hermes" >"$default_launcher"
XDG_DATA_HOME= remove
[[ -e $default_launcher ]] || fail "a launcher for a different command survives removal"
pass "removal keeps a custom launcher even when an action uses the managed command"

wrapper="$test_home/.local/bin/hermes"
printf '[Desktop Entry]\nType=Application\nExec=%s desktop\n' "$wrapper" >"$default_launcher"
touch "$wrapper"
HOME="$test_home" XDG_DATA_HOME= PATH="$mock_bin:$PATH" "$ROOT/bin/omarchy-remove-stale-hermes-launcher"
[[ -f $default_launcher ]] || fail "a launcher with a live command survives cleanup"
pass "cleanup keeps the launcher of a standalone install"

if (( EUID == 0 )); then
  skip "root can remove files from a mode-0555 applications directory"
else
  printf '[Desktop Entry]\nType=Application\nExec="%s" desktop\n' "$test_home/.local/bin/hermes" >"$launcher_dir/hermes.desktop"
  rm "$wrapper"
  chmod a-w "$launcher_dir"

  cleanup_status=0
  HOME="$test_home" XDG_DATA_HOME="$test_tmp/launcher data" PATH="$mock_bin:$PATH" \
    "$ROOT/bin/omarchy-remove-stale-hermes-launcher" || cleanup_status=$?

  chmod u+w "$launcher_dir"
  (( cleanup_status == 0 )) || fail "an unwritable applications directory does not fail the Hermes launcher cleanup"
  [[ -f $launcher_dir/hermes.desktop ]] || fail "the stale launcher stays in the unwritable directory"
  pass "the Hermes launcher cleanup succeeds even if the stale launcher cannot be removed"
fi
