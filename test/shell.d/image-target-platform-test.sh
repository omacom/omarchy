#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# omarchy-hw-platform answers with the image-target manifest while a root is
# being built, and with the hardware once it boots. Each world below is what one
# detector run sees: image/ is the root, proc/ its /proc (the host's device tree
# and PID 1), bin/ a uname for the CPU it runs on.

detector="$ROOT/bin/omarchy-hw-platform"
umask 022
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

apple_manifest=$'format=1\nplatform=aarch64-apple\n'

# $1 world, $2 CPU, then the host's device-tree tokens (none: no device tree).
world() {
  local dir="$test_tmp/worlds/$1" cpu=$2
  shift 2
  rm -rf "$dir"
  mkdir -p "$dir/image" "$dir/proc" "$dir/bin" "$dir/host"
  if (( $# )); then
    mkdir -p "$dir/proc/device-tree"
    printf '%s\0' "$@" >"$dir/proc/device-tree/compatible"
  fi
  cat >"$dir/bin/uname" <<SH
#!/bin/bash
[[ \${1:-} == -m ]] && { echo $cpu; exit 0; }
exec /usr/bin/uname "\$@"
SH
  chmod +x "$dir/bin/uname"
}

# $1 world, $2 how PID 1 sees the root: chroot (PID 1 is the build host's),
# own (PID 1 runs in the root, as in a PID namespace or a booted system),
# hidden (PID 1 is visible but its root is not, as for a normal user); $3 what
# PID 1 is, systemd unless named. Without a call the world has no /proc/1, as
# in a root without /proc or behind hidepid.
pid1() {
  local dir="$test_tmp/worlds/$1"
  mkdir -p "$dir/proc/1"
  echo "${3:-systemd}" >"$dir/proc/1/comm"
  case $2 in
    chroot) ln -s ../../host "$dir/proc/1/root" ;;
    own) ln -s ../../image "$dir/proc/1/root" ;;
    hidden) ;;
  esac
}

systemd_runs() {
  mkdir -p "$test_tmp/worlds/$1/image/run/systemd/system"
}

# $1 world, $2 manifest body.
manifest() {
  local image_dir="$test_tmp/worlds/$1/image/var/lib/omarchy/image"
  mkdir -p "$image_dir"
  chmod 0755 "$image_dir"
  printf '%s' "$2" >"$image_dir/target"
  chmod 0644 "$image_dir/target"
}

in_world() {
  local dir="$test_tmp/worlds/$1"
  shift
  OMARCHY_PROC_ROOT="$dir/proc" OMARCHY_IMAGE_ROOT="$dir/image" PATH="$dir/bin:$ROOT/bin:$PATH" "$@"
}

detect() {
  in_world "$1" "$detector" 2>"$test_tmp/error"
}

expect() {
  local name=$1 expected=$2 description=$3 actual
  actual=$(detect "$name") || fail "$description" "$(cat "$test_tmp/error")"
  [[ $actual == "$expected" ]] || fail "$description" "expected: $expected
actual:   $actual"
  pass "$description"
}

expect_refused() {
  local name=$1 message=$2 description=$3
  if detect "$name" >/dev/null; then
    fail "$description"
  fi
  grep -Fq "$message" "$test_tmp/error" || fail "$description explains itself" "$(cat "$test_tmp/error")"
  pass "$description"
}

# --- Root reads only the live system -----------------------------------------

root_runner=()
if (( EUID != 0 )); then
  root_runner=(unshare --user --map-root-user)
fi
if (( EUID == 0 )) || unshare --user --map-root-user true 2>/dev/null; then
  live=$("${root_runner[@]}" "$detector") || fail "root detects the live platform"
  apple_live=0
  "${root_runner[@]}" "$ROOT/bin/omarchy-hw-aarch64-apple" || apple_live=$?

  # A world that would make any environment-led detector answer with another
  # platform than the live one.
  if [[ $live == "aarch64-apple" ]]; then
    hostile=aarch64
    hostile_tokens=("raspberrypi,5-model-b" "brcm,bcm2712")
  else
    hostile=aarch64-apple
    hostile_tokens=("apple,j416c" "apple,t6021" "apple,arm-platform")
  fi
  world hostile aarch64 "${hostile_tokens[@]}"
  pid1 hostile chroot
  manifest hostile $'format=1\nplatform='"$hostile"$'\n'
  hostile_dir="$test_tmp/worlds/hostile"
  printf 'echo %s\nexit 0\n' "$hostile" >"$test_tmp/bash-env"

  # Exported functions shadow commands and even builtins in a plain bash, and
  # BASH_ENV runs before its first line; --clean-environment is what the
  # detector passes itself once it has restarted.
  hostile_env=(
    OMARCHY_PROC_ROOT="$hostile_dir/proc" OMARCHY_SYS_ROOT="$hostile_dir/sys" OMARCHY_IMAGE_ROOT="$hostile_dir/image"
    PATH="$hostile_dir/bin:$ROOT/bin:$PATH" BASH_ENV="$test_tmp/bash-env"
    'BASH_FUNC_uname%%=() { echo aarch64; }'
    'BASH_FUNC_mapfile%%=() { tokens=('"${hostile_tokens[0]}"'); }'
    'BASH_FUNC_stat%%=() { echo 0 644; }'
    'BASH_FUNC_dirname%%=() { echo '"$hostile_dir/bin"'; }'
  )
  printf '#!/bin/bash\necho %s\n' "$hostile" >"$hostile_dir/bin/omarchy-hw-platform"
  chmod +x "$hostile_dir/bin/omarchy-hw-platform"
  for flag in "" --clean-environment; do
    args=()
    [[ -z $flag ]] || args=("$flag")
    overridden=$(env "${hostile_env[@]}" "${root_runner[@]}" "$detector" "${args[@]}") ||
      fail "root detects the live platform with a hostile environment${flag:+ and $flag}"
    [[ $overridden == "$live" ]] ||
      fail "root ignores fixture roots, PATH, BASH_ENV and exported functions${flag:+ with $flag}" "live: $live
