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
const system = path.join(scratch, 'icons', 'system')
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
  [system, 'icons/Base/index.theme'],
  [system, 'icons/theme/links/ancestor.svg'],
  [system, 'icons/HighContrast/256x256/mimetypes/application-x-executable.png'],
  [system, 'icons/Adwaita/16x16/mimetypes/application-x-executable.png'],
  [system, 'icons/Adwaita/scalable/mimetypes/application-x-executable.svg'],
  [system, 'icons/AdwaitaLegacy/48x48/mimetypes/application-x-executable.png'],
  [system, 'icons/Adwaita/scalable/mimetypes/text-x-generic.svg'],
  // The active theme, what it inherits, and themes nobody asked for.
  ...['Active', 'Parent', 'Adwaita', 'hicolor'].map(theme => [system, `icons/${theme}/apps/themed.svg`]),
  ...['Parent', 'Adwaita', 'hicolor'].map(theme => [system, `icons/${theme}/apps/inherited.svg`]),
  [local, 'icons/theme/apps/themed.svg'],
  ...['Grandparent', 'Adwaita', 'hicolor'].map(theme => [system, `icons/${theme}/apps/grand.svg`]),
  [system, 'icons/Adwaita/apps/pixmap.png'],
  [pixmaps, 'pixmap.png'],
  [system, 'icons/Parent/devices/linked.svg'],
  [home, '.local/share/icons/hicolor/scalable/apps/own.svg'],
  [system, 'icons/Active/apps/own.svg'],
  [pixmaps, 'fallback.png']
]
for (const [base, relative] of files) {
  const file = path.join(base, relative)
  fs.mkdirSync(path.dirname(file), { recursive: true })
  fs.writeFileSync(file, '')
}

fs.symlinkSync('../Parent/devices', path.join(system, 'icons/Active/devices'))
fs.writeFileSync(path.join(system, 'icons/Active/index.theme'), '[Icon Theme]\nInherits=Parent,Adwaita,\n')
fs.writeFileSync(path.join(system, 'icons/Parent/index.theme'), '[Icon Theme]\nInherits=Active, Grandparent\r\n')
fs.writeFileSync(path.join(system, 'icons/Grandparent/index.theme'), '[Icon Theme]\nInherits=Base')
fs.symlinkSync('../theme/links', path.join(system, 'icons/Base/devices'))

// Redirect the fixed pixmaps path into the fixture; traverse real icon trees.
const stubDir = path.join(scratch, 'bin')
const calls = path.join(scratch, 'find-calls')
fs.mkdirSync(stubDir)
fs.writeFileSync(path.join(stubDir, 'find'), `#!/bin/bash
follow=()
if [[ $1 == "-L" ]]; then
  follow=(-L)
  shift
fi
printf '%s\\n' "$1" >> "$FIND_CALLS"
if [[ $1 == "/usr/share/pixmaps" ]]; then
  shift
  /usr/bin/find "$PIXMAPS" "$@"
else
  /usr/bin/find "\${follow[@]}" "$@"
fi
`, { mode: 0o755 })

fs.writeFileSync(path.join(stubDir, 'gsettings'), `#!/bin/bash\necho "'Active'"\n`, { mode: 0o755 })

const qml = fs.readFileSync(path.join(root, 'shell/services/AppLibrary.qml'), 'utf8')
const body = qml.split('  function iconIndexScanCommand() {')[1].split('\n  function indexIconLine(')[0].replace(/\n  }\s*$/, '')
const command = new Function(body)()
const result = spawnSync('bash', ['-c', command], {
  encoding: 'utf8',
  env: { ...process.env, HOME: home, XDG_DATA_DIRS: `${local}:${system}`, PATH: `${stubDir}:${process.env.PATH}`, FIND_CALLS: calls, PIXMAPS: pixmaps }
})
assertEqual(result.status, 0, 'icon scan completes')
const lines = result.stdout.trim().split('\n')
const expectedUnique = ['local', 'printer', 'shared', 'steam_icon_1', 'pngonly', 'name with spaces', 'themed', 'inherited', 'own', 'linked', 'pixmap', 'grand', 'ancestor', 'application-x-executable', 'fallback']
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
assert(lines.includes(path.join(system, 'icons/Active/apps/themed.svg')), 'scan prefers the active icon theme')
assert(lines.includes(path.join(home, '.local/share/icons/hicolor/scalable/apps/own.svg')), 'scan keeps the user\'s own icons first')
assert(lines.includes(path.join(system, 'icons/Active/devices/linked.svg')), 'scan follows the links inside a theme')
assert(lines.includes(path.join(system, 'icons/Grandparent/apps/grand.svg')), 'scan follows the whole inheritance chain')
assert(lines.includes(path.join(system, 'icons/Adwaita/apps/pixmap.png')), 'scan ranks pixmaps below the themes')
assert(lines.includes(path.join(system, 'icons/Parent/apps/inherited.svg')), 'scan falls back to the theme the active one inherits')
assert(lines.includes(path.join(system, 'icons/Base/devices/ancestor.svg')), 'scan follows inherited links after an unterminated Inherits line')
assert(lines.includes(path.join(system, 'icons/theme/apps/name with spaces.png')), 'scan preserves spaces in filenames')
assert(lines.includes(path.join(pixmaps, 'fallback.png')), 'scan includes pixmaps fallback')
const roots = fs.readFileSync(calls, 'utf8').trim().split('\n')
assertEqual(new Set(roots).size, 10, 'scan visits all icon roots, the theme chain and pixmaps')
assertEqual(roots.length, 10, 'scan visits each root only once')
JS
