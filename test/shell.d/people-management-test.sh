#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# --- PeopleModel.js unit tests ---

run_node_test <<'JS'
const model = requireFromRoot('shell/plugins/panels/people/PeopleModel.js')

const alice = { name: 'alice', since: 1700000000, admin: true }
const bob = { name: 'bob', since: 0, admin: false }
const carol = { name: 'carol', since: 1700000100, admin: true }

const cases = [
  [alice, 'alice', 1, 'changePassword', 'lastAdmin', 'last admin managing self'],
  [alice, 'alice', 2, 'changePassword', 'selfAdmin', 'co-admin managing self'],
  [bob,   'alice', 1, 'makeAdmin,changePassword,delete', '', 'admin managing standard user'],
  [carol, 'alice', 2, 'makeStandard,changePassword,delete', '', 'co-admin managing another admin'],
  [alice, 'carol', 1, 'changePassword', 'lastAdmin', 'cannot delete or demote last admin'],
]
for (const [person, me, admins, wantIds, wantNote, label] of cases) {
  const actions = model.manageActions(person, me, admins)
  assertEqual(actions.map(a => a.id).join(','), wantIds, `${label}: actions`)
  assertEqual(model.manageNoteKind(person, me, admins), wantNote, `${label}: note`)
}

const bobActions = model.manageActions(bob, 'alice', 1)
assertEqual(bobActions[0].args.join(' '), 'omarchy-user-role bob --admin', 'promote args')
assertEqual(bobActions[2].urgent, true, 'delete is urgent')
assertEqual(bobActions[2].args.join(' '), 'omarchy-user-delete bob', 'delete args')

const carolActions = model.manageActions(carol, 'alice', 2)
assertEqual(model.resolveActionId(bobActions, 'makeAdmin'), 'makeAdmin', 'keeps action ID when present')
assertEqual(model.resolveActionId(carolActions, 'makeAdmin'), '', 'clears action ID when replaced')
assertEqual(model.stepActionId(bobActions, '', 1), 'makeAdmin', 'step down from empty selects first')
assertEqual(model.stepActionId(bobActions, 'makeAdmin', 1), 'changePassword', 'step down advances')
assertEqual(model.stepActionId(bobActions, 'delete', 1), 'delete', 'step down clamps')
assertEqual(model.stepActionId(bobActions, 'delete', -1), 'changePassword', 'step up moves back')
JS

pass "PeopleModel.js action matrix, notes, and action-ID stability"

# --- Shared mock dispatcher for CLI and helper integration tests ---

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

mock_bin="$tmpdir/bin"
state="$tmpdir/state"
mkdir -p "$mock_bin" "$state"

write_users() {
  # lines of "name:uid:groups[:primary_group[:passwd_status[:shadow_expire]]]"
  printf '%s\n' "$@" >"$state/users"
  awk -F: '{ printf "%s:$y$j9T$fakehash:19000:0:99999:7::%s:\n", $1, $6 }' "$state/users" >"$state/shadow"
  chmod 600 "$state/shadow"
}