hostile: $overridden"
  done
  apple_hostile=0
  env "${hostile_env[@]}" "${root_runner[@]}" "$ROOT/bin/omarchy-hw-aarch64-apple" || apple_hostile=$?
  (( apple_hostile == apple_live )) || fail "the Apple predicate ignores a hostile root environment"
  pass "root ignores fixture roots, PATH, BASH_ENV and exported functions"
else
  skip "no unprivileged user namespace; skipping the root environment probe"
fi

# Root with a manifest at the live path: a private mount namespace lays a
# fixture over /var/lib and /run, and in a PID namespace PID 1 is a copy of bash
# named for what it plays, the build or systemd, and runs the detector.
mkdir -p "$test_tmp/init"
cp "$BASH" "$test_tmp/init/bash"
cp "$BASH" "$test_tmp/init/systemd"
if (( EUID != 0 )) && "$test_tmp/init/bash" -c true 2>/dev/null &&
  unshare --user --map-root-user --mount --pid --fork --mount-proc true 2>/dev/null; then
  # $1 fixture, $2 PID 1 (bash or systemd), $3 a file to lay over the manifest.
  live_root() {
    local fixture=$1 init=$2 owner_file=${3:-}
    unshare --user --map-root-user --mount --pid --fork --mount-proc "$test_tmp/init/$init" -c '
      mount --bind "$1/var/lib" /var/lib && mount --bind "$1/run" /run || exit 99
      if [[ -n $3 ]]; then mount --bind "$3" /var/lib/omarchy/image/target || exit 99; fi
      "$2"
      status=$?
      exit "$status"
    ' "$init" "$fixture" "$detector" "$owner_file" 2>"$test_tmp/error"
  }
  baseline=$(unshare --user --map-root-user --mount --pid --fork --mount-proc "$detector") ||
    fail "root detects the live platform in a PID namespace"

  # A target the hardware would not give, so only the manifest can name it.
  target=aarch64-apple
  [[ $baseline != "aarch64-apple" ]] || target=aarch64
  fixture="$test_tmp/live-root"
  mkdir -p "$fixture/var/lib/omarchy/image" "$fixture/run"
  printf 'format=1\nplatform=%s\n' "$target" >"$fixture/var/lib/omarchy/image/target"

  expect_live_manifest() {
    local description=$1 actual
    if [[ $(uname -m) == aarch64 ]]; then
      actual=$(live_root "$fixture" bash) || fail "$description" "$(cat "$test_tmp/error")"
      [[ $actual == "$target" ]] || fail "$description" "expected: $target
actual:   $actual"
    else
      if live_root "$fixture" bash >/dev/null; then
        fail "$description, and a $target target on $(uname -m) contradicts it"
      fi
      grep -Fq "/var/lib/omarchy/image/target names $target hardware but the CPU is" "$test_tmp/error" ||
        fail "$description" "$(cat "$test_tmp/error")"
    fi
    pass "$description"
  }
  expect_live_manifest "root answers with the live manifest in a build with a /run of its own"

  mkdir -p "$fixture/run/systemd/system"
  expect_live_manifest "root answers with the live manifest in a build whose PID 1 is not systemd, with systemd in /run"

  actual=$(live_root "$fixture" systemd) || fail "a booted root ignores the live manifest" "$(cat "$test_tmp/error")"
  [[ $actual == "$baseline" ]] || fail "a booted root ignores the live manifest" "expected: $baseline
actual:   $actual"
  pass "a booted root answers with its hardware despite a manifest"
  rmdir "$fixture/run/systemd/system"

  # A file the namespace's root does not own: the real root's, unmapped here.
  if live_root "$fixture" bash /etc/os-release >/dev/null; then
    fail "root refuses a manifest another user owns"
  fi
  grep -Fq "is not a root-owned regular file" "$test_tmp/error" || fail "root refuses a manifest another user owns" "$(cat "$test_tmp/error")"
  pass "root refuses a manifest another user owns"
else
  skip "no unprivileged user, mount and PID namespaces, or an executable temporary directory; skipping the live manifest probe"
fi

require_platform_fixtures "the image-target fixtures"

# --- Image builds -------------------------------------------------------------

