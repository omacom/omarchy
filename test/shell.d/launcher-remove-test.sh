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
write_fake_command omarchy-launch-floating-terminal-with-presentation terminal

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
export PATH="$tmp_dir/bin:$PATH"
export XDG_DATA_HOME="$tmp_dir/data"
export XDG_DATA_DIRS="$tmp_dir/system"

"$ROOT/bin/omarchy-remove-launcher-entry" Basecamp.desktop Basecamp
"$ROOT/bin/omarchy-remove-launcher-entry" Docker.desktop Docker
native_output="$("$ROOT/bin/omarchy-remove-launcher-entry" native.desktop Native)"
aliens_output="$("$ROOT/bin/omarchy-remove-launcher-entry" aliens.desktop Aliens)"

# The uninstall terminal is left running on its own, so its log line lands
# after the command returns.
for _ in {1..50}; do
  grep -q '^terminal:' "$TEST_LOG" && break
  sleep 0.1
done

mapfile -t lines <"$TEST_LOG"

[[ ${lines[0]} == "web:false:Basecamp" ]] || fail "launcher remove routes web apps by desktop name" "${lines[0]}"
pass "launcher remove routes web apps by desktop name"

[[ ${lines[1]} == "tui:false:Docker" ]] || fail "launcher remove routes TUIs by desktop name" "${lines[1]}"
pass "launcher remove routes TUIs by desktop name"

[[ ${lines[2]} == "terminal::echo Uninstalling Native...; sudo pacman -Rns native-pkg" ]] || fail "launcher remove opens package uninstall flow" "${lines[2]}"
pass "launcher remove opens package uninstall flow"

[[ $native_output == "terminal" ]] || fail "launcher remove announces an uninstall that needs a terminal" "$native_output"
pass "launcher remove announces an uninstall that needs a terminal"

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

# A user launcher whose Exec= lives inside an installed shell plugin asks
# interactively to remove the plugin first instead of deleting only the .desktop.
mkdir -p "$tmp_dir/home/.config/omarchy/plugins/omamail/scripts"
cat >"$tmp_dir/bin/omarchy-plugin-remove" <<'SCRIPT'
#!/bin/bash
printf 'plugin:%s\n' "$*" >>"$TEST_LOG"
[[ ${ALLOW_PLUGIN_REMOVAL:-no} == yes ]]
SCRIPT
chmod +x "$tmp_dir/bin/omarchy-plugin-remove"

cat >"$tmp_dir/data/applications/omamail.desktop" <<DESKTOP
[Desktop Entry]
Name=Omamail
Exec="$tmp_dir/home/.config/omarchy/plugins/omamail/scripts/mailto.sh" %u
DESKTOP
cat >"$tmp_dir/data/applications/icon-only.desktop" <<DESKTOP
[Desktop Entry]
Name=Icon Only
Exec=true
Icon=$tmp_dir/home/.config/omarchy/plugins/omamail/icon.png
TryExec=$tmp_dir/home/.config/omarchy/plugins/omamail/scripts/mailto.sh
DESKTOP

before_plugin_lines=$(wc -l <"$TEST_LOG")
plugin_output="$(HOME="$tmp_dir/home" "$ROOT/bin/omarchy-remove-launcher-entry" omamail.desktop Omamail)"
[[ $plugin_output == "terminal" ]] || fail "plugin-owned launcher announces a terminal removal" "$plugin_output"
for _ in {1..50}; do
  (( $(wc -l <"$TEST_LOG") > before_plugin_lines )) && break
  sleep 0.1
done
plugin_cmd="$(tail -n 1 "$TEST_LOG")"
plugin_cmd="${plugin_cmd#terminal::}"
[[ $plugin_cmd == "omarchy-plugin-remove omamail && rm -f -- "* && $plugin_cmd != *"--yes"* ]] ||
  fail "plugin-owned launcher prompts plugin removal without bypassing confirmation" "$plugin_cmd"
[[ -e $tmp_dir/data/applications/omamail.desktop ]] || fail "pending plugin confirmation leaves launcher intact"

if HOME="$tmp_dir/home" ALLOW_PLUGIN_REMOVAL=no bash -c "$plugin_cmd"; then
  fail "declining plugin confirmation unexpectedly succeeded"
fi
[[ -e $tmp_dir/data/applications/omamail.desktop ]] || fail "declining plugin confirmation preserves launcher"
HOME="$tmp_dir/home" ALLOW_PLUGIN_REMOVAL=yes bash -c "$plugin_cmd" ||
  fail "accepted plugin confirmation failed to finish launcher cleanup"
