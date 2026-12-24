#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
test_home="$test_tmp/home"
mkdir -p "$mock_bin" "$test_home"

for command in omarchy-pkg-add omarchy-pkg-aur-add; do
  cat >"$mock_bin/$command" <<'SH'
#!/bin/bash
printf 'pkg:%s\n' "$*" >>"$OMARCHY_TEST_LOG"
exit "${OMARCHY_TEST_PKG_STATUS:-0}"
SH
done

cat >"$mock_bin/omarchy-font-set" <<'SH'
#!/bin/bash
printf 'font:%s\n' "$*" >>"$OMARCHY_TEST_LOG"
SH

for command in omarchy-install-emacs omazed omarchy-theme-set-vscode omarchy-theme-refresh omarchy-install-gaming-gpu-lib32 omarchy-lifecycle-dispatch; do
  cat >"$mock_bin/$command" <<'SH'
#!/bin/bash
exit 0
SH
done

cat >"$mock_bin/setsid" <<'SH'
#!/bin/bash
printf 'launch:%s\n' "$*" >>"$OMARCHY_TEST_LOG"
SH

cat >"$mock_bin/omarchy-launch-floating-terminal-with-presentation" <<'SH'
#!/bin/bash
printf '%s\n' "$1" >"$OMARCHY_TEST_PRESENTATION"
SH

# The curated installer is omarchy-pkg-add here: what it installs is what is checked.
ln -s omarchy-pkg-add "$mock_bin/omarchy-pkg-add-curated"
chmod +x "$mock_bin"/*

export HOME="$test_home"
export OMARCHY_TEST_LOG="$test_tmp/launch.log"
export OMARCHY_TEST_PRESENTATION="$test_tmp/presentation"
export PATH="$mock_bin:$ROOT/bin:$PATH"

wait_for_launch() {
  local expected="$1"

  for ((attempt = 0; attempt < 100; attempt++)); do
    grep -Fxq "$expected" "$OMARCHY_TEST_LOG" && return 0
    sleep 0.01
  done

  return 1
}

assert_detached_installer_launch() {
  local script="$1"
  local desktop_id="$2"

  : >"$OMARCHY_TEST_LOG"
  bash "$ROOT/bin/$script"

  wait_for_launch "launch:omarchy-launch-app -- gtk-launch $desktop_id" ||
    fail "$script launches its desktop entry through setsid and gtk-launch in a managed scope"
  pass "$script detaches its scoped desktop-entry launch"
}

assert_detached_installer_launch omarchy-install-editor-emacs emacsclient
assert_detached_installer_launch omarchy-install-editor-vscode code
vscode_settings="$HOME/.config/Code/User/settings.json"
vscode_argv="$HOME/.vscode/argv.json"
jq -e '."update.mode" == "none"' "$vscode_settings" >/dev/null &&
  sed '/^\/\//d' "$vscode_argv" | jq -e '."password-store" == "gnome-libsecret"' >/dev/null ||
  fail "a fresh VS Code install sets both defaults"
pass "a fresh VS Code install sets both defaults"
assert_detached_installer_launch omarchy-install-editor-zed dev.zed.Zed
assert_detached_installer_launch omarchy-install-gaming-epic epic-games-launcher
assert_detached_installer_launch omarchy-install-gaming-heroic heroic
assert_detached_installer_launch omarchy-install-gaming-steam steam

for script in omarchy-install-editor-emacs omarchy-install-editor-helix omarchy-install-editor-vscode omarchy-install-editor-zed; do
  if OMARCHY_TEST_PKG_STATUS=1 bash "$ROOT/bin/$script" >/dev/null 2>&1; then
    fail "$script exits non-zero when its package install fails"
  fi
done
pass "editor installers exit non-zero when their package install fails"

# A reinstall, or dotfiles restored before it, finds VS Code's settings already
# there: Omarchy's defaults join them, and a key the user set stays as set.
cat >"$vscode_settings" <<'EOF'
/* local settings */ {
  // mine
  "editor.fontSize"
    : 16
}
EOF
printf '// my args\n{\n  "enable-crash-reporter": false\n}\n' >"$vscode_argv"
bash "$ROOT/bin/omarchy-install-editor-vscode" >/dev/null
grep -Fxq '/* local settings */ {' "$vscode_settings" &&
  grep -Fq '// mine' "$vscode_settings" &&
  sed '1s#^/\* local settings \*/ ##; /^ *\/\//d' "$vscode_settings" |
    jq -e '."update.mode" == "none" and ."editor.fontSize" == 16' >/dev/null ||
  fail "VS Code installer adds its update default to existing settings" "$(<"$vscode_settings")"
