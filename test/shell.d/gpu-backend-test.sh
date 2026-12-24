#!/bin/bash

set -euo pipefail

# shellcheck disable=SC1091 # resolved relative to the test file at runtime
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

# shellcheck disable=SC1091 # resolved through ROOT at runtime
source "$ROOT/install/helpers/gpu-backend.sh"

stub_bin="$work/bin"
mkdir -p "$stub_bin" "$work/etc"
cp /dev/null "$work/lspci-called"
REAL_STAT=$(command -v stat)

# The helper asks Omarchy's stock detectors for platform and NVIDIA presence;
# these stubs make only the environment-dependent parts controllable.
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
[[ ${TEST_N1X:-0} == "1" ]]
SH
cat >"$stub_bin/lspci" <<'SH'
#!/bin/bash
echo "lspci $*" >>"$TEST_LSPCI_LOG"
exit 99
SH
cat >"$stub_bin/mokutil" <<'SH'
#!/bin/bash
printf '%s\n' "${TEST_MOKUTIL:-SecureBoot disabled}"
SH
cat >"$stub_bin/stat" <<SH
#!/bin/bash
if [[ \${1:-} == "-c" && \${2:-} == "%u" && -n \${TEST_STAT_UID:-} ]]; then
  printf '%s\n' "\$TEST_STAT_UID"
  exit 0
fi
exec "$REAL_STAT" "\$@"
SH
chmod +x "$stub_bin/uname" "$stub_bin/omarchy-hw-aarch64-n1x" "$stub_bin/lspci" "$stub_bin/mokutil" "$stub_bin/stat"

export PATH="$stub_bin:$ROOT/bin:$PATH"
export TEST_LSPCI_LOG="$work/lspci-called"
export OMARCHY_GPU_ETC_DIR="$work/etc"
export OMARCHY_GPU_VAR_DIR="$work/var"
export OMARCHY_GPU_BOOT_STATE_PATH="$work/boot-state"
export OMARCHY_GPU_EFIVAR_DIR="$work/efivars"
unset OMARCHY_GPU_BACKEND OMARCHY_CPUINFO_PATH OMARCHY_PCI_DEVICES_PATH

assert_eq() {
  local actual=$1 expected=$2 description=$3
  [[ $actual == "$expected" ]] || fail "$description" "expected: $expected
actual:   $actual"
}

assert_fails() {
  local description=$1
  shift
  if "$@" >"$work/out" 2>&1; then
    fail "$description" "$(cat "$work/out")"
  fi
}

new_pci_dir() {
  local dir
  dir=$(mktemp -d "$work/pci.XXXXXX")
  printf '%s\n' "$dir"
}

add_pci_device() {
  local dir=$1 name=$2 vendor=$3 class=$4 device=$5 boot_vga=${6:-}
  mkdir -p "$dir/$name"
  printf '%s\n' "$vendor" >"$dir/$name/vendor"
  printf '%s\n' "$class" >"$dir/$name/class"
  printf '%s\n' "$device" >"$dir/$name/device"
  [[ -z $boot_vga ]] || printf '%s\n' "$boot_vga" >"$dir/$name/boot_vga"
}

write_cpuinfo() {
  local file=$1 vendor=$2 family=$3 model=$4 flags=$5 extra=${6:-}
  {
    printf 'processor\t: 0\n'
    printf 'vendor_id\t: %s\n' "$vendor"
    printf 'cpu family\t: %s\n' "$family"
    printf 'model\t\t: %s\n' "$model"
    printf 'model name\t: Test CPU\n'
    printf 'flags\t\t: %s\n' "$flags"
    [[ -z $extra ]] || printf '%s\n' "$extra"
    printf '\nprocessor\t: 1\n'
    printf 'flags\t\t: %s\n' "$flags"
  } >"$file"
}

# ── backend resolution ───────────────────────────────────────────────────────

