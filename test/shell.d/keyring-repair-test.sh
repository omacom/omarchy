#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

repair="$ROOT/bin/omarchy-keyring-repair"
tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir" "${unit_test:-}"' EXIT

export OMARCHY_KEYRING_DIR="$tmpdir/keyrings"
autologin_conf="$tmpdir/autologin.conf"

# A password login has no SDDM autologin file. The repair must not touch a
# normal password-protected default keyring.
mkdir -p "$OMARCHY_KEYRING_DIR"
printf 'login\n' >"$OMARCHY_KEYRING_DIR/default"
printf 'GNUPG\x01encrypted-not-really' >"$OMARCHY_KEYRING_DIR/login.keyring"
cp -a "$OMARCHY_KEYRING_DIR/login.keyring" "$tmpdir/login.before"
OMARCHY_AUTOLOGIN_CONF="$tmpdir/missing-autologin.conf" "$repair"
cmp -s "$tmpdir/login.before" "$OMARCHY_KEYRING_DIR/login.keyring" ||
  fail "password login had its keyring rewritten"
[[ $(tr -d '[:space:]' <"$OMARCHY_KEYRING_DIR/default") == "login" ]] ||
  fail "password login had its default pointer moved"
pass "password login keeps a protected default keyring"

# Autologin for someone else must not touch this account's keyring either.
printf '[Autologin]\nUser=not-%s\nSession=omarchy.desktop\n' "$(id -un)" >"$autologin_conf"
OMARCHY_AUTOLOGIN_CONF="$autologin_conf" "$repair"
cmp -s "$tmpdir/login.before" "$OMARCHY_KEYRING_DIR/login.keyring" ||
  fail "another account's autologin had this keyring rewritten"
pass "autologin for another account keeps a protected default keyring"

printf '[Autologin]\nUser=%s\nSession=omarchy.desktop\n' "$(id -un)" >"$autologin_conf"
export OMARCHY_AUTOLOGIN_CONF="$autologin_conf"
rm -rf "$OMARCHY_KEYRING_DIR"
mkdir -p "$OMARCHY_KEYRING_DIR"

has_backup() {
  local prefix=$1
  local matches=("$OMARCHY_KEYRING_DIR"/"$prefix".broken-*)
  [[ -e ${matches[0]} ]]
}

# Healthy cleartext stub must be left alone.
cat >"$OMARCHY_KEYRING_DIR/Default_keyring.keyring" <<'EOF'
[keyring]
display-name=Default keyring
ctime=1
mtime=0
lock-on-idle=false
lock-after=false
EOF
printf 'Default_keyring\n' >"$OMARCHY_KEYRING_DIR/default"
cp -a "$OMARCHY_KEYRING_DIR/Default_keyring.keyring" "$tmpdir/before.keyring"

"$repair"

cmp -s "$tmpdir/before.keyring" "$OMARCHY_KEYRING_DIR/Default_keyring.keyring" ||
  fail "valid cleartext keyring was rewritten"
pass "valid cleartext keyring is left alone"

# Saved items and their attributes must survive repeated runs.
cat >>"$OMARCHY_KEYRING_DIR/Default_keyring.keyring" <<'EOF'

[1]
item-type=0
display-name=Example token
secret=example-secret
mtime=1
ctime=1

[1:attribute0]
name=xdg:schema
type=string
value=org.freedesktop.Secret.Generic
EOF
cp -a "$OMARCHY_KEYRING_DIR/Default_keyring.keyring" "$tmpdir/before.keyring"

"$repair"
"$repair"

cmp -s "$tmpdir/before.keyring" "$OMARCHY_KEYRING_DIR/Default_keyring.keyring" ||
  fail "keyring with saved items was rewritten"
[[ $(tr -d '[:space:]' <"$OMARCHY_KEYRING_DIR/default") == "Default_keyring" ]] ||
  fail "default pointer moved for a healthy keyring with saved items"
if has_backup Default_keyring.keyring; then
  fail "keyring with saved items was backed up"
fi
pass "keyring with saved items is preserved across repeated runs"

