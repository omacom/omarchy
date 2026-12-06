echo "Remove stale ACPI RTC alarm drop-ins left by s2idle hibernation setup"

# Match only the exact contents written by the original Limine setup and the
# boot command-line helper, so administrator-edited drop-ins stay in place.
limine_drop_in="${OMARCHY_BOOT_LIMINE_DROPINS:-/etc/limine-entry-tool.d}/rtc-alarm.conf"
cmdline_drop_in="${OMARCHY_BOOT_CMDLINE_DIR:-/etc/cmdline.d}/rtc-alarm.conf"
rebuild_pending=/var/lib/omarchy/rtc-alarm-rebuild

drop_in_hash() {
  local directory=${1%/*}

  if [[ -f $1 && ! -L $1 && -r $1 ]]; then
    sha256sum <"$1"
  elif [[ -f $1 && ! -L $1 ]] || [[ -d $directory && ! -x $directory ]]; then
    sudo bash -c 'if [[ -f $1 && ! -L $1 ]]; then sha256sum <"$1"; fi' bash "$1"
  fi
}

remove_limine=false
remove_systemd_boot=false
to_remove=()

limine_hash=$(drop_in_hash "$limine_drop_in")
case ${limine_hash%% *} in
  c9469cd9ba4c0f74f8ce6fe4afeac4414741a3536ce8693838047f15487fd1c8 | c993ec82ac4b1345b488f118f48b6f7dd3710b879fbc7d486260d46dcf206839)
    remove_limine=true
    to_remove+=("$limine_drop_in")
    ;;
esac

cmdline_hash=$(drop_in_hash "$cmdline_drop_in")
if [[ ${cmdline_hash%% *} == "56a1329472699d3dd709ed475c7e3cfd2d832ee298fe704a56cf9aa38cc57be3" ]]; then
  remove_systemd_boot=true
  to_remove+=("$cmdline_drop_in")
fi

if ((${#to_remove[@]})); then
  backends=$(sudo omarchy-boot-backend --managed)
  if { $remove_limine && grep -qx 'limine' <<<"$backends"; } ||
    { $remove_systemd_boot && grep -qx 'systemd-boot' <<<"$backends"; }; then
    # A failed or interrupted rebuild must stay pending after the drop-ins are gone.
    sudo install -Dm644 /dev/null "$rebuild_pending"
  fi

  printf 'Removing stale ACPI RTC alarm drop-in (%s)\n' "${to_remove[@]}"
  sudo rm -f -- "${to_remove[@]}"
fi

pending=""
marker_directory=${rebuild_pending%/*}
if [[ -f $rebuild_pending ]]; then
  pending=yes
elif [[ -d $marker_directory && ! -x $marker_directory ]]; then
  pending=$(sudo bash -c 'if [[ -f $1 ]]; then echo yes; fi' bash "$rebuild_pending")
fi

if [[ $pending == "yes" ]]; then
  if ! sudo omarchy-boot-rebuild; then
    echo "Could not rebuild boot images after removing the RTC override. Fix the error above and run omarchy-migrate again before rebooting." >&2
    exit 1
  fi
  omarchy-state set reboot-required
  sudo rm -f -- "$rebuild_pending"
fi
