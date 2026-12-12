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
Actions=new-window;

[Desktop Action new-window]
Name=New Window
Exec="$appimage" --new-window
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

# Running registration again is a safe no-op.
"$registration"
[[ $(xdg-mime query default x-scheme-handler/t3code) == com.t3tools.T3Code.desktop ]] ||
  fail "T3 Code link registration is idempotent"
desktop-file-validate "$handler" "$launcher"
pass "T3 Code link registration is idempotent"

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

# Stale mimeapps.list entries from previously choosing t3code.desktop are migrated
# while preserving symlinks and unrelated entries.
mimeapps_target="$tmp_dir/mimeapps.list"
cat >"$mimeapps_target" <<EOF
[Default Applications]
x-scheme-handler/t3code=t3code.desktop
text/plain=nvim.desktop

[Added Associations]
x-scheme-handler/t3code=t3code.desktop;
text/plain=nvim.desktop;
EOF
ln -s "$mimeapps_target" "$XDG_CONFIG_HOME/mimeapps.list"
"$registration"
[[ -L $XDG_CONFIG_HOME/mimeapps.list ]] || fail "Symlinked mimeapps.list stays a symlink"
[[ $(xdg-mime query default x-scheme-handler/t3code) == com.t3tools.T3Code.desktop ]] ||
  fail "Stale mimeapps.list default migrates to com.t3tools.T3Code.desktop"
if grep -Fqx $'\tt3code.desktop' <<<"$(gio mime x-scheme-handler/t3code)"; then
  fail "Stale Added Associations entry for t3code.desktop is removed"
fi
grep -Fqx "text/plain=nvim.desktop" "$XDG_CONFIG_HOME/mimeapps.list" ||
  fail "Unrelated mimeapps.list entries are preserved"
pass "Stale mimeapps.list associations are repaired"

printf '[Default Applications]  \r\n  x-scheme-handler/t3code = t3code.desktop;\r\ntext/plain=nvim.desktop;\r\n' >"$mimeapps_target"
"$registration"
grep -Fqx $'x-scheme-handler/t3code=com.t3tools.T3Code.desktop;\r' "$mimeapps_target" ||
  fail "Stale defaults in MIME lists with spaces and CRLF are repaired"
grep -Fqx $'text/plain=nvim.desktop;\r' "$mimeapps_target" ||
  fail "Unrelated CRLF entries are preserved"
pass "Stale defaults in MIME lists with spaces and CRLF are repaired"

printf '[Default Applications]\nx-scheme-handler/t3code=t3code.desktop;\n' >"$mimeapps_target"
cp "$mimeapps_target" "$tmp_dir/read-only-mimeapps.list"
chmod a-w "$mimeapps_target"
if [[ ! -w $mimeapps_target ]]; then
  "$registration" || fail "Read-only MIME lists do not block T3 Code registration"
  cmp "$mimeapps_target" "$tmp_dir/read-only-mimeapps.list" ||
    fail "Read-only MIME lists are left untouched"
  pass "Read-only MIME lists are left untouched"
else
  skip "Read-only MIME lists are left untouched (test user can still write to the fixture)"
fi

# A launcher not installed by Omarchy is left untouched.
rm -f "$handler"
cat >"$launcher" <<EOF
[Desktop Entry]
Type=Application
Name=T3 Code
Exec=/usr/bin/t3code %U
MimeType=x-scheme-handler/t3code;
EOF
cp "$launcher" "$tmp_dir/custom-launcher.desktop"
"$registration"
cmp "$launcher" "$tmp_dir/custom-launcher.desktop" ||
  fail "Non-Omarchy launcher is left untouched"
[[ ! -e $handler ]] || fail "No handler is seeded for a non-Omarchy launcher"
pass "Non-Omarchy launcher is left untouched"
