#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

require_quickshell "Circle service status test"
qml_fixture_scratch
# Real plugins would run their own commands here.
printf '#!/bin/bash\necho "[]"\n' >"$QML_FIXTURE_TMP/bin/omarchy-circle-plugins"
cat >"$QML_FIXTURE_TMP/bin/omarchy-circle-status" <<'BASH'
#!/bin/bash
# The machine list changes while the first call is still busy.
if [[ ! -e $HOME/asked ]]; then
  touch "$HOME/asked"
  sleep 0.5
  echo '{"peers":[{"name":"old-peer","state":"reachable"}]}'
else
  echo '{"peers":[{"name":"new-peer","state":"reachable"}]}'
fi
BASH
cat >"$QML_FIXTURE_TMP/bin/omarchy-circle-remove" <<'BASH'
#!/bin/bash
# The machine was offline and its key is still let in by another line.
printf '%s\n' "$*" >"$HOME/removed"
echo "It couldn't be told" >&2
echo "Warning: the same SSH key is still authorized" >&2
BASH
cat >"$QML_FIXTURE_TMP/bin/omarchy-circle-usage" <<'BASH'
#!/bin/bash
# This machine and one other answer. The rest are asleep.
[[ ${1:-} == "" || $1 == "new-peer" ]] || exit 255
echo $$ >>"$HOME/usage-pids"
echo "${#1} 9961472"
exec sleep 60
BASH
chmod +x "$QML_FIXTURE_TMP/bin"/*
OMARCHY_TEST_CIRCLE_PATH="$QML_FIXTURE_TMP" \
  run_qml_fixture circle-service-status "Circle keeps service status and peer snapshots current" Commons plugins
[[ $(<"$QML_FIXTURE_TMP/home/removed") == "--host-key ssh-ed25519 OLD" ]] || fail "the panel removes a machine by its host key"
pass "the panel removes a machine by its host key and says when its key is still let in"
(( $(wc -l <"$QML_FIXTURE_TMP/home/usage-pids") == 2 )) || fail "each machine is asked once how busy it is, and only while the panel is open"
while read -r pid; do
  ! kill -0 "$pid" 2>/dev/null || fail "nothing asks how busy the machines are once the panel is closed"
done <"$QML_FIXTURE_TMP/home/usage-pids"
pass "the panel asks every machine how busy it is, only while it's open"
