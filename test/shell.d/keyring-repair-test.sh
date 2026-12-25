#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

repair="$ROOT/bin/omarchy-keyring-repair"
tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

export OMARCHY_KEYRING_DIR="$tmpdir/keyrings"
mkdir -p "$OMARCHY_KEYRING_DIR"

assert_glib_secret() {
  local file=$1 group=$2 expected=$3
  python3 - "$file" "$group" "$expected" <<'PY'
import sys
import gi
gi.require_version("GLib", "2.0")
from gi.repository import GLib

kf = GLib.KeyFile()
kf.load_from_file(sys.argv[1], GLib.KeyFileFlags.KEEP_COMMENTS)
val = kf.get_string(sys.argv[2], "secret")
assert val == sys.argv[3], f"GLib mismatch: {val!r} != {sys.argv[3]!r}"
PY
}

assert_refused() {
  local file=$1 msg=$2
  local backup="$tmpdir/$(basename "$file").before"
  cp -a "$file" "$backup"
  ! "$repair" 2>/dev/null || fail "$msg"
  cmp -s "$backup" "$file" || fail "$file was modified despite refusal"
  rm -f "$file" "$backup"
}

# 1. Preserves valid cleartext keyrings without byte alteration
cat >"$OMARCHY_KEYRING_DIR/Default_keyring.keyring" <<'EOF'
# Standard Omarchy cleartext keyring
[keyring]
display-name=Default keyring
ctime=1700000000
mtime=1700000000

[1]
item-type=0
display-name=Valid Secret
secret=singleline_secret_value

# Separator comment before section 2
[2]
item-type=0
display-name=Second Valid Secret
secret=another_token

EOF

cp -a "$OMARCHY_KEYRING_DIR/Default_keyring.keyring" "$tmpdir/before.keyring"
"$repair"
cmp -s "$tmpdir/before.keyring" "$OMARCHY_KEYRING_DIR/Default_keyring.keyring" ||
  fail "valid cleartext keyring was altered"
pass "valid cleartext keyring is unmodified"

# 2. Repairs unescaped multiline secret in-place while keeping valid items byte-for-byte
cat >"$tmpdir/valid_item_1.snippet" <<'EOF'
[1]
item-type=0
display-name=Chromium Safe Storage
secret=C8aLYMkXBDnNoGLPjj/opg==
mtime=1700000000
ctime=1700000000

# Separator comment before corrupted section 2
EOF

cat >"$tmpdir/valid_item_3.snippet" <<'EOF'
[3]
item-type=0
display-name=Claude Safe Storage
secret=N6r6grCAlNU4IRv3ZhcX8Q==
mtime=1700000000
ctime=1700000000
EOF

printf '# Standard Omarchy cleartext keyring\n# Auto-generated during provisioning\n[keyring]\ndisplay-name=Default keyring\nctime=1700000000\nmtime=1700000000\n\n' >"$OMARCHY_KEYRING_DIR/Default_keyring.keyring"
cat "$tmpdir/valid_item_1.snippet" >>"$OMARCHY_KEYRING_DIR/Default_keyring.keyring"
printf '\n[2]\nitem-type=0\ndisplay-name=Complex Multiline Secret\nsecret=line1_val\r\nline2_with_equals=abc==\r\nline3_with_backslash\\slash\twith\ttab\nmtime=fake_metadata_payload\n\n# interior comment in secret\nline4_end\n#note at end of secret\n\nctime=1700000000\nmtime=1700000000\n\n[2:attribute0]\nname=service\ntype=string\nvalue=roundtrip_test\n\n' >>"$OMARCHY_KEYRING_DIR/Default_keyring.keyring"
cat "$tmpdir/valid_item_3.snippet" >>"$OMARCHY_KEYRING_DIR/Default_keyring.keyring"

"$repair"

