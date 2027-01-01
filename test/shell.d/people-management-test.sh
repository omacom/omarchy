#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# --- PeopleModel.js unit tests ---

run_node_test <<'JS'
const model = requireFromRoot('shell/plugins/panels/people/PeopleModel.js')

const alice = { name: 'alice', since: 1700000000, admin: true }
const bob = { name: 'bob', since: 0, admin: false }
const carol = { name: 'carol', since: 1700000100, admin: true }

const oneAdmin = [alice, bob]
const twoAdmins = [alice, bob, carol]

assertEqual(model.adminCount(oneAdmin), 1, 'counts single admin')
assertEqual(model.adminCount(twoAdmins), 2, 'counts multiple admins')
assertEqual(model.adminCount([]), 0, 'handles empty list')

assertEqual(model.findPerson(oneAdmin, 'bob').name, 'bob', 'finds person by name')
assertEqual(model.findPerson(oneAdmin, 'missing'), null, 'returns null when missing')
assertEqual(model.indexOfPerson(twoAdmins, 'carol'), 2, 'finds index of person')
assertEqual(model.indexOfPerson(twoAdmins, 'missing'), -1, 'returns -1 when missing')

assertEqual(model.isLastAdmin(alice, 1), true, 'single admin is last admin')
assertEqual(model.isLastAdmin(alice, 2), false, 'admin with co-admin is not last admin')
assertEqual(model.isLastAdmin(bob, 1), false, 'standard user is never last admin')

assertEqual(model.canPromote(bob), true, 'standard user can be promoted')
assertEqual(model.canPromote(alice), false, 'admin cannot be promoted')

assertEqual(model.canDemote(alice, 'alice', 2), false, 'admin cannot demote self')
assertEqual(model.canDemote(alice, 'carol', 1), false, 'last admin cannot be demoted')
assertEqual(model.canDemote(alice, 'carol', 2), true, 'admin can demote another admin when >1 admin')
assertEqual(model.canDemote(bob, 'alice', 2), false, 'standard user cannot be demoted')

assertEqual(model.canDelete(alice, 'alice', 2), false, 'cannot delete self')
assertEqual(model.canDelete(alice, 'carol', 1), false, 'cannot delete last admin')
assertEqual(model.canDelete(alice, 'carol', 2), true, 'can delete another admin when >1 admin')
assertEqual(model.canDelete(bob, 'alice', 1), true, 'can delete standard user even with 1 admin')

const ids = actions => actions.map(a => a.id).join(',')

assertEqual(
  ids(model.manageActions(alice, 'alice', 1)),
  'changePassword',
  'last admin managing self only sees changePassword'
)
assertEqual(
  ids(model.manageActions(bob, 'alice', 1)),
  'makeAdmin,changePassword,delete',
  'admin managing standard user sees makeAdmin, changePassword, delete'
)
assertEqual(
  ids(model.manageActions(alice, 'alice', 2)),
  'changePassword',
  'admin managing self with co-admin only sees changePassword (no self-demote or self-delete)'
)
assertEqual(
  ids(model.manageActions(carol, 'alice', 2)),
  'makeStandard,changePassword,delete',
  'admin managing another admin sees makeStandard, changePassword, delete'
)

assertEqual(model.manageNoteKind(alice, 'alice', 1), 'lastAdmin', 'last admin gets lastAdmin note')
assertEqual(model.manageNoteKind(alice, 'alice', 2), 'selfAdmin', 'co-admin managing self gets selfAdmin note')
assertEqual(model.manageNoteKind(bob, 'alice', 1), '', 'standard user gets no restriction note')

const bobActions = model.manageActions(bob, 'alice', 1)
assertEqual(bobActions[bobActions.length - 1].urgent, true, 'delete action is marked urgent')
assertEqual(bobActions[0].urgent, false, 'promote action is not urgent')