cat >"$mock_bin/_dispatch" <<SH
#!/bin/bash
cmd=\${0##*/}
case "\$cmd" in
  omarchy-user-list) cut -d: -f1 "$state/users" ;;
  omarchy-user-desktops) [[ -f "$state/desktops" ]] && cat "$state/desktops" || true ;;
  loginctl) [[ \$1 == "show-session" ]] && echo "Thu 2026-01-01 12:00:00 UTC" ;;
  id)
    case "\${1:-}" in
      -un) [[ -n \${2:-} ]] && awk -F: -v uid="\$2" '\$2 == uid { print \$1; exit }' "$state/users" || printf '%s\n' "\${MOCK_ME:-alice}" ;;
      -u)  awk -F: -v u="\${2:-\${MOCK_ME:-alice}}" '\$1 == u { print \$2; exit }' "$state/users" ;;
      -gn) awk -F: -v u="\${2:-\${MOCK_ME:-alice}}" '\$1 == u { print (\$4 != "" ? \$4 : \$1); exit }' "$state/users" ;;
      -nG)
        if (( \$# == 1 )) && [[ -n \${MOCK_SESSION_GROUPS:-} ]]; then
          printf '%s\n' "\$MOCK_SESSION_GROUPS"
        else
          out=\$(awk -F: -v u="\${2:-\${MOCK_ME:-alice}}" '\$1 == u { print \$3; exit }' "$state/users")
          [[ -n \$out ]] && printf '%s\n' "\$out" || exit 1
        fi
        ;;
      *) exec /usr/bin/id "\$@" ;;
    esac
    ;;
  omarchy-i18n)
    key=\$1; shift
    (( \$# )) && printf '%s(%s)\n' "\$key" "\$*" || printf '%s\n' "\$key"
    ;;
  omarchy-notification-send) printf '%s\n' "\$*" >>"$state/notifications"; echo 42 ;;
  omarchy-menu-select)
    printf '%s\n' "\$*" >"$state/menu-select"
    shift # prompt
    [[ -n \${MOCK_CHOOSE:-} ]] || exit 1
    for opt in "\$@"; do
      if [[ \$opt == "\$MOCK_CHOOSE" ]]; then
        printf '%s\n' "\$opt"
        exit 0
      fi
    done
    echo "MOCK_CHOOSE '\$MOCK_CHOOSE' not among options: \$*" >&2
    exit 99
    ;;
  omarchy-menu-input)
    printf '%s\n' "\$*" >"$state/input-args"
    printf '%s\n' "\${MOCK_PASSWORD:-secret}"
    ;;
  setsid) shift; exec "\$@" ;;
  sudo)
    if [[ \${1:-} == "-l" && \${2:-} == "-U" ]]; then
      target=\$3
      if [[ -f "$state/sudo-error" ]]; then
        cat "$state/sudo-error" >&2
        exit 1
      fi
      printf 'User %s may run the following commands on test:\n' "\$target"
      printf '    (root) NOPASSWD: /usr/bin/omarchy-login-screen ""\n'
      if [[ \$target != "nobody" ]]; then
        groups=\$(awk -F: -v u="\$target" '\$1 == u { print \$3; exit }' "$state/users")
        [[ " \$groups " != *" wheel "* ]] || printf '    (ALL : ALL) ALL\n'
        [[ ! -f "$tmpdir/helper/sudoers.d/12_\${target}_inc" ]] || printf '    (ALL) ALL\\n'
        [[ ! -f "$state/sudo-extra-\$target" ]] || cat "$state/sudo-extra-\$target"
      fi
      exit 0
    fi
    while [[ \$# -gt 0 ]]; do
      case "\$1" in
        -S) shift ;;
        -p) shift 2 ;;
        -v) IFS= read -r pw || exit 1; [[ \$pw == "secret" ]]; exit \$? ;;
        *) break ;;
      esac
    done
    printf '%s\n' "\$*" >>"$state/sudo-calls"
    ;;
  omarchy-sudo-prompt)
    printf '%s|%s\n' "\${OMARCHY_SUDO_REASON:-}" "\$*" >>"$state/sudo-prompt-calls"
    exit "\${MOCK_SUDO_PROMPT_RC:-0}"
    ;;
  omarchy-user-password | omarchy-user-role | omarchy-user-delete)
    printf '%s %s\n' "\${cmd#omarchy-user-}" "\$*" >>"$state/exec-calls"
    ;;
  omarchy-login-match)
    IFS= read -r pw || true
    [[ \$pw == "secret" ]] && printf '%s\n' "\${MOCK_CALLER:-alice}"
    ;;
  findmnt) echo "/dev/fake0" ;;
  lsblk) echo "/dev/fake0 part ext4" ;;
  usermod)
    printf 'usermod %s\n' "\$*" >>"$state/cmds"
    if [[ \$1 == "-aG" ]]; then
      awk -F: -v OFS=: -v u="\$3" -v groups="\$2" '
        \$1 == u {
          n = split(groups, list, ",")
          for (i = 1; i <= n; i++) if (!index(" " \$3 " ", " " list[i] " ")) \$3 = \$3 " " list[i]
        }
        { print }
      ' \
        "$state/users" >"$state/users.tmp" && mv "$state/users.tmp" "$state/users"
    fi
    ;;
  gpasswd)
    printf 'gpasswd %s\n' "\$*" >>"$state/cmds"
    if [[ \$1 == "-d" ]]; then
      awk -F: -v OFS=: -v u="\$2" -v g="\$3" '\$1 == u { gsub("(^| )" g "( |$)", " ", \$3); gsub(/^ +| +$/, "", \$3) } { print }' \
        "$state/users" >"$state/users.tmp" && mv "$state/users.tmp" "$state/users"
    fi
    ;;
  passwd)
    if [[ \$1 == "-S" ]]; then
      if [[ \$2 == "root" ]]; then
        echo "root P 2026-01-01 0 99999 7 -1"
      else
        st=\$(awk -F: -v u="\$2" '\$1 == u { print (\$5 != "" ? \$5 : "P"); exit }' "$state/users")
        [[ \$st != "ERR" ]] || exit 1
        printf '%s %s 2026-01-01 0 99999 7 -1\n' "\$2" "\${st:-P}"
      fi
    fi
    ;;
  chpasswd) [[ ! -e "$state/fail-chpasswd" ]] && printf '%s:%s\n' "\${1:-plain}" "\$(cat)" >>"$state/chpasswd" ;;
