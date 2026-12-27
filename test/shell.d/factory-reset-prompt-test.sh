#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The reset asks its question as root, after sudo has dropped OMARCHY_PATH from
# the environment. Every line of the question comes from omarchy-i18n, a child
# process, so the path the reset falls back to has to reach it. The real top
# level of the reset runs as root without OMARCHY_PATH, its fallback pointed at
# this checkout rather than the packaged tree, and stops once it has asked.
require_command jq

if ! unshare -Ur true >/dev/null 2>&1; then
  skip "user namespaces unavailable; the reset asks its question as root"
  exit 0
fi

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/bin"

reset=$ROOT/bin/omarchy-system-factory-reset
[[ $(tail -n 1 "$reset") == 'main "$@"' ]] || fail "factory reset ends by calling main"
sed \
  -e "s|^PACKAGED_PATH=.*|PACKAGED_PATH=\"$tmp/reset\"|" \
  -e "/^\(export \)\?OMARCHY_PATH=/s|:-/usr/share/omarchy}|:-$ROOT}|" \
  -e "s|^TOP_MNT=.*|TOP_MNT=\"$tmp/top\"|" \
  -e 's|^main "\$@"$|confirm_reset|' \
  "$reset" >"$tmp/reset"
chmod +x "$tmp/reset"
grep -Fq "OMARCHY_PATH:-$ROOT}" "$tmp/reset" || fail "factory reset defaults OMARCHY_PATH to the packaged tree"