# An Apple image built on an x86 host: the chroot runs under aarch64 emulation,
# the host has no device tree, and PID 1 is the host's.
world x86-host aarch64
pid1 x86-host chroot
manifest x86-host "$apple_manifest"
expect x86-host aarch64-apple "an Apple image built in a chroot on an x86 host is Apple Silicon"

# The same with the host's /run bound into the chroot, systemd's directory and all.
systemd_runs x86-host
expect x86-host aarch64-apple "a chroot build ignores the host's systemd in a bound /run"

# On a plain aarch64 host, whose own device tree the chroot can see.
world arm-host aarch64 linux,dummy-virt
pid1 arm-host chroot
manifest arm-host "$apple_manifest"
expect arm-host aarch64-apple "an Apple image built in a chroot on a plain aarch64 host is Apple Silicon"

# The image builder's isolated chroot: a PID namespace whose PID 1 is the build.
world builder aarch64 raspberrypi,5-model-b brcm,bcm2712
pid1 builder own bash
manifest builder "$apple_manifest"
expect builder aarch64-apple "an Apple image built in its own PID namespace is Apple Silicon"

# The same with the host's /run bound in: PID 1 is still not systemd.
systemd_runs builder
expect builder aarch64-apple "a PID namespace build ignores the host's systemd in a bound /run"

# A root without /proc, with a /run of its own.
world no-proc aarch64
manifest no-proc "$apple_manifest"
expect no-proc aarch64-apple "an Apple image built without /proc is Apple Silicon"

# The host never decides the target, even when it is a Mac or its tree is
# contradictory.
world on-a-mac aarch64 apple,j416c apple,t6021 apple,arm-platform
pid1 on-a-mac chroot
manifest on-a-mac $'format=1\nplatform=aarch64\n'
expect on-a-mac aarch64 "a plain aarch64 image built on a Mac is plain aarch64"
world odd-host aarch64 apple,j416c qcom,x1e80100
pid1 odd-host chroot
manifest odd-host $'format=1\nplatform=aarch64\n'
expect odd-host aarch64 "a build never reads the host's device tree"

# Image builders written before the platform names settled write the old ones.
world legacy-apple aarch64
pid1 legacy-apple chroot
manifest legacy-apple $'format=1\nplatform=apple-silicon\n'
expect legacy-apple aarch64-apple "an old builder's apple-silicon manifest reads as aarch64-apple"
world legacy-arm aarch64
pid1 legacy-arm chroot
manifest legacy-arm $'format=1\nplatform=generic-aarch64\n'
expect legacy-arm aarch64 "an old builder's generic-aarch64 manifest reads as aarch64"
world legacy-x86 x86_64
pid1 legacy-x86 chroot
manifest legacy-x86 $'format=1\nplatform=generic\n'
expect legacy-x86 x86 "an old builder's generic manifest reads as x86"

# A family's own name, as a builder for that family writes it.
world gb10-image aarch64
pid1 gb10-image chroot
manifest gb10-image $'format=1\nplatform=aarch64-gb10\n'
expect gb10-image aarch64-gb10 "a GB10 image's manifest reads as aarch64-gb10"

# Comments and keys a later format adds are ignored.
world commented aarch64
pid1 commented chroot
manifest commented $'# written by the image builder\nformat=1\nbuilder=ci\nplatform=aarch64-apple\n'
expect commented aarch64-apple "comments and unknown manifest keys are ignored"

# --- Booted systems -----------------------------------------------------------

# A booted Mac whose manifest outlived its first boot: the hardware decides, and
# not even a broken manifest stops it.
world booted-mac aarch64 apple,j416c apple,t6021 apple,arm-platform
pid1 booted-mac own
systemd_runs booted-mac
manifest booted-mac $'format=1\nplatform=aarch64\n'
expect booted-mac aarch64-apple "a booted Mac with a stale manifest is Apple Silicon"
manifest booted-mac "not a manifest"
expect booted-mac aarch64-apple "a booted Mac ignores a malformed stale manifest"

world booted-qualcomm aarch64 lenovo,yoga-slim7x qcom,x1e80100
pid1 booted-qualcomm own
systemd_runs booted-qualcomm
manifest booted-qualcomm "$apple_manifest"
expect booted-qualcomm aarch64-qualcomm "a booted Snapdragon laptop with an Apple manifest is Snapdragon"

world booted-x86 x86_64
pid1 booted-x86 own
systemd_runs booted-x86
manifest booted-x86 "$apple_manifest"
expect booted-x86 x86 "a booted x86 machine with an Apple manifest is x86"

# An Apple image under VM acceptance, booted before its first-boot setup ran.
world booted-vm aarch64 linux,dummy-virt
pid1 booted-vm own
systemd_runs booted-vm
manifest booted-vm "$apple_manifest"
expect booted-vm aarch64 "a booted VM with an Apple manifest is plain aarch64"

# What a normal user cannot see never makes a build: PID 1's root, or PID 1
# itself behind hidepid.
world user-view aarch64 apple,j416c apple,t6021 apple,arm-platform
pid1 user-view hidden
systemd_runs user-view
manifest user-view $'format=1\nplatform=aarch64\n'
expect user-view aarch64-apple "a booted system whose PID 1 root cannot be compared uses its hardware"
world hidepid aarch64 apple,j416c apple,t6021 apple,arm-platform
systemd_runs hidepid
manifest hidepid "not a manifest"
expect hidepid aarch64-apple "a booted system whose PID 1 is hidden uses its hardware"

