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

# The installer keeps an existing argv.json and settings.json and only fills in
# the defaults that are missing. It runs in its own home, with the commands it
# calls besides the theme sync stubbed, so a failure of the installer itself
# fails the test rather than leave the checks below to pass on stale files.
INSTALL_HOME="$TEST_HOME/install-home"
mkdir -p "$INSTALL_HOME"

INSTALL_BIN="$TEST_HOME/install-bin"
mkdir -p "$INSTALL_BIN"
for stub in omarchy-pkg-add-curated omarchy-theme-set-vscode omarchy-launch-app setsid; do
  printf '#!/bin/bash\nexit 0\n' >"$INSTALL_BIN/$stub"
done
chmod +x "$INSTALL_BIN"/*

run_installer() {
  PATH="$INSTALL_BIN:$PATH" HOME="$INSTALL_HOME" "$ROOT/bin/omarchy-install-editor-vscode" >/dev/null ||
    fail "VS Code install completes"
}

ARGV_PATH="$INSTALL_HOME/.vscode/argv.json"
SETTINGS_PATH="$INSTALL_HOME/.config/Code/User/settings.json"

# 1. Fresh install creates both files with defaults.
run_installer
grep -q '"password-store": "gnome-libsecret"' "$ARGV_PATH" || fail "Fresh install writes password-store to argv.json"
grep -q '"update.mode": "none"' "$SETTINGS_PATH" || fail "Fresh install writes update.mode to settings.json"
pass "Fresh install creates argv.json and settings.json with defaults"

# 2. Existing settings are preserved and missing defaults are added.
cat >"$ARGV_PATH" <<'EOF'
// Custom argv comment
{
  "enable-crash-reporter": false
}
EOF
cat >"$SETTINGS_PATH" <<'EOF'
{
  "editor.fontSize": 16
}
EOF

run_installer
grep -q '"enable-crash-reporter": false' "$ARGV_PATH" || fail "Existing argv.json setting is preserved"
grep -q '"password-store": "gnome-libsecret"' "$ARGV_PATH" || fail "Missing password-store default is added to argv.json"
grep -q '"editor.fontSize": 16' "$SETTINGS_PATH" || fail "Existing settings.json setting is preserved"
grep -q '"update.mode": "none"' "$SETTINGS_PATH" || fail "Missing update.mode default is added to settings.json"
jq -e '.["editor.fontSize"] == 16 and .["update.mode"] == "none"' "$SETTINGS_PATH" >/dev/null || fail "Updated settings.json is valid JSON"
pass "Existing settings are preserved when adding missing defaults"

# 3. Commented-out keys do not suppress adding defaults.
cat >"$ARGV_PATH" <<'EOF'
{
  /* "password-store": "basic" */
  "enable-crash-reporter": false
}
EOF
cat >"$SETTINGS_PATH" <<'EOF'
{
  // "update.mode": "default"
  "editor.fontSize": 16
}
EOF

run_installer
grep -q '"password-store": "gnome-libsecret"' "$ARGV_PATH" || fail "Commented-out password-store does not suppress default"
grep -q '\/\* "password-store": "basic" \*\/' "$ARGV_PATH" || fail "Block comment in argv.json is preserved"
grep -q '"update.mode": "none"' "$SETTINGS_PATH" || fail "Commented-out update.mode does not suppress default"
grep -q '// "update.mode": "default"' "$SETTINGS_PATH" || fail "Line comment in settings.json is preserved"
pass "Commented-out keys do not suppress defaults"

# 4. Explicit keys (including multiline values) are kept untouched.
cat >"$ARGV_PATH" <<'EOF'
{
  "password-store": "basic"
}
EOF
cat >"$SETTINGS_PATH" <<'EOF'
{
  "update.mode":
    "default",
  "editor.fontSize": 16
}
EOF

run_installer
grep -q '"password-store": "basic"' "$ARGV_PATH" || fail "Explicit password-store is preserved"
! grep -q '"gnome-libsecret"' "$ARGV_PATH" || fail "Explicit password-store is not duplicated"
! grep -q '"update.mode": "none"' "$SETTINGS_PATH" || fail "Explicit multiline update.mode is preserved"
pass "Explicit keys including multiline values are preserved"

# 5. Empty object gets valid JSON without trailing comma.
printf '{}\n' >"$SETTINGS_PATH"
run_installer
jq -e '.["update.mode"] == "none"' "$SETTINGS_PATH" >/dev/null || fail "Empty settings.json object gets valid JSON default"
pass "Empty object gets valid JSON default"

# 6. Symlinked settings.json is edited in place without breaking the symlink.
REAL_SETTINGS="$INSTALL_HOME/dotfiles-settings.json"
printf '{\n  "editor.tabSize": 2\n}\n' >"$REAL_SETTINGS"
rm -f "$SETTINGS_PATH"
ln -s "$REAL_SETTINGS" "$SETTINGS_PATH"
run_installer
[[ -L $SETTINGS_PATH ]] || fail "Symlinked settings.json remains a symlink"
jq -e '.["editor.tabSize"] == 2 and .["update.mode"] == "none"' "$REAL_SETTINGS" >/dev/null || fail "Symlink target receives default"
pass "Symlinked settings.json is preserved"

# 7. Whitespace-only or comment-only configs without a top-level object receive defaults.
rm -f "$SETTINGS_PATH"
printf '// Runtime arguments' >"$ARGV_PATH"
printf '\n' >"$SETTINGS_PATH"
run_installer
grep -q '// Runtime arguments' "$ARGV_PATH" || fail "Comment-only argv.json preserves comments"
grep -q '"password-store": "gnome-libsecret"' "$ARGV_PATH" || fail "Comment-only argv.json receives password-store default"
jq -e '.["update.mode"] == "none"' "$SETTINGS_PATH" >/dev/null || fail "Whitespace-only settings.json receives valid JSON default"
pass "Whitespace-only and comment-only configs receive defaults"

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
