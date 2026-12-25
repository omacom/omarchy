#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmpdir=$(mktemp -d)
bg_pids=()
cleanup() {
  local pid
  for pid in "${bg_pids[@]}"; do
    kill "$pid" 2>/dev/null || true
    wait "$pid" 2>/dev/null || true
  done
  rm -rf "$tmpdir"
}
trap cleanup EXIT

home="$tmpdir/home"
mkdir -p "$home/.local/share/applications"

install_webapp() {
  HOME="$home" PATH="$ROOT/bin:$PATH" "$ROOT/bin/omarchy-webapp-install" "$@"
}

desktop_for() {
  printf '%s' "$home/.local/share/applications/$1.desktop"
}

if install_webapp "Example" "https://example.com" "webapp" >"$tmpdir/out" 2>"$tmpdir/err"; then
  :
else
  fail "webapp install accepts an https URL" "$(cat "$tmpdir/err")"
fi

desktop=$(desktop_for Example)
[[ -f $desktop ]] || fail "webapp install writes a desktop file"
grep -Fxq 'Name=Example' "$desktop" || fail "webapp install writes the app name"
grep -Fxq 'Exec=omarchy-launch-webapp "https://example.com"' "$desktop" ||
  fail "webapp install launches the https URL" "$(cat "$desktop")"
pass "webapp install writes an https desktop entry"

grep -Fxq 'StartupWMClass=chrome-example.com__-Default' "$desktop" ||
  fail "webapp install names the window Chromium opens" "$(cat "$desktop")"
pass "webapp install names the window Chromium opens, so titlebars can show the app's name"

if install_webapp ".Hidden" "https://example.com" "webapp" >"$tmpdir/out" 2>"$tmpdir/err"; then
  fail "webapp install refuses a dot-prefixed name"
fi
grep -Fq "App name cannot start with '.'" "$tmpdir/err" ||
  fail "webapp install explains why it refused a dot-prefixed name" "$(cat "$tmpdir/err")"
[[ ! -e $(desktop_for .Hidden) ]] || fail "webapp install creates no hidden launcher"
pass "webapp install rejects dot-prefixed names"

linked=$(desktop_for Linked)
ln -s "$tmpdir" "$linked"
icon_dir="$home/.local/share/icons/hicolor/256x256/apps"
mkdir -p "$icon_dir"
printf 'previous icon\n' >"$icon_dir/linked.png"
if install_webapp "Linked" "https://example.com" "$ROOT/applications/icons/HEY.png" >"$tmpdir/out" 2>"$tmpdir/err"; then
  fail "webapp install refuses a symlink at the launcher path"
fi
grep -Fq "Refusing to overwrite a symlink" "$tmpdir/err" ||
  fail "webapp install explains why it refused the symlink" "$(cat "$tmpdir/err")"
[[ -L $linked ]] || fail "webapp install preserves an existing symlink"
grep -Fxq 'previous icon' "$icon_dir/linked.png" ||
  fail "webapp install preserves the icon when it refuses the launcher"
pass "webapp install refuses a linked launcher path"

install_webapp "Example" "https://example.org" "webapp" "" "x-scheme-handler/example;"
grep -Fxq 'MimeType=x-scheme-handler/example;' "$desktop" &&
  grep -Fxq 'StartupWMClass=chrome-example.org__-Default' "$desktop" &&
  [[ -x $desktop ]] || fail "webapp reinstall replaces the launcher with a complete executable entry"
pass "webapp reinstall replaces an existing launcher"

for case in \
  "https://web.whatsapp.com/|chrome-web.whatsapp.com__-Default" \
  "https://maps.google.com|chrome-maps.google.com__-Default" \
  "https://discord.com/channels/@me|chrome-discord.com__channels_@me-Default" \
  "https://Example.com:8443/a/b?x=1#y|chrome-example.com__a_b-Default"; do
  [[ $("$ROOT/bin/omarchy-webapp-window-class" "${case%%|*}") == "${case#*|}" ]] ||
    fail "the window class of ${case%%|*} is ${case#*|}" "$("$ROOT/bin/omarchy-webapp-window-class" "${case%%|*}")"
done
pass "web app window classes follow Chromium's host and path naming"

if install_webapp "Plain" "example.org/app" "webapp" >"$tmpdir/out" 2>"$tmpdir/err"; then
  :
else
  fail "webapp install prefixes a schemeless URL with https" "$(cat "$tmpdir/err")"
fi
grep -Fxq 'Exec=omarchy-launch-webapp "https://example.org/app"' "$(desktop_for Plain)" ||
  fail "webapp install stores the prefixed https URL" "$(cat "$(desktop_for Plain)")"
pass "webapp install prefixes a schemeless URL with https"

if install_webapp "Local" "https://localhost:47990" "webapp" "omarchy-launch-webapp https://localhost:47990 --ignore-certificate-errors" >"$tmpdir/out" 2>"$tmpdir/err"; then
  :
else
  fail "webapp install keeps a custom https exec" "$(cat "$tmpdir/err")"
fi
grep -Fxq 'Exec=omarchy-launch-webapp https://localhost:47990 --ignore-certificate-errors' "$(desktop_for Local)" ||
  fail "webapp install writes the custom exec" "$(cat "$(desktop_for Local)")"
grep -Fxq 'StartupWMClass=chrome-localhost__-Default' "$(desktop_for Local)" ||
  fail "a custom exec still names its window after the URL it opens" "$(cat "$(desktop_for Local)")"
pass "webapp install keeps a custom https exec"

for url in "javascript:alert(1)" "file:///etc/passwd" "data:text/html,hi" "ftp://example.com" "ext://x"; do
  if install_webapp "Bad" "$url" "webapp" >"$tmpdir/out" 2>"$tmpdir/err"; then
    fail "webapp install refuses '$url'"
  fi
  grep -Fq 'must be http or https' "$tmpdir/err" ||
    fail "webapp install names the scheme refusal for '$url'" "$(cat "$tmpdir/err")"
  [[ ! -e $(desktop_for Bad) ]] || fail "webapp install does not write a desktop file for '$url'"
done
pass "webapp install refuses non-http(s) URLs"

# Raw whitespace is not valid URL data, and before Exec argument quoting it
# split browser flags or additional URLs into separate arguments.
for url in \
  " javascript:alert(1)" \
  " file:///etc/passwd" \
  "https://example.com data:text/html,hi" \
  "https://example.com/ --user-agent=INJECTION_PROOF_MARKER_12345"; do
  if install_webapp "Sneak" "$url" "webapp" >"$tmpdir/out" 2>"$tmpdir/err"; then
    fail "webapp install refuses whitespace in '$url'" "$(cat "$(desktop_for Sneak)")"
  fi
  grep -Fq 'must not contain whitespace' "$tmpdir/err" ||
    fail "webapp install names the whitespace refusal for '$url'" "$(cat "$tmpdir/err")"
  [[ ! -e $(desktop_for Sneak) ]] || fail "webapp install writes no desktop file for '$url'"
done
pass "webapp install refuses a URL carrying whitespace"

# Schemes are case-insensitive, and HTTPS://example.com installed before the
# scheme test existed.
if install_webapp "Upper" "HTTPS://example.com" "webapp" >"$tmpdir/out" 2>"$tmpdir/err"; then
  :
else
  fail "webapp install accepts an uppercase scheme" "$(cat "$tmpdir/err")"
fi
grep -Fxq 'Exec=omarchy-launch-webapp "HTTPS://example.com"' "$(desktop_for Upper)" ||
  fail "webapp install keeps the uppercase scheme" "$(cat "$(desktop_for Upper)")"
pass "webapp install accepts an uppercase http scheme"

# The interactive prompt fetches the site's icon, so a refused URL must be
# refused before anything dereferences it.
stubs="$tmpdir/stubs"
mkdir -p "$stubs"

cat >"$stubs/gum" <<'GUM'
#!/bin/bash
count=$(cat "$GUM_COUNT" 2>/dev/null || echo 0)
count=$((count + 1))
printf '%s\n' "$count" >"$GUM_COUNT"
sed -n "${count}p" "$GUM_ANSWERS"
GUM

cat >"$stubs/curl" <<'CURL'
#!/bin/bash
printf '%s\n' "$*" >>"$CURL_LOG"
exit 1
CURL

chmod +x "$stubs/gum" "$stubs/curl"

printf 'Evil\nfile:///etc/passwd\n' >"$tmpdir/answers"
: >"$tmpdir/gum-count"
: >"$tmpdir/curl-log"

