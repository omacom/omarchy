echo "Remove the installer limine hook that overwrites a signed limine_x64.efi"

# The ISO dropped /etc/pacman.d/hooks/99-omarchy-limine.hook. On UEFI that hook
# copies unsigned BOOTX64.EFI over the just-signed binary after limine-install,
# so a limine-only update fails the next Secure Boot (#10945). BIOS installs use
# the same filename for a bios-install / limine-bios.sys deploy — leave that
# variant alone. limine's 80-limine-efi-deploy.hook already deploys and signs
# the UEFI path correctly.

hook="${OMARCHY_LIMINE_PACMAN_HOOK:-/etc/pacman.d/hooks/99-omarchy-limine.hook}"
efi="${OMARCHY_LIMINE_EFI:-/boot/EFI/limine/limine_x64.efi}"

# Avoid deferring on sudo when there is nothing to repair.
if [[ ! -e $hook ]]; then
  if ! omarchy-cmd-present sbctl; then
    exit 0
  fi
  efi_dir=$(dirname "$efi")
  if [[ -d $efi_dir && -r $efi_dir && ! -e $efi ]]; then
    exit 0
  fi
fi

# A non-wheel user can never authorize the repair, so leave it to a wheel user
# rather than deferring this migration forever.
(( EUID == 0 )) || [[ " $(id -nG) " == *" wheel "* ]] || exit 0

# Migrations must never prompt for sudo. Without a cached ticket, defer (75):
# the migration stays pending and runs once omarchy update has authorized,
# like migrations/1795943076.sh.
if (( EUID != 0 )) && ! sudo -n true 2>/dev/null; then
  echo "Waiting for sudo authorization to repair Limine hook. Run omarchy update as a wheel user."
  exit 75
fi

as_root() {
  if (( EUID == 0 )); then
    "$@"
  else
    sudo -n "$@"
  fi
}

# Only the overwrite itself counts: a comment, or a copy of the signed binary to
# the fallback path, mentions the same file. pacman reads only *.hook, so the
# renamed file keeps anything an administrator added without running it.
if [[ -e $hook ]]; then
  grep_status=0
  as_root grep -Eq '^[[:space:]]*Exec[[:space:]]*=.*cp[^;&|]*BOOTX64\.EFI[^;&|]*limine_x64\.efi' "$hook" || grep_status=$?
  # grep exits 1 when the overwrite is absent. Any other failure is a denied
  # or broken read, and treating that as "no match" would mark the migration
  # complete with the ISO hook still active.
  if (( grep_status == 0 )); then
    as_root mv -f -- "$hook" "$hook.omarchy-disabled"
  elif (( grep_status != 1 )); then
    echo "Could not read $hook; will retry on the next update." >&2
    exit 75
  fi
fi

# Re-sign if sbctl is present. On a root-only ESP the invoking user cannot
# see the file; probe and sign as root.
if omarchy-cmd-present sbctl && as_root test -f "$efi"; then
  if ! as_root sbctl sign -s "$efi" >/dev/null 2>&1; then
    if as_root sbctl status --json 2>/dev/null | grep -Eq '"installed"[[:space:]]*:[[:space:]]*true'; then
      # Local keys exist but signing failed. Under Secure Boot an unsigned
      # binary will not boot, so stay pending and retry.
      secure_boot="${OMARCHY_SECURE_BOOT_VAR:-/sys/firmware/efi/efivars/SecureBoot-8be4df61-93ca-11d2-aa0d-00e098032b8c}"
      if [[ -r $secure_boot && $(od -An -t u1 -j4 -N1 "$secure_boot" | tr -d ' ') == "1" ]]; then
        echo "Could not sign $efi with Secure Boot enabled" >&2
        exit 1
      fi
    else
      # No local sbctl keys: the loader was signed with a separately enrolled
      # key, which this machine cannot reproduce. It booted the loader to get
      # here, so leave the valid binary alone instead of blocking every later
      # migration on keys that normal updates never create.
      echo "No local sbctl signing keys; leaving $efi as-is" >&2
    fi
  fi
fi
