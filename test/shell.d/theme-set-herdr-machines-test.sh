#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

SYNC_TEST=$(mktemp -d)
trap 'rm -rf "$SYNC_TEST"' EXIT

fallback_home="$SYNC_TEST/fallback-home"
fallback_bin="$SYNC_TEST/fallback-bin"
mkdir -p "$fallback_home" "$fallback_bin" "$fallback_home/.config/herdr-app"
mkdir -p "$fallback_home/.local/state/omarchy/toggles"
touch "$fallback_home/.local/state/omarchy/toggles/herdr-theme-sync"
printf '#!/bin/bash\nexit 0\n' >"$fallback_bin/herdr"
printf '#!/bin/bash\nexit 1\n' >"$fallback_bin/omarchy-toggle-enabled"
chmod +x "$fallback_bin/herdr" "$fallback_bin/omarchy-toggle-enabled"
env -u XDG_RUNTIME_DIR HOME="$fallback_home" PATH="$fallback_bin:$PATH" \
  bash "$ROOT/bin/omarchy-theme-set-herdr-machines" >/dev/null
[[ -e $fallback_home/.local/state/omarchy/omarchy-theme-set-herdr-machines.lock && ! -L $fallback_home/.local/state/omarchy/omarchy-theme-set-herdr-machines.lock ]] ||
  fail "herdr machine sync lock is kept in the private state dir"
env -u XDG_RUNTIME_DIR HOME="$fallback_home" T3CODE_HOME="$fallback_home/.t3" HERDR_APP_HOME="$fallback_home/.config/herdr-app" PATH="$fallback_bin:$PATH" \
  bash "$ROOT/bin/omarchy-theme-set-herdr-app" >/dev/null
[[ -e $fallback_home/.local/state/omarchy/omarchy-theme-set.lock && ! -L $fallback_home/.local/state/omarchy/omarchy-theme-set.lock ]] ||
  fail "herdr app theme lock is kept in the private state dir"
pass "herdr theme locks stay out of /tmp"

# Every caller waits for the same private lock when no runtime dir is set.
mkdir -p "$fallback_home/.config/omarchy/themes/lock-test"
touch "$SYNC_TEST/background.png"
exec 8>"$fallback_home/.local/state/omarchy/omarchy-theme-set.lock"
flock 8
mkdir -p "$fallback_home/.t3/userdata"
for command in omarchy-theme-set omarchy-theme-bg-set omarchy-theme-set-herdr-app omarchy-theme-set-t3code omarchy-hyprland-window-transparency; do
  case $command in
    omarchy-theme-bg-set) arguments=("$SYNC_TEST/background.png") ;;
    omarchy-theme-set-herdr-app|omarchy-theme-set-t3code) arguments=() ;;
    omarchy-hyprland-window-transparency) arguments=(transparent) ;;
    *) arguments=(lock-test) ;;
  esac
  set +e
  env -u XDG_RUNTIME_DIR HOME="$fallback_home" T3CODE_HOME="$fallback_home/.t3" HERDR_APP_HOME="$fallback_home/.config/herdr-app" \
    OMARCHY_THEME_OFFLINE=1 PATH="$fallback_bin:$ROOT/bin:$PATH" \
    timeout 0.3 bash "$ROOT/bin/$command" "${arguments[@]}" 8>&- >"$SYNC_TEST/blocked" 2>&1
  status=$?
  set -e
  (( status == 124 )) || fail "$command waits for the private theme lock" "$(cat "$SYNC_TEST/blocked")"
  [[ ! -e $fallback_home/.local/state/omarchy/current ]] || fail "a blocked caller does not stage a theme"
done
flock -u 8
exec 8>&-
pass "theme setters and Herdr share the private fallback lock"

# Without a runtime dir the socket path would overrun the Unix limit, so ssh does not multiplex.
mkdir -p "$fallback_home/.local/state/omarchy/current"
printf 'demo\n' >"$fallback_home/.local/state/omarchy/current/theme.name"
printf '#!/bin/bash\nprintf "1\\tpeer\\tpeer\\tdefault\\tenabled\\n"\n' >"$fallback_bin/herdr"
printf '#!/bin/bash\nexit 0\n' >"$fallback_bin/omarchy-toggle-enabled"
cat >"$fallback_bin/ssh" <<'SH'
#!/bin/bash
printf '%s\n' "$@" >"$HOME/ssh-options"
SH
chmod +x "$fallback_bin/ssh"
env -u XDG_RUNTIME_DIR -u OMARCHY_THEME_SYNC_FROM HOME="$fallback_home" PATH="$fallback_bin:$PATH" \
  bash "$ROOT/bin/omarchy-theme-set-herdr-machines" >/dev/null
grep -Fxq "peer" "$fallback_home/ssh-options" || fail "the machine is synced without a runtime dir"
! grep -q "^Control" "$fallback_home/ssh-options" || fail "no control socket is used without a runtime dir"
pass "enabled Herdr sync works without a runtime dir"