grep -Fxq '// my args' "$vscode_argv" &&
  sed '/^\/\//d' "$vscode_argv" |
    jq -e '."password-store" == "gnome-libsecret" and ."enable-crash-reporter" == false' >/dev/null ||
  fail "VS Code installer adds the password store to existing argv.json" "$(<"$vscode_argv")"

cp "$vscode_argv" "$test_tmp/vscode-argv-after-install.json"
bash "$ROOT/bin/omarchy-install-editor-vscode" >/dev/null
cmp -s "$vscode_argv" "$test_tmp/vscode-argv-after-install.json" ||
  fail "a second VS Code install leaves argv.json unchanged"

printf '{\n  "password-store": "basic",\n  "enable-crash-reporter": false\n}\n' >"$vscode_argv"
bash "$ROOT/bin/omarchy-install-editor-vscode" >/dev/null
jq -e '."password-store" == "basic" and ."enable-crash-reporter" == false' "$vscode_argv" >/dev/null ||
  fail "VS Code installer leaves an argv.json key the user set" "$(<"$vscode_argv")"
pass "VS Code installer keeps the settings it finds"

bash "$ROOT/bin/omarchy-install-and-launch" "Example App" "alpha beta" "Disk Usage"
presentation_command=$(<"$OMARCHY_TEST_PRESENTATION")

[[ $presentation_command == *'echo Installing\ Example\ App...;'* ]] ||
  fail "generic installer shell-quotes the display name" "$presentation_command"
[[ $presentation_command == *'omarchy-pkg-add-curated alpha beta && (setsid omarchy-launch-app -- gtk-launch Disk\ Usage >/dev/null 2>&1 &)'* ]] ||
  fail "generic installer waits for packages and detaches only the scoped launch" "$presentation_command"
pass "generic installer waits for packages and detaches only the scoped launch"

: >"$OMARCHY_TEST_LOG"
bash -c "$presentation_command"
grep -Fxq 'pkg:alpha beta' "$OMARCHY_TEST_LOG" ||
  fail "generic installer passes every package to the package helper"
wait_for_launch 'launch:omarchy-launch-app -- gtk-launch Disk Usage' ||
  fail "generic installer preserves a desktop ID containing spaces"
pass "generic installer preserves a desktop ID containing spaces"

: >"$OMARCHY_TEST_LOG"
if OMARCHY_TEST_PKG_STATUS=1 bash -c "$presentation_command"; then
  fail "generic installer propagates package installation failure"
fi
if grep -q '^launch:' "$OMARCHY_TEST_LOG"; then
  fail "generic installer does not launch after package installation failure"
fi
pass "generic installer does not launch after package installation failure"

run_presentation() {
  bash -c "sleep() { :; }; $(<"$OMARCHY_TEST_PRESENTATION")"
}

bash "$ROOT/bin/omarchy-install-app" "LM Studio" "lmstudio-bin"
presentation_command=$(<"$OMARCHY_TEST_PRESENTATION")
[[ $presentation_command == *'echo Installing\ LM\ Studio...;'* ]] ||
  fail "install-app shell-quotes the display name" "$presentation_command"
[[ $presentation_command == *'omarchy-pkg-add-curated lmstudio-bin'* ]] ||
  fail "install-app still passes the package list through" "$presentation_command"
pass "install-app shell-quotes the display name"

