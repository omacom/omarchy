#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_platform_fixtures "platform package lists"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export OMARCHY_PATH="$ROOT"
export PATH="$ROOT/bin:$PATH"

names() {
  sed -e 's/[[:space:]]*#.*$//' -e '/^[[:space:]]*$/d' "$@"
}

base=$(names "$ROOT/install/omarchy-base.packages")
aarch64=$(names "$ROOT/install/omarchy-aarch64.packages")

for platform in aarch64-apple aarch64 x86; do
  fake_platform "$work/$platform" "$platform"
  defaults=$(OMARCHY_PROC_ROOT="$work/$platform/proc" PATH="$work/$platform/bin:$ROOT/bin:$PATH" omarchy-pkg-defaults)
  [[ $defaults == "$(omarchy-pkg-defaults "$platform")" ]] ||
    fail "$platform: the detected platform selects its own list"
  printf '%s\n' "$defaults" >"$work/$platform.packages"

  grep -Fxq superwhisper-bin "$work/$platform.packages" || fail "$platform: Superwhisper is a default package"
  grep -Fxq omarchy-dictation "$work/$platform.packages" || fail "$platform: Omarchy Dictation is a default package"
  [[ -z $(sort "$work/$platform.packages" | uniq -d) ]] || fail "$platform: each package is listed once"
  # aarch64 platforms leave out the base packages only x86_64 builds, and
  # Apple Silicon also leaves out omarchy-boot-secure (Macs boot via m1n1).
  expected_base=$base
  if [[ $platform != "x86" ]]; then
    skips=$(names "$ROOT/install/omarchy-x86_64-only.packages")
    if [[ $platform == "aarch64-apple" ]]; then
      skips=$(printf '%s\nomarchy-boot-secure\n' "$skips" | sed '/^$/d')
    fi
    if [[ -n $skips ]]; then
      expected_base=$(grep -vxF -f <(printf '%s\n' "$skips") <<<"$base")
    fi
  fi
  [[ $(head -n "$(wc -l <<<"$expected_base")" "$work/$platform.packages") == "$expected_base" ]] ||
    fail "$platform: the base list comes first, unchanged"

  case $platform in
    x86)
      [[ $defaults == "$base" ]] || fail "x86_64 installs exactly the base list"
      [[ $defaults == "$(grep -v '^#' "$ROOT/install/omarchy-base.packages" | grep -v '^$')" ]] ||
        fail "x86_64 installs what omarchy-reinstall-pkgs read from the base list before"
      ;;
    *)
      while IFS= read -r package; do
        grep -Fxq "$package" "$work/$platform.packages" || fail "$platform: aarch64 addition $package"
      done <<<"$aarch64"
      ;;
  esac

  # The Mac's packages, and wf-recorder, which records its screen: nothing else
  # captures on Apple Silicon.
  for package in omarchy-mac omarchy-mac-boot wf-recorder; do
    if [[ $platform == "aarch64-apple" ]]; then
      grep -Fxq "$package" "$work/$platform.packages" || fail "Apple Silicon adds $package"
    else
      ! grep -Fxq "$package" "$work/$platform.packages" || fail "$platform: no $package"
    fi
  done
done
pass "each platform composes the base, architecture and platform lists"

# A hardware family's own list joins only that family's set, after the base and
# architecture lists; plain aarch64 composes the others alone.
tree="$work/tree"
mkdir -p "$tree/install"
cp "$ROOT"/install/omarchy-*.packages "$tree/install/"
printf '# test addition\nexample-board-support\nzram-generator\n' >"$tree/install/omarchy-aarch64-apple.packages"
for platform in aarch64-apple aarch64 x86; do
  defaults=$(OMARCHY_PATH="$tree" omarchy-pkg-defaults "$platform")
  if [[ $platform == "aarch64-apple" ]]; then
    [[ $(tail -n 1 <<<"$defaults") == "example-board-support" ]] || fail "a platform list is added after the others" "$defaults"
    (( $(grep -cx zram-generator <<<"$defaults") == 1 )) || fail "a name in two lists is installed once" "$defaults"
  else
    ! grep -Fxq example-board-support <<<"$defaults" || fail "$platform: another platform's list stays out"
  fi
done
pass "a platform list joins only its own platform's set"