# --- No manifest --------------------------------------------------------------

# An installer on the target machine chroots into the new root with no
# manifest: the hardware it runs on is the target.
world installer aarch64 apple,j314s apple,t6000 apple,arm-platform
pid1 installer chroot
expect installer aarch64-apple "a chroot without a manifest uses the hardware"

# A manifest retired by the first boot no longer names anything.
world retired aarch64 linux,dummy-virt
pid1 retired chroot
manifest retired "$apple_manifest"
mv "$test_tmp/worlds/retired/image/var/lib/omarchy/image/target" "$test_tmp/worlds/retired/image/var/lib/omarchy/image/target.booted"
expect retired aarch64 "a retired manifest is not read"

# --- Invalid manifests stop a build -------------------------------------------

invalid() {
  local name=$1 body=$2 message=$3 description=$4
  world "$name" aarch64 linux,dummy-virt
  pid1 "$name" chroot
  manifest "$name" "$body"
  expect_refused "$name" "$message" "$description"
}

invalid no-format $'platform=aarch64-apple\n' "is not format=1" "a manifest without a format is refused"
invalid format-2 $'format=2\nplatform=aarch64-apple\n' "is not format=1" "a manifest of another format is refused"
invalid empty "" "is not format=1" "an empty manifest is refused"
invalid unknown $'format=1\nplatform=intel-mac\n' "names no known platform: intel-mac" "a manifest naming an unknown platform is refused"
invalid no-platform $'format=1\n' "names no known platform: none" "a manifest naming no platform is refused"
invalid bare-line $'format=1\naarch64-apple\n' "is malformed: aarch64-apple" "a manifest line without a key is refused"

world x86-cpu x86_64
pid1 x86-cpu chroot
manifest x86-cpu "$apple_manifest"
expect_refused x86-cpu "names aarch64-apple hardware but the CPU is x86_64" "an Apple manifest on an x86 CPU contradicts it"
world arm-generic aarch64
pid1 arm-generic chroot
manifest arm-generic $'format=1\nplatform=x86\n'
expect_refused arm-generic "names x86 hardware but the CPU is aarch64" "an x86 manifest on an aarch64 CPU contradicts it"

untrusted="is not a root-owned regular file"
world symlink aarch64
pid1 symlink chroot
manifest symlink "$apple_manifest"
image_dir="$test_tmp/worlds/symlink/image/var/lib/omarchy/image"
mv "$image_dir/target" "$image_dir/real-target"
ln -s real-target "$image_dir/target"
expect_refused symlink "$untrusted" "a symlinked manifest is refused"

world dangling aarch64
pid1 dangling chroot
mkdir -p "$test_tmp/worlds/dangling/image/var/lib/omarchy/image"
ln -s missing "$test_tmp/worlds/dangling/image/var/lib/omarchy/image/target"
expect_refused dangling "$untrusted" "a dangling manifest symlink is refused"

world directory aarch64
pid1 directory chroot
mkdir -p "$test_tmp/worlds/directory/image/var/lib/omarchy/image/target"
expect_refused directory "$untrusted" "a manifest that is a directory is refused"

world writable aarch64
pid1 writable chroot
manifest writable "$apple_manifest"
chmod 0664 "$test_tmp/worlds/writable/image/var/lib/omarchy/image/target"
expect_refused writable "$untrusted" "a group-writable manifest is refused"

world writable-dir aarch64
pid1 writable-dir chroot
manifest writable-dir "$apple_manifest"
chmod 0777 "$test_tmp/worlds/writable-dir/image/var/lib/omarchy/image"
expect_refused writable-dir "$untrusted" "a manifest in a world-writable directory is refused"