assert_eq "$(omarchy_gpu_backend_resolve)" arch "unset switch and absent marker resolve to arch"
mkdir -p "$work/etc/omarchy"
printf 'cachyos\n' >"$work/etc/omarchy/gpu-backend"
assert_eq "$(omarchy_gpu_backend_resolve)" cachyos "the marker selects cachyos"
printf '# comment\n\n  cachyos  \narch\n' >"$work/etc/omarchy/gpu-backend"
assert_eq "$(omarchy_gpu_backend_resolve)" cachyos "marker skips comments and takes the first value"
assert_eq "$(OMARCHY_GPU_BACKEND=arch omarchy_gpu_backend_resolve)" arch "the environment overrides the marker"
printf 'arch\n' >"$work/etc/omarchy/gpu-backend"
assert_eq "$(OMARCHY_GPU_BACKEND=cachyos omarchy_gpu_backend_resolve)" cachyos "the environment selects cachyos over the marker"
pass "backend resolution follows environment, marker, then arch"

rm -f "$work/etc/omarchy/gpu-backend"
# shellcheck disable=SC2016 # the literal is the point: the marker must not be sourced
printf '$(touch %s/pwned)\n' "$work" >"$work/etc/omarchy/gpu-backend"
assert_fails "an invalid marker value is rejected" omarchy_gpu_backend_resolve
[[ ! -e $work/pwned ]] || fail "the marker is never sourced"
if (OMARCHY_GPU_BACKEND=CachyOS omarchy_gpu_backend_resolve) >"$work/out" 2>&1; then
  fail "an invalid environment value is rejected"
fi
grep -q 'allowed: arch, cachyos' "$work/out" || fail "invalid values name the allowed values" "$(cat "$work/out")"
printf 'cachyos\n' >"$work/etc/omarchy/real-marker"
ln -sf "$work/etc/omarchy/real-marker" "$work/etc/omarchy/gpu-backend"
assert_eq "$(omarchy_gpu_backend_resolve)" arch "a symlinked marker is not followed"
rm -f "$work/etc/omarchy/gpu-backend" "$work/etc/omarchy/real-marker"
pass "invalid switch values fail closed without sourcing the marker"

# ── GPU branch detection ─────────────────────────────────────────────────────

pci=$(new_pci_dir)
add_pci_device "$pci" 0000:03:00.0 0x1002 0x030000 0x73ff
assert_eq "$(OMARCHY_PCI_DEVICES_PATH=$pci omarchy_gpu_branch)" none "AMD-only is none"
pci=$(new_pci_dir)
add_pci_device "$pci" 0000:00:02.0 0x8086 0x030000 0x46a6
assert_eq "$(OMARCHY_PCI_DEVICES_PATH=$pci omarchy_gpu_branch)" none "Intel-only is none"
pci=$(new_pci_dir)
add_pci_device "$pci" 0000:01:00.1 0x10de 0x040300 0x2291
assert_eq "$(OMARCHY_PCI_DEVICES_PATH=$pci omarchy_gpu_branch)" none "NVIDIA audio only is none"
pci=$(new_pci_dir)
mkdir -p "$pci/0000:01:00.0"
printf 'not-a-vendor\n' >"$pci/0000:01:00.0/vendor"
printf '0x030000\n' >"$pci/0000:01:00.0/class"
printf '0x2504\n' >"$pci/0000:01:00.0/device"
assert_eq "$(OMARCHY_PCI_DEVICES_PATH=$pci omarchy_gpu_branch)" none "unreadable/invalid sysfs values are ignored"
pass "AMD-only, Intel-only, non-display and invalid sysfs fixtures are no-ops"

for id in 0x1e00 0x2504 0x2684 0x2b85; do
  pci=$(new_pci_dir)
  add_pci_device "$pci" 0000:01:00.0 0x10de 0x030000 "$id" 1
  assert_eq "$(OMARCHY_PCI_DEVICES_PATH=$pci omarchy_gpu_branch)" open "Turing+ device $id is open"
done
for id in 0x1340 0x1b00 0x1c82 0x1d81 0x1df6; do
  pci=$(new_pci_dir)
  add_pci_device "$pci" 0000:01:00.0 0x10de 0x030000 "$id" 1
  assert_eq "$(OMARCHY_PCI_DEVICES_PATH=$pci omarchy_gpu_branch)" 580xx "Maxwell/Pascal/Volta device $id is 580xx"
