#!/bin/bash

set -euo pipefail

# shellcheck disable=SC1091 # resolved relative to the test file at runtime
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

stub_bin="$work/bin"
mkdir -p "$stub_bin"
REAL_SHA512SUM=$(command -v sha512sum)
export REAL_SHA512SUM
REAL_MV=$(command -v mv)
export REAL_MV
export TEST_LSPCI_LOG="$work/lspci.log"
: >"$TEST_LSPCI_LOG"

# Stubs model the commands the backend calls; they keep every state file under
# the scenario directory so no test can touch the host.
cat >"$stub_bin/uname" <<'SH'
#!/bin/bash
if [[ ${1:-} == "-m" ]]; then
  printf '%s\n' "${TEST_ARCH:-x86_64}"
  exit 0
fi
exec /usr/bin/uname "$@"
SH
cat >"$stub_bin/omarchy-hw-aarch64-n1x" <<'SH'
#!/bin/bash
[[ ${TEST_N1X:-0} == 1 ]]
SH
cat >"$stub_bin/lspci" <<'SH'
#!/bin/bash
printf 'lspci %s\n' "$*" >>"$TEST_LSPCI_LOG"
exit 99
SH
cat >"$stub_bin/mv" <<'SH'
#!/bin/bash
dest=""
for arg in "$@"; do
  dest=$arg
done
if [[ ${STUB_FAIL_NVIDIA_CONF_MV:-0} == 1 && $dest == */etc/modprobe.d/nvidia.conf ]]; then
  exit 1
fi
exec "$REAL_MV" "$@"
SH
cat >"$stub_bin/gpg" <<'SH'
#!/bin/bash
printf 'gpg %s\n' "$*" >>"$SCEN/gpg.log"
keys=$SCEN/gnupg/keys
fpr=882DCFE48E2051D48E2562ABF3B607488DB35A47
if [[ " $* " == *" --list-keys "* ]]; then
  [[ -f $keys && -s $keys ]] || exit 2
  state=$(<"$keys")
  if [[ $state == trusted ]]; then
    printf 'pub:f:3072:1:F3B607488DB35A47:1628554460:::-:::scSC::::::23::0:\n'
  else
    printf 'pub:-:3072:1:F3B607488DB35A47:1628554460:::-:::scSC::::::23::0:\n'
  fi
  printf 'fpr:::::::::%s:\n' "$fpr"
  exit 0
fi
if [[ " $* " == *" show-only "* ]] || [[ " $* " == *" --show-keys "* ]]; then
  [[ ${STUB_KEY_SHOW_FAIL:-0} != 1 ]] || exit 1
  printf 'pub:-:3072:1:F3B607488DB35A47:1628554460:::-:::scSC::::::23::0:\n'
  printf 'fpr:::::::::%s:\n' "${STUB_KEY_FPR:-$fpr}"
  exit 0
fi
exit 0
SH
cat >"$stub_bin/curl" <<'SH'
#!/bin/bash
printf 'curl %s\n' "$*" >>"$SCEN/curl.log"
output=""
is_head=0
args=("$@")
for ((i = 0; i < ${#args[@]}; i++)); do
  case ${args[i]} in
    -I | --head | -*I*) is_head=1 ;;
    --output | -o) output=${args[i + 1]} ;;
  esac
done
if ((is_head)); then
  [[ ${STUB_NET_FAIL:-0} != 1 ]] || exit 6
  if [[ ${STUB_CDN77_FAIL:-0} == 1 ]]; then
    for arg in "$@"; do
      [[ $arg != *cdn77.cachyos.org* ]] || exit 6
    done
  fi
  exit 0
fi
if [[ ${STUB_CURL_FAIL:-0} == 1 ]]; then
  exit 22
fi
if [[ -n $output ]]; then
  printf 'stub-cachyos-key\n' >"$output"
fi
exit 0
SH
cat >"$stub_bin/sha512sum" <<'SH'
#!/bin/bash
if [[ "${1:-}" == *cachyos.gpg ]]; then
  if [[ ${STUB_SHA_FAIL:-0} == 1 ]]; then
    printf '%s  %s\n' 00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000 "$1"
  else
    printf '%s  %s\n' 1933bb08294113c95ce05e608b5f1c8643e8f9afffc97e8bf479626440e31d451f54a5e92bbac6a20a991fa874eec47b36b2722b6529d87afb384bd2c32a5f30 "$1"
  fi
  exit 0
fi
exec "$REAL_SHA512SUM" "$@"
SH
cat >"$stub_bin/df" <<'SH'
#!/bin/bash
printf 'Filesystem 1024-blocks Used Available Capacity Mounted on\n'
printf 'stub 100000 0 %s 1%% /\n' "${STUB_AVAIL_KB:-10485760}"
SH
cat >"$stub_bin/pacman-key" <<'SH'
#!/bin/bash
printf 'pacman-key %s\n' "$*" >>"$SCEN/key.log"
keys=$SCEN/gnupg/keys
case "$1" in
  --add)
    [[ ${STUB_KEY_ADD_FAIL:-0} != 1 ]] || exit 1
    printf 'present\n' >"$keys"
    ;;
  --lsign-key)
    [[ ${STUB_KEY_LSIGN_FAIL:-0} != 1 ]] || exit 1
    printf 'trusted\n' >"$keys"
    ;;
  --populate)
    [[ ${STUB_POPULATE_FAIL:-0} != 1 ]] || exit 1
    : >"$SCEN/gnupg/populated"
    ;;
  --delete)
    [[ ${STUB_KEY_DELETE_FAIL:-0} != 1 ]] || exit 1
    rm -f "$keys"
    ;;
esac
exit 0
SH
cat >"$stub_bin/pacman" <<'SH'
#!/bin/bash
printf 'pacman %s\n' "$*" >>"$SCEN/pacman.log"
installed=$SCEN/pacman-installed
candidates=$SCEN/pacman-candidates
op=""
print_format=""
targets=()
while (($#)); do
  case $1 in
    --config)
      shift 2
      ;;
    --print-format)
      print_format=${2:-}
      shift 2
      ;;
    --noconfirm | --needed | --)
      shift
      ;;
    -Q | -Qq | -Qo | -Sp | -Sddp | -Si | -T | -Sy | -S | -Rns)
      op=$1
      shift
      ;;
    -*)
      # Combined refresh flags such as -Syy are treated as a sync.
      if [[ $1 == -Sy* ]]; then
        op=-Sy
      fi
      shift
      ;;
    *)
      targets+=("$1")
      shift
      ;;
  esac
done

installed_version() {
  awk -v n="$1" '$1 == n { print $2; exit }' "$installed" 2>/dev/null
}
installed_has() {
  [[ -n $(installed_version "$1") ]]
}
installed_add() {
  local name=$1 version=$2 tmp
  tmp=$(mktemp "$SCEN/installed.XXXXXX")
  awk -v n="$name" '$1 != n' "$installed" >"$tmp"
  printf '%s %s\n' "$name" "$version" >>"$tmp"
  mv -f "$tmp" "$installed"
}
installed_remove() {
  local name=$1 tmp
  tmp=$(mktemp "$SCEN/installed.XXXXXX")
  awk -v n="$name" '$1 != n' "$installed" >"$tmp"
  mv -f "$tmp" "$installed"
}
candidate_line() {
  awk -F'|' -v n="$1" '$2 == n { print; exit }' "$candidates" 2>/dev/null
}
candidate_has() {
  [[ -n $(candidate_line "$1") ]]
}

case $op in
  -Q)
    status=0
    for target in "${targets[@]}"; do
      version=$(installed_version "$target")
      if [[ -z $version ]]; then
        status=1
      else
        printf '%s %s\n' "$target" "$version"
      fi
    done
    exit "$status"
    ;;
  -Qq)
    awk '{ print $1 }' "$installed"
    exit 0
    ;;
  -Qo)
    file=${targets[0]:-}
    [[ -n $file && -e $file ]] || exit 1
    if [[ $file == */modules.builtin ]]; then
      printf '%s is owned by kernel 1.0-1\n' "$file"
      exit 0
    fi
    if [[ ${STUB_BAD_OWNER:-0} == 1 ]]; then
      printf '%s is owned by pacman 1.0-1\n' "$file"
      exit 0
    fi
    owner=""
    for pkg in linux-cachyos-nvidia-open linux-cachyos-nvidia-580xx; do
      if installed_has "$pkg"; then
        owner=$pkg
        break
      fi
    done
    [[ -n $owner ]] || exit 1
    printf '%s is owned by %s %s\n' "$file" "$owner" "$(installed_version "$owner")"
    exit 0
    ;;
  -Sp)
    status=0
    for target in "${targets[@]}"; do
      name=${target%%=*}
      line=$(candidate_line "$name")
      if [[ -z $line ]]; then
        status=1
        continue
      fi
      IFS='|' read -r repo pkg version _ <<<"$line"
      case $print_format in
        "%n") printf '%s\n' "$pkg" ;;
        *) printf '%s %s %s\n' "$repo" "$pkg" "$version" ;;
      esac
    done
    if [[ ${STUB_FORBIDDEN_DEP:-0} == 1 ]]; then
      printf 'cachyos cachyos-hooks 2026.10.23-1\n'
    fi
    exit "$status"
    ;;
  -Sddp)
    status=0
    for target in "${targets[@]}"; do
      name=${target%%=*}
      line=$(candidate_line "$name")
      if [[ -z $line ]]; then
        status=1
        continue
      fi
      IFS='|' read -r repo pkg version _ <<<"$line"
      case $print_format in
        "%n") printf '%s\n' "$pkg" ;;
        *) printf '%s %s %s\n' "$repo" "$pkg" "$version" ;;
      esac
    done
    exit "$status"
    ;;
  -Si)
    name=${targets[0]:-}
    line=$(candidate_line "$name")
    [[ -n $line ]] || exit 1
    IFS='|' read -r repo pkg version deps <<<"$line"
    printf 'Repository      : %s\n' "$repo"
    printf 'Name            : %s\n' "$pkg"
    printf 'Version         : %s\n' "$version"
    printf 'Depends On      : %s\n' "${deps:-None}"
    exit 0
    ;;
  -T)
    [[ ${STUB_DEPTEST_FAIL:-0} != 1 ]] || exit 1
    status=0
    for spec in "${targets[@]}"; do
      name=${spec%%=*}
      want=""
      [[ $spec == *=* ]] && want=${spec#*=}
      have=$(installed_version "$name")
      if [[ -z $have || (-n $want && $have != "$want") ]]; then
        status=1
      fi
    done
    exit "$status"
    ;;
  -Sy)
    count=0
    [[ -f $SCEN/sync-count ]] && count=$(<"$SCEN/sync-count")
    count=$((count + 1))
    printf '%s\n' "$count" >"$SCEN/sync-count"
    if [[ ${STUB_SYNC_FAIL_AT:-} == "$count" || ${STUB_SYNC_FAIL:-0} == 1 ]]; then
      exit 1
    fi
    if [[ ${STUB_SKEW_AFTER_SYNC_2:-0} == 1 && $count == 2 ]]; then
      sed -i 's/^\(.*|linux-cachyos|\)[^|]*|/\17.4.0-1|/' "$candidates"
    fi
    : >"$SCEN/pacman-synced"
    exit 0
    ;;
  -S)
    [[ ${STUB_PKG_FAIL:-0} != 1 ]] || exit 1
    status=0
    for target in "${targets[@]}"; do
      line=$(candidate_line "$target")
      if [[ -z $line ]]; then
        status=1
        continue
      fi
      IFS='|' read -r repo pkg version _ <<<"$line"
      installed_add "$pkg" "$version"
      if [[ $pkg == linux-cachyos ]]; then
        mkdir -p "$SCEN/lib/modules/7.3.9-1-cachyos"
        printf 'linux-cachyos\n' >"$SCEN/lib/modules/7.3.9-1-cachyos/pkgbase"
        : >"$SCEN/lib/modules/7.3.9-1-cachyos/modules.builtin"
      elif [[ $pkg == linux-cachyos-nvidia-open || $pkg == linux-cachyos-nvidia-580xx ]]; then
        extramodules=$SCEN/lib/modules/7.3.9-1-cachyos/extramodules
        mkdir -p "$extramodules"
        for mod in nvidia nvidia-modeset nvidia-uvm nvidia-drm; do
          if [[ ${STUB_MISSING_MODULE_FILE:-0} == 1 && $mod == nvidia-uvm ]]; then
            continue
          fi
          : >"$extramodules/$mod.ko.zst"
        done
        if [[ ${STUB_DKMS_SHADOW:-0} == 1 ]]; then
          mkdir -p "$SCEN/lib/modules/7.3.9-1-cachyos/updates/dkms"
          : >"$SCEN/lib/modules/7.3.9-1-cachyos/updates/dkms/nvidia.ko.zst"
        fi
      fi
    done
    exit "$status"
    ;;
  -Rns)
    [[ ${STUB_RM_FAIL:-0} != 1 ]] || exit 1
    for target in "${targets[@]}"; do
      installed_remove "$target"
      if [[ $target == linux-cachyos ]]; then
        rm -rf "$SCEN/lib/modules/7.3.9-1-cachyos"
      fi
    done
    exit 0
    ;;
  *)
    printf 'unexpected pacman: %s %s\n' "$op" "$*" >>"$SCEN/pacman-unexpected"
    exit 99
    ;;
esac
SH
cat >"$stub_bin/pacman-conf" <<'SH'
#!/bin/bash
config=""
repo=""
repo_list=0
want_server=0
while (($#)); do
  case $1 in
    --config)
      config=$2
      shift 2
      ;;
    --repo-list)
      repo_list=1
      shift
      ;;
    --repo=*)
      repo=${1#--repo=}
      shift
      ;;
    --repo)
      repo=$2
      shift 2
      ;;
    Server)
      want_server=1
      shift
      ;;
    *) shift ;;
  esac
