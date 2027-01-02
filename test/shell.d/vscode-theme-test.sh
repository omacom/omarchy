#!/bin/bash

source "$(dirname "$0")/base-test.sh"
source "$(dirname "$0")/theme-core.sh"

TEST_HOME=$(mktemp -d)
trap 'rm -rf "$TEST_HOME"' EXIT

FAKE_BIN="$TEST_HOME/bin"
CURRENT_THEME="$TEST_HOME/.local/state/omarchy/current/theme"
mkdir -p "$FAKE_BIN" "$CURRENT_THEME"

cat >"$FAKE_BIN/omarchy-cmd-present" <<'EOF'
#!/bin/bash
printf '%s\n' "$1" >>"$EDITOR_PROBE_LOG"
exit 1
EOF

cat >"$FAKE_BIN/omarchy-toggle-enabled" <<'EOF'
#!/bin/bash
exit 1
EOF

cat >"$FAKE_BIN/cursor" <<'EOF'
#!/bin/bash
touch "$CURSOR_SHIM_CALLED"
exit 1
EOF

chmod +x "$FAKE_BIN"/*
printf '{"name":"Hackerman","extension":"akamud.vscode-theme-onedark"}\n' >"$CURRENT_THEME/vscode.json"

EDITOR_PROBE_LOG="$TEST_HOME/editor-probes.log" \
  CURSOR_SHIM_CALLED="$TEST_HOME/cursor-shim-called" \
  PATH="$FAKE_BIN:$PATH" \
  HOME="$TEST_HOME" \
  "$ROOT/bin/omarchy-theme-set-vscode"

grep -Fxq '/usr/bin/cursor' "$TEST_HOME/editor-probes.log" || fail "VS Code theme sync probes the packaged Cursor executable"
[[ ! -e $TEST_HOME/cursor-shim-called ]] || fail "VS Code theme sync ignores a PATH-provided Cursor Agent shim"
[[ ! -e $TEST_HOME/.config/Cursor/User/settings.json ]] || fail "VS Code theme sync skips Cursor when the packaged executable is unavailable"
pass "VS Code theme sync selects the packaged Cursor executable"

# Whether the theme's extension is installed comes from the editor's extension
# registry, so a theme switch doesn't boot Electron for --list-extensions.
EDITOR_BIN="$TEST_HOME/editor-bin"
EXTENSIONS="$TEST_HOME/.vscode/extensions"
EDITOR_LOG="$TEST_HOME/editor.log"
mkdir -p "$EDITOR_BIN"

cat >"$EDITOR_BIN/omarchy-cmd-present" <<'EOF'
#!/bin/bash
[[ $1 == "code" ]]
EOF

cat >"$EDITOR_BIN/omarchy-toggle-enabled" <<'EOF'
#!/bin/bash
exit 1
EOF

cat >"$EDITOR_BIN/code" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >>"$EDITOR_LOG"
[[ $1 == "--list-extensions" ]] && printf '%s\n' "$LISTED_EXTENSIONS"
exit 0
EOF

chmod +x "$EDITOR_BIN"/*
printf '{"name":"Hackerman","extension":"Bjarne.hackerman-omarchy"}\n' >"$CURRENT_THEME/vscode.json"

run_vscode_sync() {
  rm -f "$EDITOR_LOG"
  EDITOR_LOG="$EDITOR_LOG" \
    LISTED_EXTENSIONS="${LISTED_EXTENSIONS:-}" \
    PATH="$EDITOR_BIN:$PATH" \
    HOME="$TEST_HOME" \
    "$ROOT/bin/omarchy-theme-set-vscode"
}

editor_calls() {
  [[ -f $EDITOR_LOG ]] && cat "$EDITOR_LOG"
}

mkdir -p "$EXTENSIONS/bjarne.hackerman-omarchy-1.0.0"
printf '[{"identifier":{"id":"bjarne.hackerman-omarchy"},"version":"1.0.0","relativeLocation":"bjarne.hackerman-omarchy-1.0.0"}]\n' >"$EXTENSIONS/extensions.json"
run_vscode_sync
[[ -z $(editor_calls) ]] || fail "VS Code theme sync finds a registered extension without starting the editor" "$(editor_calls)"
grep -q '"workbench.colorTheme": "Hackerman"' "$TEST_HOME/.config/Code/User/settings.json" || fail "VS Code theme sync selects the theme of a registered extension"
pass "VS Code theme sync finds a registered extension without starting the editor"

settings="$TEST_HOME/.config/Code/User/settings.json"
cat >"$settings" <<'EOF'
{
    // "workbench.colorTheme": "Saved",
    "files.exclude": {"workbench.colorTheme": true},
    "workbenchXcolorTheme": "Keep"
}
EOF
run_vscode_sync
grep -Fq '// "workbench.colorTheme": "Saved"' "$settings" &&
  sed '/^ *\/\//d' "$settings" | jq -e '."workbench.colorTheme" == "Hackerman" and ."files.exclude" == {"workbench.colorTheme": true} and .workbenchXcolorTheme == "Keep"' >/dev/null ||
  fail "VS Code theme sync inserts an active top-level theme without changing comments or unrelated keys"
pass "VS Code theme sync preserves commented themes and unrelated settings"

cat >"$settings" <<'EOF'
{
    "window.autoDetectColorScheme": true,
    "workbench.colorTheme": "Default Dark Modern"
}
EOF
run_vscode_sync
jq -e '."workbench.preferredDarkColorTheme" == "Hackerman" and ."workbench.preferredLightColorTheme" == "Hackerman"' "$settings" >/dev/null ||
  fail "VS Code theme sync sets both preferred themes when auto-detect is on"
pass "VS Code theme sync sets preferred themes when auto-detect is on"

cat >"$settings" <<'EOF'
{
    // "window.autoDetectColorScheme": true,
    "window.autoDetectColorScheme": false,
    "workbench.preferredDarkColorTheme": "Default Dark Modern",
    "workbench.preferredLightColorTheme": "Default Light Modern"
}
EOF
run_vscode_sync
sed '/^ *\/\//d' "$settings" | jq -e '."workbench.preferredDarkColorTheme" == "Default Dark Modern" and ."workbench.preferredLightColorTheme" == "Default Light Modern"' >/dev/null ||
  fail "VS Code theme sync ignores commented auto-detect settings"
pass "VS Code theme sync leaves preferred themes alone when auto-detect is off"

cat >"$settings" <<'EOF'
// Previous settings: { }
{
    "window.autoDetectColorScheme": /* follow system */ true /* enabled */,
    // "workbench.preferredDarkColorTheme": "Saved",
    "workbench.preferredLightColorTheme": "Old",
}
EOF
run_vscode_sync
grep -Fxq '// Previous settings: { }' "$settings" &&
  grep -Fq '// "workbench.preferredDarkColorTheme": "Saved"' "$settings" &&
  grep -Eq '^[[:space:]]*"workbench\.preferredDarkColorTheme": "Hackerman"' "$settings" &&
  grep -Fq '"workbench.preferredLightColorTheme": "Hackerman"' "$settings" ||
  fail "VS Code theme sync inserts and updates active preferences around JSONC comments"