# Snapdragon, Googlebooks, the N1x and the GB10 add their own lists after the
# aarch64 additions; no other platform gets them.
names_of() { sed -e 's/[[:space:]]*#.*$//' -e '/^[[:space:]]*$/d' "$ROOT/install/omarchy-$1.packages"; }
for family in aarch64-qualcomm aarch64-googlebook aarch64-n1x aarch64-gb10; do
  defaults=$(OMARCHY_PATH="$ROOT" omarchy-pkg-defaults "$family")
  [[ $(tail -n "$(names_of "$family" | wc -l)" <<<"$defaults") == "$(names_of "$family")" ]] ||
    fail "$family's own list comes last" "$defaults"
  while IFS= read -r package; do
    grep -Fxq "$package" <<<"$defaults" || fail "$family keeps the aarch64 addition $package"
  done < <(names_of aarch64)
  # Use the tree with a synthetic Apple list: two families can request the
  # same package independently, as Apple Silicon and Snapdragon do for wf-recorder.
  for other in aarch64 aarch64-apple x86; do
    while IFS= read -r package; do
      ! grep -Fxq "$package" <<<"$(OMARCHY_PATH="$tree" omarchy-pkg-defaults "$other")" ||
        fail "$other leaves out $family's $package"
    done < <(names_of "$family")
  done
done
grep -Fxq linux-omarchy <<<"$(names_of aarch64-n1x)" || fail "the N1x list names its kernel"
for platform in aarch64-apple aarch64-qualcomm aarch64-googlebook; do
  grep -Fxq wf-recorder <<<"$(names_of "$platform")" || fail "$platform lists the recorder that works on its GPU"
done
! grep -Eq 'proart|asus|xps' <<<"$(names_of aarch64-n1x)" || fail "a single N1x model's packages stay with its hardware setup"
pass "Snapdragon, Googlebooks, the N1x and the GB10 add their own lists, and only they do"

