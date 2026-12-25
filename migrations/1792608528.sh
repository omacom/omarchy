echo "Reclaim pre-4.0 user-owned Plymouth and SDDM theme directories"

# The 3.7 and 3.8 Plymouth publisher copied its staging directory with cp -a.
# Existing installs can still have user-owned assets in the system theme.

plymouth_theme=/usr/share/plymouth/themes/omarchy
sddm_theme=/usr/share/sddm/themes/omarchy

as_root() {
  if (( EUID == 0 )); then
    "$@"
  else
    sudo "$@"
  fi
}

# Symlinks are not ours to chown (would retarget whatever they point at).
# Missing paths are fine — a fresh package install owns them correctly.
reclaim_theme_directory() {
  local path=$1
  shift
  local uid mode asset file replacement file_mode

  if [[ -L $path ]]; then
    echo "  Leaving $path alone (symlink)."
    return 0
  fi

  if [[ ! -d $path ]]; then
    return 0
  fi

  uid=$(stat -c %u -- "$path") || return 1
  mode=$(stat -c %a -- "$path") || return 1

  # Set the mode first so an interrupted repair still has a non-root owner on retry.
  if (( uid != 0 )); then
    echo "  Repairing $path (was uid=$uid mode=$mode)"
    as_root chmod 755 -- "$path"
    as_root chown root:root -- "$path"
  elif [[ $mode != "755" ]]; then
    # Leave administrator-managed directories and their contents alone.
    return 0
  fi

  for asset in "$@"; do
    file="$path/$asset"
    [[ -f $file && ! -L $file ]] || continue
    uid=$(stat -c %u -- "$file")
    file_mode=$(stat -c %a -- "$file")
    (( uid != 0 || (8#$file_mode & 8#022) )) || continue

    # Root-owned theme data must never inherit execute or special mode bits.
    if [[ $file_mode == "600" ]]; then
      file_mode=644
    else
      printf -v file_mode '%o' $(( 8#$file_mode & 8#644 ))
    fi

    # Replacing the inode also retires any open write descriptors.
    echo "  Replacing $file with a root-owned copy"
    replacement=$(as_root mktemp -- "$path/.${file##*/}.omarchy-new.XXXXXX")
    as_root install -o root -g root -m "$file_mode" -T -- "$file" "$replacement"
    as_root mv -fT -- "$replacement" "$file"
  done
}

reclaim_theme_directory "$plymouth_theme" omarchy.plymouth omarchy.script logo.png bullet.png entry.png lock.png progress_bar.png progress_box.png preview-unlock.png shutdown.png
reclaim_theme_directory "$sddm_theme" Main.qml logo.png bullet.png entry.png lock.png entry-failed.png lock-failed.png