done
pci=$(new_pci_dir)
add_pci_device "$pci" 0000:01:00.0 0x10de 0x030000 0x0fea
assert_eq "$(OMARCHY_PCI_DEVICES_PATH=$pci omarchy_gpu_branch)" premaxwell "Kepler is pre-Maxwell"
pci=$(new_pci_dir)
add_pci_device "$pci" 0000:01:00.0 0x10de 0x030000 0x1342
assert_eq "$(OMARCHY_PCI_DEVICES_PATH=$pci omarchy_gpu_branch)" unsupported "an unknown in-range NVIDIA ID is not positively placed"
pass "NVIDIA branch table covers open, 580xx boundaries, pre-Maxwell and unknown IDs"

pci=$(new_pci_dir)
add_pci_device "$pci" 0000:01:00.0 0x10de 0x030000 0x2504
add_pci_device "$pci" 0000:02:00.0 0x10de 0x030200 0x2684
assert_eq "$(OMARCHY_PCI_DEVICES_PATH=$pci omarchy_gpu_branch)" open "multiple same-branch NVIDIA GPUs are allowed"
pci=$(new_pci_dir)
add_pci_device "$pci" 0000:01:00.0 0x10de 0x030000 0x1c82
add_pci_device "$pci" 0000:02:00.0 0x10de 0x030000 0x2504
assert_eq "$(OMARCHY_PCI_DEVICES_PATH=$pci omarchy_gpu_branch)" mixed "mixed open and 580xx generations fail closed"
OMARCHY_PCI_DEVICES_PATH=$pci omarchy_gpu_branch >/dev/null
[[ $(omarchy_gpu_branch_devices) == *"0x1c82"* && $(omarchy_gpu_branch_devices) == *"0x2504"* ]] ||
  fail "mixed descriptions carry both device IDs" "$(omarchy_gpu_branch_devices)"
pci=$(new_pci_dir)
add_pci_device "$pci" 0000:01:00.0 0x10de 0x030000 0x2504
add_pci_device "$pci" 0000:02:00.0 0x10de 0x030000 0x0fea
assert_eq "$(OMARCHY_PCI_DEVICES_PATH=$pci omarchy_gpu_branch)" mixed "incompatible NVIDIA generations fail closed"
pass "multi-GPU same-branch and mixed-generation cases are classified"

pci=$(new_pci_dir)
add_pci_device "$pci" 0000:00:02.0 0x8086 0x030000 0x46a6 0
add_pci_device "$pci" 0000:01:00.0 0x10de 0x030000 0x2504 0
assert_eq "$(OMARCHY_PCI_DEVICES_PATH=$pci omarchy_gpu_branch)" open "hybrid Intel+NVIDIA keeps the NVIDIA branch"
pci=$(new_pci_dir)
add_pci_device "$pci" 0000:00:02.0 0x1002 0x030000 0x164e 0
add_pci_device "$pci" 0000:01:00.0 0x10de 0x030000 0x1c82 0
assert_eq "$(OMARCHY_PCI_DEVICES_PATH=$pci omarchy_gpu_branch)" 580xx "hybrid AMD+NVIDIA keeps the NVIDIA branch"
pass "hybrid iGPU+NVIDIA detection uses only the NVIDIA display devices"

pci=$(new_pci_dir)
add_pci_device "$pci" 0000:01:00.0 0x10de 0x030000 0x2504
assert_eq "$(TEST_ARCH=aarch64 OMARCHY_PCI_DEVICES_PATH=$pci omarchy_gpu_branch)" none "aarch64 ignores the CachyOS backend"
assert_eq "$(TEST_N1X=1 OMARCHY_PCI_DEVICES_PATH=$pci omarchy_gpu_branch)" none "N1x is owned by its platform path"
assert_eq "$(TEST_ARCH=aarch64 TEST_N1X=1 OMARCHY_PCI_DEVICES_PATH=$pci omarchy_gpu_branch)" none "N1x stays a no-op"
pass "aarch64 and N1x are no-ops before any NVIDIA branch selection"
[[ ! -s $TEST_LSPCI_LOG ]] || fail "detection never calls lspci" "$(cat "$TEST_LSPCI_LOG")"
pass "detection reads cached sysfs only and never runs lspci"

