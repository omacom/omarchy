#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

home="$tmpdir/home"
xdg_config="$tmpdir/config"
xdg_data="$tmpdir/data"
stubs="$tmpdir/stubs"
mkdir -p "$home/.local/share/applications" "$xdg_config" "$xdg_data/applications" "$stubs"

# Stub browser binaries and desktop entries so tests never depend on host state.
for bin in chromium google-chrome-stable brave brave-origin; do
  printf '#!/bin/bash\nexit 0\n' >"$stubs/$bin"
  chmod +x "$stubs/$bin"
done

cat >"$xdg_data/applications/chromium.desktop" <<'EOF'
[Desktop Entry]
Name=Chromium
Exec=chromium %U
Type=Application
EOF

cat >"$xdg_data/applications/google-chrome.desktop" <<'EOF'
[Desktop Entry]
Name=Google Chrome
Exec=google-chrome-stable %U
Type=Application
EOF

cat >"$xdg_data/applications/brave-origin.desktop" <<'EOF'
[Desktop Entry]
Name=Brave Origin
Exec=brave-origin %U
Type=Application
EOF

cat >"$stubs/omarchy-cmd-default-browser" <<'EOF'
#!/bin/bash
printf '%s\n' "${TEST_DEFAULT_BROWSER:-google-chrome.desktop}"
EOF

cat >"$stubs/omarchy-install-browser-extensions" <<'EOF'
#!/bin/bash
exit 0
EOF

cat >"$stubs/omarchy-notification-send" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >>"${NOTIFY_LOG:-/dev/null}"
EOF

cat >"$stubs/gtk-update-icon-cache" <<'EOF'
#!/bin/bash
exit 0
EOF

cat >"$stubs/update-desktop-database" <<'EOF'
#!/bin/bash
exit 0
EOF

cat >"$stubs/omarchy-cmd-browser-handoff" <<'EOF'
#!/bin/bash
if [[ ${TEST_HANDOFF_ACK:-false} == "true" ]]; then
  printf 'HANDOFF' >"${LAUNCH_LOG:?}"
  for arg in "$@"; do
    printf '|%s' "$arg" >>"$LAUNCH_LOG"
  done
  printf '\n' >>"$LAUNCH_LOG"
  exit 0
fi
exit 1
EOF

cat >"$stubs/setsid" <<'EOF'
#!/bin/bash
exec "$@"
EOF

cat >"$stubs/uwsm-app" <<'EOF'
#!/bin/bash
[[ ${1:-} == "--" ]] && shift
printf 'LAUNCH' >"${LAUNCH_LOG:?}"
for arg in "$@"; do
  printf '|%s' "$arg" >>"$LAUNCH_LOG"
done
printf '\n' >>"$LAUNCH_LOG"
EOF

