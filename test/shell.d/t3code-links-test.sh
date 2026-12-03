#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

export HOME="$tmp_dir/home"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_DIRS="$tmp_dir/system-data"
export XDG_CONFIG_DIRS="$tmp_dir/system-config"
export LC_ALL=C

applications="$XDG_DATA_HOME/applications"
appimage="$XDG_DATA_HOME/t3code/T3-Code.AppImage"
handler="$applications/com.t3tools.T3Code.desktop"
launcher="$applications/t3code.desktop"
mkdir -p "$applications" "$XDG_CONFIG_HOME" "${appimage%/*}"
install -m755 /dev/null "$appimage"

write_launcher() {
  cat >"$launcher" <<EOF
[Desktop Entry]
Type=Application
Name=T3 Code
Exec="$appimage" %U
TryExec=$appimage
MimeType=x-scheme-handler/t3code;x-scheme-handler/t3code-dev;
EOF
}

registration="$ROOT/bin/omarchy-t3code-register-links"
write_launcher
"$registration"
[[ $(xdg-mime query default x-scheme-handler/t3code) == com.t3tools.T3Code.desktop ]] ||
  fail "T3 Code links resolve before the first launch"
[[ $(xdg-mime query default x-scheme-handler/t3code-dev) == t3code.desktop ]] ||
  fail "The launcher retains the development link scheme"
desktop-file-validate "$handler" "$launcher"
pass "T3 Code links resolve before the first launch"

# Simulate T3 Code registering its handler on launch, then an upgrade from
# a launcher that still advertises both schemes.
sed -i 's/^Name=.*/Name=T3 Code (Nightly)/' "$handler"
cp "$handler" "$tmp_dir/handler.desktop"
write_launcher
update-desktop-database "$applications"
grep -Fqx $'\tt3code.desktop' <<<"$(gio mime x-scheme-handler/t3code)" ||
  fail "The old launcher is offered for sign-in links"
"$registration"
cmp "$handler" "$tmp_dir/handler.desktop" || fail "Keep T3 Code's own registration"
if grep -Fqx $'\tt3code.desktop' <<<"$(gio mime x-scheme-handler/t3code)"; then
  fail "GIO still offers the launcher as a second handler for T3 Code sign-in links"
fi
pass "T3 Code sign-in links have one handler after upgrade"

desktop-file-edit --set-key=Exec --set-value='/usr/lib/t3code-nightly/t3code %U' "$handler"
write_launcher
update-desktop-database "$applications"
"$registration"
if ! python - "$appimage" <<'PYTHON'
import sys

from gi.repository import Gio, GLib

handler = Gio.AppInfo.get_default_for_uri_scheme("t3code")
assert handler is not None
assert handler.get_id() == "com.t3tools.T3Code.desktop"
assert GLib.shell_parse_argv(handler.get_commandline())[1][0] == sys.argv[1]
PYTHON
then
  fail "T3 Code links no longer resolve to the AppImage after replacing the package"
fi
pass "T3 Code links resolve to the AppImage after replacing the package"
