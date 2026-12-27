#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

root=$tmpdir/root
mkdir -p "$root/etc/pacman.d/hooks" "$root/usr/share/polkit-1/actions" "$root/opt/1Password" \
  "$root/usr/local/bin" "$root/usr/share/libalpm/hooks" \
  "$root/usr/share/omarchy/default/libalpm/hooks" "$tmpdir/bin"
cp "$ROOT/default/libalpm/hooks/90-omarchy-1password-finish.hook" \
  "$root/usr/share/omarchy/default/libalpm/hooks/"

cat >"$root/etc/passwd" <<'EOF'
root:x:0:0:root:/root:/bin/bash
alice:x:1000:1000:Alice:/home/alice:/bin/bash
bob:x:1001:1001:Bob:/home/bob:/bin/bash
nobody:x:65534:65534:nobody:/nonexistent:/usr/sbin/nologin
EOF

cat >"$root/usr/share/polkit-1/actions/com.1password.1Password.policy" <<'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE policyconfig PUBLIC "-//freedesktop//DTD PolicyKit Policy Configuration 1.0//EN"
 "http://www.freedesktop.org/software/polkit/policyconfig-1.dtd">
<policyconfig>
  <action id="com.1password.1Password.authorizeCLI">
    <annotate key="org.freedesktop.policykit.owner">unix-user:packager </annotate>
  </action>
  <action id="com.1password.1Password.authorizeSshAgent">
    <annotate key="org.freedesktop.policykit.owner">unix-user:packager </annotate>
  </action>
</policyconfig>
EOF

: >"$root/opt/1Password/1Password-BrowserSupport"
: >"$root/opt/1Password/1password-mcp"
chmod 755 "$root/opt/1Password/1Password-BrowserSupport" "$root/opt/1Password/1password-mcp"

cat >"$tmpdir/bin/sudo" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_SUDO_LOG"
cmd=$1
shift
# Drop bare "--" separators used by the helper.
filtered=()
for arg in "$@"; do
  [[ $arg == -- ]] && continue
  filtered+=("$arg")
done
set -- "${filtered[@]}"
case $cmd in
groupadd)
  printf '%s\n' "${@: -1}" >>"$OMARCHY_TEST_GROUPS"
  ;;
chgrp)
  printf '%s %s\n' "$1" "${@: -1}" >>"$OMARCHY_TEST_CHGRP"
  ;;
chmod)
  printf '%s %s\n' "$1" "${@: -1}" >>"$OMARCHY_TEST_CHMOD"
  ;;
install)
  src=${*: -2:1}
  dest=${*: -1}
  mkdir -p "$(dirname "$dest")"
  cp -- "$src" "$dest"
  ;;
ln)
  target=${*: -2:1}
  link=${*: -1}
  ln -sfn -- "$target" "$link"
  ;;
esac
SH
chmod +x "$tmpdir/bin/sudo"

# Report root ownership, and the group chgrp was asked for since it only records.
cat >"$tmpdir/bin/stat" <<'SH'
#!/bin/bash
if [[ $2 == "%u" ]]; then
  echo 0
else
  awk -v file="${@: -1}" '$2 == file { group = $1 } END { print group }' "$OMARCHY_TEST_CHGRP"
fi
SH
chmod +x "$tmpdir/bin/stat"

cat >"$tmpdir/bin/getent" <<'SH'
#!/bin/bash
exit 1
SH
chmod +x "$tmpdir/bin/getent"

helper=$tmpdir/bin/omarchy-1password-finish-install
sed \
  -e "s#^POLICY=.*#POLICY=$root/usr/share/polkit-1/actions/com.1password.1Password.policy#" \
  -e "s#^OPT_DIR=.*#OPT_DIR=$root/opt/1Password#" \
  -e "s#^OMARCHY_PATH=.*#OMARCHY_PATH=$root/usr/share/omarchy#" \
  -e "s#^HOOK_DST=.*#HOOK_DST=$root/etc/pacman.d/hooks/90-omarchy-1password-finish.hook#" \
  -e "s#^SYSTEM_HOOK_DST=.*#SYSTEM_HOOK_DST=$root/usr/share/libalpm/hooks/90-omarchy-1password-finish.hook#" \
  -e "s#/etc/passwd#$root/etc/passwd#g" \
  -e "s#/usr/local/bin#$root/usr/local/bin#g" \
  "$ROOT/bin/omarchy-1password-finish-install" >"$helper"
