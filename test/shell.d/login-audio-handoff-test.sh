#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

mock_bin="$tmpdir/bin"
state_dir="$tmpdir/state"
run_dir="$tmpdir/run"
mkdir -p "$mock_bin" "$state_dir" "$run_dir"

sed -e "s|^export PATH=.*|export PATH=\"$mock_bin:/usr/bin\"|" \
    -e "s|^run=/run/omarchy-login|run=\"$run_dir\"|" \
    -e "s|sleep 0\.2|true|" \
    "$ROOT/bin/omarchy-login-resume" >"$tmpdir/omarchy-login-resume"
chmod +x "$tmpdir/omarchy-login-resume"

# Extract restore_audio and the teardown status/stop logic verbatim from omarchy-login-screen.
{
  cat <<SH
#!/bin/bash
set -euo pipefail
export PATH="$mock_bin:/usr/bin"
run="$run_dir"
SUDO_UID=1003
SUDO_GID=1003
SUDO_USER=colt
vt=8
audio_marker="\$run/audio-\$SUDO_UID"
SH
  awk '
    /^mono_ms\(\)/,/^}$/ { print }
    /^ms_to_sec\(\)/,/^}$/ { print }
    /^user_systemctl\(\)/,/^}$/ { print }
    /^restore_audio\(\)/,/^}$/ { print }
  ' "$ROOT/bin/omarchy-login-screen"
  cat <<'SH'
case "${1:-}" in
  restore) restore_audio ;;
  teardown)
SH
  sed -n '/^  audio_deadline=/,/^  elif (( wp_rc != 0/{p}; /^  elif (( wp_rc != 0/{n;p;n;p}' "$ROOT/bin/omarchy-login-screen"
  cat <<'SH'
    ;;
esac
SH
} >"$tmpdir/screen-harness"
chmod +x "$tmpdir/screen-harness"

cat >"$mock_bin/_dispatch" <<SH
#!/bin/bash
cmd=\${0##*/}
case "\$cmd" in
  su) exit 0 ;;
  omarchy-user-desktops) echo "7 1003 colt" ;;
  id)
    case "\${1:-}" in
      -u) echo 1003 ;;
      -g) echo 1003 ;;
      *) exec /usr/bin/id "\$@" ;;
    esac
    ;;
  loginctl)
    case "\${1:-}" in
      activate) exit 0 ;;
      show-session) echo "Active=yes"; echo "State=active" ;;
    esac
    ;;
  systemctl)
    if [[ \${1:-} == "--user" ]]; then
      shift
      case "\${1:-}" in
        show)
          printf '%s\n%s\n' "\$(cat "$state_dir/wp_state")" "\$(cat "$state_dir/wp_job" 2>/dev/null || true)"
          exit 0
          ;;
        start)
          [[ ! -e $run_dir/back-1003 ]] || echo "back-already-present" >>"$state_dir/order_err"
          printf 'start %s\n' "\$*" >>"$state_dir/wp_calls"
          [[ ! -f "$state_dir/fail_start" ]] || exit 1
          exit 0
          ;;
        stop)
          printf 'stop %s\n' "\$*" >>"$state_dir/wp_calls"
          exit 0
          ;;
      esac
    fi
    exit 0
    ;;
  setpriv)
    while [[ \$# -gt 0 ]]; do
      case "\$1" in
        --reuid=*|--regid=*|--clear-groups) shift ;;
        *) break ;;
      esac
    done
    exec "\$@"
    ;;
  logger)
    printf '%s\n' "\$*" >>"$state_dir/logger"
    exit 0
    ;;
esac
SH
chmod +x "$mock_bin/_dispatch"
for tool in su omarchy-user-desktops id loginctl systemctl setpriv logger; do
  ln -s _dispatch "$mock_bin/$tool"
done

reset_state() {
  rm -rf "$state_dir"/* "$run_dir"/*
  : >"$state_dir/wp_calls"
  : >"$state_dir/logger"
  : >"$state_dir/order_err"
}

# 1. omarchy-login-resume queues start --no-block before publishing $back and clears marker.
reset_state
touch "$run_dir/audio-1003"
"$tmpdir/omarchy-login-resume" colt 9
[[ ! -e $run_dir/audio-1003 ]] || fail "resume clears audio marker after queuing start"
[[ -e $run_dir/back-1003 ]] || fail "resume publishes back marker"
[[ ! -s $state_dir/order_err ]] || fail "resume must queue audio start before publishing back marker"
(( $(wc -l <"$state_dir/wp_calls") == 1 )) || fail "resume queues start once" "$(cat "$state_dir/wp_calls")"
grep -q '^start start --no-block wireplumber\.service$' "$state_dir/wp_calls" || fail "resume calls start --no-block" "$(cat "$state_dir/wp_calls")"
pass "omarchy-login-resume queues WirePlumber start before unlock and clears marker"

# 2. Failed start preserves marker and logs so omarchy-login-screen can retry.
reset_state
touch "$run_dir/audio-1003" "$state_dir/fail_start"
"$tmpdir/omarchy-login-resume" colt 9
[[ -e $run_dir/audio-1003 ]] || fail "failed resume start preserves audio marker for fallback"
grep -q "failed to queue wireplumber.service start for uid 1003" "$state_dir/logger" || fail "logs failed resume start" "$(cat "$state_dir/logger")"

rm -f "$state_dir/fail_start" "$run_dir/back-1003"
: >"$state_dir/wp_calls"
"$tmpdir/screen-harness" restore
[[ ! -e $run_dir/audio-1003 ]] || fail "screen restore_audio clears marker after retry succeeds"
(( $(wc -l <"$state_dir/wp_calls") == 1 )) || fail "screen restore_audio queues start once" "$(cat "$state_dir/wp_calls")"
pass "failed start preserves marker and omarchy-login-screen fallback restores it"

# 3. Teardown stops WirePlumber and writes marker across active/transitioning
#    states and when an inactive unit has a queued start job, and skips idle inactive/failed.
for st in active activating reloading deactivating; do
  reset_state
  echo "$st" >"$state_dir/wp_state"
  "$tmpdir/screen-harness" teardown
  [[ -e $run_dir/audio-1003 ]] || fail "teardown writes marker when state=$st"
  grep -q '^stop stop --no-block wireplumber\.service$' "$state_dir/wp_calls" || fail "teardown stops unit when state=$st" "$(cat "$state_dir/wp_calls")"
done

reset_state
echo "inactive" >"$state_dir/wp_state"
echo "925" >"$state_dir/wp_job"
"$tmpdir/screen-harness" teardown
[[ -e $run_dir/audio-1003 ]] || fail "teardown writes marker when inactive unit has queued job"
grep -q '^stop stop --no-block wireplumber\.service$' "$state_dir/wp_calls" || fail "teardown cancels queued start job on inactive unit" "$(cat "$state_dir/wp_calls")"

for st in inactive failed; do
  reset_state
  echo "$st" >"$state_dir/wp_state"
  "$tmpdir/screen-harness" teardown
  [[ ! -e $run_dir/audio-1003 ]] || fail "teardown skips marker when state=$st and no job"
  [[ ! -s $state_dir/wp_calls ]] || fail "teardown does not stop unit when state=$st and no job" "$(cat "$state_dir/wp_calls")"
done
pass "teardown marks and stops active, transitioning, or job-queued states and skips idle inactive/failed"
