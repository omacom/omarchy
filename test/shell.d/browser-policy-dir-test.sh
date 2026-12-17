#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
spin_pid=""
# The spinning reader below has to be stopped and reaped however this file
# exits, including a fail inside the write loop, or it keeps burning a core
# through every remaining test file.
stop_spinning() {
  if [[ -n $spin_pid ]]; then
    : >"$test_tmp/stop-spinning"
    wait "$spin_pid" 2>/dev/null || true
    spin_pid=""
  fi
}
trap 'stop_spinning; chmod -R u+rwX "$test_tmp" 2>/dev/null; rm -rf "$test_tmp"' EXIT

export OMARCHY_PATH="$ROOT"
export OMARCHY_PROVISIONING_DIR="$test_tmp/provisioning"

source "$ROOT/install/helpers/browser-policy.sh"

# Temp dirs are user-owned; drop -o/-g so install(1) can run unprivileged.
unprivileged_as_root() {
  if [[ $1 == "install" ]]; then
    shift
    local args=()
    local skip=0
    local arg
    for arg in "$@"; do
      if (( skip )); then
        skip=0
        continue
      fi
      case $arg in
        -o|-g) skip=1 ;;
        *) args+=("$arg") ;;
      esac
    done
    command install "${args[@]}"
  else
    "$@"
  fi
}

write_dir=$test_tmp/writable
mkdir -p "$write_dir"
browser_policy_install_color "$write_dir" "#aabbcc" ||
  fail "theme colour writes into a writable policy directory"
grep -F '"BrowserThemeColor": "#aabbcc"' "$write_dir/color.json" >/dev/null ||
  fail "theme colour writes BrowserThemeColor"
mode=$(stat -c '%a' "$write_dir/color.json")
[[ $mode == "644" ]] || fail "theme colour creates a root-mode policy file" "mode=$mode"
pass "theme colour writes a 0644 color.json"

if (( EUID == 0 )); then
  skip "running as root; skipping the staging-failure check"
else
  # The staged file lands in the policy directory itself, so that is the
  # directory that has to be unwritable for staging to fail.
  locked=$test_tmp/locked
  mkdir -p "$locked/managed"
  printf '{"BrowserThemeColor": "#aabbcc", "BrowserColorScheme": "device"}\n' >"$locked/managed/color.json"
  chmod 0555 "$locked/managed"
  if browser_policy_install_color "$locked/managed" "#dead00" 2>/dev/null; then
    chmod 0755 "$locked/managed"
    fail "theme colour fails when it cannot stage a file in the policy directory"
  fi
  chmod 0755 "$locked/managed"
  grep -F '"BrowserThemeColor": "#aabbcc"' "$locked/managed/color.json" >/dev/null ||
    fail "a failed staging write leaves an existing color.json intact"
  pass "a failed staging write does not truncate color.json"
fi

# The stage shares the destination's filesystem, so a full disk fails the write
# into it; called from an if, errexit would not stop that stage being published.
for broken in printf chmod; do
  half=$test_tmp/half-$broken
  mkdir -p "$half"
  printf '{"BrowserThemeColor": "#aabbcc", "BrowserColorScheme": "device"}\n' >"$half/color.json"
  if (eval "$broken() { return 1; }"; browser_policy_install_color "$half" "#dead00"); then
    fail "theme colour fails when $broken cannot prepare the stage"
  fi
  [[ $(<"$half/color.json") == '{"BrowserThemeColor": "#aabbcc", "BrowserColorScheme": "device"}' ]] ||
    fail "a failed $broken leaves the existing color.json intact" "$(<"$half/color.json")"
  half_left=("$half"/.color.json.omarchy.*)
  [[ ! -e ${half_left[0]} ]] || fail "a failed $broken leaves no stage behind"
done
pass "a stage that could not be written or made 0644 is never published"

# Why stage at all: a browser reading its managed policy while the theme
# changes must see the old file or the new one, never an absent one and never
# a half-written one. install(1) unlinks the destination before recreating it,
# which opens exactly that window; a rename(2) has no such window. Spin a
# reader against repeated writes and require it never to catch one.
#
# The stage is a sibling inside the policy directory, so it is briefly visible
# to the browser's enumeration. What has to hold is narrower and checkable:
# color.json is always one of the two complete policies, the directory holds
# nothing but color.json and at most one in-flight stage, and the parent --
# where an earlier version staged, which a bind mount there would turn back
# into a cross-directory copy -- is never written to at all.
spin=$test_tmp/spin
mkdir -p "$spin/managed"
spin_old='{"BrowserThemeColor": "#000000", "BrowserColorScheme": "device"}'
spin_new='{"BrowserThemeColor": "#aabbcc", "BrowserColorScheme": "device"}'
printf '%s\n' "$spin_old" >"$spin/managed/color.json"