esac
SH
chmod +x "$mock_bin/_dispatch"

for tool in omarchy-user-list omarchy-user-desktops loginctl id omarchy-i18n \
  omarchy-notification-send omarchy-menu-select omarchy-menu-input omarchy-sudo-prompt setsid sudo \
  omarchy-user-password omarchy-user-role omarchy-user-delete \
  omarchy-login-match findmnt lsblk usermod gpasswd passwd chpasswd; do
  ln -s _dispatch "$mock_bin/$tool"
done

run_cli() {
  local cmd=$1; shift
  PATH="$mock_bin:$PATH" "$ROOT/bin/$cmd" "$@" </dev/null
}

# 1. omarchy-user-status reports configured roles and session-gated admin eligibility
write_users "alice:1000:alice wheel" "bob:1001:bob"
echo "1 1000 alice" >"$state/desktops"
status_json=$(MOCK_ME=alice run_cli omarchy-user-status)
jq -e '.admin == true and (.people | map(select(.name=="alice" and .admin)) | length == 1) and (.people | map(select(.name=="bob" and (.admin | not))) | length == 1)' <<<"$status_json" >/dev/null ||
  fail "omarchy-user-status reports admin roles" "$status_json"

pending=$(MOCK_ME=alice MOCK_SESSION_GROUPS=alice run_cli omarchy-user-status)
jq -e '(.admin == false) and any(.people[]; .name == "alice" and .admin)' <<<"$pending" >/dev/null ||
  fail "promoted account waits for fresh session to manage users" "$pending"
pass "omarchy-user-status reports roles and session-gated admin"

# 2. CLI upfront guards and contextual prompts
: >"$state/notifications"; : >"$state/sudo-calls"
! MOCK_ME=alice run_cli omarchy-user-delete alice || fail "delete refuses self"
grep -q "users.deleteSelf" "$state/notifications" || fail "delete reports deleteSelf"
[[ ! -s $state/sudo-calls ]] || fail "delete does not invoke sudo on self"

: >"$state/notifications"
! MOCK_ME=bob run_cli omarchy-user-delete alice || fail "delete refuses non-admin"
grep -q "users.adminRequired" "$state/notifications" || fail "delete reports adminRequired"
! MOCK_ME=alice run_cli omarchy-user-delete bob extra 2>/dev/null || fail "delete rejects extra args"

: >"$state/notifications"; : >"$state/sudo-calls"
! MOCK_ME=alice run_cli omarchy-user-role alice --standard || fail "role refuses self-demotion"
grep -q "users.demoteSelf" "$state/notifications" || fail "role reports demoteSelf"
! MOCK_ME=alice run_cli omarchy-user-role bob --admin --standard 2>/dev/null || fail "role rejects extra args"

# Test both the desktop pkexec path (against a copy whose helper check points
# at this checkout) and the terminal/dev-link sudo fallback path.
sed "s|/usr/bin/omarchy-user-helper|$ROOT/bin/omarchy-user-helper|g" \
  "$ROOT/bin/omarchy-user-role" >"$tmpdir/omarchy-user-role"
chmod +x "$tmpdir/omarchy-user-role"

