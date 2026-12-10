#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin"

cat >"$stub_bin/sudo" <<'STUB'
#!/bin/bash
[[ -n ${SUDO_CALLS:-} ]] && echo "$*" >>"$SUDO_CALLS"
exec "$@"
STUB

# omarchy-update-pacman wraps the transaction in a real PID 1 scope; the tests
# must stay inside the fixture, so drop the wrapper's options and run the command.
cat >"$stub_bin/systemd-run" <<'STUB'
#!/bin/bash
while [[ $1 == -* ]]; do shift; done
exec "$@"
STUB

# Fails the first -Syu with the report under test, then succeeds unless the case
# asked for the retry to fail too.
cat >"$stub_bin/pacman" <<'STUB'
#!/bin/bash
if [[ $1 == -Qo ]]; then
  # Anything in OWNED_PATHS has a package behind it; everything else is unowned.
  [[ " $OWNED_PATHS " == *" $2 "* ]]
  exit $?
fi

# DOWNLOAD_FAILURE makes this a download that fails: "range" while the partial
# file it names is still in the cache, "range-always" on every run, "stall" with
# an unrelated download error, and "range-unsafe" with names no package has.
if [[ -n ${DOWNLOAD_FAILURE:-} ]]; then
  echo $(($(cat "$PACMAN_ATTEMPTS") + 1)) >"$PACMAN_ATTEMPTS"
  range="' from pkgs.omarchy.org : HTTP server does not seem to support byte ranges. Cannot resume."
  case $DOWNLOAD_FAILURE in
    range)
      [[ -e $DOWNLOAD_CACHE/pkg-1-1-x86_64.pkg.tar.zst.part ]] || exit 0
      echo "error: failed retrieving file 'pkg-1-1-x86_64.pkg.tar.zst$range" >&2
      ;;
    range-always)
      echo "error: failed retrieving file 'pkg-1-1-x86_64.pkg.tar.zst$range" >&2
      ;;
    range-unsafe)
      for name in '../outside-1-1-x86_64.pkg.tar.zst' 'sub/dir-1-1-x86_64.pkg.tar.zst' 'notes.txt'; do
        echo "error: failed retrieving file '$name$range" >&2
      done
      ;;
    stall)
      echo "error: failed retrieving file 'pkg-1-1-x86_64.pkg.tar.zst' from pkgs.omarchy.org : Operation too slow. Less than 1 bytes/sec transferred the last 10 seconds" >&2
      ;;
  esac
  exit 1
fi

attempt=$(($(cat "$PACMAN_ATTEMPTS") + 1))
echo "$attempt" >"$PACMAN_ATTEMPTS"
if ((attempt == 1)); then
  cat "$CONFLICT_REPORT" >&2
  exit 1
fi
if [[ -n ${RETRY_FAILS:-} ]]; then
  # Optionally commit the file first, as a partial transaction would.
  [[ -n ${RETRY_INSTALLS:-} ]] && echo "packaged" >"$RETRY_INSTALLS"
  echo "error: failed to retrieve some files" >&2
  exit 1
fi
echo "upgrade complete"
STUB

chmod +x "$stub_bin/sudo" "$stub_bin/systemd-run" "$stub_bin/pacman"

# Two cache directories, as pacman-conf prints them (with a trailing slash).
cat >"$stub_bin/pacman-conf" <<'STUB'
#!/bin/bash
[[ $1 == CacheDir ]] && printf '%s\n' "$DOWNLOAD_CACHE/" "$DOWNLOAD_CACHE-other/"
exit 0
STUB
chmod +x "$stub_bin/pacman-conf"

replaced="$test_tmp/replaced"

# Every case says which platform it runs on (x86 unless it sets PLATFORM), and
# which boot package entrypoints are installed (none unless it sets
# LIFECYCLE_ROOT), rather than inherit the machine running the suite.
for platform in x86 aarch64-apple; do
  fake_platform "$test_tmp/$platform" "$platform"
done
mkdir -p "$test_tmp/no-boot-package"
# Root ignores both fixtures and would ask the machine's own boot package, so
# as root the cases before the platform ones get a dispatcher that registers
# nothing, and the platform ones are skipped.
if (( EUID == 0 )); then
  printf '#!/bin/bash\nexit 0\n' >"$stub_bin/omarchy-lifecycle-dispatch"
  chmod +x "$stub_bin/omarchy-lifecycle-dispatch"
