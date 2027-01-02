echo "Show the boot menu again on dual-boot systems the quiet-boot migration hid it from"

# The marker records completion even when 1791898365 made no edit.
# Its timeout and quiet lines can also match a user's own settings.
marker="${OMARCHY_MIGRATION_STATE:-$HOME/.local/state/omarchy/migrations}/1791898365.sh"
[[ -f $marker ]] || exit 0

limine_conf="${OMARCHY_LIMINE_CONF:-}"
if [[ -z $limine_conf ]]; then
  esp=""
  if [[ -r /etc/default/limine ]]; then
    esp=$(sed -n 's/^ESP_PATH=["'\'']\?\([^"'\'']*\).*/\1/p' /etc/default/limine | tail -n 1)
  fi
  limine_conf="${esp:-/boot}/limine.conf"
fi

# Serialize with limine-snapper-sync so an entry added during the update survives.
sudo flock /run/lock/boot-partition.lock bash -euo pipefail -s -- "$limine_conf" <<'ROOT'
conf=$1
[[ -f $conf ]] || exit 0

# Changing an enrolled menu alone would invalidate the checksum in the EFI binary.
if [[ -f /etc/default/limine ]]; then
  enroll=$(sed -nE 's/^[[:space:]]*ENABLE_ENROLL_LIMINE_CONFIG[[:space:]]*=[[:space:]]*//p' /etc/default/limine | tail -n 1)
  if [[ ${enroll//\"/} == "yes" ]]; then
    echo "Leaving the enrolled Limine menu unchanged"
    exit 0
  fi
fi

# Pass only line numbers to sed so it can replace the menu in one rename.
edits=$(awk '
  { line = tolower($0) }
  /^\/[^/]/ {
    entry = line
    sub(/^\/\+?/, "", entry)
    fallback = entry ~ /^efi fallback[[:space:]]*$/
    if (!fallback && entry !~ /^(omarchy|snapshots)([[:space:]]|$)/) other = 1
  }
  !fallback && line ~ /^[[:space:]]*((image_)?path:.*bootmgfw\.efi|protocol:[[:space:]]*(efi_)?chainload[[:space:]]*$)/ { other = 1 }
  timeout && $0 == "quiet: yes" { edits = edits NR "d;" }
  { timeout = line ~ /^[[:space:]]*timeout:/ }
  END { if (other) print edits }
' "$conf")

if [[ -n $edits ]]; then
  sed -i "$edits" "$conf"
  echo "Dual-boot system detected; the boot menu is visible again"
fi
ROOT