chmod +x "$helper"

sudo_log=$tmpdir/sudo.log
groups_log=$tmpdir/groups.log
chgrp_log=$tmpdir/chgrp.log
chmod_log=$tmpdir/chmod.log
: >"$sudo_log" >"$groups_log" >"$chgrp_log" >"$chmod_log"

PATH="$tmpdir/bin:/usr/bin:/bin" \
  OMARCHY_SUDO="$tmpdir/bin/sudo" \
  OMARCHY_TEST_SUDO_LOG="$sudo_log" \
  OMARCHY_TEST_GROUPS="$groups_log" \
  OMARCHY_TEST_CHGRP="$chgrp_log" \
  OMARCHY_TEST_CHMOD="$chmod_log" \
  bash "$helper"

policy=$(cat "$root/usr/share/polkit-1/actions/com.1password.1Password.policy")
grep -Fq 'unix-user:packager' <<<"$policy" &&
  fail "finish-install left the build-host polkit owner" "$policy"
grep -Fq 'unix-user:alice' <<<"$policy" ||
  fail "finish-install did not install local polkit owners" "$policy"
grep -Fq 'unix-user:bob' <<<"$policy" ||
  fail "finish-install omitted the second local polkit owner" "$policy"
pass "finish-install rewrites polkit owners to local human users"

grep -Fxq onepassword "$groups_log" || fail "finish-install creates the onepassword group"
grep -Fxq onepassword-mcp "$groups_log" || fail "finish-install creates the onepassword-mcp group"
pass "finish-install ensures helper groups"

grep -Fq "onepassword $root/opt/1Password/1Password-BrowserSupport" "$chgrp_log" ||
  fail "finish-install chgrps BrowserSupport" "$(cat "$chgrp_log")"
grep -Fq "onepassword-mcp $root/opt/1Password/1password-mcp" "$chgrp_log" ||
  fail "finish-install chgrps the MCP binary" "$(cat "$chgrp_log")"
grep -Fq "g+s $root/opt/1Password/1Password-BrowserSupport" "$chmod_log" ||
  fail "finish-install setgids BrowserSupport" "$(cat "$chmod_log")"
grep -Fq "g+s $root/opt/1Password/1password-mcp" "$chmod_log" ||
  fail "finish-install setgids the MCP binary" "$(cat "$chmod_log")"
pass "finish-install applies setgid helper ownership"

[[ ! -e $root/opt/1Password/onepassword-mcp ]] ||
  fail "finish-install leaves paths under /opt/1Password to the package"
[[ -L $root/usr/local/bin/1password-mcp ]] ||
  fail "finish-install links MCP into /usr/local/bin"
pass "finish-install links MCP into /usr/local/bin"

[[ -f $root/etc/pacman.d/hooks/90-omarchy-1password-finish.hook ]] ||
  fail "finish-install installs a post-transaction repair hook"
pass "finish-install installs an alpm hook that survives package upgrades"

# A locally managed /usr/local/bin/1password-mcp must not be replaced.
# Remove the symlink first: on macOS, > through a symlink overwrites the target.
rm -f "$root/usr/local/bin/1password-mcp"
printf '#!/bin/bash\necho local-wrapper\n' >"$root/usr/local/bin/1password-mcp"
chmod 755 "$root/usr/local/bin/1password-mcp"
: >"$sudo_log" >"$groups_log" >"$chgrp_log" >"$chmod_log"
PATH="$tmpdir/bin:/usr/bin:/bin" \
  OMARCHY_SUDO="$tmpdir/bin/sudo" \
  OMARCHY_TEST_SUDO_LOG="$sudo_log" \
  OMARCHY_TEST_GROUPS="$groups_log" \
  OMARCHY_TEST_CHGRP="$chgrp_log" \
  OMARCHY_TEST_CHMOD="$chmod_log" \
  bash "$helper" >"$tmpdir/preserve.out" 2>&1