bash "$ROOT/bin/omarchy-install-app" "Example App" "alpha beta"
presentation_command=$(<"$OMARCHY_TEST_PRESENTATION")
[[ $presentation_command == 'echo Installing\ Example\ App...; omarchy-pkg-add-curated alpha beta' ]] ||
  fail "install-app builds the presentation command with no stray argument" "$presentation_command"
: >"$OMARCHY_TEST_LOG"
run_presentation
grep -Fxq 'pkg:alpha beta' "$OMARCHY_TEST_LOG" ||
  fail "install-app passes every package to the package helper"
pass "install-app passes every package to the package helper"

bash "$ROOT/bin/omarchy-install-app" "Foo's App" "alpha"
presentation_command=$(<"$OMARCHY_TEST_PRESENTATION")
quoted_app_message="echo $(printf '%q' "Installing Foo's App...");"
[[ $presentation_command == "$quoted_app_message"* ]] ||
  fail "install-app shell-quotes an apostrophe in the display name" "$presentation_command"
: >"$OMARCHY_TEST_LOG"
run_presentation >"$test_tmp/app-apostrophe.out"
grep -Fxq 'pkg:alpha' "$OMARCHY_TEST_LOG" ||
  fail "install-app still installs when the display name has an apostrophe"
pass "install-app still installs when the display name has an apostrophe"

bash "$ROOT/bin/omarchy-install-app" "a'; echo PWNED; echo '" "alpha"
: >"$OMARCHY_TEST_LOG"
run_presentation >"$test_tmp/app-inject.out"
if grep -Fxq 'PWNED' "$test_tmp/app-inject.out"; then
  fail "install-app does not run extra commands from a quote in the display name" "$(<"$test_tmp/app-inject.out")"
fi
grep -Fxq 'pkg:alpha' "$OMARCHY_TEST_LOG" ||
  fail "install-app still installs after quoting a hostile display name"
pass "install-app does not run extra commands from a quote in the display name"

bash "$ROOT/bin/omarchy-install-font" "Cascadia Mono" "ttf-cascadia-mono-nerd" "CaskaydiaMono Nerd Font"
presentation_command=$(<"$OMARCHY_TEST_PRESENTATION")
[[ $presentation_command == *'echo Installing\ Cascadia\ Mono...;'* ]] ||
  fail "install-font shell-quotes the display name" "$presentation_command"
[[ $presentation_command == *'omarchy-font-set CaskaydiaMono\ Nerd\ Font'* ]] ||
  fail "install-font shell-quotes a font family with spaces" "$presentation_command"
: >"$OMARCHY_TEST_LOG"
run_presentation
grep -Fxq 'pkg:ttf-cascadia-mono-nerd' "$OMARCHY_TEST_LOG" ||
  fail "install-font installs the font package"
grep -Fxq 'font:CaskaydiaMono Nerd Font' "$OMARCHY_TEST_LOG" ||
  fail "install-font passes the family name through as one argument"
pass "install-font shell-quotes the display name and family"

bash "$ROOT/bin/omarchy-install-font" "Foo's App" "alpha" "Foo's Font"
: >"$OMARCHY_TEST_LOG"
run_presentation >"$test_tmp/font-apostrophe.out"
grep -Fxq 'pkg:alpha' "$OMARCHY_TEST_LOG" ||
  fail "install-font still installs when the display name has an apostrophe"
grep -Fxq "font:Foo's Font" "$OMARCHY_TEST_LOG" ||
  fail "install-font still sets the family when it has an apostrophe"
pass "install-font still installs when the name or family has an apostrophe"

bash "$ROOT/bin/omarchy-install-font" "a'; echo PWNED; echo '" "alpha" "a'; echo PWNED; echo '"
: >"$OMARCHY_TEST_LOG"
run_presentation >"$test_tmp/font-inject.out"
if grep -Fxq 'PWNED' "$test_tmp/font-inject.out"; then
  fail "install-font does not run extra commands from a quote in the name or family" "$(<"$test_tmp/font-inject.out")"