# ── CPU tiers ────────────────────────────────────────────────────────────────

unset OMARCHY_CPUINFO_PATH
assert_eq "$(OMARCHY_CPUINFO_PATH="$work/missing-cpuinfo" omarchy_gpu_tier)" generic "missing cpuinfo falls back to generic"
write_cpuinfo "$work/cpu-empty" GenuineIntel 6 158 ""
assert_eq "$(OMARCHY_CPUINFO_PATH="$work/cpu-empty" omarchy_gpu_tier)" generic "missing flags fall back to generic"
v2_only="fpu sse sse2 pni ssse3 cx16 popcnt sse4_1 sse4_2 lahf_lm"
write_cpuinfo "$work/cpu-v2" GenuineIntel 6 158 "$v2_only"
assert_eq "$(OMARCHY_CPUINFO_PATH="$work/cpu-v2" omarchy_gpu_tier)" generic "v2-only falls back to generic"
write_cpuinfo "$work/cpu-unknown" VirtualCPU 6 158 "avx avx2 bmi1 bmi2 f16c fma abm movbe xsave cx16 lahf_lm popcnt pni sse4_1 sse4_2 ssse3 avx512f avx512bw avx512cd avx512dq avx512vl"
assert_eq "$(OMARCHY_CPUINFO_PATH="$work/cpu-unknown" omarchy_gpu_tier)" generic "an unknown vendor falls back to generic"
v3_flags="fpu sse sse2 pni ssse3 cx16 popcnt sse4_1 sse4_2 lahf_lm avx avx2 bmi1 bmi2 f16c fma abm movbe xsave"
write_cpuinfo "$work/cpu-v3" GenuineIntel 6 158 "$v3_flags"
assert_eq "$(OMARCHY_CPUINFO_PATH="$work/cpu-v3" omarchy_gpu_tier)" v3 "a v3 feature sample selects v3"
write_cpuinfo "$work/cpu-v3-alt" GenuineIntel 6 158 "CX16 LAHF_LM POPCNT SSE3 SSE4_1 SSE4_2 SSSE3 AVX AVX2 BMI1 BMI2 F16C FMA LZCNT MOVBE OSXSAVE"
assert_eq "$(OMARCHY_CPUINFO_PATH="$work/cpu-v3-alt" omarchy_gpu_tier)" v3 "case and alias variants of v3 flags still select v3"
v4_flags="$v3_flags avx512f avx512bw avx512cd avx512dq avx512vl"
write_cpuinfo "$work/cpu-v4-intel" GenuineIntel 6 183 "$v4_flags"
assert_eq "$(OMARCHY_CPUINFO_PATH="$work/cpu-v4-intel" omarchy_gpu_tier)" v4 "a v4 Intel sample selects v4"
write_cpuinfo "$work/cpu-v4-amd" AuthenticAMD 25 1 "$v4_flags"
assert_eq "$(OMARCHY_CPUINFO_PATH="$work/cpu-v4-amd" omarchy_gpu_tier)" v4 "a v4 AMD non-Zen4 sample selects v4"
write_cpuinfo "$work/cpu-zen4" AuthenticAMD 25 97 "$v4_flags"
assert_eq "$(OMARCHY_CPUINFO_PATH="$work/cpu-zen4" omarchy_gpu_tier)" znver4 "a Zen 4 sample selects znver4"
write_cpuinfo "$work/cpu-zen4-genoa" AuthenticAMD 25 17 "$v4_flags"
assert_eq "$(OMARCHY_CPUINFO_PATH="$work/cpu-zen4-genoa" omarchy_gpu_tier)" znver4 "a Zen 4 Genoa sample selects znver4"
write_cpuinfo "$work/cpu-zen5" AuthenticAMD 26 68 "$v4_flags"
assert_eq "$(OMARCHY_CPUINFO_PATH="$work/cpu-zen5" omarchy_gpu_tier)" znver4 "a Zen 5 sample selects znver4"
write_cpuinfo "$work/cpu-no-avx" GenuineIntel 6 183 "${v4_flags/avx /}"
assert_eq "$(OMARCHY_CPUINFO_PATH="$work/cpu-no-avx" omarchy_gpu_tier)" generic "v4 flags without v3 capability downgrade to generic"
write_cpuinfo "$work/cpu-zen4-no-v4" AuthenticAMD 25 97 "$v3_flags"
assert_eq "$(OMARCHY_CPUINFO_PATH="$work/cpu-zen4-no-v4" omarchy_gpu_tier)" v3 "Zen 4 without v4 flags downgrades to v3"
write_cpuinfo "$work/cpu-no-v2" GenuineIntel 6 183 "${v4_flags/popcnt /}"
assert_eq "$(OMARCHY_CPUINFO_PATH="$work/cpu-no-v2" omarchy_gpu_tier)" generic "missing v2 capability never upgrades above generic"
pass "CPU tier detection selects generic, v3, v4 and znver4 and never upgrades above capability"

