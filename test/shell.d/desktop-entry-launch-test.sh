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

cat >"$mock_bin/omarchy-hw-vm" <<'SH'
#!/bin/bash
exit "${OMARCHY_TEST_VM_STATUS:-1}"
SH

cat >"$mock_bin/omarchy-hw-pci" <<'SH'
#!/bin/bash
exit "${OMARCHY_TEST_GPU_STATUS:-1}"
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

# Runs what it is given in place, as the real one does in the background.
cat >"$mock_bin/omarchy-install-progress" <<'SH'
#!/bin/bash
printf 'progress:%s\n' "$*" >>"$OMARCHY_TEST_LOG"
[[ $1 != "--open" ]] || shift 2
shift 2 # -- and the name
"$@"
SH

# The curated installer is omarchy-pkg-add here: what it installs is what is checked.
ln -s omarchy-pkg-add "$mock_bin/omarchy-pkg-add-curated"
ln -s "$ROOT/bin/omarchy-install-note" "$mock_bin/"
chmod +x "$mock_bin"/*

export HOME="$test_home"
export OMARCHY_TEST_LOG="$test_tmp/launch.log"
export PATH="$mock_bin:$PATH"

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
assert_detached_installer_launch omarchy-install-editor-vscode com.microsoft.VSCode
assert_detached_installer_launch omarchy-install-editor-zed dev.zed.Zed
grep -Fxq 'pkg:zed omazed' "$OMARCHY_TEST_LOG" ||
  fail "Zed leaves Vulkan package selection unchanged on bare metal"
assert_detached_installer_launch omarchy-install-gaming-epic epic-games-launcher
assert_detached_installer_launch omarchy-install-gaming-heroic heroic
assert_detached_installer_launch omarchy-install-gaming-steam steam

for script in omarchy-install-editor-emacs omarchy-install-editor-helix omarchy-install-editor-vscode omarchy-install-editor-zed; do
  if OMARCHY_TEST_PKG_STATUS=1 bash "$ROOT/bin/$script" >/dev/null 2>&1; then
    fail "$script exits non-zero when its package install fails"
  fi
done
pass "editor installers exit non-zero when their package install fails"

(
  export XDG_DATA_HOME="$test_tmp/user data" XDG_DATA_DIRS="$test_tmp/system data"
  mkdir -p "$XDG_DATA_DIRS/applications"
  cat >"$XDG_DATA_DIRS/applications/dev.zed.Zed.desktop" <<'DESKTOP'
[Desktop Entry]
Type=Application
Name=Zed
Exec=zeditor %U
Actions=NewWorkspace;

[Desktop Action NewWorkspace]
Name=Open a new workspace
Exec=zeditor --new %U
DESKTOP

  zed_entry="$XDG_DATA_HOME/applications/dev.zed.Zed.desktop"
  OMARCHY_TEST_VM_STATUS=0 OMARCHY_TEST_GPU_STATUS=0 assert_detached_installer_launch omarchy-install-editor-zed dev.zed.Zed
  grep -Fxq 'pkg:zed omazed' "$OMARCHY_TEST_LOG" && [[ ! -e $zed_entry ]] ||
    fail "Zed leaves GPU-equipped VMs unchanged"

  OMARCHY_TEST_VM_STATUS=0 assert_detached_installer_launch omarchy-install-editor-zed dev.zed.Zed
  grep -Fxq 'pkg:vulkan-swrast zed omazed' "$OMARCHY_TEST_LOG" ||
    fail "Zed installs lavapipe with Zed on GPU-less VMs"
  zed_exec='Exec=env ZED_ALLOW_EMULATED_GPU=1 zeditor'
  grep -Fxq "$zed_exec %U" "$zed_entry" &&
    grep -Fxq "$zed_exec --new %U" "$zed_entry" ||
    fail "Zed's VM desktop entry allows software rendering without hiding other Vulkan drivers"
  grep -Fxq 'X-Omarchy-Package-Override=true' "$zed_entry" ||
    fail "Zed marks the generated VM desktop entry for package removal"
  pass "Zed configures both launcher actions to allow software rendering in a GPU-less VM"
)

# The menu's generic installers hand names and packages on as arguments, so
# nothing in them is ever run.
hostile="a'; echo PWNED; echo '"
sleep() { :; }
export -f sleep

: >"$OMARCHY_TEST_LOG"
bash "$ROOT/bin/omarchy-install-and-launch" "$hostile" $'alpha\nbeta; echo PWNED' "Disk Usage" >"$test_tmp/hostile.out"
[[ $(<"$OMARCHY_TEST_LOG") == "progress:--open Disk Usage -- $hostile omarchy-pkg-add-curated alpha beta; echo PWNED"$'\npkg:alpha beta; echo PWNED' ]] ||
  fail "install-and-launch passes its packages on and offers to open the app" "$(<"$OMARCHY_TEST_LOG")"

: >"$OMARCHY_TEST_LOG"
env SHELLOPTS=errexit bash "$ROOT/bin/omarchy-install-app" "$hostile" "alpha beta" >>"$test_tmp/hostile.out"
[[ $(<"$OMARCHY_TEST_LOG") == *$'\npkg:alpha beta' ]] ||
  fail "install-app passes every package on, under an inherited errexit too" "$(<"$OMARCHY_TEST_LOG")"

: >"$OMARCHY_TEST_LOG"
bash "$ROOT/bin/omarchy-install-font" "$hostile" "alpha; echo PWNED" "$hostile" >>"$test_tmp/hostile.out"
grep -Fxq 'pkg:alpha; echo PWNED' "$OMARCHY_TEST_LOG" && grep -Fxq "font:$hostile" "$OMARCHY_TEST_LOG" ||
  fail "install-font installs its package and sets its family" "$(<"$OMARCHY_TEST_LOG")"
! grep -Fxq PWNED "$test_tmp/hostile.out" || fail "the generic installers run nothing from a name or package"
pass "the generic installers pass names and packages on as arguments"

: >"$OMARCHY_TEST_LOG"
if OMARCHY_TEST_PKG_STATUS=1 bash "$ROOT/bin/omarchy-install-font" "Example Font" "alpha" "Example Family"; then
  fail "install-font fails with its package"
fi
! grep -q '^font:' "$OMARCHY_TEST_LOG" || fail "install-font leaves the font alone when its package fails"
pass "install-font leaves the font alone when its package fails"
unset -f sleep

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
