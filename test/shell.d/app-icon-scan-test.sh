#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const os = require('os')
const { spawnSync } = require('child_process')
const scratch = fs.mkdtempSync(path.join(os.tmpdir(), 'app-icon-scan-'))
process.on('exit', () => fs.rmSync(scratch, { recursive: true, force: true }))

const home = path.join(scratch, 'home')
const local = path.join(scratch, 'local share')
const system = path.join(scratch, 'system')
const pixmaps = path.join(scratch, 'pixmaps')
const files = [
  [home, '.icons/theme/apps/shared.png'],
  [home, '.icons/theme/apps/local.svg'],
  [home, '.local/share/icons/theme/devices/printer.svg'],
  ...['32x32', '256x256', '24x24', '128x128', '48x48'].map(size => [home, `.local/share/icons/hicolor/${size}/apps/steam_icon_1.png`]),
  [local, 'icons/theme/apps/shared.svg'],
  [local, 'icons/theme/apps/pngonly.png'],
  [system, 'icons/theme/apps/shared.svg'],
  [system, 'icons/theme/apps/pngonly.png'],
  [system, 'icons/theme/apps/name with spaces.png'],
  [system, 'icons/theme/actions/excluded.svg'],
  [system, 'icons/HighContrast/256x256/mimetypes/application-x-executable.png'],
  [system, 'icons/Adwaita/16x16/mimetypes/application-x-executable.png'],
  [system, 'icons/Adwaita/scalable/mimetypes/application-x-executable.svg'],
  [system, 'icons/AdwaitaLegacy/48x48/mimetypes/application-x-executable.png'],
  [system, 'icons/Adwaita/scalable/mimetypes/text-x-generic.svg'],
  [pixmaps, 'fallback.png']
]
for (const [base, relative] of files) {
  const file = path.join(base, relative)
  fs.mkdirSync(path.dirname(file), { recursive: true })
  fs.writeFileSync(file, '')
}

// Redirect the fixed pixmaps path into the fixture; traverse real icon trees.
const stubDir = path.join(scratch, 'bin')
const calls = path.join(scratch, 'find-calls')
fs.mkdirSync(stubDir)
fs.writeFileSync(path.join(stubDir, 'find'), `#!/bin/bash
printf '%s\\n' "$1" >> "$FIND_CALLS"
if [[ $1 == "/usr/share/pixmaps" ]]; then
  shift
  /usr/bin/find "$PIXMAPS" "$@"
else
  /usr/bin/find "$@"
fi
`, { mode: 0o755 })

const qml = fs.readFileSync(path.join(root, 'shell/services/AppLibrary.qml'), 'utf8')
const body = qml.split('  function iconIndexScanCommand() {')[1].split('\n  function indexIconLine(')[0].replace(/\n  }\s*$/, '')
const command = new Function(body)()
const result = spawnSync('bash', ['-c', command], {
  encoding: 'utf8',
  env: { ...process.env, HOME: home, XDG_DATA_DIRS: `${local}:${system}`, PATH: `${stubDir}:${process.env.PATH}`, FIND_CALLS: calls, PIXMAPS: pixmaps }
})
assertEqual(result.status, 0, 'icon scan completes')
const lines = result.stdout.trim().split('\n')
const expectedUnique = ['local', 'printer', 'shared', 'steam_icon_1', 'pngonly', 'name with spaces', 'application-x-executable', 'fallback']
assertEqual(lines.length, expectedUnique.length, 'scan emits one winning entry per app/device icon and application-x-executable while excluding action and other mimetype icons')
const firstPng = lines.findIndex(value => value.endsWith('.png'))
assert(lines.slice(0, firstPng).every(value => value.endsWith('.svg')), 'SVG icons are emitted before PNG icons')
assert(lines.slice(firstPng).every(value => value.endsWith('.png')), 'no SVG icons follow PNG icons')
assertDeepEqual(lines.filter(value => path.basename(value).startsWith('shared.')), [path.join(local, 'icons/theme/apps/shared.svg')], 'scan prefers SVG over PNG and earlier XDG directories')
assertDeepEqual(
  lines.filter(value => path.basename(value).startsWith('application-x-executable.')),
  [path.join(system, 'icons/AdwaitaLegacy/48x48/mimetypes/application-x-executable.png')],
  'scan picks the largest Adwaita/AdwaitaLegacy PNG for application-x-executable over 16x16, HighContrast, and QtSvg-broken Adwaita SVG'
)
assertDeepEqual(lines.filter(value => path.basename(value) === 'pngonly.png'), [path.join(local, 'icons/theme/apps/pngonly.png')], 'scan preserves directory precedence for PNG-only icons')
assertDeepEqual(lines.filter(value => path.basename(value) === 'steam_icon_1.png').map(value => value.split('/').at(-3)), ['256x256'], 'PNG-only icons pick their largest size')
assert(lines.includes(path.join(system, 'icons/theme/apps/name with spaces.png')), 'scan preserves spaces in filenames')
assert(lines.includes(path.join(pixmaps, 'fallback.png')), 'scan includes pixmaps fallback')
const roots = fs.readFileSync(calls, 'utf8').trim().split('\n')
assertEqual(new Set(roots).size, 5, 'scan visits all icon roots and pixmaps')
assertEqual(roots.length, 5, 'scan visits each root only once')
JS

