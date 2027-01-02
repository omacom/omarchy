# Apply the ported CachyOS chwd virtual-machine GPU profiles (virtualbox,
# vmware, qemu, and the fallback profile for an unrecognized virtual display)
# through Omarchy's profile engine (install/helpers/chwd_profile_engine,
# GPL-3.0-only; see NOTICE.md).
#
# The engine matches each display device by vendor, class and the VM reported
# by systemd-detect-virt --vm, and queues the profile through omarchy-pkg-add.
#
# Only the VM guest profiles belong to this leaf: vendor GPU profiles
# (nvidia-open-dkms / nvidia-dkms-580xx / intel / amd) are owned by their own
# hardware leaves, which pass --omit-lib32 and enforce policies such as the
# x86-only 580xx check. Filtering them out here keeps a passed-through NVIDIA
# GPU in a KVM guest from being applied a second time without --omit-lib32.
#
# virtualbox-guest-utils is not packaged for arch/ALARM aarch64, and
# VirtualBox has no aarch64 Linux guest, so the virtualbox profile is only
# applied on x86. The vmware profile stays available on aarch64 for its
# cross-architecture vulkan-swrast package; its x86-only guest tools and
# service are gated inside the profile hook.

if omarchy-hw-vm; then
  engine_cli="${OMARCHY_PATH:?}/install/helpers/chwd_profile_engine/cli.py"
  if ! plan_json=$(
    python3 "$engine_cli" plan --autoconfigure --class 03 --force --json
  ); then
    exit 1
  fi
  allowed_profiles="vmware qemu fallback"
  if omarchy-hw-x86; then
    allowed_profiles="virtualbox $allowed_profiles"
  fi
  mapfile -t selected_profiles < <(
    python3 -c 'import json, sys
allowed = set(sys.argv[1].split())
data = json.load(sys.stdin)
for profile in data.get("profiles", []):
    if profile["name"] in allowed and profile.get("packages"):
        print(profile["name"])
' "$allowed_profiles" <<<"$plan_json"
  )
  for profile in "${selected_profiles[@]}"; do
    [[ -n $profile ]] || continue
    OMARCHY_PKG_DEFER=1 python3 "$engine_cli" apply --profile "$profile" || exit 1
  done
fi