# ── package plans ────────────────────────────────────────────────────────────

plan() {
  omarchy_gpu_package_plan "$1" "$2" | awk '$1 == "'"$3"'" { $1 = ""; sub(/^ /, ""); print }'
}
for tier in generic v3 v4 znver4; do
  case $tier in
    generic) expected_repo=cachyos expected_sections=cachyos expected_mirrors=cachyos-mirrorlist ;;
    v3) expected_repo=cachyos-v3 expected_sections="cachyos-v3 cachyos" expected_mirrors="cachyos-v3-mirrorlist cachyos-mirrorlist" ;;
    v4) expected_repo=cachyos-v4 expected_sections="cachyos-v4 cachyos" expected_mirrors="cachyos-v4-mirrorlist cachyos-mirrorlist" ;;
    znver4) expected_repo=cachyos-znver4 expected_sections="cachyos-znver4 cachyos" expected_mirrors="cachyos-v4-mirrorlist cachyos-mirrorlist" ;;
  esac
  assert_eq "$(plan open "$tier" tier_repo)" "$expected_repo" "open/$tier uses its tier repository"
  assert_eq "$(plan open "$tier" repo_sections)" "$expected_sections" "open/$tier orders the tier section before cachyos"
  assert_eq "$(plan open "$tier" mirrorlist_packages)" "$expected_mirrors" "open/$tier installs its signed mirrorlists"
done
assert_eq "$(plan open v4 install_packages)" "linux-cachyos linux-cachyos-nvidia-open nvidia-utils libva-nvidia-driver nvidia-container-toolkit linux-omarchy-nvidia-open" "the open plan keeps the signed Omarchy fallback and stock userspace"
assert_eq "$(plan 580xx v4 install_packages)" "linux-cachyos linux-cachyos-nvidia-580xx nvidia-580xx-utils nvidia-container-toolkit linux-omarchy-nvidia-580xx" "the 580xx plan keeps the signed Omarchy fallback"
assert_eq "$(plan open v4 module_package)" linux-cachyos-nvidia-open "the open plan names the open module package"
assert_eq "$(plan 580xx v4 module_package)" linux-cachyos-nvidia-580xx "the 580xx plan names the 580xx module package"
for forbidden in chwd cachyos-drm-awaiter cachyos-hooks cachyos-settings cachyos-branding systemd-boot-manager cachyos-ananicy-rules cachyos-rate-mirrors; do
  [[ " $(plan open v4 forbidden_packages) " == *" $forbidden "* ]] || fail "the forbidden package list names $forbidden"
done
for branch in none premaxwell unsupported mixed; do
  assert_fails "branch $branch has no package plan" omarchy_gpu_package_plan "$branch" v4