qml_fixture_scratch
config="$QML_FIXTURE_TMP/config"
mkdir -p "$config" "$QML_FIXTURE_TMP/pixmaps"
install -dm 700 "$QML_FIXTURE_TMP/runtime"
ln -s "$ROOT/shell/services" "$config/services"
ln -s "$ROOT/shell/Commons" "$ROOT/shell/Ui" "$config/"

cat > "$QML_FIXTURE_TMP/bin/find" <<'SH'
#!/bin/bash
if [[ $1 == "/usr/share/pixmaps" ]]; then
  shift
  set -- "$HOME/../pixmaps" "$@"
fi
exec /usr/bin/find "$@"
SH

# Inject failures at the final stage of the real scan pipeline.
cat > "$QML_FIXTURE_TMP/bin/awk" <<'SH'
#!/bin/bash
if [[ $1 != *'best_png'* ]]; then
  exec /usr/bin/awk "$@"
fi

cat >/dev/null
count=0
if [[ -f $HOME/scans ]]; then
  read -r count < "$HOME/scans"
fi
echo "$((count + 1))" > "$HOME/scans"
case $count in
  0) echo "$HOME/known-good.svg" ;;
  1) echo "$HOME/partial.svg"; exit 42 ;;
  2) echo "$HOME/partial.svg"; kill -TERM "$PPID" ;;
  3) exit 0 ;;
  *) exit 99 ;;
esac
SH
chmod +x "$QML_FIXTURE_TMP/bin/"{find,awk}

cat > "$config/shell.qml" <<'QML'
import QtQuick
import Quickshell
import "services"

ShellRoot {
  AppLibrary {
    id: library

    property int refreshes: 0
    readonly property string knownGood: iconSource(home + "/known-good.svg")

    function check(condition, description) {
      if (!condition) {
        console.error(description)
        Qt.exit(1)
      } else {
        console.log(description)
      }
      return condition
    }

    onPendingIconIndexChanged: {
      if (iconSource("known-good") !== knownGood)
        return
      refreshes++
      if (refreshes === 1 || refreshes === 2)
        refreshIcons()
    }

    onIconIndexChanged: {
      if (refreshes === 0 && Object.keys(iconIndex).length > 0 &&
          check(iconSource("known-good") === knownGood,
                              "successful scan publishes known-good icon"))
        Qt.callLater(refreshIcons)
      if (refreshes === 3 && check(iconSource("known-good") !== knownGood,
                              "successful empty scan replaces icon index"))
        Qt.exit(0)
    }

    onIconRescanQueuedChanged: {
      if (iconRescanQueued)
        return
      const failure = refreshes === 1 ? "nonzero exit" : "signal termination"
      check(pendingIconIndex.partial === home + "/partial.svg",
            failure + " delivers partial output")
      check(iconSource("known-good") === knownGood,
            failure + " preserves known-good icon")
    }
  }
}
QML

output=$(env -u DBUS_SESSION_BUS_ADDRESS -u WAYLAND_DISPLAY \
  HOME="$QML_FIXTURE_TMP/home" XDG_DATA_HOME="$QML_FIXTURE_TMP/home/share" \
  XDG_RUNTIME_DIR="$QML_FIXTURE_TMP/runtime" XDG_CACHE_HOME="$QML_FIXTURE_TMP/home/cache" \
  XDG_STATE_HOME="$QML_FIXTURE_TMP/home/state" XDG_DATA_DIRS="$QML_FIXTURE_TMP/share" OMARCHY_PATH="$ROOT" QML_IMPORT_PATH="$ROOT/shell" \
  QT_QPA_PLATFORM=offscreen PATH="$QML_FIXTURE_TMP/bin:$PATH" \
  timeout 15 quickshell -p "$config" --no-color 2>&1) || {
  printf '%s\n' "$output" >&2
  exit 1
}
printf '%s\n' "$output"
