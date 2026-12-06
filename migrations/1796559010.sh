echo "Take the GPU memory raise back from machines with a discrete AMD GPU"

# See omarchy-apply-gpu-memory, which raised the cap for any AMD GPU and now
# takes it back where a discrete card shares it. The cap is a kernel option, so
# taking it back rebuilds the boot image and applies from the next boot.

# Written before the group goes and removed only after the rebuild: once the
# group is gone, it no longer shows that a rebuild is owed, so a retry after a
# failed rebuild goes by this instead.
owed_marker=/var/lib/omarchy/migrations/1796559010-owed

if [[ ! -e $owed_marker ]]; then
  current=$(omarchy-boot-cmdline get amd-gpu-memory)
  if [[ -z $current ]]; then
    exit 0
  fi

  # Whether the helper would take it back, asked without root by running it
  # over a scratch copy of the group. One it keeps, or can't judge while a GPU
  # has no driver, needs nothing here.
  scratch=$(mktemp -d)
  trap 'rm -rf "$scratch"' EXIT
  OMARCHY_BOOT_LIMINE_DROPINS=$scratch/limine OMARCHY_BOOT_CMDLINE_DIR=$scratch/cmdline omarchy-boot-cmdline set amd-gpu-memory "$current"
  OMARCHY_AMD_GPU_MEMORY_CONF=$scratch/limine/amd-gpu-memory.conf OMARCHY_BOOT_CMDLINE_DIR=$scratch/cmdline \
    omarchy-apply-gpu-memory >/dev/null
  if [[ -n $(OMARCHY_BOOT_LIMINE_DROPINS=$scratch/limine OMARCHY_BOOT_CMDLINE_DIR=$scratch/cmdline omarchy-boot-cmdline get amd-gpu-memory) ]]; then
    exit 0
  fi

  sudo install -Dm644 /dev/null "$owed_marker"
fi

sudo env PATH="$PATH" omarchy-apply-gpu-memory

if ! sudo omarchy-boot-rebuild; then
  echo "A boot image was not rebuilt. Fix the error above, then run omarchy-migrate again before rebooting." >&2
  exit 1
fi

omarchy-state set reboot-required
sudo rm -f "$owed_marker"
