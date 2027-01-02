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

# Battle.net launch sends a transient notification in Integrated mode and still launches.
hint_bin=$tmp/hint-bin
mkdir -p "$hint_bin"
printf '#!/bin/bash\nexit "${HYBRID_GPU:-0}"\n' >"$hint_bin/omarchy-hw-hybrid-gpu"
printf '#!/bin/bash\nprintf "%%s\\n" "$@" >"%s"\n' "$tmp/notify" >"$hint_bin/omarchy-notification-send"
printf '#!/bin/bash\nprintf "%%s\\n" "$*" >>"%s"\n' "$tmp/umu" >"$hint_bin/umu-run"
printf '#!/bin/bash\nexit 1\n' >"$hint_bin/pgrep"
printf '#!/bin/bash\necho "[]"\n' >"$hint_bin/hyprctl"
chmod +x "$hint_bin"/*

bnet_home=$tmp/bnet-home
mkdir -p "$bnet_home/Games/battlenet/drive_c/Program Files (x86)/Battle.net"
: >"$bnet_home/Games/battlenet/drive_c/Program Files (x86)/Battle.net/Battle.net Launcher.exe"
: >"$bnet_home/Games/battlenet/user.reg"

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
[[ -s $tmp/umu ]] || fail "Battle.net still launches after sending the Integrated-mode hint"

rm -f "$tmp/notify" "$tmp/umu"
HOME="$bnet_home" OMARCHY_PATH="$ROOT" OMARCHY_LANGUAGE_FILE="$tmp/no-lang" \
  OMARCHY_SUPERGFXD_CONF="$tmp/supergfxd-hybrid.conf" \
  PATH="$hint_bin:$ROOT/bin:$PATH" bash "$ROOT/bin/omarchy-launch-battlenet" >"$tmp/bnet.out" 2>&1 ||
  fail "Battle.net launches in Hybrid mode" "$(cat "$tmp/bnet.out")"
[[ ! -e $tmp/notify ]] || fail "Battle.net sends no Integrated-mode hint in Hybrid mode" "$(cat "$tmp/notify")"
[[ -s $tmp/umu ]] || fail "Battle.net launches in Hybrid mode"
pass "Battle.net launch sends a transient Switch to dGPU hint only in Integrated mode"

# From the app launcher, a runtime download is announced until the client starts,
# and umu-run's exit status still comes through.
printf '#!/bin/bash\necho "send $*" >>"%s"\n' "$tmp/bnet-events" >"$hint_bin/omarchy-notification-send"
printf '#!/bin/bash\necho "dismiss $*" >>"%s"\n' "$tmp/bnet-events" >"$hint_bin/omarchy-notification-dismiss"
cat >"$hint_bin/umu-run" <<'SH'
#!/bin/bash
(( ${UMU_DOWNLOADS:-0} )) && printf 'INFO: Downloading %s...\n' GE-Proton.sha512sum GE-Proton.tar.gz >&2
echo "INFO: Running 'GE-Proton' using runtime 'steamrt4'" >&2
echo "INFO: Downloading a game" >&2
exit 7
SH
chmod +x "$hint_bin"/*
download_title=$(jq -er '."battlenet.downloadingRuntime"' "$ROOT/default/i18n/en/cli.json")

for downloads in 1 0; do
  rm -f "$tmp/bnet-events"
  status=0
  # The pipe closes only once the log relay is done, so nothing is left to wait for.
  HOME="$bnet_home" OMARCHY_PATH="$ROOT" OMARCHY_LANGUAGE_FILE="$tmp/no-lang" UMU_DOWNLOADS=$downloads \
    OMARCHY_SUPERGFXD_CONF="$tmp/supergfxd-hybrid.conf" PATH="$hint_bin:$ROOT/bin:$PATH" \
    bash "$ROOT/bin/omarchy-launch-battlenet" 2>&1 | cat >"$tmp/bnet.out" || status=$?
  (( status == 7 )) || fail "Battle.net launch keeps umu-run's exit status" "$status"
  grep -Fq "INFO: Downloading a game" "$tmp/bnet.out" || fail "Battle.net launch passes umu-run's log through" "$(cat "$tmp/bnet.out")"
  if (( downloads )); then
    [[ $(cut -d' ' -f1 "$tmp/bnet-events" | xargs) == "send dismiss" ]] && grep -Fxq "dismiss $download_title" "$tmp/bnet-events" ||
      fail "Battle.net launch announces a runtime download once and dismisses it" "$(cat "$tmp/bnet-events")"
  else
    [[ ! -e $tmp/bnet-events ]] || fail "Battle.net launch stays quiet without a download" "$(cat "$tmp/bnet-events")"
  fi
done
pass "Battle.net launch announces a runtime download until the client starts"

# The notification follows the size of the archive umu-run holds open, and is
# left alone once it is closed.
printf '#!/bin/bash\nprintf "send %%s\\n" "$(tr "\\n" " " <<<"$*")" >>"%s"\necho 7\n' "$tmp/bnet-events" >"$hint_bin/omarchy-notification-send"
printf '#!/bin/bash\nprintf "HTTP/2 302\\r\\ncontent-length: 0\\r\\n\\r\\nHTTP/2 200\\r\\ncontent-length: 200000000\\r\\n"\n' >"$hint_bin/curl"
printf '#!/bin/bash\nexec /usr/bin/pgrep "$@"\n' >"$hint_bin/pgrep"
# The launcher stops its monitor when it gives up on updates. The marker can land
# after the next case has started, so it says which case it belongs to.
cat >"$hint_bin/gdbus" <<SH
#!/bin/bash
sleep 60 >/dev/null &
trap 'echo "stopped \$CARD_CLOSED" >>"$tmp/bnet-events"; kill \$!; exit' TERM
(( \${CARD_CLOSED:-0} )) && echo "/org/freedesktop/Notifications: org.freedesktop.Notifications.NotificationClosed (uint32 7, uint32 2)"
wait
SH
cat >"$hint_bin/umu-run" <<SH
#!/bin/bash
exec 7>"$tmp/GE-Proton11-19-x86_64.tar.gz.parts"
truncate -s 100000000 "$tmp/GE-Proton11-19-x86_64.tar.gz.parts"
echo "INFO: Downloading GE-Proton11-19-x86_64.tar.gz..." >&2
# Hold the download open until the launcher updates the card or gives up. The
# limit only ends a hang.
for (( i = 0; i < 300; i++ )); do
  ! grep -Eq "^(send .*-r 7 |stopped \$CARD_CLOSED)" "$tmp/bnet-events" || break
  sleep 0.1
done
SH
chmod +x "$hint_bin"/*
progress_body=$(OMARCHY_PATH="$ROOT" OMARCHY_LANGUAGE_FILE="$tmp/no-lang" \
  "$ROOT/bin/omarchy-i18n" battlenet.downloadingRuntimeProgress "██████████░░░░░░░░░░" 50 100 200 | tr '\n' ' ')

for closed in 0 1; do
  : >"$tmp/bnet-events"
  HOME="$bnet_home" OMARCHY_PATH="$ROOT" OMARCHY_LANGUAGE_FILE="$tmp/no-lang" CARD_CLOSED=$closed \
    OMARCHY_SUPERGFXD_CONF="$tmp/supergfxd-hybrid.conf" PATH="$hint_bin:$ROOT/bin:$PATH" \
    bash "$ROOT/bin/omarchy-launch-battlenet" 2>&1 | cat >"$tmp/bnet.out"
  updates=$(grep -F -- "-r 7 " "$tmp/bnet-events" | grep -Fc "$progress_body" || true)
  if (( closed )); then
    (( updates == 0 )) || fail "Battle.net launch does not reopen a closed download notification" "$(cat "$tmp/bnet-events")"
  else
    (( updates == 1 )) || fail "Battle.net launch shows runtime download progress" "$(cat "$tmp/bnet-events")"
  fi
done
pass "Battle.net launch shows runtime download progress until the notification is closed"
