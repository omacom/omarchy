#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# omarchy-boot-sync's boot images take /etc/kernel/cmdline, Omarchy's defaults
# and every /etc/cmdline.d drop-in. A machine with no drop-ins (no
# hibernation, no hardware quirks) still gets its command line.

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

assemble() {
  bash -c '
    set -euo pipefail
    source <(sed -n "/^assemble_cmdline() {/,/^}/p" "$1")
    assemble_cmdline "$2"
  ' _ "$ROOT/bin/omarchy-boot-sync" "${1:-$tmp/root}"
}

mkdir -p "$tmp/root/etc/kernel"
echo "root=/dev/mapper/root rw" >"$tmp/root/etc/kernel/cmdline"
export OMARCHY_BOOT_CMDLINE_DEFAULTS=$tmp/defaults
echo "quiet splash" >"$OMARCHY_BOOT_CMDLINE_DEFAULTS"

# The exit status counts: the image build stops on a failed assembly.
out=$(assemble) && [[ $out == "root=/dev/mapper/root rw quiet splash" ]] ||
  fail "a machine without drop-ins gets its command line" "$(assemble 2>&1; echo "exit $?")"
pass "a machine without drop-ins gets its command line"

mkdir -p "$tmp/root/etc/cmdline.d"
printf '# only a comment\n' >"$tmp/root/etc/cmdline.d/zz-empty.conf"
printf 'resume=/dev/mapper/root\n' >"$tmp/root/etc/cmdline.d/resume.conf"
out=$(assemble) && [[ $out == "root=/dev/mapper/root rw quiet splash resume=/dev/mapper/root" ]] ||
  fail "drop-ins follow in name order, comments dropped" "$(assemble 2>&1; echo "exit $?")"
pass "drop-ins follow in name order, and one of only comments is no failure"

# Exact duplicate kernel parameters across /etc/kernel/cmdline, defaults, and
# drop-ins collapse to their last occurrence so later drop-ins keep precedence,
# while init arguments after -- and special/glob characters stay verbatim.
mkdir -p "$tmp/dedup-root/etc/kernel" "$tmp/dedup-root/etc/cmdline.d" "$tmp/dedup-glob"
touch "$tmp/dedup-glob/foo=expanded" "$tmp/dedup-glob/bar=1"
printf 'root=/dev/mapper/root rw loglevel=3 systemd.tty.term.console=dumb acpi_osi=!Linux&x|y\\z foo=* fmt=%%s\n' >"$tmp/dedup-root/etc/kernel/cmdline"
printf 'quiet splash loglevel=0 systemd.tty.term.console=dumb\n' >"$tmp/dedup-defaults"
printf 'loglevel=3 quiet\n' >"$tmp/dedup-root/etc/cmdline.d/01-override.conf"
printf -- '-- init-arg quiet init-arg bar=?\n' >"$tmp/dedup-root/etc/cmdline.d/02-init.conf"
expected_dedup='root=/dev/mapper/root rw acpi_osi=!Linux&x|y\z foo=* fmt=%s splash loglevel=0 systemd.tty.term.console=dumb loglevel=3 quiet -- init-arg quiet init-arg bar=?'
out=$(cd "$tmp/dedup-glob" && OMARCHY_BOOT_CMDLINE_DEFAULTS=$tmp/dedup-defaults assemble "$tmp/dedup-root") &&
  [[ $out == "$expected_dedup" ]] ||
  fail "duplicate tokens before -- collapse to last occurrence without touching init args or globs" "$out"
pass "duplicate tokens before -- collapse to last occurrence without touching init args or globs"

# /etc/kernel/cmdline without a trailing newline must stay separated from the
# defaults and drop-ins that follow it.
mkdir -p "$tmp/nonl-root/etc/kernel"
printf 'root=/dev/mapper/root rw' >"$tmp/nonl-root/etc/kernel/cmdline"
out=$(assemble "$tmp/nonl-root") && [[ $out == "root=/dev/mapper/root rw quiet splash" ]] ||
  fail "/etc/kernel/cmdline without a trailing newline stays separated from defaults" "$out"
pass "/etc/kernel/cmdline without a trailing newline stays separated from defaults"

# Quoted parameters with internal spaces stay intact as single tokens even when
# sharing a prefix, and exact duplicate quoted tokens collapse to their last
# occurrence (while quoted init arguments after -- stay verbatim).
mkdir -p "$tmp/quoted-root/etc/kernel" "$tmp/quoted-root/etc/cmdline.d"
printf 'root=/dev/mapper/root acpi_osi="Windows 2020" acpi_osi="Windows 2022"\n' >"$tmp/quoted-root/etc/kernel/cmdline"
out=$(assemble "$tmp/quoted-root") &&
  [[ $out == 'root=/dev/mapper/root acpi_osi="Windows 2020" acpi_osi="Windows 2022" quiet splash' ]] ||
  fail "quoted parameters with spaces sharing a prefix stay intact" "$out"
printf 'root=/dev/mapper/root acpi_osi="Windows 2020" acpi_osi="Windows 2022" note=\x27first val\x27\n' >"$tmp/quoted-root/etc/kernel/cmdline"
printf 'quiet acpi_osi="Windows 2020" note=\x27second val\x27 note=\x27first val\x27 -- arg="a b" arg="a b"\n' >"$tmp/quoted-root/etc/cmdline.d/01-quoted.conf"
expected_quoted=$'root=/dev/mapper/root acpi_osi="Windows 2022" splash quiet acpi_osi="Windows 2020" note=\'second val\' note=\'first val\' -- arg="a b" arg="a b"'
out=$(assemble "$tmp/quoted-root") && [[ $out == "$expected_quoted" ]] ||
  fail "quoted parameters with spaces are tokenized intact and exact duplicates collapse to last occurrence" "$out"