fi

run_update() {
  local platform=${PLATFORM:-x86}
  OMARCHY_REPLACED_DIR="$replaced" \
    RETRY_FAILS="${RETRY_FAILS:-}" \
    RETRY_INSTALLS="${RETRY_INSTALLS:-}" \
    PACMAN_ATTEMPTS="$test_tmp/attempts" \
    CONFLICT_REPORT="$test_tmp/report" \
    OWNED_PATHS="${OWNED_PATHS:-}" \
    OMARCHY_PROC_ROOT="$test_tmp/$platform/proc" \
    OMARCHY_LIFECYCLE_ROOT="${LIFECYCLE_ROOT:-$test_tmp/no-boot-package}" \
    PATH="$stub_bin:$test_tmp/$platform/bin:$ROOT/bin:$PATH" \
    bash "$ROOT/bin/omarchy-update-system-pkgs"
}

# $1 blamed package, $2 path, $3 optional owning package.
write_report() {
  echo 0 >"$test_tmp/attempts"
  {
    echo "error: failed to commit transaction (conflicting files)"
    echo "$1: $2 exists in filesystem${3:+ (owned by $3)}"
  } >"$test_tmp/report"
}

# Raw conflict lines, for reports the recovery must refuse wholesale.
write_raw_report() {
  echo 0 >"$test_tmp/attempts"
  {
    echo "error: failed to commit transaction (conflicting files)"
    printf '%s\n' "$@"
  } >"$test_tmp/report"
}

work="$test_tmp/work"
fresh_work() {
  rm -rf "$work" "$replaced"
  mkdir -p "$work"
}

# An unowned path one of the packages is taking over.
fresh_work
stray="$work/omarchy-fcitx5.service"
echo "stray content" >"$stray"
write_report omarchy-settings-dev "$stray"
run_update >"$test_tmp/out" 2>"$test_tmp/err" ||
  fail "an unowned file conflict is not resolved"
[[ ! -e $stray ]] ||
  fail "the file is left in pacman's way"
pass "a file pacman is taking over is moved out of its way"

# Kept out of the directory it came from, where SDDM and systemd-sleep read
# every file and every executable respectively.
[[ -z $(ls -A "$work") ]] ||
  fail "something is left in the directory the replaced file came from"
grep -qx "stray content" "$replaced$stray" ||
  fail "the replaced file is destroyed rather than kept out of the way"
pass "the replaced file is quarantined outside the directory it came from"

# A real fight between packages, not Omarchy's leftovers. pacman appends
# "(owned by ...)" here.
fresh_work
echo "theirs" >"$stray"
write_report omarchy-settings-dev "$stray" someone-else
if run_update >"$test_tmp/out" 2>"$test_tmp/err"; then
  fail "a file owned by another package is silently taken"
fi
[[ -e $stray && ! -e $replaced$stray ]] ||
  fail "a file owned by another package is silently taken"
pass "a conflict owned by another package stops the upgrade instead of being taken"

# Report reads unowned, database disagrees: the parse is never the only thing
# between a retry and another package's file.
fresh_work
echo "theirs" >"$stray"
write_report omarchy-settings-dev "$stray"
if OWNED_PATHS="$stray" run_update >"$test_tmp/out" 2>"$test_tmp/err"; then
  fail "pacman -Qo is not consulted before moving a file"
fi
[[ -e $stray && ! -e $replaced$stray ]] ||
  fail "pacman -Qo is not consulted before moving a file"
pass "an owned path is left alone even when the report reads as unowned"

# A name prefix is not a namespace; only the packages that own system paths.
fresh_work
echo "stray" >"$stray"
write_report omarchy-chromium-bin "$stray"
if run_update >"$test_tmp/out" 2>"$test_tmp/err"; then
  fail "an optional omarchy-prefixed package gets its conflicts auto-resolved"
fi
pass "only the packages that own system paths get their conflicts resolved"

