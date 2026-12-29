echo "Switch Btrfs fstab mounts to noatime and compress=zstd:1"

[[ -r /etc/fstab ]] || exit 0
fstab=$(readlink -f /etc/fstab)

tmp=$(mktemp)
staged=""
trap 'rm -f "$tmp"; [[ -z $staged || ! -e $staged ]] || sudo rm -f "$staged"' EXIT

awk '
  !/^[[:space:]]*#/ && match($0, /^([[:space:]]*[^[:space:]]+[[:space:]]+[^[:space:]]+[[:space:]]+btrfs[[:space:]]+)([^[:space:]]+)(.*)$/, m) {
    opts = "," m[2] ","
    if (opts !~ /,r?bind,/) {
      if (opts !~ /,(atime|strictatime|lazytime|nodiratime|diratime),/) {
        while (gsub(/,relatime,/, ",noatime,", opts)) {}
      }
      while (gsub(/,compress=zstd(:3)?,/, ",compress=zstd:1,", opts)) {}
      sub(/^,/, "", opts)
      sub(/,$/, "", opts)
      print m[1] opts m[3]
      next
    }
  }
  { print }
' "$fstab" >"$tmp"

if ! cmp -s "$tmp" "$fstab"; then
  staged=$(sudo mktemp "$(dirname "$fstab")/.fstab.XXXXXX")
  sudo cp --preserve=mode,ownership "$fstab" "$staged"
  sudo tee "$staged" <"$tmp" >/dev/null
  sudo mv -f "$staged" "$fstab"
fi