[[ -f $root/usr/local/bin/1password-mcp && ! -L $root/usr/local/bin/1password-mcp ]] ||
  fail "finish-install replaced a locally managed MCP command"
grep -Fq 'local-wrapper' "$root/usr/local/bin/1password-mcp" ||
  fail "finish-install altered the locally managed MCP command contents"
grep -Fq 'leaving' "$tmpdir/preserve.out" ||
  fail "finish-install should report when it leaves a local MCP command alone"
pass "finish-install preserves a locally managed MCP command"

cat >"$tmpdir/bin/getent" <<'SH'
#!/bin/bash
grep -Fxq -- "${@: -1}" "$OMARCHY_TEST_GROUPS"
SH
chmod g+s "$root/opt/1Password/1Password-BrowserSupport" "$root/opt/1Password/1password-mcp"
printf 'onepassword\nonepassword-mcp\n' >"$groups_log"
printf 'onepassword %s\nonepassword-mcp %s\n' \
  "$root/opt/1Password/1Password-BrowserSupport" "$root/opt/1Password/1password-mcp" >"$chgrp_log"

run_helper() {
  PATH="$tmpdir/bin:$PATH" \
    OMARCHY_SUDO="$tmpdir/bin/sudo" \
    OMARCHY_TEST_SUDO_LOG="$sudo_log" \
    OMARCHY_TEST_GROUPS="$groups_log" \
    OMARCHY_TEST_CHGRP="$chgrp_log" \
    OMARCHY_TEST_CHMOD="$chmod_log" \
    bash "$helper" "$@" >/dev/null 2>&1
}

: >"$sudo_log"
run_helper --check || fail "a repaired install passes the check"
run_helper || fail "a repaired install can be finished again"
[[ ! -s $sudo_log ]] || fail "a repaired install needs no sudo" "$(<"$sudo_log")"
pass "a repaired install needs no sudo"

rm "$root/etc/pacman.d/hooks/90-omarchy-1password-finish.hook"
run_helper --check && fail "a missing repair hook fails the check"
[[ ! -s $sudo_log && ! -e $root/etc/pacman.d/hooks/90-omarchy-1password-finish.hook ]] ||
  fail "the check changes nothing"
pass "the check reports a needed repair without making it"

rm "$root/usr/local/bin/1password-mcp"
ln -s "$tmpdir/unmounted/1password-mcp" "$root/usr/local/bin/1password-mcp"
run_helper || fail "a dangling local MCP link does not fail the repair"
[[ $(readlink "$root/usr/local/bin/1password-mcp") == "$tmpdir/unmounted/1password-mcp" ]] ||
  fail "finish-install replaced a local MCP link whose target is away"
pass "finish-install preserves a dangling local MCP link"

printf 'root:x:0:0::/root:/bin/bash\nnobody:x:65534:65534::/:/usr/bin/nologin\n' >"$root/etc/passwd"
run_helper || fail "no four-digit UID users does not fail the repair"
pass "no four-digit UID users does not fail the repair"

# The install action's 1password case runs the finish step, already as root.
mkdir -p "$tmpdir/apply/bin"
printf '#!/bin/bash\necho "$OMARCHY_SUDO" >"%s"\n' "$tmpdir/apply.log" >"$tmpdir/apply/bin/omarchy-1password-finish-install"
chmod +x "$tmpdir/apply/bin/omarchy-1password-finish-install"
dispatch=$(sed -n '/^case $1 in/,/^esac/p' "$ROOT/bin/omarchy-apply-app-setup")
OMARCHY_PATH="$tmpdir/apply" bash -euo pipefail -c "add_1password_extension() { :; }
$dispatch" _ 1password
[[ $(cat "$tmpdir/apply.log" 2>/dev/null) == "env" ]] || fail "1password install runs the finish helper"
pass "1password install runs the finish helper"