// Action-ID selection stability across refreshes (prevents slot-0 action swap)
const carolActions = model.manageActions(carol, 'alice', 2)
assertEqual(model.resolveActionId(bobActions, 'makeAdmin'), 'makeAdmin', 'keeps selected action when still present')
assertEqual(model.resolveActionId(carolActions, 'makeAdmin'), '', 'clears selection when selected action disappears')
assertEqual(model.stepActionId(bobActions, '', 1), 'makeAdmin', 'stepping down from cleared selection picks first')
assertEqual(model.stepActionId(bobActions, 'makeAdmin', 1), 'changePassword', 'stepping down advances by ID')
assertEqual(model.stepActionId(bobActions, 'changePassword', 1), 'delete', 'stepping down reaches delete')
assertEqual(model.stepActionId(bobActions, 'delete', 1), 'delete', 'stepping down clamps at end')
assertEqual(model.stepActionId(bobActions, 'delete', -1), 'changePassword', 'stepping up moves backward')
JS

pass "PeopleModel.js role, deletion, and action-ID rules"

# --- CLI integration tests with stubbed system boundaries ---

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

mock_bin="$tmpdir/bin"
state_dir="$tmpdir/state"
mkdir -p "$mock_bin" "$state_dir"

write_users_state() {
  # lines of "name:uid:groups[:primary_group[:passwd_status]]"
  printf '%s\n' "$@" >"$state_dir/users"
}

cat >"$mock_bin/omarchy-user-list" <<SH
#!/bin/bash
cut -d: -f1 "$state_dir/users"
SH

cat >"$mock_bin/omarchy-user-desktops" <<SH
#!/bin/bash
[[ -f "$state_dir/desktops" ]] && cat "$state_dir/desktops" || true
SH

cat >"$mock_bin/loginctl" <<'SH'
#!/bin/bash
if [[ $1 == "show-session" ]]; then
  echo "Thu 2026-01-01 12:00:00 UTC"
fi
SH

