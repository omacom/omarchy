echo "Move Files (Folio) pinned folders to Folio's own bookmarks file"

config_dir="${XDG_CONFIG_HOME:-$HOME/.config}"
gtk_bookmarks="$config_dir/gtk-3.0/bookmarks"
folio_bookmarks="$config_dir/folio/bookmarks.json"

# Already migrated or Folio already created its own bookmarks.
if [[ -e $folio_bookmarks || -L $folio_bookmarks ]]; then
  exit 0
fi

# Nothing to migrate when there are no GTK bookmarks.
if [[ ! -f $gtk_bookmarks || ! -r $gtk_bookmarks ]]; then
  exit 0
fi

# Wait until the installed Folio package actually reads bookmarks.json, so an
# older Folio still writing to GTK bookmarks doesn't get snapshotted too early.
# During a Quattro upgrade, leave it to Folio's built-in first-launch import
# rather than deferring and blocking the upgrade.
folio_bin=$(command -v folio 2>/dev/null || true)
[[ -n $folio_bin && -r $folio_bin ]] || exit 0
if ! grep -Faq '/folio/bookmarks.json' "$folio_bin"; then
  if [[ ${OMARCHY_UPGRADE_TO_QUATTRO_LIVE:-0} == "1" ]]; then
    exit 0
  fi
  echo "Waiting for a Folio release that stores pins in bookmarks.json" >&2
  exit 75
fi

# If an older Folio window is still running from before the package upgrade,
# let the upgraded Folio import GTK bookmarks on its next launch so pins edited
# in the open window aren't lost to an early snapshot.
while read -r pid; do
  if [[ -r /proc/$pid/exe ]] && ! grep -Faq '/folio/bookmarks.json' "/proc/$pid/exe" 2>/dev/null; then
    exit 0
  fi
done < <(pgrep -u "$UID" -x folio 2>/dev/null || true)

mkdir -p "$(dirname "$folio_bookmarks")"
tmp=$(mktemp "$folio_bookmarks.XXXXXX")
trap 'rm -f "$tmp"' EXIT

# Copy valid bookmark entries (local pins and remote URIs used by plugins)
# into Folio's JSON schema while leaving GTK's bookmarks file untouched.
python3 - "$gtk_bookmarks" >"$tmp" <<'PY'
import ipaddress
import json
import re
import sys
from urllib.parse import urlsplit

def valid_uri(uri: str) -> bool:
    if not uri or any(ord(c) < 0x20 or ord(c) == 0x7F or c == " " for c in uri):
        return False
    try:
        parts = urlsplit(uri)
    except ValueError:
        return False
    if not parts.scheme or not parts.scheme[0].isalpha():
        return False
    if parts.scheme == "file":
        return parts.netloc in ("", "localhost") and parts.path.startswith("/")
    if not parts.netloc:
        return False
    try:
        _ = parts.port
    except ValueError:
        return False
    host = parts.hostname
    if not host:
        return False
    if "[" in parts.netloc or "]" in parts.netloc:
        try:
            ipaddress.ip_address(host)
        except ValueError:
            return False
    return True

def dedupe_key(uri: str) -> str:
    if uri.startswith("file:///"):
        rest = re.sub(r"/+", "/", uri[8:]).rstrip("/")
        return "file:///" + rest
    return uri

seen = set()
items = []
with open(sys.argv[1], "r", encoding="utf-8", errors="replace") as fh:
    for raw in fh:
        line = raw.rstrip("\r\n").lstrip(" \t")
        if not line:
            continue
        if " " in line:
            uri, rest = line.split(" ", 1)
            label = rest.strip()
        else:
            uri = line.strip()
            label = ""
        if not valid_uri(uri):
            continue
        key = dedupe_key(uri)
        if key in seen:
            continue
        seen.add(key)
        items.append({"uri": uri, "label": label})

json.dump(items, sys.stdout, indent=4, ensure_ascii=False)
sys.stdout.write("\n")
PY

# Publish atomically without replacing a file Folio created concurrently.
if ! ln "$tmp" "$folio_bookmarks" 2>/dev/null; then
  [[ -e $folio_bookmarks || -L $folio_bookmarks ]] || exit 1
fi
rm -f "$tmp"
trap - EXIT