(
  # dotglob so a staged .color.json.omarchy.XXXXXX counts as an entry rather
  # than hiding behind the plain-* glob; nullglob so an empty directory is
  # zero entries instead of the literal pattern. A read that races a
  # disappearing file says so on stderr; count it and keep the output clean.
  shopt -s nullglob dotglob
  # Glob order follows the locale's collation, which puts the stage either side
  # of color.json; byte order always puts the leading dot first.
  LC_ALL=C
  exec 2>/dev/null
  # This subshell measures the reader, so it must survive whatever the writer
  # does. Under set -e a file that vanishes mid-read kills the read *and* the
  # subshell, which would turn the defect this loop exists to catch into an
  # unexplained exit instead of a bad-read count.
  set +e
  reads=0
  bad=0
  stages=0
  while (( reads < 500000 )) && [[ ! -e $test_tmp/stop-spinning ]]; do
    reads=$((reads + 1))
    # Whole-file equality against both known-good contents, not a prefix and
    # not just the first line: a truncated color.json still starts with
    # '{"BrowserThemeColor": "#', and a valid first line followed by garbage is
    # still a malformed policy file. $(<file) rather than read, which stops at
    # the first newline; a file that vanished mid-read is a bad read, not a
    # reason to end the subshell under set -e.
    content=$(<"$spin/managed/color.json") || content=""
    if [[ $content != "$spin_old" && $content != "$spin_new" ]]; then
      bad=$((bad + 1))
    fi

    # color.json plus at most one stage that is being written right now.
    entries=("$spin/managed"/*)
    case ${#entries[@]} in
      1) [[ ${entries[0]} == "$spin/managed/color.json" ]] || bad=$((bad + 1)) ;;
      2)
        [[ ${entries[0]} == "$spin/managed"/.color.json.omarchy.* ]] || bad=$((bad + 1))
        [[ ${entries[1]} == "$spin/managed/color.json" ]] || bad=$((bad + 1))
        stages=$((stages + 1))
        ;;
      *) bad=$((bad + 1));;
    esac

    # A stage in the parent would be a cross-directory rename waiting to
    # degrade into a copy, which is what a bind mount there would cause.
    parents=("$spin"/*)
    (( ${#parents[@]} == 1 )) || bad=$((bad + 1))
  done
  printf '%s %s %s\n' "$reads" "$bad" "$stages" >"$test_tmp/spin-result"
) &
spin_pid=$!

for _ in $(seq 1 300); do
  browser_policy_install_color "$spin/managed" "#aabbcc" ||
    fail "theme colour rewrites color.json while a reader is watching"
done
: >"$test_tmp/stop-spinning"
wait "$spin_pid" || true
spin_pid=""

read -r spin_reads spin_bad spin_stages <"$test_tmp/spin-result" 2>/dev/null ||
  fail "the watching reader died instead of reporting" "no result file at $test_tmp/spin-result"
(( spin_reads > 1000 )) ||
  fail "the watching reader got too few reads to prove anything" "reads=$spin_reads"
(( spin_stages > 0 )) ||
  fail "the reader never caught a stage in flight, so it proved nothing about one" \
    "reads=$spin_reads"
(( spin_bad == 0 )) ||
  fail "a reader never catches color.json absent, half-written, or joined by anything else" \
    "reads=$spin_reads bad=$spin_bad"

# A stage that outlived its write would sit in the browser's policy directory
# until something removed it.
shopt -s nullglob dotglob
spin_left=("$spin/managed"/*)
shopt -u nullglob dotglob
(( ${#spin_left[@]} == 1 )) && [[ ${spin_left[0]} == "$spin/managed/color.json" ]] ||
  fail "a finished write leaves nothing but color.json in the policy directory" \
    "${spin_left[*]##*/}"
pass "replacing color.json never exposes a missing or partial file, and leaves no stage behind"

printf 'original\n' >"$test_tmp/pwn"
rm -f "$write_dir/color.json"
ln -s "$test_tmp/pwn" "$write_dir/color.json"
browser_policy_install_color "$write_dir" "#aabbcc" ||
  fail "theme colour replaces a planted color.json symlink"
[[ -f $write_dir/color.json && ! -L $write_dir/color.json ]] ||
  fail "theme colour unlinks a planted color.json symlink instead of writing through it"
grep -Fxq 'original' "$test_tmp/pwn" || fail "theme colour leaves the symlink target unchanged"
pass "theme colour does not follow a planted color.json symlink"

plant_write=$test_tmp/plant-dir
mkdir -p "$plant_write/color.json/nested"
printf 'inside\n' >"$plant_write/color.json/nested/x"
browser_policy_install_color "$plant_write" "#aabbcc" ||
  fail "theme colour replaces a planted color.json directory"
[[ -f $plant_write/color.json && ! -d $plant_write/color.json ]] ||
  fail "theme colour does not write into a planted color.json directory"
pass "theme colour does not write into a planted color.json directory"

missing_dir=$test_tmp/missing
browser_policy_install_color "$missing_dir" "#aabbcc" ||
  fail "theme colour skips a policy directory that does not exist"
[[ ! -e $missing_dir ]] || fail "theme colour does not create a missing policy directory"
pass "theme colour skips a missing policy directory"

if browser_policy_install_color "$write_dir" "aabbcc" 2>/dev/null; then
  fail "theme colour rejects hex without a leading #"
fi
if browser_policy_install_color "$write_dir" "#AABBCC" 2>/dev/null; then
  fail "theme colour rejects uppercase hex"
fi
pass "theme colour accepts only # plus six lowercase hex digits"

planted_dir=$test_tmp/planted
mkdir -p "$planted_dir/evil"
printf 'evil\n' >"$planted_dir/evil/f"
printf 'old\n' >"$planted_dir/color.json"
as_root() { unprivileged_as_root "$@"; }
browser_policy_setup_dir "$planted_dir"
[[ ! -e $planted_dir/evil ]] || fail "policy setup drops a non-empty non-root subdirectory"
[[ ! -e $planted_dir/color.json ]] || fail "policy setup drops a non-root color.json"
[[ -d $planted_dir ]] || fail "policy setup leaves the managed directory in place"
mode=$(stat -c '%a' "$planted_dir")
[[ $mode == "755" ]] || fail "policy setup leaves the managed directory 0755" "mode=$mode"
[[ $(jq '.DefaultBrowserSettingEnabled' "$planted_dir/omarchy.json") == "false" ]] ||
  fail "policy setup hides the default browser setting"
pass "policy setup drops non-root files and non-empty subdirectories"

[[ ! -e $planted_dir/recommended ]] ||
  fail "policy setup only adds a recommended directory beside a managed one"

recommended_root=$test_tmp/recommended/policies
mkdir -p "$recommended_root/managed" "$test_tmp/recommended-attacker"
ln -s "$test_tmp/recommended-attacker" "$recommended_root/recommended"
browser_policy_setup_dir "$recommended_root/managed"
[[ -d $recommended_root/recommended && ! -L $recommended_root/recommended ]] ||
  fail "policy setup replaces a planted recommended symlink with a directory"
[[ ! -e $test_tmp/recommended-attacker/omarchy.json ]] ||
  fail "policy setup does not write through a planted recommended symlink"
[[ $(jq '.RestoreOnStartup' "$recommended_root/recommended/omarchy.json") == "5" ]] ||
  fail "policy setup recommends opening the New Tab page, not the last session"
for managed_policy in "$recommended_root"/managed/*.json; do
  if jq -e 'has("RestoreOnStartup")' "$managed_policy" >/dev/null; then
    fail "the restore-on-startup default is never mandatory" "$managed_policy"
  fi
done
pass "policy setup recommends starting on the New Tab page, beside the managed policy"

owned=$test_tmp/not-root
mkdir -p "$owned"
chmod 755 "$owned"
if browser_policy_dir_hardened "$owned"; then
  fail "a user-owned 0755 directory is not treated as hardened"
fi
pass "a hardened directory must be root-owned"

saved_parent_dirs=("${BROWSER_POLICY_PARENT_DIRS[@]}")
parent_root=$test_tmp/parents
mkdir -p "$parent_root/etc/chromium/policies/managed/keep"
printf 'keep\n' >"$parent_root/etc/chromium/policies/managed/keep/x"
chmod 0777 "$parent_root/etc/chromium" "$parent_root/etc/chromium/policies"
chmod 755 "$parent_root/etc/chromium/policies/managed"
BROWSER_POLICY_PARENT_DIRS=(
  "$parent_root/etc/chromium"
  "$parent_root/etc/chromium/policies"
)
as_root() { unprivileged_as_root "$@"; }
if browser_policy_parents_hardened "$parent_root/etc/chromium/policies/managed"; then
  fail "a world-writable policy parent is not treated as hardened"
fi
browser_policy_setup_parents_for "$parent_root/etc/chromium/policies/managed"
mode=$(stat -c '%a' "$parent_root/etc/chromium")
[[ $mode == "755" ]] || fail "setup tightens /etc/chromium" "mode=$mode"
mode=$(stat -c '%a' "$parent_root/etc/chromium/policies")
[[ $mode == "755" ]] || fail "setup tightens /etc/chromium/policies" "mode=$mode"
[[ -d $parent_root/etc/chromium/policies/managed/keep ]] ||
  fail "parent repair does not purge the managed directory"
pass "policy parent directories are tightened to 0755 without purging the leaf"

symlink_root=$test_tmp/symlink-parents
mkdir -p "$symlink_root/etc" "$symlink_root/attacker/policies/managed"
printf 'planted\n' >"$symlink_root/attacker/policies/managed/evil.json"
ln -s "$symlink_root/attacker" "$symlink_root/etc/chromium"
BROWSER_POLICY_PARENT_DIRS=(
  "$symlink_root/etc/chromium"
  "$symlink_root/etc/chromium/policies"
)
as_root() { unprivileged_as_root "$@"; }
browser_policy_setup_dir "$symlink_root/etc/chromium/policies/managed"
[[ ! -L $symlink_root/etc/chromium ]] || fail "setup replaces a planted /etc/chromium symlink"
[[ -d $symlink_root/etc/chromium && ! -L $symlink_root/etc/chromium ]] ||
  fail "setup recreates /etc/chromium as a real directory"
[[ -d $symlink_root/etc/chromium/policies && ! -L $symlink_root/etc/chromium/policies ]] ||
  fail "setup recreates /etc/chromium/policies as a real directory"
[[ ! -e $symlink_root/etc/chromium/policies/managed/evil.json ]] ||
  fail "setup does not keep policy that lived behind a planted parent symlink"
grep -Fxq 'planted' "$symlink_root/attacker/policies/managed/evil.json" ||
  fail "replacing a parent symlink does not delete the symlink target"
BROWSER_POLICY_PARENT_DIRS=("${saved_parent_dirs[@]}")
pass "policy setup does not follow a planted parent symlink"

leaf_link_root=$test_tmp/leaf-link
mkdir -p "$leaf_link_root/etc/chromium/policies" "$leaf_link_root/attacker"
printf 'planted\n' >"$leaf_link_root/attacker/evil.json"
chmod 755 "$leaf_link_root/etc/chromium" "$leaf_link_root/etc/chromium/policies"
ln -s "$leaf_link_root/attacker" "$leaf_link_root/etc/chromium/policies/managed"
BROWSER_POLICY_PARENT_DIRS=(
  "$leaf_link_root/etc/chromium"
  "$leaf_link_root/etc/chromium/policies"
)
as_root() { unprivileged_as_root "$@"; }
if browser_policy_dir_hardened "$leaf_link_root/etc/chromium/policies/managed"; then
  fail "a planted managed symlink is not treated as hardened"
fi
browser_policy_setup_dir "$leaf_link_root/etc/chromium/policies/managed"
[[ ! -L $leaf_link_root/etc/chromium/policies/managed ]] ||
  fail "setup replaces a planted managed symlink"
[[ -d $leaf_link_root/etc/chromium/policies/managed && ! -L $leaf_link_root/etc/chromium/policies/managed ]] ||
  fail "setup recreates managed as a real directory"
[[ ! -e $leaf_link_root/etc/chromium/policies/managed/evil.json ]] ||
  fail "setup does not keep policy that lived behind a planted managed symlink"
grep -Fxq 'planted' "$leaf_link_root/attacker/evil.json" ||
  fail "replacing a managed symlink does not delete the symlink target"
BROWSER_POLICY_PARENT_DIRS=("${saved_parent_dirs[@]}")
pass "policy setup does not follow a planted managed symlink"

fx_link_root=$test_tmp/fx-link
mkdir -p "$fx_link_root/attacker" "$fx_link_root/opt"
printf 'planted\n' >"$fx_link_root/attacker/policies.json"
ln -s "$fx_link_root/attacker" "$fx_link_root/opt/zen"
as_root() { unprivileged_as_root "$@"; }
if browser_policy_firefox_hardened "$fx_link_root/opt/zen"; then
  fail "a planted Firefox distribution symlink is not treated as hardened"
fi
browser_policy_setup_firefox_distribution "$fx_link_root/opt/zen" ||
  fail "Firefox setup replaces a planted distribution symlink"
[[ ! -L $fx_link_root/opt/zen ]] || fail "Firefox setup unlinks a planted distribution symlink"
[[ -d $fx_link_root/opt/zen && ! -L $fx_link_root/opt/zen ]] ||
  fail "Firefox setup recreates the distribution directory"
[[ -f $fx_link_root/opt/zen/policies.json && ! -L $fx_link_root/opt/zen/policies.json ]] ||
  fail "Firefox setup writes policies.json into the recreated directory"
grep -Fxq 'planted' "$fx_link_root/attacker/policies.json" ||
  fail "replacing a Firefox distribution symlink does not delete the symlink target"
pass "Firefox setup does not follow a planted distribution symlink"

[[ $(browser_policy_theme_hex "242,240,229") == "#f2f0e5" ]] ||
  fail "theme colour converts an RGB triple to hex"
[[ $(browser_policy_theme_hex $'14,31,41\n') == "#0e1f29" ]] ||
  fail "theme colour accepts a trailing newline"
[[ $(browser_policy_theme_hex "0,0,0") == "#000000" ]] ||
  fail "theme colour pads single-digit components"
[[ $(browser_policy_theme_hex " 12 , 11 , 12 ") == "#0c0b0c" ]] ||
  fail "theme colour tolerates surrounding whitespace"
[[ $(browser_policy_theme_hex "08,09,10") == "#08090a" ]] ||
  fail "theme colour treats leading zeros as decimal"
for malformed in "" "not,a,color" "1,2" "1,2,3,4" "256,0,0" "999,999,999" "-1,0,0" \
  "1,2,3;id" '1,2,$(id)' "0x10,0,0" "1,2,3 4,5,6"; do
  [[ $(browser_policy_theme_hex "$malformed") == "#1c2027" ]] ||
    fail "theme colour falls back to the stock grey for '$malformed'"
done
pass "theme colour is six hex digits or the stock grey"

for theme in "$ROOT"/themes/*/chromium.theme; do
  [[ -f $theme ]] || continue
  rgb=$(<$theme)
  hex=$(browser_policy_theme_hex "$rgb")
  [[ $hex =~ ^#[0-9a-f]{6}$ ]] ||
    fail "shipped $(basename "$(dirname "$theme")") chromium.theme parses as hex" "got: $hex from $(printf %q "$rgb")"
  if [[ $hex == "#1c2027" && ! $rgb =~ ^[[:space:]]*28[[:space:]]*,[[:space:]]*32[[:space:]]*,[[:space:]]*39[[:space:]]*$ ]]; then
    fail "shipped $(basename "$(dirname "$theme")") chromium.theme is a valid RGB triple" "got: $(printf %q "$rgb")"
  fi
done
pass "shipped chromium.theme files parse as RGB triples"

grep -F 'browser_policy_theme_hex' "$ROOT/bin/omarchy-theme-set-browser" >/dev/null ||
  fail "omarchy-theme-set-browser parses chromium.theme through browser_policy_theme_hex"
grep -F 'omarchy-theme-set-browser-policy' "$ROOT/bin/omarchy-theme-set-browser" >/dev/null ||
  fail "omarchy-theme-set-browser writes colour through omarchy-theme-set-browser-policy"
if grep -E 'printf.*THEME_RGB_COLOR' "$ROOT/bin/omarchy-theme-set-browser" >/dev/null; then
  fail "omarchy-theme-set-browser does not hand unvetted theme words to printf"
fi
pass "omarchy-theme-set-browser validates the theme colour"

fx_policy=$test_tmp/policies.json
printf '%s\n' '{"policies":{}}' >"$fx_policy"
chmod 644 "$fx_policy"
if browser_policy_firefox_policy_file_ok "$fx_policy"; then
  fail "a user-owned policies.json is not treated as hardened"
fi
ln -sf "$fx_policy" "$test_tmp/policies-link.json"
if browser_policy_firefox_policy_file_ok "$test_tmp/policies-link.json"; then
  fail "a policies.json symlink is not treated as hardened"
fi
pass "Firefox policy files must be root-owned regular files without group or other write"

dist=$test_tmp/distribution
mkdir -p "$dist"
printf 'original\n' >"$test_tmp/firefox-pwn"
ln -s "$test_tmp/firefox-pwn" "$dist/policies.json"
as_root() { unprivileged_as_root "$@"; }
browser_policy_install_firefox_policies "$dist" ||
  fail "Firefox policy install replaces a planted policies.json symlink"
[[ -f $dist/policies.json && ! -L $dist/policies.json ]] ||
  fail "Firefox policy install unlinks a planted policies.json symlink instead of writing through it"
grep -Fxq 'original' "$test_tmp/firefox-pwn" || fail "Firefox policy install leaves the symlink target unchanged"
grep -q '"policies"' "$dist/policies.json" || fail "Firefox policy install writes the stock policies"
pass "Firefox policy install does not follow a planted policies.json symlink"

dir_dist=$test_tmp/distribution-dir
mkdir -p "$dir_dist"
mkdir "$dir_dist/policies.json"
as_root() { unprivileged_as_root "$@"; }
if browser_policy_install_firefox_policies "$dir_dist" 2>/dev/null; then
  fail "Firefox policy install refuses a planted policies.json directory"
fi
[[ -d $dir_dist/policies.json ]] || fail "Firefox policy install leaves a planted policies.json directory in place"
pass "Firefox policy install does not write into a planted policies.json directory"

grep -F 'exit "$failed"' "$ROOT/bin/omarchy-theme-set-browser" >/dev/null ||
  fail "omarchy-theme-set-browser exits non-zero when a policy write fails"
pass "omarchy-theme-set-browser exits non-zero when a policy write fails"

# Bash 5.3 adopts the EXIT trap's last status as the script's exit status, so a
# handler ending on a false test turns a clean run into a failure and aborts the
# migration that calls this through omarchy-theme-set-browser.
policy_cleanup=$(sed -n '/^cleanup() {/,/^}/p' "$ROOT/bin/omarchy-theme-set-browser-policy")
[[ -n $policy_cleanup ]] || fail "omarchy-theme-set-browser-policy defines an EXIT cleanup handler"
eval "$policy_cleanup"
staged=""
cleanup || fail "omarchy-theme-set-browser-policy's EXIT trap succeeds with nothing staged"
staged=$test_tmp/staged-policy
: >"$staged"
cleanup || fail "omarchy-theme-set-browser-policy's EXIT trap succeeds with a staged file"
[[ ! -e $staged ]] || fail "omarchy-theme-set-browser-policy's EXIT trap removes the staged file"
unset -f cleanup
pass "omarchy-theme-set-browser-policy's EXIT trap never leaks a failure status"

policy_files=(
  "$ROOT/bin/omarchy-install-browser"
  "$ROOT/bin/omarchy-provision-owner"
  "$ROOT/bin/omarchy-theme-set-browser"
  "$ROOT/bin/omarchy-theme-set-browser-policy"
  "$ROOT/bin/omarchy-upgrade-to-quattro"
  "$ROOT/install/config/theme-system.sh"
  "$ROOT/install/config/browser-policy.sh"
  "$ROOT/install/helpers/browser-policy.sh"
)
if grep -nE 'chmod a\+rwx\b|chmod a\+rw\b|chmod a\+w\b|chmod o\+w|chmod ugo\+w|chmod 2775\b|chmod 2777\b|chmod 0777\b|chmod 777\b|install -d -m 0?[27]?777|omarchy-browser-policy' "${policy_files[@]}" >/dev/null; then
  fail "browser policy setup is not world-writable and does not use omarchy-browser-policy"
fi
pass "browser policy setup is not world-writable"

grep -F '/opt/zen-browser/distribution' "$ROOT/install/helpers/browser-policy.sh" >/dev/null ||
  fail "the shared helper names the Zen distribution directory"
pass "the shared helper names the Zen distribution directory"

fx_merge=$test_tmp/fx-merge
mkdir -p "$fx_merge"
printf '{"policies": {"DisableTelemetry": true}}\n' >"$fx_merge/policies.json"
as_root() { unprivileged_as_root "$@"; }
# Temp files are user-owned; trust them as the root-owned file they stand in for.
browser_policy_firefox_policy_file_ok() { [[ -f $1 && ! -L $1 ]]; }
browser_policy_firefox_skip_default_check "$fx_merge"
browser_policy_firefox_skip_default_check "$fx_merge"
[[ $(jq -c '.policies' "$fx_merge/policies.json") == '{"DisableTelemetry":true,"DontCheckDefaultBrowser":true}' ]] ||
  fail "Firefox's default browser check is added beside an administrator's policies" "$(cat "$fx_merge/policies.json")"
printf 'not json\n' >"$fx_merge/policies.json"
browser_policy_firefox_skip_default_check "$fx_merge"
[[ $(<"$fx_merge/policies.json") == "not json" ]] || fail "an unreadable Firefox policies.json is left alone"
pass "Firefox's default browser check is merged into existing policies"

printf '{"policies": {"DontCheckDefaultBrowser": true}}\n' >"$fx_merge/policies.json"
browser_policy_firefox_disable_app_update "$fx_merge"
[[ $(jq -c '.policies' "$fx_merge/policies.json") == '{"DontCheckDefaultBrowser":true,"DisableAppUpdate":true}' ]] ||
  fail "Firefox's updater is turned off beside the existing policies" "$(cat "$fx_merge/policies.json")"
as_root() { return 1; }
browser_policy_firefox_disable_app_update "$fx_merge" || fail "a policy already on is not written again"
printf '{}\n' >"$fx_merge/policies.json"
if browser_policy_firefox_disable_app_update "$fx_merge"; then
  fail "a policy write that fails is reported"
fi
as_root() { unprivileged_as_root "$@"; }
browser_policy_firefox_disable_app_update "$fx_merge"
[[ $(jq -c . "$fx_merge/policies.json") == '{"policies":{"DisableAppUpdate":true}}' ]] ||
  fail "Firefox's updater is turned off in a file with no policies yet" "$(cat "$fx_merge/policies.json")"
pass "Firefox's updater is turned off in existing policies"

low_mem_dir=$test_tmp/low-mem-policy
low_mem_info=$test_tmp/meminfo
fake_image_root=$test_tmp/image-root
mkdir -p "$low_mem_dir" "$fake_image_root/var/lib/omarchy/image"
as_root() { unprivileged_as_root "$@"; }

printf 'MemTotal:        8000000 kB\n' >"$low_mem_info"
OMARCHY_MEMINFO="$low_mem_info" browser_policy_install_defaults "$low_mem_dir"
[[ -f $low_mem_dir/omarchy-low-memory.json ]] ||
  fail "8 GiB machines install the low-memory browser policy"
pass "8 GiB machines install the low-memory browser policy"

printf 'MemTotal:       12000000 kB\n' >"$low_mem_info"
OMARCHY_MEMINFO="$low_mem_info" browser_policy_install_defaults "$low_mem_dir"
[[ ! -e $low_mem_dir/omarchy-low-memory.json ]] ||
  fail "12 GiB and larger machines omit and clean up the low-memory browser policy"
pass "12 GiB and larger machines omit the low-memory browser policy"

printf 'MemTotal:        8000000 kB\n' >"$low_mem_info"
: >"$fake_image_root/var/lib/omarchy/image/target"
OMARCHY_MEMINFO="$low_mem_info" OMARCHY_IMAGE_ROOT="$fake_image_root" browser_policy_install_defaults "$low_mem_dir"
[[ ! -e $low_mem_dir/omarchy-low-memory.json ]] ||
  fail "image builds do not bake the build host's RAM into browser policies"
pass "image builds defer low-memory browser policy to target first boot"

printf 'corrupt\n' >"$low_mem_info"
OMARCHY_MEMINFO="$low_mem_info" browser_policy_install_defaults "$low_mem_dir"
[[ ! -e $low_mem_dir/omarchy-low-memory.json ]] ||
  fail "unreadable MemTotal does not install the low-memory browser policy"
pass "unreadable MemTotal skips the low-memory browser policy"