# A pacman.conf whose HookDir drops /etc/pacman.d/hooks must be reported, or
# upgrades silently skip the repair hook.
cat >"$tmpdir/bin/pacman-conf" <<'SH'
#!/bin/bash
[[ ${1:-} == HookDir ]] || exit 0
cat "$OMARCHY_TEST_HOOKDIRS"
SH
chmod +x "$tmpdir/bin/pacman-conf"

run_helper_capture() {
  PATH="$tmpdir/bin:/usr/bin:/bin" \
    OMARCHY_SUDO="$tmpdir/bin/sudo" \
    OMARCHY_TEST_SUDO_LOG="$sudo_log" \
    OMARCHY_TEST_GROUPS="$groups_log" \
    OMARCHY_TEST_CHGRP="$chgrp_log" \
    OMARCHY_TEST_CHMOD="$chmod_log" \
    OMARCHY_TEST_HOOKDIRS="$tmpdir/hookdirs" \
    bash "$helper" "$@" 2>"$tmpdir/helper.err" >/dev/null
}

printf '/usr/share/libalpm/hooks/\n' >"$tmpdir/hookdirs"
rm -f "$root/etc/pacman.d/hooks/90-omarchy-1password-finish.hook" \
  "$root/usr/share/libalpm/hooks/90-omarchy-1password-finish.hook"
run_helper_capture || fail "an excluded HookDir does not fail the repair"
grep -Fq "HookDir excludes /etc/pacman.d/hooks" "$tmpdir/helper.err" ||
  fail "finish-install should report a HookDir that excludes /etc/pacman.d/hooks" "$(<"$tmpdir/helper.err")"
[[ -f $root/usr/share/libalpm/hooks/90-omarchy-1password-finish.hook ]] ||
  fail "finish-install should install the repair hook into the system hook directory when HookDir excludes /etc/pacman.d/hooks"
[[ ! -e $root/etc/pacman.d/hooks/90-omarchy-1password-finish.hook ]] ||
  fail "finish-install should not install the repair hook into a HookDir pacman does not load"
pass "finish-install installs into the system hook directory when HookDir excludes /etc/pacman.d/hooks"

printf '/etc/pacman.d/hooks/\n/usr/share/libalpm/hooks/\n' >"$tmpdir/hookdirs"
run_helper_capture || fail "a listed HookDir does not fail the repair"
grep -Fq "HookDir excludes" "$tmpdir/helper.err" &&
  fail "finish-install should not report a HookDir that lists /etc/pacman.d/hooks" "$(<"$tmpdir/helper.err")"
[[ -f $root/etc/pacman.d/hooks/90-omarchy-1password-finish.hook ]] ||
  fail "finish-install should install the repair hook into the configured HookDir"
pass "finish-install stays quiet when the HookDir lists its hook directory"

# A glob character in the MCP path must not make the link comparison accept a
# different target: an unquoted == right-hand side is a pattern, so
# .../1Pass*word/... would match .../1PassXword/... and silently skip the
# locally-managed-link report.
mkdir -p "$root/opt/1Pass*word" "$root/opt/1PassXword"
: >"$root/opt/1Pass*word/1password-mcp"
: >"$root/opt/1PassXword/1password-mcp"
chmod 755 "$root/opt/1Pass*word/1password-mcp" "$root/opt/1PassXword/1password-mcp"
helper_glob=$tmpdir/bin/omarchy-1password-finish-install-glob
sed \
  -e "s#^POLICY=.*#POLICY=$root/usr/share/polkit-1/actions/com.1password.1Password.policy#" \
  -e "s#^OPT_DIR=.*#OPT_DIR=$root/opt/1Pass*word#" \
  -e "s#^OMARCHY_PATH=.*#OMARCHY_PATH=$root/usr/share/omarchy#" \
  -e "s#^HOOK_DST=.*#HOOK_DST=$root/etc/pacman.d/hooks/90-omarchy-1password-finish.hook#" \
  -e "s#^SYSTEM_HOOK_DST=.*#SYSTEM_HOOK_DST=$root/usr/share/libalpm/hooks/90-omarchy-1password-finish.hook#" \
  -e "s#/etc/passwd#$root/etc/passwd#g" \
  -e "s#/usr/local/bin#$root/usr/local/bin#g" \
  "$ROOT/bin/omarchy-1password-finish-install" >"$helper_glob"
