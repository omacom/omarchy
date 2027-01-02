#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT
mkdir -p "$TMPDIR/home/.config/omarchy" "$TMPDIR/bin"
CALLS="$TMPDIR/calls"

cat >"$TMPDIR/bin/omarchy-shell" <<'SH'
#!/bin/bash
if [[ $* == *"listShellConfig"* ]]; then
  if [[ -n ${FAKE_SHELL_CONFIG:-} ]]; then
    printf '%s\n' "$FAKE_SHELL_CONFIG"
  else
    printf '{}\n'
  fi
elif [[ $* == *"listPlugins"* ]]; then
  if [[ ${FAKE_NO_DISCOVERY:-0} == 1 ]]; then
    printf '[]\n'
  else
    find "$HOME/.config/omarchy/plugins" -mindepth 2 -maxdepth 2 -name manifest.json -print0 |
      xargs -0 -r jq -s 'map({id: .id, enabled: true})'
  fi
elif [[ $* == *"setPluginEnabled"* ]]; then
  printf 'omarchy-shell %s\n' "$*" >>"$FAKE_CALLS"
  printf 'ok\n'
fi
exit 0
SH

for command in omarchy-plugin-enable omarchy-notification-send fake-editor; do
  cat >"$TMPDIR/bin/$command" <<'SH'
#!/bin/bash
printf '%s %s\n' "${0##*/}" "$*" >>"$FAKE_CALLS"
SH
done
chmod +x "$TMPDIR/bin/"*

clone_plugin() {
  local default_config='{
    "bar": {
      "layout": {
        "left": [{"id": "omarchy.menu"}],
        "center": [{"id": "omarchy.clock", "format": "HH:mm"}],
        "right": []
      }
    }
  }'
  HOME="$TMPDIR/home" USER=tester OMARCHY_PATH="$ROOT" PATH="$TMPDIR/bin:$ROOT/bin:$PATH" \
    FAKE_CALLS="$CALLS" OMARCHY_TEST_ROOT="$ROOT" \
    FAKE_SHELL_CONFIG="${FAKE_CLONE_CONFIG:-$default_config}" \
    omarchy-plugin-clone "$@"
}

clone_plugin omarchy.clock >/dev/null
clock="$TMPDIR/home/.config/omarchy/plugins/tester.clock"

for file in manifest.json BarWidget.qml Panel.qml Model.js; do
  [[ -f $clock/$file ]] || fail "clock clone is missing $file"
done
pass "clone copies the complete plugin"

grep -q 'import "Model.js"' "$clock/BarWidget.qml" &&
  grep -q 'Qt.resolvedUrl("Panel.qml")' "$clock/BarWidget.qml" ||
  fail "clock clone does not preserve local dependencies"
pass "clone keeps plugin dependencies local"

rg -qF "omarchy.clock" "$clock" -g '*.qml' -g '*.js' ||
  fail "clock clone does not preserve the stable runtime id"
pass "clone preserves the built-in runtime IPC id"

jq -e '
  .id == "tester.clock" and
  .name == "My Clock" and
  .barWidget.displayName == "My Clock" and
  .omarchy.clonedFrom == "omarchy.clock" and
  .kinds == ["bar-widget"] and
  .entryPoints.barWidget == "BarWidget.qml"
' "$clock/manifest.json" >/dev/null || fail "clock clone manifest is incorrect"
pass "clone updates identity without replacing the manifest"

grep -qx 'omarchy-plugin-enable tester.clock' "$CALLS" ||
  fail "clone does not enable the editable copy"
clone_title=$(jq -r '."plugin.editingClone"' "$ROOT/default/i18n/en/cli.json")
clone_body=$(jq -r '."plugin.replacedByClone"' "$ROOT/default/i18n/en/cli.json")
grep -qx "omarchy-notification-send -u low -g 󰐱 $clone_title $clone_body" "$CALLS" ||
  fail "clone does not notify that the editable clone is active"
pass "clone enables bar widgets and confirms the editable clone"

clone_plugin omarchy.keyboard-layout >/dev/null
grep -qx 'omarchy-plugin-enable tester.keyboard-layout' "$CALLS" ||
  fail "clone does not enable a clone of a legacy string-form bar entry"