for pair in "bob:--admin:makeAdminReason" "bob:--standard:makeStandardReason"; do
  IFS=: read -r target flag key <<<"$pair"
  [[ $flag == "--standard" ]] && write_users "alice:1000:alice wheel" "bob:1001:bob wheel"
  : >"$state/sudo-prompt-calls"
  MOCK_ME=alice WAYLAND_DISPLAY=wayland-1 XDG_RUNTIME_DIR="$tmpdir" PATH="$mock_bin:$PATH" \
    "$tmpdir/omarchy-user-role" "$target" "$flag" </dev/null
  grep -qxF "users.$key($target)|$ROOT/bin/omarchy-user-helper role $target $flag" "$state/sudo-prompt-calls" ||
    fail "role $flag elevates through omarchy-sudo-prompt with reason" "$(cat "$state/sudo-prompt-calls")"
  : >"$state/sudo-calls"
  MOCK_ME=alice WAYLAND_DISPLAY="" run_cli omarchy-user-role "$target" "$flag"
  grep -qxF "omarchy-user-helper role $target $flag" "$state/sudo-calls" ||
    fail "role $flag falls back to sudo without Wayland" "$(cat "$state/sudo-calls")"
done

: >"$state/notifications"
rc=0
MOCK_ME=alice WAYLAND_DISPLAY=wayland-1 XDG_RUNTIME_DIR="$tmpdir" MOCK_SUDO_PROMPT_RC=126 PATH="$mock_bin:$PATH" \
  "$tmpdir/omarchy-user-role" bob --standard </dev/null || rc=$?
[[ $rc == 126 && ! -s $state/notifications ]] || fail "dismissed pkexec dialog cancels silently"
pass "CLI guards, argument checks, pkexec elevation, and sudo fallback"

# 3. omarchy-user-manage options (mock strictly verifies offered choices)
write_users "alice:1000:alice wheel" "bob:1001:bob"
: >"$state/exec-calls"
MOCK_ME=alice run_cli omarchy-user-manage alice
grep -qxF "password alice" "$state/exec-calls" || fail "self-manage jumps to password"

: >"$state/exec-calls"
MOCK_ME=alice MOCK_CHOOSE="users.makeAdmin" run_cli omarchy-user-manage bob
grep -qxF "role bob --admin" "$state/exec-calls" || fail "manage standard dispatches makeAdmin"

write_users "alice:1000:alice wheel" "bob:1001:bob wheel"
: >"$state/exec-calls"
MOCK_ME=alice MOCK_CHOOSE="users.makeStandard" run_cli omarchy-user-manage bob
grep -qxF "role bob --standard" "$state/exec-calls" || fail "manage co-admin dispatches makeStandard"
pass "omarchy-user-manage menu options and dispatch"

# --- Privileged omarchy-user-helper enforcement ---

if ! unshare --user --map-root-user true 2>/dev/null; then
  skip "no unprivileged user namespace; skipping omarchy-user-helper root tests"
  exit 0
fi

helper_tmp="$tmpdir/helper"
sudoers_d="$helper_tmp/sudoers.d"
ts_dir="$helper_tmp/sudo-ts"
mkdir -p "$sudoers_d" "$ts_dir"
: >"$helper_tmp/sudoers"

sed -e "s|/etc/sudoers\.d|$sudoers_d|g" \
    -e "s|/etc/sudoers|$helper_tmp/sudoers|g" \
    -e "s|/run/lock/omarchy-user.lock|$helper_tmp/user.lock|g" \
    -e "s|/run/lock/omarchy-sudo-passwordless.lock|$helper_tmp/passwordless.lock|g" \
    -e "s|/run/sudo/ts|$ts_dir|g" \
    -e "s|/etc/shadow|$state/shadow|g" \
    -e "s|^export PATH=.*|export PATH=\"$mock_bin:/usr/local/sbin:/usr/local/bin:/usr/bin\"|" \
    "$ROOT/bin/omarchy-user-helper" >"$helper_tmp/omarchy-user-helper"
chmod +x "$helper_tmp/omarchy-user-helper"

run_helper() {
  local uid=$1 name=$2; shift 2
  if [[ $1 == "role" ]]; then
    # Polkit 127+ exports SUDO_UID alongside PKEXEC_UID; verify both together.
    PKEXEC_UID="$uid" SUDO_UID="$uid" MOCK_CALLER="$name" \
      unshare --user --map-root-user /bin/bash "$helper_tmp/omarchy-user-helper" "$@" </dev/null
  else
    printf 'secret\n\n' | SUDO_UID="$uid" MOCK_CALLER="$name" \
      unshare --user --map-root-user /bin/bash "$helper_tmp/omarchy-user-helper" "$@"
  fi
}

