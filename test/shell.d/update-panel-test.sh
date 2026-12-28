#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if ! command -v quickshell >/dev/null 2>&1; then
  skip "quickshell not installed; skipping system update panel test"
  exit 0
fi
require_command jq

# The real service and panel run offscreen, with stub commands and a runtime
# directory of their own, so neither a compositor nor the session is involved.
unset WAYLAND_DISPLAY DISPLAY HYPRLAND_INSTANCE_SIGNATURE
export QT_QPA_PLATFORM=offscreen QT_QPA_PLATFORMTHEME= QT_QUICK_BACKEND=software

qml_fixture_scratch
export OMARCHY_QML_TEST_STUB_DIR="$QML_FIXTURE_TMP/stub"
export XDG_RUNTIME_DIR="$QML_FIXTURE_TMP/run"
export XDG_STATE_HOME="$QML_FIXTURE_TMP/state"
mkdir -m 700 "$OMARCHY_QML_TEST_STUB_DIR" "$XDG_RUNTIME_DIR" "$XDG_STATE_HOME"
: >"$OMARCHY_QML_TEST_STUB_DIR/calls"

# Logs every call. An inspect answers with what it found when it started, after
# waiting for as long as the fixture holds it.
cat >"$QML_FIXTURE_TMP/bin/omarchy-update-session" <<'STUB'
#!/bin/bash
stub=$OMARCHY_QML_TEST_STUB_DIR
state=$XDG_RUNTIME_DIR/omarchy-update/current.json
case $1 in
  inspect)
    kind=full
    [[ ${2:-} == "--fast" ]] && kind=fast
    found=$(<"$stub/$kind.json")
    echo "$*" >>"$stub/calls"
    if [[ $kind == "full" ]]; then
      for _ in {1..500}; do
        [[ -s $stub/hold-full ]] || break
        sleep 0.02
      done
    fi
    echo "$* done" >>"$stub/calls"
    printf '%s\n' "$found"
    ;;
  status)
    mkdir -p "${state%/*}"
    if [[ -s $stub/status.json ]]; then
      cp "$stub/status.json" "$state.new"
      mv "$state.new" "$state"
    elif [[ -f $state && $(<"$state") == *'"externalCli":true'* ]]; then
      rm -f "$state"
    fi
    echo "$*" >>"$stub/calls"
    ;;
  wait-lock)
    for _ in {1..500}; do
      [[ -s $stub/status.json ]] || break
      sleep 0.02
    done
    if [[ -f $state && $(<"$state") == *'"externalCli":true'* ]]; then
      rm -f "$state"
    fi
    ;;
  clear)
    echo "$*" >>"$stub/calls"
    rm -f "$state"
    echo "$* done" >>"$stub/calls"
    ;;
  *)
    echo "$*" >>"$stub/calls"
    ;;
esac
STUB

cat >"$QML_FIXTURE_TMP/bin/omarchy-update-available" <<'STUB'
#!/bin/bash
echo available >>"$OMARCHY_QML_TEST_STUB_DIR/calls"
exit 1
STUB

for name in xdg-open omarchy-launch-floating-terminal-with-presentation; do
  printf '#!/bin/bash\necho "unexpected %s $*" >>"$OMARCHY_QML_TEST_STUB_DIR/calls"\n' "$name" >"$QML_FIXTURE_TMP/bin/$name"
done

# The panel runs some commands under `bash -lc`, and a login shell resets PATH,
# which would put the real commands ahead of these stubs.
cat >"$QML_FIXTURE_TMP/bin/bash" <<'STUB'
#!/bin/bash
[[ ${1:-} == "-lc" ]] && shift && set -- -c "$@"
exec /bin/bash "$@"
STUB
chmod +x "$QML_FIXTURE_TMP/bin/"*

run_qml_fixture system-update-panel "system update panel and service work together" Ui Commons

while IFS= read -r description; do
  pass "$description"
done < <(jq -r '.passed[]' "$QML_FIXTURE_TMP/result.json")