done
repo_file=$SCEN/etc/pacman.d/omarchy-cachyos-repos.conf
if ((repo_list)); then
  awk '
    /^[[:space:]]*\[[^]]+\][[:space:]]*$/ {
      line = $0
      sub(/^[[:space:]]*\[/, "", line)
      sub(/\][[:space:]]*$/, "", line)
      if (line != "options") print line
    }
  ' "$config"
  if grep -q '^Include = /etc/pacman.d/omarchy-cachyos-repos.conf' "$config" 2>/dev/null && [[ -f $repo_file ]]; then
    awk '
      /^[[:space:]]*\[[^]]+\][[:space:]]*$/ {
        line = $0
        sub(/^[[:space:]]*\[/, "", line)
        sub(/\][[:space:]]*$/, "", line)
        if (line != "options") print line
      }
    ' "$repo_file"
  fi
  exit 0
fi
if ((want_server)); then
  [[ -n $repo ]] || exit 1
  section_body=$(awk -v r="$repo" '
    /^[[:space:]]*\[[^]]+\][[:space:]]*$/ {
      line = $0
      sub(/^[[:space:]]*\[/, "", line)
      sub(/\][[:space:]]*$/, "", line)
      inside = (line == r)
      next
    }
    inside { print }
  ' "$repo_file" 2>/dev/null)
  [[ -n $section_body ]] || exit 1
  while IFS= read -r line; do
    case $line in
      "Server = "*)
        line=${line#Server = }
        ;;
      "Include = /etc/pacman.d/"*)
        mirror=${line#Include = /etc/pacman.d/}
        mirror_file=$SCEN/etc/pacman.d/$mirror
        [[ -r $mirror_file ]] || continue
        while IFS= read -r server_line; do
          [[ $server_line == "Server = "* ]] || continue
          server_line=${server_line#Server = }
          server_line=${server_line//\$arch_v3/x86_64_v3}
          server_line=${server_line//\$arch_v4/x86_64_v4}
          server_line=${server_line//\$arch/x86_64}
          server_line=${server_line//\$repo/$repo}
          printf '%s\n' "$server_line"
        done <"$mirror_file"
        continue
        ;;
      *) continue ;;
    esac
    line=${line//\$arch_v3/x86_64_v3}
    line=${line//\$arch_v4/x86_64_v4}
    line=${line//\$arch/x86_64}
    line=${line//\$repo/$repo}
    printf '%s\n' "$line"
  done <<<"$section_body"
  exit 0
fi
exit 96
SH
cat >"$stub_bin/omarchy-boot-backend" <<'SH'
#!/bin/bash
backend=${STUB_BOOT_BACKEND:-systemd-boot}
if [[ ${1:-} == "--managed" ]]; then
  printf '%s\n' "${STUB_BOOT_MANAGED:-$backend}"
else
  printf '%s\n' "$backend"
fi
SH
cat >"$stub_bin/omarchy-boot-partitions" <<'SH'
#!/bin/bash
printf '%s\t%s\n' "$SCEN/esp" "$SCEN/esp"
SH
cat >"$stub_bin/omarchy-boot-rebuild" <<'SH'
#!/bin/bash
printf 'omarchy-boot-rebuild %s\n' "$*" >>"$SCEN/boot.log"
count=0
[[ -f $SCEN/rebuild-count ]] && count=$(<"$SCEN/rebuild-count")
count=$((count + 1))
printf '%s\n' "$count" >"$SCEN/rebuild-count"
if [[ ${STUB_REBUILD_ALWAYS_FAIL:-0} == 1 || ${STUB_REBUILD_FAIL_1:-0} == 1 && $count == 1 || ${STUB_REBUILD_FAIL_2:-0} == 1 && $count == 2 ]]; then
  exit 1
fi
images=linux-omarchy
if awk '$1 == "linux-cachyos" { found = 1 } END { exit !found }' "$SCEN/pacman-installed"; then
  images="linux-omarchy linux-cachyos"
fi
printf '%s\n' $images >"$SCEN/boot-images"
if [[ ${STUB_BOOT_BACKEND:-systemd-boot} == limine && -f $SCEN/boot/limine.conf ]]; then
  {
    printf '%%Linux\n'
    for image in $images; do
      printf '%s\n' "$image"
    done
  } >"$SCEN/boot/limine.conf"
fi
exit 0
SH
cat >"$stub_bin/omarchy-boot-sync" <<'SH'
#!/bin/bash
if [[ ${1:-} == "status" ]]; then
  [[ ${STUB_STATUS_FAIL:-0} != 1 ]] || exit 1
  echo "images:"
  if [[ -f $SCEN/boot-images ]]; then
    while read -r image; do
      [[ -n $image ]] && printf '  %s\n' "$image"
    done <"$SCEN/boot-images"
  fi
  exit 0
fi
exit 0
SH
cat >"$stub_bin/omarchy-kernel" <<'SH'
#!/bin/bash
printf 'omarchy-kernel %s\n' "$*" >>"$SCEN/boot.log"
preferred_file=$SCEN/preferred-kernel
[[ -f $preferred_file ]] || printf 'linux-omarchy\n' >"$preferred_file"
kernels() {
  for pkgbase in "$SCEN/lib/modules"/*/pkgbase; do
    [[ -f $pkgbase ]] || continue
    cat "$pkgbase"
  done | sort -u
}
case ${1:-get} in
  get)
    cat "$preferred_file"
    ;;
  list)
    kernels
    ;;
  set)
    kernel=${2:-}
    [[ ${STUB_KERNEL_SET_FAIL:-0} != 1 ]] || exit 1
    if ! kernels | grep -Fxq -- "$kernel"; then
      exit 1
    fi
    printf '%s\n' "$kernel" >"$preferred_file"
    ;;
  *)
    exit 2
    ;;
esac
SH
cat >"$stub_bin/omarchy-state" <<'SH'
#!/bin/bash
printf 'omarchy-state %s\n' "$*" >>"$SCEN/state.log"
exit 0
SH
cat >"$stub_bin/systemctl" <<'SH'
#!/bin/bash
printf 'systemctl %s\n' "$*" >>"$SCEN/systemd.log"
state=$SCEN/systemd-enabled
touch "$state"
case ${1:-} in
  is-enabled)
    grep -Fxq -- "${2:-}" "$state"
    ;;
  enable)
    [[ ${STUB_SYSTEMCTL_FAIL:-0} != 1 ]] || exit 1
    printf '%s\n' "${2:-}" >>"$state"
    ;;
  disable)
    [[ ${STUB_SYSTEMCTL_FAIL:-0} != 1 ]] || exit 1
    tmp=$(mktemp "$SCEN/systemd.XXXXXX")
    grep -Fxv -- "${2:-}" "$state" >"$tmp" || true
    mv -f "$tmp" "$state"
    ;;
esac
SH
cat >"$stub_bin/modinfo" <<'SH'
#!/bin/bash
kver=""
module=""
while (($#)); do
  case $1 in
    -k) kver=$2; shift 2 ;;
    -n) module=$2; shift 2 ;;
    *) shift ;;
  esac
done
if [[ ${STUB_BAD_MODINFO:-0} == 1 ]]; then
  printf '/wrong/path/%s.ko\n' "$module"
  exit 0
fi
for file in "$SCEN/lib/modules/$kver/extramodules/${module}.ko"*; do
  if [[ -f $file ]]; then
    printf '%s\n' "$file"
    exit 0
  fi
done
exit 1
SH
cat >"$stub_bin/omarchy-battery-present" <<'SH'
#!/bin/bash
[[ ${STUB_BATTERY:-0} == 1 ]]
SH
cat >"$stub_bin/omarchy-snapshot" <<'SH'
#!/bin/bash
printf 'omarchy-snapshot %s\n' "$*" >>"$SCEN/boot.log"
if [[ ${1:-} == "create" ]]; then
  [[ ${STUB_SNAPSHOT_FAIL:-0} != 1 ]] || exit 1
  exit 0
fi
if [[ ${1:-} == "list" ]]; then
  printf '42\tSnapshot 42\n'
  exit 0
fi
exit 0
SH
cat >"$stub_bin/omarchy-pkg-add" <<'SH'
#!/bin/bash
if [[ ${STUB_CAPTURE_PKG_ADD:-0} == 1 ]]; then
  printf 'OMARCHY_PKG_DEFER=%s args=%s\n' "${OMARCHY_PKG_DEFER:-}" "$*" >>"$SCEN/pkg-add.log"
  exit 0
fi
exec "$REAL_OMARCHY_PKG_ADD" "$@"
SH
REAL_OMARCHY_PKG_ADD="$ROOT/bin/omarchy-pkg-add"
export REAL_OMARCHY_PKG_ADD
for command in mkinitcpio limine-mkinitcpio limine-update; do
  cat >"$stub_bin/$command" <<'SH'
#!/bin/bash
printf 'FORBIDDEN-BOOT-CALL %s %s\n' "${0##*/}" "$*" >>"$SCEN/boot.log"
exit 99
SH
done
chmod +x "$stub_bin"/*

export PATH="$stub_bin:$ROOT/bin:$PATH"
export TEST_LSPCI_LOG

assert_eq() {
  local actual=$1 expected=$2 description=$3
  [[ $actual == "$expected" ]] || fail "$description" "expected: $expected
actual:   $actual"
}

assert_contains() {
  local text=$1 needle=$2 description=$3
  [[ $text == *"$needle"* ]] || fail "$description" "missing: $needle
in: $text"
}

clear_stub_env() {
  local var
  for var in $(compgen -v STUB_ || true); do
    unset "$var"
  done
}

write_pci() {
  local name=$1 vendor=$2 class=$3 device=$4 boot_vga=${5:-}
  mkdir -p "$SCEN/pci/$name"
  printf '%s\n' "$vendor" >"$SCEN/pci/$name/vendor"
  printf '%s\n' "$class" >"$SCEN/pci/$name/class"
  printf '%s\n' "$device" >"$SCEN/pci/$name/device"
  if [[ -n $boot_vga ]]; then
    printf '%s\n' "$boot_vga" >"$SCEN/pci/$name/boot_vga"
  fi
}

write_cpuinfo() {
  local tier=$1 flags vendor=GenuineIntel family=6 model=158
  case $tier in
    v3)
      flags="fpu sse sse2 pni ssse3 cx16 popcnt sse4_1 sse4_2 lahf_lm avx avx2 bmi1 bmi2 f16c fma abm movbe xsave"
      ;;
    v4)
      flags="fpu sse sse2 pni ssse3 cx16 popcnt sse4_1 sse4_2 lahf_lm avx avx2 bmi1 bmi2 f16c fma abm movbe xsave avx512f avx512bw avx512cd avx512dq avx512vl"
      ;;
    znver4)
      flags="fpu sse sse2 pni ssse3 cx16 popcnt sse4_1 sse4_2 lahf_lm avx avx2 bmi1 bmi2 f16c fma abm movbe xsave avx512f avx512bw avx512cd avx512dq avx512vl"
      vendor=AuthenticAMD
      family=25
      model=97
      ;;
    generic)
      flags="fpu sse sse2"
      ;;
  esac
  {
    printf 'processor\t: 0\n'
    printf 'vendor_id\t: %s\n' "$vendor"
    printf 'cpu family\t: %s\n' "$family"
    printf 'model\t\t: %s\n' "$model"
    printf 'flags\t\t: %s\n' "$flags"
  } >"$SCEN/cpuinfo"
}

write_common_pacman_conf() {
  cat >"$SCEN/etc/pacman.conf" <<'EOF'
[options]
Architecture = auto
SigLevel = Required DatabaseOptional

[omarchy]
Server = https://pkgs.omarchy.org/stable/$arch

[core]
Include = /etc/pacman.d/mirrorlist

[extra]
Include = /etc/pacman.d/mirrorlist

[multilib]
Include = /etc/pacman.d/mirrorlist
EOF
  printf 'Server = https://mirror.example/%s/os/%s\n' "\$repo" "\$arch" >"$SCEN/etc/pacman.d/mirrorlist"
  printf 'Server = https://cdn77.cachyos.org/repo/%s/%s\n' "\$arch" "\$repo" >"$SCEN/etc/pacman.d/cachyos-mirrorlist"
  printf 'Server = https://cdn77.cachyos.org/repo/%s/%s\n' "\$arch_v3" "\$repo" >"$SCEN/etc/pacman.d/cachyos-v3-mirrorlist"
  printf 'Server = https://cdn77.cachyos.org/repo/%s/%s\n' "\$arch_v4" "\$repo" >"$SCEN/etc/pacman.d/cachyos-v4-mirrorlist"
}

setup_scenario() {
  local branch=${1:-open} loader=${2:-systemd-boot} tier=${3:-v4} preset=${4:-stock}

  clear_stub_env
  TEST_BACKEND=""
  unset OMARCHY_FIRST_INSTALL OMARCHY_IMAGE_DEFERRED_HARDWARE OMARCHY_IMAGE_BOOT_REBUILD OMARCHY_GPU_BACKEND
  export TEST_ARCH=x86_64 TEST_N1X=0
  SCEN=$(mktemp -d "$work/scenario.XXXXXX")
  export SCEN
  mkdir -p "$SCEN/bin" "$SCEN/etc/omarchy" "$SCEN/etc/pacman.d" "$SCEN/etc/mkinitcpio.conf.d" \
    "$SCEN/etc/modprobe.d" "$SCEN/etc/kernel" "$SCEN/etc/cmdline.d" "$SCEN/etc/default" \
    "$SCEN/etc/limine-entry-tool.d" "$SCEN/var/lib/omarchy/boot" "$SCEN/var/lib/omarchy/gpu-backend" \
    "$SCEN/boot" "$SCEN/esp/loader" "$SCEN/lib/modules/7.3.10-1-omarchy" "$SCEN/gnupg" \
    "$SCEN/pacman-sync" "$SCEN/acpi" "$SCEN/log" "$SCEN/power_supply" "$SCEN/efivars" "$SCEN/pci"
  printf 'linux-omarchy\n' >"$SCEN/lib/modules/7.3.10-1-omarchy/pkgbase"
  : >"$SCEN/lib/modules/7.3.10-1-omarchy/modules.builtin"
  printf 'options nvidia_drm modeset=1\n' >"$SCEN/etc/modprobe.d/other.conf"
  cat >"$SCEN/etc/mkinitcpio.conf" <<'EOF'
HOOKS=(base udev autodetect modconf kms)
EOF
  cat >"$SCEN/etc/mkinitcpio.conf.d/00-omarchy-hooks.conf" <<'EOF'
HOOKS=(base udev autodetect modconf kms)
EOF
  cat >"$SCEN/etc/mkinitcpio.conf.d/omarchy_hooks.conf" <<'EOF'
HOOKS=("${HOOKS[@]/kms/omarchy-kms}")
EOF
  write_common_pacman_conf
  printf 'root=/dev/stub\n' >"$SCEN/etc/kernel/cmdline"
  printf 'quiet\n' >"$SCEN/etc/cmdline.d/00-omarchy.conf"
  printf 'phase=active\npreferred=linux-omarchy\nsecure_boot=off\n' >"$SCEN/var/lib/omarchy/boot/state"
  printf 'default omarchy-stub.efi\n' >"$SCEN/esp/loader/loader.conf"
  printf 'BOOT_ORDER="linux-omarchy, *"\n' >"$SCEN/etc/default/limine"
  printf 'KERNEL_CMDLINE[default]+=""\n' >"$SCEN/etc/limine-entry-tool.d/omarchy-defaults.conf"
  printf '%%Linux\nlinux-omarchy\n' >"$SCEN/boot/limine.conf"
  printf 'linux-omarchy\n' >"$SCEN/preferred-kernel"
  : >"$SCEN/gnupg/keys"
  : >"$SCEN/pacman-sync/cachyos.db"
  : >"$SCEN/pacman-sync/cachyos.db.sig"

  if [[ $branch == 580xx ]]; then
    write_pci 0000:01:00.0 0x10de 0x030000 0x1c82 1
  elif [[ $branch == amd ]]; then
    write_pci 0000:03:00.0 0x1002 0x030000 0x73ff 1
  elif [[ $branch == intel ]]; then
    write_pci 0000:00:02.0 0x8086 0x030000 0x46a6 1
  elif [[ $branch == none ]]; then
    :
  elif [[ $branch == premaxwell ]]; then
    write_pci 0000:01:00.0 0x10de 0x030000 0x0fea 1
  elif [[ $branch == unsupported ]]; then
    write_pci 0000:01:00.0 0x10de 0x030000 0x1342 1
  elif [[ $branch == mixed ]]; then
    write_pci 0000:01:00.0 0x10de 0x030000 0x2504 0
    write_pci 0000:02:00.0 0x10de 0x030000 0x1c82 0
  elif [[ $branch == hybrid ]]; then
    write_pci 0000:00:02.0 0x8086 0x030000 0x46a6 0
    write_pci 0000:01:00.0 0x10de 0x030000 0x2504 0
  else
    write_pci 0000:01:00.0 0x10de 0x030000 0x2504 1
  fi
  write_cpuinfo "$tier"
  export STUB_BOOT_BACKEND=$loader

  local cachyos_kernel=7.3.9-1 cachyos_repo=cachyos-v4
  [[ $tier == v3 ]] && cachyos_repo=cachyos-v3
  [[ $tier == generic ]] && cachyos_repo=cachyos
  [[ $tier == znver4 ]] && cachyos_repo=cachyos-znver4

  {
    printf 'linux-omarchy 1:7.3.10-5\n'
    printf 'pacman 7.1-1\n'
    if [[ $branch == 580xx ]]; then
      printf 'linux-omarchy-nvidia-580xx 1:7.3.10-5\n'
      printf 'nvidia-580xx-utils 580.196.11-4\n'
      printf 'nvidia-container-toolkit 1.0\n'
    else
      printf 'linux-omarchy-nvidia-open 1:7.3.10-5\n'
      printf 'nvidia-utils 620.85.02-2\n'
      printf 'libva-nvidia-driver 1.0\n'
      printf 'nvidia-container-toolkit 1.0\n'
    fi
  } >"$SCEN/pacman-installed"

  {
    printf 'core|pacman|7.1-1|\n'
    printf '%s|linux-cachyos|%s|\n' "$cachyos_repo" "$cachyos_kernel"
    printf '%s|linux-cachyos-nvidia-open|%s|linux-cachyos=%s nvidia-utils=620.85.02 libglvnd\n' "$cachyos_repo" "$cachyos_kernel" "$cachyos_kernel"
    printf '%s|linux-cachyos-nvidia-580xx|%s|linux-cachyos=%s nvidia-580xx-utils=580.196.11 libglvnd\n' "$cachyos_repo" "$cachyos_kernel" "$cachyos_kernel"
    printf 'omarchy|nvidia-utils|620.85.02-2|\n'
    printf 'omarchy|nvidia-580xx-utils|580.196.11-4|\n'
    printf 'extra|libva-nvidia-driver|1.0|\n'
    printf 'extra|nvidia-container-toolkit|1.0|\n'
    printf 'omarchy|linux-omarchy-nvidia-open|1:7.3.10-5|linux-omarchy=1:7.3.10-5 nvidia-utils=620.85.02\n'
    printf 'omarchy|linux-omarchy-nvidia-580xx|1:7.3.10-5|linux-omarchy=1:7.3.10-5 nvidia-580xx-utils=580.196.11\n'
    printf 'cachyos|cachyos-keyring|20240331-1|\n'
    printf 'cachyos|cachyos-mirrorlist|27-1|\n'
    printf 'cachyos|cachyos-v3-mirrorlist|27-1|\n'
    printf 'cachyos|cachyos-v4-mirrorlist|27-1|\n'
    printf 'cachyos|cachyos-hooks|2026.10.23-1|\n'
  } >"$SCEN/pacman-candidates"

  if [[ $preset == fresh ]]; then
    {
      printf 'linux-omarchy 1:7.3.10-5\n'
      printf 'pacman 7.1-1\n'
    } >"$SCEN/pacman-installed"
  fi

  scenario_env=(
    "PATH=$stub_bin:$ROOT/bin:$PATH"
    "OMARCHY_PATH=$ROOT"
    "OMARCHY_LANGUAGE_FILE=$ROOT/test/.no-language"
    "OMARCHY_GPU_ETC_DIR=$SCEN/etc"
    "OMARCHY_GPU_VAR_DIR=$SCEN/var/lib/omarchy/gpu-backend"
    "OMARCHY_GPU_BOOT_VAR_DIR=$SCEN/var/lib/omarchy/boot"
    "OMARCHY_GPU_BOOT_MOUNT_DIR=$SCEN/boot"
    "OMARCHY_GPU_MODULES_DIR=$SCEN/lib/modules"
    "OMARCHY_GPU_PACMAN_SYNC_DIR=$SCEN/pacman-sync"
    "OMARCHY_GPU_GNUPG_DIR=$SCEN/gnupg"
    "OMARCHY_GPU_ACPI_DEVICES_DIR=$SCEN/acpi"
    "OMARCHY_GPU_LOG_FILE=$SCEN/log/omarchy-gpu-backend.log"
    "OMARCHY_GPU_BOOT_STATE_PATH=$SCEN/var/lib/omarchy/boot/state"
    "OMARCHY_GPU_EFIVAR_DIR=$SCEN/efivars"
    "OMARCHY_GPU_FREE_SPACE_PATH=$SCEN"
    "OMARCHY_CPUINFO_PATH=$SCEN/cpuinfo"
    "OMARCHY_PCI_DEVICES_PATH=$SCEN/pci"
    "OMARCHY_GPU_BACKEND=${TEST_BACKEND:-}"
    "SCEN=$SCEN"
    "REAL_SHA512SUM=$REAL_SHA512SUM"
    "REAL_MV=$REAL_MV"
    "REAL_OMARCHY_PKG_ADD=$REAL_OMARCHY_PKG_ADD"
    "TEST_LSPCI_LOG=$TEST_LSPCI_LOG"
  )
  baseline_dir=$SCEN/baseline
  mkdir -p "$baseline_dir"
  cp -a "$SCEN/etc" "$SCEN/esp" "$SCEN/boot" "$SCEN/pacman-installed" "$SCEN/pacman-candidates" "$baseline_dir/"
  : >"$SCEN/pacman.log"
  : >"$SCEN/key.log"
  : >"$SCEN/boot.log"
  : >"$SCEN/state.log"
  : >"$SCEN/pkg-add.log"
  : >"$SCEN/gpg.log"
  : >"$SCEN/systemd.log"
}

run_cli() {
  run_cli_extra "$@"
}

run_cli_extra() {
  local -a extra=()
  while (( $# > 0 )) && [[ $1 == *=* ]]; do
    extra+=("$1")
    shift
  done
  local assignment
  local -a env_args=()
  for assignment in "${scenario_env[@]}"; do
    [[ $assignment == OMARCHY_GPU_BACKEND=* ]] || env_args+=("$assignment")
  done
  env "${env_args[@]}" "OMARCHY_GPU_BACKEND=${TEST_BACKEND:-}" "${extra[@]}" "$ROOT/bin/omarchy-gpu-backend" "$@"
}

state_value() {
  sed -n "s/^$1=//p" "$SCEN/var/lib/omarchy/gpu-backend/state" | tail -1
}

setup_nvidia_copy() {
  local copy_root=$SCEN/install
  mkdir -p "$copy_root/hardware/nvidia" "$copy_root/helpers"
  cp "$ROOT/install/hardware/nvidia.sh" "$copy_root/hardware/nvidia.sh"
  cp "$ROOT/install/hardware/nvidia/cachyos.sh" "$copy_root/hardware/nvidia/cachyos.sh"
  cp "$ROOT/install/helpers/gpu-backend.sh" "$copy_root/helpers/gpu-backend.sh"
  sed -i -e "s|/etc/|$SCEN/etc/|g" -e "s|/usr/lib/modules|$SCEN/lib/modules|g" "$copy_root/hardware/nvidia.sh"
}

run_nvidia_copy() {
  local -a extra=()
  while (( $# > 0 )) && [[ $1 == *=* ]]; do
    extra+=("$1")
    shift
  done
  local assignment
  local -a env_args=()
  for assignment in "${scenario_env[@]}"; do
    [[ $assignment == OMARCHY_GPU_BACKEND=* ]] || env_args+=("$assignment")
  done
  env "${env_args[@]}" "OMARCHY_GPU_BACKEND=${TEST_BACKEND:-}" "${extra[@]}" \
    bash -c 'source "$1"' bash "$SCEN/install/hardware/nvidia.sh"
}

assert_etc_unchanged() {
  local description=$1
  diff -r "$baseline_dir/etc" "$SCEN/etc" >/dev/null || fail "$description (etc changed)" "$(diff -ru "$baseline_dir/etc" "$SCEN/etc" || true)"
  diff -r "$baseline_dir/esp" "$SCEN/esp" >/dev/null || fail "$description (esp changed)"
  diff -r "$baseline_dir/boot" "$SCEN/boot" >/dev/null || fail "$description (boot mount changed)"
}

# ── ALPM dependency version matching (B1) ────────────────────────────────────

version_matches() {
  bash -c 'source "$1"; omarchy_cachyos_dep_version_matches "$2" "$3"' \
    bash "$ROOT/install/hardware/nvidia/cachyos.sh" "$1" "$2"
}

version_matches 620.85.02-2 620.85.02 || fail "a pkgrel candidate matches a pkgver-only constraint"
version_matches 1:26.3.3-1 1:26.3.3 || fail "an epoch pkgrel candidate matches a pkgver-only constraint"
version_matches 620.85.02-2 620.85.02-2 || fail "a candidate matches an exact pkgrel constraint"
if version_matches 620.85.02-2 620.85.02-1; then
  fail "a pkgrel constraint requires the exact pkgrel"
fi
if version_matches 620.85.02-2 620.85.03; then
  fail "a different pkgver does not match"
fi
pass "dependency version matching compares pkgver only unless the constraint pins pkgrel"

# ── open branch live apply, idempotence and rollback ─────────────────────────

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=cachyos
run_cli apply >"$SCEN/apply.out" 2>&1 || fail "open branch apply succeeds" "$(cat "$SCEN/apply.out")"

[[ -f $SCEN/etc/omarchy/gpu-backend && $(<"$SCEN/etc/omarchy/gpu-backend") == cachyos ]] ||
  fail "apply persists the cachyos marker" "output: $(cat "$SCEN/apply.out")
state: $(cat "$SCEN/var/lib/omarchy/gpu-backend/state" 2>/dev/null || true)
log: $(cat "$SCEN/log/omarchy-gpu-backend.log" 2>/dev/null || true)"
[[ -f $SCEN/etc/pacman.d/omarchy-cachyos-repos.conf ]] || fail "apply writes the managed repo file"
assert_contains "$(cat "$SCEN/etc/pacman.d/omarchy-cachyos-repos.conf")" "[cachyos-v4]" "the v4 repo section is planned"
assert_contains "$(cat "$SCEN/etc/pacman.d/omarchy-cachyos-repos.conf")" "Include = /etc/pacman.d/cachyos-v4-mirrorlist" "the tier mirrorlist is included"
assert_contains "$(cat "$SCEN/etc/pacman.d/omarchy-cachyos-repos.conf")" "Include = /etc/pacman.d/cachyos-mirrorlist" "the generic mirrorlist is included"
! grep -Eq 'cachyos-(core|extra|testing|toolchain)' "$SCEN/etc/pacman.d/omarchy-cachyos-repos.conf" ||
  fail "no CachyOS rebuild/testing/toolchain repo is added"
[[ $(tail -1 "$SCEN/etc/pacman.conf") == "Include = /etc/pacman.d/omarchy-cachyos-repos.conf" ]] ||
  fail "the managed repo include is at the bottom of pacman.conf" "$(tail -3 "$SCEN/etc/pacman.conf")"
pass "open apply appends CachyOS tier/generic repos at the bottom only"

[[ -f $SCEN/etc/modprobe.d/nvidia.conf && $(<"$SCEN/etc/modprobe.d/nvidia.conf") == "options nvidia_drm modeset=1" ]] ||
  fail "apply writes the stock modprobe drop-in"
[[ -f $SCEN/etc/mkinitcpio.conf.d/nvidia.conf && $(<"$SCEN/etc/mkinitcpio.conf.d/nvidia.conf") == "MODULES+=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)" ]] ||
  fail "apply writes the stock mkinitcpio drop-in"
# shellcheck disable=SC2016 # the literal hook configuration is compared as text
[[ $(<"$SCEN/etc/mkinitcpio.conf.d/omarchy_hooks.conf") == 'HOOKS=("${HOOKS[@]/kms/omarchy-kms}")' ]] ||
  fail "apply leaves omarchy_hooks.conf untouched"
[[ ! -e $SCEN/etc/mkinitcpio.conf.d/10-chwd-kms.conf ]] || fail "apply never writes 10-chwd-kms.conf"
pass "apply writes only Omarchy's stock driver drop-ins and preserves the hook stack"

assert_eq "$(state_value status)" applied "state records applied"
assert_eq "$(state_value branch)" open "state records the branch"
assert_eq "$(state_value tier)" v4 "state records the tier"
assert_eq "$(state_value tier_repo)" cachyos-v4 "state records the tier repository"
assert_eq "$(state_value kernel_version)" 7.3.9-1 "state records the resolved kernel version"
assert_eq "$(state_value module_version)" 7.3.9-1 "state records the resolved module version"
assert_eq "$(state_value driver_version)" 620.85.02-2 "state records the resolved driver version"
assert_eq "$(state_value key_imported)" 1 "state records the imported key"
assert_eq "$(state_value preferred_changed)" 1 "state records the preferred-kernel switch"
assert_eq "$(state_value powerd_enabled)" 0 "state records nvidia-powerd as not enabled on a desktop"
assert_contains "$(state_value packages_added)" "linux-cachyos" "state records the CachyOS kernel as added"
assert_contains "$(state_value packages_added)" "linux-cachyos-nvidia-open" "state records the CachyOS module as added"
assert_contains "$(state_value packages_added)" "cachyos-keyring" "state records the keyring package as added"
assert_contains "$(state_value packages_preexisting)" "nvidia-utils" "state records pre-existing userspace"
assert_contains "$(state_value packages_preexisting)" "linux-omarchy-nvidia-open" "state records the pre-existing fallback"
pass "state records branch, tier, lockstep versions, added and pre-existing packages"

verify_state=$(state_value backup_dir)
[[ -d $verify_state ]] || fail "the backup directory exists" "$verify_state"
[[ $(stat -c '%a' "$verify_state") == 700 ]] || fail "the backup directory is mode 0700"
for file in etc/pacman.conf etc/pacman.d/mirrorlist etc/mkinitcpio.conf.d/00-omarchy-hooks.conf \
  etc/kernel/cmdline var/lib/omarchy/boot/state esp/loader/loader.conf; do
  [[ -e $verify_state/files/$file ]] || fail "backup contains $file"
done
grep -q '^absent etc/modprobe.d/nvidia.conf$' "$verify_state/inventory" || fail "backup records the absent modprobe file"
grep -q '^absent etc/omarchy/gpu-backend$' "$verify_state/inventory" || fail "backup records the absent backend marker"
grep -q '^present etc/pacman.conf$' "$verify_state/inventory" || fail "backup inventory lists pacman.conf"
grep -q '^branch=open$' "$verify_state/manifest" || fail "manifest records the branch"
grep -q '^tier=v4$' "$verify_state/manifest" || fail "manifest records the tier"
grep -q '^planned_packages=.*linux-cachyos' "$verify_state/manifest" || fail "manifest records the planned packages"
grep -q '^preexisting_packages=.*nvidia-utils' "$verify_state/manifest" || fail "manifest records pre-existing packages"
grep -q '^present esp/loader/loader.conf$' "$verify_state/inventory" || fail "backup records the ESP loader config"
pass "backup has configs, bootloader files and a manifest before any mutation"

assert_eq "$(<"$SCEN/gnupg/keys")" trusted "the CachyOS key is trusted after bootstrap"
assert_contains "$(cat "$SCEN/key.log")" "--add" "pacman-key --add was called"
assert_contains "$(cat "$SCEN/key.log")" "--lsign-key 882DCFE48E2051D48E2562ABF3B607488DB35A47" "pacman-key --lsign-key uses the pinned fingerprint"
assert_contains "$(cat "$SCEN/key.log")" "--populate cachyos" "pacman-key --populate cachyos was called"
assert_contains "$(cat "$SCEN/pacman.log")" "linux-cachyos" "the kernel package was installed through omarchy-pkg-add"
assert_contains "$(cat "$SCEN/pacman-installed")" "linux-cachyos 7.3.9-1" "the CachyOS kernel is installed"
assert_contains "$(cat "$SCEN/pacman-installed")" "linux-cachyos-nvidia-open 7.3.9-1" "the matching CachyOS module is installed"
assert_contains "$(cat "$SCEN/pacman-installed")" "nvidia-utils 620.85.02-2" "stock userspace stays installed"
assert_contains "$(cat "$SCEN/pacman-installed")" "linux-omarchy-nvidia-open 1:7.3.10-5" "the signed Omarchy fallback stays installed"
! grep -Eq '^(nvidia-open-dkms|nvidia-580xx-dkms|nvidia-580xx-open-dkms|chwd|cachyos-hooks|cachyos-settings|cachyos-drm-awaiter) ' "$SCEN/pacman-installed" ||
  fail "no DKMS or forbidden CachyOS package is installed" "$(cat "$SCEN/pacman-installed")"
assert_contains "$(cat "$SCEN/pacman.log")" "pacman --config $SCEN/etc/pacman.conf -Sy --noconfirm" "repository databases were synced"
grep -Fq -- "-Sp --print-format %r %n %v -- linux-cachyos" "$SCEN/pacman.log" ||
  fail "the transaction closure resolves dependencies with pacman -Sp" "$(cat "$SCEN/pacman.log")"
pass "keyring trust and explicit package transaction install the open lockstep set"

assert_contains "$(cat "$SCEN/boot.log")" "omarchy-boot-rebuild" "the boot rebuild goes through Omarchy"
assert_contains "$(cat "$SCEN/boot.log")" "omarchy-kernel set linux-cachyos" "the preferred kernel is switched after the rebuild"
! grep -q 'FORBIDDEN-BOOT-CALL' "$SCEN/boot.log" || fail "no direct mkinitcpio/Limine shortcut is called" "$(cat "$SCEN/boot.log")"
rebuild_line=$(grep -n -m1 '^omarchy-boot-rebuild' "$SCEN/boot.log" | cut -d: -f1)
switch_line=$(grep -n -m1 '^omarchy-kernel set linux-cachyos' "$SCEN/boot.log" | cut -d: -f1)
(( rebuild_line < switch_line )) || fail "the boot image rebuild precedes the preferred-kernel switch"
assert_contains "$(cat "$SCEN/state.log")" "omarchy-state set reboot-required" "the reboot-required marker is requested"
[[ ! -s $TEST_LSPCI_LOG ]] || fail "apply never calls lspci" "$(cat "$TEST_LSPCI_LOG")"
pass "live apply rebuilds through omarchy-boot-rebuild, then switches preference, without shortcuts"

backup_count=$(find "$SCEN/var/lib/omarchy/gpu-backend/backups" -mindepth 1 -maxdepth 1 -type d | wc -l | tr -d ' ')
pacman_lines=$(wc -l <"$SCEN/pacman.log" | tr -d ' ')
boot_lines=$(wc -l <"$SCEN/boot.log" | tr -d ' ')
TEST_BACKEND=cachyos run_cli apply >"$SCEN/reapply.out" 2>&1 || fail "a second apply succeeds" "$(cat "$SCEN/reapply.out")"
assert_contains "$(cat "$SCEN/reapply.out")" "already applied" "a second apply reports the already-applied state"
assert_eq "$(find "$SCEN/var/lib/omarchy/gpu-backend/backups" -mindepth 1 -maxdepth 1 -type d | wc -l | tr -d ' ')" "$backup_count" "a second apply creates no backup churn"
assert_eq "$(wc -l <"$SCEN/pacman.log" | tr -d ' ')" "$pacman_lines" "a second apply runs no package transaction"
assert_eq "$(wc -l <"$SCEN/boot.log" | tr -d ' ')" "$boot_lines" "a second apply does not rebuild or switch again"
pass "a second apply is a no-op with no backup, package or boot churn"

run_cli rollback >"$SCEN/rollback.out" 2>&1 || fail "rollback succeeds" "$(cat "$SCEN/rollback.out")"
assert_etc_unchanged "rollback restores configuration byte-for-byte"
[[ ! -e $SCEN/etc/omarchy/gpu-backend ]] || fail "rollback removes the marker that did not exist before"
[[ ! -e $SCEN/etc/pacman.d/omarchy-cachyos-repos.conf ]] || fail "rollback removes the managed repo file"
[[ ! -e $SCEN/etc/modprobe.d/nvidia.conf ]] || fail "rollback removes the created modprobe drop-in"
[[ ! -e $SCEN/etc/mkinitcpio.conf.d/nvidia.conf ]] || fail "rollback removes the created mkinitcpio drop-in"
[[ ! -e $SCEN/pacman-sync/cachyos.db && ! -e $SCEN/pacman-sync/cachyos.db.sig ]] || fail "rollback cleans CachyOS sync databases"
assert_eq "$(<"$SCEN/preferred-kernel")" linux-omarchy "rollback restores the previous preferred kernel"
! grep -Eq '^(linux-cachyos|linux-cachyos-nvidia-open|cachyos-keyring|cachyos-v4-mirrorlist|cachyos-mirrorlist) ' "$SCEN/pacman-installed" ||
  fail "rollback removes packages added by the backend" "$(cat "$SCEN/pacman-installed")"
grep -q '^nvidia-utils 620.85.02-2$' "$SCEN/pacman-installed" || fail "rollback keeps pre-existing userspace"
grep -q '^linux-omarchy-nvidia-open 1:7.3.10-5$' "$SCEN/pacman-installed" || fail "rollback keeps the pre-existing signed fallback"
[[ ! -s $SCEN/gnupg/keys ]] || fail "rollback deletes a key that was absent before"
assert_eq "$(state_value status)" rolled-back "state records rolled-back"
assert_contains "$(cat "$SCEN/boot.log")" "omarchy-kernel set linux-omarchy" "rollback restores the preferred kernel through omarchy-kernel"
pass "rollback restores config byte-for-byte, removes only added packages/key and rebuilds boot"

pacman_lines=$(wc -l <"$SCEN/pacman.log" | tr -d ' ')
boot_lines=$(wc -l <"$SCEN/boot.log" | tr -d ' ')
run_cli rollback >"$SCEN/rollback2.out" 2>&1 || fail "a second rollback succeeds" "$(cat "$SCEN/rollback2.out")"
assert_contains "$(cat "$SCEN/rollback2.out")" "already rolled back" "a second rollback reports no-op"
assert_eq "$(wc -l <"$SCEN/pacman.log" | tr -d ' ')" "$pacman_lines" "a second rollback runs no package removal"
assert_eq "$(wc -l <"$SCEN/boot.log" | tr -d ' ')" "$boot_lines" "a second rollback runs no boot rebuild"
pass "a second rollback is a safe no-op"

setup_scenario open systemd-boot v4 stock
{
  cat "$SCEN/etc/pacman.conf"
  printf '\n# Appended at the bottom, after [omarchy], [core], [extra], and [multilib], only\n'
  printf '# while OMARCHY_GPU_BACKEND=cachyos is active.\n'
  printf 'Include = /etc/pacman.d/omarchy-cachyos-repos.conf\n'
} >"$SCEN/etc/pacman.conf.new"
mv -f "$SCEN/etc/pacman.conf.new" "$SCEN/etc/pacman.conf"
cp -a "$SCEN/etc/pacman.conf" "$baseline_dir/etc/pacman.conf"
TEST_BACKEND=cachyos run_cli apply >"$SCEN/include-apply.out" 2>&1 ||
  fail "apply succeeds when the managed bottom Include already existed" "$(cat "$SCEN/include-apply.out")"
run_cli rollback >"$SCEN/include-rollback.out" 2>&1 ||
  fail "rollback restores a pre-existing bottom Include without rejecting it" "$(cat "$SCEN/include-rollback.out")"
assert_etc_unchanged "rollback keeps the pre-existing bottom Include from the backup"
pass "rollback accepts a pre-existing managed bottom Include restored from the backup"

setup_scenario open limine v4 stock
export STUB_BOOT_MANAGED=$'limine\nsystemd-boot'
TEST_BACKEND=cachyos run_cli apply >"$SCEN/dual-apply.out" 2>&1 ||
  fail "dual-loader apply succeeds" "$(cat "$SCEN/dual-apply.out")"
export STUB_STATUS_FAIL=1
status=0
run_cli rollback >"$SCEN/dual-rollback-fail.out" 2>&1 || status=$?
unset STUB_STATUS_FAIL
(( status != 0 )) || fail "dual-loader rollback verification fails when systemd-boot has no image"
assert_contains "$(cat "$SCEN/dual-rollback-fail.out")" \
  "rollback verification failed: systemd-boot status has no image for linux-omarchy" \
  "dual-loader rollback verifies both managed loaders"
run_cli rollback >"$SCEN/dual-rollback-retry.out" 2>&1 ||
  fail "dual-loader rollback retry succeeds once status is readable" "$(cat "$SCEN/dual-rollback-retry.out")"
assert_eq "$(state_value status)" rolled-back "dual-loader rollback retry records rolled-back"
unset STUB_BOOT_MANAGED
pass "dual-loader rollback verifies both managed loaders after normalizing newline output"

# ── 580xx branch, Limine and v3 tier ─────────────────────────────────────────

setup_scenario 580xx limine v3 stock
TEST_BACKEND=cachyos
run_cli apply >"$SCEN/apply.out" 2>&1 || fail "580xx/Limine/v3 apply succeeds" "$(cat "$SCEN/apply.out")"
assert_eq "$(state_value branch)" 580xx "580xx apply records the 580xx branch"
assert_eq "$(state_value tier)" v3 "v3 CPU selects the v3 tier"
assert_eq "$(state_value tier_repo)" cachyos-v3 "v3 uses the cachyos-v3 repository"
assert_eq "$(state_value driver_version)" 580.196.11-4 "580xx records the resolved 580 userspace version"
assert_contains "$(cat "$SCEN/etc/pacman.d/omarchy-cachyos-repos.conf")" "[cachyos-v3]" "the v3 repo section is planned"
assert_contains "$(cat "$SCEN/etc/pacman.d/omarchy-cachyos-repos.conf")" "Include = /etc/pacman.d/cachyos-v3-mirrorlist" "the v3 mirrorlist is included"
assert_contains "$(cat "$SCEN/pacman-installed")" "linux-cachyos-nvidia-580xx 7.3.9-1" "the 580xx module is installed"
assert_contains "$(cat "$SCEN/pacman-installed")" "nvidia-580xx-utils 580.196.11-4" "the 580 userspace stays installed"
assert_contains "$(cat "$SCEN/pacman-installed")" "linux-omarchy-nvidia-580xx 1:7.3.10-5" "the 580xx signed fallback stays installed"
! grep -Eq '^(nvidia-utils|libva-nvidia-driver|linux-cachyos-nvidia-open) ' "$SCEN/pacman-installed" ||
  fail "the 580xx branch does not install open/userspace packages" "$(cat "$SCEN/pacman-installed")"
assert_eq "$(state_value powerd_enabled)" 0 "nvidia-powerd is not enabled on the 580xx branch"
backup_580=$(state_value backup_dir)
for file in etc/default/limine etc/limine-entry-tool.d/omarchy-defaults.conf boot/limine.conf; do
  [[ -e $backup_580/files/$file ]] || fail "Limine backup contains $file"
done
assert_contains "$(cat "$SCEN/boot.log")" "omarchy-boot-rebuild" "Limine boot rebuild goes through Omarchy"
assert_contains "$(cat "$SCEN/boot.log")" "omarchy-kernel set linux-cachyos" "Limine preferred kernel switches through omarchy-kernel"
! grep -q 'FORBIDDEN-BOOT-CALL' "$SCEN/boot.log" || fail "Limine path calls no limine-mkinitcpio or mkinitcpio directly"
assert_contains "$(cat "$SCEN/boot/limine.conf")" "linux-cachyos" "the rebuilt Limine config carries the CachyOS kernel"
pass "580xx/Limine/v3 applies the 580 module, cachyos-v3 repos and Omarchy boot pipeline"

run_cli rollback >"$SCEN/rollback.out" 2>&1 || fail "580xx/Limine rollback succeeds" "$(cat "$SCEN/rollback.out")"
assert_etc_unchanged "580xx/Limine rollback restores config byte-for-byte"
assert_eq "$(state_value status)" rolled-back "580xx rollback records rolled-back"
assert_eq "$(<"$SCEN/preferred-kernel")" linux-omarchy "580xx rollback restores the Limine preferred kernel"
! grep -Eq '^(linux-cachyos|linux-cachyos-nvidia-580xx|cachyos-keyring|cachyos-v3-mirrorlist) ' "$SCEN/pacman-installed" ||
  fail "580xx rollback removes backend-added packages" "$(cat "$SCEN/pacman-installed")"
grep -q '^nvidia-580xx-utils 580.196.11-4$' "$SCEN/pacman-installed" || fail "580xx rollback keeps pre-existing userspace"
pass "580xx/Limine rollback restores its loader config, packages and preference"

# ── install-context deferral and image first-boot context ────────────────────

setup_scenario open systemd-boot v4 fresh
TEST_BACKEND=cachyos
run_cli_extra OMARCHY_FIRST_INSTALL=1 apply >"$SCEN/iso.out" 2>&1 ||
  fail "ISO finalization context applies packages/config" "$(cat "$SCEN/iso.out")"
assert_eq "$(state_value status)" applied-deferred "ISO context defers boot activation"
assert_eq "$(state_value preferred_deferred)" 1 "ISO context records deferred preference"
assert_eq "$(<"$SCEN/preferred-kernel")" linux-omarchy "ISO context does not switch the preferred kernel"
[[ ! -s $SCEN/boot.log ]] || fail "ISO context calls no boot rebuild or kernel switch" "$(cat "$SCEN/boot.log")"
[[ -f $SCEN/etc/omarchy/gpu-backend ]] || fail "ISO context persists the marker after success"
[[ -f $SCEN/etc/pacman.d/omarchy-cachyos-repos.conf ]] || fail "ISO context writes the managed repo file"
pass "ISO finalization installs and configures without building or switching boot entries"

pacman_before=$(grep -c '^pacman ' "$SCEN/pacman.log" || true)
backup_before=$(find "$SCEN/var/lib/omarchy/gpu-backend/backups" -mindepth 1 -maxdepth 1 -type d | wc -l | tr -d ' ')
run_cli apply >"$SCEN/finalize.out" 2>&1 ||
  fail "a later live apply activates the deferred boot configuration" "$(cat "$SCEN/finalize.out")"
assert_eq "$(state_value status)" applied "live activation completes the deferred apply"
assert_eq "$(state_value preferred_deferred)" 0 "live activation clears the deferred flag"
assert_eq "$(<"$SCEN/preferred-kernel")" linux-cachyos "live activation switches the preferred kernel"
assert_contains "$(cat "$SCEN/boot.log")" "omarchy-boot-rebuild" "live activation calls omarchy-boot-rebuild"
assert_eq "$(grep -c '^pacman ' "$SCEN/pacman.log" || true)" "$pacman_before" "live activation runs no new package transaction"
assert_eq "$(find "$SCEN/var/lib/omarchy/gpu-backend/backups" -mindepth 1 -maxdepth 1 -type d | wc -l | tr -d ' ')" "$backup_before" "live activation creates no new backup"
pass "post-install live apply finishes only the deferred boot rebuild and kernel switch"

setup_scenario open systemd-boot v4 fresh
TEST_BACKEND=cachyos
image_request=$SCEN/image-boot-rebuild
run_cli_extra OMARCHY_IMAGE_DEFERRED_HARDWARE=1 "OMARCHY_IMAGE_BOOT_REBUILD=$image_request" apply \
  >"$SCEN/image.out" 2>&1 || fail "image first boot applies packages/config and requests one rebuild" "$(cat "$SCEN/image.out")"
[[ -e $image_request ]] || fail "image first boot touches OMARCHY_IMAGE_BOOT_REBUILD"
[[ ! -s $SCEN/boot.log ]] || fail "image first boot does not call the boot pipeline directly" "$(cat "$SCEN/boot.log")"
assert_eq "$(state_value status)" applied-deferred "image first boot records deferred activation"
assert_eq "$(state_value preferred_deferred)" 1 "image first boot defers the preferred kernel"
pass "image first boot requests one deferred rebuild and leaves boot entries alone"

setup_scenario open systemd-boot v4 fresh
TEST_BACKEND=cachyos
export STUB_NET_FAIL=1
status=0
run_cli_extra OMARCHY_IMAGE_DEFERRED_HARDWARE=1 apply >"$SCEN/image-offline.out" 2>&1 || status=$?
unset STUB_NET_FAIL
(( status != 0 )) || fail "an offline image first boot fails closed"
assert_etc_unchanged "an offline image first boot changes nothing"
[[ ! -e $SCEN/var/lib/omarchy/gpu-backend/state && ! -e $SCEN/etc/omarchy/gpu-backend ]] ||
  fail "an offline image first boot writes no marker or state"
! grep -Eq '^pacman .*-(S|Sy)( |$)' "$SCEN/pacman.log" ||
  fail "an offline image first boot installs nothing" "$(cat "$SCEN/pacman.log")"
[[ ! -s $SCEN/key.log ]] || fail "an offline image first boot imports no key"
pass "an offline image first boot fails closed with no partial changes"

# ── preflight failures change nothing ────────────────────────────────────────

assert_no_transaction() {
  local description=$1
  ! grep -Eq '^pacman --config .* -(S|Sy|Rns)' "$SCEN/pacman.log" ||
    fail "$description (package transaction ran)" "$(cat "$SCEN/pacman.log")"
}

assert_rolled_back_clean() {
  local description=$1
  assert_etc_unchanged "$description"
  [[ ! -e $SCEN/etc/omarchy/gpu-backend ]] || fail "$description (marker left behind)"
  [[ ! -e $SCEN/etc/pacman.d/omarchy-cachyos-repos.conf ]] || fail "$description (repo file left behind)"
  assert_eq "$(state_value status)" rolled-back "$description (state rolled-back)"
  ! grep -Eq '^(linux-cachyos|linux-cachyos-nvidia|cachyos-)' "$SCEN/pacman-installed" ||
    fail "$description (backend package left behind)" "$(cat "$SCEN/pacman-installed")"
  [[ ! -s $SCEN/gnupg/keys ]] || fail "$description (CachyOS key left behind)"
  [[ ! -e $SCEN/pacman-sync/cachyos.db && ! -e $SCEN/pacman-sync/cachyos.db.sig ]] ||
    fail "$description (CachyOS sync db left behind)"
  assert_eq "$(<"$SCEN/preferred-kernel")" linux-omarchy "$description (preferred kernel)"
}

for case_name in fetch bad-sha bad-fpr mirror; do
  setup_scenario open systemd-boot v4 stock
  TEST_BACKEND=cachyos
  case $case_name in
    fetch) export STUB_CURL_FAIL=1; expected="could not fetch the pinned CachyOS signing key" ;;
    bad-sha) export STUB_SHA_FAIL=1; expected="SHA-512 mismatch" ;;
    bad-fpr) export STUB_KEY_FPR=1111111111111111111111111111111111111111; expected="does not carry the pinned fingerprint" ;;
    mirror) export STUB_NET_FAIL=1; expected="mirror" ;;
  esac
  status=0
  run_cli apply >"$SCEN/fail-$case_name.out" 2>&1 || status=$?
  unset STUB_CURL_FAIL STUB_SHA_FAIL STUB_KEY_FPR STUB_NET_FAIL
  (( status != 0 )) || fail "$case_name preflight failure exits non-zero"
  assert_contains "$(cat "$SCEN/fail-$case_name.out")" "$expected" "$case_name preflight reports its reason"
  assert_etc_unchanged "$case_name preflight changes nothing"
  [[ ! -e $SCEN/var/lib/omarchy/gpu-backend/state && ! -e $SCEN/etc/omarchy/gpu-backend ]] ||
    fail "$case_name preflight writes no state or marker"
  assert_no_transaction "$case_name preflight runs no package transaction"
  [[ ! -s $SCEN/key.log ]] || fail "$case_name preflight imports no key" "$(cat "$SCEN/key.log")"
  [[ ! -s $SCEN/boot.log ]] || fail "$case_name preflight calls no boot command" "$(cat "$SCEN/boot.log")"
done
pass "key fetch, checksum, fingerprint and mirror preflight failures change nothing"

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=cachyos
export STUB_CDN77_FAIL=1
run_cli apply >"$SCEN/download-fallback.out" 2>&1 ||
  fail "network preflight falls back to download.cachyos.org" "$(cat "$SCEN/download-fallback.out")"
unset STUB_CDN77_FAIL
grep -q 'download.cachyos.org' "$SCEN/curl.log" ||
  fail "network preflight probes download.cachyos.org after cdn77 fails" "$(cat "$SCEN/curl.log")"
pass "network preflight falls back from cdn77.cachyos.org to download.cachyos.org"

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=cachyos
export STUB_SKEW_AFTER_SYNC_2=1
status=0
run_cli apply >"$SCEN/post-mirror-skew.out" 2>&1 || status=$?
unset STUB_SKEW_AFTER_SYNC_2
(( status != 0 )) || fail "a signed-mirror version change after Phase B fails closed"
assert_contains "$(cat "$SCEN/post-mirror-skew.out")" \
  "final kernel/module/userspace lockstep check failed" \
  "lockstep is rechecked after the signed mirrorlist sync"
assert_rolled_back_clean "post-mirror lockstep rollback"
! grep -Fq 'linux-cachyos 7.4.0-1' "$SCEN/pacman-installed" ||
  fail "the post-mirror lockstep failure stops before installing the changed kernel" "$(cat "$SCEN/pacman-installed")"
pass "lockstep is rechecked after switching to signed mirrorlists and blocks installation on skew"

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=cachyos
export STUB_AVAIL_KB=1024
status=0
run_cli apply >"$SCEN/free.out" 2>&1 || status=$?
unset STUB_AVAIL_KB
(( status != 0 )) || fail "insufficient free space is refused"
assert_contains "$(cat "$SCEN/free.out")" "free on" "free-space refusal names the requirement"
assert_etc_unchanged "free-space refusal changes nothing"
[[ ! -e $SCEN/var/lib/omarchy/gpu-backend/state && ! -e $SCEN/etc/omarchy/gpu-backend ]] ||
  fail "free-space refusal writes no state or marker"
pass "insufficient free space fails closed before any change"

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=cachyos
printf 'nvidia-open-dkms 620.85.02-1\n' >>"$SCEN/pacman-installed"
status=0
run_cli apply >"$SCEN/dkms.out" 2>&1 || status=$?
(( status != 0 )) || fail "an installed DKMS package is refused"
assert_contains "$(cat "$SCEN/dkms.out")" "nvidia-open-dkms" "the DKMS refusal names the package"
[[ ! -e $SCEN/var/lib/omarchy/gpu-backend/state && ! -e $SCEN/etc/omarchy/gpu-backend ]] ||
  fail "DKMS refusal writes no state or marker"
assert_no_transaction "DKMS refusal runs no transaction"

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=cachyos
printf 'nvidia-580xx-utils 580.196.11-4\n' >>"$SCEN/pacman-installed"
status=0
run_cli apply >"$SCEN/opposite.out" 2>&1 || status=$?
(( status != 0 )) || fail "an opposite NVIDIA branch package is refused"
assert_contains "$(cat "$SCEN/opposite.out")" "opposite NVIDIA branch" "the opposite-branch refusal explains the conflict"
[[ ! -e $SCEN/var/lib/omarchy/gpu-backend/state && ! -e $SCEN/etc/omarchy/gpu-backend ]] ||
  fail "opposite-branch refusal writes no state or marker"
assert_no_transaction "opposite-branch refusal runs no transaction"
pass "installed DKMS or opposite-branch driver packages fail closed before any change"

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=cachyos
sed -i 's/^cachyos-v4|linux-cachyos|7\.3\.9-1|/cachyos-v4|linux-cachyos|7.4.0-1|/' "$SCEN/pacman-candidates"
status=0
run_cli apply >"$SCEN/skew.out" 2>&1 || status=$?
(( status != 0 )) || fail "tier skew between kernel and module fails closed"
assert_contains "$(cat "$SCEN/skew.out")" "tier skew" "the tier-skew refusal explains the mismatch"
assert_rolled_back_clean "tier-skew rollback"
! grep -q 'omarchy-kernel set linux-cachyos' "$SCEN/boot.log" ||
  fail "tier-skew failure never switches the preferred kernel" "$(cat "$SCEN/boot.log")"
! grep -q 'FORBIDDEN-BOOT-CALL' "$SCEN/boot.log" ||
  fail "tier-skew rollback uses no direct boot shortcut" "$(cat "$SCEN/boot.log")"
pass "kernel/module tier skew fails closed and rolls back the bootstrap changes"

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=cachyos
sed -i 's/^omarchy|nvidia-utils|/cachyos-v4|nvidia-utils|/' "$SCEN/pacman-candidates"
status=0
run_cli apply >"$SCEN/owner.out" 2>&1 || status=$?
(( status != 0 )) || fail "CachyOS-owned shared userspace fails closed"
assert_contains "$(cat "$SCEN/owner.out")" "resolves from CachyOS repository" "the repo-owner refusal names the repository boundary"
assert_rolled_back_clean "repo-owner rollback"
pass "a shared-name userspace package resolving from CachyOS fails closed and rolls back"

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=cachyos
sed -i 's/nvidia-utils=620\.85\.02/nvidia-utils=620.99.99/' "$SCEN/pacman-candidates"
status=0
run_cli apply >"$SCEN/userspace.out" 2>&1 || status=$?
(( status != 0 )) || fail "module/userspace version mismatch fails closed"
assert_contains "$(cat "$SCEN/userspace.out")" "620.99.99" "the userspace refusal names the required version"
assert_contains "$(cat "$SCEN/userspace.out")" "620.85.02-2" "the userspace refusal names the available version"
assert_rolled_back_clean "userspace-mismatch rollback"
pass "module/userspace version mismatch fails closed and rolls back"

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=cachyos
sed -i 's/^nvidia-utils 620\.85\.02-2$/nvidia-utils 600.00.00/' "$SCEN/pacman-installed"
status=0
run_cli apply >"$SCEN/existing-driver.out" 2>&1 || status=$?
(( status != 0 )) || fail "an existing driver version mismatch fails closed"
assert_contains "$(cat "$SCEN/existing-driver.out")" "existing GPU driver nvidia-utils is 600.00.00" "the existing-driver refusal names both versions"
assert_rolled_back_clean "existing-driver rollback"
grep -q '^nvidia-utils 600.00.00$' "$SCEN/pacman-installed" || fail "rollback leaves the pre-existing driver untouched"
pass "an existing GPU driver version mismatch is never overwritten and rolls back"

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=cachyos
export STUB_FORBIDDEN_DEP=1
status=0
run_cli apply >"$SCEN/forbidden.out" 2>&1 || status=$?
unset STUB_FORBIDDEN_DEP
(( status != 0 )) || fail "a forbidden dependency in the transaction closure is aborted"
assert_contains "$(cat "$SCEN/forbidden.out")" "cachyos-hooks" "the closure failure names the forbidden package"
assert_rolled_back_clean "forbidden-dependency rollback"
! grep -Fq 'pacman -S --noconfirm' "$SCEN/pacman.log" ||
  fail "forbidden dependency never installs packages" "$(cat "$SCEN/pacman.log")"
pass "a forbidden CachyOS dependency aborts the plan and rolls back"

# ── mid-transaction and boot failures roll back automatically ────────────────

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=cachyos
export STUB_PKG_FAIL=1
status=0
run_cli apply >"$SCEN/pkg-fail.out" 2>&1 || status=$?
unset STUB_PKG_FAIL
(( status != 0 )) || fail "a failed package transaction triggers rollback"
assert_rolled_back_clean "package-transaction rollback"
cmp -s "$baseline_dir/pacman-installed" "$SCEN/pacman-installed" ||
  fail "package-transaction rollback leaves the installed package set unchanged" "$(cat "$SCEN/pacman-installed")"
! grep -q 'omarchy-kernel set linux-cachyos' "$SCEN/boot.log" ||
  fail "a failed package transaction never switches boot" "$(cat "$SCEN/boot.log")"
pass "a failed package transaction removes newly installed keyring/mirrorlist packages and restores config"

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=cachyos
export STUB_MISSING_MODULE_FILE=1
status=0
run_cli apply >"$SCEN/postverify.out" 2>&1 || status=$?
unset STUB_MISSING_MODULE_FILE
(( status != 0 )) || fail "a missing installed module file triggers rollback"
assert_contains "$(cat "$SCEN/postverify.out")" "missing nvidia-uvm module file" "post-install verification names the missing module"
assert_rolled_back_clean "post-verify rollback"
cmp -s "$baseline_dir/pacman-installed" "$SCEN/pacman-installed" ||
  fail "post-verify rollback removes all newly installed packages" "$(cat "$SCEN/pacman-installed")"
! grep -q 'omarchy-kernel set linux-cachyos' "$SCEN/boot.log" ||
  fail "post-verify failure never switches boot" "$(cat "$SCEN/boot.log")"
pass "post-install module verification failure removes added packages, key and config"

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=cachyos
export STUB_REBUILD_FAIL_1=1
status=0
run_cli apply >"$SCEN/rebuild-fail.out" 2>&1 || status=$?
unset STUB_REBUILD_FAIL_1
(( status != 0 )) || fail "a failed boot rebuild triggers rollback"
assert_contains "$(cat "$SCEN/rebuild-fail.out")" "omarchy-boot-rebuild failed" "the rebuild failure is reported"
assert_rolled_back_clean "rebuild-failure rollback"
assert_eq "$(grep -c '^omarchy-boot-rebuild' "$SCEN/boot.log")" 2 "rollback rebuilds boot after the failed apply rebuild"
! grep -q 'omarchy-kernel set linux-cachyos' "$SCEN/boot.log" ||
  fail "a failed rebuild never switches the preferred kernel" "$(cat "$SCEN/boot.log")"
pass "a failed boot rebuild rolls back and rebuilds the prior boot images without switching"

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=cachyos
export STUB_KERNEL_SET_FAIL=1
status=0
run_cli apply >"$SCEN/set-fail.out" 2>&1 || status=$?
unset STUB_KERNEL_SET_FAIL
(( status != 0 )) || fail "a failed preferred-kernel switch triggers rollback"
assert_contains "$(cat "$SCEN/set-fail.out")" "omarchy-kernel set linux-cachyos failed" "the switch failure is reported"
assert_rolled_back_clean "kernel-set rollback"
pass "a failed preferred-kernel switch rolls back the backend and leaves linux-omarchy preferred"

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=cachyos
export STUB_REBUILD_ALWAYS_FAIL=1
status=0
run_cli apply >"$SCEN/rebuild-persistent.out" 2>&1 || status=$?
unset STUB_REBUILD_ALWAYS_FAIL
(( status != 0 )) || fail "a persistent boot rebuild failure exits non-zero"
failed_backup=$(state_value backup_dir)
assert_contains "$(cat "$SCEN/rebuild-persistent.out")" "rollback boot rebuild failed" "persistent rollback failure is reported"
assert_contains "$(cat "$SCEN/rebuild-persistent.out")" "$failed_backup" "recovery instructions include the backup directory"
assert_contains "$(cat "$SCEN/rebuild-persistent.out")" "linux-omarchy" "recovery instructions name the fallback boot entry"
assert_eq "$(state_value status)" rollback-failed "state records rollback-failed"
assert_eq "$(<"$SCEN/preferred-kernel")" linux-omarchy "loader default is left on linux-omarchy"
assert_etc_unchanged "persistent rollback failure still restores config files"
[[ ! -e $SCEN/etc/omarchy/gpu-backend && ! -e $SCEN/etc/pacman.d/omarchy-cachyos-repos.conf ]] ||
  fail "persistent rollback failure still removes marker and repo file"
run_cli rollback >"$SCEN/rebuild-retry.out" 2>&1 ||
  fail "a later rollback completes once the boot rebuild works" "$(cat "$SCEN/rebuild-retry.out")"
assert_eq "$(state_value status)" rolled-back "retry rollback completes and records rolled-back"
pass "a persistent rollback boot failure keeps the backup and recovery instructions, and retry completes"

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=cachyos
mkdir -p "$SCEN/etc/snapper/configs"
printf '[root]\n' >"$SCEN/etc/snapper/configs/root"
export STUB_SNAPSHOT_FAIL=1
run_cli apply >"$SCEN/snapshot.out" 2>&1 || fail "apply succeeds when the optional snapshot fails" "$(cat "$SCEN/snapshot.out")"
unset STUB_SNAPSHOT_FAIL
assert_contains "$(cat "$SCEN/snapshot.out")" "snapshot creation failed" "the snapshot failure is warned"
snapshot_backup=$(state_value backup_dir)
[[ -f $snapshot_backup/manifest ]] ||
  fail "config backup still exists after snapshot failure" "$(cat "$SCEN/snapshot.out")"
assert_eq "$(state_value status)" applied "apply completes despite snapshot failure"
pass "a failed optional Snapshot records a warning but keeps the mandatory config backup"

# ── no-op hardware and Secure Boot refusal ───────────────────────────────────

for branch in amd intel none premaxwell unsupported; do
  setup_scenario "$branch" systemd-boot v4 stock
  TEST_BACKEND=cachyos
  run_cli apply >"$SCEN/noop.out" 2>&1 || fail "$branch is a no-op under cachyos" "$(cat "$SCEN/noop.out")"
  case $branch in
    amd | intel | none) expected="no supported NVIDIA display device" ;;
    premaxwell) expected="pre-Maxwell NVIDIA GPU" ;;
    unsupported) expected="unsupported NVIDIA device" ;;
  esac
  assert_contains "$(cat "$SCEN/noop.out")" "$expected" "$branch no-op explains itself"
  assert_etc_unchanged "$branch no-op leaves configuration unchanged"
  [[ ! -e $SCEN/etc/omarchy/gpu-backend && ! -e $SCEN/etc/pacman.d/omarchy-cachyos-repos.conf ]] ||
    fail "$branch no-op writes no marker or repo file"
  [[ ! -e $SCEN/var/lib/omarchy/gpu-backend/state && ! -e $SCEN/var/lib/omarchy/gpu-backend/backups ]] ||
    fail "$branch no-op writes no state or backup"
  [[ ! -s $SCEN/pacman.log && ! -s $SCEN/key.log && ! -s $SCEN/boot.log ]] ||
    fail "$branch no-op runs no package, key or boot command" "$(cat "$SCEN/pacman.log" "$SCEN/key.log" "$SCEN/boot.log")"
  [[ ! -s $SCEN/curl.log ]] || fail "$branch no-op does not access the network" "$(cat "$SCEN/curl.log")"
done
pass "AMD-only, Intel-only, no-GPU, pre-Maxwell and unsupported devices are no-ops under cachyos"

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=cachyos
export TEST_N1X=1
run_cli apply >"$SCEN/n1x.out" 2>&1 || fail "N1x is a no-op under cachyos"
unset TEST_N1X
assert_contains "$(cat "$SCEN/n1x.out")" "no supported NVIDIA display device" "N1x no-op explains itself"
assert_etc_unchanged "N1x no-op leaves configuration unchanged"
[[ ! -e $SCEN/var/lib/omarchy/gpu-backend/state && ! -e $SCEN/etc/omarchy/gpu-backend ]] ||
  fail "N1x no-op writes no state or marker"
pass "N1x is left to its platform path and is a no-op under the CachyOS switch"

setup_scenario mixed systemd-boot v4 stock
TEST_BACKEND=cachyos
status=0
run_cli apply >"$SCEN/mixed.out" 2>&1 || status=$?
(( status != 0 )) || fail "mixed NVIDIA generations fail closed"
assert_contains "$(cat "$SCEN/mixed.out")" "mixed/incompatible NVIDIA generations" "mixed failure explains itself"
assert_contains "$(cat "$SCEN/mixed.out")" "0x2504" "mixed failure lists the first device ID"
assert_contains "$(cat "$SCEN/mixed.out")" "0x1c82" "mixed failure lists the second device ID"
assert_etc_unchanged "mixed failure changes nothing"
[[ ! -e $SCEN/etc/omarchy/gpu-backend && ! -e $SCEN/var/lib/omarchy/gpu-backend/state ]] ||
  fail "mixed failure writes no marker or state"
[[ ! -s $SCEN/pacman.log && ! -s $SCEN/key.log && ! -s $SCEN/boot.log ]] ||
  fail "mixed failure runs no package, key or boot command"
pass "mixed Open and 580xx NVIDIA generations fail closed with device IDs and no changes"

setup_scenario open systemd-boot v4 stock
printf 'phase=active\npreferred=linux-omarchy\nsecure_boot=enabled\n' >"$SCEN/var/lib/omarchy/boot/state"
TEST_BACKEND=cachyos
status=0
run_cli apply >"$SCEN/sb-state.out" 2>&1 || status=$?
(( status != 0 )) || fail "Secure Boot from Omarchy state refuses cachyos"
assert_contains "$(cat "$SCEN/sb-state.out")" "Secure Boot is enabled" "Secure Boot refusal explains the signing limitation"
assert_etc_unchanged "Secure Boot refusal changes nothing"
[[ ! -e $SCEN/etc/omarchy/gpu-backend && ! -e $SCEN/var/lib/omarchy/gpu-backend/state && ! -e $SCEN/var/lib/omarchy/gpu-backend/backups ]] ||
  fail "Secure Boot refusal writes no marker, state or backup"
assert_no_transaction "Secure Boot refusal runs no transaction"
[[ ! -s $SCEN/key.log && ! -s $SCEN/curl.log ]] || fail "Secure Boot refusal touches no key or network"

setup_scenario open systemd-boot v4 stock
printf '\006\000\000\000\001' >"$SCEN/efivars/SecureBoot-8be4df61-93ca-11d2-aa0d-00e098032b8c"
TEST_BACKEND=cachyos
status=0
run_cli apply >"$SCEN/sb-efivar.out" 2>&1 || status=$?
(( status != 0 )) || fail "Secure Boot from the firmware efivar refuses cachyos"
assert_contains "$(cat "$SCEN/sb-efivar.out")" "Secure Boot is enabled" "efivar Secure Boot refusal explains itself"
assert_etc_unchanged "efivar Secure Boot refusal changes nothing"
[[ ! -e $SCEN/etc/omarchy/gpu-backend && ! -e $SCEN/var/lib/omarchy/gpu-backend/state ]] ||
  fail "efivar Secure Boot refusal writes no marker or state"

setup_scenario open systemd-boot v4 stock
printf 'phase=active\npreferred=linux-omarchy\nsecure_boot=enabled\n' >"$SCEN/var/lib/omarchy/boot/state"
TEST_BACKEND=""
run_cli apply >"$SCEN/sb-arch.out" 2>&1 || fail "arch backend is unaffected by Secure Boot"
assert_contains "$(cat "$SCEN/sb-arch.out")" "not selected" "arch backend apply reports a no-op"
assert_etc_unchanged "arch backend apply under Secure Boot changes nothing"
pass "Secure Boot refuses cachyos from state and efivar, while arch remains unaffected"

# ── CLI switch and read-only status ──────────────────────────────────────────

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=""
run_cli status >"$SCEN/status.out" 2>&1 || fail "status runs read-only" "$(cat "$SCEN/status.out")"
assert_contains "$(cat "$SCEN/status.out")" "backend: arch" "status reports the resolved backend"
assert_contains "$(cat "$SCEN/status.out")" "branch: open" "status reports the GPU branch"
assert_contains "$(cat "$SCEN/status.out")" "tier: v4" "status reports the CPU tier"
assert_contains "$(cat "$SCEN/status.out")" "secure_boot: disabled" "status reports Secure Boot compatibility"
assert_contains "$(cat "$SCEN/status.out")" "state: none" "status reports no backend state"
assert_contains "$(cat "$SCEN/status.out")" "repo_file: absent" "status reports repository state"
assert_etc_unchanged "status changes nothing"
[[ ! -e $SCEN/etc/omarchy/gpu-backend && ! -e $SCEN/var/lib/omarchy/gpu-backend/state ]] ||
  fail "status writes no marker or state"

run_cli set cachyos >"$SCEN/set.out" 2>&1 || fail "set cachyos persists the switch" "$(cat "$SCEN/set.out")"
assert_eq "$(<"$SCEN/etc/omarchy/gpu-backend")" cachyos "set writes the marker without applying"
[[ ! -e $SCEN/var/lib/omarchy/gpu-backend/state && ! -e $SCEN/etc/pacman.d/omarchy-cachyos-repos.conf ]] ||
  fail "set does not apply packages or repos"
run_cli status >"$SCEN/status-marker.out" 2>&1 || fail "status reads the persisted marker"
assert_contains "$(cat "$SCEN/status-marker.out")" "backend: cachyos" "status reads the marker backend"

status=0
run_cli set bogus >"$SCEN/set-bad.out" 2>&1 || status=$?
(( status == 2 )) || fail "set rejects an invalid backend with status 2"
assert_eq "$(<"$SCEN/etc/omarchy/gpu-backend")" cachyos "an invalid set changes nothing"

TEST_BACKEND=""
run_cli apply >"$SCEN/marker-apply.out" 2>&1 ||
  fail "apply honours the persisted cachyos marker with no environment override" "$(cat "$SCEN/marker-apply.out")"
assert_eq "$(state_value status)" applied "marker-driven apply installs and activates the backend"
run_cli status >"$SCEN/status-applied.out" 2>&1 || fail "status works after apply"
assert_contains "$(cat "$SCEN/status-applied.out")" "state: applied" "status reports applied state"
assert_contains "$(cat "$SCEN/status-applied.out")" "repo_include: present" "status reports the managed include"
assert_contains "$(cat "$SCEN/status-applied.out")" "preferred_kernel: linux-cachyos" "status reports the preferred kernel"
pass "the CLI set, status and marker-driven apply paths behave as documented"

setup_scenario 580xx systemd-boot v4 stock
TEST_BACKEND=""
run_cli status >"$SCEN/status-580.out" 2>&1 || fail "status works on a stock 580xx machine" "$(cat "$SCEN/status-580.out")"
assert_contains "$(cat "$SCEN/status-580.out")" "installed_cachyos_packages: none" \
  "stock nvidia-580xx-utils is not reported as a CachyOS package"
pass "status does not misreport stock nvidia-580xx-utils as a CachyOS package"

# ── stock nvidia.sh parity and fresh-install fallback ────────────────────────

assert_no_cachyos_artifacts() {
  local description=$1
  [[ ! -e $SCEN/etc/omarchy/gpu-backend && ! -e $SCEN/etc/pacman.d/omarchy-cachyos-repos.conf ]] ||
    fail "$description (CachyOS config written)"
  [[ ! -e $SCEN/var/lib/omarchy/gpu-backend/state && ! -e $SCEN/var/lib/omarchy/gpu-backend/backups ]] ||
    fail "$description (CachyOS state written)"
  [[ ! -s $SCEN/key.log && ! -s $SCEN/curl.log ]] || fail "$description (CachyOS key or network touched)"
  [[ ! -s $SCEN/boot.log && ! -s $SCEN/state.log ]] || fail "$description (CachyOS boot/state command ran)"
}

setup_scenario open systemd-boot v4 stock
setup_nvidia_copy
export STUB_CAPTURE_PKG_ADD=1
TEST_BACKEND=""
run_nvidia_copy >"$SCEN/stock-open.out" 2>&1 || fail "stock Turing+ nvidia.sh succeeds" "$(cat "$SCEN/stock-open.out")"
grep -Fxq 'OMARCHY_PKG_DEFER=1 args=linux-omarchy-nvidia-open nvidia-utils libva-nvidia-driver nvidia-container-toolkit' "$SCEN/pkg-add.log" ||
  fail "stock Turing+ installs the v4.6.2 package list" "$(cat "$SCEN/pkg-add.log")"
[[ $(<"$SCEN/etc/modprobe.d/nvidia.conf") == "options nvidia_drm modeset=1" ]] ||
  fail "stock Turing+ writes the stock modprobe drop-in"
[[ $(<"$SCEN/etc/mkinitcpio.conf.d/nvidia.conf") == "MODULES+=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)" ]] ||
  fail "stock Turing+ writes the stock mkinitcpio drop-in"
assert_no_cachyos_artifacts "stock Turing+ install"
cp "$SCEN/pkg-add.log" "$SCEN/pkg-add.unset"
cp "$SCEN/etc/modprobe.d/nvidia.conf" "$SCEN/modprobe.unset"
cp "$SCEN/etc/mkinitcpio.conf.d/nvidia.conf" "$SCEN/mkinitcpio.unset"
rm -f "$SCEN/etc/modprobe.d/nvidia.conf" "$SCEN/etc/mkinitcpio.conf.d/nvidia.conf"
: >"$SCEN/pkg-add.log"
TEST_BACKEND=arch
run_nvidia_copy >"$SCEN/stock-open-arch.out" 2>&1 || fail "stock Turing+ nvidia.sh succeeds for arch" "$(cat "$SCEN/stock-open-arch.out")"
cmp -s "$SCEN/pkg-add.unset" "$SCEN/pkg-add.log" || fail "unset and arch queue identical stock packages" "$(cat "$SCEN/pkg-add.log")"
cmp -s "$SCEN/modprobe.unset" "$SCEN/etc/modprobe.d/nvidia.conf" || fail "unset and arch write identical modprobe config"
cmp -s "$SCEN/mkinitcpio.unset" "$SCEN/etc/mkinitcpio.conf.d/nvidia.conf" || fail "unset and arch write identical mkinitcpio config"
assert_no_cachyos_artifacts "stock arch Turing+ install"
unset STUB_CAPTURE_PKG_ADD
pass "stock Turing+ install is unchanged and unset/arch are equivalent"

for backend in "" arch; do
  setup_scenario 580xx systemd-boot v4 fresh
  setup_nvidia_copy
  export STUB_CAPTURE_PKG_ADD=1
  TEST_BACKEND=$backend
  run_nvidia_copy >"$SCEN/stock-legacy.out" 2>&1 || fail "stock Maxwell/Pascal/Volta nvidia.sh succeeds" "$(cat "$SCEN/stock-legacy.out")"
  grep -Fxq 'OMARCHY_PKG_DEFER=1 args=linux-omarchy-nvidia-580xx nvidia-580xx-utils nvidia-container-toolkit' "$SCEN/pkg-add.log" ||
    fail "stock legacy installs the v4.6.2 580xx package list" "$(cat "$SCEN/pkg-add.log")"
  [[ $(<"$SCEN/etc/modprobe.d/nvidia.conf") == "options nvidia_drm modeset=1" ]] ||
    fail "stock legacy writes the stock modprobe drop-in"
  [[ $(<"$SCEN/etc/mkinitcpio.conf.d/nvidia.conf") == "MODULES+=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)" ]] ||
    fail "stock legacy writes the stock mkinitcpio drop-in"
  assert_no_cachyos_artifacts "stock legacy install ($backend)"
  unset STUB_CAPTURE_PKG_ADD
done
pass "stock Maxwell/Pascal/Volta install is unchanged for unset and arch"

setup_scenario premaxwell systemd-boot v4 fresh
setup_nvidia_copy
export STUB_CAPTURE_PKG_ADD=1
TEST_BACKEND=""
run_nvidia_copy >"$SCEN/stock-pre.out" 2>&1 || fail "stock pre-Maxwell exits cleanly"
assert_contains "$(cat "$SCEN/stock-pre.out")" "No compatible driver for your NVIDIA GPU" "stock pre-Maxwell keeps its message"
[[ ! -s $SCEN/pkg-add.log ]] || fail "stock pre-Maxwell installs nothing" "$(cat "$SCEN/pkg-add.log")"
[[ ! -e $SCEN/etc/modprobe.d/nvidia.conf && ! -e $SCEN/etc/mkinitcpio.conf.d/nvidia.conf ]] ||
  fail "stock pre-Maxwell writes no config"
assert_no_cachyos_artifacts "stock pre-Maxwell"
pass "stock pre-Maxwell behavior keeps its message, exit 0 and zero package/config writes"

for branch in amd intel; do
  setup_scenario "$branch" systemd-boot v4 fresh
  setup_nvidia_copy
  export STUB_CAPTURE_PKG_ADD=1
  TEST_BACKEND=""
  run_nvidia_copy >"$SCEN/stock-$branch.out" 2>&1 || fail "stock $branch nvidia.sh is a no-op"
  [[ ! -s $SCEN/pkg-add.log ]] || fail "stock $branch installs no NVIDIA packages"
  [[ ! -e $SCEN/etc/modprobe.d/nvidia.conf && ! -e $SCEN/etc/mkinitcpio.conf.d/nvidia.conf ]] ||
    fail "stock $branch writes no NVIDIA config"
  assert_no_cachyos_artifacts "stock $branch"
  unset STUB_CAPTURE_PKG_ADD
done
setup_scenario hybrid systemd-boot v4 fresh
setup_nvidia_copy
export STUB_CAPTURE_PKG_ADD=1
TEST_BACKEND=""
run_nvidia_copy >"$SCEN/stock-hybrid.out" 2>&1 || fail "stock hybrid nvidia.sh succeeds"
grep -Fxq 'OMARCHY_PKG_DEFER=1 args=linux-omarchy-nvidia-open nvidia-utils libva-nvidia-driver nvidia-container-toolkit' "$SCEN/pkg-add.log" ||
  fail "stock hybrid uses the same stock open package list" "$(cat "$SCEN/pkg-add.log")"
! grep -Eq 'chwd|drm-awaiter|nvidia-prime|switcheroo' "$SCEN/pkg-add.log" ||
  fail "stock hybrid adds no accelerator package"
assert_no_cachyos_artifacts "stock hybrid"
unset STUB_CAPTURE_PKG_ADD
pass "stock AMD-only, Intel-only and hybrid paths are unchanged"

setup_scenario open systemd-boot v4 fresh
setup_nvidia_copy
export STUB_CAPTURE_PKG_ADD=1
TEST_BACKEND=""
export TEST_N1X=1
run_nvidia_copy >"$SCEN/stock-n1x.out" 2>&1 || fail "stock N1x nvidia.sh exits cleanly"
unset TEST_N1X
assert_contains "$(cat "$SCEN/stock-n1x.out")" "NVIDIA N1x platform detected" "stock N1x keeps its platform message"
[[ ! -s $SCEN/pkg-add.log && ! -e $SCEN/etc/modprobe.d/nvidia.conf ]] ||
  fail "stock N1x installs and writes nothing"
assert_no_cachyos_artifacts "stock N1x"

setup_scenario open systemd-boot v4 fresh
setup_nvidia_copy
export STUB_CAPTURE_PKG_ADD=1
TEST_BACKEND=cachyos
export TEST_N1X=1
run_nvidia_copy >"$SCEN/cachyos-n1x.out" 2>&1 || fail "cachyos N1x nvidia.sh exits cleanly"
unset TEST_N1X
assert_contains "$(cat "$SCEN/cachyos-n1x.out")" "NVIDIA N1x platform detected" "N1x branch wins over the cachyos switch"
[[ ! -s $SCEN/pkg-add.log && ! -e $SCEN/etc/modprobe.d/nvidia.conf ]] ||
  fail "cachyos N1x installs and writes nothing"
assert_no_cachyos_artifacts "cachyos N1x"
pass "N1x remains owned by hardware/n1x.sh under both arch and cachyos"

setup_scenario open systemd-boot v4 fresh
setup_nvidia_copy
printf 'phase=active\npreferred=linux-omarchy\nsecure_boot=enabled\n' >"$SCEN/var/lib/omarchy/boot/state"
export STUB_CAPTURE_PKG_ADD=1
TEST_BACKEND=cachyos
run_nvidia_copy OMARCHY_FIRST_INSTALL=1 >"$SCEN/fresh-fallback.out" 2>&1 ||
  fail "fresh-install Secure Boot fallback runs the stock driver" "$(cat "$SCEN/fresh-fallback.out")"
grep -Fxq 'OMARCHY_PKG_DEFER=1 args=linux-omarchy-nvidia-open nvidia-utils libva-nvidia-driver nvidia-container-toolkit' "$SCEN/pkg-add.log" ||
  fail "fresh-install fallback queues the stock open packages" "$(cat "$SCEN/pkg-add.log")"
[[ $(cat "$SCEN/fresh-fallback.out") == *"falling back to the stock Omarchy NVIDIA setup"* ]] ||
  fail "fresh-install fallback warns clearly" "out=$(cat "$SCEN/fresh-fallback.out")
pkg=$(cat "$SCEN/pkg-add.log")
script=$(grep -n 'falling back' "$SCEN/install/hardware/nvidia.sh" || true)"
[[ -e $SCEN/etc/modprobe.d/nvidia.conf && -e $SCEN/etc/mkinitcpio.conf.d/nvidia.conf ]] ||
  fail "fresh-install fallback writes the stock driver config"
assert_no_cachyos_artifacts "fresh-install Secure Boot fallback"
pass "fresh-install Secure Boot refusal falls back to the stock arch driver with a warning"

setup_scenario open systemd-boot v4 fresh
setup_nvidia_copy
printf 'phase=active\npreferred=linux-omarchy\nsecure_boot=enabled\n' >"$SCEN/var/lib/omarchy/boot/state"
export STUB_CAPTURE_PKG_ADD=1
TEST_BACKEND=cachyos
status=0
run_nvidia_copy >"$SCEN/live-sb.out" 2>&1 || status=$?
(( status != 0 )) || fail "live Secure Boot refusal exits non-zero"
[[ ! -s $SCEN/pkg-add.log ]] || fail "live Secure Boot refusal installs nothing" "$(cat "$SCEN/pkg-add.log")"
[[ ! -e $SCEN/etc/modprobe.d/nvidia.conf && ! -e $SCEN/etc/mkinitcpio.conf.d/nvidia.conf ]] ||
  fail "live Secure Boot refusal writes no config"
assert_no_cachyos_artifacts "live Secure Boot refusal"
pass "live Secure Boot refusal does not silently fall back to stock"

setup_scenario open systemd-boot v4 fresh
setup_nvidia_copy
TEST_BACKEND=cachyos
run_nvidia_copy OMARCHY_FIRST_INSTALL=1 >"$SCEN/fresh-cachyos.out" 2>&1 ||
  fail "fresh-install cachyos dispatch applies the backend" "$(cat "$SCEN/fresh-cachyos.out")"
[[ -f $SCEN/etc/omarchy/gpu-backend ]] || fail "fresh-install cachyos dispatch persists the marker"
assert_eq "$(state_value status)" applied-deferred "fresh-install cachyos dispatch defers boot activation"
grep -q '^linux-cachyos 7.3.9-1$' "$SCEN/pacman-installed" || fail "fresh-install cachyos dispatch installs the CachyOS kernel"
[[ ! -s $SCEN/boot.log ]] || fail "fresh-install cachyos dispatch calls no boot pipeline"
pass "fresh-install cachyos dispatch installs/configures and leaves the final boot build to the installer"

# ── remaining failure steps, CachyOS pacman, hybrid and arch idempotence ─────

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=cachyos
export STUB_SYNC_FAIL_AT=1
status=0
run_cli apply >"$SCEN/sync-fail.out" 2>&1 || status=$?
unset STUB_SYNC_FAIL_AT
(( status != 0 )) || fail "a failed bootstrap repo sync triggers rollback"
assert_contains "$(cat "$SCEN/sync-fail.out")" "pacman -Sy failed" "the repo sync failure is reported"
assert_rolled_back_clean "repo-sync rollback"
pass "a failed repository sync restores config, removes the key and records rolled-back"

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=cachyos
export STUB_FAIL_NVIDIA_CONF_MV=1
status=0
run_cli apply >"$SCEN/config-fail.out" 2>&1 || status=$?
unset STUB_FAIL_NVIDIA_CONF_MV
(( status != 0 )) || fail "a failed driver config write triggers rollback"
assert_contains "$(cat "$SCEN/config-fail.out")" "writing the NVIDIA modprobe/mkinitcpio drop-ins failed" "the config write failure is reported"
assert_rolled_back_clean "config-write rollback"
! grep -q 'omarchy-kernel set linux-cachyos' "$SCEN/boot.log" ||
  fail "a config write failure never switches the preferred kernel" "$(cat "$SCEN/boot.log")"
pass "a failed driver config write rolls back packages, key and configuration"

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=cachyos
sed -i 's/^core|pacman|/cachyos-v4|pacman|/' "$SCEN/pacman-candidates"
status=0
run_cli apply >"$SCEN/pacman-owner.out" 2>&1 || status=$?
(( status != 0 )) || fail "CachyOS pacman is never selected"
assert_contains "$(cat "$SCEN/pacman-owner.out")" "pacman resolves from CachyOS repository" "the pacman-owner refusal names the repo"
assert_rolled_back_clean "pacman-owner rollback"
pass "a CachyOS-owned pacman candidate aborts the transaction and rolls back"

setup_scenario hybrid systemd-boot v4 stock
TEST_BACKEND=cachyos
run_cli status >"$SCEN/status-hybrid.out" 2>&1 || fail "status works on a hybrid fixture"
assert_contains "$(cat "$SCEN/status-hybrid.out")" "hybrid: yes" "status records hybrid detection"
assert_contains "$(cat "$SCEN/status-hybrid.out")" "nvidia_display: yes" "status records display attribution"
run_cli apply >"$SCEN/hybrid-apply.out" 2>&1 || fail "hybrid cachyos apply succeeds" "$(cat "$SCEN/hybrid-apply.out")"
assert_eq "$(state_value branch)" open "hybrid Intel+NVIDIA uses the same open branch"
assert_contains "$(cat "$SCEN/pacman-installed")" "linux-cachyos-nvidia-open 7.3.9-1" "hybrid installs the matching open module"
! grep -Eq 'chwd|drm-awaiter|nvidia-prime|switcheroo-control' "$SCEN/pacman.log" ||
  fail "hybrid install requests no accelerator or CachyOS ordering package" "$(cat "$SCEN/pacman.log")"
# shellcheck disable=SC2016 # the literal hook configuration is compared as text
[[ $(<"$SCEN/etc/mkinitcpio.conf.d/omarchy_hooks.conf") == 'HOOKS=("${HOOKS[@]/kms/omarchy-kms}")' ]] ||
  fail "hybrid install leaves the Omarchy KMS hook replacement untouched"
[[ ! -e $SCEN/etc/mkinitcpio.conf.d/10-chwd-kms.conf ]] || fail "hybrid install never writes 10-chwd-kms.conf"
pass "hybrid iGPU+NVIDIA applies the same plan without accelerator packages or hook changes"

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=""
run_cli apply >"$SCEN/arch-1.out" 2>&1 || fail "arch apply is a no-op"
run_cli apply >"$SCEN/arch-2.out" 2>&1 || fail "arch apply is idempotent"
assert_contains "$(cat "$SCEN/arch-1.out")" "not selected" "arch apply reports nothing to apply"
assert_contains "$(cat "$SCEN/arch-2.out")" "not selected" "arch apply stays a no-op twice"
assert_etc_unchanged "arch apply twice changes nothing"
[[ ! -e $SCEN/etc/omarchy/gpu-backend && ! -e $SCEN/var/lib/omarchy/gpu-backend/state && ! -e $SCEN/var/lib/omarchy/gpu-backend/backups ]] ||
  fail "arch apply twice writes no marker, state or backup"
pass "arch apply twice is a side-effect-free no-op"

# ── kernel coverage and post-install module ownership ────────────────────────

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=cachyos
mkdir -p "$SCEN/lib/modules/6.12.9-arch1-1"
printf 'linux-lts\n' >"$SCEN/lib/modules/6.12.9-arch1-1/pkgbase"
: >"$SCEN/lib/modules/6.12.9-arch1-1/modules.builtin"
status=0
run_cli apply >"$SCEN/kernel-coverage.out" 2>&1 || status=$?
(( status != 0 )) || fail "an unsupported installed kernel fails closed"
assert_contains "$(cat "$SCEN/kernel-coverage.out")" "has no prebuilt NVIDIA module plan" "the kernel-coverage refusal names the kernel"
assert_etc_unchanged "kernel-coverage refusal changes nothing"
[[ ! -e $SCEN/etc/omarchy/gpu-backend && ! -e $SCEN/var/lib/omarchy/gpu-backend/state ]] ||
  fail "kernel-coverage refusal writes no marker or state"
assert_no_transaction "kernel-coverage refusal runs no transaction"
pass "an installed kernel without a prebuilt NVIDIA module plan fails closed before mutation"

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=cachyos
mkdir -p "$SCEN/lib/modules/6.12.9-arch1-1"
printf 'linux-lts\n' >"$SCEN/lib/modules/6.12.9-arch1-1/pkgbase"
run_cli apply >"$SCEN/kernel-headers-only.out" 2>&1 ||
  fail "a headers-only module directory without modules.builtin is ignored" "$(cat "$SCEN/kernel-headers-only.out")"
assert_eq "$(state_value status)" applied "a headers-only pkgbase directory does not block apply"
pass "kernel discovery ignores headers-only pkgbase directories that own no modules.builtin"

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=cachyos
export STUB_BAD_OWNER=1
status=0
run_cli apply >"$SCEN/bad-owner.out" 2>&1 || status=$?
unset STUB_BAD_OWNER
(( status != 0 )) || fail "a module file with the wrong owner triggers rollback"
assert_contains "$(cat "$SCEN/bad-owner.out")" "is not owned by linux-cachyos-nvidia-open" "wrong module ownership is reported"
assert_rolled_back_clean "module-ownership rollback"
pass "post-install verification rejects a module file not owned by the CachyOS module package"

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=cachyos
export STUB_DKMS_SHADOW=1
status=0
run_cli apply >"$SCEN/dkms-shadow.out" 2>&1 || status=$?
unset STUB_DKMS_SHADOW
(( status != 0 )) || fail "a DKMS shadow module triggers rollback"
assert_contains "$(cat "$SCEN/dkms-shadow.out")" "DKMS NVIDIA modules shadow" "DKMS shadowing is reported"
assert_rolled_back_clean "DKMS-shadow rollback"
pass "post-install verification rejects DKMS modules shadowing the CachyOS prebuilt modules"

setup_scenario open systemd-boot v4 stock
TEST_BACKEND=cachyos
export STUB_BAD_MODINFO=1
status=0
run_cli apply >"$SCEN/bad-modinfo.out" 2>&1 || status=$?
unset STUB_BAD_MODINFO
(( status != 0 )) || fail "a wrong modinfo path triggers rollback"
assert_contains "$(cat "$SCEN/bad-modinfo.out")" "does not resolve into" "the modinfo resolution failure is reported"
assert_rolled_back_clean "modinfo rollback"
pass "post-install verification requires modinfo to resolve each module into extramodules"

echo "nvidia-backend tests passed"