# Multi-line secret (the #12563 failure mode) must be backed up and replaced.
cat >"$OMARCHY_KEYRING_DIR/Default_keyring.keyring" <<'EOF'
[keyring]
display-name=Default keyring
ctime=1
mtime=0
lock-on-idle=false
lock-after=false

[1]
item-type=0
display-name=io.ente.auth/FlutterSecureStorage
secret={
  "auth_secret_key": "REDACTED",
  "key": "REDACTED"
}
mtime=1
ctime=1
EOF

"$repair"

has_backup Default_keyring.keyring ||
  fail "corrupt cleartext keyring was not backed up"
grep -Fq '[keyring]' "$OMARCHY_KEYRING_DIR/Default_keyring.keyring" ||
  fail "repaired keyring is missing the cleartext header"
if grep -Fq 'auth_secret_key' "$OMARCHY_KEYRING_DIR/Default_keyring.keyring"; then
  fail "corrupt multi-line secret survived repair"
fi
pass "corrupt multi-line cleartext keyring is replaced"

# Password-protected default (autologin dead-end): a deliberate choice and the
# replacement gnome-keyring creates are indistinguishable, so the repair must
# leave it alone and ask for an explicit --reset.
# Use a distinct name so this fixture stays valid on case-insensitive volumes
# (macOS) as well as on Arch.
printf 'login\n' >"$OMARCHY_KEYRING_DIR/default"
printf 'GNUPG\x01encrypted-not-really' >"$OMARCHY_KEYRING_DIR/login.keyring"
cp -a "$OMARCHY_KEYRING_DIR/login.keyring" "$tmpdir/login.before"

repair_output=$("$repair" 2>&1)

[[ $(tr -d '[:space:]' <"$OMARCHY_KEYRING_DIR/default") == "login" ]] ||
  fail "default pointer was moved away from a password-protected keyring"
cmp -s "$tmpdir/login.before" "$OMARCHY_KEYRING_DIR/login.keyring" ||
  fail "password-protected keyring was moved aside without consent"
if has_backup login.keyring; then
  fail "password-protected keyring was backed up without consent"
fi
[[ $repair_output == *"--reset"* ]] ||
  fail "repair does not tell the user how to opt in to the reset"
pass "password-protected default is left alone with reset guidance"

# An explicit --reset is consent: move the encrypted default aside and restore
# the passwordless default.
"$repair" --reset

[[ $(tr -d '[:space:]' <"$OMARCHY_KEYRING_DIR/default") == "Default_keyring" ]] ||
  fail "--reset did not point the default at the cleartext keyring"
has_backup login.keyring ||
  fail "--reset did not back up the password-protected keyring"
grep -Fq '[keyring]' "$OMARCHY_KEYRING_DIR/Default_keyring.keyring" ||
  fail "cleartext default keyring missing after --reset"
pass "--reset moves the protected keyring aside and restores cleartext"

service="$ROOT/default/systemd/user/omarchy-keyring-repair.service"
unit_test=$(mktemp -d)
mkdir -p "$unit_test/bin"
export EXPECTED_UNIT="$unit_test/config/systemd/user/omarchy-keyring-repair.service"
cat >"$unit_test/bin/systemctl" <<'SH'
#!/bin/bash
[[ -r $EXPECTED_UNIT && $* == '--user enable omarchy-keyring-repair.service' ]] ||
  exit 1
printf 'attempted\n' >"$EXPECTED_UNIT.log"
exit 1
SH
chmod +x "$unit_test/bin/systemctl"
OMARCHY_PATH="$ROOT" XDG_CONFIG_HOME="$unit_test/config" PATH="$unit_test/bin:$PATH" \
  "$ROOT/bin/omarchy-keyring-repair" --enable
cmp "$service" "$EXPECTED_UNIT" || fail "keyring repair installs the user unit"
[[ -f $EXPECTED_UNIT.log ]] || fail "keyring repair installs the unit before asking systemd to enable it"
[[ $(readlink "$unit_test/config/systemd/user/graphical-session-pre.target.wants/omarchy-keyring-repair.service") == "$EXPECTED_UNIT" ]] ||
  fail "keyring repair enables the installed unit when the user manager is unavailable"
pass "keyring repair installs and enables the user unit"