fi
grep -Fxq 'pkg:alpha' "$OMARCHY_TEST_LOG" ||
  fail "install-font still installs after quoting a hostile display name"
pass "install-font does not run extra commands from a quote in the name or family"

bash "$ROOT/bin/omarchy-install-app" "Example App" "alpha; echo PWNED"
: >"$OMARCHY_TEST_LOG"
run_presentation >"$test_tmp/app-pkg-inject.out"
if grep -Fxq 'PWNED' "$test_tmp/app-pkg-inject.out"; then
  fail "install-app does not run extra commands from a package list" "$(<"$test_tmp/app-pkg-inject.out")"
fi
grep -Fxq 'pkg:alpha; echo PWNED' "$OMARCHY_TEST_LOG" ||
  fail "install-app hands a hostile package list to the package helper as arguments" "$(<"$OMARCHY_TEST_LOG")"
pass "install-app does not run extra commands from a package list"

bash "$ROOT/bin/omarchy-install-app" "Example App" "$(printf 'alpha\nbeta')"
: >"$OMARCHY_TEST_LOG"
run_presentation
grep -Fxq 'pkg:alpha beta' "$OMARCHY_TEST_LOG" ||
  fail "install-app keeps every package when the list is newline-separated" "$(<"$OMARCHY_TEST_LOG")"
pass "install-app keeps every package when the list is newline-separated"

env SHELLOPTS=errexit bash "$ROOT/bin/omarchy-install-app" "Example App" "alpha beta" ||
  fail "install-app builds its command under an inherited errexit"
[[ $(<"$OMARCHY_TEST_PRESENTATION") == 'echo Installing\ Example\ App...; omarchy-pkg-add-curated alpha beta' ]] ||
  fail "install-app builds the same command under an inherited errexit" "$(<"$OMARCHY_TEST_PRESENTATION")"
env SHELLOPTS=errexit bash "$ROOT/bin/omarchy-install-and-launch" "Example App" "alpha beta" "Disk Usage" ||
  fail "install-and-launch builds its command under an inherited errexit"
grep -Fq 'omarchy-pkg-add-curated alpha beta' "$OMARCHY_TEST_PRESENTATION" ||
  fail "install-and-launch keeps its package list under an inherited errexit" "$(<"$OMARCHY_TEST_PRESENTATION")"
pass "the installers build their command under an inherited errexit"

bash "$ROOT/bin/omarchy-install-font" "Example Font" "alpha; echo PWNED" "Example Family"
: >"$OMARCHY_TEST_LOG"
run_presentation >"$test_tmp/font-pkg-inject.out"
if grep -Fxq 'PWNED' "$test_tmp/font-pkg-inject.out"; then
  fail "install-font does not run extra commands from its package" "$(<"$test_tmp/font-pkg-inject.out")"
fi
grep -Fxq 'pkg:alpha; echo PWNED' "$OMARCHY_TEST_LOG" ||
  fail "install-font hands a hostile package to the package helper as one argument" "$(<"$OMARCHY_TEST_LOG")"
pass "install-font does not run extra commands from its package"

bash "$ROOT/bin/omarchy-install-font" "Example Font" "alpha" "Example Family"
: >"$OMARCHY_TEST_LOG"
if OMARCHY_TEST_PKG_STATUS=1 run_presentation; then
  fail "install-font propagates package installation failure"
fi
if grep -q '^font:' "$OMARCHY_TEST_LOG"; then
  fail "install-font does not set the family after package installation failure" "$(<"$OMARCHY_TEST_LOG")"
fi
pass "install-font does not set the family after package installation failure"

bash "$ROOT/bin/omarchy-install-and-launch" "Example App" "alpha; echo PWNED" "Disk Usage"
: >"$OMARCHY_TEST_LOG"
run_presentation >"$test_tmp/launch-pkg-inject.out"
if grep -Fxq 'PWNED' "$test_tmp/launch-pkg-inject.out"; then
  fail "install-and-launch does not run extra commands from a package list" "$(<"$test_tmp/launch-pkg-inject.out")"