# Not Omarchy's conflict to resolve.
fresh_work
echo "stray" >"$stray"
write_report some-other-pkg "$stray"
if run_update >"$test_tmp/out" 2>"$test_tmp/err"; then
  fail "a conflict from an unrelated package is auto-resolved"
fi
pass "a conflict from a non-Omarchy package is left for a human"

# The Snapdragon device trees live on the ESP, which a snapshot restore does not
# roll back, so the rolled-back package no longer owns the newer trees and the
# next update aborts on them. The same takeover clears them.
fresh_work
dtb="$work/boot/dtbs/linux-omarchy/qcom/sc7180-lenovo-10w.dtb"
mkdir -p "$(dirname "$dtb")"
echo "tree" >"$dtb"
write_report linux-omarchy-dtbs "$dtb"
run_update >"$test_tmp/out" 2>"$test_tmp/err" ||
  fail "a device tree a snapshot restore left behind is not resolved"
[[ ! -e $dtb ]] ||
  fail "the device tree is left in pacman's way"
grep -qx "tree" "$replaced$dtb" ||
  fail "the device tree is destroyed rather than kept out of the way"
pass "a device tree a snapshot restore left behind is moved out of the way"

# A restore leaves every tree the newer package added, and the update reports
# them all; moving only some would leave the retry blocked by the rest.
fresh_work
dtb_dir="$work/boot/dtbs/linux-omarchy/qcom"
mkdir -p "$dtb_dir"
echo "tree" >"$dtb_dir/sc7180-lenovo-10w.dtb"
echo "tree" >"$dtb_dir/sc8180xp-xiaomi-book-s.dtb"
write_raw_report \
  "linux-omarchy-dtbs: $dtb_dir/sc7180-lenovo-10w.dtb exists in filesystem" \
  "linux-omarchy-dtbs: $dtb_dir/sc8180xp-xiaomi-book-s.dtb exists in filesystem"
run_update >"$test_tmp/out" 2>"$test_tmp/err" ||
  fail "device trees a snapshot restore left behind are not all resolved"
[[ -z $(ls -A "$dtb_dir") ]] ||
  fail "a device tree is left in pacman's way"
pass "every device tree a snapshot restore left behind is moved out of the way"

# The trees go into the UKI, so a failed retry must put them back, not leave the
# next boot image build without them.
fresh_work
dtb="$work/boot/dtbs/linux-omarchy/qcom/sc7180-lenovo-10w.dtb"
mkdir -p "$(dirname "$dtb")"
echo "tree" >"$dtb"
write_report linux-omarchy-dtbs "$dtb"
if RETRY_FAILS=1 run_update >"$test_tmp/out" 2>"$test_tmp/err"; then
  fail "a failed retry reports success"
fi
[[ $(cat "$test_tmp/attempts") == 2 ]] ||
  fail "the device tree is never taken over, so nothing is retried"
grep -qx "tree" "$dtb" ||
  fail "a failed retry strands the device tree in the quarantine"
pass "a failed retry puts the device tree back"

# The path is used literally, so glob characters in a name mean nothing.
fresh_work
globby="$work/omarchy-[1].conf"
echo "globby" >"$globby"
write_report omarchy-settings-dev "$globby"
run_update >"$test_tmp/out" 2>"$test_tmp/err" ||
  fail "a path whose name contains glob characters is not resolved"
[[ -f "$replaced$globby" && ! -e "$globby" ]] ||
  fail "a path whose name contains glob characters is treated as a pattern"
pass "a path whose name would act as a glob is moved literally"

# A leftover directory is cleared the same way a file is.
fresh_work
conflict_dir="$work/omarchy-dir"
mkdir -p "$conflict_dir"
write_report omarchy-settings-dev "$conflict_dir"
run_update >"$test_tmp/out" 2>"$test_tmp/err" ||
  fail "a conflicting directory is not cleared out of pacman's way"
[[ -d "$replaced$conflict_dir" && ! -e $conflict_dir ]] ||
  fail "a conflicting directory is left in place"
pass "a conflicting directory is moved away"

# A space is legal in a package path; the parse must not truncate it.
fresh_work
spaced="$work/omarchy theme.conf"
echo "spaced" >"$spaced"
write_report omarchy-settings-dev "$spaced"
run_update >"$test_tmp/out" 2>"$test_tmp/err" ||
  fail "a conflicting path containing a space is not resolved"