chmod +x "$stubs"/*

run_cmd() {
  local cmd=$1
  shift
  HOME="$home" \
    XDG_CONFIG_HOME="$xdg_config" \
    XDG_DATA_HOME="$xdg_data" \
    XDG_DATA_DIRS="$xdg_data" \
    OMARCHY_PATH="$ROOT" \
    PATH="$stubs:$ROOT/bin:$PATH" \
    "$ROOT/bin/$cmd" "$@"
}

# --- 1. Dedicated web app browser selection ---

[[ $(run_cmd omarchy-default-webapp-browser) == "default" ]] ||
  fail "unset webapp browser reports default"

run_cmd omarchy-default-webapp-browser brave-origin
[[ $(run_cmd omarchy-default-webapp-browser) == "brave-origin" ]] ||
  fail "configured webapp browser is persisted"

if run_cmd omarchy-default-webapp-browser firefox >/dev/null 2>&1; then
  fail "non-Chromium browsers are refused as webapp browser"
fi
pass "omarchy-default-webapp-browser gets, sets, and validates Chromium-based browsers"

[[ $(run_cmd omarchy-cmd-webapp-browser) == "brave-origin" ]] ||
  fail "omarchy-cmd-webapp-browser resolves the configured dedicated webapp browser"
[[ $(run_cmd omarchy-cmd-webapp-browser --key) == "brave-origin" ]] ||
  fail "omarchy-cmd-webapp-browser prints the canonical browser key"
[[ $(run_cmd omarchy-cmd-webapp-browser --data-dir) == "$xdg_data/omarchy/webapps/brave-origin" ]] ||
  fail "omarchy-cmd-webapp-browser partitions data dirs by browser key"

run_cmd omarchy-default-webapp-browser default
[[ $(run_cmd omarchy-default-webapp-browser) == "default" ]] ||
  fail "resetting webapp browser returns to default"
[[ $(TEST_DEFAULT_BROWSER=google-chrome.desktop run_cmd omarchy-cmd-webapp-browser) == "google-chrome-stable" ]] ||
  fail "default webapp browser follows a Chromium-based default browser"
[[ $(TEST_DEFAULT_BROWSER=firefox.desktop run_cmd omarchy-cmd-webapp-browser) == "google-chrome-stable" ]] ||
  fail "non-Chromium default browser falls back to Chrome/Chromium"
[[ $(run_cmd omarchy-cmd-webapp-browser chromium) == "chromium" ]] ||
  fail "explicit browser override resolves directly"
pass "omarchy-cmd-webapp-browser resolves override, configured browser, default, and fallback"

# --- 2. Profile-aware StartupWMClass ---

[[ $(run_cmd omarchy-webapp-window-class "https://mail.google.com/") == "chrome-mail.google.com__-Default" ]] ||
  fail "window class keeps -Default when no profile is given"
[[ $(run_cmd omarchy-webapp-window-class "https://mail.google.com/" "work") == "chrome-mail.google.com__-work" ]] ||
  fail "window class appends the profile directory name"
[[ $(run_cmd omarchy-webapp-window-class "https://mail.google.com/" "personal") != "$(run_cmd omarchy-webapp-window-class "https://mail.google.com/" "work")" ]] ||
  fail "same-URL webapps with different profiles get distinct window classes"
pass "omarchy-webapp-window-class differentiates profiles for the same URL"

# --- 3. Launch behavior: default, named profile, default profile, custom flags ---

launch_log="$tmpdir/launch.log"

LAUNCH_LOG="$launch_log" run_cmd omarchy-launch-webapp "https://youtube.com/"
[[ $(<"$launch_log") == "LAUNCH|google-chrome-stable|--app=https://youtube.com/" ]] ||
  fail "plain launch without profile keeps default browser profile behavior" "$(<"$launch_log")"

run_cmd omarchy-default-webapp-browser brave-origin
LAUNCH_LOG="$launch_log" run_cmd omarchy-launch-webapp "https://mail.google.com/" --profile=work
expected_data="$xdg_data/omarchy/webapps/brave-origin"
[[ $(<"$launch_log") == "LAUNCH|brave-origin|--user-data-dir=$expected_data|--profile-directory=work|--app=https://mail.google.com/" ]] ||
  fail "profiled launch uses shared webapp data dir and profile directory" "$(<"$launch_log")"
[[ -f "$expected_data/work/.omarchy-profile" ]] ||
  fail "profiled launch creates the profile marker"

LAUNCH_LOG="$launch_log" TEST_HANDOFF_ACK=true run_cmd omarchy-launch-webapp "https://calendar.google.com/" --profile=work
[[ $(<"$launch_log") == "HANDOFF|brave-origin|--user-data-dir=$expected_data|--profile-directory=work|--app=https://calendar.google.com/" ]] ||
  fail "profiled launch hands off to running shared webapp instance" "$(<"$launch_log")"

# Explicit --user-data-dir from caller is preserved verbatim without duplication.
LAUNCH_LOG="$launch_log" run_cmd omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/custom/work
[[ $(<"$launch_log") == "LAUNCH|brave-origin|--app=https://teams.cloud.microsoft/|--user-data-dir=/custom/work" ]] ||
  fail "caller-supplied --user-data-dir is not duplicated" "$(<"$launch_log")"

# Configured default webapp profile applies to plain launches.
run_cmd omarchy-webapp-profile default personal
[[ $(run_cmd omarchy-webapp-profile default) == "personal" ]] ||
  fail "default webapp profile is stored and read back"
LAUNCH_LOG="$launch_log" run_cmd omarchy-launch-webapp "https://youtube.com/"
[[ $(<"$launch_log") == "LAUNCH|brave-origin|--user-data-dir=$expected_data|--profile-directory=personal|--app=https://youtube.com/" ]] ||
  fail "plain launch uses configured default webapp profile" "$(<"$launch_log")"

if LAUNCH_LOG="$launch_log" run_cmd omarchy-launch-webapp "https://example.com" --profile=../escape 2>/dev/null; then
  fail "launch refuses unsafe profile names"
fi

run_cmd omarchy-webapp-profile default none
[[ -z $(run_cmd omarchy-webapp-profile default) ]] ||
  fail "default none clears the default webapp profile"
pass "omarchy-launch-webapp handles default, named profiles, handoff, and custom flags"

# --- 4. Profile management: list, open, remove ---

# Chromium internal dirs must not show up as profiles.
mkdir -p "$expected_data/WidevineCdm" "$expected_data/System Profile" "$expected_data/Safe Browsing"
listed=$(run_cmd omarchy-webapp-profile list)
[[ $listed == $'personal\nwork' ]] ||
  fail "profile list includes only Omarchy/Chromium profiles and skips internal dirs" "got: $listed"

LAUNCH_LOG="$launch_log" run_cmd omarchy-webapp-profile open work
[[ $(<"$launch_log") == "LAUNCH|brave-origin|--user-data-dir=$expected_data|--profile-directory=work" ]] ||
  fail "profile open launches a full browser window without --app=" "$(<"$launch_log")"
pass "omarchy-webapp-profile lists real profiles and opens full browser windows"

# --- 5. Install and safe removal with shared vs isolated profiles ---

run_cmd omarchy-webapp-install --profile=work "Gmail Work" "https://mail.google.com/" webapp >/dev/null
work_desktop="$home/.local/share/applications/Gmail Work.desktop"
grep -Fxq 'Exec=omarchy-launch-webapp "https://mail.google.com/" --profile="work"' "$work_desktop" ||
  fail "webapp install keeps URL first and appends --profile" "$(cat "$work_desktop")"
grep -Fxq 'StartupWMClass=chrome-mail.google.com__-work' "$work_desktop" ||
  fail "webapp install writes profile-aware StartupWMClass" "$(cat "$work_desktop")"

run_cmd omarchy-webapp-install --isolated "Gmail Personal" "https://mail.google.com/" webapp >/dev/null
personal_desktop="$home/.local/share/applications/Gmail Personal.desktop"
grep -Fxq 'Exec=omarchy-launch-webapp "https://mail.google.com/" --profile="gmail-personal"' "$personal_desktop" ||
  fail "webapp install --isolated creates a per-app profile" "$(cat "$personal_desktop")"
grep -Fxq 'StartupWMClass=chrome-mail.google.com__-gmail-personal' "$personal_desktop" ||
  fail "isolated webapp gets its own StartupWMClass" "$(cat "$personal_desktop")"
[[ -f "$expected_data/gmail-personal/.omarchy-profile" ]] ||
  fail "isolated webapp pre-registers its profile marker"

# `omarchy webapp profile remove` refuses while a launcher still references it —
# even when XDG_DATA_HOME differs from $HOME/.local/share.
if run_cmd omarchy-webapp-profile remove work >/dev/null 2>&1; then
  fail "profile remove refuses while a launcher in HOME/.local/share/applications references the profile"
fi

# Removing an app named "Work" installed with --profile=work must NOT erase the
# shared "work" profile (ownership is recorded only for --isolated profiles).
run_cmd omarchy-webapp-install --profile=work "Work" "https://calendar.google.com/" webapp >/dev/null
OMARCHY_REMOVE_NOTIFY=false run_cmd omarchy-webapp-remove "Gmail Work"
OMARCHY_REMOVE_NOTIFY=false run_cmd omarchy-webapp-remove "Work"
[[ ! -e $work_desktop ]] || fail "webapp remove deletes the desktop launcher"
[[ -d "$expected_data/work" ]] || fail "removing an app named Work with --profile=work preserves the shared work profile"

# Launching an isolated app must preserve its owner= metadata so removal still
# recognizes ownership.
LAUNCH_LOG="$launch_log" run_cmd omarchy-launch-webapp "https://mail.google.com/" --profile=gmail-personal
grep -Fxq 'owner=Gmail Personal' "$expected_data/gmail-personal/.omarchy-profile" ||
  fail "launching an isolated webapp preserves owner metadata"

# Removing an isolated webapp deletes only its owned profile in its browser dir,
# never touching a same-named directory under another browser.
other_browser_dir="$xdg_data/omarchy/webapps/chromium/gmail-personal"
mkdir -p "$other_browser_dir"
: >"$other_browser_dir/.omarchy-profile"
OMARCHY_REMOVE_NOTIFY=false run_cmd omarchy-webapp-remove "Gmail Personal"
[[ ! -e $personal_desktop ]] || fail "webapp remove deletes the isolated launcher"
[[ ! -d "$expected_data/gmail-personal" ]] || fail "removing an isolated webapp cleans up its dedicated profile"
[[ -d $other_browser_dir ]] || fail "removing an isolated webapp never deletes profiles belonging to another browser"

# Removing a punctuation-only app name must never wipe the webapps data root.
OMARCHY_REMOVE_NOTIFY=false run_cmd omarchy-webapp-remove "!!!"
[[ -d "$expected_data/work" ]] || fail "punctuation-only remove name never touches webapps data root"

# --- 6. Isolated profile collision avoidance ---

# An isolated app named "Work" must not reuse the existing shared "work" profile.
run_cmd omarchy-webapp-install --isolated "Work" "https://app.example.com/" webapp >/dev/null
work_iso_desktop="$home/.local/share/applications/Work.desktop"
grep -Fxq 'Exec=omarchy-launch-webapp "https://app.example.com/" --profile="work-2"' "$work_iso_desktop" ||
  fail "isolated app colliding with existing shared profile allocates a distinct slug" "$(cat "$work_iso_desktop")"
grep -Fxq 'owner=Work' "$expected_data/work-2/.omarchy-profile" ||
  fail "allocated isolated profile records its app owner"
grep -Fxq 'browser=brave-origin' "$expected_data/work-2/.omarchy-profile" ||
  fail "allocated isolated profile records its browser key"

# Reinstalling "Work" after the unused shared "work" profile is deleted must
# reuse its existing owned "work-2" profile instead of switching to "work".
OMARCHY_REMOVE_NOTIFY=false run_cmd omarchy-webapp-profile remove work
run_cmd omarchy-webapp-install --isolated "Work" "https://app.example.com/" webapp >/dev/null
grep -Fxq 'Exec=omarchy-launch-webapp "https://app.example.com/" --profile="work-2"' "$work_iso_desktop" ||
  fail "reinstalling an isolated app reuses its existing owned profile" "$(cat "$work_iso_desktop")"
[[ ! -d "$expected_data/work" ]] ||
  fail "reinstalling an isolated app does not create a fresh competing profile"
OMARCHY_REMOVE_NOTIFY=false run_cmd omarchy-webapp-remove "Work"
[[ ! -d "$expected_data/work-2" ]] || fail "removing isolated Work cleans up work-2"

# Recreate shared work profile for subsequent tests.
mkdir -p "$expected_data/work"
: >"$expected_data/work/.omarchy-profile"

# Two isolated apps whose names slugify identically ("My Mail" and "My+Mail")
# must get distinct profiles so they never share sign-ins.
run_cmd omarchy-webapp-install --isolated "My Mail" "https://mail.google.com/" webapp >/dev/null
run_cmd omarchy-webapp-install --isolated "My+Mail" "https://mail.google.com/" webapp >/dev/null
grep -Fxq 'Exec=omarchy-launch-webapp "https://mail.google.com/" --profile="my-mail"' "$home/.local/share/applications/My Mail.desktop" ||
  fail "first isolated app takes base slug"
grep -Fxq 'Exec=omarchy-launch-webapp "https://mail.google.com/" --profile="my-mail-2"' "$home/.local/share/applications/My+Mail.desktop" ||
  fail "second isolated app with colliding slug allocates a distinct profile" "$(cat "$home/.local/share/applications/My+Mail.desktop")"
OMARCHY_REMOVE_NOTIFY=false run_cmd omarchy-webapp-remove "My+Mail"
[[ ! -d "$expected_data/my-mail-2" && -d "$expected_data/my-mail" ]] ||
  fail "removing colliding isolated app deletes only its own profile"
OMARCHY_REMOVE_NOTIFY=false run_cmd omarchy-webapp-remove "My Mail"
[[ ! -d "$expected_data/my-mail" ]] || fail "removing My Mail deletes my-mail"

# --- 7. Custom exec rejects incompatible profile/browser options ---

for bad_flag in "--profile=work" "--isolated" "--browser=chromium"; do
  if run_cmd omarchy-webapp-install "$bad_flag" "Custom App" "https://example.com/" webapp "omarchy-launch-webapp https://example.com/ --ignore-certificate-errors" >/dev/null 2>&1; then
    fail "custom exec rejects $bad_flag"
  fi
  [[ ! -e "$home/.local/share/applications/Custom App.desktop" ]] ||
    fail "rejected custom exec writes no desktop file"
done
pass "isolated collisions, ownership safety, and custom-exec validation work as expected"

# --- 8. Default profile changes keep unprofiled launcher StartupWMClass synced ---

cat >"$home/.local/share/applications/ChatGPT.desktop" <<'EOF'
[Desktop Entry]
Version=1.0
Name=ChatGPT
Exec=omarchy-launch-webapp https://chatgpt.com/
StartupWMClass=chrome-chatgpt.com__-Default
Type=Application
EOF

run_cmd omarchy-webapp-install --profile=work "Pinned Mail" "https://mail.google.com/" webapp >/dev/null

run_cmd omarchy-webapp-profile default my-work
grep -Fxq 'StartupWMClass=chrome-chatgpt.com__-my-work' "$home/.local/share/applications/ChatGPT.desktop" ||
  fail "setting default profile updates StartupWMClass on unprofiled launchers" "$(cat "$home/.local/share/applications/ChatGPT.desktop")"
grep -Fxq 'StartupWMClass=chrome-mail.google.com__-work' "$home/.local/share/applications/Pinned Mail.desktop" ||
  fail "setting default profile leaves explicitly profiled launchers untouched" "$(cat "$home/.local/share/applications/Pinned Mail.desktop")"

# Active default profile cannot be removed without --force.
if run_cmd omarchy-webapp-profile remove my-work >/dev/null 2>&1; then
  fail "profile remove refuses to delete the active default profile without --force"
fi

run_cmd omarchy-webapp-profile default none
grep -Fxq 'StartupWMClass=chrome-chatgpt.com__-Default' "$home/.local/share/applications/ChatGPT.desktop" ||
  fail "clearing default profile restores -Default StartupWMClass (including hyphenated profile names)" "$(cat "$home/.local/share/applications/ChatGPT.desktop")"
grep -Fxq 'StartupWMClass=chrome-mail.google.com__-work' "$home/.local/share/applications/Pinned Mail.desktop" ||
  fail "clearing default profile leaves explicitly profiled launchers untouched"

OMARCHY_REMOVE_NOTIFY=false run_cmd omarchy-webapp-remove "Pinned Mail"
rm -f "$home/.local/share/applications/ChatGPT.desktop"

# Now that no launcher uses "work" or "my-work", explicit profile remove succeeds.
OMARCHY_REMOVE_NOTIFY=false run_cmd omarchy-webapp-profile remove work
OMARCHY_REMOVE_NOTIFY=false run_cmd omarchy-webapp-profile remove my-work
[[ ! -d "$expected_data/work" && ! -d "$expected_data/my-work" ]] || fail "explicit profile remove deletes unused profiles"
pass "default profile transitions keep StartupWMClass aligned and protect active defaults"

# --- 9. remove-all preserves shared and still-referenced profiles while cleaning unused isolated ones ---

run_cmd omarchy-webapp-install --profile=shared "Docs Shared" "https://docs.google.com/" webapp >/dev/null
run_cmd omarchy-webapp-install --isolated "Notes Solo" "https://keep.google.com/" webapp >/dev/null
run_cmd omarchy-webapp-install --isolated "Notes Referenced" "https://keep.google.com/" webapp >/dev/null
[[ -d "$expected_data/shared" && -d "$expected_data/notes-solo" && -d "$expected_data/notes-referenced" ]] ||
  fail "shared and isolated profile directories exist before remove-all"

# A launcher outside APP_DIR (in XDG_DATA_HOME/applications) referencing
# notes-referenced must protect it during bulk removal of HOME/.local/share/applications.
cat >"$xdg_data/applications/Notes Extra.desktop" <<'EOF'
[Desktop Entry]
Name=Notes Extra
Exec=omarchy-launch-webapp "https://keep.google.com/" --profile="notes-referenced"
Type=Application
EOF

run_cmd omarchy-webapp-remove-all "$home/.local/share/applications" >/dev/null
[[ ! -e "$home/.local/share/applications/Docs Shared.desktop" ]] ||
  fail "remove-all deletes shared webapp launcher"
[[ ! -e "$home/.local/share/applications/Notes Solo.desktop" ]] ||
  fail "remove-all deletes isolated webapp launcher"
[[ -d "$expected_data/shared" ]] ||
  fail "remove-all preserves shared named profiles"
[[ ! -d "$expected_data/notes-solo" ]] ||
  fail "remove-all cleans up unreferenced isolated per-app profiles"
[[ -d "$expected_data/notes-referenced" ]] ||
  fail "remove-all preserves isolated profile still referenced by a remaining launcher"
rm -f "$xdg_data/applications/Notes Extra.desktop"
pass "omarchy-webapp-remove-all cleans only unreferenced isolated profiles and preserves shared or referenced ones"

# --- 10. list --all, single-quoted launchers, open-window guard, and browser removal ---

# list --all surfaces profiles across multiple browsers.
all_listed=$(run_cmd omarchy-webapp-profile list --all)
grep -Fxq 'brave-origin/shared' <<<"$all_listed" ||
  fail "list --all includes active browser profiles" "$all_listed"
grep -Fxq 'chromium/gmail-personal' <<<"$all_listed" ||
  fail "list --all includes profiles from other browsers" "$all_listed"
pass "omarchy-webapp-profile list --all reports profiles across all web app browsers"

# Single-quoted --profile='...' in a hand-edited desktop file still protects the profile.
cat >"$home/.local/share/applications/Hand Edited.desktop" <<'EOF'
[Desktop Entry]
Name=Hand Edited
Exec=omarchy-launch-webapp 'https://example.com/' --profile='shared'
Type=Application
EOF
if run_cmd omarchy-webapp-profile remove shared >/dev/null 2>&1; then
  fail "single-quoted --profile='shared' prevents profile removal"
fi
rm -f "$home/.local/share/applications/Hand Edited.desktop"

# An open Hyprland web app window for a profile blocks removal without --force.
cat >"$stubs/hyprctl" <<'EOF'
#!/bin/bash
printf '[{"class":"chrome-example.com__-shared"}]\n'
EOF
chmod +x "$stubs/hyprctl"

if HYPRLAND_INSTANCE_SIGNATURE=test run_cmd omarchy-webapp-profile remove shared >/dev/null 2>&1; then
  fail "profile remove refuses while a Hyprland window for that profile is open"
fi
OMARCHY_REMOVE_NOTIFY=false HYPRLAND_INSTANCE_SIGNATURE=test run_cmd omarchy-webapp-profile remove --force shared
[[ ! -d "$expected_data/shared" ]] ||
  fail "profile remove --force overrides the open-window guard"
rm -f "$stubs/hyprctl"
pass "profile remove guards single-quoted launchers and open web app windows"

# Removing the configured dedicated web app browser clears defaults/webapp-browser,
# while removing another browser leaves it untouched.
cat >"$stubs/omarchy-pkg-drop" <<'EOF'
#!/bin/bash
exit 0
EOF
cat >"$stubs/omarchy-pkg-missing" <<'EOF'
#!/bin/bash
exit 1
EOF
cat >"$stubs/sudo" <<'EOF'
#!/bin/bash
exit 0
EOF
chmod +x "$stubs/omarchy-pkg-drop" "$stubs/omarchy-pkg-missing" "$stubs/sudo"

run_cmd omarchy-default-webapp-browser brave-origin
run_cmd omarchy-remove-browser chromium >/dev/null
[[ $(run_cmd omarchy-default-webapp-browser) == "brave-origin" ]] ||
  fail "removing an unrelated browser keeps the configured webapp browser"
run_cmd omarchy-remove-browser brave-origin >/dev/null
[[ $(run_cmd omarchy-default-webapp-browser) == "default" ]] ||
  fail "removing the configured webapp browser resets defaults/webapp-browser to default"
pass "omarchy-remove-browser clears stale webapp-browser defaults"