pass "clone enables clones of legacy string-form bar entries"

clone_plugin omarchy.menu >/dev/null
menu="$TMPDIR/home/.config/omarchy/plugins/tester.menu"

for file in manifest.json Menu.qml MenuModel.js BarWidget.qml; do
  [[ -f $menu/$file ]] || fail "menu clone is missing $file"
done
jq -e '
  .id == "tester.menu" and
  .kinds == ["menu", "bar-widget"] and
  .entryPoints.menu == "Menu.qml" and
  .entryPoints.barWidget == "BarWidget.qml"
' "$menu/manifest.json" >/dev/null || fail "menu clone loses plugin kinds"
grep -qx 'omarchy-plugin-enable tester.menu' "$CALLS" ||
  fail "clone does not enable a multi-kind plugin"
pass "clone preserves and enables multi-kind plugins"

remove_output=$(HOME="$TMPDIR/home" OMARCHY_PATH="$ROOT" PATH="$TMPDIR/bin:$ROOT/bin:$PATH" \
  FAKE_CALLS="$CALLS" OMARCHY_TEST_ROOT="$ROOT" \
  omarchy-plugin-remove tester.menu --yes)
grep -qx 'omarchy-shell shell setPluginEnabled tester.menu false' "$CALLS" ||
  fail "removing an enabled clone does not disable it first"
grep -q 'Restored omarchy.menu.' <<<"$remove_output" ||
  fail "removing a clone does not report its restored source"
pass "removing an enabled clone goes through plugin disable and reports its source"

require_command script
mkdir -p "$TMPDIR/empty-home/.config/omarchy/plugins"
status=0
remove_output=$(HOME="$TMPDIR/empty-home" OMARCHY_PATH="$ROOT" PATH="$TMPDIR/bin:$ROOT/bin:$PATH" \
  script -qec omarchy-plugin-remove /dev/null 2>&1) || status=$?
(( status == 1 )) && [[ $remove_output == *"no plugins installed"* ]] ||
  fail "remove with no plugins left says so instead of opening an empty picker" "$remove_output"
pass "remove with no plugins left says so instead of opening an empty picker"

clone_plugin omarchy.active-window >/dev/null
active_window="$TMPDIR/home/.config/omarchy/plugins/tester.active-window"
[[ -f $active_window/ActiveWindow.qml && -f $active_window/OpenWindows.qml ]] ||
  fail "flat bar plugin clone is incomplete"
pass "flat bar plugins clone from adjacent manifests"

grep -qx 'omarchy-plugin-enable tester.active-window' "$CALLS" ||
  fail "clone does not activate a bar widget whose source is absent"
pass "clone activates an absent bar widget"

clone_plugin omarchy.indicators >/dev/null
indicators="$TMPDIR/home/.config/omarchy/plugins/tester.indicators"
for file in Indicators.qml indicators/Dnd.qml indicators/Reminder.qml; do
  [[ -f $indicators/$file ]] || fail "indicators clone is missing $file"
done
grep -q 'Qt.resolvedUrl("indicators/"' "$indicators/Indicators.qml" ||
  fail "indicators clone does not point at its copied components"
pass "flat bar plugins declare extra clone dependencies"

clone_plugin omarchy.tray >/dev/null
[[ -f $TMPDIR/home/.config/omarchy/plugins/tester.tray/TrayModel.js ]] ||
  fail "tray clone is missing its model"
pass "flat bar plugins keep local script dependencies"

clone_plugin omarchy.bar >/dev/null
grep -qx 'omarchy-plugin-enable tester.bar' "$CALLS" ||
  fail "clone does not select a cloned bar"
pass "clone switches full bars"

clone_plugin omarchy.background >/dev/null
grep -qx 'omarchy-plugin-enable tester.background' "$CALLS" ||
  fail "clone does not enable an ordinary cloned plugin"
pass "clone switches ordinary plugins"

EDITOR=fake-editor clone_plugin omarchy.weather --edit >/dev/null
grep -qx "fake-editor $TMPDIR/home/.config/omarchy/plugins/tester.weather" "$CALLS" ||
  fail "clone --edit does not open the clone in EDITOR"
