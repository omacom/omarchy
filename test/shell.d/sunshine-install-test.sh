#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
export HOME="$test_tmp/home" PATH="$test_tmp/bin:$ROOT/bin:$PATH" OMARCHY_TEST_LOG="$test_tmp/calls.log"
mkdir -p "$test_tmp/bin" "$HOME/.config/hypr"
unit=app-dev.lizardbyte.app.Sunshine.service
autostart="$HOME/.config/hypr/autostart.lua"
entry='o.launch_on_start("sunshine")'
install="$ROOT/bin/omarchy-install-service-sunshine"

cat >"$test_tmp/bin/mock" <<'SH'
#!/bin/bash
printf '%s %s\n' "${0##*/}" "$*" >>"$OMARCHY_TEST_LOG"
case ${0##*/} in
  systemctl) [[ $2 != "${FAIL_ACTION:-}" ]] ;;
  omarchy-cmd-missing) [[ ${HAS_UFW:-} != "1" ]] ;;
  ip) exit 1 ;;
esac
SH
chmod +x "$test_tmp/bin/mock"
for command in systemctl omarchy-pkg-add omarchy-pkg-drop omarchy-webapp-remove omarchy-cmd-missing omarchy-webapp-install omarchy-launch-webapp sudo ufw ip; do
  ln -s mock "$test_tmp/bin/$command"
done

check_install() {
  local attempt
  grep -Fxq "systemctl --user enable $unit" "$OMARCHY_TEST_LOG" || fail "enables the canonical unit"
  grep -Fxq "systemctl --user start $unit" "$OMARCHY_TEST_LOG" || fail "starts the canonical unit"
  if grep -Eq '^systemctl --user enable (.* )?sunshine(\.service)?$' "$OMARCHY_TEST_LOG"; then
    fail "does not enable the alias"
  fi
  grep -Fq 'omarchy-webapp-install Sunshine Admin' "$OMARCHY_TEST_LOG" || fail "installs the admin web app"
  for attempt in {1..50}; do
    grep -Fq 'omarchy-launch-webapp https://localhost:47990' "$OMARCHY_TEST_LOG" && return 0
    sleep 0.05
  done
  fail "launches the admin web app"
}

output=$("$install")
check_install
grep -Fxq 'omarchy-pkg-add sunshine' "$OMARCHY_TEST_LOG" || fail "adds the Sunshine package"
grep -Fxq 'omarchy-cmd-missing ufw' "$OMARCHY_TEST_LOG" || fail "checks for UFW"
grep -Fq 'UFW is not installed; skipping Sunshine firewall rules.' <<<"$output" || fail "skips missing UFW"
if [[ -f $autostart ]] && grep -Fq "$entry" "$autostart"; then
  fail "fresh install must not add a Hyprland launcher"
fi
pass "fresh Sunshine install enables the packaged service and continues setup"

ln -s "$test_tmp/dotfile" "$autostart"
printf '%s\n' '-- keep' "$entry" >"$autostart"
if FAIL_ACTION=enable "$install" >/dev/null; then
  fail "failed enable stops installation"
fi
grep -Fxq "$entry" "$autostart" || fail "failed enable keeps the only launcher"
if FAIL_ACTION=start "$install" >/dev/null; then
  fail "failed start stops installation"
fi
[[ -L $autostart && $(cat "$autostart") == "-- keep" ]] || fail "failed start leaves only the enabled unit"
pass "Sunshine switches login paths as soon as enable succeeds"

: >"$OMARCHY_TEST_LOG"
printf '%s\n' "$entry" >>"$autostart"
HAS_UFW=1 "$install" >/dev/null
check_install
grep -Fq 'sudo ufw allow' "$OMARCHY_TEST_LOG" || fail "opens firewall ports on reinstall"
[[ -L $autostart && $(cat "$autostart") == "-- keep" ]] || fail "reinstall removes only the legacy launcher"
pass "Sunshine reinstall preserves linked dotfiles and continues setup"

: >"$OMARCHY_TEST_LOG"
printf '%s\n' "$entry" >>"$autostart"
HAS_UFW=1 "$ROOT/bin/omarchy-remove-service-sunshine" >/dev/null
grep -Fxq "systemctl --user disable --now $unit" "$OMARCHY_TEST_LOG" || fail "disables the canonical unit"
grep -Fxq 'sudo ufw reload' "$OMARCHY_TEST_LOG" || fail "finishes firewall cleanup"
[[ -L $autostart && $(cat "$autostart") == "-- keep" ]] || fail "removal strips only the legacy launcher"
pass "Sunshine removal cleans up the service, launcher and firewall"
