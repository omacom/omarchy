echo "Switch Btrfs fstab mounts to noatime and compress=zstd:1"

[[ -r /etc/fstab && -s /etc/fstab ]] || exit 0
fstab=$(readlink -f /etc/fstab) || exit 1

tmp=$(mktemp) || exit 1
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
' "$fstab" >"$tmp" || exit 1

[[ -s $tmp ]] || {
  echo "Refusing to replace $fstab with empty output" >&2
  exit 1
}

if cmp -s "$tmp" "$fstab"; then
  exit 0
else
  cmp_status=$?
  (( cmp_status == 1 )) || exit "$cmp_status"
fi

staged=$(sudo mktemp "$(dirname "$fstab")/.fstab.XXXXXX") || exit 1
sudo cp --preserve=mode,ownership "$fstab" "$staged" || exit 1
sudo tee "$staged" <"$tmp" >/dev/null || exit 1
if [[ ! -s $staged ]] || ! cmp -s "$tmp" "$staged"; then
  echo "Refusing to replace $fstab: staged file does not match rewritten output" >&2
  exit 1
fi
sudo mv -f "$staged" "$fstab"