pass "quoted parameters with spaces are tokenized intact and exact duplicates collapse to last occurrence"

# Order-sensitive console parameters (console=*, earlycon, earlyprintk) keep
# non-consecutive repeats in order so both the first console of a given device
# type and the final /dev/console target are preserved, while consecutive
# identical console entries still collapse.
mkdir -p "$tmp/console-root/etc/kernel" "$tmp/console-root/etc/cmdline.d"
printf 'root=/dev/mapper/root console=ttyS0 console=ttyS1 earlycon=uart,io,0x3f8\n' >"$tmp/console-root/etc/kernel/cmdline"
printf 'console=ttyS0 earlycon=uart,io,0x2f8 earlycon=uart,io,0x3f8\n' >"$tmp/console-root/etc/cmdline.d/01-console.conf"
expected_console='root=/dev/mapper/root console=ttyS0 console=ttyS1 earlycon=uart,io,0x3f8 quiet splash console=ttyS0 earlycon=uart,io,0x2f8 earlycon=uart,io,0x3f8'
out=$(assemble "$tmp/console-root") && [[ $out == "$expected_console" ]] ||
  fail "non-consecutive console and earlycon repeats preserve both first and last positions" "$out"

printf 'root=/dev/mapper/root console=tty0 console=ttyS0\n' >"$tmp/console-root/etc/kernel/cmdline"
printf 'console=tty0\n' >"$tmp/console-root/etc/cmdline.d/01-console.conf"
out=$(assemble "$tmp/console-root") &&
  [[ $out == "root=/dev/mapper/root console=tty0 console=ttyS0 quiet splash console=tty0" ]] ||
  fail "console=tty0 console=ttyS0 console=tty0 keeps both first registration order and final /dev/console target" "$out"

printf 'root=/dev/mapper/root console=tty0 acpi=nospcr\n' >"$tmp/console-root/etc/kernel/cmdline"
printf 'console=tty0 console=ttyS0 console=ttyS0\n' >"$tmp/console-root/etc/cmdline.d/01-console.conf"
out=$(assemble "$tmp/console-root") &&
  [[ $out == "root=/dev/mapper/root console=tty0 acpi=nospcr quiet splash console=ttyS0" ]] ||
  fail "consecutive identical console tokens collapse without altering console order" "$out"
pass "order-sensitive console parameters preserve non-consecutive repeats and collapse consecutive duplicates"

# A restored root's swapfile moved: its image is derived with the new
# resume_offset. The command line goes into the manifest as it is, whatever
# characters it holds.
derive() {
  bash -c '
    set -euo pipefail
    source <(sed -n "/^\(kv_get\|image_dir\|image_get\|derive_image\)() {/,/^}/p; /^\(image_dir\|image_get\)() {.*}$/p" "$1")
    STORE=$2
    derive_image source "$3"
  ' _ "$ROOT/bin/omarchy-boot-sync" "$tmp/store" "$1"
}

mkdir -p "$tmp/store/images/source"
printf 'k\n' >"$tmp/store/images/source/vmlinuz"
printf 'i\n' >"$tmp/store/images/source/initramfs.img"
printf 'PKGBASE=linux-omarchy\nKVER=7.2\nCMDLINE=root=1 resume_offset=1\nCREATED=now\n' >"$tmp/store/images/source/manifest"
derived='root=1 resume_offset=2 acpi_osi=!Linux&x|y\z'
image=$(derive "$derived") || fail "an image is derived"
[[ $(sed -n 's/^CMDLINE=//p' "$tmp/store/images/$image/manifest") == "$derived" ]] ||
  fail "the derived image carries the command line verbatim" "$(cat "$tmp/store/images/$image/manifest")"
pass "a derived image's manifest carries its command line verbatim"

# Secure Boot switches belong in the kernel half before --, leaving init
# arguments after -- untouched and never expanding shell globs.
with_sb() {
  bash -c '
    set -euo pipefail
    source <(sed -n "/^SECURE_BOOT_SWITCHES=/p; /^cmdline_with_secure_boot() {/,/^}/p" "$1")
    cd "$2"
    cmdline_with_secure_boot "$3"
  ' _ "$ROOT/bin/omarchy-boot-sync" "$tmp/glob" "$1"
}

mkdir -p "$tmp/glob"
touch "$tmp/glob/a" "$tmp/glob/foo=expanded"
expected_sb="lockdown=integrity iommu.passthrough=0 intel_iommu=on sysctl.kernel.kexec_load_disabled=1"

out=$(with_sb "root=UUID=1 rw lockdown=none iommu.passthrough=1 -- init-arg lockdown=keep")
[[ $out == "root=UUID=1 rw $expected_sb -- init-arg lockdown=keep" ]] ||
  fail "Secure Boot switches go before -- and leave init args intact" "$out"

out=$(with_sb "")
[[ $out == "$expected_sb" ]] ||
  fail "empty command line emits Secure Boot switches without a leading space" "$out"

out=$(with_sb "root=UUID=1 foo=* -- bar=?")
[[ $out == "root=UUID=1 foo=* $expected_sb -- bar=?" ]] ||
  fail "cmdline_with_secure_boot preserves glob characters verbatim" "$out"
pass "cmdline_with_secure_boot inserts switches before -- without touching init args or expanding globs"
