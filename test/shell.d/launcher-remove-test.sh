#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT

mkdir -p "$tmp_dir/data/applications" "$tmp_dir/system/applications" "$tmp_dir/bin"

write_fake_command() {
  local name="$1"
  local prefix="$2"

  cat >"$tmp_dir/bin/$name" <<SCRIPT
#!/bin/bash
printf '%s:%s:%s\\n' '$prefix' "\${OMARCHY_REMOVE_NOTIFY:-}" "\$*" >>"\$TEST_LOG"
SCRIPT
  chmod +x "$tmp_dir/bin/$name"
}

write_fake_command omarchy-webapp-remove web
write_fake_command omarchy-tui-remove tui
write_fake_command omarchy-remove-app remove

cat >"$tmp_dir/bin/omarchy-notification-send" <<'SCRIPT'
#!/bin/bash
printf 'notify::%s\n' "$*" >>"$TEST_LOG"
SCRIPT
chmod +x "$tmp_dir/bin/omarchy-notification-send"

cat >"$tmp_dir/bin/update-desktop-database" <<'SCRIPT'
#!/bin/bash
:
SCRIPT
chmod +x "$tmp_dir/bin/update-desktop-database"

cat >"$tmp_dir/bin/pacman" <<'SCRIPT'
#!/bin/bash
if [[ $1 == "-Qqo" ]]; then
  shift
  [[ ${1:-} == "--" ]] && shift
  if [[ ${1:-} == */native.desktop ]]; then
    printf 'native-pkg\n'
  fi
fi
SCRIPT
chmod +x "$tmp_dir/bin/pacman"

cat >"$tmp_dir/data/applications/Basecamp.desktop" <<'DESKTOP'
[Desktop Entry]
Name=Basecamp
Exec=omarchy-launch-webapp https://example.com
DESKTOP

cat >"$tmp_dir/data/applications/Docker.desktop" <<'DESKTOP'
[Desktop Entry]
Name=Docker
Exec=xdg-terminal-exec --app-id=TUI.tile -e lazydocker
DESKTOP

cat >"$tmp_dir/system/applications/native.desktop" <<'DESKTOP'
[Desktop Entry]
Name=Native
Exec=native
DESKTOP

cat >"$tmp_dir/data/applications/aliens.desktop" <<'DESKTOP'
[Desktop Entry]
Name=Aliens
Exec=retroarch -L /usr/lib/libretro/fbneo_libretro.so /home/example/Games/roms/fbneo/aliens.zip
DESKTOP

export TEST_LOG="$tmp_dir/log"
export PATH="$tmp_dir/bin:$ROOT/bin:$PATH"
export OMARCHY_PATH="$ROOT"
export XDG_DATA_HOME="$tmp_dir/data"
export XDG_DATA_DIRS="$tmp_dir/system"

"$ROOT/bin/omarchy-remove-launcher-entry" Basecamp.desktop Basecamp
"$ROOT/bin/omarchy-remove-launcher-entry" Docker.desktop Docker
native_output="$("$ROOT/bin/omarchy-remove-launcher-entry" native.desktop Native)"
aliens_output="$("$ROOT/bin/omarchy-remove-launcher-entry" aliens.desktop Aliens)"

# The uninstall is left running on its own, so its log line lands
# after the command returns.
for _ in {1..50}; do
  grep -q '^remove:' "$TEST_LOG" && break
  sleep 0.1
done

mapfile -t lines <"$TEST_LOG"

[[ ${lines[0]} == "web:false:Basecamp" ]] || fail "launcher remove routes web apps by desktop name" "${lines[0]}"
pass "launcher remove routes web apps by desktop name"

[[ ${lines[1]} == "tui:false:Docker" ]] || fail "launcher remove routes TUIs by desktop name" "${lines[1]}"
pass "launcher remove routes TUIs by desktop name"

[[ ${lines[2]} == "remove::Native omarchy-pkg-drop native-pkg" ]] || fail "launcher remove opens package uninstall flow" "${lines[2]}"
pass "launcher remove opens package uninstall flow"