[[ -f "$replaced$spaced" && ! -e "$spaced" ]] ||
  fail "a conflicting path containing a space is truncated"
pass "a conflicting path containing a space is parsed whole"

# An earlier quarantined copy is the more original one, and might not be ours.
fresh_work
echo "current" >"$stray"
mkdir -p "$replaced$work"
echo "from an earlier run" >"$replaced$stray"
write_report omarchy-settings-dev "$stray"
run_update >"$test_tmp/out" 2>"$test_tmp/err" ||
  fail "a conflict with an existing quarantined copy is not resolved"
grep -qrx "from an earlier run" "$replaced" ||
  fail "an existing quarantined copy is destroyed to make room for a new one"
pass "an existing quarantined copy survives a later run needing the same name"

# mv without -T would move the source inside an existing destination directory.
fresh_work
echo "ours" >"$stray"
mkdir -p "$replaced$stray"
write_report omarchy-settings-dev "$stray"
run_update >"$test_tmp/out" 2>"$test_tmp/err" ||
  fail "a conflict whose destination is a directory is not resolved"
[[ -f "$replaced$stray" ]] ||
  fail "the leftover was moved inside the existing destination directory"
pass "an existing destination directory is replaced, not moved into"

# One healable conflict beside one that is not. Moving only the first leaves the
# retry blocked by the second, and that config inactive for nothing.
fresh_work
echo "ours" >"$stray"
write_raw_report \
  "omarchy-settings-dev: $stray exists in filesystem" \
  "some-package: $work/theirs exists in filesystem (owned by other-package)"
if run_update >"$test_tmp/out" 2>"$test_tmp/err"; then
  fail "an upgrade with an unhealable conflict reports success"
fi
[[ -e $stray && ! -e $replaced$stray ]] ||
  fail "a healable conflict is moved even though another conflict dooms the retry"
pass "nothing moves unless every reported conflict is healable"

# The retry can still fail for an unrelated reason. Leave nothing inactive.
fresh_work
echo "ours" >"$stray"
write_report omarchy-settings-dev "$stray"
if RETRY_FAILS=1 run_update >"$test_tmp/out" 2>"$test_tmp/err"; then
  fail "a failed retry reports success"
fi
[[ -f $stray ]] ||
  fail "a failed retry leaves the file moved away and inactive"
grep -qx "ours" "$stray" ||
  fail "the restored file is not the original content"
[[ $(cat "$test_tmp/attempts") == 2 ]] ||
  fail "the handler and the upgrade re-invoke each other instead of stopping"
pass "a failed retry puts the files back, without re-invoking the handler"

# A retry that failed after committing the files has nothing to restore, and
# should not announce a restore it is not doing.
fresh_work
echo "ours" >"$stray"
write_report omarchy-settings-dev "$stray"
if RETRY_FAILS=1 RETRY_INSTALLS="$stray" run_update >"$test_tmp/out" 2>"$test_tmp/err"; then
  fail "a failed retry reports success"
fi
grep -qi "restoring" "$test_tmp/out" "$test_tmp/err" &&
  fail "a restore is announced when no file is put back"
grep -qx "packaged" "$stray" ||
  fail "the file pacman installed was overwritten by the restore"
pass "no restore is announced when there is nothing to put back"

# A dangling symlink reads as absent to -e, so a relative link that no longer
# resolves from inside the quarantine must still be recognised and put back.
fresh_work
ln -s ./neighbour "$stray"
write_report omarchy-settings-dev "$stray"
if RETRY_FAILS=1 run_update >"$test_tmp/out" 2>"$test_tmp/err"; then
  fail "a failed retry reports success"
fi
[[ -L $stray ]] ||
  fail "a symlink that dangles from the quarantine is never restored"
pass "a dangling symlink is restored rather than stranded in the quarantine"

# The handler acts on a pacman report; an old or hand-written one would move
# live files aside for an upgrade that is not happening.
fresh_work
echo "ours" >"$stray"
write_report omarchy-settings-dev "$stray"
if PATH="$stub_bin:$ROOT/bin:$PATH" OMARCHY_REPLACED_DIR="$replaced" \
  bash "$ROOT/bin/omarchy-update-system-pkgs-when-conflicted" "$test_tmp/report" \
  >"$test_tmp/out" 2>"$test_tmp/err"; then
  fail "the handler acts on a report handed to it outside an update"
