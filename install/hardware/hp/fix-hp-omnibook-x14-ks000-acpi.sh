# Work around the HP OmniBook X Laptop 14-ks000 (board 8F22) AMI BIOS F.06
# ACPI DSDT buffer overrun in \_SB.FFA0.RBUF (#18112).
#
# BIOS F.06 allocates a 64-byte (512-bit, Buffer (0x40)) FF-A EC transport
# buffer, then declares CreateField (BUFF, 0xD0, 0x0190, DATA) (208 + 400 =
# 608 bits > 512 bits). Linux ACPICA aborts with AE_AML_BUFFER_LIMIT, breaking
# BAT0, ADP1, FAN0, and LID0.
#
# Patch the live machine's own DSDT only when it matches HPQOEM / 8F22 OEM
# revision 0x01072009 (F.06) and contains exactly one matching CreateField
# sequence, replace it with Noops (keeping every table offset and the sleep
# methods intact), bump OEM revision to 0x0107200A, and install an early
# CPIO override whose basename stays within Linux's 18-char
# MAX_CPIO_FILE_NAME.

# Pin paths when running as root so a dev-linked checkout cannot redirect
# system firmware or initcpio writes.
if (( EUID == 0 )); then
  dmi_dir=/sys/class/dmi/id
  dsdt_src=/sys/firmware/acpi/tables/DSDT
  override_dir=/etc/initcpio/acpi_override
  mkinitcpio_dir=/etc/mkinitcpio.conf.d
  lockdown_path=/sys/kernel/security/lockdown
else
  dmi_dir=${OMARCHY_HP_8F22_DMI_DIR:-/sys/class/dmi/id}
  dsdt_src=${OMARCHY_HP_8F22_DSDT:-/sys/firmware/acpi/tables/DSDT}
  override_dir=${OMARCHY_HP_8F22_OVERRIDE_DIR:-/etc/initcpio/acpi_override}
  mkinitcpio_dir=${OMARCHY_MKINITCPIO_CONF_DIR:-/etc/mkinitcpio.conf.d}
  lockdown_path=${OMARCHY_HP_8F22_LOCKDOWN_PATH:-/sys/kernel/security/lockdown}
fi

if omarchy-hw-aarch64-n1x &&
  [[ -r $dmi_dir/sys_vendor && $(<"$dmi_dir/sys_vendor") == "HP" ]] &&
  [[ -r $dmi_dir/board_name && $(<"$dmi_dir/board_name") == "8F22" ]]; then
  override_aml=$override_dir/dsdt_hp_8f22.aml
  mkinitcpio_conf=$mkinitcpio_dir/zz-omarchy-hp-8f22-acpi.conf
  bios_version=""
  [[ -r $dmi_dir/bios_version ]] && bios_version=$(<"$dmi_dir/bios_version")

  if [[ $bios_version == "F.06" && -r $dsdt_src ]]; then
    if [[ -r $lockdown_path ]] && grep -qE '\[(integrity|confidentiality)\]' "$lockdown_path" 2>/dev/null; then
      echo "Skipping HP OmniBook X 14-ks000 (8F22) F.06 ACPI DSDT override: kernel lockdown is active (Secure Boot blocks initramfs ACPI table overrides)." >&2
      return 0
    fi

    mkdir -p "$override_dir" "$mkinitcpio_dir"
    py_status=0
    python3 - "$dsdt_src" "$override_aml" "$mkinitcpio_conf" <<'PY' || py_status=$?
import os
import pathlib
import struct
import sys
import tempfile

src = pathlib.Path(sys.argv[1])
dst = pathlib.Path(sys.argv[2])
data = bytearray(src.read_bytes())

if len(data) < 36 or data[0:4] != b"DSDT":
    sys.exit(2)

oem_id = bytes(data[10:16])
oem_table_id = bytes(data[16:24])
oem_rev = struct.unpack_from("<I", data, 24)[0]

if oem_id != b"HPQOEM" or oem_table_id != b"8F22    ":
    sys.exit(2)

broken = bytes.fromhex("5b13425546460ad00b900144415441")

patched = b"\xa3" * len(broken)
if oem_rev == 0x01072009 and data.count(broken) == 1:
    data = data.replace(broken, patched)
    struct.pack_into("<I", data, 24, 0x0107200A)
    data[9] = 0
    data[9] = (-sum(data)) & 0xFF
elif oem_rev == 0x0107200A and patched in data and broken not in data and sum(data) % 256 == 0:
    # Recover an interrupted cleanup from the booted table without adopting a manual override.
    conf = pathlib.Path(sys.argv[3])
    if dst.is_file() and conf.is_file() and dst.read_bytes() == data:
        sys.exit(2)
    if not (conf.is_file() or dst.is_file() or dst.with_suffix(".aml.disabled").is_file()):
        sys.exit(2)
else:
    sys.exit(2)

fd, tmp_name = tempfile.mkstemp(prefix=".dsdt_hp_8f22.aml.", dir=dst.parent)
try:
    with os.fdopen(fd, "wb") as fh:
        fh.write(data)
    os.chmod(tmp_name, 0o644)
    os.replace(tmp_name, dst)
except BaseException:
    if os.path.exists(tmp_name):
        os.unlink(tmp_name)
    raise
PY
    if (( py_status == 0 )); then
      staged_conf=$(mktemp "$mkinitcpio_dir/.zz-omarchy-hp-8f22-acpi.conf.XXXXXX")
      cat >"$staged_conf" <<'CONF'
# HP OmniBook X 14-ks000 (8F22) BIOS F.06 DSDT \_SB.FFA0.RBUF AML buffer fix;
# see install/hardware/hp/fix-hp-omnibook-x14-ks000-acpi.sh.
if [[ -r /sys/class/dmi/id/sys_vendor && $(</sys/class/dmi/id/sys_vendor) == "HP" &&
  -r /sys/class/dmi/id/board_name && $(</sys/class/dmi/id/board_name) == "8F22" &&
  -r /sys/class/dmi/id/bios_version && $(</sys/class/dmi/id/bios_version) == "F.06" &&
  -f /etc/initcpio/acpi_override/dsdt_hp_8f22.aml &&
  -f /usr/lib/initcpio/install/acpi_override &&
  " ${HOOKS[*]:-} " != *" acpi_override "* ]]; then
  HOOKS+=(acpi_override)
fi
CONF
      chmod 0644 "$staged_conf"
      mv -f "$staged_conf" "$mkinitcpio_conf"
      rm -f "$override_aml.disabled"
    elif (( py_status != 2 )); then
      return "$py_status"
    fi
  elif [[ -n $bios_version && $bios_version != "F.06" ]]; then
    # Invalidate the migration before a rebuild can remove the fix from any image.
    if (( EUID == 0 )); then
      rm -f /var/lib/omarchy/migrations/1798141600-done
    fi
    # Keep the table outside the hook's *.aml glob until the old image is replaced.
    if [[ -f $override_aml ]]; then
      mv -f "$override_aml" "$override_aml.disabled"
    fi
    if [[ -f $override_aml.disabled || -f $mkinitcpio_conf ]]; then
      backends=$(omarchy-boot-backend --managed)
      if [[ -z $backends || $backends == "none" ]]; then
        echo "Cannot retire the HP 8F22 override without a managed boot loader. Restore it and rerun hardware setup." >&2
        return 1
      fi
      omarchy-boot-rebuild
      rm -f "$override_aml.disabled" "$mkinitcpio_conf"
    fi
  fi
fi
