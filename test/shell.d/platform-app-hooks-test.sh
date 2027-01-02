#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Browser and Steam installs, and Steam's removal, call the platform's own
# hooks through the real dispatcher: a Mac fixture with omarchy-mac's
# entrypoints, and x86.

require_platform_fixtures "app-install hooks on platform fixtures"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

fake_platform "$tmp/apple" aarch64-apple
fake_platform "$tmp/qualcomm" aarch64-qualcomm
fake_platform "$tmp/x86" x86
# An empty /sys, so a camera in the machine running this is not found; the
# Snapdragon is told by its EFI firmware.
mkdir -p "$tmp/qualcomm/sys/firmware/efi"

# The hooks record what they were called with and which flags files the
# browser install had written by then.
lifecycle=$tmp/lifecycle
mkdir -p "$lifecycle/usr/lib/omarchy/mac"
for operation in post-install pre-remove; do
  cat >"$lifecycle/usr/lib/omarchy/mac/$operation" <<SH
#!/bin/bash
printf '%s %s\n' "$operation" "\$*" >>"$tmp/calls"
ls "\$HOME/.config" 2>/dev/null | grep -- '-flags.conf$' >"$tmp/flags-at-hook" || true
[[ ! -e $tmp/fail ]]
SH
  chmod 755 "$lifecycle/usr/lib/omarchy/mac/$operation"
done
chmod -R go-w "$lifecycle"

stub_bin=$tmp/bin
omarchy_path=$tmp/omarchy
mkdir -p "$stub_bin" "$omarchy_path/config"
cp "$ROOT/config/chromium-flags.conf" "$omarchy_path/config/"
for command in omarchy-pkg-add omarchy-pkg-aur-add omarchy-pkg-add-curated omarchy-apply-app-setup omarchy-pkg-drop omarchy-install-gaming-gpu-lib32; do
  printf '#!/bin/bash\nprintf "%%s %%s\\n" "%s" "$*" >>"%s"\n' "$command" "$tmp/calls" >"$stub_bin/$command"
done
for command in omarchy-install-chromium-copy-url omarchy-install-chromium-ytdlp omarchy-theme-set-browser setsid; do
  printf '#!/bin/bash\nexit 0\n' >"$stub_bin/$command"
done
for command in omarchy-pkg-present pacman; do
  printf '#!/bin/bash\nexit 1\n' >"$stub_bin/$command"
done
printf '#!/bin/bash\n[[ -n ${STEAM_RUNNING:-} ]]\n' >"$stub_bin/pgrep"
cat >"$stub_bin/pkill" <<SH
#!/bin/bash
printf 'pkill %s\n' "\$*" >>"$tmp/calls"
if [[ -n \${STEAM_STOP_FILE:-} ]]; then
  rm -f "\$STEAM_STOP_FILE"