# gum records each line it would draw, then types the confirmation.
cat >"$tmp/bin/gum" <<'SH'
#!/bin/bash
case $1 in
  style)
    printf '%s\n' "${!#}" >>"$SCREEN"
    ;;
  input)
    while (( $# )); do
      if [[ $1 == "--placeholder" ]]; then
        printf '%s\n' "$2" >>"$SCREEN"
      fi
      shift
    done
    echo reset
    ;;
esac
SH
chmod +x "$tmp/bin/gum"

status=0
unshare -Ur env -i PATH="$tmp/bin:/usr/bin:/bin" HOME="$tmp" \
  OMARCHY_LANGUAGE_FILE="$OMARCHY_LANGUAGE_FILE" SCREEN="$tmp/screen" \
  "$tmp/reset" >/dev/null 2>"$tmp/errors" || status=$?
(( status == 0 )) || fail "factory reset accepts the typed confirmation" "$(cat "$tmp/errors")"
[[ ! -s $tmp/errors ]] || fail "factory reset asks its question without errors" "$(cat "$tmp/errors")"

catalog=$ROOT/default/i18n/en/cli.json
mapfile -t screen <"$tmp/screen"
(( ${#screen[@]} > 0 )) || fail "factory reset draws its question"
for line in "${screen[@]}"; do
  [[ -n ${line#  • } ]] || fail "factory reset draws every line of its question" "$(cat "$tmp/screen")"
done
[[ ${screen[0]} == "$(jq -r '."reset.question"' "$catalog")" ]] ||
  fail "factory reset asks its question in English" "$(cat "$tmp/screen")"
[[ ${screen[-1]} == "Type 'reset' to continue" ]] ||
  fail "factory reset says what to type" "$(cat "$tmp/screen")"
pass "factory reset asks its question as root without OMARCHY_PATH in the environment"

# Halfway through the switch to systemd-boot the reset would rebuild a boot
# chain about to change, so the real top level refuses before it logs, mounts
# or asks anything.
sed \
  -e "s|^PACKAGED_PATH=.*|PACKAGED_PATH=\"$tmp/reset-main\"|" \
  -e "/^\(export \)\?OMARCHY_PATH=/s|:-/usr/share/omarchy}|:-$ROOT}|" \
  -e "s|^TOP_MNT=.*|TOP_MNT=\"$tmp/top\"|" \
  -e "s|^LOG_FILE=.*|LOG_FILE=\"$tmp/reset.log\"|" \
  "$reset" >"$tmp/reset-main"
chmod +x "$tmp/reset-main"
mkdir -p "$tmp/boot-store"
# promoted too: systemd-boot starts the machine but the finish hasn't run.
for phase in trial promoted; do
  printf 'phase=%s\n' "$phase" >"$tmp/boot-store/state"
  : >"$tmp/screen"
  status=0
  unshare -Ur env -i PATH="$tmp/bin:/usr/bin:/bin" HOME="$tmp" OMARCHY_BOOT_STORE="$tmp/boot-store" \
    OMARCHY_LANGUAGE_FILE="$OMARCHY_LANGUAGE_FILE" SCREEN="$tmp/screen" \
    "$tmp/reset-main" >/dev/null 2>"$tmp/errors" || status=$?
  (( status == 1 )) || fail "factory reset refuses a machine halfway through the switch ($phase)" "$(cat "$tmp/errors")"
  grep -Fq "omarchy-boot-switch revert" "$tmp/screen" || fail "the refusal says how to finish or undo the switch ($phase)" "$(cat "$tmp/screen")"
  [[ ! -e $tmp/reset.log && ! -e $tmp/top ]] || fail "the refusal comes before the reset logs or mounts anything ($phase)"
done
# Once the finish has begun, revert refuses, so the advice is to reboot.
printf 'phase=promoted\nfinal_step=packages\n' >"$tmp/boot-store/state"
: >"$tmp/screen"
status=0
unshare -Ur env -i PATH="$tmp/bin:/usr/bin:/bin" HOME="$tmp" OMARCHY_BOOT_STORE="$tmp/boot-store" \
  OMARCHY_LANGUAGE_FILE="$OMARCHY_LANGUAGE_FILE" SCREEN="$tmp/screen" \
  "$tmp/reset-main" >/dev/null 2>"$tmp/errors" || status=$?
(( status == 1 )) || fail "factory reset refuses a switch that is finishing" "$(cat "$tmp/errors")"
grep -Fq "Reboot to let it finish" "$tmp/screen" || fail "the refusal says to reboot while the switch finishes" "$(cat "$tmp/screen")"
pass "factory reset refuses a machine halfway through the switch to systemd-boot"

# -h/--help exits 0 and unknown arguments (other than sole --yes, which still
# reaches the Secure Boot guard) exit 2 before the packaged-copy check and sudo.
cat >"$tmp/bin/sudo" <<'SH'
#!/bin/bash
: >"$SUDO_CALLED"
exit 98
SH
chmod +x "$tmp/bin/sudo"
for flag in -h --help; do
  status=0
  env -i PATH="$tmp/bin:/usr/bin:/bin" HOME="$tmp" SUDO_CALLED="$tmp/sudo-called" \
    "$reset" "$flag" >"$tmp/out" 2>"$tmp/errors" || status=$?
  (( status == 0 )) || fail "factory reset exits 0 for $flag" "$(cat "$tmp/errors")"
  grep -Fq -- "Usage: omarchy-system-factory-reset" "$tmp/out" || fail "factory reset prints usage for $flag" "$(cat "$tmp/out")"
  [[ ! -s $tmp/errors ]] || fail "factory reset prints no errors for $flag" "$(cat "$tmp/errors")"
  [[ ! -e $tmp/sudo-called ]] || fail "factory reset does not elevate for $flag"

  status=0
  env -i PATH="$tmp/bin:/usr/bin:/bin" HOME="$tmp" SUDO_CALLED="$tmp/sudo-called" \
    "$reset" "$flag" extra >"$tmp/out" 2>"$tmp/errors" || status=$?
  (( status == 2 )) || fail "factory reset exits 2 for $flag with an extra argument" "$(cat "$tmp/errors")"
  [[ ! -s $tmp/out ]] || fail "factory reset prints no stdout for $flag with an extra argument" "$(cat "$tmp/out")"
  grep -Fq -- "Usage: omarchy-system-factory-reset" "$tmp/errors" || fail "factory reset prints usage on stderr for $flag extra" "$(cat "$tmp/errors")"
  [[ ! -e $tmp/sudo-called ]] || fail "factory reset does not elevate for $flag with an extra argument"

  : >"$tmp/screen"
  status=0
  unshare -Ur env -i PATH="$tmp/bin:/usr/bin:/bin" HOME="$tmp" OMARCHY_BOOT_STORE="$tmp/boot-store" \
    OMARCHY_LANGUAGE_FILE="$OMARCHY_LANGUAGE_FILE" SCREEN="$tmp/screen" \
    "$tmp/reset-main" "$flag" >"$tmp/out" 2>"$tmp/errors" || status=$?
  (( status == 0 )) || fail "root factory reset exits 0 for $flag" "$(cat "$tmp/errors")"
  grep -Fq -- "Usage: reset-main" "$tmp/out" || fail "root factory reset prints usage for $flag" "$(cat "$tmp/out")"
  [[ ! -s $tmp/errors && ! -s $tmp/screen ]] || fail "root factory reset prints no errors or prompt for $flag" "$(cat "$tmp/errors")$(cat "$tmp/screen")"
done
pass "factory reset handles -h/--help before packaged-copy check, elevation, and boot-state guards"

printf 'secure_boot=enabled\n' >"$tmp/boot-store/state"
for arg in --bogus bogus-option; do
  rm -f "$tmp/sudo-called"
  status=0
  env -i PATH="$tmp/bin:/usr/bin:/bin" HOME="$tmp" SUDO_CALLED="$tmp/sudo-called" \
    "$reset" "$arg" >"$tmp/out" 2>"$tmp/errors" || status=$?
  (( status == 2 )) || fail "factory reset exits 2 for unknown argument $arg before sudo" "$(cat "$tmp/errors")"
  [[ ! -s $tmp/out ]] || fail "factory reset prints no stdout for unknown argument $arg" "$(cat "$tmp/out")"
  grep -Fq -- "Usage: omarchy-system-factory-reset" "$tmp/errors" || fail "factory reset prints usage on stderr for $arg" "$(cat "$tmp/errors")"
  [[ ! -e $tmp/sudo-called ]] || fail "factory reset does not elevate for unknown argument $arg"

  : >"$tmp/screen"
  status=0
  unshare -Ur env -i PATH="$tmp/bin:/usr/bin:/bin" HOME="$tmp" OMARCHY_BOOT_STORE="$tmp/boot-store" \
    OMARCHY_LANGUAGE_FILE="$OMARCHY_LANGUAGE_FILE" SCREEN="$tmp/screen" \
    "$tmp/reset-main" "$arg" >"$tmp/out" 2>"$tmp/errors" || status=$?
  (( status == 2 )) || fail "root factory reset exits 2 for unknown argument $arg before Secure Boot" "$(cat "$tmp/errors")"
  [[ ! -s $tmp/out && ! -s $tmp/screen ]] || fail "root factory reset prints no prompt or stdout for unknown argument $arg" "$(cat "$tmp/screen")"
  grep -Fq -- "Usage: reset-main" "$tmp/errors" || fail "root factory reset prints usage on stderr for unknown argument $arg" "$(cat "$tmp/errors")"
  [[ ! -e $tmp/reset.log && ! -e $tmp/top ]] || fail "unknown argument rejection comes before logging or mounting ($arg)"
done

rm -f "$tmp/sudo-called"
status=0
env -i PATH="$tmp/bin:/usr/bin:/bin" HOME="$tmp" SUDO_CALLED="$tmp/sudo-called" \
  "$reset" --yes extra >"$tmp/out" 2>"$tmp/errors" || status=$?
(( status == 2 )) || fail "factory reset exits 2 for --yes with extra argument before sudo" "$(cat "$tmp/errors")"
[[ ! -s $tmp/out ]] || fail "factory reset prints no stdout for --yes with extra argument" "$(cat "$tmp/out")"
grep -Fq -- "Usage: omarchy-system-factory-reset" "$tmp/errors" || fail "factory reset prints usage on stderr for --yes extra" "$(cat "$tmp/errors")"
[[ ! -e $tmp/sudo-called ]] || fail "factory reset does not elevate for --yes with extra argument"

: >"$tmp/screen"
status=0
unshare -Ur env -i PATH="$tmp/bin:/usr/bin:/bin" HOME="$tmp" OMARCHY_BOOT_STORE="$tmp/boot-store" \
  OMARCHY_LANGUAGE_FILE="$OMARCHY_LANGUAGE_FILE" SCREEN="$tmp/screen" \
  "$tmp/reset-main" --yes >"$tmp/out" 2>"$tmp/errors" || status=$?
(( status == 1 )) || fail "factory reset refuses --yes on Secure Boot before rejecting it" "$(cat "$tmp/errors")"
grep -Fq "Omarchy Secure Boot is enabled" "$tmp/screen" || fail "factory reset reports Secure Boot for --yes" "$(cat "$tmp/screen")"
[[ ! -e $tmp/reset.log && ! -e $tmp/top ]] || fail "Secure Boot refusal for --yes comes before logging or mounting"

: >"$tmp/boot-store/state"
: >"$tmp/screen"
status=0
unshare -Ur env -i PATH="$tmp/bin:/usr/bin:/bin" HOME="$tmp" OMARCHY_BOOT_STORE="$tmp/boot-store" \
  OMARCHY_LANGUAGE_FILE="$OMARCHY_LANGUAGE_FILE" SCREEN="$tmp/screen" \
  "$tmp/reset-main" --yes >"$tmp/out" 2>"$tmp/errors" || status=$?
(( status == 2 )) || fail "factory reset exits 2 for --yes without Secure Boot" "$(cat "$tmp/errors")"
[[ ! -s $tmp/out && ! -s $tmp/screen ]] || fail "factory reset prints no prompt or stdout for --yes without Secure Boot" "$(cat "$tmp/screen")"
grep -Fq -- "Usage: reset-main" "$tmp/errors" || fail "factory reset prints usage on stderr for --yes without Secure Boot" "$(cat "$tmp/errors")"
[[ ! -e $tmp/reset.log && ! -e $tmp/top ]] || fail "--yes rejection without Secure Boot comes before logging or mounting"
pass "factory reset preserves Secure Boot refusal for --yes and rejects unknown arguments with usage on stderr"

# Extra top-level Btrfs subvolumes outside the factory layout are called out in
# the confirmation prompt so the seller knows they will be erased too.
mkdir -p "$tmp/top/@" "$tmp/top/@factory/etc" "$tmp/top/@home" "$tmp/top/@log" \
  "$tmp/top/@pkg" "$tmp/top/@omarchy-boot" "$tmp/top/@projects" "$tmp/top/plain-dir" \
  "$tmp/top/@by-label" "$tmp/top/@my data" "$tmp/top/@by-id" "$tmp/top/@by-dev-uuid"
cat >"$tmp/top/@factory/etc/fstab" <<'EOF'
UUID=1111-2222 / btrfs rw,subvol=/@ 0 0
LABEL=omarchy-root /srv/by-label btrfs rw,subvol=/@by-label 0 0
UUID=1111-2222 /srv/spaced btrfs rw,subvol=/@my\040data 0 0
UUID=1111-2222 /srv/by-id btrfs rw,subvolid=265 0 0
/dev/disk/by-uuid/1111-2222 /srv/by-dev-uuid btrfs rw,subvol=/@by-dev-uuid 0 0
UUID=other-disk /mnt/external btrfs rw,subvolid=270 0 0
EOF
cat >"$tmp/bin/blkid" <<'SH'
#!/bin/bash
[[ $2 == "LABEL=omarchy-root" ]] && echo 1111-2222
SH
chmod +x "$tmp/bin/blkid"
cat >"$tmp/bin/btrfs" <<'SH'
#!/bin/bash
if [[ $1 == "inspect-internal" && $2 == "rootid" ]]; then
  echo 270
  exit 0
fi
if [[ $1 == "subvolume" && $2 == "list" ]]; then
  cat <<'EOF'
ID 265 gen 12 top level 5 path @by-id
ID 270 gen 14 top level 5 path @projects
EOF
  exit 0
fi
[[ $1 == "subvolume" && $2 == "show" && $(basename "$3") != "plain-dir" ]]
SH
chmod +x "$tmp/bin/btrfs"
: >"$tmp/screen"
status=0
unshare -Ur env -i PATH="$tmp/bin:/usr/bin:/bin" HOME="$tmp" \
  OMARCHY_LANGUAGE_FILE="$OMARCHY_LANGUAGE_FILE" SCREEN="$tmp/screen" \
  "$tmp/reset" >/dev/null 2>"$tmp/errors" || status=$?
(( status == 0 )) || fail "factory reset accepts confirmation when extra subvolumes exist" "$(cat "$tmp/errors")"
grep -Fq "@projects" "$tmp/screen" ||
  fail "factory reset lists extra top-level subvolumes in its confirmation prompt" "$(cat "$tmp/screen")"
! grep -Eq 'Extra.*(@factory|@home|@log|@pkg|@omarchy-boot|@my data|@by-label|@by-id|@by-dev-uuid|plain-dir)' "$tmp/screen" ||
  fail "factory reset lists only extra top-level subvolumes" "$(cat "$tmp/screen")"
pass "factory reset lists extra top-level subvolumes in its confirmation prompt"