# Another owner: a fixture is trusted when the test's own user owns it, so a
# stat reporting root stands in for a file this user did not write.
world other-owner aarch64
pid1 other-owner chroot
manifest other-owner "$apple_manifest"
real_stat=$(command -v stat)
cat >"$test_tmp/worlds/other-owner/bin/stat" <<SH
#!/bin/bash
[[ \${!#} == */var/lib/omarchy/image/target ]] && { echo "0 644"; exit 0; }
exec $real_stat "\$@"
SH
chmod +x "$test_tmp/worlds/other-owner/bin/stat"
expect_refused other-owner "$untrusted" "a manifest another user owns is refused"

# --- What a build sets up from it ---------------------------------------------

# The Apple predicate of an Apple image built on an x86 host, and of a generic
# image built on a Mac.
in_world x86-host "$ROOT/bin/omarchy-hw-aarch64-apple" || fail "the Apple predicate accepts an Apple image build"
if in_world on-a-mac "$ROOT/bin/omarchy-hw-aarch64-apple"; then
  fail "the Apple predicate rejects a plain aarch64 image built on a Mac"
fi
pass "the Apple predicate follows the image target"

# omarchy-mac's packages and units still call the predicate by its old name.
in_world x86-host "$ROOT/bin/omarchy-hw-apple-silicon" || fail "the old Apple predicate name accepts an Apple image build"
if in_world on-a-mac "$ROOT/bin/omarchy-hw-apple-silicon"; then
  fail "the old Apple predicate name rejects a plain aarch64 image built on a Mac"
fi
pass "the old Apple predicate name answers as omarchy-hw-aarch64-apple"

packages=$(in_world x86-host env OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-pkg-defaults") || fail "an Apple image build composes its packages"
[[ $packages == "$(OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-pkg-defaults" aarch64-apple)" ]] ||
  fail "an Apple image build installs the Apple Silicon package set"
packages=$(in_world on-a-mac env OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-pkg-defaults") || fail "a plain aarch64 image build composes its packages"
[[ $packages == "$(OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-pkg-defaults" aarch64)" ]] ||
  fail "a plain aarch64 image built on a Mac installs the plain aarch64 package set"
packages=$(in_world odd-host env OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-pkg-defaults") || fail "an image built on a contradictory host composes its packages"
[[ $packages == "$(OMARCHY_PATH="$ROOT" "$ROOT/bin/omarchy-pkg-defaults" aarch64)" ]] ||
  fail "an image built on a contradictory host installs its target's package set"
pass "the default package set follows the image target"

# A caller in a private PID namespace looks like a build, so no unit may use one.
units=$(grep -rlE '^[[:space:]]*PrivatePIDs=' "$ROOT" --include='*.service' --include='*.conf' --exclude-dir=.git || true)
[[ -z $units ]] || fail "no unit runs in a private PID namespace" "$units"
pass "no unit runs in a private PID namespace"

# The image setup that defers hardware steps reads the same platform names.
# Root never reads a fixture root, so this runs unprivileged only.
if (( EUID == 0 )); then
  skip "running as root, where image setup ignores fixture roots; skipping the manifest names"
else
  for platform in x86 aarch64 aarch64-apple aarch64-qualcomm aarch64-n1x aarch64-gb10; do
    image_root="$test_tmp/image-names/$platform"
    mkdir -p "$image_root/var/lib/omarchy/image"
    chmod 755 "$image_root/var/lib/omarchy/image"
    printf 'format=1\nplatform=%s\n' "$platform" >"$image_root/var/lib/omarchy/image/target"
    chmod 644 "$image_root/var/lib/omarchy/image/target"
    (
      source "$ROOT/install/helpers/image-target.sh"
      OMARCHY_IMAGE_ROOT=$image_root
      omarchy_image_init && omarchy_image_read_manifest &&
        [[ $omarchy_image_platform == "$platform" && $omarchy_image_profile == "desktop" ]]
    ) 2>"$test_tmp/error" || fail "the image setup reads platform=$platform from a manifest" "$(cat "$test_tmp/error")"
  done
  pass "the image setup reads every platform name and defaults profile to desktop"

  # --- Cloud image profile ----------------------------------------------------

  # omarchy-hw-platform ignores profile=cloud on both x86 and aarch64 builds.
  world cloud-x86 x86_64
  pid1 cloud-x86 chroot
  manifest cloud-x86 $'format=1\nplatform=x86\nprofile=cloud\n'
  expect cloud-x86 x86 "a cloud x86 manifest still reports platform x86"

  world cloud-arm aarch64
  pid1 cloud-arm chroot
  manifest cloud-arm $'format=1\nplatform=aarch64\nprofile=cloud\n'
  expect cloud-arm aarch64 "a cloud aarch64 manifest still reports platform aarch64"

  # Unknown profiles are rejected by omarchy_image_read_manifest and abort omarchy_image_is_cloud.
  bad_profile_root="$test_tmp/image-profile/bad"
  mkdir -p "$bad_profile_root/var/lib/omarchy/image"
  chmod 755 "$bad_profile_root/var/lib/omarchy/image"
  printf 'format=1\nplatform=x86\nprofile=bogus\n' >"$bad_profile_root/var/lib/omarchy/image/target"
  chmod 644 "$bad_profile_root/var/lib/omarchy/image/target"
  if (
    source "$ROOT/install/helpers/image-target.sh"
    OMARCHY_IMAGE_ROOT=$bad_profile_root
    omarchy_image_is_cloud
  ) 2>"$test_tmp/error"; then
    fail "an unknown manifest profile is refused"
  fi
  grep -Fq "names no known profile: bogus" "$test_tmp/error" ||
    fail "an unknown manifest profile explains itself" "$(cat "$test_tmp/error")"
  pass "an unknown manifest profile is refused"

  # Cloud profile defers zero desktop hardware steps while still arming
  # omarchy-provision-hardware.service for first-boot keyring creation.
  cloud_root="$test_tmp/image-profile/cloud"
  mkdir -p "$cloud_root/var/lib/omarchy/image" "$cloud_root/usr/lib/systemd/system" \
    "$cloud_root/usr/lib/systemd/user" "$cloud_root/etc/ssh"
  chmod 755 "$cloud_root/var/lib/omarchy/image"
  printf 'format=1\nplatform=x86\nprofile=cloud\n' >"$cloud_root/var/lib/omarchy/image/target"
  chmod 644 "$cloud_root/var/lib/omarchy/image/target"
  (
    OMARCHY_INSTALL="$ROOT/install"
    OMARCHY_IMAGE_ROOT=$cloud_root
    source "$ROOT/install/helpers/image-target.sh"
    omarchy_image_init && omarchy_image_read_manifest && omarchy_image_is_cloud && omarchy_image_defer_hardware >/dev/null
  ) 2>"$test_tmp/error" || fail "cloud profile defers hardware cleanly" "$(cat "$test_tmp/error")"
  [[ -f $cloud_root/var/lib/omarchy/image/deferred-steps && ! -s $cloud_root/var/lib/omarchy/image/deferred-steps ]] ||
    fail "cloud profile writes an empty deferred-steps queue"
  [[ -L $cloud_root/etc/systemd/system/multi-user.target.wants/omarchy-provision-hardware.service ]] ||
    fail "cloud profile still arms omarchy-provision-hardware.service"
  pass "cloud profile skips desktop hardware steps and arms first-boot provisioning"

  # install/config/cloud.sh requires essential services, configures cloud
  # images (without granting raw `input`), persists /etc/omarchy/profile for
  # post-boot detection, and is a no-op on desktop builds.
  cloud_mock="$test_tmp/cloud-mock-bin"
  cloud_calls="$test_tmp/cloud-systemctl.log"
  mkdir -p "$cloud_mock"
  cat >"$cloud_mock/systemctl" <<SH
#!/bin/bash
printf '%s\n' "\$*" >>"$cloud_calls"
SH
  chmod +x "$cloud_mock/systemctl"

  if (
    export OMARCHY_PATH="$ROOT" OMARCHY_INSTALL="$ROOT/install" OMARCHY_IMAGE_ROOT="$cloud_root"
    export OMARCHY_INSTALL_USER="" PATH="$cloud_mock:$PATH"
    source "$ROOT/install/config/cloud.sh"
  ) 2>"$test_tmp/error"; then
    fail "cloud.sh fails when required units are missing"
  fi
  grep -Fq "missing required unit" "$test_tmp/error" ||
    fail "cloud.sh names the missing required unit" "$(cat "$test_tmp/error")"

  touch "$cloud_root/usr/lib/systemd/user/omarchy-cloud-headless.service" \
    "$cloud_root/usr/lib/systemd/system/seatd.service" \
    "$cloud_root/usr/lib/systemd/system/sshd.service" \
    "$cloud_root/usr/lib/systemd/system/systemd-networkd.service" \
    "$cloud_root/usr/lib/systemd/system/systemd-resolved.service" \
    "$cloud_root/usr/lib/systemd/system/cloud-init.service" \
    "$cloud_root/etc/ssh/ssh_host_ed25519_key" \
    "$cloud_root/etc/ssh/ssh_host_ed25519_key.pub"
  : >"$cloud_calls"
  (
    export OMARCHY_PATH="$ROOT" OMARCHY_INSTALL="$ROOT/install" OMARCHY_IMAGE_ROOT="$cloud_root"
    export OMARCHY_INSTALL_USER="" PATH="$cloud_mock:$PATH"
    source "$ROOT/install/config/cloud.sh"
  ) 2>"$test_tmp/error" || fail "install/config/cloud.sh runs cleanly" "$(cat "$test_tmp/error")"
  [[ $(readlink "$cloud_root/etc/systemd/user/default.target.wants/omarchy-cloud-headless.service") == "/usr/lib/systemd/user/omarchy-cloud-headless.service" ]] ||
    fail "cloud.sh enables omarchy-cloud-headless.service globally"
  grep -Fq "enable seatd.service sshd.service systemd-networkd.service systemd-resolved.service cloud-init.service" "$cloud_calls" ||
    fail "cloud.sh enables required and present optional cloud units" "$(cat "$cloud_calls")"
  for grp in seat video render; do
    grep -qx "$grp" "$cloud_root/var/lib/omarchy/provisioning/groups" || fail "cloud.sh records $grp group"
  done
  ! grep -qx "input" "$cloud_root/var/lib/omarchy/provisioning/groups" || fail "cloud.sh does not grant raw input group"
  [[ ! -e $cloud_root/etc/ssh/ssh_host_ed25519_key && ! -e $cloud_root/etc/ssh/ssh_host_ed25519_key.pub ]] ||
    fail "cloud.sh removes pre-baked SSH host keys"

  # After first boot retires the manifest, /etc/omarchy/profile keeps cloud
  # detection active, and rerunning cloud.sh preserves live SSH host keys.
  mv "$cloud_root/var/lib/omarchy/image/target" "$cloud_root/var/lib/omarchy/image/target.booted"
  touch "$cloud_root/etc/ssh/ssh_host_ed25519_key" "$cloud_root/etc/ssh/ssh_host_ed25519_key.pub"
  (
    export OMARCHY_PATH="$ROOT" OMARCHY_INSTALL="$ROOT/install" OMARCHY_IMAGE_ROOT="$cloud_root"
    export OMARCHY_INSTALL_USER="" PATH="$cloud_mock:$PATH"
    source "$ROOT/install/helpers/image-target.sh"
    omarchy_image_is_cloud && source "$ROOT/install/config/cloud.sh"
  ) 2>"$test_tmp/error" || fail "omarchy_image_is_cloud and cloud.sh work after manifest retirement" "$(cat "$test_tmp/error")"
  [[ -f $cloud_root/etc/ssh/ssh_host_ed25519_key && -f $cloud_root/etc/ssh/ssh_host_ed25519_key.pub ]] ||
    fail "rerunning cloud.sh on a booted instance preserves its live SSH host keys"

  desktop_root="$test_tmp/image-profile/desktop"
  mkdir -p "$desktop_root/var/lib/omarchy/image"
  chmod 755 "$desktop_root/var/lib/omarchy/image"
  printf 'format=1\nplatform=x86\n' >"$desktop_root/var/lib/omarchy/image/target"
  chmod 644 "$desktop_root/var/lib/omarchy/image/target"
  (
    export OMARCHY_PATH="$ROOT" OMARCHY_INSTALL="$ROOT/install" OMARCHY_IMAGE_ROOT="$desktop_root"
    source "$ROOT/install/config/cloud.sh"
  ) 2>"$test_tmp/error" || fail "cloud.sh is a no-op on desktop builds" "$(cat "$test_tmp/error")"
  [[ ! -e $desktop_root/etc/modules-load.d/vkms.conf && ! -e $desktop_root/etc/omarchy/profile ]] ||
    fail "cloud.sh writes nothing on desktop builds"
  pass "install/config/cloud.sh configures cloud images, persists cloud profile, and skips desktop builds"

  # install/post-install/pacman.sh defers pacman-keyring and strips build-time
  # gnupg for cloud images on both x86 and aarch64.
  for cloud_plat in x86 aarch64; do
    pac_root="$test_tmp/image-profile/pac-$cloud_plat"
    mkdir -p "$pac_root/var/lib/omarchy/image" "$pac_root/etc/pacman.d/gnupg"
    chmod 755 "$pac_root/var/lib/omarchy/image"
    printf 'format=1\nplatform=%s\nprofile=cloud\n' "$cloud_plat" >"$pac_root/var/lib/omarchy/image/target"
    chmod 644 "$pac_root/var/lib/omarchy/image/target"
    touch "$pac_root/etc/pacman.d/gnupg/pubring.gpg"
    pac_mock="$test_tmp/pac-mock-$cloud_plat"
    mkdir -p "$pac_mock"
    printf '#!/bin/bash\necho %s\n' "$cloud_plat" >"$pac_mock/omarchy-hw-platform"
    printf '#!/bin/bash\nexit 0\n' >"$pac_mock/omarchy-pkg-add"
    chmod +x "$pac_mock"/*
    # Shim omarchy-apply-pacman to no-op in a temp OMARCHY_PATH copy of bin/omarchy-apply-pacman.
    pac_omarchy="$test_tmp/pac-omarchy-$cloud_plat"
    mkdir -p "$pac_omarchy/bin"
    ln -s "$ROOT/install" "$pac_omarchy/install"
    ln -s "$ROOT/default" "$pac_omarchy/default"
    printf '#!/bin/bash\nexit 0\n' >"$pac_omarchy/bin/omarchy-apply-pacman"
    chmod +x "$pac_omarchy/bin/omarchy-apply-pacman"
    (
      export OMARCHY_PATH="$pac_omarchy" OMARCHY_INSTALL="$pac_omarchy/install" OMARCHY_IMAGE_ROOT="$pac_root"
      export PATH="$pac_mock:$ROOT/bin:$PATH"
      source "$ROOT/install/post-install/pacman.sh"
    ) 2>"$test_tmp/error" || fail "post-install/pacman.sh runs cleanly for $cloud_plat cloud" "$(cat "$test_tmp/error")"
    [[ -f $pac_root/var/lib/omarchy/image/pacman-keyring ]] ||
      fail "post-install/pacman.sh requests first-boot pacman keyring for $cloud_plat cloud"
    [[ ! -e $pac_root/etc/pacman.d/gnupg ]] ||
      fail "post-install/pacman.sh removes build-time pacman gnupg for $cloud_plat cloud"
  done
  pass "post-install/pacman.sh defers pacman keyring and strips gnupg for x86 and aarch64 cloud images"

  # omarchy-provision-hardware batches deferred packages/services across steps,
  # preserves queues and exits 75 if flush-packages.sh fails, and flushes +
  # cleans up on retry.
  prov_root="$test_tmp/provision-hw-root"
  prov_omarchy="$test_tmp/provision-hw-omarchy"
  prov_bin="$test_tmp/provision-hw-bin"
  prov_state="$test_tmp/provision-hw-state"
  mkdir -p "$prov_root/var/lib/omarchy/image" "$prov_root/var/log" \
    "$prov_root/etc/systemd/system/multi-user.target.wants" \
    "$prov_omarchy/install/hardware" "$prov_omarchy/bin" "$prov_bin" "$prov_state"
  chmod 755 "$prov_root/var/lib/omarchy/image"
  ln -s "$ROOT/install/helpers" "$prov_omarchy/install/helpers"

  cat >"$prov_omarchy/install/hardware/step1.sh" <<SH
OMARCHY_PKG_DEFER=1 omarchy-pkg-add deferred-pkg
printf 'deferred.service\n' >>"\$OMARCHY_SERVICE_QUEUE_FILE"
printf 'step1\n' >>"$prov_state/steps"
SH
  cat >"$prov_omarchy/install/hardware/step2.sh" <<SH
OMARCHY_PKG_DEFER=1 omarchy-pkg-add second-pkg
printf 'deferred.service\nsecond.service\n' >>"\$OMARCHY_SERVICE_QUEUE_FILE"
printf 'step2\n' >>"$prov_state/steps"
SH
  printf 'install/hardware/step1.sh\ninstall/hardware/step2.sh\n' >"$prov_root/var/lib/omarchy/image/deferred-steps"
  chmod 0644 "$prov_root/var/lib/omarchy/image/deferred-steps"

  cat >"$prov_bin/sudo" <<'SH'
#!/bin/bash
exec "$@"
SH
  cat >"$prov_bin/pacman" <<SH
#!/bin/bash
if [[ \$1 == "-Q" ]]; then
  pkg="\${!#}"
  grep -qxF "\$pkg" "$prov_state/installed" 2>/dev/null
  exit \$?
fi
if [[ \$1 == "-S" ]]; then
  printf '%s\n' "\$*" >>"$prov_state/pacman-calls"
  if [[ \${TEST_PACMAN_FAIL:-0} == "1" ]]; then
    exit 1
  fi
  for arg in "\$@"; do
    [[ \$arg == -* ]] && continue
    printf '%s\n' "\$arg" >>"$prov_state/installed"
  done
  exit 0
fi
SH
  cat >"$prov_bin/systemctl" <<SH
#!/bin/bash
printf '%s\n' "\$*" >>"$prov_state/systemctl-calls"
SH
  chmod +x "$prov_bin/sudo" "$prov_bin/pacman" "$prov_bin/systemctl"

  flush_fail_rc=0
  OMARCHY_IMAGE_ROOT="$prov_root" OMARCHY_PATH="$prov_omarchy" \
    PATH="$prov_bin:$ROOT/bin:$PATH" TEST_PACMAN_FAIL=1 \
    bash "$ROOT/bin/omarchy-provision-hardware" >"$prov_state/run1.out" 2>"$prov_state/run1.err" || flush_fail_rc=$?
  (( flush_fail_rc == 75 )) ||
    fail "omarchy-provision-hardware exits 75 when package flush fails" "rc=$flush_fail_rc stderr=$(cat "$prov_state/run1.err")"
  [[ $(tr '\n' ' ' <"$prov_state/steps") == "step1 step2 " ]] ||
    fail "omarchy-provision-hardware ran both deferred steps before flush" "$(cat "$prov_state/steps")"
  [[ -s $prov_root/var/lib/omarchy/image/pkg-queue && -s $prov_root/var/lib/omarchy/image/service-queue ]] ||
    fail "failed package flush preserves pkg-queue and service-queue for retry"
  [[ ! -e $prov_state/systemctl-calls ]] ||
    fail "failed package flush does not enable queued services"

  : >"$prov_state/pacman-calls"
  OMARCHY_IMAGE_ROOT="$prov_root" OMARCHY_PATH="$prov_omarchy" \
    PATH="$prov_bin:$ROOT/bin:$PATH" TEST_PACMAN_FAIL=0 \
    bash "$ROOT/bin/omarchy-provision-hardware" >"$prov_state/run2.out" 2>"$prov_state/run2.err" ||
    fail "omarchy-provision-hardware succeeds on retry flush" "$(cat "$prov_state/run2.err")"
  [[ $(tr '\n' ' ' <"$prov_state/steps") == "step1 step2 " ]] ||
    fail "retry run does not re-execute already-completed steps" "$(cat "$prov_state/steps")"
  [[ $(<"$prov_state/pacman-calls") == "-S --noconfirm --needed -- deferred-pkg second-pkg" ]] ||
    fail "omarchy-provision-hardware flushes deferred packages in one batch" "$(cat "$prov_state/pacman-calls")"
  [[ $(<"$prov_state/systemctl-calls") == "enable deferred.service second.service" ]] ||
    fail "omarchy-provision-hardware enables deduplicated queued services in one batch" "$(cat "$prov_state/systemctl-calls")"
  grep -Fq "Flushing deferred hardware packages and services" "$prov_state/run2.out" ||
    fail "omarchy-provision-hardware logs queue flush start" "$(cat "$prov_state/run2.out")"
  grep -Fq "Deferred hardware packages and services flushed" "$prov_state/run2.out" ||
    fail "omarchy-provision-hardware logs queue flush completion" "$(cat "$prov_state/run2.out")"
  [[ ! -e $prov_root/var/lib/omarchy/image/deferred-steps &&
    ! -e $prov_root/var/lib/omarchy/image/pkg-queue &&
    ! -e $prov_root/var/lib/omarchy/image/service-queue ]] ||
    fail "omarchy-provision-hardware cleans up deferred queues after completion"
  pass "omarchy-provision-hardware batches and retries deferred packages and services"
fi