grep -Fqz "$(cat "$tmpdir/valid_item_1.snippet")" "$OMARCHY_KEYRING_DIR/Default_keyring.keyring" ||
  fail "valid item 1 or its separator comment was mutated during repair"
grep -Fqz "$(cat "$tmpdir/valid_item_3.snippet")" "$OMARCHY_KEYRING_DIR/Default_keyring.keyring" ||
  fail "valid item 3 was mutated during repair"
grep -Fq 'secret=line1_val\r\nline2_with_equals=abc==\r\nline3_with_backslash\\slash\twith\ttab\nmtime=fake_metadata_payload\n\n# interior comment in secret\nline4_end\n#note at end of secret\n' "$OMARCHY_KEYRING_DIR/Default_keyring.keyring" ||
  fail "multiline secret was cut short or incorrectly escaped"
! grep -Fxq 'line2_with_equals=abc==' "$OMARCHY_KEYRING_DIR/Default_keyring.keyring" ||
  fail "bare continuation line remained in keyfile"
! grep -Fxq 'line4_end' "$OMARCHY_KEYRING_DIR/Default_keyring.keyring" ||
  fail "bare continuation line remained in keyfile"
pass "multiline secrets folded with zero data loss while preserving valid items"

# 3. Round-trip verification through GLib and gnome-keyring-daemon
EXPECTED_RAW=$'line1_val\r\nline2_with_equals=abc==\r\nline3_with_backslash\\slash\twith\ttab\nmtime=fake_metadata_payload\n\n# interior comment in secret\nline4_end\n#note at end of secret\n'
assert_glib_secret "$OMARCHY_KEYRING_DIR/Default_keyring.keyring" 2 "$EXPECTED_RAW"
pass "recovered secret bytes match via GLib GKeyFile parser"

if command -v dbus-run-session >/dev/null 2>&1 && command -v gnome-keyring-daemon >/dev/null 2>&1 && command -v secret-tool >/dev/null 2>&1; then
  cat >"$OMARCHY_KEYRING_DIR/default" <<'EOF'
Default_keyring
EOF
  runtime_tmp="$tmpdir/runtime"
  mkdir -p -m 0700 "$runtime_tmp"
  printf '%s' "$EXPECTED_RAW" >"$runtime_tmp/expected.txt"

  daemon_script='
    export XDG_DATA_HOME="$1"
    export XDG_RUNTIME_DIR="$2"
    unset GNOME_KEYRING_CONTROL
    gnome-keyring-daemon --daemonize --components=secrets
    secret-tool lookup service roundtrip_test >"$2/recovered.txt"
    cmp -s "$2/recovered.txt" "$2/expected.txt"
  '
  dbus-run-session bash -c "$daemon_script" -- "$tmpdir" "$runtime_tmp" ||
    fail "daemon round-trip through secret-tool failed"
  pass "recovered secret bytes match via live gnome-keyring-daemon and secret-tool"
else
  skip "recovered secret bytes match via live gnome-keyring-daemon and secret-tool: needs dbus-run-session, gnome-keyring-daemon, and secret-tool"
fi

# 4. Ambiguous corruption with trailing bare lines fails safely without replacing original file
cat >"$OMARCHY_KEYRING_DIR/ambiguous.keyring" <<'EOF'
[keyring]
display-name=Ambiguous Keyring

[1]
item-type=0
secret=val1
ctime=1700000000
unresolvable_dangling_bare_line
EOF
assert_refused "$OMARCHY_KEYRING_DIR/ambiguous.keyring" "repair should return nonzero on ambiguous corruption"
pass "ambiguous corruption halts safely without replacing file"

# 5. Ambiguous section boundaries ([payload] inside secret) are rejected before committing
cat >"$OMARCHY_KEYRING_DIR/ambig_section.keyring" <<'EOF'
[keyring]
display-name=Ambiguous Section Keyring