assert_helper_refuses() {
  local pattern=$1 uid=$2 name=$3; shift 3
  local err
  if err=$(run_helper "$uid" "$name" "$@" 2>&1); then
    fail "helper must refuse: $*"
  fi
  grep -qiE "$pattern" <<<"$err" || fail "helper error for '$*' matches /$pattern/" "got: $err"
}

# Promote creates 00-omarchy-wheel (0:0 440) and repairs malformed file on retry
write_users "alice:1000:alice wheel" "bob:1001:bob"
: >"$state/cmds"
run_helper 1000 alice role bob --admin
[[ $(stat -c '%a' "$sudoers_d/00-omarchy-wheel") == "440" && $(<"$sudoers_d/00-omarchy-wheel") == "%wheel ALL=(ALL:ALL) ALL" ]] ||
  fail "promote creates 0440 00-omarchy-wheel"
chmod 644 "$sudoers_d/00-omarchy-wheel" && printf '# broken\n' >"$sudoers_d/00-omarchy-wheel"
run_helper 1000 alice role bob --admin
[[ $(stat -c '%a' "$sudoers_d/00-omarchy-wheel") == "440" && $(<"$sudoers_d/00-omarchy-wheel") == "%wheel ALL=(ALL:ALL) ALL" ]] ||
  fail "retry repairs malformed 00-omarchy-wheel"

# Demote removes archinstall owner rule, nopasswd drop-ins, ts, docker, wheel, and rotates root
write_users "alice:1000:alice wheel" "bob:1001:bob wheel docker"
printf 'bob ALL=(ALL) ALL\n' >"$sudoers_d/12_bob"
chmod 440 "$sudoers_d/12_bob"
touch "$sudoers_d/99-omarchy-nopasswd-1001" "$sudoers_d/99-omarchy-permanent-nopasswd-1001" "$ts_dir/bob"
: >"$state/chpasswd"; : >"$state/cmds"
run_helper 1000 alice role bob --standard
[[ ! -e $sudoers_d/12_bob && ! -e $sudoers_d/99-omarchy-nopasswd-1001 && ! -e $sudoers_d/99-omarchy-permanent-nopasswd-1001 && ! -e $ts_dir/bob ]] ||
  fail "removes installer owner rule, nopasswd drop-ins, and sudo timestamp"
grep -qxF "gpasswd -d bob docker" "$state/cmds" || fail "drops docker membership"
grep -qxF "gpasswd -d bob wheel" "$state/cmds" || fail "drops wheel membership"
grep -qxF -- '-e:root:$y$j9T$fakehash' "$state/chpasswd" || fail "rotates unlocked root password from caller shadow hash"

# Unchanged standard role leaves root password alone
: >"$state/chpasswd"
run_helper 1000 alice role bob --standard
[[ ! -s $state/chpasswd ]] || fail "unchanged standard role must not rotate root password"

# gost-yescrypt ($gy$) hashes are also accepted for pkexec root rotation, and
# sudo-invoked role changes still require the caller's password on stdin.
write_users "alice:1000:alice wheel" "bob:1001:bob wheel"
sed -i 's/\$y\$j9T\$fakehash/$gy$j9T$gosthash/' "$state/shadow"
: >"$state/chpasswd"
run_helper 1000 alice role bob --standard
grep -qxF -- '-e:root:$gy$j9T$gosthash' "$state/chpasswd" || fail "accepts gost-yescrypt caller shadow hash"

write_users "alice:1000:alice wheel" "bob:1001:bob"
if err=$(SUDO_UID=1000 MOCK_CALLER=alice unshare --user --map-root-user /bin/bash "$helper_tmp/omarchy-user-helper" role bob --admin </dev/null 2>&1); then
  fail "sudo-invoked role must still require password on stdin"
fi
grep -qi "your password" <<<"$err" || fail "sudo-invoked role rejects missing password" "$err"

# A failed password rotation leaves the administrator's original groups intact.
write_users "alice:1000:alice wheel" "bob:1001:bob wheel docker"
touch "$state/fail-chpasswd"
if run_helper 1000 alice role bob --standard; then fail "demotion must fail when chpasswd fails"; fi
rm -f "$state/fail-chpasswd"
grep -qxF "bob:1001:bob wheel docker" "$state/users" || fail "restore wheel and docker after failed demotion"