if GUM_ANSWERS="$tmpdir/answers" GUM_COUNT="$tmpdir/gum-count" CURL_LOG="$tmpdir/curl-log" \
  PATH="$stubs:$PATH" HOME="$home" "$ROOT/bin/omarchy-webapp-install" \
  >"$tmpdir/out" 2>"$tmpdir/err"; then
  fail "interactive webapp install refuses a file: URL" "$(cat "$tmpdir/out")"
fi
grep -Fq 'must be http or https' "$tmpdir/err" ||
  fail "interactive webapp install names the scheme refusal" "$(cat "$tmpdir/err")"
[[ ! -s $tmpdir/curl-log ]] ||
  fail "interactive webapp install refuses before fetching the URL" "$(cat "$tmpdir/curl-log")"
[[ ! -e $(desktop_for Evil) ]] || fail "interactive webapp install writes no desktop file"
pass "interactive webapp install refuses a bad URL before fetching it"

check_help() {
  local cmd=$1 flag=$2
  shift 2
  OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" HOME="$home" "$ROOT/bin/omarchy-$cmd" "$flag" "$@" </dev/null >"$tmpdir/out" 2>&1 ||
    fail "omarchy-$cmd $flag exits 0" "$(cat "$tmpdir/out")"
  grep -Fxq 'Usage:' "$tmpdir/out" && grep -Fxq "  omarchy-$cmd" "$tmpdir/out" ||
    fail "omarchy-$cmd $flag prints its own usage" "$(cat "$tmpdir/out")"
}

for flag in -h --help; do
  for cmd in webapp-install webapp-remove webapp-remove-all tui-install tui-remove tui-remove-all; do
    check_help "$cmd" "$flag"
  done
  check_help webapp-install "$flag" https://example.com webapp
  check_help tui-install "$flag" bash tile webapp
  [[ ! -e $(desktop_for "$flag") ]] || fail "$flag does not create a launcher"
done
pass "webapp and tui install/remove commands print usage for -h and --help"

# --- Dedicated web app browser and isolated profile support ---

profile_home="$tmpdir/profile-home"
xdg_config="$tmpdir/profile-config"
xdg_data="$tmpdir/profile-data"
profile_stubs="$tmpdir/profile-stubs"
mkdir -p "$profile_home/.local/share/applications" "$xdg_config" "$xdg_data/applications" "$profile_stubs"

for bin in chromium google-chrome-stable brave brave-origin; do
  printf '#!/bin/bash\nexit 0\n' >"$profile_stubs/$bin"
  chmod +x "$profile_stubs/$bin"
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

cat >"$profile_stubs/omarchy-cmd-default-browser" <<'EOF'
#!/bin/bash
printf '%s\n' "${TEST_DEFAULT_BROWSER:-google-chrome.desktop}"
EOF

cat >"$profile_stubs/omarchy-install-browser-extensions" <<'EOF'
#!/bin/bash
exit 0
EOF

cat >"$profile_stubs/omarchy-notification-send" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >>"${NOTIFY_LOG:-/dev/null}"
EOF

for noop in gtk-update-icon-cache update-desktop-database sudo; do
  printf '#!/bin/bash\nexit 0\n' >"$profile_stubs/$noop"
done

cat >"$profile_stubs/omarchy-cmd-browser-handoff" <<'EOF'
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

cat >"$profile_stubs/setsid" <<'EOF'
#!/bin/bash
exec "$@"
EOF

cat >"$profile_stubs/omarchy-launch-app" <<'EOF'
#!/bin/bash
[[ ${1:-} == "--" ]] && shift
printf 'LAUNCH' >"${LAUNCH_LOG:?}"
for arg in "$@"; do
  printf '|%s' "$arg" >>"$LAUNCH_LOG"
done
printf '\n' >>"$LAUNCH_LOG"
EOF