chmod +x "$helper_glob"
rm -f "$root/usr/local/bin/1password-mcp"
ln -s "$root/opt/1PassXword/1password-mcp" "$root/usr/local/bin/1password-mcp"
PATH="$tmpdir/bin:/usr/bin:/bin" \
  OMARCHY_SUDO="$tmpdir/bin/sudo" \
  OMARCHY_TEST_SUDO_LOG="$sudo_log" \
  OMARCHY_TEST_GROUPS="$groups_log" \
  OMARCHY_TEST_CHGRP="$chgrp_log" \
  OMARCHY_TEST_CHMOD="$chmod_log" \
  OMARCHY_TEST_HOOKDIRS="$tmpdir/hookdirs" \
  bash "$helper_glob" >"$tmpdir/glob.out" 2>&1 ||
  fail "a glob character in the MCP path does not fail the repair"
grep -Fq 'already managed locally' "$tmpdir/glob.out" ||
  fail "finish-install should report a link that only glob-matches the MCP path" "$(<"$tmpdir/glob.out")"
[[ $(readlink "$root/usr/local/bin/1password-mcp") == "$root/opt/1PassXword/1password-mcp" ]] ||
  fail "finish-install replaced a link that only glob-matches the MCP path"
rm -rf "$root/opt/1Pass*word" "$root/opt/1PassXword" "$root/usr/local/bin/1password-mcp"
pass "finish-install does not glob-match the MCP link target"

# `omarchy pkg add 1password` finishes the install too: the package never runs
# its vendor after-install steps (#11830).
pkgbin=$tmpdir/pkgadd-bin
mkdir -p "$pkgbin" "$tmpdir/pkgadd-state"

cat >"$pkgbin/pacman" <<'SH'
#!/bin/bash
if [[ $1 == -Q ]]; then
  [[ -f $TEST_STATE/$3 ]] && exit 0
  exit 1
fi
if [[ $1 == -S ]]; then
  for arg in "$@"; do
    case $arg in -*) continue ;; esac
    : >"$TEST_STATE/$arg"
  done
fi
exit 0
SH

cat >"$pkgbin/sudo" <<'SH'
#!/bin/bash
[[ $1 == pacman ]] || exit 0
exec "$@"
SH

cat >"$pkgbin/omarchy-1password-finish-install" <<'SH'
#!/bin/bash
printf 'finish\n' >>"$TEST_STATE/finish-runs"
SH
chmod +x "$pkgbin/pacman" "$pkgbin/sudo" "$pkgbin/omarchy-1password-finish-install"

PATH="$pkgbin:$ROOT/bin:/usr/bin:/bin" TEST_STATE="$tmpdir/pkgadd-state" \
  "$BASH" "$ROOT/bin/omarchy-pkg-add" 1password ||
  fail "pkg add 1password succeeds with the finish step"
[[ -f $tmpdir/pkgadd-state/finish-runs ]] ||
  fail "pkg add 1password runs the finish helper"

PATH="$pkgbin:$ROOT/bin:/usr/bin:/bin" TEST_STATE="$tmpdir/pkgadd-state" \
  "$BASH" "$ROOT/bin/omarchy-pkg-add" jq ||
  fail "pkg add of another package succeeds"
[[ $(<"$tmpdir/pkgadd-state/finish-runs") == finish ]] ||
  fail "pkg add runs the finish helper only for 1password" "$(<"$tmpdir/pkgadd-state/finish-runs")"
pass "pkg add finishes a 1password install"