[[ $native_output == "terminal" ]] || fail "launcher remove announces an uninstall that asks for a password" "$native_output"
pass "launcher remove announces an uninstall that asks for a password"

[[ -z $aliens_output ]] || fail "launcher remove deletes user-owned desktop files without a terminal" "$aliens_output"
pass "launcher remove deletes user-owned desktop files without a terminal"

[[ ! -e $tmp_dir/data/applications/aliens.desktop ]] || fail "launcher remove deletes user-owned desktop files"
pass "launcher remove deletes user-owned desktop files"

(( ${#lines[@]} == 3 )) || fail "launcher remove does not notify for user-owned desktop files" "$(printf '%s\n' "${lines[@]}")"
pass "launcher remove does not notify for user-owned desktop files"

# Traversal or option-shaped desktop IDs must be rejected before resolving paths.
cat >"$tmp_dir/data/escaped.desktop" <<'DESKTOP'
[Desktop Entry]
Name=Escaped
Exec=omarchy-launch-webapp https://example.com
DESKTOP

for bad_id in "../escaped.desktop" "/etc/passwd" "-rf.desktop" ".."; do
  if "$ROOT/bin/omarchy-remove-launcher-entry" "$bad_id" Bad >/dev/null 2>&1; then
    fail "launcher remove rejects unsafe desktop id: $bad_id"
  fi
done
[[ -f $tmp_dir/data/escaped.desktop ]] || fail "launcher remove leaves files outside applications/ untouched"
(( ${#lines[@]} == $(wc -l <"$TEST_LOG") )) || fail "rejected desktop IDs do not dispatch removal commands"
pass "launcher remove rejects traversal and option-shaped desktop IDs"

# Run the detached command through cleanup, including a dismissed password prompt.
cat >"$tmp_dir/bin/omarchy-remove-app" <<'SCRIPT'
#!/bin/bash
"${@:2}"
echo "done $?" >>"$TEST_LOG"
SCRIPT
cat >"$tmp_dir/bin/omarchy-pkg-drop" <<'SCRIPT'
#!/bin/bash
echo "drop $*" >>"$TEST_LOG"
exit "$TEST_DROP_STATUS"
SCRIPT
chmod +x "$tmp_dir/bin/omarchy-pkg-drop"
write_fake_command update-desktop-database refresh

override="$tmp_dir/data/applications/native.desktop"
cp "$tmp_dir/system/applications/native.desktop" "$override"
for status in 1 126 0; do
  : >"$TEST_LOG"
  output="$(TEST_DROP_STATUS=$status "$ROOT/bin/omarchy-remove-launcher-entry" native.desktop Native)"
  [[ $output == "terminal" ]] || fail "launcher remove opens the uninstall dialog for an override"
  for _ in {1..50}; do
    grep -q '^done ' "$TEST_LOG" && break
    sleep 0.1
  done
  grep -qx "done $status" "$TEST_LOG" || fail "launcher remove preserves uninstall status" "$(cat "$TEST_LOG")"
  grep -qx "drop native-pkg" "$TEST_LOG" || fail "launcher remove uninstalls the package under an override"
  if (( status == 0 )); then
    [[ ! -e $override ]] || fail "launcher remove deletes the override after uninstall"
    grep -Fxq "refresh::-- ${override%/*}" "$TEST_LOG" || fail "launcher remove refreshes the user desktop database"
  else
    [[ -f $override ]] || fail "launcher remove keeps the override after failure or cancellation"
  fi
done
pass "launcher remove cleans up an override only after uninstall succeeds"

: >"$TEST_LOG"
touch "$tmp_dir/system/applications/unowned.desktop"
if "$ROOT/bin/omarchy-remove-launcher-entry" unowned.desktop Unowned 2>/dev/null; then
  fail "launcher remove fails for entries it cannot uninstall"
fi
grep -q '^notify::-u critical ' "$TEST_LOG" || fail "launcher remove notifies when it cannot uninstall"
pass "launcher remove notifies when it cannot uninstall"