cat >"$mock_bin/id" <<SH
#!/bin/bash
case "\${1:-}" in
  -un)
    if [[ -n \${2:-} ]]; then
      awk -F: -v uid="\$2" '\$2 == uid { print \$1; exit }' "$state_dir/users"
    else
      printf '%s\n' "\${MOCK_ME:-alice}"
    fi
    ;;
  -u)
    target=\${2:-\${MOCK_ME:-alice}}
    awk -F: -v u="\$target" '\$1 == u { print \$2; exit }' "$state_dir/users"
    ;;
  -gn)
    target=\${2:-\${MOCK_ME:-alice}}
    awk -F: -v u="\$target" '\$1 == u { print (\$4 != "" ? \$4 : \$1); exit }' "$state_dir/users"
    ;;
  -nG)
    if (( \$# == 1 )) && [[ -n \${MOCK_SESSION_GROUPS:-} ]]; then
      echo "\$MOCK_SESSION_GROUPS"
      exit 0
    fi
    target=\${2:-\${MOCK_ME:-alice}}
    out=\$(awk -F: -v u="\$target" '\$1 == u { print \$3; exit }' "$state_dir/users")
    [[ -n \$out ]] || exit 1
    printf '%s\n' "\$out"
    ;;
  *)
    exec /usr/bin/id "\$@"
    ;;
esac
SH

cat >"$mock_bin/omarchy-i18n" <<'SH'
#!/bin/bash
key=$1
shift
if (( $# )); then
  printf '%s(%s)\n' "$key" "$*"
else
  printf '%s\n' "$key"
fi
SH

cat >"$mock_bin/omarchy-notification-send" <<SH
#!/bin/bash
printf '%s\n' "\$*" >>"$state_dir/notifications"
echo "42"
SH

cat >"$mock_bin/omarchy-menu-select" <<SH
#!/bin/bash
printf '%s\n' "\$*" >"$state_dir/menu-select"
if [[ -n \${MOCK_CHOOSE:-} ]]; then
  printf '%s\n' "\$MOCK_CHOOSE"
else
  exit 1
fi
SH

cat >"$mock_bin/omarchy-menu-input" <<SH
#!/bin/bash
printf '%s\n' "\$1" >"$state_dir/input-prompt"
printf '%s\n' "\${MOCK_PASSWORD:-secret}"
SH

cat >"$mock_bin/setsid" <<'SH'
#!/bin/bash
shift # -w
exec "$@"
SH

cat >"$mock_bin/sudo" <<SH
#!/bin/bash
while [[ \$# -gt 0 ]]; do
  case "\$1" in
    -S) shift ;;
    -p) shift 2 ;;
    -v)
      IFS= read -r pw || exit 1
      [[ \$pw == "secret" ]]
      exit \$?
      ;;
    *) break ;;
  esac
done
printf '%s\n' "\$*" >>"$state_dir/sudo-calls"
SH

cat >"$mock_bin/omarchy-user-password" <<SH
#!/bin/bash
printf 'password %s\n' "\$*" >>"$state_dir/exec-calls"
SH

cat >"$mock_bin/omarchy-user-role" <<SH
#!/bin/bash
printf 'role %s\n' "\$*" >>"$state_dir/exec-calls"
SH

cat >"$mock_bin/omarchy-user-delete" <<SH
#!/bin/bash
printf 'delete %s\n' "\$*" >>"$state_dir/exec-calls"
SH

cat >"$mock_bin/getent" <<SH
#!/bin/bash
if [[ \$1 == "passwd" ]]; then
  printf '%s:x:1001:1001::/home/%s:/bin/bash\n' "\$2" "\$2"
else
  exec /usr/bin/getent "\$@"
fi
SH

chmod +x "$mock_bin"/*

# 1. omarchy-user-status includes per-user admin flag and checks live NSS groups
write_users_state "alice:1000:alice wheel" "bob:1001:bob"
echo "1 1000 alice" >"$state_dir/desktops"
status_json=$(MOCK_ME=alice OMARCHY_PATH="$ROOT" PATH="$mock_bin:$PATH" "$ROOT/bin/omarchy-user-status")
[[ $(jq -r '.admin' <<<"$status_json") == "true" ]] || fail "omarchy-user-status reports admin=true for wheel user" "$status_json"
[[ $(jq -r '.people[] | select(.name=="alice") | .admin' <<<"$status_json") == "true" ]] || fail "alice is marked admin" "$status_json"
[[ $(jq -r '.people[] | select(.name=="bob") | .admin' <<<"$status_json") == "false" ]] || fail "bob is marked standard" "$status_json"

status_bob=$(MOCK_ME=bob OMARCHY_PATH="$ROOT" PATH="$mock_bin:$PATH" "$ROOT/bin/omarchy-user-status")
[[ $(jq -r '.admin' <<<"$status_bob") == "false" ]] || fail "omarchy-user-status reports admin=false for standard user" "$status_bob"
pending=$(MOCK_ME=alice MOCK_SESSION_GROUPS=alice OMARCHY_PATH="$ROOT" PATH="$mock_bin:$PATH" "$ROOT/bin/omarchy-user-status")
jq -e '(.admin == false) and any(.people[]; .name == "alice" and .admin)' <<<"$pending" >/dev/null ||
  fail "a promoted account shows its new role but waits for a fresh session to manage users" "$pending"
pass "omarchy-user-status reports admin roles"

# 2. omarchy-user-delete refuses self, non-admin caller, and extra args before prompting
: >"$state_dir/notifications"
: >"$state_dir/sudo-calls"
if MOCK_ME=alice OMARCHY_PATH="$ROOT" PATH="$mock_bin:$PATH" "$ROOT/bin/omarchy-user-delete" alice </dev/null; then
  fail "omarchy-user-delete must refuse self-deletion"
fi
grep -q "users.deleteSelf" "$state_dir/notifications" || fail "omarchy-user-delete reports deleteSelf"
[[ ! -s $state_dir/sudo-calls ]] || fail "omarchy-user-delete must not call sudo on self-delete"

: >"$state_dir/notifications"
if MOCK_ME=bob OMARCHY_PATH="$ROOT" PATH="$mock_bin:$PATH" "$ROOT/bin/omarchy-user-delete" alice </dev/null; then
  fail "non-admin must not delete another user"
fi
grep -q "users.adminRequired" "$state_dir/notifications" || fail "non-admin delete reports adminRequired"

if MOCK_ME=alice OMARCHY_PATH="$ROOT" PATH="$mock_bin:$PATH" "$ROOT/bin/omarchy-user-delete" bob extra </dev/null 2>/dev/null; then
  fail "omarchy-user-delete must reject extra arguments"
fi
pass "omarchy-user-delete upfront guards"

# 3. omarchy-user-role refuses self-demote, extra args, promotes standard user with contextual prompt, demotes co-admin
write_users_state "alice:1000:alice wheel" "bob:1001:bob"
: >"$state_dir/notifications"
: >"$state_dir/sudo-calls"
if MOCK_ME=alice OMARCHY_PATH="$ROOT" PATH="$mock_bin:$PATH" "$ROOT/bin/omarchy-user-role" alice --standard </dev/null; then
  fail "omarchy-user-role must refuse self-demotion"
fi
grep -q "users.demoteSelf" "$state_dir/notifications" || fail "omarchy-user-role reports demoteSelf"
[[ ! -s $state_dir/sudo-calls ]] || fail "omarchy-user-role must not invoke sudo on self-demote"

if MOCK_ME=alice OMARCHY_PATH="$ROOT" PATH="$mock_bin:$PATH" "$ROOT/bin/omarchy-user-role" bob --admin --standard </dev/null 2>/dev/null; then
  fail "omarchy-user-role must reject extra arguments"
fi

: >"$state_dir/sudo-calls"
MOCK_ME=alice MOCK_PASSWORD=secret OMARCHY_PATH="$ROOT" PATH="$mock_bin:$PATH" \
  "$ROOT/bin/omarchy-user-role" bob --admin </dev/null
grep -qxF "omarchy-user-helper role bob --admin" "$state_dir/sudo-calls" ||
  fail "omarchy-user-role --admin invokes helper" "$(cat "$state_dir/sudo-calls")"
grep -qxF "users.confirmMakeAdmin(bob)" "$state_dir/input-prompt" ||
  fail "omarchy-user-role --admin names target and action in password prompt" "$(cat "$state_dir/input-prompt")"

write_users_state "alice:1000:alice wheel" "bob:1001:bob wheel"
: >"$state_dir/sudo-calls"
MOCK_ME=alice MOCK_PASSWORD=secret OMARCHY_PATH="$ROOT" PATH="$mock_bin:$PATH" \
  "$ROOT/bin/omarchy-user-role" bob --standard </dev/null
grep -qxF "omarchy-user-helper role bob --standard" "$state_dir/sudo-calls" ||
  fail "omarchy-user-role --standard invokes helper when >1 admin" "$(cat "$state_dir/sudo-calls")"
grep -qxF "users.confirmMakeStandard(bob)" "$state_dir/input-prompt" ||
  fail "omarchy-user-role --standard names target and action in password prompt" "$(cat "$state_dir/input-prompt")"
pass "omarchy-user-role upfront guards, contextual prompts, and helper dispatch"

# 4. omarchy-user-manage menu options and dispatch
write_users_state "alice:1000:alice wheel" "bob:1001:bob"
: >"$state_dir/exec-calls"
MOCK_ME=alice OMARCHY_PATH="$ROOT" PATH="$mock_bin:$PATH" "$ROOT/bin/omarchy-user-manage" alice </dev/null
grep -qxF "password alice" "$state_dir/exec-calls" ||
  fail "managing self jumps directly to password" "$(cat "$state_dir/exec-calls")"

: >"$state_dir/exec-calls"
MOCK_ME=alice MOCK_CHOOSE="users.makeAdmin" OMARCHY_PATH="$ROOT" PATH="$mock_bin:$PATH" \
  "$ROOT/bin/omarchy-user-manage" bob </dev/null
grep -qxF "role bob --admin" "$state_dir/exec-calls" ||
  fail "manage standard user dispatches makeAdmin" "$(cat "$state_dir/exec-calls")"
grep -q "users.delete" "$state_dir/menu-select" || fail "manage standard user offers delete"

write_users_state "alice:1000:alice wheel" "bob:1001:bob wheel"
: >"$state_dir/exec-calls"
MOCK_ME=alice OMARCHY_PATH="$ROOT" PATH="$mock_bin:$PATH" "$ROOT/bin/omarchy-user-manage" alice </dev/null
grep -qxF "password alice" "$state_dir/exec-calls" ||
  fail "co-admin managing self jumps to password (no self-demote or self-delete)" "$(cat "$state_dir/exec-calls")"

: >"$state_dir/exec-calls"
MOCK_ME=alice MOCK_CHOOSE="users.makeStandard" OMARCHY_PATH="$ROOT" PATH="$mock_bin:$PATH" \
  "$ROOT/bin/omarchy-user-manage" bob </dev/null
grep -qxF "role bob --standard" "$state_dir/exec-calls" ||
  fail "co-admin managing another admin dispatches makeStandard" "$(cat "$state_dir/exec-calls")"
grep -q "users.delete" "$state_dir/menu-select" || fail "co-admin managing another admin offers delete"
pass "omarchy-user-manage options and dispatch"

# --- Privileged omarchy-user-helper role, delete, and last-admin enforcement ---

if unshare --user --map-root-user true 2>/dev/null; then
  helper_tmp="$tmpdir/helper"
  helper_bin="$helper_tmp/bin"
  sudoers_d="$helper_tmp/sudoers.d"
  ts_dir="$helper_tmp/sudo-ts"
  mkdir -p "$helper_bin" "$sudoers_d" "$ts_dir"

  # Build a test copy of omarchy-user-helper using temp sudoers.d, lock, shadow, and sudo ts dirs.
  sed -e "s|/etc/sudoers.d|$sudoers_d|g" \
      -e "s|/run/lock/omarchy-user.lock|$helper_tmp/user.lock|g" \
      -e "s|/run/lock/omarchy-sudo-passwordless.lock|$helper_tmp/passwordless.lock|g" \
      -e "s|/run/sudo/ts|$ts_dir|g" \
      -e "s|/etc/shadow|$helper_tmp/shadow|g" \
      -e "s|^export PATH=.*|export PATH=\"$helper_bin:/usr/local/sbin:/usr/local/bin:/usr/bin\"|" \
      "$ROOT/bin/omarchy-user-helper" >"$helper_tmp/omarchy-user-helper"
  chmod +x "$helper_tmp/omarchy-user-helper"

  cp "$mock_bin/omarchy-user-list" "$mock_bin/id" "$helper_bin/"

  cat >"$helper_bin/omarchy-login-match" <<'SH'
#!/bin/bash
IFS= read -r pw || true
[[ $pw == "secret" ]] && printf '%s\n' "${MOCK_CALLER:-alice}"
SH

  cat >"$helper_bin/findmnt" <<'SH'
#!/bin/bash
echo "/dev/fake0"
SH

  cat >"$helper_bin/lsblk" <<'SH'
#!/bin/bash
echo "/dev/fake0 part ext4"
SH

  cat >"$helper_bin/usermod" <<SH
#!/bin/bash
printf 'usermod %s\n' "\$*" >>"$helper_tmp/cmds"
if [[ \$1 == "-aG" && \$2 == "wheel" ]]; then
  user=\$3
  awk -F: -v OFS=: -v u="\$user" '\$1 == u && \$3 !~ /(^| )wheel( |$)/ { \$3 = \$3 " wheel" } { print }' \
    "$state_dir/users" >"$state_dir/users.tmp" && mv "$state_dir/users.tmp" "$state_dir/users"
fi
SH

  cat >"$helper_bin/gpasswd" <<SH
#!/bin/bash
printf 'gpasswd %s\n' "\$*" >>"$helper_tmp/cmds"
if [[ \$1 == "-d" ]]; then
  user=\$2
  awk -F: -v OFS=: -v u="\$user" -v group="\$3" '\$1 == u { gsub("(^| )" group "( |$)", " ", \$3); gsub(/^ +| +$/, "", \$3) } { print }' \
    "$state_dir/users" >"$state_dir/users.tmp" && mv "$state_dir/users.tmp" "$state_dir/users"
fi
SH

  cat >"$helper_bin/passwd" <<SH
#!/bin/bash
if [[ \$1 == "-S" ]]; then
  if [[ \$2 == "root" ]]; then
    echo "root P 2026-01-01 0 99999 7 -1"
  else
    st=\$(awk -F: -v u="\$2" '\$1 == u { print (\$5 != "" ? \$5 : "P"); exit }' "$state_dir/users")
    printf '%s %s 2026-01-01 0 99999 7 -1\n' "\$2" "\${st:-P}"
  fi
fi
SH

  cat >"$helper_bin/chpasswd" <<SH
#!/bin/bash
cat >>"$helper_tmp/chpasswd"
SH

  chmod +x "$helper_bin"/*

  run_helper() {
    local caller_uid=$1 caller_name=$2
    shift 2
    printf 'secret\n\n' | SUDO_UID="$caller_uid" MOCK_CALLER="$caller_name" \
      unshare --user --map-root-user /bin/bash "$helper_tmp/omarchy-user-helper" "$@"
  }

  # Promote bob -> adds wheel + creates 00-omarchy-wheel (0440)
  write_users_state "alice:1000:alice wheel" "bob:1001:bob"
  : >"$helper_tmp/cmds"
  run_helper 1000 alice role bob --admin
  [[ -f $sudoers_d/00-omarchy-wheel ]] || fail "promoting to admin creates 00-omarchy-wheel"
  [[ $(stat -c '%a' "$sudoers_d/00-omarchy-wheel") == "440" ]] ||
    fail "00-omarchy-wheel has mode 440" "$(stat -c '%a' "$sudoers_d/00-omarchy-wheel")"
  [[ $(<"$sudoers_d/00-omarchy-wheel") == "%wheel ALL=(ALL:ALL) ALL" ]] ||
    fail "00-omarchy-wheel grants %wheel" "$(<"$sudoers_d/00-omarchy-wheel")"
  grep -qxF "usermod -aG wheel bob" "$helper_tmp/cmds" || fail "usermod added bob to wheel"

  # Idempotent retry repairs malformed/missing 00-omarchy-wheel even when already in wheel
  chmod 644 "$sudoers_d/00-omarchy-wheel"
  printf '# broken\n' >"$sudoers_d/00-omarchy-wheel"
  run_helper 1000 alice role bob --admin
  [[ $(stat -c '%a' "$sudoers_d/00-omarchy-wheel") == "440" && $(<"$sudoers_d/00-omarchy-wheel") == "%wheel ALL=(ALL:ALL) ALL" ]] ||
    fail "retrying role --admin repairs malformed 00-omarchy-wheel"

  # Demote bob when 2 usable admins exist -> removes wheel, strips per-user sudoers + ts, rotates root pw
  printf 'bob ALL=(ALL:ALL) ALL\n' >"$sudoers_d/bob"
  chmod 440 "$sudoers_d/bob"
  touch "$sudoers_d/99-omarchy-nopasswd-1001" "$sudoers_d/99-omarchy-permanent-nopasswd-1001" "$ts_dir/bob"
  : >"$helper_tmp/chpasswd"
  run_helper 1000 alice role bob --standard
  grep -qxF "gpasswd -d bob wheel" "$helper_tmp/cmds" || fail "gpasswd removed bob from wheel"
  [[ ! -e $sudoers_d/99-omarchy-nopasswd-1001 && ! -e $sudoers_d/99-omarchy-permanent-nopasswd-1001 ]] ||
    fail "demoting removes nopasswd drop-ins"
  [[ ! -e $ts_dir/bob ]] || fail "demoting clears sudo timestamp cache"
  if grep -q '^bob ' "$sudoers_d/bob"; then
    fail "demoting removes per-user sudoers rule" "$(cat "$sudoers_d/bob")"
  fi
  grep -qxF "root:secret" "$helper_tmp/chpasswd" || fail "demoting another admin rotates unlocked root password"

  : >"$helper_tmp/chpasswd"
  run_helper 1000 alice role bob --standard
  [[ ! -s $helper_tmp/chpasswd ]] || fail "an unchanged standard role must leave the root password alone"

  write_users_state "alice:1000:alice wheel" "bob:1001:bob wheel docker"
  printf 'alice, bob ALL=(ALL:ALL) ALL\n' >"$sudoers_d/shared"
  if run_helper 1000 alice role bob --standard 2>"$helper_tmp/error"; then
    fail "a shared grant needs manual review before demotion"
  fi
  grep -qxF "bob:1001:bob wheel docker" "$state_dir/users" || fail "a failed demotion must be retryable"
  grep -qxF "alice, bob ALL=(ALL:ALL) ALL" "$sudoers_d/shared" || fail "leave shared rules intact"
  printf '%s\n' 'bob ALL=(ALL:ALL) \' '  ALL' 'alice ALL=(ALL:ALL) ALL' >"$sudoers_d/shared"
  run_helper 1000 alice role bob --standard
  [[ $(<"$sudoers_d/shared") == "alice ALL=(ALL:ALL) ALL" ]] || fail "remove only the complete continued rule"
  grep -qxF "gpasswd -d bob docker" "$helper_tmp/cmds" || fail "demotion drops sudoless Docker"

  # Refuses self-demotion even when another admin exists
  write_users_state "alice:1000:alice wheel" "bob:1001:bob wheel"
  if err=$(run_helper 1000 alice role alice --standard 2>&1); then
    fail "helper must refuse self-demotion"
  fi
  grep -q "another administrator" <<<"$err" || fail "self-demotion error explains why" "$err"

  # Refuses demoting bob when caller (alice) is locked (leaving zero usable admins)
  write_users_state "alice:1000:alice wheel:alice:L" "bob:1001:bob wheel:bob:P"
  if err=$(run_helper 1000 alice role bob --standard 2>&1); then
    fail "helper must refuse demoting the only usable admin"
  fi
  grep -q "at least one administrator" <<<"$err" || fail "locked co-admin does not satisfy last-admin guarantee" "$err"

  # Refuses deleting the only usable admin
  if err=$(run_helper 1000 alice delete bob 2>&1); then
    fail "helper must refuse deleting the only usable admin"
  fi
  grep -q "last administrator" <<<"$err" || fail "helper delete explains last-admin refusal" "$err"

  # Refuses self-deletion in helper
  write_users_state "alice:1000:alice wheel" "bob:1001:bob wheel"
  if err=$(run_helper 1000 alice delete alice 2>&1); then
    fail "helper must refuse self-deletion"
  fi
  grep -q "delete yourself" <<<"$err" || fail "helper delete explains self-deletion refusal" "$err"

  # Refuses demoting account whose primary group is wheel
  write_users_state "alice:1000:alice wheel:alice:P" "bob:1001:wheel:wheel:P"
  if err=$(run_helper 1000 alice role bob --standard 2>&1); then
    fail "helper must refuse demoting account with wheel as primary group"
  fi
  grep -q "primary group" <<<"$err" || fail "primary wheel group error explains why" "$err"

  # Refuses non-admin caller for role and delete
  write_users_state "alice:1000:alice wheel" "bob:1001:bob"
  if err=$(run_helper 1001 bob role bob --admin 2>&1); then
    fail "helper must refuse non-admin role change"
  fi
  grep -q "Only an administrator" <<<"$err" || fail "non-admin error explains why" "$err"

  if err=$(run_helper 1001 bob delete alice 2>&1); then
    fail "helper must refuse non-admin delete"
  fi
  grep -q "Only an administrator" <<<"$err" || fail "non-admin delete error explains why" "$err"

  pass "omarchy-user-helper role, delete, sudoers, and last-admin enforcement"
else
  skip "no unprivileged user namespace; skipping omarchy-user-helper root tests"
fi
