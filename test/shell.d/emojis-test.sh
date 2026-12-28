#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

(
  mock_bin=$(mktemp -d)
  trap 'rm -rf "$mock_bin"' EXIT
  printf '#!/bin/bash\nexit 1\n' >"$mock_bin/wl-copy"
  printf '#!/bin/bash\necho paste\n' >"$mock_bin/wtype"
  chmod +x "$mock_bin/wl-copy" "$mock_bin/wtype"
  # Make the copy fail before the paste attempt, regardless of scheduler load.
  sleep() { wait; }
  export -f sleep
  paste=$(PATH="$mock_bin:$PATH" "$ROOT/bin/omarchy-menu-emoji-insert" "🙂") && fail "a failed emoji copy reports success"
  [[ -z $paste ]] || fail "a failed emoji copy pastes the previous clipboard"
)
pass "emoji insertion stops if the clipboard owner exits before paste"

require_quickshell "emoji picker scroll and pointer gate test"

run_qml_fixture emojis-scroll "emoji picker wheel scrolls by rows and gates hover under a stationary pointer" Ui Commons
