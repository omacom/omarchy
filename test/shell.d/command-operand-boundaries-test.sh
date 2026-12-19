#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

export OMARCHY_PATH="$ROOT"

if "$ROOT/bin/omarchy-cmd-present" -p; then
  fail "cmd-present treats an option-shaped command name literally"
fi
pass "cmd-present treats an option-shaped command name literally"

"$ROOT/bin/omarchy-cmd-missing" -p ||
  fail "cmd-missing treats an option-shaped command name literally"
pass "cmd-missing treats an option-shaped command name literally"

"$ROOT/bin/omarchy-cmd-present" bash || fail "cmd-present still finds an ordinary command"
pass "cmd-present still finds an ordinary command"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

cat >"$mock_bin/pacman" <<'STUB'
#!/bin/bash

if [[ -n ${OMARCHY_TEST_PACKAGE_CALLS:-} ]]; then
  {
    printf 'pacman'
    printf ' <%s>' "$@"
    printf '\n'
  } >>"$OMARCHY_TEST_PACKAGE_CALLS"
fi

if [[ $1 == "-S" ]]; then
  exit 0
elif [[ $1 == "-Qq" ]]; then
  printf 'installed\n'
  exit 0
elif [[ $1 == "-Rns" ]]; then
  exit 0
elif [[ $1 != "-Q" ]]; then
  exit 2
fi
shift

if [[ -n ${OMARCHY_TEST_PACKAGE_CALLS:-} ]]; then
  exit 0
elif [[ ${1:-} == "--" ]]; then
  shift
  [[ ${1:-} == "installed" ]]
elif [[ ${1:-} == "--help" ]]; then
  exit 0
else
  [[ ${1:-} == "installed" ]]
fi
STUB
chmod +x "$mock_bin/pacman"

if PATH="$mock_bin:$PATH" "$ROOT/bin/omarchy-pkg-present" --help; then
  fail "pkg-present treats an option-shaped package name literally"
fi
pass "pkg-present treats an option-shaped package name literally"

PATH="$mock_bin:$PATH" "$ROOT/bin/omarchy-pkg-missing" --help ||
  fail "pkg-missing treats an option-shaped package name literally"
pass "pkg-missing treats an option-shaped package name literally"

PATH="$mock_bin:$PATH" "$ROOT/bin/omarchy-pkg-present" installed ||
  fail "pkg-present still finds an installed package"
pass "pkg-present still finds an installed package"

package_calls="$test_tmp/package-calls"
cat >"$mock_bin/omarchy-pkg-missing" <<'STUB'
#!/bin/bash

exit "${OMARCHY_TEST_PKG_MISSING_STATUS:-0}"
STUB
cat >"$mock_bin/sudo" <<'STUB'
#!/bin/bash

# sudo outlives a Ctrl-C at its prompt and exits 1, as it does when it refuses.
if [[ ${OMARCHY_TEST_SUDO:-} == "cancelled" ]]; then
  kill -INT "$PPID"
  exit 1
elif [[ ${OMARCHY_TEST_SUDO:-} == "refused" ]]; then
  exit 1
else
  exec "$@"
fi
STUB
cat >"$mock_bin/yay" <<'STUB'
#!/bin/bash

if [[ ${OMARCHY_TEST_YAY:-} == "cancelled" ]]; then
  kill -INT "$PPID"
  exit 1
elif [[ ${OMARCHY_TEST_YAY:-} == "refused" ]]; then
  exit 1
fi

: "${OMARCHY_TEST_PACKAGE_CALLS:?}"
{
  printf 'yay'
  printf ' <%s>' "$@"
  printf '\n'
} >>"$OMARCHY_TEST_PACKAGE_CALLS"
STUB
chmod +x "$mock_bin/omarchy-pkg-missing" "$mock_bin/sudo" "$mock_bin/yay"

: >"$package_calls"
PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_TEST_PACKAGE_CALLS="$package_calls" \
  "$ROOT/bin/omarchy-pkg-add" --hookdir=/tmp/hooks

grep -Fx 'pacman <-S> <--noconfirm> <--needed> <--> <--hookdir=/tmp/hooks>' "$package_calls" >/dev/null ||
  fail "pkg-add separates package operands from pacman options" "$(<"$package_calls")"