chmod +x "$profile_stubs"/*

run_profile_cmd() {
  local cmd=$1
  shift
  HOME="$profile_home" \
    XDG_CONFIG_HOME="$xdg_config" \
    XDG_DATA_HOME="$xdg_data" \
    XDG_DATA_DIRS="${TEST_XDG_DATA_DIRS:-$xdg_data}" \
    OMARCHY_PATH="$ROOT" \
    PATH="$profile_stubs:$ROOT/bin:$PATH" \
    "$ROOT/bin/$cmd" "$@"
}

[[ $(run_profile_cmd omarchy-default-webapp-browser) == "default" ]] ||
  fail "unset webapp browser reports default"
run_profile_cmd omarchy-default-webapp-browser brave-origin
[[ $(run_profile_cmd omarchy-default-webapp-browser) == "brave-origin" ]] ||
  fail "configured webapp browser is persisted"
if run_profile_cmd omarchy-default-webapp-browser firefox >/dev/null 2>&1; then
  fail "non-Chromium browsers are refused as webapp browser"
fi
[[ $(run_profile_cmd omarchy-cmd-webapp-browser) == "brave-origin" ]] ||
  fail "omarchy-cmd-webapp-browser resolves the configured dedicated webapp browser"
[[ $(run_profile_cmd omarchy-cmd-webapp-browser --key) == "brave-origin" ]] ||
  fail "omarchy-cmd-webapp-browser prints the canonical browser key"
[[ $(run_profile_cmd omarchy-cmd-webapp-browser --data-dir) == "$xdg_data/omarchy/webapps/brave-origin" ]] ||
  fail "omarchy-cmd-webapp-browser partitions data dirs by browser key"
run_profile_cmd omarchy-default-webapp-browser default
[[ $(TEST_DEFAULT_BROWSER=firefox.desktop run_profile_cmd omarchy-cmd-webapp-browser) == "google-chrome-stable" ]] ||
  fail "non-Chromium default browser falls back to Chrome/Chromium"
[[ $(run_profile_cmd omarchy-cmd-webapp-browser chromium) == "chromium" ]] ||
  fail "explicit browser override resolves directly"
pass "dedicated web app browser selection resolves override, default, and fallback"

[[ $(run_profile_cmd omarchy-webapp-window-class "https://mail.google.com/" "work") == "chrome-mail.google.com__-work" ]] ||
  fail "window class appends the profile directory name"
[[ $(run_profile_cmd omarchy-webapp-window-class "https://mail.google.com/" "personal") != "$(run_profile_cmd omarchy-webapp-window-class "https://mail.google.com/" "work")" ]] ||
  fail "same-URL webapps with different profiles get distinct window classes"
pass "profile-aware window classes differentiate accounts on the same URL"

launch_log="$tmpdir/launch.log"
LAUNCH_LOG="$launch_log" run_profile_cmd omarchy-launch-webapp "https://youtube.com/"
[[ $(<"$launch_log") == "LAUNCH|google-chrome-stable|--app=https://youtube.com/" ]] ||
  fail "plain launch without profile keeps default browser profile behavior" "$(<"$launch_log")"

run_profile_cmd omarchy-default-webapp-browser brave-origin
expected_data="$xdg_data/omarchy/webapps/brave-origin"
LAUNCH_LOG="$launch_log" run_profile_cmd omarchy-launch-webapp "https://mail.google.com/" --profile=work
[[ $(<"$launch_log") == "LAUNCH|brave-origin|--user-data-dir=$expected_data|--profile-directory=work|--app=https://mail.google.com/" ]] ||
  fail "profiled launch uses shared webapp data dir and profile directory" "$(<"$launch_log")"
[[ -f $expected_data/work/.omarchy-profile ]] ||
  fail "profiled launch creates the profile marker"

LAUNCH_LOG="$launch_log" TEST_HANDOFF_ACK=true run_profile_cmd omarchy-launch-webapp "https://calendar.google.com/" --profile=work
[[ $(<"$launch_log") == "HANDOFF|brave-origin|--user-data-dir=$expected_data|--profile-directory=work|--app=https://calendar.google.com/" ]] ||
  fail "profiled launch hands off to running shared webapp instance" "$(<"$launch_log")"

LAUNCH_LOG="$launch_log" run_profile_cmd omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/custom/work
[[ $(<"$launch_log") == "LAUNCH|brave-origin|--app=https://teams.cloud.microsoft/|--user-data-dir=/custom/work" ]] ||
  fail "caller-supplied --user-data-dir is not duplicated" "$(<"$launch_log")"

run_profile_cmd omarchy-webapp-profile default personal
[[ $(run_profile_cmd omarchy-webapp-profile default) == "personal" ]] ||
  fail "default webapp profile is stored and read back"
LAUNCH_LOG="$launch_log" run_profile_cmd omarchy-launch-webapp "https://youtube.com/"
[[ $(<"$launch_log") == "LAUNCH|brave-origin|--user-data-dir=$expected_data|--profile-directory=personal|--app=https://youtube.com/" ]] ||
  fail "plain launch uses configured default webapp profile" "$(<"$launch_log")"

if LAUNCH_LOG="$launch_log" run_profile_cmd omarchy-launch-webapp "https://example.com" --profile=../escape 2>/dev/null; then
  fail "launch refuses unsafe profile names"
fi
run_profile_cmd omarchy-webapp-profile default none
[[ -z $(run_profile_cmd omarchy-webapp-profile default) ]] ||
  fail "default none clears the default webapp profile"
pass "omarchy-launch-webapp handles default, named profiles, handoff, and custom flags"

mkdir -p "$expected_data/WidevineCdm" "$expected_data/System Profile" "$expected_data/Safe Browsing"
listed=$(run_profile_cmd omarchy-webapp-profile list)
[[ $listed == $'personal\nwork' ]] ||
  fail "profile list includes only Omarchy/Chromium profiles and skips internal dirs" "got: $listed"

LAUNCH_LOG="$launch_log" run_profile_cmd omarchy-webapp-profile open work
[[ $(<"$launch_log") == "LAUNCH|brave-origin|--user-data-dir=$expected_data|--profile-directory=work" ]] ||
  fail "profile open launches a full browser window without --app=" "$(<"$launch_log")"
pass "omarchy-webapp-profile lists real profiles and opens full browser windows"

run_profile_cmd omarchy-webapp-install --profile=work "Gmail Work" "https://mail.google.com/" webapp >/dev/null
work_desktop="$profile_home/.local/share/applications/Gmail Work.desktop"
grep -Fxq 'Exec=omarchy-launch-webapp "https://mail.google.com/" --profile="work"' "$work_desktop" ||
  fail "webapp install keeps URL first and appends --profile" "$(cat "$work_desktop")"
grep -Fxq 'StartupWMClass=chrome-mail.google.com__-work' "$work_desktop" ||
  fail "webapp install writes profile-aware StartupWMClass" "$(cat "$work_desktop")"

run_profile_cmd omarchy-webapp-install --isolated "Gmail Personal" "https://mail.google.com/" webapp >/dev/null
personal_desktop="$profile_home/.local/share/applications/Gmail Personal.desktop"
grep -Fxq 'Exec=omarchy-launch-webapp "https://mail.google.com/" --profile="gmail-personal" --browser="brave-origin"' "$personal_desktop" ||
  fail "webapp install --isolated creates a per-app profile pinned to its browser" "$(cat "$personal_desktop")"
grep -Fxq 'StartupWMClass=chrome-mail.google.com__-gmail-personal' "$personal_desktop" ||
  fail "isolated webapp gets its own StartupWMClass" "$(cat "$personal_desktop")"
[[ -f $expected_data/gmail-personal/.omarchy-profile ]] ||
  fail "isolated webapp pre-registers its profile marker"

if run_profile_cmd omarchy-webapp-profile remove work >/dev/null 2>&1; then
  fail "profile remove refuses while a launcher in HOME/.local/share/applications references the profile"
fi

run_profile_cmd omarchy-webapp-install --profile=work "Work" "https://calendar.google.com/" webapp >/dev/null
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-remove "Gmail Work"
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-remove "Work"
[[ ! -e $work_desktop ]] || fail "webapp remove deletes the desktop launcher"
[[ -d $expected_data/work ]] || fail "removing an app named Work with --profile=work preserves the shared work profile"

LAUNCH_LOG="$launch_log" run_profile_cmd omarchy-launch-webapp "https://mail.google.com/" --profile=gmail-personal
grep -Fxq 'owner=Gmail Personal' "$expected_data/gmail-personal/.omarchy-profile" ||
  fail "launching an isolated webapp preserves owner metadata"

other_browser_dir="$xdg_data/omarchy/webapps/chromium/gmail-personal"
mkdir -p "$other_browser_dir"
: >"$other_browser_dir/.omarchy-profile"
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-remove "Gmail Personal"
[[ ! -e $personal_desktop ]] || fail "webapp remove deletes the isolated launcher"
[[ ! -d $expected_data/gmail-personal ]] || fail "removing an isolated webapp cleans up its dedicated profile"
[[ -d $other_browser_dir ]] || fail "removing an isolated webapp never deletes profiles belonging to another browser"

OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-remove "!!!"
[[ -d $expected_data/work ]] || fail "punctuation-only remove name never touches webapps data root"

run_profile_cmd omarchy-webapp-install --isolated "Work" "https://app.example.com/" webapp >/dev/null
work_iso_desktop="$profile_home/.local/share/applications/Work.desktop"
grep -Fxq 'Exec=omarchy-launch-webapp "https://app.example.com/" --profile="work-2" --browser="brave-origin"' "$work_iso_desktop" ||
  fail "isolated app colliding with existing shared profile allocates a distinct slug" "$(cat "$work_iso_desktop")"
grep -Fxq 'owner=Work' "$expected_data/work-2/.omarchy-profile" ||
  fail "allocated isolated profile records its app owner"
grep -Fxq 'browser=brave-origin' "$expected_data/work-2/.omarchy-profile" ||
  fail "allocated isolated profile records its browser key"

OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-profile remove work
run_profile_cmd omarchy-webapp-install --isolated "Work" "https://app.example.com/" webapp >/dev/null
grep -Fxq 'Exec=omarchy-launch-webapp "https://app.example.com/" --profile="work-2" --browser="brave-origin"' "$work_iso_desktop" ||
  fail "reinstalling an isolated app reuses its existing owned profile" "$(cat "$work_iso_desktop")"
[[ ! -d $expected_data/work ]] ||
  fail "reinstalling an isolated app does not create a fresh competing profile"
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-remove "Work"
[[ ! -d $expected_data/work-2 ]] || fail "removing isolated Work cleans up work-2"

mkdir -p "$expected_data/work"
: >"$expected_data/work/.omarchy-profile"

run_profile_cmd omarchy-webapp-install --isolated "My Mail" "https://mail.google.com/" webapp >/dev/null
run_profile_cmd omarchy-webapp-install --isolated "My+Mail" "https://mail.google.com/" webapp >/dev/null
grep -Fxq 'Exec=omarchy-launch-webapp "https://mail.google.com/" --profile="my-mail" --browser="brave-origin"' "$profile_home/.local/share/applications/My Mail.desktop" ||
  fail "first isolated app takes base slug"
grep -Fxq 'Exec=omarchy-launch-webapp "https://mail.google.com/" --profile="my-mail-2" --browser="brave-origin"' "$profile_home/.local/share/applications/My+Mail.desktop" ||
  fail "second isolated app with colliding slug allocates a distinct profile"
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-remove "My+Mail"
[[ ! -d $expected_data/my-mail-2 && -d $expected_data/my-mail ]] ||
  fail "removing colliding isolated app deletes only its own profile"
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-remove "My Mail"
[[ ! -d $expected_data/my-mail ]] || fail "removing My Mail deletes my-mail"

custom_desktop="$profile_home/.local/share/applications/Custom App.desktop"
for bad_flag in "--profile=work" "--isolated" "--browser=chromium"; do
  if run_profile_cmd omarchy-webapp-install "$bad_flag" "Custom App" "https://example.com/" webapp "omarchy-launch-webapp https://example.com/ --ignore-certificate-errors" >/dev/null 2>&1; then
    fail "custom exec rejects $bad_flag"
  fi
  [[ ! -e $custom_desktop ]] ||
    fail "rejected custom exec writes no desktop file"
done
pass "isolated collisions, reinstall reuse, ownership safety, and custom-exec validation hold"

cat >"$profile_home/.local/share/applications/ChatGPT.desktop" <<'EOF'
[Desktop Entry]
Version=1.0
Name=ChatGPT
Exec=omarchy-launch-webapp https://chatgpt.com/
StartupWMClass=chrome-chatgpt.com__-Default
Type=Application
EOF
run_profile_cmd omarchy-webapp-install --profile=work "Pinned Mail" "https://mail.google.com/" webapp >/dev/null

run_profile_cmd omarchy-webapp-profile default my-work
grep -Fxq 'StartupWMClass=chrome-chatgpt.com__-my-work' "$profile_home/.local/share/applications/ChatGPT.desktop" ||
  fail "setting default profile updates StartupWMClass on unprofiled launchers"
grep -Fxq 'StartupWMClass=chrome-mail.google.com__-work' "$profile_home/.local/share/applications/Pinned Mail.desktop" ||
  fail "setting default profile leaves explicitly profiled launchers untouched"

if run_profile_cmd omarchy-webapp-profile remove my-work >/dev/null 2>&1; then
  fail "profile remove refuses to delete the active default profile without --force"
fi

run_profile_cmd omarchy-webapp-profile default none
grep -Fxq 'StartupWMClass=chrome-chatgpt.com__-Default' "$profile_home/.local/share/applications/ChatGPT.desktop" ||
  fail "clearing default profile restores -Default StartupWMClass"
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-remove "Pinned Mail"
rm -f "$profile_home/.local/share/applications/ChatGPT.desktop"
pass "default profile transitions keep StartupWMClass aligned and protect active defaults"

# Open window matching distinguishes `my-work` from `work` for both root and path URLs.
cat >"$profile_stubs/hyprctl" <<'EOF'
#!/bin/bash
printf '%s\n' "${TEST_HYPRCTL_CLIENTS:?}"
EOF
chmod +x "$profile_stubs/hyprctl"

# A URL path beginning with `-` (e.g. https://example.com/-foo) in profile `work`
# produces `chrome-example.com__-foo-work`, which must still block removing `work`.
if TEST_HYPRCTL_CLIENTS='[{"class":"chrome-example.com__-foo-work"}]' \
  HYPRLAND_INSTANCE_SIGNATURE=test run_profile_cmd omarchy-webapp-profile remove work >/dev/null 2>&1; then
  fail "a dash-prefixed URL path in profile work still blocks removing work"
fi

# Open windows for `my-work` or `Default` (even when the URL path ends in `-work`)
# must not block removing unused `work`.
TEST_HYPRCTL_CLIENTS='[{"class":"chrome-example.com__-my-work"},{"class":"chrome-discord.com__channels_@me-my-work"},{"class":"chrome-example.com__-work-Default"}]' \
  OMARCHY_REMOVE_NOTIFY=false HYPRLAND_INSTANCE_SIGNATURE=test run_profile_cmd omarchy-webapp-profile remove work
[[ ! -d $expected_data/work ]] ||
  fail "open windows for my-work or Default must not block removing unused work"
if TEST_HYPRCTL_CLIENTS='[{"class":"chrome-example.com__-my-work"}]' \
  HYPRLAND_INSTANCE_SIGNATURE=test run_profile_cmd omarchy-webapp-profile remove my-work >/dev/null 2>&1; then
  fail "an open window for my-work blocks removing my-work without --force"
fi
TEST_HYPRCTL_CLIENTS='[{"class":"chrome-example.com__-my-work"}]' \
  OMARCHY_REMOVE_NOTIFY=false HYPRLAND_INSTANCE_SIGNATURE=test run_profile_cmd omarchy-webapp-profile remove --force my-work
[[ ! -d $expected_data/my-work ]] ||
  fail "profile remove --force overrides the open-window guard"
rm -f "$profile_stubs/hyprctl"
pass "open-window guard handles dash-prefixed paths, Default, and hyphenated profiles"

# A running browser holding an open file inside a profile directory (such as a
# full window opened via `profile open` or any app window whose class overlaps
# another profile name) must block removal even without Hyprland class matching.
mkdir -p "$expected_data/live-work" "$expected_data/foo-live-work"
: >"$expected_data/live-work/.omarchy-profile"
: >"$expected_data/foo-live-work/.omarchy-profile"
test_host=$(uname -n)
wait_fd_open() {
  local pid=$1 target=$2 i
  for i in $(seq 1 50); do
    [[ $(readlink "/proc/$pid/fd/0" 2>/dev/null || true) == "$target" ]] && return 0
    sleep 0.02
  done
  return 1
}
sleep 30 <"$expected_data/live-work/.omarchy-profile" >/dev/null 2>&1 &
fd_holder=$!
bg_pids+=("$fd_holder")
wait_fd_open "$fd_holder" "$(realpath -m "$expected_data/live-work/.omarchy-profile")"
ln -s "${test_host}-${fd_holder}" "$expected_data/SingletonLock"

if HYPRLAND_INSTANCE_SIGNATURE="" run_profile_cmd omarchy-webapp-profile remove live-work >/dev/null 2>&1; then
  fail "a browser process with open files in a profile blocks removing that profile"
fi
OMARCHY_REMOVE_NOTIFY=false HYPRLAND_INSTANCE_SIGNATURE="" run_profile_cmd omarchy-webapp-profile remove foo-live-work
[[ ! -d $expected_data/foo-live-work ]] || fail "open files in live-work must not block removing unused foo-live-work"
kill "$fd_holder" 2>/dev/null || true
wait "$fd_holder" 2>/dev/null || true
rm -f "$expected_data/SingletonLock"
OMARCHY_REMOVE_NOTIFY=false HYPRLAND_INSTANCE_SIGNATURE="" run_profile_cmd omarchy-webapp-profile remove live-work
[[ ! -d $expected_data/live-work ]] || fail "profile can be removed once its browser process exits"
pass "SingletonLock open-FD guard blocks live profiles (including full browser windows) without false positives"

run_profile_cmd omarchy-webapp-install --profile=shared "Docs Shared" "https://docs.google.com/" webapp >/dev/null
run_profile_cmd omarchy-webapp-install --isolated "Notes Solo" "https://keep.google.com/" webapp >/dev/null
run_profile_cmd omarchy-webapp-install --isolated "Notes Referenced" "https://keep.google.com/" webapp >/dev/null

cat >"$xdg_data/applications/Notes Extra.desktop" <<'EOF'
[Desktop Entry]
Name=Notes Extra
Exec=omarchy-launch-webapp 'https://keep.google.com/' --profile='notes-referenced'
Type=Application
EOF

run_profile_cmd omarchy-webapp-remove-all "$profile_home/.local/share/applications" >/dev/null
[[ -d $expected_data/shared ]] || fail "remove-all preserves shared named profiles"
[[ -d $expected_data/notes-solo ]] || fail "remove-all preserves isolated profile data (used by Remove > Preinstalls)"
[[ -d $expected_data/notes-referenced ]] || fail "remove-all preserves referenced isolated profile data"
rm -f "$xdg_data/applications/Notes Extra.desktop"
rm -rf "$expected_data/notes-solo" "$expected_data/notes-referenced"

all_listed=$(run_profile_cmd omarchy-webapp-profile list --all)
grep -Fxq 'brave-origin/shared' <<<"$all_listed" || fail "list --all includes active browser profiles" "$all_listed"
grep -Fxq 'chromium/gmail-personal' <<<"$all_listed" || fail "list --all includes other browser profiles" "$all_listed"
pass "bulk removal and list --all handle shared, referenced, and cross-browser profiles"

cat >"$profile_stubs/omarchy-pkg-drop" <<'EOF'
#!/bin/bash
exit "${TEST_PKG_DROP_RC:-0}"
EOF
cat >"$profile_stubs/omarchy-pkg-missing" <<'EOF'
#!/bin/bash
exit 1
EOF
chmod +x "$profile_stubs/omarchy-pkg-drop" "$profile_stubs/omarchy-pkg-missing"

run_profile_cmd omarchy-default-webapp-browser brave-origin
TEST_PKG_DROP_RC=1 run_profile_cmd omarchy-remove-browser brave-origin >/dev/null
[[ $(run_profile_cmd omarchy-default-webapp-browser) == "brave-origin" ]] ||
  fail "a failed or cancelled browser removal keeps the saved webapp browser"
run_profile_cmd omarchy-remove-browser chromium >/dev/null
[[ $(run_profile_cmd omarchy-default-webapp-browser) == "brave-origin" ]] ||
  fail "removing an unrelated browser keeps the configured webapp browser"
run_profile_cmd omarchy-remove-browser brave-origin >/dev/null
[[ $(run_profile_cmd omarchy-default-webapp-browser) == "default" ]] ||
  fail "successful removal of the configured webapp browser resets defaults/webapp-browser"
pass "omarchy-remove-browser clears defaults/webapp-browser only after removal succeeds"

# Switching the default web app browser must not redirect an isolated app
# into another browser's shared profile with the same slug.
chrome_data="$xdg_data/omarchy/webapps/chrome"
mkdir -p "$chrome_data/youtube"
: >"$chrome_data/youtube/.omarchy-profile"
run_profile_cmd omarchy-default-webapp-browser brave-origin
run_profile_cmd omarchy-webapp-install --isolated "YouTube Iso" "https://youtube.com/" webapp >/dev/null
yt_iso_desktop="$profile_home/.local/share/applications/YouTube Iso.desktop"
grep -Fxq 'Exec=omarchy-launch-webapp "https://youtube.com/" --profile="youtube-iso" --browser="brave-origin"' "$yt_iso_desktop" ||
  fail "isolated app pins the allocating browser" "$(cat "$yt_iso_desktop")"
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-remove "YouTube Iso"
run_profile_cmd omarchy-webapp-install --isolated "YouTube" "https://youtube.com/" webapp >/dev/null
yt_desktop="$profile_home/.local/share/applications/YouTube.desktop"
grep -Fxq 'Exec=omarchy-launch-webapp "https://youtube.com/" --profile="youtube" --browser="brave-origin"' "$yt_desktop" ||
  fail "isolated YouTube pins brave-origin even when chrome already has a youtube profile" "$(cat "$yt_desktop")"
run_profile_cmd omarchy-default-webapp-browser chrome
LAUNCH_LOG="$launch_log" run_profile_cmd omarchy-launch-webapp "https://youtube.com/" --profile="youtube" --browser="brave-origin"
[[ $(<"$launch_log") == "LAUNCH|brave-origin|--user-data-dir=$expected_data|--profile-directory=youtube|--app=https://youtube.com/" ]] ||
  fail "pinned isolated YouTube stays in brave-origin after switching default to chrome" "$(<"$launch_log")"
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-remove "YouTube"
[[ ! -d $expected_data/youtube && -d $chrome_data/youtube ]] ||
  fail "removing pinned isolated YouTube cleans brave-origin/youtube and preserves chrome/youtube"
run_profile_cmd omarchy-default-webapp-browser brave-origin
pass "isolated launchers stay pinned to their allocating browser across default switches"

# Removing an isolated app launcher must preserve profile data while a browser
# still holds open files in that profile (both single and bulk removal), and
# notify the user consistently across terminal and desktop menu invocations.
cli_catalog="$ROOT/default/i18n/en/cli.json"
require_command jq
run_profile_cmd omarchy-webapp-install --isolated "Live App" "https://live.example.com/" webapp >/dev/null
sleep 30 <"$expected_data/live-app/.omarchy-profile" >/dev/null 2>&1 &
live_fd_holder=$!
bg_pids+=("$live_fd_holder")
wait_fd_open "$live_fd_holder" "$(realpath -m "$expected_data/live-app/.omarchy-profile")"
ln -s "${test_host}-${live_fd_holder}" "$expected_data/SingletonLock"
live_notify_log="$tmpdir/live-notify.log"
: >"$live_notify_log"
NOTIFY_LOG="$live_notify_log" HYPRLAND_INSTANCE_SIGNATURE="" run_profile_cmd omarchy-webapp-remove "Live App" 2>"$tmpdir/live-rm.err"
[[ ! -e "$profile_home/.local/share/applications/Live App.desktop" ]] || fail "single remove deletes the launcher even when the profile is open"
[[ -d $expected_data/live-app ]] || fail "single remove preserves an isolated profile while it is in use"
grep -Fq 'omarchy webapp profile --browser=brave-origin remove live-app' "$tmpdir/live-rm.err" ||
  fail "single remove warns with the exact remove command" "$(cat "$tmpdir/live-rm.err")"
kept_template=$(jq -r '."webapp.removedProfileInUse"' "$cli_catalog")
expected_kept=${kept_template//%1/Live App}
expected_kept=${expected_kept//%2/live-app}
grep -Fq "$expected_kept" "$live_notify_log" ||
  fail "single remove sends a notification noting the active profile was kept" "$(cat "$live_notify_log")"
kill "$live_fd_holder" 2>/dev/null || true
wait "$live_fd_holder" 2>/dev/null || true
rm -f "$expected_data/SingletonLock"
OMARCHY_REMOVE_NOTIFY=false HYPRLAND_INSTANCE_SIGNATURE="" run_profile_cmd omarchy-webapp-profile remove --browser=brave-origin live-app
pass "single removal preserves active isolated profile data"

# Hardening regressions: traversal, Exec tokenization, browser scoping,
# non-canonical --desktop pinning, window class IPv6/query URLs, launch guards,
# ownership mismatch, symlink removal, and wrapper sync-wmclasses.
if run_profile_cmd omarchy-webapp-install --browser="../../tmp/evil.desktop" "Evil" "https://example.com/" webapp >/dev/null 2>&1; then
  fail "browser override rejects path traversal in .desktop filename"
fi
if run_profile_cmd omarchy-cmd-webapp-browser "../../tmp/evil.desktop" >/dev/null 2>&1; then
  fail "omarchy-cmd-webapp-browser rejects path traversal in .desktop filename"
fi
if run_profile_cmd omarchy-webapp-install --browser="nonexistent.desktop" "Missing" "https://example.com/" webapp >/dev/null 2>&1; then
  fail "webapp install rejects an unavailable .desktop browser override"
fi

cat >"$tmpdir/tok.desktop" <<'EOF'
[Desktop Entry]
Exec=omarchy-launch-webapp "https://example.com/search?q=a --profile=fake" "--profile=old" --profile new -- --profile=after
EOF
source "$ROOT/install/helpers/webapp-profile.sh"
[[ $(webapp_profile_extract_flag "$tmpdir/tok.desktop" "--profile") == "new" ]] ||
  fail "Exec tokenizer ignores query strings and --, supports quoted flags, and uses last-wins"
if webapp_profile_exec_has_flag 'omarchy-launch-webapp "https://example.com/?--profile=1" --custom-profile=x' --profile; then
  fail "exec_has_flag ignores query strings and similarly named flags"
fi

# Non-canonical browser entry (vivaldi) resolves via --desktop and pins it.
printf '#!/bin/bash\nexit 0\n' >"$profile_stubs/vivaldi-stable"
chmod +x "$profile_stubs/vivaldi-stable"
cat >"$xdg_data/applications/vivaldi-stable.desktop" <<'EOF'
[Desktop Entry]
Name=Vivaldi
Exec="vivaldi-stable" %U
Type=Application
EOF
[[ $(run_profile_cmd omarchy-cmd-webapp-browser --desktop vivaldi-stable.desktop) == "vivaldi-stable.desktop" ]] ||
  fail "omarchy-cmd-webapp-browser --desktop returns the resolved desktop entry"
[[ $(run_profile_cmd omarchy-cmd-webapp-browser vivaldi-stable.desktop) == "vivaldi-stable" ]] ||
  fail "omarchy-cmd-webapp-browser strips quotes from Exec="
cat >"$xdg_data/applications/opera-missing.desktop" <<'EOF'
[Desktop Entry]
Name=Opera Missing
Exec=nonexistent-browser-xyz %U
Type=Application
EOF
if run_profile_cmd omarchy-cmd-webapp-browser opera-missing.desktop >/dev/null 2>&1; then
  fail "omarchy-cmd-webapp-browser skips allowlisted desktop entries whose binary is missing"
fi
run_profile_cmd omarchy-default-webapp-browser default >/dev/null
[[ $(TEST_DEFAULT_BROWSER=opera-missing.desktop run_profile_cmd omarchy-cmd-webapp-browser) == "google-chrome-stable" ]] ||
  fail "omarchy-cmd-webapp-browser falls back when default browser entry points to a missing binary"
rm -f "$xdg_data/applications/opera-missing.desktop"
TEST_DEFAULT_BROWSER=vivaldi-stable.desktop run_profile_cmd omarchy-default-webapp-browser default
TEST_DEFAULT_BROWSER=vivaldi-stable.desktop run_profile_cmd omarchy-webapp-install --isolated "Vivaldi App" "https://viv.example.com/" webapp >/dev/null
grep -Fxq 'Exec=omarchy-launch-webapp "https://viv.example.com/" --profile="vivaldi-app" --browser="vivaldi-stable.desktop"' \
  "$profile_home/.local/share/applications/Vivaldi App.desktop" ||
  fail "isolated install pins .desktop filename for non-canonical browsers" "$(cat "$profile_home/.local/share/applications/Vivaldi App.desktop")"
OMARCHY_REMOVE_NOTIFY=false TEST_DEFAULT_BROWSER=vivaldi-stable.desktop run_profile_cmd omarchy-webapp-remove "Vivaldi App"
run_profile_cmd omarchy-default-webapp-browser brave-origin

# Window class handles IPv6 literals and schemeless URLs containing ://.
[[ $(run_profile_cmd omarchy-webapp-window-class "https://[::1]:8080/app" work) == "chrome-[::1]__app-work" ]] ||
  fail "window class preserves IPv6 literal host"
[[ $(run_profile_cmd omarchy-webapp-window-class "example.com/?next=https://other.com" work) == "chrome-example.com__-work" ]] ||
  fail "window class strips scheme only from the start of URL"

# Launch guards reject empty URLs and bare --user-data-dir swallowing the URL.
if LAUNCH_LOG="$launch_log" run_profile_cmd omarchy-launch-webapp --profile=work >/dev/null 2>&1; then
  fail "omarchy-launch-webapp rejects empty URL"
fi
if LAUNCH_LOG="$launch_log" run_profile_cmd omarchy-launch-webapp --user-data-dir "https://example.com/" >/dev/null 2>&1; then
  fail "omarchy-launch-webapp refuses bare --user-data-dir swallowing a URL"
fi

# Ownership mismatch and symlinked launcher never delete another app's profile.
# Newlines in app names are escaped in .omarchy-profile so they cannot spoof browser=.
nl_name=$'Spoof\nbrowser=chrome'
run_profile_cmd omarchy-webapp-install --isolated "$nl_name" "https://nl.example.com/" webapp >/dev/null
nl_profile_dir="$expected_data/spoof-browser-chrome"
[[ $(webapp_profile_field "$nl_profile_dir" "browser") == "brave-origin" ]] ||
  fail "newline in app name cannot spoof browser= in .omarchy-profile" "$(cat "$nl_profile_dir/.omarchy-profile")"
webapp_profile_matches_owner "$nl_profile_dir" "$nl_name" "brave-origin" ||
  fail "escaped newline owner= matches original app name"
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-remove "$nl_name"
[[ ! -d $nl_profile_dir ]] || fail "removing isolated app with newline in name cleans up its profile"

mkdir -p "$expected_data/other-owned"
printf 'owner=Other App\nbrowser=brave-origin\n' >"$expected_data/other-owned/.omarchy-profile"
cat >"$profile_home/.local/share/applications/Wrong Owner.desktop" <<'EOF'
[Desktop Entry]
Name=Wrong Owner
Exec=omarchy-launch-webapp "https://example.com/" --profile="other-owned" --browser="brave-origin"
Type=Application
EOF
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-remove "Wrong Owner"
[[ -d $expected_data/other-owned ]] || fail "remove never deletes a profile owned by a different app"

mkdir -p "$expected_data/sym-owned"
printf 'owner=Sym App\nbrowser=brave-origin\n' >"$expected_data/sym-owned/.omarchy-profile"
cat >"$profile_home/.local/share/applications/Sym Target.desktop" <<'EOF'
[Desktop Entry]
Name=Sym Target
Exec=omarchy-launch-webapp "https://example.com/" --profile="sym-owned" --browser="brave-origin"
Type=Application
EOF
ln -s "$profile_home/.local/share/applications/Sym Target.desktop" "$profile_home/.local/share/applications/Sym App.desktop"
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-remove "Sym App"
[[ ! -L "$profile_home/.local/share/applications/Sym App.desktop" && -f "$profile_home/.local/share/applications/Sym Target.desktop" ]] ||
  fail "removing symlinked launcher removes the symlink and keeps its target"
[[ -d $expected_data/sym-owned ]] || fail "removing symlinked launcher preserves the target's owned profile"
rm -f "$profile_home/.local/share/applications/Sym Target.desktop"
rm -rf "$expected_data/sym-owned" "$expected_data/other-owned"

# Browser-scoped profile removal & trailing flags work without deleting the wrong browser.
mkdir -p "$xdg_data/omarchy/webapps/chromium/scoped" "$expected_data/scoped"
: >"$xdg_data/omarchy/webapps/chromium/scoped/.omarchy-profile"
: >"$expected_data/scoped/.omarchy-profile"
run_profile_cmd omarchy-webapp-install --profile=scoped --browser=chromium "Scoped Mail" "https://mail.example.com/" webapp >/dev/null
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-profile remove scoped --browser=brave-origin
[[ ! -d $expected_data/scoped && -d $xdg_data/omarchy/webapps/chromium/scoped ]] ||
  fail "browser-scoped remove deletes only the targeted browser's profile even with trailing --browser"
if OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-profile remove scoped --browser=chromium >/dev/null 2>&1; then
  fail "browser-scoped remove still blocks when that browser has a referencing launcher"
fi
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-profile remove scoped --force --browser=chromium
[[ ! -d $xdg_data/omarchy/webapps/chromium/scoped ]] ||
  fail "trailing --force and --browser work together"
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-remove "Scoped Mail"

# sync-wmclasses updates Game Vibes wrapper launcher alongside unpinned webapps.
cat >"$profile_home/.local/share/applications/Game Vibes.desktop" <<'EOF'
[Desktop Entry]
Name=Game Vibes
Exec=omarchy-games-vibes-launch
StartupWMClass=chrome-127.0.0.1__game-vibes-Default
Type=Application
EOF
run_profile_cmd omarchy-webapp-profile default work >/dev/null
grep -Fxq 'StartupWMClass=chrome-127.0.0.1__game-vibes-work' "$profile_home/.local/share/applications/Game Vibes.desktop" ||
  fail "default profile change syncs Game Vibes wrapper StartupWMClass"
run_profile_cmd omarchy-webapp-profile default none >/dev/null
grep -Fxq 'StartupWMClass=chrome-127.0.0.1__game-vibes-Default' "$profile_home/.local/share/applications/Game Vibes.desktop" ||
  fail "clearing default profile restores Game Vibes wrapper StartupWMClass"
rm -f "$profile_home/.local/share/applications/Game Vibes.desktop"
pass "security, tokenization, browser-scoping, launch-guard, and wrapper sync regressions pass"

# Manual profile creation creates a shared profile without owner metadata,
# rejects unsafe names, and preserves existing profiles.
run_profile_cmd omarchy-default-webapp-browser brave-origin
notify_log="$tmpdir/notify.log"
: >"$notify_log"
NOTIFY_LOG="$notify_log" run_profile_cmd omarchy-webapp-profile create "Team Work" >/dev/null
[[ -f $expected_data/team-work/.omarchy-profile ]] ||
  fail "profile create initializes the profile marker"
[[ ! -s $expected_data/team-work/.omarchy-profile ]] ||
  fail "manually created profile does not record an app owner"
grep -Fq "$(jq -r '."webapp.profileCreated"' "$cli_catalog")" "$notify_log" ||
  fail "profile create sends a created notification" "$(cat "$notify_log")"
if run_profile_cmd omarchy-webapp-profile create "../escape" >/dev/null 2>&1; then
  fail "profile create rejects unsafe profile names"
fi

: >"$notify_log"
printf 'existing\n' >"$expected_data/team-work/.omarchy-profile"
NOTIFY_LOG="$notify_log" run_profile_cmd omarchy-webapp-profile create team-work >/dev/null
[[ $(<"$expected_data/team-work/.omarchy-profile") == "existing" ]] ||
  fail "profile create does not overwrite an existing profile marker"
grep -Fq "$(jq -r '."webapp.profileExists"' "$cli_catalog")" "$notify_log" ||
  fail "profile create notifies when a profile already exists" "$(cat "$notify_log")"

# Removing a blocked profile notifies the user so menu invocations surface errors.
run_profile_cmd omarchy-webapp-profile default team-work >/dev/null
: >"$notify_log"
if NOTIFY_LOG="$notify_log" run_profile_cmd omarchy-webapp-profile remove team-work >/dev/null 2>&1; then
  fail "profile remove refuses to remove the active default profile"
fi
grep -Fq "$(jq -r '."webapp.profileRemoveFailed"' "$cli_catalog")" "$notify_log" ||
  fail "blocked profile remove sends a critical notification" "$(cat "$notify_log")"
run_profile_cmd omarchy-webapp-profile default none >/dev/null
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-profile remove team-work

# Interactive profile picker lists the active default only once and falls back
# to it when skipped, and respects --browser when listing profiles.
mkdir -p "$expected_data/default" "$expected_data/extra"
: >"$expected_data/default/.omarchy-profile"
: >"$expected_data/extra/.omarchy-profile"
mkdir -p "$chrome_data/chrome-only"
: >"$chrome_data/chrome-only/.omarchy-profile"
run_profile_cmd omarchy-webapp-profile default default >/dev/null
cat >"$profile_stubs/gum" <<'GUM'
#!/bin/bash
if [[ $1 == "choose" ]]; then
  printf '%s\n' "$@" >"${GUM_CHOOSE_LOG:?}"
  exit 1
fi
count=$(cat "$GUM_COUNT" 2>/dev/null || echo 0)
count=$((count + 1))
printf '%s\n' "$count" >"$GUM_COUNT"
sed -n "${count}p" "$GUM_ANSWERS"
GUM
chmod +x "$profile_stubs/gum"
cat >"$profile_stubs/curl" <<'CURL'
#!/bin/bash
exit 1
CURL
chmod +x "$profile_stubs/curl"

profile_prompt_template=$(jq -r '."webapp.profilePrompt"' "$cli_catalog")
expected_profile_prompt=${profile_prompt_template//%1/default}

printf 'Skipped App\nhttps://skip.example.com\nskipped-icon\n' >"$tmpdir/skip-answers"
: >"$tmpdir/skip-count"
: >"$tmpdir/choose-log"
GUM_ANSWERS="$tmpdir/skip-answers" GUM_COUNT="$tmpdir/skip-count" GUM_CHOOSE_LOG="$tmpdir/choose-log" \
  run_profile_cmd omarchy-webapp-install >/dev/null
grep -Fq "$expected_profile_prompt" "$tmpdir/choose-log" ||
  fail "interactive profile picker advertises the fallback default" "$(cat "$tmpdir/choose-log")"
(( $(grep -cxF 'default' "$tmpdir/choose-log") == 1 )) ||
  fail "interactive profile picker lists default only once" "$(cat "$tmpdir/choose-log")"
grep -Fxq 'extra' "$tmpdir/choose-log" ||
  fail "interactive profile picker lists other webapp profiles" "$(cat "$tmpdir/choose-log")"
grep -Fxq 'StartupWMClass=chrome-skip.example.com__-default' "$profile_home/.local/share/applications/Skipped App.desktop" ||
  fail "skipping the profile picker falls back to the configured default profile" "$(cat "$profile_home/.local/share/applications/Skipped App.desktop")"
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-remove "Skipped App"

# With Chrome as the default, interactive install with --browser=brave-origin
# lists Brave Origin's profiles instead of Chrome's.
run_profile_cmd omarchy-default-webapp-browser chrome
printf 'Brave Pick App\nhttps://brave.example.com\nbrave-icon\n' >"$tmpdir/brave-answers"
: >"$tmpdir/brave-count"
: >"$tmpdir/brave-choose-log"
GUM_ANSWERS="$tmpdir/brave-answers" GUM_COUNT="$tmpdir/brave-count" GUM_CHOOSE_LOG="$tmpdir/brave-choose-log" \
  run_profile_cmd omarchy-webapp-install --browser=brave-origin >/dev/null
grep -Fxq 'extra' "$tmpdir/brave-choose-log" ||
  fail "interactive install with --browser=brave-origin lists Brave Origin profiles" "$(cat "$tmpdir/brave-choose-log")"
if grep -Fxq 'chrome-only' "$tmpdir/brave-choose-log"; then
  fail "interactive install with --browser=brave-origin must not list Chrome profiles" "$(cat "$tmpdir/brave-choose-log")"
fi
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-remove "Brave Pick App"
# With no configured default profile, interactive install shows "Browser default"
# and still lists an existing managed "default" profile.
run_profile_cmd omarchy-default-webapp-browser brave-origin
run_profile_cmd omarchy-webapp-profile default none >/dev/null
browser_default_label=$(jq -r '."webapp.profileBrowserDefault"' "$cli_catalog")
printf 'NoDef App\nhttps://nodef.example.com\nnodef-icon\n' >"$tmpdir/nodef-answers"
: >"$tmpdir/nodef-count"
: >"$tmpdir/nodef-choose-log"
GUM_ANSWERS="$tmpdir/nodef-answers" GUM_COUNT="$tmpdir/nodef-count" GUM_CHOOSE_LOG="$tmpdir/nodef-choose-log" \
  run_profile_cmd omarchy-webapp-install >/dev/null
grep -Fxq "$browser_default_label" "$tmpdir/nodef-choose-log" ||
  fail "interactive picker shows Browser default when no default profile is configured" "$(cat "$tmpdir/nodef-choose-log")"
grep -Fxq 'default' "$tmpdir/nodef-choose-log" ||
  fail "interactive picker still lists an existing managed default profile" "$(cat "$tmpdir/nodef-choose-log")"
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-remove "NoDef App"

run_profile_cmd omarchy-webapp-profile default none >/dev/null
rm -f "$profile_stubs/gum" "$profile_stubs/curl"
pass "profile create, blocked-remove notifications, and browser-scoped interactive picker work"

# Additional hardening regressions: empty --browser, reserved names,
# IPv6 without port, Hidden=true masking, reinstalling isolated as shared,
# non-webapp Exec flags without basename errors, and sync-wmclasses.
if run_profile_cmd omarchy-webapp-profile --browser= list >/dev/null 2>&1; then
  fail "omarchy-webapp-profile rejects empty --browser="
fi
if run_profile_cmd omarchy-webapp-profile create --dry-run >/dev/null 2>&1; then
  fail "omarchy-webapp-profile create rejects unknown flags"
fi
if run_profile_cmd omarchy-webapp-profile create clear >/dev/null 2>&1; then
  fail "omarchy-webapp-profile create rejects reserved name 'clear'"
fi
if LAUNCH_LOG="$launch_log" run_profile_cmd omarchy-launch-webapp --browser= "https://example.com/" >/dev/null 2>&1; then
  fail "omarchy-launch-webapp rejects empty --browser="
fi
if LAUNCH_LOG="$launch_log" run_profile_cmd omarchy-launch-webapp --profile=work --user-data-dir=/tmp/x "https://example.com/" >/dev/null 2>&1; then
  fail "omarchy-launch-webapp rejects combining --profile and --user-data-dir"
fi
[[ $(run_profile_cmd omarchy-webapp-window-class "https://[::1]/app" work) == "chrome-[::1]__app-work" ]] ||
  fail "window class handles IPv6 literal without explicit port"

# Reinstalling an isolated app with explicit --profile clears owner= metadata.
run_profile_cmd omarchy-webapp-install --isolated "Promote App" "https://promote.example.com/" webapp >/dev/null
[[ $(webapp_profile_field "$expected_data/promote-app" "owner") == "Promote App" ]] ||
  fail "isolated install records owner= metadata"
run_profile_cmd omarchy-webapp-install --profile=promote-app "Promote App" "https://promote.example.com/" webapp >/dev/null
[[ ! -s $expected_data/promote-app/.omarchy-profile ]] ||
  fail "reinstalling with --profile clears isolated owner= metadata"
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-remove "Promote App"
[[ -d $expected_data/promote-app ]] ||
  fail "removing a promoted shared profile launcher preserves profile data"
rm -rf "$expected_data/promote-app"

# Non-webapp .desktop with flags produces zero stderr in webapp_profile_launchers.
cat >"$profile_home/.local/share/applications/Agent.desktop" <<'EOF'
[Desktop Entry]
Name=Agent
Exec=omarchy-agent --pick
Type=Application
EOF
launchers_err=$(webapp_profile_launchers "work" 2>&1 >/dev/null)
[[ -z $launchers_err ]] || fail "webapp_profile_launchers emits no stderr on non-webapp flags" "$launchers_err"
rm -f "$profile_home/.local/share/applications/Agent.desktop"

# Hidden=true in user .desktop masks the system entry.
mkdir -p "$tmpdir/sys-apps/applications"
cat >"$tmpdir/sys-apps/applications/google-chrome.desktop" <<'EOF'
[Desktop Entry]
Name=Chrome
Exec=google-chrome-stable %U
Type=Application
EOF
printf '#!/bin/bash\nexit 0\n' >"$profile_stubs/google-chrome-stable"
chmod +x "$profile_stubs/google-chrome-stable"
[[ $(TEST_XDG_DATA_DIRS="$tmpdir/sys-apps" run_profile_cmd omarchy-cmd-webapp-browser chrome) == "google-chrome-stable" ]] ||
  fail "lower-priority system browser entry is discovered before Hidden=true is added"
cat >"$xdg_data/applications/google-chrome.desktop" <<'EOF'
[Desktop Entry]
Hidden=true
EOF
if TEST_XDG_DATA_DIRS="$tmpdir/sys-apps" run_profile_cmd omarchy-cmd-webapp-browser chrome >/dev/null 2>&1; then
  fail "Hidden=true in user desktop entry masks system browser entry"
fi
rm -f "$xdg_data/applications/google-chrome.desktop" "$profile_stubs/google-chrome-stable"
rm -rf "$tmpdir/sys-apps"

# Implicit-default launcher targeting another browser protects that browser's
# copy of the global default profile from accidental removal without --force.
run_profile_cmd omarchy-default-webapp-browser brave-origin
run_profile_cmd omarchy-webapp-profile default work >/dev/null
mkdir -p "$xdg_data/omarchy/webapps/chromium/work"
: >"$xdg_data/omarchy/webapps/chromium/work/.omarchy-profile"
cat >"$profile_home/.local/share/applications/Chromium Implicit.desktop" <<'EOF'
[Desktop Entry]
Name=Chromium Implicit
Exec=omarchy-launch-webapp "https://implicit.example.com/" --browser=chromium
Type=Application
EOF
[[ $(HOME="$profile_home" XDG_CONFIG_HOME="$xdg_config" XDG_DATA_HOME="$xdg_data" PATH="$profile_stubs:$ROOT/bin:$PATH" webapp_profile_launchers "work" "" "" "chromium") == *"Chromium Implicit"* ]] ||
  fail "webapp_profile_launchers includes implicit-default launcher for target browser"
if OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-profile --browser=chromium remove work >/dev/null 2>&1; then
  fail "cross-browser remove refuses to delete global default profile without --force"
fi
[[ -d $xdg_data/omarchy/webapps/chromium/work ]] ||
  fail "refused cross-browser remove keeps chromium/work directory"
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-profile --browser=chromium remove --force work
[[ ! -d $xdg_data/omarchy/webapps/chromium/work ]] ||
  fail "cross-browser remove --force deletes chromium/work"
[[ $(run_profile_cmd omarchy-webapp-profile default) == "work" ]] ||
  fail "cross-browser remove --force does not clear global default profile"
rm -f "$profile_home/.local/share/applications/Chromium Implicit.desktop"
run_profile_cmd omarchy-webapp-profile default none >/dev/null

# sync-wmclasses updates a fresh -Default launcher when a default profile is active.
run_profile_cmd omarchy-webapp-profile default work >/dev/null
cat >"$profile_home/.local/share/applications/Fresh.desktop" <<'EOF'
[Desktop Entry]
Name=Fresh
Exec=omarchy-launch-webapp "https://fresh.example.com/"
StartupWMClass=chrome-fresh.example.com__-Default
Type=Application
EOF
run_profile_cmd omarchy-webapp-profile sync-wmclasses >/dev/null
grep -Fxq 'StartupWMClass=chrome-fresh.example.com__-work' "$profile_home/.local/share/applications/Fresh.desktop" ||
  fail "sync-wmclasses updates fresh -Default launcher to active default profile"
run_profile_cmd omarchy-webapp-profile default none >/dev/null
rm -f "$profile_home/.local/share/applications/Fresh.desktop"

# firefox.desktop is rejected even when installed.
printf '#!/bin/bash\nexit 0\n' >"$profile_stubs/firefox"
chmod +x "$profile_stubs/firefox"
cat >"$xdg_data/applications/firefox.desktop" <<'EOF'
[Desktop Entry]
Name=Firefox
Exec=firefox %U
Type=Application
EOF
if run_profile_cmd omarchy-cmd-webapp-browser firefox.desktop >/dev/null 2>&1; then
  fail "omarchy-cmd-webapp-browser rejects non-Chromium desktop entry firefox.desktop"
fi
if run_profile_cmd omarchy-webapp-install --browser=firefox.desktop "FF App" "https://ff.example.com/" webapp >/dev/null 2>&1; then
  fail "omarchy-webapp-install rejects non-Chromium desktop entry firefox.desktop"
fi
rm -f "$xdg_data/applications/firefox.desktop" "$profile_stubs/firefox"

# Split --user-data-dir / --profile-directory args normalize to = form for Chromium.
: >"$launch_log"
LAUNCH_LOG="$launch_log" run_profile_cmd omarchy-launch-webapp "https://example.com/" --user-data-dir /tmp/work --profile-directory work
[[ $(<"$launch_log") == "LAUNCH|brave-origin|--app=https://example.com/|--user-data-dir=/tmp/work|--profile-directory=work" ]] ||
  fail "split --user-data-dir and --profile-directory normalize to = form" "$(<"$launch_log")"

# Non-ASCII app name preserves its UTF-8 icon name.
touch "$tmpdir/map.png"
run_profile_cmd omarchy-webapp-install "地图" "https://map.example.com/" "$tmpdir/map.png" >/dev/null
[[ -f "$profile_home/.local/share/icons/hicolor/256x256/apps/地图.png" ]] ||
  fail "non-ASCII app name preserves UTF-8 icon filename"
grep -Fxq 'Icon=地图' "$profile_home/.local/share/applications/地图.desktop" ||
  fail "non-ASCII app name preserves UTF-8 Icon= entry" "$(cat "$profile_home/.local/share/applications/地图.desktop")"
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-remove "地图"

# Launchers in XDG_DATA_DIRS protect referenced profiles from non-forced removal.
mkdir -p "$tmpdir/sys-xdg/applications" "$expected_data/sys-shared"
: >"$expected_data/sys-shared/.omarchy-profile"
cat >"$tmpdir/sys-xdg/applications/Sys WebApp.desktop" <<'EOF'
[Desktop Entry]
Name=Sys WebApp
Exec=omarchy-launch-webapp "https://sys.example.com/" --profile="sys-shared"
Type=Application
EOF
if OMARCHY_REMOVE_NOTIFY=false TEST_XDG_DATA_DIRS="$tmpdir/sys-xdg:$xdg_data" run_profile_cmd omarchy-webapp-profile remove sys-shared >/dev/null 2>&1; then
  fail "profile remove refuses when a launcher in XDG_DATA_DIRS still references the profile"
fi
[[ -d $expected_data/sys-shared ]] ||
  fail "profile referenced in XDG_DATA_DIRS stays intact after refused removal"
rm -rf "$tmpdir/sys-xdg"
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-profile remove sys-shared
[[ ! -d $expected_data/sys-shared ]] ||
  fail "profile can be removed once the XDG_DATA_DIRS launcher is gone"

# Interactive profile picker lists shared profiles but excludes isolated app-owned profiles.
run_profile_cmd omarchy-webapp-install --isolated "Solo Picker" "https://solo.example.com/" webapp >/dev/null
mkdir -p "$expected_data/reusable"
: >"$expected_data/reusable/.omarchy-profile"
cat >"$profile_stubs/gum" <<'GUM'
#!/bin/bash
if [[ $1 == "choose" ]]; then
  printf '%s\n' "$@" >"${GUM_CHOOSE_LOG:?}"
  exit 1
fi
count=$(cat "$GUM_COUNT" 2>/dev/null || echo 0)
count=$((count + 1))
printf '%s\n' "$count" >"$GUM_COUNT"
sed -n "${count}p" "$GUM_ANSWERS"
GUM
chmod +x "$profile_stubs/gum"
printf 'Picker Check\nhttps://picker.example.com\npicker-icon\n' >"$tmpdir/picker-answers"
: >"$tmpdir/picker-count"
: >"$tmpdir/picker-choose"
GUM_ANSWERS="$tmpdir/picker-answers" GUM_COUNT="$tmpdir/picker-count" GUM_CHOOSE_LOG="$tmpdir/picker-choose" \
  run_profile_cmd omarchy-webapp-install >/dev/null
grep -Fxq 'reusable' "$tmpdir/picker-choose" ||
  fail "interactive profile picker includes shared profiles" "$(cat "$tmpdir/picker-choose")"
if grep -Fxq 'solo-picker' "$tmpdir/picker-choose"; then
  fail "interactive profile picker excludes isolated app-owned profiles" "$(cat "$tmpdir/picker-choose")"
fi
rm -f "$profile_stubs/gum"
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-remove "Picker Check"
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-remove "Solo Picker"
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-profile remove reusable
pass "additional hardening regressions pass"