done
assert_fails "an unknown tier has no package plan" omarchy_gpu_package_plan open riscv
[[ $(plan open v4 install_packages) != *"nvidia-open-dkms"* && $(plan 580xx v4 install_packages) != *"nvidia-580xx-dkms"* ]] ||
  fail "plans never request DKMS packages"
pass "package plans map every tier/branch without virtual providers or DKMS"

# ── Secure Boot detection ────────────────────────────────────────────────────

if omarchy_gpu_secure_boot_enabled; then fail "Secure Boot is off with no state or efivar"; fi
printf 'phase=active\nsecure_boot=enabled\n' >"$work/boot-state"
omarchy_gpu_secure_boot_enabled || fail "Omarchy boot state enables Secure Boot"
rm -f "$work/boot-state"
mkdir -p "$work/efivars"
printf '\006\000\000\000\001' >"$work/efivars/SecureBoot-8be4df61-93ca-11d2-aa0d-00e098032b8c"
omarchy_gpu_secure_boot_enabled || fail "the firmware SecureBoot efivar enables Secure Boot"
printf '\006\000\000\000\000' >"$work/efivars/SecureBoot-8be4df61-93ca-11d2-aa0d-00e098032b8c"
if omarchy_gpu_secure_boot_enabled; then fail "a zero SecureBoot efivar leaves Secure Boot off"; fi
rm -f "$work/efivars/SecureBoot-"*
TEST_MOKUTIL="SecureBoot enabled" omarchy_gpu_secure_boot_enabled || fail "mokutil reports Secure Boot enabled"
pass "Secure Boot detection reads Omarchy state, efivar and mokutil without writing"

# ── parsed state files ───────────────────────────────────────────────────────

mkdir -p "$work/var"
printf 'status=applied\nbackend=cachyos\nlast_error=some error with spaces\n' >"$work/var/state"
assert_eq "$(omarchy_gpu_state_value backend "$work/var/state")" cachyos "state values are parsed"
assert_eq "$(omarchy_gpu_state_value last_error "$work/var/state")" "some error with spaces" "state values keep spaces"
# shellcheck disable=SC2016 # the literal is the point: the state file must not be sourced
printf 'status=$(touch %s/state-pwned)\n' "$work" >"$work/var/state"
omarchy_gpu_state_value status "$work/var/state" >/dev/null
[[ ! -e $work/state-pwned ]] || fail "state files are never sourced"
pass "state files are parsed as data and never sourced"

# ── repository, key and include planning ─────────────────────────────────────

assert_eq "$(omarchy_gpu_cachyos_key | sed -n 's/^fpr=//p')" 882DCFE48E2051D48E2562ABF3B607488DB35A47 "the pinned key fingerprint is exposed"
assert_eq "$(omarchy_gpu_cachyos_key | sed -n 's/^sha512=//p')" 1933bb08294113c95ce05e608b5f1c8643e8f9afffc97e8bf479626440e31d451f54a5e92bbac6a20a991fa874eec47b36b2722b6529d87afb384bd2c32a5f30 "the pinned key SHA-512 is exposed"
omarchy_gpu_key_fingerprint_present $'pub:-:3072:1:F3B607488DB35A47:1628554460:::-:::scSC::::::23::0:\nfpr:::::::::882DCFE48E2051D48E2562ABF3B607488DB35A47:\nfpr:::::::::9149495EB47A04A82FF0BA6F9B71BE9D397982C5:' 882DCFE48E2051D48E2562ABF3B607488DB35A47 ||
  fail "the exact key fingerprint is recognized in gpg colon output"
if omarchy_gpu_key_fingerprint_present $'fpr:::::::::1111111111111111111111111111111111111111:' 882DCFE48E2051D48E2562ABF3B607488DB35A47; then
  fail "a different key fingerprint is rejected"
fi
omarchy_gpu_key_output_trusted $'pub:f:3072:1:F3B607488DB35A47:1628554460:::-:::scSC::::::23::0:' ||
  fail "a fully valid key is trusted"
