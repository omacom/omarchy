#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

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
    XDG_DATA_DIRS="$xdg_data" \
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
grep -Fxq 'Exec=omarchy-launch-webapp "https://mail.google.com/" --profile="gmail-personal"' "$personal_desktop" ||
  fail "webapp install --isolated creates a per-app profile" "$(cat "$personal_desktop")"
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
grep -Fxq 'Exec=omarchy-launch-webapp "https://app.example.com/" --profile="work-2"' "$work_iso_desktop" ||
  fail "isolated app colliding with existing shared profile allocates a distinct slug" "$(cat "$work_iso_desktop")"
grep -Fxq 'owner=Work' "$expected_data/work-2/.omarchy-profile" ||
  fail "allocated isolated profile records its app owner"
grep -Fxq 'browser=brave-origin' "$expected_data/work-2/.omarchy-profile" ||
  fail "allocated isolated profile records its browser key"

OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-profile remove work
run_profile_cmd omarchy-webapp-install --isolated "Work" "https://app.example.com/" webapp >/dev/null
grep -Fxq 'Exec=omarchy-launch-webapp "https://app.example.com/" --profile="work-2"' "$work_iso_desktop" ||
  fail "reinstalling an isolated app reuses its existing owned profile" "$(cat "$work_iso_desktop")"
[[ ! -d $expected_data/work ]] ||
  fail "reinstalling an isolated app does not create a fresh competing profile"
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-remove "Work"
[[ ! -d $expected_data/work-2 ]] || fail "removing isolated Work cleans up work-2"

mkdir -p "$expected_data/work"
: >"$expected_data/work/.omarchy-profile"

run_profile_cmd omarchy-webapp-install --isolated "My Mail" "https://mail.google.com/" webapp >/dev/null
run_profile_cmd omarchy-webapp-install --isolated "My+Mail" "https://mail.google.com/" webapp >/dev/null
grep -Fxq 'Exec=omarchy-launch-webapp "https://mail.google.com/" --profile="my-mail"' "$profile_home/.local/share/applications/My Mail.desktop" ||
  fail "first isolated app takes base slug"
grep -Fxq 'Exec=omarchy-launch-webapp "https://mail.google.com/" --profile="my-mail-2"' "$profile_home/.local/share/applications/My+Mail.desktop" ||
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
sleep 30 <"$expected_data/live-work/.omarchy-profile" &
fd_holder=$!
ln -s "testhost-$fd_holder" "$expected_data/SingletonLock"

if HYPRLAND_INSTANCE_SIGNATURE="" run_profile_cmd omarchy-webapp-profile remove live-work >/dev/null 2>&1; then
  kill "$fd_holder" 2>/dev/null || true
  fail "a browser process with open files in a profile blocks removing that profile"
fi
OMARCHY_REMOVE_NOTIFY=false HYPRLAND_INSTANCE_SIGNATURE="" run_profile_cmd omarchy-webapp-profile remove foo-live-work
[[ ! -d $expected_data/foo-live-work ]] || {
  kill "$fd_holder" 2>/dev/null || true
  fail "open files in live-work must not block removing unused foo-live-work"
}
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
[[ ! -d $expected_data/notes-solo ]] || fail "remove-all cleans up unreferenced isolated profiles"
[[ -d $expected_data/notes-referenced ]] || fail "remove-all preserves isolated profile referenced by a single-quoted launcher"
rm -f "$xdg_data/applications/Notes Extra.desktop"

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
TEST_PKG_DROP_RC=1 run_profile_cmd omarchy-remove-browser brave-origin >/dev/null || true
[[ $(run_profile_cmd omarchy-default-webapp-browser) == "brave-origin" ]] ||
  fail "a failed or cancelled browser removal keeps the saved webapp browser"
run_profile_cmd omarchy-remove-browser chromium >/dev/null
[[ $(run_profile_cmd omarchy-default-webapp-browser) == "brave-origin" ]] ||
  fail "removing an unrelated browser keeps the configured webapp browser"
run_profile_cmd omarchy-remove-browser brave-origin >/dev/null
[[ $(run_profile_cmd omarchy-default-webapp-browser) == "default" ]] ||
  fail "successful removal of the configured webapp browser resets defaults/webapp-browser"
pass "omarchy-remove-browser clears defaults/webapp-browser only after removal succeeds"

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
grep -Fq 'Web app profile created' "$notify_log" ||
  fail "profile create sends a created notification" "$(cat "$notify_log")"
if run_profile_cmd omarchy-webapp-profile create "../escape" >/dev/null 2>&1; then
  fail "profile create rejects unsafe profile names"
fi

: >"$notify_log"
printf 'existing\n' >"$expected_data/team-work/.omarchy-profile"
NOTIFY_LOG="$notify_log" run_profile_cmd omarchy-webapp-profile create team-work >/dev/null
[[ $(<"$expected_data/team-work/.omarchy-profile") == "existing" ]] ||
  fail "profile create does not overwrite an existing profile marker"
grep -Fq 'Web app profile already exists' "$notify_log" ||
  fail "profile create notifies when a profile already exists" "$(cat "$notify_log")"

# Removing a blocked profile notifies the user so menu invocations surface errors.
run_profile_cmd omarchy-webapp-profile default team-work >/dev/null
: >"$notify_log"
if NOTIFY_LOG="$notify_log" run_profile_cmd omarchy-webapp-profile remove team-work >/dev/null 2>&1; then
  fail "profile remove refuses to remove the active default profile"
fi
grep -Fq 'Cannot remove web app profile' "$notify_log" ||
  fail "blocked profile remove sends a critical notification" "$(cat "$notify_log")"
run_profile_cmd omarchy-webapp-profile default none >/dev/null
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-profile remove team-work

# Interactive profile picker lists the active default only once and falls back
# to it when skipped.
mkdir -p "$expected_data/default" "$expected_data/extra"
: >"$expected_data/default/.omarchy-profile"
: >"$expected_data/extra/.omarchy-profile"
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

printf 'Skipped App\nhttps://skip.example.com\nskipped-icon\n' >"$tmpdir/skip-answers"
: >"$tmpdir/skip-count"
: >"$tmpdir/choose-log"
GUM_ANSWERS="$tmpdir/skip-answers" GUM_COUNT="$tmpdir/skip-count" GUM_CHOOSE_LOG="$tmpdir/choose-log" \
  run_profile_cmd omarchy-webapp-install >/dev/null
grep -Fq 'Profile (skip for default)' "$tmpdir/choose-log" ||
  fail "interactive profile picker advertises the fallback default" "$(cat "$tmpdir/choose-log")"
[[ $(grep -cxF 'default' "$tmpdir/choose-log") -eq 1 ]] ||
  fail "interactive profile picker lists default only once" "$(cat "$tmpdir/choose-log")"
grep -Fxq 'extra' "$tmpdir/choose-log" ||
  fail "interactive profile picker lists other webapp profiles" "$(cat "$tmpdir/choose-log")"
grep -Fxq 'StartupWMClass=chrome-skip.example.com__-default' "$profile_home/.local/share/applications/Skipped App.desktop" ||
  fail "skipping the profile picker falls back to the configured default profile" "$(cat "$profile_home/.local/share/applications/Skipped App.desktop")"
OMARCHY_REMOVE_NOTIFY=false run_profile_cmd omarchy-webapp-remove "Skipped App"
run_profile_cmd omarchy-webapp-profile default none >/dev/null
rm -f "$profile_stubs/gum"
pass "profile create, blocked-remove notifications, and deduplicated interactive picker work"
