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

# `omarchy webapp profile remove` refuses while a launcher still references it.
# Point XDG_DATA_HOME at $home/.local/share so applications_dir matches webapp-install.
if HOME="$home" XDG_CONFIG_HOME="$xdg_config" XDG_DATA_HOME="$home/.local/share" XDG_DATA_DIRS="$xdg_data" \
  OMARCHY_PATH="$ROOT" PATH="$stubs:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-webapp-profile" remove work >/dev/null 2>&1; then
  fail "profile remove refuses while a desktop launcher still references the profile"
fi

# Removing a webapp that uses a shared profile ("work") must NOT delete the shared profile.
OMARCHY_REMOVE_NOTIFY=false run_cmd omarchy-webapp-remove "Gmail Work"
[[ ! -e $work_desktop ]] || fail "webapp remove deletes the desktop launcher"
[[ -d "$expected_data/work" ]] || fail "removing an app with a shared profile preserves the shared profile"

# Removing an isolated webapp deletes its unreferenced dedicated profile.
OMARCHY_REMOVE_NOTIFY=false run_cmd omarchy-webapp-remove "Gmail Personal"
[[ ! -e $personal_desktop ]] || fail "webapp remove deletes the isolated launcher"
[[ ! -d "$expected_data/gmail-personal" ]] || fail "removing an isolated webapp cleans up its dedicated profile"

# Removing a punctuation-only app name must never wipe the webapps data root.
OMARCHY_REMOVE_NOTIFY=false run_cmd omarchy-webapp-remove "!!!"
[[ -d "$expected_data/work" ]] || fail "punctuation-only remove name never touches webapps data root"

# Now that no launcher uses "work", explicit profile remove succeeds.
OMARCHY_REMOVE_NOTIFY=false run_cmd omarchy-webapp-profile remove work
[[ ! -d "$expected_data/work" ]] || fail "explicit profile remove deletes unused profile"
pass "install and remove preserve shared profiles while safely cleaning isolated profiles"

# --- 6. remove-all preserves shared profiles while cleaning isolated ones ---

run_cmd omarchy-webapp-install --profile=shared "Docs Shared" "https://docs.google.com/" webapp >/dev/null
run_cmd omarchy-webapp-install --isolated "Notes Solo" "https://keep.google.com/" webapp >/dev/null
[[ -d "$expected_data/shared" && -d "$expected_data/notes-solo" ]] ||
  fail "both shared and isolated profile directories exist before remove-all"

run_cmd omarchy-webapp-remove-all "$home/.local/share/applications" >/dev/null
[[ ! -e "$home/.local/share/applications/Docs Shared.desktop" ]] ||
  fail "remove-all deletes shared webapp launcher"
[[ ! -e "$home/.local/share/applications/Notes Solo.desktop" ]] ||
  fail "remove-all deletes isolated webapp launcher"
[[ -d "$expected_data/shared" ]] ||
  fail "remove-all preserves shared named profiles"
[[ ! -d "$expected_data/notes-solo" ]] ||
  fail "remove-all cleans up isolated per-app profiles"
pass "omarchy-webapp-remove-all cleans isolated profiles and preserves shared profiles"