fi
SH
chmod +x "$stub_bin"/*

run() {
  local platform=$1
  shift
  rm -f "$tmp/calls" "$tmp/flags-at-hook"
  rm -rf "$tmp/home"
  mkdir -p "$tmp/home"
  HOME="$tmp/home" OMARCHY_PATH="$omarchy_path" \
    OMARCHY_PROC_ROOT="$tmp/$platform/proc" OMARCHY_SYS_ROOT="$tmp/$platform/sys" OMARCHY_LIFECYCLE_ROOT="$lifecycle" \
    PATH="$stub_bin:$tmp/$platform/bin:$ROOT/bin:$PATH" bash "$@" >"$tmp/output" 2>&1
}

# ── browsers ─────────────────────────────────────────────────────────────────

declare -A flags=(
  [chromium]=chromium-flags.conf [chrome]=chrome-flags.conf
  [brave]=brave-flags.conf [brave-origin]=brave-origin-flags.conf [firefox]="" [zen]="" [ladybird]=""
)
for platform in apple qualcomm; do
  if run "$platform" "$ROOT/bin/omarchy-install-browser" edge; then
    fail "$platform: Edge's x86-only package is refused"
  fi
  grep -Fq "Edge is only available on x86_64" "$tmp/output" ||
    fail "$platform: refusing Edge explains the unsupported architecture" "$(cat "$tmp/output")"
  [[ ! -s $tmp/calls && ! -e $tmp/home/.config ]] ||
    fail "$platform: refusing Edge performs no package or setup steps" "$(cat "$tmp/calls" 2>/dev/null)"
done
pass "ARM: Edge is refused before package installation or browser setup"

for browser in chromium chrome brave brave-origin firefox zen ladybird; do
  run apple "$ROOT/bin/omarchy-install-browser" "$browser" || fail "apple: $browser installs" "$(cat "$tmp/output")"
  [[ $(grep -c '^post-install ' "$tmp/calls") == 1 ]] && grep -qx "post-install $browser" "$tmp/calls" ||
    fail "apple: a $browser install runs post-install $browser once" "$(cat "$tmp/calls")"
  [[ $(cat "$tmp/flags-at-hook") == "${flags[$browser]}" ]] ||
    fail "apple: the $browser hook runs once its flags file is written" "$(cat "$tmp/flags-at-hook")"
  [[ $(grep -n . "$tmp/calls" | grep -m1 'post-install' | cut -d: -f1) -gt 1 ]] ||
    fail "apple: the $browser hook runs after its package step" "$(cat "$tmp/calls")"
  if ! grep -q '^omarchy-pkg-add-curated ' "$tmp/calls" || grep -q '^omarchy-pkg-aur-add ' "$tmp/calls"; then
    fail "apple: $browser installs through omarchy-pkg-add-curated, not AUR" "$(cat "$tmp/calls")"
  fi
done
pass "apple: every browser install runs post-install <browser> after its package and flags"

# Both write a fresh flags file, which starts without the Snapdragon settings.
for browser in chromium chrome; do
  run apple "$ROOT/bin/omarchy-install-browser" "$browser" ||
    fail "apple: $browser installs" "$(cat "$tmp/output")"
  grep -Eq '^--enable-features=([^[:space:]]*,)?WebRtcPipeWireCamera(,|$)' "$tmp/home/.config/${flags[$browser]}" ||
    fail "apple: $browser uses the filtered PipeWire camera" "$(cat "$tmp/home/.config/${flags[$browser]}")"
  run qualcomm "$ROOT/bin/omarchy-install-browser" "$browser" ||
    fail "qualcomm: $browser installs" "$(cat "$tmp/output")"
  grep -Eq '^--enable-features=([^[:space:]]*,)?WebRtcPipeWireCamera(,|$)' "$tmp/home/.config/${flags[$browser]}" ||
    fail "qualcomm: $browser's flags enable the PipeWire camera" "$(cat "$tmp/home/.config/${flags[$browser]}")"
  run x86 "$ROOT/bin/omarchy-install-browser" "$browser" ||
    fail "x86: $browser installs" "$(cat "$tmp/output")"
  cmp -s "$ROOT/config/chromium-flags.conf" "$tmp/home/.config/${flags[$browser]}" ||
    fail "x86: $browser keeps the shipped flags" "$(cat "$tmp/home/.config/${flags[$browser]}")"
done
pass "apple and qualcomm: Chromium and Chrome install with PipeWire camera support, and x86 keeps the shipped flags"

# The helper fails when either flags file can't be written.
printf '#!/bin/bash\nexit 4\n' >"$stub_bin/omarchy-chromium-add-feature"
chmod +x "$stub_bin/omarchy-chromium-add-feature"
for browser in chrome brave; do
  run apple "$ROOT/bin/omarchy-install-browser" "$browser" ||
    fail "apple: $browser installs when another browser's flags are read-only" "$(cat "$tmp/output")"
  grep -qx "post-install $browser" "$tmp/calls" ||
    fail "apple: $browser setup finishes when another browser's flags are read-only" "$(cat "$tmp/calls")"
done
run apple -eE -c 'source "$1"' bash "$ROOT/install/user/hardware/qualcomm/camera.sh" ||
  fail "apple: user setup carries on when browser flags are read-only" "$(cat "$tmp/output")"
rm "$stub_bin/omarchy-chromium-add-feature"
pass "apple: read-only flags don't stop a browser install or user setup"

touch "$tmp/fail"
for browser in chromium brave; do
  if run apple "$ROOT/bin/omarchy-install-browser" "$browser"; then
    fail "apple: a failed $browser hook fails the install"
  fi
  ! grep -q 'browser installed' "$tmp/output" || fail "apple: a failed $browser hook is not announced as installed" "$(cat "$tmp/output")"
done
pass "apple: a failed browser hook fails the install"

for browser in chromium edge brave brave-origin zen; do
  run x86 "$ROOT/bin/omarchy-install-browser" "$browser" || fail "x86: $browser installs" "$(cat "$tmp/output")"
  ! grep -q '^post-install' "$tmp/calls" || fail "x86: a $browser install runs no hook" "$(cat "$tmp/calls")"
  if ! grep -q '^omarchy-pkg-add-curated ' "$tmp/calls" || grep -q '^omarchy-pkg-aur-add ' "$tmp/calls"; then
    fail "x86: $browser installs through omarchy-pkg-add-curated, not AUR" "$(cat "$tmp/calls")"
  fi
done
rm -f "$tmp/fail"
pass "x86: browser installs run no hook, even with Mac entrypoints on disk"

# ── Steam ────────────────────────────────────────────────────────────────────

run apple "$ROOT/bin/omarchy-install-gaming-steam" || fail "apple: Steam installs" "$(cat "$tmp/output")"
[[ $(cat "$tmp/calls") == $'omarchy-install-gaming-gpu-lib32 steam\npost-install steam' ]] ||
  fail "apple: Steam's hook runs after the package and its 32-bit drivers" "$(cat "$tmp/calls")"
run apple "$ROOT/bin/omarchy-remove-gaming-steam" || fail "apple: Steam is removed" "$(cat "$tmp/output")"
[[ $(head -n 2 "$tmp/calls") == $'pre-remove steam\nomarchy-pkg-drop steam' ]] ||
  fail "apple: Steam's pre-remove hook runs before the package goes" "$(cat "$tmp/calls")"
touch "$tmp/fail"
if run apple "$ROOT/bin/omarchy-install-gaming-steam"; then
  fail "apple: a failed Steam hook fails the install"
fi
if run apple "$ROOT/bin/omarchy-remove-gaming-steam"; then
  fail "apple: a failed pre-remove hook stops the removal"
fi
! grep -q '^omarchy-pkg-drop' "$tmp/calls" || fail "apple: a failed pre-remove hook removes nothing" "$(cat "$tmp/calls")"
pass "apple: Steam's install and removal run their hooks in order, and fail with them"

run x86 "$ROOT/bin/omarchy-install-gaming-steam" || fail "x86: Steam installs" "$(cat "$tmp/output")"
[[ $(cat "$tmp/calls") == 'omarchy-install-gaming-gpu-lib32 steam' ]] ||
  fail "x86: Steam installs as before" "$(cat "$tmp/calls")"
run x86 "$ROOT/bin/omarchy-remove-gaming-steam" || fail "x86: Steam is removed" "$(cat "$tmp/output")"
[[ $(cat "$tmp/calls") == "omarchy-pkg-drop steam" ]] || fail "x86: Steam is removed as before" "$(cat "$tmp/calls")"

# Running Steam is quit before dropping the package and removing its data.
touch "$tmp/steam-running"
printf '#!/bin/bash\n[[ -e %s ]]\n' "$tmp/steam-running" >"$stub_bin/pgrep"
STEAM_STOP_FILE="$tmp/steam-running" run x86 "$ROOT/bin/omarchy-remove-gaming-steam" ||
  fail "x86: running Steam is stopped and removed" "$(cat "$tmp/output")"
[[ $(head -n 2 "$tmp/calls") == $'pkill -u '"$(id -u)"$' -x steam|steamwebhelper\nomarchy-pkg-drop steam' ]] ||
  fail "x86: Steam is stopped before dropping the package" "$(cat "$tmp/calls")"
printf '#!/bin/bash\n[[ -n ${STEAM_RUNNING:-} ]]\n' >"$stub_bin/pgrep"

rm -f "$tmp/fail"
pass "x86: Steam installs and is removed as before, stopping a running client first"

run x86 -c '
  export XDG_DATA_HOME="$HOME/custom-data" XDG_CONFIG_HOME="$HOME/custom-config" XDG_CACHE_HOME="$HOME/custom-cache"
  mkdir -p "$HOME/.local/share/Steam" "$HOME/.config/steam" "$HOME/.cache/steam" \
    "$XDG_DATA_HOME/Steam" "$XDG_CONFIG_HOME/steam" "$XDG_CACHE_HOME/steam"
  exec "$1"
' _ "$ROOT/bin/omarchy-remove-gaming-steam" || fail "x86: Steam is removed with custom XDG directories" "$(cat "$tmp/output")"
for steam_dir in .local/share/Steam .config/steam .cache/steam custom-data/Steam custom-config/steam custom-cache/steam; do
  [[ ! -e $tmp/home/$steam_dir ]] || fail "x86: Steam data is removed from $steam_dir"
done
pass "x86: Steam cleanup includes default and custom XDG directories"

# ── 32-bit drivers ───────────────────────────────────────────────────────────

# Without an Intel, AMD or NVIDIA GPU there is nothing to add, which must not
# fail the Steam install that asked.
gpu_bin=$tmp/gpu-bin
mkdir -p "$gpu_bin"
printf '#!/bin/bash\necho "00:02.0 VGA compatible controller: %s"\n' '${GPU:-Apple Inc. AGX}' >"$gpu_bin/lspci"
printf '#!/bin/bash\nexit "${ARCH_X86:-0}"\n' >"$gpu_bin/omarchy-hw-x86"
printf '#!/bin/bash\nexit "${NVIDIA_GSP:-1}"\n' >"$gpu_bin/omarchy-hw-nvidia-gsp"
printf '#!/bin/bash\nexit "${NVIDIA_WITHOUT_GSP:-1}"\n' >"$gpu_bin/omarchy-hw-nvidia-without-gsp"
printf '#!/bin/bash\nexit "${HYBRID_GPU:-1}"\n' >"$gpu_bin/omarchy-hw-hybrid-gpu"
cat >"$gpu_bin/omarchy-pkg-present" <<'SH'
#!/bin/bash
for pkg in "$@"; do
  case " ${INSTALLED_PKGS:-} " in
    *" $pkg "*) ;;
    *)
      # nvidia-580xx-utils provides nvidia-utils in pacman, so pacman -Q matches it.
      [[ $pkg == "nvidia-utils" && " ${INSTALLED_PKGS:-} " == *" nvidia-580xx-utils "* ]] || exit 1
      ;;
  esac
done
SH
printf '#!/bin/bash\necho "omarchy-pkg-add-curated $*" >>"%s"\n' "$tmp/calls" >"$gpu_bin/omarchy-pkg-add-curated"
chmod +x "$gpu_bin"/*
rm -f "$tmp/calls"
PATH="$gpu_bin:$PATH" bash "$ROOT/bin/omarchy-install-gaming-gpu-lib32" >"$tmp/output" 2>&1 ||
  fail "no supported GPU is not a failure" "$(cat "$tmp/output")"
[[ ! -e $tmp/calls ]] || fail "no supported GPU installs nothing" "$(cat "$tmp/calls")"
GPU="Advanced Micro Devices, Inc. [AMD/ATI] Navi 31" PATH="$gpu_bin:$PATH" bash "$ROOT/bin/omarchy-install-gaming-gpu-lib32" >/dev/null 2>&1 ||
  fail "an AMD GPU installs its 32-bit driver"
[[ $(cat "$tmp/calls") == "omarchy-pkg-add-curated lib32-vulkan-radeon" ]] || fail "an AMD GPU gets lib32-vulkan-radeon" "$(cat "$tmp/calls")"
pass "32-bit drivers: a machine with no supported GPU adds nothing without failing"

rm -f "$tmp/calls"
for arch in 0 1; do
  ARCH_X86=$arch GPU="Intel Corporation Raptor Lake-P" PATH="$gpu_bin:$PATH" bash "$ROOT/bin/omarchy-install-gaming-gpu-lib32" steam >/dev/null 2>&1 ||
    fail "a game installs through its drivers"
done
[[ $(cat "$tmp/calls") == $'omarchy-pkg-add-curated steam lib32-vulkan-intel\nomarchy-pkg-add-curated steam' ]] ||
  fail "a game goes in with its drivers, and alone where there are none" "$(cat "$tmp/calls")"
pass "32-bit drivers: a game goes in with its drivers, and alone on ARM"

# An active NVIDIA GPU adds its 32-bit driver and nvidia-prime for prime-run.
rm -f "$tmp/calls"
NVIDIA_GSP=0 PATH="$gpu_bin:$PATH" bash "$ROOT/bin/omarchy-install-gaming-gpu-lib32" >/dev/null 2>&1 ||
  fail "an active GSP NVIDIA GPU installs its 32-bit driver and nvidia-prime"
[[ $(cat "$tmp/calls") == "omarchy-pkg-add-curated lib32-nvidia-utils nvidia-prime" ]] ||
  fail "an active GSP NVIDIA GPU gets lib32-nvidia-utils and nvidia-prime" "$(cat "$tmp/calls")"
rm -f "$tmp/calls"
NVIDIA_WITHOUT_GSP=0 PATH="$gpu_bin:$PATH" bash "$ROOT/bin/omarchy-install-gaming-gpu-lib32" >/dev/null 2>&1 ||
  fail "an active non-GSP NVIDIA GPU installs its 32-bit driver and nvidia-prime"
[[ $(cat "$tmp/calls") == "omarchy-pkg-add-curated lib32-nvidia-580xx-utils nvidia-prime" ]] ||
  fail "an active non-GSP NVIDIA GPU gets lib32-nvidia-580xx-utils and nvidia-prime" "$(cat "$tmp/calls")"
pass "32-bit drivers: active NVIDIA GPUs add their matching lib32 driver and nvidia-prime"

rm -f "$tmp/calls"
NVIDIA_GSP=0 INSTALLED_PKGS="lib32-nvidia-utils nvidia-prime" \
  PATH="$gpu_bin:$PATH" bash "$ROOT/bin/omarchy-install-gaming-gpu-lib32" steam >/dev/null 2>&1 ||
  fail "Steam installs with existing NVIDIA drivers"
[[ $(cat "$tmp/calls") == "omarchy-pkg-add-curated steam" ]] ||
  fail "installing Steam leaves installed drivers alone" "$(cat "$tmp/calls")"
pass "32-bit drivers: installing Steam leaves installed drivers alone"

# In supergfxd Integrated mode the NVIDIA PCI device is detached, so hardware
# probes return false. Fall back to the installed userspace driver package,
# checking nvidia-580xx-utils before nvidia-utils (which 580xx provides).
rm -f "$tmp/calls"
GPU="Intel Corporation Raptor Lake-P" INSTALLED_PKGS="nvidia-utils" \
  PATH="$gpu_bin:$PATH" bash "$ROOT/bin/omarchy-install-gaming-gpu-lib32" >/dev/null 2>&1 ||
  fail "Integrated mode with nvidia-utils installs lib32-nvidia-utils and nvidia-prime"
[[ $(cat "$tmp/calls") == "omarchy-pkg-add-curated lib32-vulkan-intel lib32-nvidia-utils nvidia-prime" ]] ||
  fail "Integrated mode with nvidia-utils gets iGPU Vulkan, lib32-nvidia-utils, and nvidia-prime" "$(cat "$tmp/calls")"
rm -f "$tmp/calls"
GPU="Intel Corporation Raptor Lake-P" INSTALLED_PKGS="nvidia-580xx-utils" \
  PATH="$gpu_bin:$PATH" bash "$ROOT/bin/omarchy-install-gaming-gpu-lib32" >/dev/null 2>&1 ||
  fail "Integrated mode with nvidia-580xx-utils installs lib32-nvidia-580xx-utils and nvidia-prime"
[[ $(cat "$tmp/calls") == "omarchy-pkg-add-curated lib32-vulkan-intel lib32-nvidia-580xx-utils nvidia-prime" ]] ||
  fail "Integrated mode with nvidia-580xx-utils gets lib32-nvidia-580xx-utils rather than lib32-nvidia-utils" "$(cat "$tmp/calls")"
pass "32-bit drivers: Integrated mode falls back to installed NVIDIA driver packages"

# Multilib only exists on x86_64; an ARM machine runs the native arm64 Steam.
rm -f "$tmp/calls"
ARCH_X86=1 GPU="Advanced Micro Devices, Inc. [AMD/ATI] Navi 31" PATH="$gpu_bin:$PATH" bash "$ROOT/bin/omarchy-install-gaming-gpu-lib32" >/dev/null 2>&1 ||
  fail "aarch64 skips the 32-bit drivers without failing"
[[ ! -e $tmp/calls ]] || fail "aarch64 installs no 32-bit driver" "$(cat "$tmp/calls")"
pass "32-bit drivers: aarch64 adds none, even with a supported GPU"

# ── Hybrid GPU Integrated-mode hints ─────────────────────────────────────────

printf '{\n  "mode": "Integrated"\n}\n' >"$tmp/supergfxd-integrated.conf"
printf '{\n  "mode": "Hybrid"\n}\n' >"$tmp/supergfxd-hybrid.conf"

# The shared lib32 driver step prints a hint once for all gaming installers
# when Integrated mode is active on hybrid hardware, and stays quiet otherwise
# (including when /etc/supergfxd.conf does not exist).
HYBRID_GPU=0 OMARCHY_PATH="$ROOT" OMARCHY_LANGUAGE_FILE="$tmp/no-lang" OMARCHY_SUPERGFXD_CONF="$tmp/supergfxd-integrated.conf" \
  PATH="$gpu_bin:$ROOT/bin:$PATH" bash "$ROOT/bin/omarchy-install-gaming-gpu-lib32" >"$tmp/gpu-integrated.out" 2>&1 ||
  fail "lib32 driver step succeeds in Integrated mode" "$(cat "$tmp/gpu-integrated.out")"
grep -Fq "Trigger > Hardware > Switch to dGPU" "$tmp/gpu-integrated.out" ||
  fail "lib32 driver step hints about switching to dGPU in Integrated mode" "$(cat "$tmp/gpu-integrated.out")"

HYBRID_GPU=0 OMARCHY_PATH="$ROOT" OMARCHY_LANGUAGE_FILE="$tmp/no-lang" OMARCHY_SUPERGFXD_CONF="$tmp/supergfxd-hybrid.conf" \
  PATH="$gpu_bin:$ROOT/bin:$PATH" bash "$ROOT/bin/omarchy-install-gaming-gpu-lib32" >"$tmp/gpu-hybrid.out" 2>&1 ||
  fail "lib32 driver step succeeds in Hybrid mode" "$(cat "$tmp/gpu-hybrid.out")"
! grep -Fq "Switch to dGPU" "$tmp/gpu-hybrid.out" ||
  fail "lib32 driver step stays quiet about Integrated mode in Hybrid mode" "$(cat "$tmp/gpu-hybrid.out")"

HYBRID_GPU=0 OMARCHY_PATH="$ROOT" OMARCHY_LANGUAGE_FILE="$tmp/no-lang" OMARCHY_SUPERGFXD_CONF="$tmp/no-supergfxd.conf" \
  PATH="$gpu_bin:$ROOT/bin:$PATH" bash "$ROOT/bin/omarchy-install-gaming-gpu-lib32" >"$tmp/gpu-noconf.out" 2>"$tmp/gpu-noconf.err" ||
  fail "lib32 driver step succeeds without supergfxd.conf" "$(cat "$tmp/gpu-noconf.out" "$tmp/gpu-noconf.err")"
[[ ! -s $tmp/gpu-noconf.err ]] && ! grep -Fq "Switch to dGPU" "$tmp/gpu-noconf.out" ||
  fail "lib32 driver step stays quiet with no stderr when supergfxd.conf is absent" "$(cat "$tmp/gpu-noconf.out" "$tmp/gpu-noconf.err")"
pass "32-bit drivers: hints about Switch to dGPU only in Integrated mode"

# Battle.net install and launch use isolated GE-Proton storage, avoiding a new
# versioned Steam compatibility-tool directory on each install/update.
mkdir -p "$omarchy_path/default/applications"
install -Dm644 "$ROOT/install/helpers/battlenet.sh" "$omarchy_path/install/helpers/battlenet.sh"
cp "$ROOT/default/applications/battlenet.desktop" "$omarchy_path/default/applications/"
printf '#!/bin/bash\nexit 0\n' >"$stub_bin/curl"
cat >"$stub_bin/setsid" <<SH
#!/bin/bash
shift
args=("\$@")
args[-1]="$tmp/bnet-installer.log"
exec "\${args[@]}"
SH
cat >"$stub_bin/umu-run" <<SH
#!/bin/bash
printf 'installer PROTONPATH=%s UMU_FOLDERS_PATH=%s\\n' "\${PROTONPATH:-}" "\${UMU_FOLDERS_PATH:-}" >>"$tmp/calls"
SH
chmod +x "$stub_bin/curl" "$stub_bin/setsid" "$stub_bin/umu-run"
XDG_DATA_HOME="$tmp/home/custom data" run x86 "$ROOT/bin/omarchy-install-gaming-battlenet" ||
  fail "Battle.net installer launches with isolated GE-Proton storage" "$(cat "$tmp/output")"
grep -Fxq "installer PROTONPATH=GE-Proton UMU_FOLDERS_PATH=$tmp/home/custom data/omarchy-battlenet" "$tmp/calls" ||
  fail "Battle.net installer passes isolated GE-Proton storage to umu-run" "$(cat "$tmp/calls")"
pass "Battle.net installer uses isolated GE-Proton storage"

# Battle.net launch sends a transient notification in Integrated mode and still launches.
hint_bin=$tmp/hint-bin
mkdir -p "$hint_bin"
printf '#!/bin/bash\nexit "${HYBRID_GPU:-0}"\n' >"$hint_bin/omarchy-hw-hybrid-gpu"
printf '#!/bin/bash\nprintf "%%s\\n" "$@" >"%s"\n' "$tmp/notify" >"$hint_bin/omarchy-notification-send"
cat >"$hint_bin/umu-run" <<SH
#!/bin/bash
printf 'PROTONPATH=%s UMU_FOLDERS_PATH=%s %s\\n' "\${PROTONPATH:-}" "\${UMU_FOLDERS_PATH:-}" "\$*" >>"$tmp/umu"
SH
printf '#!/bin/bash\nexit 1\n' >"$hint_bin/pgrep"
printf '#!/bin/bash\necho "[]"\n' >"$hint_bin/hyprctl"
chmod +x "$hint_bin"/*

bnet_home=$tmp/bnet-home
bnet_umu=$bnet_home/.local/share/omarchy-battlenet
mkdir -p "$bnet_home/Games/battlenet/drive_c/Program Files (x86)/Battle.net"
: >"$bnet_home/Games/battlenet/drive_c/Program Files (x86)/Battle.net/Battle.net Launcher.exe"
: >"$bnet_home/Games/battlenet/user.reg"
legacy_proton="$bnet_home/.local/share/Steam/compatibilitytools.d/GE-Proton9-26-x86_64"
shared_umu="$bnet_home/.local/share/umu"
mkdir -p "$legacy_proton/files" "$shared_umu/steamrt3"
install -m755 /dev/null "$legacy_proton/proton"
# Quattro upgrades link the old checkout to the read-only system installation.
mkdir -m 555 "$tmp/system-omarchy"
ln -s "$tmp/system-omarchy" "$bnet_home/.local/share/omarchy"

rm -f "$tmp/notify" "$tmp/umu"
HOME="$bnet_home" OMARCHY_PATH="$ROOT" OMARCHY_LANGUAGE_FILE="$tmp/no-lang" \
  OMARCHY_SUPERGFXD_CONF="$tmp/supergfxd-integrated.conf" \
  PATH="$hint_bin:$ROOT/bin:$PATH" bash "$ROOT/bin/omarchy-launch-battlenet" >"$tmp/bnet.out" 2>&1 ||
  fail "Battle.net launches in Integrated mode" "$(cat "$tmp/bnet.out")"
for _ in {1..40}; do [[ -s $tmp/notify ]] && break; sleep 0.05; done
grep -Fxq -- "--transient" "$tmp/notify" &&
  grep -Fxq "Running on integrated GPU" "$tmp/notify" &&
  grep -Fq "Trigger > Hardware > Switch to dGPU" "$tmp/notify" ||
  fail "Battle.net launch sends a transient Switch to dGPU hint in Integrated mode" "$(cat "$tmp/notify" 2>/dev/null)"
grep -Fq "PROTONPATH=GE-Proton UMU_FOLDERS_PATH=$bnet_umu " "$tmp/umu" ||
  fail "Battle.net launcher uses isolated GE-Proton storage in Integrated mode" "$(cat "$tmp/umu")"
managed_proton_dir="$bnet_umu/Steam/compatibilitytools.d"
[[ -L $managed_proton_dir/GE-Proton9-26-x86_64 ]] &&
  [[ $(readlink -f "$managed_proton_dir/GE-Proton9-26-x86_64") == "$(readlink -f "$legacy_proton")" ]] ||
  fail "Battle.net launcher migrates the newest legacy Proton as a fallback" "$(find "$managed_proton_dir" -maxdepth 1 -printf '%f -> %l\\n')"

[[ $bnet_umu/umu/steamrt3 -ef $shared_umu/steamrt3 ]] ||
  fail "Battle.net can use the container runtime already installed by UMU"

for version in GE-Proton11-18-x86_64 GE-Proton11-19-x86_64; do
  mkdir -p "$managed_proton_dir/$version/files"
  install -m755 /dev/null "$managed_proton_dir/$version/proton"
done
mkdir -p "$managed_proton_dir/GE-Proton11-20-x86_64"

(
  flock -s 9
  HOME="$bnet_home" OMARCHY_PATH="$ROOT" OMARCHY_SUPERGFXD_CONF="$tmp/supergfxd-hybrid.conf" \
    PATH="$hint_bin:$ROOT/bin:$PATH" bash "$ROOT/bin/omarchy-launch-battlenet"
) 9>"$bnet_umu.lock" ||
  fail "Battle.net can launch while another session holds the Proton lock"
[[ -d $managed_proton_dir/GE-Proton11-18-x86_64 ]] ||
  fail "Battle.net keeps older Proton builds while another session can still use them"

rm -f "$tmp/notify" "$tmp/umu"
HOME="$bnet_home" OMARCHY_PATH="$ROOT" OMARCHY_LANGUAGE_FILE="$tmp/no-lang" \
  OMARCHY_SUPERGFXD_CONF="$tmp/supergfxd-hybrid.conf" \
  PATH="$hint_bin:$ROOT/bin:$PATH" bash "$ROOT/bin/omarchy-launch-battlenet" >"$tmp/bnet.out" 2>&1 ||
  fail "Battle.net launches in Hybrid mode" "$(cat "$tmp/bnet.out")"
[[ ! -e $tmp/notify ]] || fail "Battle.net sends no Integrated-mode hint in Hybrid mode" "$(cat "$tmp/notify")"
grep -Fq "PROTONPATH=GE-Proton UMU_FOLDERS_PATH=$bnet_umu " "$tmp/umu" ||
  fail "Battle.net launcher uses isolated GE-Proton storage in Hybrid mode" "$(cat "$tmp/umu")"
[[ ! -e $managed_proton_dir/GE-Proton9-26-x86_64 && ! -e $managed_proton_dir/GE-Proton11-18-x86_64 ]] ||
  fail "Battle.net launcher cleans older managed Proton builds" "$(find "$managed_proton_dir" -maxdepth 1 -printf '%f -> %l\\n')"
[[ -d $managed_proton_dir/GE-Proton11-19-x86_64 ]] ||
  fail "Battle.net launcher keeps the newest managed Proton build"
[[ ! -e $managed_proton_dir/GE-Proton11-20-x86_64 ]] ||
  fail "Battle.net discards an incomplete newer release"
pass "Battle.net launcher uses isolated GE-Proton storage and keeps one build"

# Removing Battle.net cleans up its isolated Proton data while preserving other runtimes.
removal_home=$tmp/bnet-removal-home
compat_dir=$removal_home/.local/share/omarchy-battlenet
mkdir -p "$compat_dir/Steam/compatibilitytools.d/GE-Proton11-19-x86_64"
mkdir -p "$removal_home/.local/share/umu/compatibilitytools/GE-Latest" "$removal_home/.local/share/umu/compatibilitytools/UMU-Latest"
mkdir -p "$removal_home/.local/share/Steam/compatibilitytools.d/GE-Proton11-18-x86_64"
ln -s "$removal_home/.local/share/umu" "$compat_dir/umu"
ln -s "$tmp/system-omarchy" "$removal_home/.local/share/omarchy"
printf '#!/bin/bash\nexit 0\n' >"$stub_bin/pkill"
printf '#!/bin/bash\nexit 1\n' >"$stub_bin/omarchy-pkg-present"
printf '#!/bin/bash\nexit 0\n' >"$stub_bin/gum"
printf '#!/bin/bash\nexit 0\n' >"$stub_bin/sleep"
printf '#!/bin/bash\nexit 0\n' >"$stub_bin/update-desktop-database"
chmod +x "$stub_bin/pkill" "$stub_bin/omarchy-pkg-present" "$stub_bin/gum" "$stub_bin/sleep" "$stub_bin/update-desktop-database"
HOME="$removal_home" OMARCHY_PATH="$ROOT" OMARCHY_LANGUAGE_FILE="$tmp/no-lang" PATH="$stub_bin:$ROOT/bin:$PATH" \
  flock -s "$compat_dir.lock" bash -c '
    mkdir -p "$HOME/Games/battlenet"
    ! bash "$OMARCHY_PATH/bin/omarchy-remove-gaming-battlenet" &&
      [[ -d $HOME/Games/battlenet ]]
  ' >"$tmp/remove-battlenet.out" 2>&1 ||
  fail "Battle.net removal leaves the prefix intact while a session is active" "$(cat "$tmp/remove-battlenet.out")"
HOME="$removal_home" OMARCHY_PATH="$ROOT" OMARCHY_LANGUAGE_FILE="$tmp/no-lang" PATH="$stub_bin:$ROOT/bin:$PATH" \
  bash "$ROOT/bin/omarchy-remove-gaming-battlenet" </dev/null >"$tmp/remove-battlenet.out" 2>&1 ||
  fail "Battle.net removal succeeds without a terminal" "$(cat "$tmp/remove-battlenet.out")"
[[ ! -e $removal_home/Games/battlenet && -d $compat_dir ]] ||
  fail "Noninteractive Battle.net removal keeps optional Proton data"
HOME="$removal_home" OMARCHY_PATH="$ROOT" OMARCHY_LANGUAGE_FILE="$tmp/no-lang" PATH="$stub_bin:$ROOT/bin:$PATH" \
  script -qec '"$OMARCHY_PATH/bin/omarchy-remove-gaming-battlenet"' /dev/null </dev/null >"$tmp/remove-battlenet.out" 2>&1 ||
  fail "Battle.net removal accepts the managed Proton paths" "$(cat "$tmp/remove-battlenet.out")"
[[ ! -e $compat_dir ]] || fail "Battle.net removal deletes isolated Battle.net Proton data"
[[ -d $removal_home/.local/share/umu/compatibilitytools/GE-Latest ]] || fail "Battle.net removal preserves the shared GE-Latest runtime"
[[ -d $removal_home/.local/share/umu/compatibilitytools/UMU-Latest ]] || fail "Battle.net removal preserves the UMU-Latest runtime"
[[ -d $removal_home/.local/share/Steam/compatibilitytools.d/GE-Proton11-18-x86_64 ]] || fail "Battle.net removal keeps legacy Steam Proton data after isolation"
pass "Battle.net removal deletes managed Proton data and preserves unrelated runtimes"

# A launcher wrapper can exit while a game still owns the prefix's wineserver.
# Cleanup must leave all Proton builds in place until that session is gone.
active_home=$tmp/bnet-active-home
active_proton_dir="$active_home/.local/share/omarchy-battlenet/Steam/compatibilitytools.d"
mkdir -p "$active_home/Games/battlenet"
for version in GE-Proton11-18-x86_64 GE-Proton11-19-x86_64; do
  mkdir -p "$active_proton_dir/$version/files"
  install -m755 /dev/null "$active_proton_dir/$version/proton"
done
previous_home=$HOME
HOME=$active_home
source "$ROOT/install/helpers/battlenet.sh"
WINEPREFIX="$active_home/Games/battlenet" /usr/bin/sleep 30 &
active_wineserver_pid=$!
cat >"$stub_bin/pgrep" <<'SH'
#!/bin/bash
if [[ ${1:-} == "-x" && ${2:-} == "wineserver" && -n ${TEST_WINESERVER_PID:-} ]]; then
  printf '%s\n' "$TEST_WINESERVER_PID"
fi
SH
chmod +x "$stub_bin/pgrep"
PATH="$stub_bin:$ROOT/bin:$PATH" TEST_WINESERVER_PID="$active_wineserver_pid" battlenet_proton_cleanup
[[ -d $BATTLE_NET_UMU_PROTON_DIR/GE-Proton11-18-x86_64 ]] ||
  fail "Battle.net cleanup retains older Proton builds while the prefix is running"
kill "$active_wineserver_pid"
wait "$active_wineserver_pid" 2>/dev/null || true
PATH="$stub_bin:$ROOT/bin:$PATH" battlenet_proton_cleanup
[[ ! -e $BATTLE_NET_UMU_PROTON_DIR/GE-Proton11-18-x86_64 ]] ||
  fail "Battle.net cleanup removes older Proton builds after the prefix stops"
[[ -d $BATTLE_NET_UMU_PROTON_DIR/GE-Proton11-19-x86_64 ]] ||
  fail "Battle.net cleanup keeps the newest Proton build after the prefix stops"
HOME=$previous_home
pass "Battle.net cleanup retains Proton builds while games use the prefix"