pass "clone --edit opens the clone in EDITOR"
rm -rf "$TMPDIR/home/.config/omarchy/plugins/tester.weather"

mkdir -p "$TMPDIR/home/.config/omarchy/plugins/acme.example"
cat >"$TMPDIR/home/.config/omarchy/plugins/acme.example/manifest.json" <<'JSON'
{"id":"acme.example","name":"Example","kinds":["bar-widget"],"entryPoints":{"barWidget":"Widget.qml"}}
JSON
if clone_plugin acme.example >/dev/null 2>&1; then
  fail "clone accepts a user plugin"
fi
pass "clone is limited to built-in plugins"

if clone_plugin omarchy.weather custom.weather >/dev/null 2>&1; then
  fail "clone accepts a custom id"
fi
[[ ! -e $TMPDIR/home/.config/omarchy/plugins/tester.weather ]] ||
  fail "rejected custom id leaves a clone behind"
pass "clone derives the personal id from the username"

if clone_plugin omarchy.weather --replace >/dev/null 2>&1; then
  fail "clone still accepts bar layout actions"
fi
[[ ! -e $TMPDIR/home/.config/omarchy/plugins/tester.weather ]] ||
  fail "rejected bar action leaves a clone behind"
pass "clone does not accept manual switch options"

if clone_plugin >/dev/null 2>&1; then
  fail "clone opens an interactive picker without a source id"
fi
pass "clone requires an explicit source id"

if FAKE_NO_DISCOVERY=1 clone_plugin omarchy.osd >/dev/null 2>&1; then
  fail "clone succeeds before the shell discovers it"
fi
[[ ! -e $TMPDIR/home/.config/omarchy/plugins/tester.osd ]] ||
  fail "failed clone discovery leaves a partial clone behind"
pass "clone removes a partial clone when switching fails"

# While enable is pending, the user removes the clone and tries again.
cat >"$TMPDIR/bin/omarchy-plugin-enable" <<'SH'
#!/bin/bash
[[ $1 == "tester.osd" ]] || exit 0
plugin="$HOME/.config/omarchy/plugins/$1"
mv "$plugin" "$plugin.bak"
mkdir "$plugin"
touch "$plugin/replacement"
exit 1
SH
plugins="$TMPDIR/home/.config/omarchy/plugins"
if clone_plugin omarchy.osd >/dev/null 2>&1 || [[ ! -f $plugins/tester.osd/replacement ]]; then
  fail "a failed enable should leave a replacement clone intact"
fi
pass "a failed enable leaves a replacement clone intact"

# A replacement can arrive even after rollback has checked the directory.
cat >"$TMPDIR/bin/rm" <<'SH'
#!/bin/bash
plugin="$HOME/.config/omarchy/plugins/tester.menu"
[[ ! -d $plugin ]] || mv "$plugin" "$plugin.old"
mkdir "$plugin"
touch "$plugin/replacement"
exec /usr/bin/rm "$@"
SH
chmod +x "$TMPDIR/bin/rm"
if FAKE_NO_DISCOVERY=1 clone_plugin omarchy.menu >/dev/null 2>&1 || [[ ! -f $plugins/tester.menu/replacement ]]; then
  fail "rollback deleted a clone installed just before removal"
fi
pass "rollback preserves a clone installed just before removal"
rm "$TMPDIR/bin/rm"

# Let another clone finish between the initial existence check and the move.
cat >"$TMPDIR/bin/cp" <<'SH'
#!/bin/bash
other="$HOME/.config/omarchy/plugins/tester.weather"
mkdir "$other"
echo '{"id":"tester.weather"}' >"$other/manifest.json"
exec /usr/bin/cp "$@"
SH
chmod +x "$TMPDIR/bin/cp"
if clone_plugin omarchy.weather >/dev/null 2>&1; then
  fail "clone reports success when another copy won the race"
fi
[[ -f $plugins/tester.weather/manifest.json && -z $(find "$plugins" -name '.clone.*' -print -quit) ]] ||
  fail "clone removed the winning copy or left its staging directory behind"
pass "clone leaves a competing copy intact and cleans up its own files"