omarchy_gpu_key_output_trusted $'pub:u:4096:1:F2E4E7414F16F8EE:1700000000:::-:::scESC:' ||
  fail "an ultimate key is trusted"
if omarchy_gpu_key_output_trusted $'pub:-:3072:1:F3B607488DB35A47:1628554460:::-:::scSC::::::23::0:'; then
  fail "an untrusted key is not trusted"
fi
pass "the pinned key fingerprint and trust parsers reject lookalikes"

cat >"$work/pacman-template.conf" <<'EOF'
[options]
Architecture = auto

[omarchy]
Server = https://pkgs.omarchy.org/stable/$arch

[core]
Include = /etc/pacman.d/mirrorlist

[extra]
Include = /etc/pacman.d/mirrorlist

[multilib]
Include = /etc/pacman.d/mirrorlist
EOF
cp "$work/pacman-template.conf" "$work/pacman.conf"
omarchy_gpu_append_bottom_include "$work/pacman.conf"
omarchy_gpu_pacman_has_bottom_include "$work/pacman.conf" || fail "the bottom include is detected after appending"
[[ $(tail -1 "$work/pacman.conf") == "Include = /etc/pacman.d/omarchy-cachyos-repos.conf" ]] ||
  fail "the managed include is the last line of pacman.conf" "$(tail -3 "$work/pacman.conf")"
cp "$work/pacman.conf" "$work/pacman.once"
omarchy_gpu_append_bottom_include "$work/pacman.conf"
cmp -s "$work/pacman.once" "$work/pacman.conf" || fail "appending the managed include twice is idempotent"
omarchy_gpu_remove_bottom_include "$work/pacman.conf" || fail "removing the managed include succeeds"
if omarchy_gpu_pacman_has_bottom_include "$work/pacman.conf"; then
  fail "the managed include is gone after removal"
fi
cmp -s "$work/pacman-template.conf" "$work/pacman.conf" || fail "removing the managed include restores the original pacman.conf"
cp "$work/pacman-template.conf" "$work/pacman-above.conf"
{
  printf 'Include = /etc/pacman.d/omarchy-cachyos-repos.conf\n\n'
  cat "$work/pacman-template.conf"
} >"$work/pacman-above.conf"
if omarchy_gpu_pacman_has_bottom_include "$work/pacman-above.conf"; then
  fail "an include above a repository section is not a bottom include"
fi
pass "the bottom Include block appends, removes and verifies idempotently at the bottom only"

bootstrap_v4=$(omarchy_gpu_render_repo_file bootstrap cachyos-v4 cachyos)
[[ $bootstrap_v4 == "[cachyos-v4]"$'\n'"SigLevel = Required DatabaseOptional"$'\n'"Server = https://cdn77.cachyos.org/repo/\$arch_v4/\$repo"$'\n'"Server = https://download.cachyos.org/repo/\$arch_v4/\$repo"$'\n\n'"[cachyos]"$'\n'"SigLevel = Required DatabaseOptional"$'\n'"Server = https://cdn77.cachyos.org/repo/\$arch/\$repo"$'\n'"Server = https://download.cachyos.org/repo/\$arch/\$repo" ]] ||
  fail "the bootstrap repo file uses the official global servers and tier arch path" "$bootstrap_v4"
final_v4=$(omarchy_gpu_render_repo_file mirrorlist cachyos-v4 cachyos)
[[ $final_v4 == "[cachyos-v4]"$'\n'"SigLevel = Required DatabaseOptional"$'\n'"Include = /etc/pacman.d/cachyos-v4-mirrorlist"$'\n\n'"[cachyos]"$'\n'"SigLevel = Required DatabaseOptional"$'\n'"Include = /etc/pacman.d/cachyos-mirrorlist" ]] ||
  fail "the final repo file uses signed mirrorlist Includes" "$final_v4"
final_znver4=$(omarchy_gpu_render_repo_file mirrorlist cachyos-znver4 cachyos)
[[ $final_znver4 == "[cachyos-znver4]"$'\n'"SigLevel = Required DatabaseOptional"$'\n'"Include = /etc/pacman.d/cachyos-v4-mirrorlist"$'\n\n'"[cachyos]"$'\n'"SigLevel = Required DatabaseOptional"$'\n'"Include = /etc/pacman.d/cachyos-mirrorlist" ]] ||
  fail "znver4 uses the v4 mirrorlist for its tier section" "$final_znver4"
