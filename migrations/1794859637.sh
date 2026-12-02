echo "Take the T2 Mac packages from the Omarchy repository"

# Omarchy builds linux-t2 and the T2 support packages in its own repository
# now, so the extra repository T2 installs used to add is no longer needed.
# Done once per machine; other users find the marker.
marker="${OMARCHY_T2_REPO_MARKER:-/var/lib/omarchy/migrations/1794859637}"
[[ ! -e $marker ]] || exit 0

pacman_conf=/etc/pacman.conf
old_repo=arch-mact2
t2_packages=(linux-t2 linux-t2-headers apple-t2-audio-config apple-bcm-firmware-fetcher t2fanrd)

repos=$(pacman-conf --repo-list)
grep -qx "$old_repo" <<<"$repos" || exit 0

# Every installed T2 package must come from [omarchy]. Reinstall them from
# there by name first, while the old repository is still configured, so a
# failed transaction leaves this migration pending with nothing removed.
targets=()
for pkg in "${t2_packages[@]}"; do
  # pacman -Q also answers for a package that only provides the name, like
  # t2bce_audio-alsa-ucm-conf for apple-t2-audio-config; leave those alone.
  [[ $(pacman -Qq -- "$pkg" 2>/dev/null) == "$pkg" ]] || continue
  if ! pacman -Si "omarchy/$pkg" &>/dev/null; then
    echo "omarchy/$pkg is not available on this channel yet; leaving the $old_repo repository in place" >&2
    exit 1
  fi
  targets+=("omarchy/$pkg")
done
if (( ${#targets[@]} )); then
  sudo pacman -S --noconfirm "${targets[@]}"
fi

# The section can sit in pacman.conf or in a file it includes, as the
# pre-refresh-pacman sample hook sets up with /etc/pacman.d/custom-repos.conf.
# Read headers the way pacman does: trimmed of whitespace and carriage
# returns, a line in brackets starts a section.
header_awk='{ header = $0; gsub(/^[[:space:]]+|[[:space:]]+$/, "", header) }'

conf_files=("$pacman_conf")
declare -A seen=(["$pacman_conf"]=1)
for (( i = 0; i < ${#conf_files[@]}; i++ )); do
  while IFS= read -r pattern; do
    while IFS= read -r file; do
      [[ -f $file && -z ${seen[$file]:-} ]] || continue
      seen[$file]=1
      conf_files+=("$file")
    done < <(compgen -G "$pattern" || true)
  done < <(awk '
    { sub(/#.*/, "") }
    /^[[:space:]]*Include[[:space:]]*=/ { sub(/^[^=]*=[[:space:]]*/, ""); sub(/[[:space:]]+$/, ""); print }
  ' "${conf_files[i]}")
done

holders=()
for file in "${conf_files[@]}"; do
  if awk -v want="[$old_repo]" "$header_awk"' header == want { found = 1 } END { exit !found }' "$file"; then
    holders+=("$file")
  fi
done

# Back up each file where no Include glob can reach it, then swap in the
# rewritten files, keeping each original to put back when pacman still lists
# the repository afterwards.
backup_dir=/var/lib/omarchy/t2-repo-backup
originals=()
for file in "${holders[@]}"; do
  if [[ ! -e $backup_dir$file ]]; then
    sudo install -d "$backup_dir$(dirname "$file")"
    sudo cp -p "$file" "$backup_dir$file"
  fi
  original=$(sudo mktemp)
  sudo cp -p "$file" "$original"
  originals+=("$original")
  new_file=$(sudo mktemp "$file.XXXXXX")
  sudo chmod --reference="$file" "$new_file"
  sudo awk -v drop="[$old_repo]" "$header_awk"'
    header ~ /^\[.*\]$/ { skip = (header == drop) }
    !skip
  ' "$file" | sudo tee "$new_file" >/dev/null
  sudo mv -f "$new_file" "$file"
done

expected=$(grep -vx "$old_repo" <<<"$repos")
if [[ $(pacman-conf --repo-list) != "$expected" ]]; then
  for (( i = 0; i < ${#holders[@]}; i++ )); do
    sudo mv -f "${originals[i]}" "${holders[i]}"
  done
  echo "Could not remove [$old_repo] from ${conf_files[*]} by itself; remove it by hand and rerun omarchy-migrate" >&2
  exit 1
fi

sudo rm -f "${originals[@]}"
sudo install -Dm644 /dev/null "$marker"