[1]
item-type=0
secret=first
second
[payload]
display-name=value
EOF
assert_refused "$OMARCHY_KEYRING_DIR/ambig_section.keyring" "repair should reject ambiguous section boundary"
pass "ambiguous section boundaries rejected without shortening secrets"

# 6. Encrypted binary keyrings remain untouched (#14913 compatibility)
printf 'GnomeKeyring\n\r\0\0encrypted_binary_payload' >"$OMARCHY_KEYRING_DIR/login.keyring"
cp -a "$OMARCHY_KEYRING_DIR/login.keyring" "$tmpdir/login.before"
"$repair"
cmp -s "$tmpdir/login.before" "$OMARCHY_KEYRING_DIR/login.keyring" ||
  fail "encrypted binary keyring was altered by repair script"
pass "encrypted keyrings remain untouched"

# 7. Missing directory exits 0 cleanly
export OMARCHY_KEYRING_DIR="$tmpdir/nonexistent"
"$repair" || fail "repair script failed on missing directory"
pass "missing keyring directory handled cleanly"

# 8. Read-only directory returns exit code 1 (skipped for root)
if (( EUID != 0 )); then
  ro_dir="$tmpdir/ro_keyrings"
  mkdir -p "$ro_dir"
  cat >"$ro_dir/corrupt.keyring" <<'EOF'
[keyring]
display-name=Corrupt
[1]
item-type=0
secret=val1
val2
EOF
  chmod 0555 "$ro_dir"
  export OMARCHY_KEYRING_DIR="$ro_dir"
  ! "$repair" 2>/dev/null || fail "repair script should exit nonzero when commit fails"
  chmod 0755 "$ro_dir"
  pass "failed repair returns nonzero exit code"
else
  skip "failed repair returns nonzero exit code: needs non-root user"
fi

