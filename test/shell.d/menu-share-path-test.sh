#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

mkdir -p "$tmp/bin" "$tmp/home" "$tmp/work"
printf '#!/bin/bash\nprintf "%%s\\n" "$*" >>"$LOG"\n' >"$tmp/bin/systemd-run"
cp "$tmp/bin/systemd-run" "$tmp/bin/omarchy-notification-send"
chmod +x "$tmp/bin/"*

share() {
  : >"$tmp/log"
  (cd "$tmp/work" && PATH="$tmp/bin:$ROOT/bin:$PATH" HOME="$tmp/home" LOG="$tmp/log" \
    "$ROOT/bin/omarchy-menu-share" file "$@")
}

missing="$tmp/does-not-exist"
message=$(jq -er '."share.pathMissing"' "$ROOT/default/i18n/en/cli.json")
! share "$missing" 2>/dev/null || fail "a missing path exits non-zero"
grep -Fq "${message//%1/"$missing"}" "$tmp/log" || fail "a missing path is named in a notification" "$(cat "$tmp/log")"
! grep -Fq localsend "$tmp/log" || fail "a missing path does not launch LocalSend" "$(cat "$tmp/log")"
pass "a missing path is refused before LocalSend launches"

touch "$tmp/work/note.txt"
share note.txt || fail "a relative path is shared"
grep -Fqx -- "--user --quiet --collect --expand-environment=no localsend --headless send $tmp/work/note.txt" "$tmp/log" ||
  fail "a relative path reaches LocalSend as an absolute path" "$(cat "$tmp/log")"
pass "a relative path reaches LocalSend as an absolute path"

ln -s note.txt "$tmp/work/shared-note.txt"
share "$tmp/work/shared-note.txt" || fail "a symlink is shared"
grep -Fqx -- "--user --quiet --collect --expand-environment=no localsend --headless send $tmp/work/shared-note.txt" "$tmp/log" ||
  fail "a symlink keeps its shared name" "$(cat "$tmp/log")"
pass "a symlink keeps its shared name"

echo 'exit 9' >>"$tmp/bin/systemd-run"
! share note.txt || fail "a failed LocalSend launch must fail the share"
grep -q LocalSend "$tmp/log" || fail "a failed launch notifies the user"

# Exercise the portal response without opening a chooser.
/usr/bin/python3 - "$ROOT/bin/omarchy-file-select" <<'PY'
import fnmatch
import runpy
import sys
from unittest.mock import Mock, patch

chooser = runpy.run_path(sys.argv[1])
sys.argv = ["omarchy-file-select", "--title", "Test", "--extensions", "png"]
bus = Mock()
bus.get_unique_name.return_value = ":1.2"
bus.call_sync.return_value.unpack.return_value = ["/request"]
with patch.object(chooser["Gio"], "bus_get_sync", return_value=bus), \
     patch.object(chooser["GLib"], "MainLoop") as loop, \
     patch.object(chooser["GLib"], "timeout_add_seconds") as timer:
    loop.return_value.run.side_effect = lambda: timer.call_args.args[1]()
    assert chooser["main"]() == 1, "an unanswered chooser is not a launch failure"
    # GTK can send 2 on Escape or window close. Both dismissals must stay quiet.
    for code in (1, 2):
        def respond():
            params = Mock()
            params.unpack.return_value = (code, {})
            bus.signal_subscribe.call_args.args[-1](None, None, None, None, None, params)
        loop.return_value.run.side_effect = respond
        assert chooser["main"]() == 1, f"response {code} should leave nothing picked"
    options = bus.call_sync.call_args.args[4].unpack()[2]
    patterns = options["filters"][0][1]
    assert any(fnmatch.fnmatchcase("Logo.PnG", glob) for _, glob in patterns)
PY
pass "file selection keeps dismissals quiet and accepts mixed-case extensions"