fi
grep -Fxq 'pkg:alpha; echo PWNED' "$OMARCHY_TEST_LOG" ||
  fail "install-and-launch hands a hostile package list to the package helper as arguments" "$(<"$OMARCHY_TEST_LOG")"
# The launch is detached; wait for it, or it can still be writing the log
# while the EXIT trap removes the directory.
wait_for_launch 'launch:omarchy-launch-app -- gtk-launch Disk Usage' ||
  fail "install-and-launch launches after installing a hostile package list" "$(<"$OMARCHY_TEST_LOG")"
pass "install-and-launch does not run extra commands from a package list"

# omarchy-install-gaming-epic seeds minimizeToTray=false without overwriting
# an existing user choice, and merges through a symlinked settings file.
epic_settings="$test_home/.local/share/com.epicgames.eglv2/settings/app-settings.json"
[[ $(jq -c '.minimizeToTray' "$epic_settings") == "false" ]] ||
  fail "omarchy-install-gaming-epic disables minimizeToTray by default" "$(cat "$epic_settings" 2>/dev/null || true)"

mkdir -p "$test_tmp/epic-theirs/.local/share/com.epicgames.eglv2/settings" \
  "$test_tmp/epic-linked/.local/share/com.epicgames.eglv2/settings" \
  "$test_tmp/epic-linked/dotfiles"
printf '{"defaultInstallDir": "/games", "minimizeToTray": true}\n' >"$test_tmp/epic-theirs/.local/share/com.epicgames.eglv2/settings/app-settings.json"
printf '{"defaultInstallDir": "/games"}\n' >"$test_tmp/epic-linked/dotfiles/epic-settings.json"
ln -s "$test_tmp/epic-linked/dotfiles/epic-settings.json" "$test_tmp/epic-linked/.local/share/com.epicgames.eglv2/settings/app-settings.json"

for home in "$test_tmp/epic-theirs" "$test_tmp/epic-linked"; do
  : >"$OMARCHY_TEST_LOG"
  HOME="$home" bash "$ROOT/bin/omarchy-install-gaming-epic"
  wait_for_launch "launch:omarchy-launch-app -- gtk-launch epic-games-launcher" ||
    fail "omarchy-install-gaming-epic launches after updating settings in $home"
done

[[ $(jq -c '[.defaultInstallDir, .minimizeToTray]' "$test_tmp/epic-theirs/.local/share/com.epicgames.eglv2/settings/app-settings.json") == '["/games",true]' ]] ||
  fail "omarchy-install-gaming-epic keeps a user's own minimizeToTray choice"
[[ -L $test_tmp/epic-linked/.local/share/com.epicgames.eglv2/settings/app-settings.json && $(jq -c '[.defaultInstallDir, .minimizeToTray]' "$test_tmp/epic-linked/dotfiles/epic-settings.json") == '["/games",false]' ]] ||
  fail "omarchy-install-gaming-epic merges defaults through a symlinked settings file"
pass "omarchy-install-gaming-epic disables minimizeToTray by default without overwriting user choices"

# A Secure Boot reminder needs a known disabled state and an available setup menu.
if require_platform_fixtures "omarchy-install-gaming-epic Secure Boot note"; then
  sb_guid="8be4df61-93ca-11d2-aa0d-00e098032b8c"
  mkdir -p "$test_tmp"/sys-{off,on,unknown}/firmware/efi/efivars "$test_tmp/sys-bios" "$test_tmp/epic-sb-home" "$test_tmp/epic-sb-bin"
  printf '\x06\x00\x00\x00\x00' >"$test_tmp/sys-off/firmware/efi/efivars/SecureBoot-$sb_guid"
  printf '\x06\x00\x00\x00\x01' >"$test_tmp/sys-on/firmware/efi/efivars/SecureBoot-$sb_guid"
  cat >"$test_tmp/epic-sb-bin/omarchy-pkg-present" <<'SH'
#!/bin/bash
[[ ${FAKE_SB_PKG:-1} == "1" ]]
SH
  cat >"$test_tmp/epic-sb-bin/omarchy-boot-backend" <<'SH'
