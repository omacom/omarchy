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
const homeCache = path.join(home, '.local/share/Steam/appcache/librarycache')
const steamCache = path.join(home, '.steam/steam/appcache/librarycache')
const files = [
  [home, '.icons/theme/apps/shared.png'],
  [home, '.icons/theme/apps/local.svg'],
  [home, '.local/share/icons/theme/devices/printer.svg'],
  ...['32x32', '256x256', '24x24', '128x128', '48x48'].map(size => [home, `.local/share/icons/hicolor/${size}/apps/steam_icon_1.png`]),
  ...['32x32', '48x48'].map(size => [home, `.local/share/icons/hicolor/${size}/apps/steam_icon_2.png`]),
  ...['3', '5', '6'].map(app => [home, `.local/share/icons/hicolor/48x48/apps/steam_icon_${app}.png`]),
  [home, '.local/share/icons/hicolor/48x48/apps/steam_icon_4.png'],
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
  [pixmaps, 'fallback.png'],
  [homeCache, '1/library_600x900_2x.jpg'],
  [homeCache, '2/library_600x900_2x.jpg'],
  [homeCache, '2/library_600x900.jpg'],
  [homeCache, '2/logo.png'],
  [homeCache, '3/library_600x900_2x.jpg'],
  [homeCache, '5/library_600x900.jpg'],
  [homeCache, '6/hashed/logo_2x.png'],
  [steamCache, '4/logo.png'],
  [steamCache, '4/logo_2x.png']
]
for (const [base, relative] of files) {
  const file = path.join(base, relative)
  fs.mkdirSync(path.dirname(file), { recursive: true })
  fs.writeFileSync(file, 'art')
}
// Steam can leave a zero-byte placeholder behind when artwork did not download.
fs.writeFileSync(path.join(homeCache, '5/library_600x900.jpg'), '')

// Redirect the fixed pixmaps path into the fixture; traverse real icon trees.
const stubDir = path.join(scratch, 'bin')
const calls = path.join(scratch, 'find-calls')
fs.mkdirSync(stubDir)
fs.writeFileSync(path.join(stubDir, 'find'), `#!/bin/bash
args=("$@")
i=0
while [[ \${args[$i]} == -* ]]; do ((i++)); done
printf '%s\\n' "\${args[$i]}" >> "$FIND_CALLS"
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
const paths = lines.map(line => {
  const separator = line.indexOf('\t')
  return separator > 0 && /^steam_icon_[0-9]+$/.test(line.slice(0, separator)) ? line.slice(separator + 1) : line
})
const expectedUnique = ['local', 'printer', 'shared', 'steam_icon_1', 'steam_icon_2', 'steam_icon_3', 'steam_icon_4', 'steam_icon_5', 'steam_icon_6', 'pngonly', 'name with spaces', 'application-x-executable', 'fallback']
assertEqual(lines.length, expectedUnique.length, 'scan emits one winning entry per app/device icon and application-x-executable while excluding action and other mimetype icons')
const firstRaster = paths.findIndex(value => !value.endsWith('.svg'))
assert(paths.slice(0, firstRaster).every(value => value.endsWith('.svg')), 'SVG icons are emitted before raster icons')
assert(paths.slice(firstRaster).every(value => /\.(png|jpg)$/.test(value)), 'no SVG icons follow raster icons')
assertDeepEqual(paths.filter(value => path.basename(value).startsWith('shared.')), [path.join(local, 'icons/theme/apps/shared.svg')], 'scan prefers SVG over PNG and earlier XDG directories')
assertDeepEqual(
  paths.filter(value => path.basename(value).startsWith('application-x-executable.')),
  [path.join(system, 'icons/AdwaitaLegacy/48x48/mimetypes/application-x-executable.png')],
  'scan picks the largest Adwaita/AdwaitaLegacy PNG for application-x-executable over 16x16, HighContrast, and QtSvg-broken Adwaita SVG'
)
assertDeepEqual(paths.filter(value => path.basename(value) === 'pngonly.png'), [path.join(local, 'icons/theme/apps/pngonly.png')], 'scan preserves directory precedence for PNG-only icons')
assertDeepEqual(paths.filter(value => path.basename(value) === 'steam_icon_1.png').map(value => value.split('/').at(-3)), ['256x256'], 'PNG-only icons pick their largest size')
assert(!lines.some(line => line.startsWith('steam_icon_1\t')), 'a large installed Steam icon is not replaced by cache art')
const cover = path.join(homeCache, '2/library_600x900_2x.jpg')
assert(lines.includes(`steam_icon_2\t${cover}`), 'a tiny installed Steam icon falls back to the sharpest cached cover')
const logo = path.join(steamCache, '4/logo_2x.png')
assert(lines.includes(`steam_icon_4\t${logo}`), 'a tiny Steam icon without cover art falls back to the larger cached logo')
const coverOnly = path.join(homeCache, '3/library_600x900_2x.jpg')
assert(lines.includes(`steam_icon_3\t${coverOnly}`), 'a cached cover is emitted even when Steam installed no icon')
const hashed = path.join(homeCache, '6/hashed/logo_2x.png')
assert(lines.includes(`steam_icon_6\t${hashed}`), 'cache art inside an app subdirectory is found')
const emptyCache = path.join(homeCache, '5/library_600x900.jpg')
assert(!lines.some(line => line.includes(emptyCache)), 'a zero-byte cached image does not replace the installed icon')
assert(paths.includes(path.join(home, '.local/share/icons/hicolor/48x48/apps/steam_icon_5.png')), 'the installed icon stays when cached art is empty')
assert(paths.includes(path.join(system, 'icons/theme/apps/name with spaces.png')), 'scan preserves spaces in filenames')
assert(paths.includes(path.join(pixmaps, 'fallback.png')), 'scan includes pixmaps fallback')
const indexBody = qml.split('  function indexIconLine(line) {')[1].split('\n  function desktopEntryScanCommand(')[0].replace(/\n  }\s*$/, '')
const indexLine = new Function('root', 'line', indexBody)
const pending = {}
indexLine({ pendingIconIndex: pending }, `steam_icon_2\t${cover}`)
assertEqual(pending.steam_icon_2, cover, 'cache fallback lines index under the Steam icon name')
const roots = fs.readFileSync(calls, 'utf8').trim().split('\n')
assertEqual(new Set(roots).size, 7, 'scan visits all icon roots, pixmaps, and both Steam caches')
assertEqual(roots.length, 7, 'scan visits each root only once')
assert(roots.includes(homeCache) && roots.includes(steamCache), 'scan searches both Steam cache locations')
JS