fi
[[ -f $stray ]] ||
  fail "the handler moved a live file when run outside an update"
pass "the handler refuses a report handed to it outside an update"

# The happy path must not pay for any of this.
fresh_work
: >"$test_tmp/report"
echo 1 >"$test_tmp/attempts"
run_update >"$test_tmp/out" 2>"$test_tmp/err" ||
  fail "a clean upgrade fails"
[[ $(cat "$test_tmp/attempts") == 2 ]] ||
  fail "a clean upgrade runs more than one pacman transaction"
pass "a clean upgrade runs a single pacman transaction"

# A platform whose boot package owns files no package does vouches for a
# takeover before anything moves. Only a boot package's answer lets it through.
require_platform_fixtures "the platform's say over a takeover"

boot_package="$test_tmp/boot-package"
mkdir -p "$boot_package/usr/lib/omarchy/mac-boot"
cat >"$boot_package/usr/lib/omarchy/mac-boot/update-takeover" <<SH
#!/bin/bash
printf '%s\\n' "\$@" >"$test_tmp/vouched"
exit "\$(cat "$test_tmp/takeover-status")"
SH
chmod 755 "$boot_package/usr/lib/omarchy/mac-boot/update-takeover"
chmod -R go-w "$boot_package"

fresh_work
echo "ours" >"$stray"
write_report omarchy-settings "$stray"
echo 0 >"$test_tmp/takeover-status"
rm -f "$test_tmp/vouched"
PLATFORM=aarch64-apple LIFECYCLE_ROOT="$boot_package" run_update >"$test_tmp/out" 2>"$test_tmp/err" ||
  fail "a takeover the boot package vouches for goes ahead" "$(cat "$test_tmp/err")"
[[ ! -e $stray && -f $replaced$stray && $(cat "$test_tmp/vouched") == "$stray" ]] ||
  fail "the boot package is asked about exactly the files that move"
pass "apple: a takeover the boot package vouches for goes ahead"

fresh_work
echo "ours" >"$stray"
write_report omarchy-settings "$stray"
echo 1 >"$test_tmp/takeover-status"
if PLATFORM=aarch64-apple LIFECYCLE_ROOT="$boot_package" run_update >"$test_tmp/out" 2>"$test_tmp/err"; then
  fail "a takeover the boot package refuses stops the upgrade"
fi
[[ -f $stray && ! -e $replaced$stray && $(cat "$test_tmp/attempts") == 1 ]] ||
  fail "a refused takeover moves nothing and retries nothing"
grep -Fq "$stray" "$test_tmp/err" || fail "a refused takeover names the files it keeps" "$(cat "$test_tmp/err")"
pass "apple: a takeover the boot package refuses moves nothing"

# A Mac without its boot package, or with one too old to answer, keeps the files.
older="$test_tmp/older-boot-package"
mkdir -p "$older/usr/lib/omarchy/mac-boot" "$older/var/lib/pacman/local/omarchy-mac-boot-20260921-10"
for root in "$test_tmp/no-boot-package" "$older"; do
  fresh_work
  echo "ours" >"$stray"
  write_report omarchy-settings "$stray"
  if PLATFORM=aarch64-apple LIFECYCLE_ROOT="$root" run_update >"$test_tmp/out" 2>"$test_tmp/err"; then
    fail "a Mac whose boot package can't answer keeps the files" "$root"
  fi
  [[ -f $stray && ! -e $replaced$stray ]] || fail "a Mac whose boot package can't answer moves nothing" "$root"
  grep -Fq omarchy-mac-boot "$test_tmp/err" || fail "the refusal names the boot package" "$(cat "$test_tmp/err")"
done
pass "apple: a Mac whose boot package can't answer keeps the files"