# Custom sudoers grant detected by sudo -l -U rolls back wheel AND installer drop-in
write_users "alice:1000:alice wheel" "bob:1001:bob wheel"
printf 'bob ALL=(ALL) ALL\n' >"$sudoers_d/12_bob"
chmod 440 "$sudoers_d/12_bob"
printf '    (ALL) /usr/bin/custom\n' >"$state/sudo-extra-bob"
assert_helper_refuses "custom sudoers rules" 1000 alice role bob --standard
[[ -f $sudoers_d/12_bob && $(<"$sudoers_d/12_bob") == "bob ALL=(ALL) ALL" ]] || fail "rolls back removed drop-in on custom sudoers"
grep -qxF "bob:1001:bob wheel" "$state/users" || fail "rolls back wheel membership on custom sudoers"

# Delete fails cleanly before locking account when custom sudoers remain
: >"$state/cmds"
assert_helper_refuses "custom sudoers rules" 1000 alice delete bob
if grep -q "usermod -L" "$state/cmds"; then
  fail "failed delete must not lock account" "$(cat "$state/cmds")"
fi
rm -f "$state/sudo-extra-bob" "$sudoers_d/12_bob"

# File with #include directive is NOT mistaken for an installer owner drop-in
write_users "alice:1000:alice wheel" "bob:1001:bob wheel"
printf '#include /etc/sudoers.extra\nbob ALL=(ALL) ALL\n' >"$sudoers_d/12_bob_inc"
chmod 440 "$sudoers_d/12_bob_inc"
assert_helper_refuses "custom sudoers rules" 1000 alice role bob --standard
[[ -f $sudoers_d/12_bob_inc ]] || fail "must not remove sudoers file containing #include"
rm -f "$sudoers_d/12_bob_inc"

# Broken sudo policy fails closed and rolls back wheel
write_users "alice:1000:alice wheel" "bob:1001:bob wheel"
printf 'sudo: parse error in /etc/sudoers\n' >"$state/sudo-error"
assert_helper_refuses "Could not verify sudo privileges" 1000 alice role bob --standard
grep -qxF "bob:1001:bob wheel" "$state/users" || fail "rolls back wheel when sudo inspection fails"
rm -f "$state/sudo-error"

# User named 'en' with omarchy-locale-generate succeeds cleanly
write_users "alice:1000:alice wheel" "en:1002:en wheel"
printf '%%wheel ALL=(root) NOPASSWD: /usr/bin/omarchy-locale-generate en\n' >"$sudoers_d/omarchy-locale-generate"
run_helper 1000 alice role en --standard
grep -qxF "en:1002:en" "$state/users" || fail "user 'en' demotes cleanly"
rm -f "$sudoers_d/omarchy-locale-generate"

write_users "alice:1000:alice wheel" "bob:1001:bob wheel"

# Self-demote, self-delete, locked/expired/error co-admin, primary wheel/docker, non-admin caller
assert_helper_refuses "another administrator" 1000 alice role alice --standard
assert_helper_refuses "delete yourself" 1000 alice delete alice

write_users "alice:1000:alice wheel:alice:L" "bob:1001:bob wheel:bob:P"
assert_helper_refuses "at least one administrator" 1000 alice role bob --standard
assert_helper_refuses "last administrator" 1000 alice delete bob

write_users "alice:1000:alice wheel:alice:P:1" "bob:1001:bob wheel:bob:P"
assert_helper_refuses "at least one administrator" 1000 alice role bob --standard

write_users "alice:1000:alice wheel:alice:ERR" "bob:1001:bob wheel:bob:P"
assert_helper_refuses "Could not inspect password status" 1000 alice role bob --standard

write_users "alice:1000:alice wheel:alice:P" "bob:1001:bob wheel:bob:P"
rm -f "$state/shadow"
assert_helper_refuses "Could not inspect account expiration" 1000 alice role bob --standard

write_users "alice:1000:alice wheel:alice:P" "bob:1001:wheel:wheel:P"
assert_helper_refuses "primary group" 1000 alice role bob --standard

write_users "alice:1000:alice wheel:alice:P" "bob:1001:bob wheel docker:docker:P"
assert_helper_refuses "primary group" 1000 alice role bob --standard

write_users "alice:1000:alice wheel" "bob:1001:bob"
assert_helper_refuses "Only an administrator" 1001 bob role bob --admin
assert_helper_refuses "Only an administrator" 1001 bob delete alice

pass "omarchy-user-helper role, delete, sudoers, and fail-closed last-admin enforcement"