final_generic=$(omarchy_gpu_render_repo_file mirrorlist cachyos)
assert_eq "$final_generic" "[cachyos]"$'\n'"SigLevel = Required DatabaseOptional"$'\n'"Include = /etc/pacman.d/cachyos-mirrorlist" "the generic tier has only the generic section"
[[ $final_v4 != *cachyos-core* && $final_v4 != *cachyos-extra* && $final_v4 != *cachyos-testing* && $final_v4 != *cachyos-toolchain* ]] ||
  fail "no optimized rebuild, testing or toolchain repos are planned"
assert_fails "an unknown repo section is refused" omarchy_gpu_render_repo_file mirrorlist unknown-repo
pass "repo rendering maps tiers to signed mirrorlists and never adds rebuild/testing repos"

mkdir -p "$work/guard/etc/omarchy" "$work/guard/etc/pacman.d"
cp "$work/pacman-template.conf" "$work/guard/etc/pacman.conf"
cp "$work/pacman-template.conf" "$work/guard/rendered.conf"
printf 'arch\n' >"$work/guard/etc/omarchy/gpu-backend"
printf '[cachyos]\n' >"$work/guard/etc/pacman.d/omarchy-cachyos-repos.conf"
omarchy_gpu_apply_pacman_include "$work/guard/rendered.conf" "$work/guard/etc"
if omarchy_gpu_pacman_has_bottom_include "$work/guard/rendered.conf"; then
  fail "arch marker does not append the managed include"
fi
printf 'cachyos\n' >"$work/guard/etc/omarchy/gpu-backend"
TEST_STAT_UID=1000 omarchy_gpu_apply_pacman_include "$work/guard/rendered.conf" "$work/guard/etc"
if omarchy_gpu_pacman_has_bottom_include "$work/guard/rendered.conf"; then
  fail "a non-root-owned managed repo file does not append the include"
fi
TEST_STAT_UID=0 omarchy_gpu_apply_pacman_include "$work/guard/rendered.conf" "$work/guard/etc" ||
  fail "the apply-pacman guard accepts root-owned state"
omarchy_gpu_pacman_has_bottom_include "$work/guard/rendered.conf" || fail "a root-owned managed repo file appends the include"
cp "$work/pacman-template.conf" "$work/guard/rendered.conf"
if TEST_STAT_UID=0 omarchy_gpu_verify_pacman_include "$work/guard/etc/pacman.conf" "$work/guard/etc" 2>/dev/null; then
  fail "refresh verification fails closed when the bottom include is absent"
fi
cp "$work/pacman.once" "$work/guard/etc/pacman.conf"
TEST_STAT_UID=0 omarchy_gpu_verify_pacman_include "$work/guard/etc/pacman.conf" "$work/guard/etc" 2>/dev/null ||
  fail "refresh verification passes while the bottom include remains"
printf 'arch\n' >"$work/guard/etc/omarchy/gpu-backend"
TEST_STAT_UID=0 omarchy_gpu_verify_pacman_include "$work/pacman-above.conf" "$work/guard/etc" ||
  fail "refresh verification ignores the backend when it is arch"
printf 'cachyos\n' >"$work/guard/etc/omarchy/gpu-backend"
rm -f "$work/guard/etc/pacman.d/omarchy-cachyos-repos.conf"
cp "$work/pacman-template.conf" "$work/guard/etc/pacman.conf"
TEST_STAT_UID=0 omarchy_gpu_verify_pacman_include "$work/guard/etc/pacman.conf" "$work/guard/etc" ||
  fail "refresh verification allows a marker-only cachyos switch before apply"
pass "the pacman guard preserves the managed repo include only on the opted-in root-owned path and allows marker-only pre-apply state"

echo "gpu-backend helper tests passed"
