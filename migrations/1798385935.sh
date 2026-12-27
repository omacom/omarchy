echo "Show the boot menu again on dual-boot systems the quiet-boot migration hid it from"

# Migration 1791898365 originally added `quiet: yes` to limine.conf even on
# dual-boot systems, hiding the menu that picks between OSes. Its guards now
# skip dual-boot configs, but anyone it already ran for has a completion
# marker, so those guards never execute again. This migration repairs the
# affected installs: on a dual-boot config, it removes the `quiet: yes` line
# that migration appended directly after a `timeout:` line. That placement is
# the exact artifact its sed produced, so a quiet setting the user wrote
# somewhere else, or on a single-boot machine where quiet is the intended
# default, is left alone. Users who never ran 1791898365 have no marker and
# skip this too, since their quiet line, if any, is their own.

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

if [[ ! -f $limine_conf ]]; then
  # Same unreadable-ESP handling as 1791898365: authorize by running a command
  # rather than sudo -v, and a denied prompt leaves this migration pending.
  sudo true
  sudo test -f "$limine_conf" || exit 0
fi

if ! sudo grep -Eqi '(bootmgfw\.efi|efi_chainload|chainload)' "$limine_conf" &&
  ! sudo grep -E '^/[^/+]' "$limine_conf" | grep -Eviq '^/Omarchy([[:space:]]|$)' &&
  ! sudo grep -E '^/\+' "$limine_conf" | grep -Eviq '^/\+Omarchy([[:space:]]|$)'; then
  # Single-boot: quiet until a key is pressed is the intended default.
  exit 0
fi

# Delete a line that is exactly `quiet: yes` directly after a `timeout:` line,
# the shape 1791898365's `a quiet: yes` append created. Anything else stays.
tmp=$(mktemp)
trap 'rm -f "$tmp"' EXIT
if sudo awk '
  tolower(prev) ~ /^[[:space:]]*timeout:/ && $0 == "quiet: yes" { removed = 1; prev = $0; next }
  { print; prev = $0 }
  END { exit removed ? 0 : 1 }
' "$limine_conf" >"$tmp"; then
  sudo cp "$tmp" "$limine_conf"
  echo "Dual-boot system detected; the boot menu is visible again"
fi