grep -Fx 'pacman <-Q> <--> <--hookdir=/tmp/hooks>' "$package_calls" >/dev/null ||
  fail "pkg-add verifies an option-shaped package name literally" "$(<"$package_calls")"
pass "pkg-add keeps option-shaped package names out of pacman option parsing"

service_mock_bin="$test_tmp/service-bin"
mkdir -p "$service_mock_bin"
cat >"$service_mock_bin/omarchy-plugin-enable" <<'STUB'
#!/bin/bash

echo "omarchy-plugin-enable $*" >>"$OMARCHY_TEST_PACKAGE_CALLS"
exit "${OMARCHY_TEST_PLUGIN_ENABLE_STATUS:-0}"
STUB
for helper in omarchy-launch-app omarchy-system omarchy-webapp-install systemctl ufw usermod; do
  printf '#!/bin/bash\n\necho "%s $*" >>"$OMARCHY_TEST_PACKAGE_CALLS"\n' "$helper" >"$service_mock_bin/$helper"
done
cat >"$service_mock_bin/tailscale" <<'STUB'
#!/bin/bash

echo "tailscale $*" >>"$OMARCHY_TEST_PACKAGE_CALLS"
# Under sudo, tailscale up rejects omitting --operator when a non-root operator is already saved.
if [[ -n ${OMARCHY_TEST_TAILSCALE_OPERATOR:-} && ${1:-} == "up" ]]; then
  matched=0
  shift
  while (( $# > 0 )); do
    if [[ $1 == "--operator=$OMARCHY_TEST_TAILSCALE_OPERATOR" ]]; then
      matched=1
      break
    elif [[ $1 == "--operator" && ${2:-} == "$OMARCHY_TEST_TAILSCALE_OPERATOR" ]]; then
      matched=1
      break
    fi
    shift
  done
  if (( matched == 0 )); then
    exit 1
  fi
fi
STUB
cat >"$service_mock_bin/omarchy-i18n" <<'STUB'
#!/bin/bash

printf '%s\n' "$*"
STUB
cat >"$service_mock_bin/gum" <<'STUB'
#!/bin/bash

exit "${OMARCHY_TEST_GUM_STATUS:-1}"
STUB
chmod +x "$service_mock_bin"/*

if (( EUID == 0 )); then
  skip "a service install or pkg-drop stops at a cancelled or refused sudo prompt (root is never prompted)"
else
  # Only the Ctrl-C is the user bailing; the presentation wrapper shows Failed for anything but 130.
  for outcome in cancelled:130 refused:1; do
    : >"$package_calls"
    status=0
    PATH="$service_mock_bin:$mock_bin:$ROOT/bin:$PATH" OMARCHY_TEST_PACKAGE_CALLS="$package_calls" \
      OMARCHY_TEST_SUDO="${outcome%:*}" \
      env --default-signal=INT "$ROOT/bin/omarchy-install-service-dropbox" >/dev/null 2>&1 || status=$?
    (( status == ${outcome#*:} )) || fail "a ${outcome%:*} sudo prompt ends the Dropbox install with ${outcome#*:}" "status=$status"
    [[ ! -s $package_calls ]] || fail "a ${outcome%:*} sudo prompt must not go on to the later Dropbox steps" "$(<"$package_calls")"
  done
  pass "a service install stops at a cancelled sudo prompt with 130 and at a refused one with 1"

  for service in 1password sunshine; do
    : >"$package_calls"
    status=0
    HOME="$test_tmp/service-home" PATH="$service_mock_bin:$mock_bin:$ROOT/bin:$PATH" \
      OMARCHY_TEST_PACKAGE_CALLS="$package_calls" OMARCHY_TEST_PKG_MISSING_STATUS=1 \
      OMARCHY_TEST_SUDO=cancelled \
      env --default-signal=INT "$ROOT/bin/omarchy-install-service-$service" >/dev/null 2>&1 || status=$?
    (( status == 130 )) || fail "a cancelled sudo prompt in the $service installer exits 130" "status=$status"
  done
  pass "the 1Password and Sunshine installers exit 130 on a cancelled sudo prompt"

  for outcome in cancelled:130 refused:1; do
    : >"$package_calls"
    status=0
    PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_TEST_PACKAGE_CALLS="$package_calls" \
      OMARCHY_TEST_SUDO="${outcome%:*}" \
      env --default-signal=INT "$ROOT/bin/omarchy-pkg-drop" installed >/dev/null 2>&1 || status=$?
    (( status == ${outcome#*:} )) || fail "a ${outcome%:*} sudo prompt ends pkg-drop with ${outcome#*:}" "status=$status"
    ! grep -Fq 'pacman <-Rns>' "$package_calls" || fail "a ${outcome%:*} sudo prompt must not run pacman -Rns" "$(<"$package_calls")"
  done
  pass "pkg-drop stops at a cancelled sudo prompt with 130 and at a refused one with 1"
fi

: >"$package_calls"
status=0
PATH="$service_mock_bin:$mock_bin:$ROOT/bin:$PATH" OMARCHY_TEST_PACKAGE_CALLS="$package_calls" \
  OMARCHY_TEST_GUM_STATUS=1 USER=tester \
  "$ROOT/bin/omarchy-install-service-nordvpn" >/dev/null 2>&1 || status=$?
(( status == 0 )) || fail "declining the NordVPN reboot prompt exits 0" "status=$status"
! grep -Fq 'omarchy-system ' "$package_calls" ||
  fail "declining the NordVPN reboot prompt must not reboot" "$(<"$package_calls")"
pass "declining the NordVPN reboot prompt exits 0 without rebooting"

dropbox_calls="$test_tmp/dropbox-calls"
: >"$dropbox_calls"
status=0
dropbox_output=$(
  PATH="$service_mock_bin:$mock_bin:$ROOT/bin:$PATH" OMARCHY_TEST_PACKAGE_CALLS="$dropbox_calls" \
    OMARCHY_TEST_PLUGIN_ENABLE_STATUS=1 \
    "$ROOT/bin/omarchy-install-service-dropbox" 2>&1
) || status=$?
(( status == 0 )) || fail "a headless omarchy-plugin-enable failure must not abort the Dropbox install" "status=$status"
grep -Fx 'omarchy-plugin-enable omarchy.dropbox' "$dropbox_calls" >/dev/null ||
  fail "the Dropbox install still attempts to enable its bar plugin" "$(<"$dropbox_calls")"
[[ $dropbox_output == *"Starting Dropbox..."* ]] ||
  fail "a headless omarchy-plugin-enable failure must not prevent starting Dropbox" "$dropbox_output"
for _ in {1..20}; do
  grep -Fxq 'omarchy-launch-app -- dropbox-cli start' "$dropbox_calls" && break
  sleep 0.1
done
grep -Fx 'omarchy-launch-app -- dropbox-cli start' "$dropbox_calls" >/dev/null ||
  fail "the Dropbox install starts Dropbox through omarchy-launch-app" "$(<"$dropbox_calls")"
pass "a headless omarchy-plugin-enable failure does not abort the Dropbox install"

: >"$package_calls"
status=0
PATH="$service_mock_bin:$mock_bin:$ROOT/bin:$PATH" OMARCHY_TEST_PACKAGE_CALLS="$package_calls" \
  OMARCHY_TEST_PLUGIN_ENABLE_STATUS=1 USER=tester \
  "$ROOT/bin/omarchy-install-service-tailscale" >/dev/null 2>&1 || status=$?
(( status == 0 )) || fail "a headless omarchy-plugin-enable failure must not abort the Tailscale install" "status=$status"
grep -Fx 'omarchy-plugin-enable omarchy.tailscale' "$package_calls" >/dev/null ||
  fail "the Tailscale install still attempts to enable its bar plugin" "$(<"$package_calls")"
grep -F 'omarchy-webapp-install Tailscale ' "$package_calls" >/dev/null ||
  fail "a headless omarchy-plugin-enable failure must not prevent installing the Tailscale web app" "$(<"$package_calls")"
pass "a headless omarchy-plugin-enable failure does not abort the Tailscale install"

: >"$package_calls"
status=0
PATH="$service_mock_bin:$mock_bin:$ROOT/bin:$PATH" OMARCHY_TEST_PACKAGE_CALLS="$package_calls" \
  OMARCHY_TEST_TAILSCALE_OPERATOR=tester USER=tester \
  "$ROOT/bin/omarchy-install-service-tailscale" >/dev/null 2>&1 || status=$?
(( status == 0 )) || fail "retrying the Tailscale install with a saved operator must succeed" "status=$status"
grep -Fx 'tailscale up --accept-routes --operator=tester' "$package_calls" >/dev/null ||
  fail "the Tailscale install passes the operator to tailscale up" "$(<"$package_calls")"
grep -Fx 'systemctl --user enable --now omarchy-tailscale-receive.service' "$package_calls" >/dev/null ||
  fail "retrying the Tailscale install with a saved operator must still enable Taildrop" "$(<"$package_calls")"
grep -F 'omarchy-webapp-install Tailscale ' "$package_calls" >/dev/null ||
  fail "retrying the Tailscale install with a saved operator must still install the Tailscale web app" "$(<"$package_calls")"
pass "retrying the Tailscale install with a saved operator passes --operator and finishes setup"

for outcome in cancelled:130 refused:1; do
  : >"$package_calls"
  status=0
  PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_TEST_PACKAGE_CALLS="$package_calls" \
    OMARCHY_TEST_YAY="${outcome%:*}" \
    env --default-signal=INT "$ROOT/bin/omarchy-pkg-aur-add" some-aur-pkg >/dev/null 2>&1 || status=$?
  (( status == ${outcome#*:} )) || fail "a ${outcome%:*} yay prompt ends pkg-aur-add with ${outcome#*:}" "status=$status"
  [[ ! -s $package_calls ]] || fail "a ${outcome%:*} yay prompt must not go on to verify packages" "$(<"$package_calls")"
done
pass "pkg-aur-add stops at a cancelled yay prompt with 130 and at a refused one with 1"

: >"$package_calls"
PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_TEST_PACKAGE_CALLS="$package_calls" \
  "$ROOT/bin/omarchy-pkg-aur-add" --hookdir=/tmp/hooks

grep -Fx 'yay <-S> <--noconfirm> <--needed> <--> <--hookdir=/tmp/hooks>' "$package_calls" >/dev/null ||
  fail "pkg-aur-add separates package operands from yay options" "$(<"$package_calls")"
grep -Fx 'pacman <-Q> <--> <--hookdir=/tmp/hooks>' "$package_calls" >/dev/null ||
  fail "pkg-aur-add verifies an option-shaped package name literally" "$(<"$package_calls")"
pass "pkg-aur-add keeps option-shaped package names out of package-manager option parsing"

cat >"$mock_bin/grep" <<'STUB'
#!/bin/bash

if [[ $1 != "-qi" ]]; then
  exit 2
fi
shift

if [[ ${1:-} == "--help" ]]; then
  exit 0
elif [[ ${1:-} == "--" ]]; then
  shift
fi
[[ ${1:-} == "known-hardware" ]]
STUB
chmod +x "$mock_bin/grep"

if PATH="$mock_bin:$PATH" "$ROOT/bin/omarchy-hw-match" --help; then
  fail "hw-match treats an option-shaped hardware pattern literally"
fi
pass "hw-match treats an option-shaped hardware pattern literally"

PATH="$mock_bin:$PATH" "$ROOT/bin/omarchy-hw-match" known-hardware ||
  fail "hw-match still accepts an ordinary hardware pattern"
pass "hw-match still accepts an ordinary hardware pattern"

pkill_calls="$test_tmp/pkill-calls"
cat >"$mock_bin/pkill" <<'STUB'
#!/bin/bash

: "${OMARCHY_TEST_PKILL_CALLS:?}"
printf '<%s>\n' "$@" >"$OMARCHY_TEST_PKILL_CALLS"
STUB
cat >"$mock_bin/setsid" <<'STUB'
#!/bin/bash

if [[ -n ${OMARCHY_TEST_SETSID_CALLS:-} ]]; then
  printf '<%s>\n' "$@" >"$OMARCHY_TEST_SETSID_CALLS"
fi
exit 0
STUB
chmod +x "$mock_bin/pkill" "$mock_bin/setsid"

PATH="$mock_bin:$PATH" OMARCHY_TEST_PKILL_CALLS="$pkill_calls" \
  "$ROOT/bin/omarchy-restart-app" "-9 kitty"

pkill_argv=$(<"$pkill_calls")
[[ $pkill_argv == $'<-x>\n<-->\n<-9 kitty>' ]] ||
  fail "restart-app treats the application name as one literal pkill pattern" "$pkill_argv"
pass "restart-app treats the application name as one literal pkill pattern"

fake_home="$test_tmp/home"
editor_calls="$test_tmp/editor-calls"
mkdir -p "$fake_home/.local/state/omarchy/defaults"
printf 'nvim\n' >"$fake_home/.local/state/omarchy/defaults/editor"

cat >"$mock_bin/nvim" <<'STUB'
#!/bin/bash

: "${OMARCHY_TEST_EDITOR_CALLS:?}"
printf '<%s>\n' "$@" >"$OMARCHY_TEST_EDITOR_CALLS"
STUB
chmod +x "$mock_bin/nvim"

HOME="$fake_home" PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_TEST_EDITOR_CALLS="$editor_calls" \
  "$ROOT/bin/omarchy-launch-editor" --inline -cquit

editor_argv=$(<"$editor_calls")
[[ $editor_argv == $'<-->\n<-cquit>' ]] ||
  fail "launch-editor separates an option-shaped path from editor options" "$editor_argv"
pass "launch-editor separates an option-shaped path from editor options"

cat >"$mock_bin/omarchy-launch-tui" <<'STUB'
#!/bin/bash

: "${OMARCHY_TEST_EDITOR_CALLS:?}"
printf '<%s>\n' "$@" >"$OMARCHY_TEST_EDITOR_CALLS"
STUB
chmod +x "$mock_bin/omarchy-launch-tui"

HOME="$fake_home" PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_TEST_EDITOR_CALLS="$editor_calls" \
  "$ROOT/bin/omarchy-launch-editor" -cquit

editor_argv=$(<"$editor_calls")
[[ $editor_argv == $'<nvim>\n<-->\n<-cquit>' ]] ||
  fail "launch-editor separates a terminal editor path from editor options" "$editor_argv"
pass "launch-editor separates a terminal editor path from editor options"

setsid_calls="$test_tmp/setsid-calls"
printf 'code\n' >"$fake_home/.local/state/omarchy/defaults/editor"
cat >"$mock_bin/code" <<'STUB'
#!/bin/bash

exit 0
STUB
chmod +x "$mock_bin/code"

HOME="$fake_home" PATH="$mock_bin:$ROOT/bin:$PATH" WAYLAND_DISPLAY=wayland-1 OMARCHY_TEST_SETSID_CALLS="$setsid_calls" \
  "$ROOT/bin/omarchy-launch-editor" -cquit

setsid_argv=$(<"$setsid_calls")
[[ $setsid_argv == $'<omarchy-launch-app>\n<-->\n<code>\n<-->\n<-cquit>' ]] ||
  fail "launch-editor separates a graphical editor path from editor options" "$setsid_argv"
pass "launch-editor separates a graphical editor path from editor options"

# Plain, the default without a saved choice, runs inline for $EDITOR so the
# caller waits for its window, and falls back to Neovim without a display.
rm -f "$fake_home/.local/state/omarchy/defaults/editor"
cat >"$mock_bin/plain" <<'STUB'
#!/bin/bash

: "${OMARCHY_TEST_EDITOR_CALLS:?}"
printf '<plain>\n' >"$OMARCHY_TEST_EDITOR_CALLS"
printf '<%s>\n' "$@" >>"$OMARCHY_TEST_EDITOR_CALLS"
STUB
chmod +x "$mock_bin/plain"

HOME="$fake_home" PATH="$mock_bin:$ROOT/bin:$PATH" WAYLAND_DISPLAY=wayland-1 OMARCHY_TEST_EDITOR_CALLS="$editor_calls" \
  "$ROOT/bin/omarchy-launch-editor" --inline -cquit
editor_argv=$(<"$editor_calls")
[[ $editor_argv == $'<plain>\n<-->\n<-cquit>' ]] ||
  fail "launch-editor runs Plain inline as the default editor" "$editor_argv"

HOME="$fake_home" PATH="$mock_bin:$ROOT/bin:$PATH" WAYLAND_DISPLAY=wayland-1 OMARCHY_TEST_SETSID_CALLS="$setsid_calls" \
  "$ROOT/bin/omarchy-launch-editor" -cquit
setsid_argv=$(<"$setsid_calls")
[[ $setsid_argv == $'<omarchy-launch-app>\n<-->\n<plain>\n<-->\n<-cquit>' ]] ||
  fail "launch-editor opens Plain as an app when not inline" "$setsid_argv"

cat >"$mock_bin/vi" <<'STUB'
#!/bin/bash

: "${OMARCHY_TEST_EDITOR_CALLS:?}"
printf '<vi>\n' >"$OMARCHY_TEST_EDITOR_CALLS"
printf '<%s>\n' "$@" >>"$OMARCHY_TEST_EDITOR_CALLS"
STUB
chmod +x "$mock_bin/vi"

env -u WAYLAND_DISPLAY HOME="$fake_home" PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_TEST_EDITOR_CALLS="$editor_calls" \
  "$ROOT/bin/omarchy-launch-editor" --inline -cquit
editor_argv=$(<"$editor_calls")
[[ $editor_argv == $'<vi>\n<-->\n<-cquit>' ]] ||
  fail "launch-editor uses vi for Plain without a display" "$editor_argv"

# --terminal keeps the edit in the calling terminal: a window editor gives way
# to vi, while a terminal editor is kept.
HOME="$fake_home" PATH="$mock_bin:$ROOT/bin:$PATH" WAYLAND_DISPLAY=wayland-1 OMARCHY_TEST_EDITOR_CALLS="$editor_calls" \
  "$ROOT/bin/omarchy-launch-editor" --terminal -cquit
editor_argv=$(<"$editor_calls")
[[ $editor_argv == $'<vi>\n<-->\n<-cquit>' ]] ||
  fail "launch-editor --terminal uses vi in place of Plain" "$editor_argv"

printf 'nvim\n' >"$fake_home/.local/state/omarchy/defaults/editor"
HOME="$fake_home" PATH="$mock_bin:$ROOT/bin:$PATH" WAYLAND_DISPLAY=wayland-1 OMARCHY_TEST_EDITOR_CALLS="$editor_calls" \
  "$ROOT/bin/omarchy-launch-editor" --terminal -cquit
editor_argv=$(<"$editor_calls")
[[ $editor_argv == $'<-->\n<-cquit>' ]] ||
  fail "launch-editor --terminal keeps a terminal editor inline" "$editor_argv"
rm -f "$mock_bin/vi" "$fake_home/.local/state/omarchy/defaults/editor"
pass "launch-editor defaults to Plain, inline for \$EDITOR, and vi without a display or with --terminal"

hook_calls="$test_tmp/hook-calls"
hook_home="$test_tmp/hook-home"
printf '#!/bin/bash\n' >"$test_tmp/--help"
cat >"$mock_bin/basename" <<'STUB'
#!/bin/bash

: "${OMARCHY_TEST_HOOK_CALLS:?}"
{
  printf 'basename'
  printf ' <%s>' "$@"
  printf '\n'
} >>"$OMARCHY_TEST_HOOK_CALLS"
printf 'literal-hook\n'
STUB
cat >"$mock_bin/cp" <<'STUB'
#!/bin/bash

: "${OMARCHY_TEST_HOOK_CALLS:?}"
{
  printf 'cp'
  printf ' <%s>' "$@"
  printf '\n'
} >>"$OMARCHY_TEST_HOOK_CALLS"
STUB
for command in mkdir chmod; do
  printf '#!/bin/bash\nexit 0\n' >"$mock_bin/$command"
done
chmod +x "$mock_bin/basename" "$mock_bin/cp" "$mock_bin/mkdir" "$mock_bin/chmod"

: >"$hook_calls"
(
  cd -- "$test_tmp"
  HOME="$hook_home" PATH="$mock_bin:$PATH" OMARCHY_TEST_HOOK_CALLS="$hook_calls" \
    "$ROOT/bin/omarchy-hook-install" post-update --help >/dev/null
)

hook_argv=$(<"$hook_calls")
expected_hook_argv=$'basename <--> <--help>\ncp <--> <--help> <'"$hook_home"'/.config/omarchy/hooks/post-update.d/literal-hook>'
[[ $hook_argv == $expected_hook_argv ]] ||
  fail "hook-install treats its source file as an operand" "$hook_argv"
pass "hook-install treats its source file as an operand"