# 9. CRLF line ending preservation and GLib verification
export OMARCHY_KEYRING_DIR="$tmpdir/keyrings"
mkdir -p "$OMARCHY_KEYRING_DIR"
rm -f "$OMARCHY_KEYRING_DIR"/*.keyring

crlf_file="$OMARCHY_KEYRING_DIR/crlf.keyring"
printf '[keyring]\r\ndisplay-name=CRLF Keyring\r\n\r\n[1]\r\nitem-type=0\r\ndisplay-name=CRLF Secret\r\nsecret=crlf_line1\r\ncrlf_line2\r\ncrlf_line3\r\nctime=1700000000\r\nmtime=1700000000\r\n' >"$crlf_file"
"$repair"
grep -Fq $'\r\n' "$crlf_file" || fail "CRLF keyring line endings were not preserved"
grep -Fq 'secret=crlf_line1\ncrlf_line2\ncrlf_line3' "$crlf_file" || fail "secret line contains extraneous carriage returns"
assert_glib_secret "$crlf_file" 1 $'crlf_line1\ncrlf_line2\ncrlf_line3'
rm -f "$crlf_file"
pass "CRLF line endings and payload fidelity verified via GLib"

# 10. Embedded metadata patterns (ctime=\d+, mtime=\d+ in payload) without false truncation
embed_file="$OMARCHY_KEYRING_DIR/embed_meta.keyring"
cat >"$embed_file" <<'EOF'
[keyring]
display-name=Default keyring

[1]
item-type=0
display-name=Payload With Metadata Strings
secret={"service": "auth",
ctime=1234567890
mtime=9876543210
"token": "tok_xyz"}
ctime=1700000000
mtime=1700000000
EOF
"$repair"
(( $(grep -c '^ctime=1700000000$' "$embed_file") == 1 )) || fail "missing or duplicate section ctime"
(( $(grep -c '^mtime=1700000000$' "$embed_file") == 1 )) || fail "missing or duplicate section mtime"
assert_glib_secret "$embed_file" 1 $'{"service": "auth",\nctime=1234567890\nmtime=9876543210\n"token": "tok_xyz"}'
rm -f "$embed_file"
pass "embedded metadata patterns in secret payload preserved without false truncation"

# 11. Ambiguous bracket boundary ([1] inside secret) halts safely without modifying file
cat >"$OMARCHY_KEYRING_DIR/ambig_bracket.keyring" <<'EOF'
[keyring]
display-name=Ambiguous Header Keyring

[1]
item-type=0
display-name=Ambiguous Item
secret=First payload line
[1]
Second payload line
ctime=1700000000
mtime=1700000000
EOF
assert_refused "$OMARCHY_KEYRING_DIR/ambig_bracket.keyring" "repair should return nonzero on ambiguous bracket header"
pass "ambiguous bracket boundary halts safely without modifying file"

# 12. Valid provisioned keyring format unmodified and exits 0
valid_prov_file="$OMARCHY_KEYRING_DIR/valid_provisioned.keyring"
cat >"$valid_prov_file" <<'EOF'
[keyring]
display-name=Default keyring
ctime=1786094050
mtime=1792937000
lock-on-idle=false
lock-after=false

[1]
item-type=0
display-name=Chromium Safe Storage
secret=oHBQUMfFSYdW3Fj+zECDog==
mtime=1792937000
ctime=1786094050

[1:attribute0]
name=application
type=string
value=Code
EOF
cp -a "$valid_prov_file" "$tmpdir/valid_prov_before.keyring"
"$repair"
cmp -s "$tmpdir/valid_prov_before.keyring" "$valid_prov_file" || fail "valid provisioned keyring was modified"
rm -f "$valid_prov_file" "$tmpdir/valid_prov_before.keyring"
pass "valid provisioned keyring with lock-on-idle is untouched"

# 13. Unicode line separators (U+2028) survive repair without gaining extraneous newlines
unicode_sep_file="$OMARCHY_KEYRING_DIR/unicode_sep.keyring"
cat >"$unicode_sep_file" <<'EOF'
[keyring]
display-name=Default keyring

[1]
item-type=0
display-name=Unicode Separator Item
secret=first second
third
ctime=1700000000
mtime=1700000000
EOF
"$repair"
assert_glib_secret "$unicode_sep_file" 1 $'first\xe2\x80\xa8second\nthird'
rm -f "$unicode_sep_file"
pass "unicode line separators survive repair without gaining extra newlines"

# 14. Leading secret spaces survive repair and round-trip via GLib GKeyFile
leading_space_file="$OMARCHY_KEYRING_DIR/leading_space.keyring"
cat >"$leading_space_file" <<'EOF'
[keyring]
display-name=Default keyring

[1]
item-type=0
display-name=Leading Space Item
secret=   first line with leading spaces
second line
ctime=1700000000
mtime=1700000000
EOF
"$repair"
assert_glib_secret "$leading_space_file" 1 $'   first line with leading spaces\nsecond line'
rm -f "$leading_space_file"
pass "leading secret spaces survive repair without disappearing"

# 15. A keyring gnome-keyring wrote with a lock timeout is still repaired
lock_timeout_file="$OMARCHY_KEYRING_DIR/lock_timeout.keyring"
cat >"$lock_timeout_file" <<'KEYRING'
[keyring]
display-name=Default keyring
ctime=1700000000
mtime=1700000000
lock-on-idle=true
lock-timeout=300
lock-after=false

[1]
item-type=0
display-name=Lock Timeout Item
secret=first
second
mtime=1700000000
ctime=1700000000
KEYRING
"$repair" || fail "repair refused a keyring carrying lock-timeout"
grep -Fqx 'secret=first\nsecond' "$lock_timeout_file" || fail "lock-timeout keyring was not repaired"
rm -f "$lock_timeout_file"
pass "keyring with lock-timeout is repaired"

# 16. A secret whose payload forges a whole item is refused, not split into two items
cat >"$OMARCHY_KEYRING_DIR/forged.keyring" <<'KEYRING'
[keyring]
display-name=Default keyring

[1]
item-type=0
display-name=Real Item
secret=first
bare
[9]
item-type=0
display-name=forged
secret=other
mtime=1700000000
ctime=1700000000

[1:attribute0]
name=app
type=string
value=real
KEYRING
assert_refused "$OMARCHY_KEYRING_DIR/forged.keyring" "repair should refuse an item forged inside a secret"
pass "item forged inside a secret is refused without modifying file"

# 17. Secret continuation lines matching keyring-level properties fold and recover via GLib
lock_prop_file="$OMARCHY_KEYRING_DIR/lock_prop.keyring"
cat >"$lock_prop_file" <<'KEYRING'
[keyring]
display-name=Default keyring

[1]
item-type=0
display-name=Lock Property In Secret Item
secret=first_line
lock-timeout=300
lock-on-idle=true
ctime=1700000000
mtime=1700000000
KEYRING
"$repair" || fail "repair failed on secret containing lock property strings"
assert_glib_secret "$lock_prop_file" 1 $'first_line\nlock-timeout=300\nlock-on-idle=true'
rm -f "$lock_prop_file"
pass "secret continuation lines matching keyring properties fold and recover via GLib"

# 18. Empty bracket line ([]) inside a secret is rejected safely rather than skipped
cat >"$OMARCHY_KEYRING_DIR/empty_bracket.keyring" <<'KEYRING'
[keyring]
display-name=Default keyring

[1]
item-type=0
display-name=Empty Bracket Item
secret=[
[]
ctime=1700000000
mtime=1700000000
KEYRING
assert_refused "$OMARCHY_KEYRING_DIR/empty_bracket.keyring" "repair should reject empty bracket continuation line"
pass "empty bracket continuation line is refused without modifying file"

# 19. Healthy legacy [N:aclM] keyrings stay untouched and repair corrupt secrets alongside them
legacy_acl_file="$OMARCHY_KEYRING_DIR/legacy_acl.keyring"
sibling_corrupt="$OMARCHY_KEYRING_DIR/sibling_corrupt.keyring"
cat >"$legacy_acl_file" <<'KEYRING'
[keyring]
display-name=Legacy ACL Keyring

[1]
item-type=0
display-name=Old Secret
secret=value

[1:acl0]
display-name=app
pathname=/usr/bin/app
types-allowed=7
KEYRING

cat >"$sibling_corrupt" <<'KEYRING'
[keyring]
display-name=Sibling Keyring

[1]
item-type=0
display-name=Multiline Secret
secret=line1
line2
ctime=1700000000
mtime=1700000000
KEYRING

cp -a "$legacy_acl_file" "$tmpdir/legacy_acl_before.keyring"
"$repair" || fail "healthy legacy ACL keyring should exit 0 without blocking sibling repair"
cmp -s "$tmpdir/legacy_acl_before.keyring" "$legacy_acl_file" || fail "healthy legacy ACL keyring was modified"
grep -Fqx 'secret=line1\nline2' "$sibling_corrupt" || fail "repairable sibling keyring was not recovered"
rm -f "$legacy_acl_file" "$tmpdir/legacy_acl_before.keyring" "$sibling_corrupt"
pass "healthy legacy ACL keyring stays untouched while sibling keyrings repair"

# 19b. Corrupt multiline secret in a keyring with [1:acl0] repairs cleanly while preserving the ACL section
acl_corrupt_file="$OMARCHY_KEYRING_DIR/acl_corrupt.keyring"
cat >"$acl_corrupt_file" <<'KEYRING'
[keyring]
display-name=Legacy ACL Corrupt Keyring

[1]
item-type=0
display-name=Multiline Secret With ACL
secret=line1
line2
ctime=1700000000
mtime=1700000000

[1:acl0]
display-name=app
pathname=/usr/bin/app
types-allowed=7
KEYRING
"$repair" || fail "repair failed on multiline secret with legacy ACL section"
assert_glib_secret "$acl_corrupt_file" 1 $'line1\nline2'
grep -Fqx '[1:acl0]' "$acl_corrupt_file" || fail "legacy ACL section header was lost"
grep -Fqx 'pathname=/usr/bin/app' "$acl_corrupt_file" || fail "legacy ACL section content was altered"
rm -f "$acl_corrupt_file"
pass "multiline secret in legacy ACL keyring is repaired while keeping ACL section"

# 19c. Forged item before [1:acl0] and bare continuation lines inside [1:acl0] still fail closed
cat >"$OMARCHY_KEYRING_DIR/forged_acl.keyring" <<'KEYRING'
[keyring]
display-name=Forged ACL Keyring

[1]
item-type=0
display-name=Real Item
secret=first
[9]
item-type=0
display-name=Forged Item
secret=other

[1:acl0]
display-name=app
pathname=/usr/bin/app
KEYRING
assert_refused "$OMARCHY_KEYRING_DIR/forged_acl.keyring" "repair should refuse forged item preceding [1:acl0]"
pass "forged item before legacy ACL subsection is refused"

cat >"$OMARCHY_KEYRING_DIR/corrupt_acl.keyring" <<'KEYRING'
[keyring]
display-name=Corrupt ACL Keyring

[1]
item-type=0
display-name=Real Item
secret=value

[1:acl0]
display-name=app
unparsed_bare_line_inside_acl
KEYRING
assert_refused "$OMARCHY_KEYRING_DIR/corrupt_acl.keyring" "repair should refuse bare line inside [1:acl0]"
pass "ambiguous bare line inside legacy ACL subsection is refused"

# 20. Non-keyring keyfile whose first header is not [keyring] is left untouched
foreign_file="$OMARCHY_KEYRING_DIR/foreign.keyring"
cat >"$foreign_file" <<'KEYRING'
[other]
secret=line1
line2
KEYRING
cp -a "$foreign_file" "$tmpdir/foreign_before.keyring"
"$repair" || fail "foreign keyfile should exit 0 untouched"
cmp -s "$tmpdir/foreign_before.keyring" "$foreign_file" || fail "foreign keyfile was modified"
rm -f "$foreign_file" "$tmpdir/foreign_before.keyring"
pass "foreign keyfile without [keyring] first header is untouched"

# 21. Item with ctime/mtime before secret= repairs cleanly and roundtrips via GLib
pre_meta_file="$OMARCHY_KEYRING_DIR/pre_meta.keyring"
cat >"$pre_meta_file" <<'KEYRING'
[keyring]
display-name=Pre Meta Keyring
ctime=1700000000
mtime=1700000000

[1]
item-type=0
display-name=Pre Meta Secret
ctime=1700000001
mtime=1700000002
secret=line1
line2
KEYRING
"$repair" || fail "repair failed when ctime/mtime precede secret="
assert_glib_secret "$pre_meta_file" 1 $'line1\nline2'
grep -Fqx 'ctime=1700000001' "$pre_meta_file" || fail "pre-secret item ctime was lost"
grep -Fqx 'mtime=1700000002' "$pre_meta_file" || fail "pre-secret item mtime was lost"
rm -f "$pre_meta_file"
pass "item with ctime/mtime preceding secret= is repaired cleanly"

# 22. Corrupt secret with no trailing metadata fence before trailing comment is refused safely
cat >"$OMARCHY_KEYRING_DIR/unbounded_comment.keyring" <<'KEYRING'
[keyring]
display-name=Comment Ambiguity Keyring
ctime=1700000000
mtime=1700000000

[1]
item-type=0
display-name=Unbounded Comment Secret
secret=line1
line2
#note
KEYRING
assert_refused "$OMARCHY_KEYRING_DIR/unbounded_comment.keyring" "repair should refuse unbounded trailing comment without metadata fence"
pass "unbounded trailing comment without metadata fence fails closed without modification"
