#!/bin/bash
#
# Toggling sudoless Docker changes the docker group, which only takes effect on a
# reboot. The setup/remove commands must flag the reboot and offer to do it now
# (gum confirm), but defer it when OMARCHY_DEFER_REBOOT is set (the migration
# reuses them inside `omarchy update`, where omarchy-update-restart handles it).

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_dir=$(mktemp -d)
trap 'rm -rf "$test_dir"' EXIT
home="$test_dir/home"
stub_bin="$test_dir/bin"
mkdir -p "$home" "$stub_bin"

cat >"$stub_bin/id" <<'STUB'
#!/bin/bash
case "$1" in
-un)
  printf '%s\n' "${TEST_REAL_USER:?}"
  ;;
-nG)
  if [[ ${2:-} == "$TEST_REAL_USER" ]]; then
    printf '%s\n' "${STUB_GROUPS:-wheel input}"
  else
    printf '%s\n' "${SPOOF_GROUPS:-}"
  fi
  ;;
*)
  exit 2
  ;;
esac
STUB
cat >"$stub_bin/sudo" <<'STUB'
#!/bin/bash
exec "$@"
STUB
cat >"$stub_bin/usermod" <<'STUB'
#!/bin/bash
echo "$@" >>"${USERMOD_CALLS:?}"
STUB
cat >"$stub_bin/gpasswd" <<'STUB'
#!/bin/bash
echo "$@" >>"${GPASSWD_CALLS:?}"
STUB
cat >"$stub_bin/gum" <<'STUB'
#!/bin/bash
touch "${GUM_CALLED:?}"
exit "${GUM_ANSWER:-0}"
STUB
cat >"$stub_bin/omarchy-system" <<'STUB'
#!/bin/bash
[[ $1 == "reboot" ]] || exit 2
touch "${REBOOT_CALLED:?}"
STUB
chmod +x "$stub_bin"/*

reboot_flag="$home/.local/state/omarchy/reboot-required"
real_user=$(/usr/bin/id -un)
gum_called="$test_dir/gum-called"
reboot_called="$test_dir/reboot-called"
gpasswd_calls="$test_dir/gpasswd-calls"
usermod_calls="$test_dir/usermod-calls"

run() { # setup|remove STUB_GROUPS GUM_ANSWER DEFER(0|1)
  rm -f "$reboot_flag" "$gum_called" "$reboot_called" "$gpasswd_calls" "$usermod_calls"
  local defer_env=() args=()
  local spoof_groups="wheel input docker"
  [[ " $2 " == *" docker "* ]] && spoof_groups="wheel input"
  [[ $1 == "remove" ]] && args=(--disable)
  [[ ${4:-0} == 1 ]] && defer_env=(OMARCHY_DEFER_REBOOT=1)
  env HOME="$home" USER="spoofed-account" TEST_REAL_USER="$real_user" \
    STUB_GROUPS="$2" SPOOF_GROUPS="$spoof_groups" GUM_ANSWER="$3" \
    GUM_CALLED="$gum_called" REBOOT_CALLED="$reboot_called" \
    GPASSWD_CALLS="$gpasswd_calls" USERMOD_CALLS="$usermod_calls" \
    PATH="$stub_bin:$ROOT/bin:$PATH" "${defer_env[@]}" \
    bash "$ROOT/bin/omarchy-security-sudoless-docker" "${args[@]}" >/dev/null 2>&1
}

# Remove, interactive, reboot confirmed -> group removed, flag set, reboot fired.
run remove "wheel input docker" 0 0
grep -q -- "-d $real_user docker" "$gpasswd_calls" || fail "remove drops the real caller from the docker group despite a spoofed USER"
[[ -f $reboot_flag ]] || fail "remove flags a reboot"
[[ -f $reboot_called ]] || fail "remove reboots when the prompt is confirmed"
pass "remove drops the group, flags a reboot, and reboots on confirm"

# Remove, interactive, reboot declined -> flag set, but no reboot.
run remove "wheel input docker" 1 0
[[ -f $reboot_flag ]] || fail "remove still flags a reboot when the prompt is declined"
[[ ! -f $reboot_called ]] || fail "remove does not reboot when the prompt is declined"
pass "remove leaves the reboot to the user when declined"

# Remove, deferred (migration/update) -> flag set, prompt never shown.
run remove "wheel input docker" 0 1
[[ -f $reboot_flag ]] || fail "deferred remove still flags a reboot"
[[ ! -f $gum_called ]] || fail "deferred remove must not prompt to reboot"
[[ ! -f $reboot_called ]] || fail "deferred remove must not reboot"
pass "deferred remove flags the reboot without prompting"

# Remove, already out of the group -> no-op, nothing flagged.
run remove "wheel input" 0 0
[[ ! -f $gpasswd_calls ]] || fail "remove is a no-op when the user is not in the docker group"
[[ ! -f $reboot_flag ]] || fail "remove does not flag a reboot when nothing changed"
pass "remove is a no-op when sudoless Docker is already off"

# Setup, enable confirmed then reboot confirmed -> group added, flag set, reboot.
run setup "wheel input" 0 0
grep -q -- "-aG docker $real_user" "$usermod_calls" || fail "setup adds the real caller to the docker group despite a spoofed USER"
[[ -f $reboot_flag ]] || fail "setup flags a reboot"
[[ -f $reboot_called ]] || fail "setup reboots when the prompt is confirmed"
pass "setup adds the group, flags a reboot, and reboots on confirm"
