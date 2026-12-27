#!/bin/bash

source "$(dirname "$0")/base-test.sh"

TEST_HOME=$(mktemp -d)
trap 'rm -rf "$TEST_HOME"' EXIT

FAKE_BIN="$TEST_HOME/bin"
mkdir -p "$FAKE_BIN"

for stub in omarchy-pkg-add-curated omarchy-theme-set-vscode omarchy-launch-app setsid; do
  cat >"$FAKE_BIN/$stub" <<'EOF'
#!/bin/bash
exit 0
EOF
done
chmod +x "$FAKE_BIN"/*

run_installer() {
  PATH="$FAKE_BIN:$PATH" HOME="$TEST_HOME" "$ROOT/bin/omarchy-install-editor-vscode" >/dev/null
}

ARGV_PATH="$TEST_HOME/.vscode/argv.json"
SETTINGS_PATH="$TEST_HOME/.config/Code/User/settings.json"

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
REAL_SETTINGS="$TEST_HOME/dotfiles-settings.json"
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