# x86 with Mac entrypoints on disk still takes over as before, asking no one.
fresh_work
echo "ours" >"$stray"
write_report omarchy-settings "$stray"
echo 1 >"$test_tmp/takeover-status"
rm -f "$test_tmp/vouched"
LIFECYCLE_ROOT="$boot_package" run_update >"$test_tmp/out" 2>"$test_tmp/err" ||
  fail "x86 takes over as before" "$(cat "$test_tmp/err")"
[[ ! -e $stray && ! -e $test_tmp/vouched ]] || fail "x86 asks no boot package"
pass "x86 takes over as before, asking no boot package"

# pacman gives up on a partial download when the server answers its resume with
# the whole file. The upgrade then drops that partial file and downloads it again
# from the start, once.
download_cache="$test_tmp/download-cache"
part="$download_cache/pkg-1-1-x86_64.pkg.tar.zst.part"
other_part="$download_cache/other-1-1-x86_64.pkg.tar.zst.part"
# $1 is the download failure the pacman stub reports, if any. Without one the
# stub's first run succeeds, as in the clean upgrade case above.
run_download() {
  fresh_work
  : >"$test_tmp/report"
  if [[ -n ${1:-} ]]; then echo 0 >"$test_tmp/attempts"; else echo 1 >"$test_tmp/attempts"; fi
  : >"$test_tmp/sudo"
  DOWNLOAD_FAILURE="${1:-}" DOWNLOAD_CACHE="$download_cache" SUDO_CALLS="$test_tmp/sudo" \
    run_update >"$test_tmp/out" 2>"$test_tmp/err"
}

# Privileged removals only; the upgrade itself runs through sudo as well.
removals() {
  grep -c '^rm ' "$test_tmp/sudo" || true
}

# Each case starts from a fresh pair of cache directories.
reset_download_cache() {
  rm -rf "$download_cache" "$download_cache-other"
  mkdir -p "$download_cache" "$download_cache-other" "$download_cache-other/sub"
}

reset_download_cache
echo partial >"$part"
echo partial >"$other_part"
run_download range || fail "a partial download the server cannot resume stops the update"
[[ $(cat "$test_tmp/attempts") == 2 ]] || fail "the upgrade is not retried once the partial file is gone"
[[ ! -e $part ]] || fail "the partial file pacman could not resume is kept"
[[ -e $other_part ]] || fail "a partial file pacman did not name is removed"
(( $(removals) == 1 )) || fail "the partial files are not removed in one privileged call"
pass "a partial download the server cannot resume is dropped and fetched again"

reset_download_cache
echo partial >"$part"
if run_download range-always; then
  fail "a server that never resumes reports success"
fi
[[ $(cat "$test_tmp/attempts") == 2 ]] || fail "a server that never resumes gets more than one fresh download"
pass "the fresh download is tried once, not in a loop"

reset_download_cache
echo partial >"$part"
status=0
run_download stall || status=$?
(( status == 1 )) && [[ $(cat "$test_tmp/attempts") == 1 && -e $part ]] && (( $(removals) == 0 )) ||
  fail "an unrelated download failure is retried, changes status, or removes the partial file"
pass "other download failures keep their partial files and their status"

reset_download_cache
run_download || fail "a clean upgrade fails"
[[ $(cat "$test_tmp/attempts") == 2 ]] && (( $(removals) == 0 )) || fail "a clean upgrade runs pacman more than once"
pass "a clean download runs pacman once"

# Names in the report are text from pacman, so only a plain package file name in
# the cache is ever removed.
reset_download_cache
mkdir -p "$download_cache-other/sub"
echo keep >"$test_tmp/outside-1-1-x86_64.pkg.tar.zst.part"
echo keep >"$download_cache-other/sub/dir-1-1-x86_64.pkg.tar.zst.part"
echo keep >"$download_cache/notes.txt.part"
status=0
run_download range-unsafe || status=$?
(( status == 1 )) && [[ $(cat "$test_tmp/attempts") == 1 ]] && (( $(removals) == 0 )) ||
  fail "a name that is not a plain package file leads to a retry"
[[ -e $test_tmp/outside-1-1-x86_64.pkg.tar.zst.part && -e $download_cache-other/sub/dir-1-1-x86_64.pkg.tar.zst.part && -e $download_cache/notes.txt.part ]] ||
  fail "a file named in the report is removed outside the package cache rules"
pass "names that are not plain package files are ignored"