[[ ! -e $tmp_dir/data/applications/omamail.desktop ]] || fail "accepted plugin removal cleans up its launcher"
pass "plugin-owned launcher removes its plugin after confirmation before deleting the desktop file"

icon_output="$(HOME="$tmp_dir/home" "$ROOT/bin/omarchy-remove-launcher-entry" icon-only.desktop "Icon Only")"
[[ -z $icon_output && ! -e $tmp_dir/data/applications/icon-only.desktop ]] ||
  fail "Icon/TryExec-only plugin references remain ordinary user launchers" "$icon_output"
pass "Icon and TryExec references alone do not trigger plugin removal"

# A launcher running directly out of a symlinked plugin checkout also owns
# that plugin and must schedule interactive removal before deleting itself.
mkdir -p "$tmp_dir/src/acme.mail/scripts"
ln -s "$tmp_dir/src/acme.mail" "$tmp_dir/home/.config/omarchy/plugins/acme.mail"
cat >"$tmp_dir/data/applications/acme-mail.desktop" <<DESKTOP
[Desktop Entry]
Name=Acme Mail
Exec="$tmp_dir/src/acme.mail/scripts/mailto.sh" %u
DESKTOP

before_linked_lines=$(wc -l <"$TEST_LOG")
linked_output="$(HOME="$tmp_dir/home" "$ROOT/bin/omarchy-remove-launcher-entry" acme-mail.desktop "Acme Mail")"
[[ $linked_output == "terminal" ]] || fail "linked plugin launcher announces a terminal removal" "$linked_output"
for _ in {1..50}; do
  (( $(wc -l <"$TEST_LOG") > before_linked_lines )) && break
  sleep 0.1
done
linked_cmd="$(tail -n 1 "$TEST_LOG")"
linked_cmd="${linked_cmd#terminal::}"
[[ $linked_cmd == "omarchy-plugin-remove acme.mail && rm -f -- "* ]] ||
  fail "linked plugin launcher schedules plugin removal" "$linked_cmd"
[[ -e $tmp_dir/data/applications/acme-mail.desktop ]] || fail "pending confirmation keeps linked launcher intact"
HOME="$tmp_dir/home" ALLOW_PLUGIN_REMOVAL=yes bash -c "$linked_cmd" ||
  fail "accepted linked plugin removal failed to clean up its launcher"
[[ ! -e $tmp_dir/data/applications/acme-mail.desktop ]] || fail "accepted linked plugin removal did not delete its launcher"
pass "linked plugin launcher schedules plugin removal before deleting the desktop file"

# An executable inside a plugin whose symlink resolves to an earlier-sorting
# dependency plugin must still resolve ownership to the launcher's own plugin.
mkdir -p "$tmp_dir/home/.config/omarchy/plugins/aaa.dep/bin"
touch "$tmp_dir/home/.config/omarchy/plugins/aaa.dep/bin/helper"
ln -s "$tmp_dir/home/.config/omarchy/plugins/aaa.dep/bin/helper" "$tmp_dir/home/.config/omarchy/plugins/omamail/scripts/via-dep"
cat >"$tmp_dir/data/applications/omamail-dep.desktop" <<DESKTOP
[Desktop Entry]
Name=Omamail Via Dep
Exec="$tmp_dir/home/.config/omarchy/plugins/omamail/scripts/via-dep" %u
DESKTOP

before_dep_lines=$(wc -l <"$TEST_LOG")
dep_output="$(HOME="$tmp_dir/home" "$ROOT/bin/omarchy-remove-launcher-entry" omamail-dep.desktop "Omamail Via Dep")"
[[ $dep_output == "terminal" ]] || fail "launcher whose executable links to a dependency schedules terminal removal" "$dep_output"
for _ in {1..50}; do
  (( $(wc -l <"$TEST_LOG") > before_dep_lines )) && break
  sleep 0.1
done
dep_cmd="$(tail -n 1 "$TEST_LOG")"
dep_cmd="${dep_cmd#terminal::}"
[[ $dep_cmd == "omarchy-plugin-remove omamail && rm -f -- "* ]] ||
  fail "launcher prefers its own plugin over an earlier-sorting symlinked dependency" "$dep_cmd"
pass "launcher prefers its own plugin over a symlinked dependency"
