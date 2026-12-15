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

const launchBody = qml.match(/  function launch\(desktopId, name\) \{([\s\S]*?)\n  \}\n\n  \/\/ The command/)[1]
const launches = []
const appLibraryRoot = {
  beginLaunchFeedback() {},
  terminalCommand() { return [] }
}
const launch = new Function('desktopId', 'name', 'root', 'DesktopEntries', 'Util', 'Commons', launchBody)
const desktopEntries = { byId(id) { return { id } } }
const util = { execArgv(argv) { launches.push(argv) } }
launch('org.example.App', 'Example App', appLibraryRoot, desktopEntries, util, { Color: { mode: 'light' } })
assertDeepEqual(
  launches.pop(),
  ['env', 'XCURSOR_THEME=capitaine-cursors', 'omarchy-launch-app', '--', 'gtk-launch', '--', 'org.example.App.desktop'],
  'Apps launches inherit the cursor variant for light themes'
)
launch('org.example.App', 'Example App', appLibraryRoot, desktopEntries, util, { Color: { mode: 'dark' } })
assertDeepEqual(
  launches.pop(),
  ['env', 'XCURSOR_THEME=capitaine-cursors-light', 'omarchy-launch-app', '--', 'gtk-launch', '--', 'org.example.App.desktop'],
  'Apps launches inherit the cursor variant for dark themes'
)
appLibraryRoot.terminalCommand = () => ['nvim', '/tmp/document.txt']
launch('org.omarchy.nvim', 'Neovim', appLibraryRoot, desktopEntries, util, { Color: { mode: 'dark' } })
assertDeepEqual(
  launches.pop(),
  ['env', 'XCURSOR_THEME=capitaine-cursors-light', 'omarchy-launch-tui', 'nvim', '/tmp/document.txt'],
  'terminal apps inherit the current cursor variant too'
)
JS