# Image builders written before the platform names settled pass the old names.
for legacy in apple-silicon:aarch64-apple generic-aarch64:aarch64 generic:x86 qualcomm:aarch64-qualcomm; do
  [[ $(omarchy-pkg-defaults "${legacy%%:*}") == "$(omarchy-pkg-defaults "${legacy#*:}")" ]] ||
    fail "the old name ${legacy%%:*} composes the ${legacy#*:} set"
done
pass "the old platform names compose the same sets"

# Base packages that only x86_64 builds stay out of every aarch64 set;
# omarchy-boot-secure ships on x86 and UEFI aarch64, never Apple Silicon or Googlebooks.
for platform in x86 aarch64 aarch64-apple aarch64-qualcomm aarch64-googlebook aarch64-n1x aarch64-gb10; do
  defaults=$(OMARCHY_PATH="$ROOT" omarchy-pkg-defaults "$platform")
  while read -r name; do
    [[ -n $name && $name != \#* ]] || continue
    if [[ $platform == "x86" ]]; then
      grep -Fxq "$name" <<<"$defaults" || fail "x86_64 keeps $name"
    else
      ! grep -Fxq "$name" <<<"$defaults" || fail "$platform leaves out the x86_64-only $name"
    fi
  done <"$ROOT/install/omarchy-x86_64-only.packages"
  if [[ $platform == "aarch64-apple" || $platform == "aarch64-googlebook" ]]; then
    ! grep -Fxq omarchy-boot-secure <<<"$defaults" || fail "$platform leaves out omarchy-boot-secure"
  else
    grep -Fxq omarchy-boot-secure <<<"$defaults" || fail "$platform includes omarchy-boot-secure"
  fi
done
# Exercise x86_64-only exclusion even when the real exclusion list is empty.
printf '# synthetic test\nzram-generator\nsuperwhisper-bin\n' >"$tree/install/omarchy-x86_64-only.packages"
for platform in x86 aarch64 aarch64-apple aarch64-qualcomm aarch64-googlebook aarch64-n1x aarch64-gb10; do
  defaults=$(OMARCHY_PATH="$tree" omarchy-pkg-defaults "$platform")
  if [[ $platform == "x86" ]]; then
    grep -Fxq superwhisper-bin <<<"$defaults" || fail "x86 keeps synthetic x86_64-only package"
  else
    ! grep -Fxq superwhisper-bin <<<"$defaults" || fail "$platform leaves out synthetic x86_64-only package"
  fi
done
pass "base packages only x86_64 builds stay out of every aarch64 set, and omarchy-boot-secure stays off Apple Silicon and Googlebooks"

! omarchy-pkg-defaults riscv 2>/dev/null || fail "an unknown platform is refused"
failing_bin="$work/failing-bin"
mkdir -p "$failing_bin"
printf '#!/bin/bash\nexit 1\n' >"$failing_bin/omarchy-hw-platform"
chmod +x "$failing_bin/omarchy-hw-platform"
! PATH="$failing_bin:$ROOT/bin:$PATH" omarchy-pkg-defaults >/dev/null 2>&1 || fail "a platform the detector cannot tell is refused"
pass "an unknown or undetectable platform is refused"

# omarchy-reinstall-pkgs installs the detected platform's set.
mkdir -p "$work/stubs"
cat >"$work/stubs/omarchy-update-pacman" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$STUB_LOG"
SH
cat >"$work/stubs/omarchy-refresh-pacman" <<'SH'
#!/bin/bash
printf 'refresh %s\n' "$*" >>"$STUB_LOG"
[[ -z ${REFRESH_FAILS:-} ]]
SH
cat >"$work/stubs/omarchy-update-boot" <<'SH'
#!/bin/bash
tail -n 1 "$STUB_LOG" >"$STUB_LOG.verified"
[[ -z ${VERIFY_FAILS:-} ]]
SH
# INSTALLED names the packages pacman reports as installed.
cat >"$work/stubs/pacman" <<'SH'
#!/bin/bash
# Like pacman, -Q finds omarchy-dev by the omarchy it provides.
[[ $1 == "-Q" || $1 == "-Qq" ]] && [[ $2 == "--" ]] || exit 1
name=$(grep -Fx "$3" <<<"${INSTALLED:-}" || grep -Fx "$3-dev" <<<"${INSTALLED:-}") || exit 1
echo "$name"
SH
chmod +x "$work/stubs/"*

for platform in aarch64 x86; do
  export STUB_LOG="$work/$platform.log"
  : >"$STUB_LOG"
  OMARCHY_PROC_ROOT="$work/$platform/proc" PATH="$work/stubs:$work/$platform/bin:$ROOT/bin:$PATH" \
    omarchy-reinstall-pkgs
  expected="-Syu --noconfirm --ask 4 --needed $(tr '\n' ' ' <"$work/$platform.packages")"
  [[ $(tail -n 1 "$STUB_LOG") == "${expected% }" ]] ||
    fail "$platform: reinstall installs the platform's default set" "$(tail -n 1 "$STUB_LOG")"
done
pass "omarchy-reinstall-pkgs installs the platform's default set"

# A JACK server the ARM migration kept would be removed for pipewire-jack, so
# it is left out there.
grep -Fxq pipewire-jack "$work/aarch64.packages" || fail "aarch64 defaults include pipewire-jack"
export STUB_LOG="$work/jack.log"
expected="-Syu --noconfirm --ask 4 --needed $(grep -vx pipewire-jack "$work/aarch64.packages" | tr '\n' ' ')"
for server in jack2 jack; do
  : >"$STUB_LOG"
  INSTALLED=$server OMARCHY_PROC_ROOT="$work/aarch64/proc" PATH="$work/stubs:$work/aarch64/bin:$ROOT/bin:$PATH" \
    omarchy-reinstall-pkgs
  [[ $(tail -n 1 "$STUB_LOG") == "${expected% }" ]] ||
    fail "aarch64: reinstall keeps an installed $server" "$(tail -n 1 "$STUB_LOG")"
done
pass "omarchy-reinstall-pkgs leaves pipewire-jack out where jack or jack2 is installed"

# Reinstall requests the platform's default channel explicitly; a failed refresh
# stops the reinstall.
reinstall_on() {
  local platform=$1
  export STUB_LOG="$work/channel.log"
  : >"$STUB_LOG"
  OMARCHY_PROC_ROOT="$work/$platform/proc" PATH="$work/stubs:$work/$platform/bin:$ROOT/bin:$PATH" \
    omarchy-reinstall-pkgs >"$work/channel.out" 2>&1
}
# A Googlebook's own detection is hw-platform-test.sh's to check.
mkdir -p "$work/aarch64-googlebook/bin"
printf '#!/bin/bash\necho aarch64-googlebook\n' >"$work/aarch64-googlebook/bin/omarchy-hw-platform"
chmod +x "$work/aarch64-googlebook/bin/omarchy-hw-platform"
omarchy-pkg-defaults aarch64-googlebook >"$work/aarch64-googlebook.packages"
for platform in x86 aarch64 aarch64-apple aarch64-googlebook; do
  reinstall_on "$platform" || fail "$platform: reinstall completes" "$(cat "$work/channel.out")"
  if [[ $platform == "aarch64-apple" || $platform == "aarch64-googlebook" ]]; then expected_channel=edge; else expected_channel=stable; fi
  [[ $(head -n 1 "$STUB_LOG") == "refresh $expected_channel" ]] || fail "$platform: reinstall refreshes on $expected_channel" "$(cat "$STUB_LOG")"
  expected="-Syu --noconfirm --ask 4 --needed $(tr '\n' ' ' <"$work/$platform.packages")"
  [[ $(tail -n 1 "$STUB_LOG") == "${expected% }" ]] || fail "$platform: reinstall installs the platform's set"
done
pass "omarchy-reinstall-pkgs explicitly refreshes the platform's default channel"

# A Googlebook's boot images are checked after the last package change, and one
# on the release packages is turned away before anything changes.
for platform in x86 aarch64 aarch64-apple aarch64-googlebook; do
  rm -f "$work/channel.log.verified"
  reinstall_on "$platform" || fail "$platform: reinstall completes" "$(cat "$work/channel.out")"
  if [[ $platform == "aarch64-googlebook" ]]; then
    cmp -s <(tail -n 1 "$STUB_LOG") "$work/channel.log.verified" || fail "a Googlebook verifies its boot images last"
  else
    [[ ! -e $work/channel.log.verified ]] || fail "$platform: reinstall leaves the boot check to the update"
  fi
done
! VERIFY_FAILS=1 reinstall_on aarch64-googlebook || fail "a Googlebook's reinstall fails with its boot check"
! INSTALLED=omarchy reinstall_on aarch64-googlebook || fail "a Googlebook on the release packages is refused"
[[ ! -s $STUB_LOG ]] || fail "the refusal comes before any package change" "$(cat "$STUB_LOG")"
grep -Fq "omarchy channel set edge" "$work/channel.out" || fail "the refusal names the command to run"
INSTALLED=omarchy-dev reinstall_on aarch64-googlebook || fail "a Googlebook on edge is not refused" "$(cat "$work/channel.out")"
INSTALLED=omarchy reinstall_on aarch64-apple || fail "Apple Silicon is not turned away" "$(cat "$work/channel.out")"
pass "omarchy-reinstall-pkgs protects a Googlebook's boot images"

if REFRESH_FAILS=1 reinstall_on aarch64; then
  fail "reinstall stops when the refresh fails"
fi
[[ $(cat "$STUB_LOG") == "refresh stable" ]] || fail "reinstall runs nothing after a failed refresh" "$(cat "$STUB_LOG")"
pass "omarchy-reinstall-pkgs stops when the refresh fails"

export STUB_LOG="$work/undetected.log"
: >"$STUB_LOG"
if PATH="$failing_bin:$work/stubs:$ROOT/bin:$PATH" omarchy-reinstall-pkgs >/dev/null 2>&1; then
  fail "reinstall stops when the platform cannot be told"
fi
! grep -q -- '--needed' "$STUB_LOG" || fail "reinstall installs nothing when the platform cannot be told" "$(cat "$STUB_LOG")"
pass "omarchy-reinstall-pkgs stops when the platform cannot be told"

# Optional mirror lists stay free of duplicates and do not overlap base or each other.
other=$(names "$ROOT/install/omarchy-other.packages")
other_aarch64=$(names "$ROOT/install/omarchy-other-aarch64.packages")
[[ -z $(sort <<<"$other" | uniq -d) ]] || fail "omarchy-other.packages has no duplicate entries" "$(sort <<<"$other" | uniq -d)"
[[ -z $(sort <<<"$other_aarch64" | uniq -d) ]] || fail "omarchy-other-aarch64.packages has no duplicate entries" "$(sort <<<"$other_aarch64" | uniq -d)"
overlap_base=$(comm -12 <(sort <<<"$base") <(sort <<<"$other"))
[[ -z $overlap_base ]] || fail "omarchy-other.packages does not duplicate omarchy-base.packages" "$overlap_base"
overlap_other=$(comm -12 <(sort <<<"$other") <(sort <<<"$other_aarch64"))
[[ -z $overlap_other ]] || fail "omarchy-other.packages and omarchy-other-aarch64.packages do not overlap" "$overlap_other"
pass "optional mirror lists have no duplicates or overlap with base or each other"