pass "VS Code theme sync preserves commented preferences"

printf '{"bjarne.hackerman-omarchy-1.0.0":true}\n' >"$EXTENSIONS/.obsolete"
run_vscode_sync
[[ $(editor_calls) == "--install-extension Bjarne.hackerman-omarchy" ]] || fail "VS Code theme sync reinstalls an extension marked obsolete" "$(editor_calls)"
rm -f "$EXTENSIONS/.obsolete"
pass "VS Code theme sync reinstalls an extension marked obsolete"

rm -rf "$EXTENSIONS/bjarne.hackerman-omarchy-1.0.0"
run_vscode_sync
[[ $(editor_calls) == "--install-extension Bjarne.hackerman-omarchy" ]] || fail "VS Code theme sync reinstalls a registered extension whose directory is gone" "$(editor_calls)"
pass "VS Code theme sync reinstalls a registered extension whose directory is gone"

printf '[]\n' >"$EXTENSIONS/extensions.json"
run_vscode_sync
[[ $(editor_calls) == "--install-extension Bjarne.hackerman-omarchy" ]] || fail "VS Code theme sync installs an unregistered extension" "$(editor_calls)"
pass "VS Code theme sync installs an unregistered extension"

rm -f "$EXTENSIONS/extensions.json"
LISTED_EXTENSIONS="bjarne.hackerman-omarchy" run_vscode_sync
[[ $(editor_calls) == "--list-extensions" ]] || fail "VS Code theme sync asks the editor when it has no extension registry" "$(editor_calls)"
pass "VS Code theme sync asks the editor when it has no extension registry"