#!/bin/bash
printf '%s\n' "${FAKE_BOOT_BACKEND:-systemd-boot}"
SH
  cat >"$test_tmp/epic-sb-bin/omarchy-boot-switch" <<'SH'
#!/bin/bash
[[ $* == "--available" && ${FAKE_SWITCH_AVAIL:-0} == "1" ]]
SH
  chmod +x "$test_tmp/epic-sb-bin/"*

  epic_secure_boot_output() {
    local sys_root=$1
    shift

    : >"$OMARCHY_TEST_LOG"
    PATH="$test_tmp/epic-sb-bin:$PATH" HOME="$test_tmp/epic-sb-home" OMARCHY_SYS_ROOT="$test_tmp/$sys_root" \
      env "$@" bash "$ROOT/bin/omarchy-install-gaming-epic" || return 1
    wait_for_launch "launch:omarchy-launch-app -- gtk-launch epic-games-launcher"
  }

  epic_off_out=$(epic_secure_boot_output sys-off) || fail "omarchy-install-gaming-epic launches when Secure Boot is off"
  grep -Fxq "Fortnite requires Secure Boot on Linux. Enable it in Setup > Security > Secure Boot." <<<"$epic_off_out" ||
    fail "omarchy-install-gaming-epic notes Secure Boot when disabled" "$epic_off_out"

  epic_on_out=$(epic_secure_boot_output sys-on) || fail "omarchy-install-gaming-epic launches when Secure Boot is on"
  ! grep -Fq "Setup > Security > Secure Boot" <<<"$epic_on_out" ||
    fail "omarchy-install-gaming-epic stays quiet about Secure Boot when enabled" "$epic_on_out"

  epic_unknown_out=$(epic_secure_boot_output sys-unknown) || fail "omarchy-install-gaming-epic launches without a SecureBoot variable"
  ! grep -Fq "Setup > Security > Secure Boot" <<<"$epic_unknown_out" ||
    fail "omarchy-install-gaming-epic stays quiet when Secure Boot state is unknown" "$epic_unknown_out"

  epic_bios_out=$(epic_secure_boot_output sys-bios) || fail "omarchy-install-gaming-epic launches on BIOS systems"
  ! grep -Fq "Setup > Security > Secure Boot" <<<"$epic_bios_out" ||
    fail "omarchy-install-gaming-epic skips Secure Boot menu hint on BIOS systems" "$epic_bios_out"

  epic_nopkg_out=$(epic_secure_boot_output sys-off FAKE_SB_PKG=0) || fail "omarchy-install-gaming-epic launches without omarchy-boot-secure"
  ! grep -Fq "Setup > Security > Secure Boot" <<<"$epic_nopkg_out" ||
    fail "omarchy-install-gaming-epic skips Secure Boot menu hint when omarchy-boot-secure is absent" "$epic_nopkg_out"

  epic_limine_unavail_out=$(epic_secure_boot_output sys-off FAKE_BOOT_BACKEND=limine FAKE_SWITCH_AVAIL=0) ||
    fail "omarchy-install-gaming-epic launches when Secure Boot setup is hidden"
  ! grep -Fq "Setup > Security > Secure Boot" <<<"$epic_limine_unavail_out" ||
    fail "omarchy-install-gaming-epic skips Secure Boot menu hint when switch is unavailable" "$epic_limine_unavail_out"

  epic_limine_avail_out=$(epic_secure_boot_output sys-off FAKE_BOOT_BACKEND=limine FAKE_SWITCH_AVAIL=1) ||
    fail "omarchy-install-gaming-epic launches when Limine switch is available"
  grep -Fxq "Fortnite requires Secure Boot on Linux. Enable it in Setup > Security > Secure Boot." <<<"$epic_limine_avail_out" ||
    fail "omarchy-install-gaming-epic notes Secure Boot on switchable Limine installs" "$epic_limine_avail_out"
  pass "omarchy-install-gaming-epic notes Secure Boot only when it is off and supported"
fi
