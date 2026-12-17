#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# shell.qml reaches a bar two ways, and only one of them is covered elsewhere.
# manifest-entrypoints-test.sh instantiates the built-in bar directly, which
# exercises defaultBarComponent's declarative properties; nothing exercised
# pluginBarLoader. Both bugs this covers were invisible from the built-in path:
# the loader omitting the injected properties at creation (so a bar declaring
# them `required` could not be instantiated at all), and Loader.Error failing to
# select the fallback (so a broken bar left the session with no bar and no
# message). A third case covers switching straight from one bar plugin to
# another: `active` stays true across that, so only the url change can drive the
# reload, and nothing else here would notice if it stopped.
#
# Every case runs the real shell rather than a stand-in, because the loader is
# part of shell.qml and a reimplementation in a fixture would only test itself.

require_compositor "plugin bar loader test"

if ! command -v quickshell >/dev/null 2>&1; then
  pass "quickshell not installed; skipping plugin bar loader test"
  exit 0
fi

require_command jq

# The shared scratch shell, so this one's startup cannot reach the session's:
# its pkill and power-profile commands are stubbed.
setup_scratch_shell

# A bar plugin whose injected properties are `required`. QML refuses to
# instantiate a component with a required property unset, so this loads only if
# the loader supplies all three at creation -- and it reports the values back,
# so a property that arrives as undefined fails the test rather than passing
# quietly. It reports from Component.onCompleted, before configureBar() runs,
# so it also sees whether creation hands a plugin the scoped facades or the
# host's own objects: the host shell has pluginShellForId, and the internal
# manifest carries __isFirstParty, which the public copy drops.
write_required_bar() {
  local dir="$1"
  mkdir -p "$dir"
  cat >"$dir/manifest.json" <<'JSON'
{
  "schemaVersion": 1,
  "id": "acme.required-bar",
  "name": "Required Bar",
  "version": "1.0.0",
  "kinds": ["bar"],
  "entryPoints": {"bar": "Bar.qml"}
}
JSON
  cat >"$dir/Bar.qml" <<'QML'
import QtQuick
import Quickshell

Item {
  id: root

  required property string omarchyPath
  required property var barWidgetRegistry
  required property var barConfig

  property var shell: null
  property var manifest: null
  property var pluginRegistry: null

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")

  function shellQuote(value) {
    return "'" + String(value).replace(/'/g, "'\\''") + "'"
  }

  Component.onCompleted: {
    var payload = JSON.stringify({
      ok: true,
      omarchyPath: String(root.omarchyPath || ""),
      hasRegistry: root.barWidgetRegistry !== null && root.barWidgetRegistry !== undefined,
      hasConfig: root.barConfig !== null && root.barConfig !== undefined,
      hasShell: root.shell !== null && root.shell !== undefined,
      shellIsHost: !!root.shell && typeof root.shell.pluginShellForId === "function",
      manifestId: root.manifest ? String(root.manifest.id || "") : "",
      manifestIsInternal: !!root.manifest && "__isFirstParty" in root.manifest,
      hasPluginRegistry: root.pluginRegistry !== null && root.pluginRegistry !== undefined
    })

    if (resultPath)
      Quickshell.execDetached(["bash", "-lc",
        "printf '%s' " + shellQuote(payload) + " > " + shellQuote(resultPath)])
  }
}
QML
}

# A bar plugin that cannot load, for the fallback path.
write_broken_bar() {
  local dir="$1"
  mkdir -p "$dir"
  cat >"$dir/manifest.json" <<'JSON'
{
  "schemaVersion": 1,
  "id": "acme.broken-bar",
  "name": "Broken Bar",
  "version": "1.0.0",
  "kinds": ["bar"],
  "entryPoints": {"bar": "Bar.qml"}
}
JSON
  cat >"$dir/Bar.qml" <<'QML'
import QtQuick

Item {
  ThisTypeDoesNotExist {}
}
QML
}

# Two of these stand in for two installed bar options. Each reports its own id
# when it loads, so the result file says *which* bar is up rather than just that
# some bar is.
write_named_bar() {
  local dir="$1" id="$2" name="$3"
  mkdir -p "$dir"
  cat >"$dir/manifest.json" <<JSON
{
  "schemaVersion": 1,
  "id": "$id",
  "name": "$name",
  "version": "1.0.0",
  "kinds": ["bar"],
  "entryPoints": {"bar": "Bar.qml"}
}
JSON
  {
    printf 'import QtQuick\nimport Quickshell\n\nItem {\n  id: root\n\n'
    printf '  readonly property string barId: "%s"\n' "$id"
    cat <<'QML'

  property string omarchyPath: ""
  property var barWidgetRegistry: null
  property var barConfig: null
  property var shell: null
  property var manifest: null

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")

  function shellQuote(value) {
    return "'" + String(value).replace(/'/g, "'\''") + "'"
  }

  Component.onCompleted: {
    if (resultPath)
      Quickshell.execDetached(["bash", "-lc",
        "printf '%s' " + shellQuote(JSON.stringify({id: root.barId})) + " > " + shellQuote(resultPath)])
  }
}
QML
  } >"$dir/Bar.qml"
}

write_shell_json() {
  local home="$1" bar_id="$2"
  mkdir -p "$home/.config/omarchy"
  cat >"$home/.config/omarchy/shell.json" <<JSON
{
  "version": 1,
  "bar": {"id": "$bar_id", "layout": {"left": [], "center": [], "right": []}}
}
JSON
}

# Each case starts from an empty scratch HOME holding only its own plugins and
# bar choice. The fixtures report through OMARCHY_QML_TEST_RESULT, so a case
# that expects no report starts without one.
start_case_shell() {
  local result="${1:-}"
  stop_scratch_shell
  OMARCHY_QML_TEST_RESULT="$result" start_scratch_shell
}

# ---------------------------------------------------------------- required bar
result="$SCRATCH_DIR/result.json"
reset_scratch_home
write_required_bar "$SCRATCH_HOME/.config/omarchy/plugins/acme.required-bar"
write_shell_json "$SCRATCH_HOME" "acme.required-bar"
start_case_shell "$result"

for _ in {1..150}; do
  [[ -s $result ]] && break
  if ! kill -0 "$SCRATCH_PID" 2>/dev/null; then
    sed -n '1,120p' "$SCRATCH_LOG" >&2
    fail "shell exited before the plugin bar reported in"
  fi
  sleep 0.1
done

if [[ ! -s $result ]]; then
  sed -n '1,120p' "$SCRATCH_LOG" >&2
  fail "a bar plugin with required injected properties never loaded"
fi

if ! jq -e '.ok == true and .hasRegistry == true and .hasConfig == true and (.omarchyPath | length > 0)' "$result" >/dev/null; then
  jq . "$result" >&2
  fail "the plugin bar loaded but its injected properties were not supplied"
fi

pass "a bar plugin declaring its injected properties required is loaded with them supplied"

if ! jq -e '.hasShell == true and .shellIsHost == false
  and .manifestId == "acme.required-bar" and .manifestIsInternal == false
  and .hasPluginRegistry == true' "$result" >/dev/null; then
  jq . "$result" >&2
  fail "a plugin bar is handed the host's own objects at creation"
fi

pass "a plugin bar is handed the scoped facades at creation, not the host objects"

# ------------------------------------------------------------------ broken bar
reset_scratch_home
write_broken_bar "$SCRATCH_HOME/.config/omarchy/plugins/acme.broken-bar"
write_shell_json "$SCRATCH_HOME" "acme.broken-bar"
start_case_shell

# The Loader.Error handler prints its warning before assigning failedBarId, so
# the log says nothing about whether the fallback actually took. Ask the shell
# instead: once it has given up on the broken bar, activeBarId is the built-in
# one, and listPlugins reports that as the active bar option.
fallback_took='any(.[]; .id == "omarchy.bar" and .active == true)
  and any(.[]; .id == "acme.broken-bar" and .active == false)'

wait_scratch_shell

plugins=""
for _ in {1..150}; do
  plugins=$(scratch_ipc shell listPlugins 2>/dev/null || true)
  if jq -e "$fallback_took" <<<"$plugins" >/dev/null 2>&1; then
    break
  fi
  if ! kill -0 "$SCRATCH_PID" 2>/dev/null; then
    sed -n '1,120p' "$SCRATCH_LOG" >&2
    fail "shell exited before falling back to the built-in bar"
  fi
  sleep 0.1
done

if ! jq -e "$fallback_took" <<<"$plugins" >/dev/null 2>&1; then
  jq -e 'map(select(.kinds | index("bar")))' <<<"$plugins" >&2 || printf '%s\n' "$plugins" >&2
  sed -n '1,120p' "$SCRATCH_LOG" >&2
  fail "a bar plugin that cannot load did not fall back to the built-in bar"
fi

pass "a bar plugin that cannot load falls back to the built-in bar"

# ----------------------------------------------------------------- bar switch
#
# Both bars are valid and both are plugins, so pluginBarLoader.active is true
# before and after -- neither onActiveChanged nor Component.onCompleted fires.
# Only activeBarSourceUrl changes, so the loader reloads solely because the url
# change drives it. Drop that and this case hangs on bar one.
switch_result="$SCRATCH_DIR/switch-result.json"
reset_scratch_home
plugins_dir="$SCRATCH_HOME/.config/omarchy/plugins"
write_named_bar "$plugins_dir/acme.bar-one" "acme.bar-one" "Bar One"
write_named_bar "$plugins_dir/acme.bar-two" "acme.bar-two" "Bar Two"
write_shell_json "$SCRATCH_HOME" "acme.bar-one"
start_case_shell "$switch_result"

wait_for_bar() {
  local want="$1" what="$2"
  for _ in {1..150}; do
    if [[ -s $switch_result ]] && jq -e --arg id "$want" '.id == $id' "$switch_result" >/dev/null 2>&1; then
      return 0
    fi
    if ! kill -0 "$SCRATCH_PID" 2>/dev/null; then
      sed -n '1,120p' "$SCRATCH_LOG" >&2
      fail "shell exited before $what"
    fi
    sleep 0.1
  done
  [[ -s $switch_result ]] && jq . "$switch_result" >&2
  sed -n '1,120p' "$SCRATCH_LOG" >&2
  fail "$what"
}

wait_for_bar "acme.bar-one" "the first bar plugin never loaded"

# Truncated so the poll below cannot pass on bar one's own report.
: >"$switch_result"

wait_scratch_shell

# Switched by enabling the second bar option, which sets bar.id through the
# in-process config mutator. Rewriting shell.json and reloading it instead would
# not test this path: the reload empties the config on its way through, so
# activeBarSourceUrl passes through "", the loader deactivates and reactivates,
# and onActiveChanged does the work. Mutating in place keeps both plugins
# installed and the url non-empty throughout, so `active` never drops.
switched=$(scratch_ipc shell enablePlugin acme.bar-two '{}' 2>&1 || true)
if [[ $switched != *ok* ]]; then
  sed -n '1,120p' "$SCRATCH_LOG" >&2
  fail "could not select the second bar plugin: $switched"
fi

wait_for_bar "acme.bar-two" "switching between two bar plugins did not load the second entry point"

pass "switching straight from one bar plugin to another loads the second entry point"