# omarchy-theme-set reports a retint that exits non-zero, so skipping an
# editor by its toggle must still succeed.
SKIP_BIN="$TEST_HOME/skip-bin"
mkdir -p "$SKIP_BIN"
cat >"$SKIP_BIN/omarchy-toggle-enabled" <<'EOF2'
#!/bin/bash
[[ $1 == "skip-cursor-theme-changes" ]]
EOF2
chmod +x "$SKIP_BIN/omarchy-toggle-enabled"
EDITOR_PROBE_LOG="$TEST_HOME/editor-probes.log" PATH="$SKIP_BIN:$FAKE_BIN:$PATH" HOME="$TEST_HOME" \
  "$ROOT/bin/omarchy-theme-set-vscode" || fail "VS Code theme sync succeeds when the last editor is skipped by its toggle"
pass "VS Code theme sync succeeds when the last editor is skipped by its toggle"

# Exercise both extension lookup paths through the locale-sensitive validation.
if tr_locale=$(locale -a 2>/dev/null | grep -im1 -E '^tr_TR\.utf-?8$') && [[ -n $tr_locale ]]; then
  printf '{"name":"Hackerman","extension":"IBM.hackerman-omarchy"}\n' >"$CURRENT_THEME/vscode.json"
  mkdir -p "$EXTENSIONS/ibm.hackerman-omarchy-1.0.0"
  printf '[{"identifier":{"id":"ibm.hackerman-omarchy"},"relativeLocation":"ibm.hackerman-omarchy-1.0.0"}]\n' >"$EXTENSIONS/extensions.json"
  LC_ALL=$tr_locale run_vscode_sync
  [[ -z $(editor_calls) ]] || fail "VS Code recognizes an installed registry extension in the Turkish locale" "$(editor_calls)"
  pass "VS Code recognizes an installed registry extension in the Turkish locale"

  printf '{"ibm.hackerman-omarchy-1.0.0":true}\n' >"$EXTENSIONS/.obsolete"
  LC_ALL=$tr_locale run_vscode_sync
  [[ $(editor_calls) == "--install-extension IBM.hackerman-omarchy" ]] || fail "VS Code reinstalls an obsolete registry extension in the Turkish locale" "$(editor_calls)"
  pass "VS Code reinstalls an obsolete registry extension in the Turkish locale"

  mv "$EXTENSIONS/extensions.json" "$EXTENSIONS/extensions.saved.json"
  LC_ALL=$tr_locale LISTED_EXTENSIONS=ibm.hackerman-omarchy run_vscode_sync
  [[ $(editor_calls) == "--list-extensions" ]] || fail "VS Code recognizes an installed listed extension in the Turkish locale" "$(editor_calls)"
  pass "VS Code recognizes an installed listed extension in the Turkish locale"
else
  skip "Turkish locale not available for extension lookup tests"
fi
