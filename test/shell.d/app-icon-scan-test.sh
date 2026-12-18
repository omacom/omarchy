#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const os = require('os')
const vm = require('vm')
const { spawnSync } = require('child_process')
const scratch = fs.mkdtempSync(path.join(os.tmpdir(), 'app-icon-scan-'))
process.on('exit', () => fs.rmSync(scratch, { recursive: true, force: true }))

const home = path.join(scratch, 'home')
const local = path.join(scratch, 'local share')
const system = path.join(scratch, 'system')
const pixmaps = path.join(scratch, 'pixmaps')
const homeCache = path.join(home, '.local/share/Steam/appcache/librarycache')
const steamCache = path.join(home, '.steam/steam/appcache/librarycache')
const flatpakHome = path.join(home, '.var/app/com.valvesoftware.Steam')
const flatpakCache = path.join(flatpakHome, '.local/share/Steam/appcache/librarycache')
const flatpakAltCache = path.join(flatpakHome, '.steam/steam/appcache/librarycache')
const linkedCache = path.join(scratch, 'linked-cache')
// The XDG cache is a symlink to the Steam cache, as it is on many systems.
fs.mkdirSync(steamCache, { recursive: true })
fs.mkdirSync(path.dirname(homeCache), { recursive: true })
fs.symlinkSync(steamCache, homeCache)
const files = [
  [home, '.icons/theme/apps/shared.png'],
  [home, '.icons/theme/apps/local.svg'],
  [home, '.local/share/icons/theme/devices/printer.svg'],
  ...['32x32', '256x256', '24x24', '128x128', '48x48'].map(size => [home, `.local/share/icons/hicolor/${size}/apps/steam_icon_1.png`]),
  ...['32x32', '48x48'].map(size => [home, `.local/share/icons/hicolor/${size}/apps/steam_icon_2.png`]),
  ...['5', '6'].map(app => [home, `.local/share/icons/hicolor/48x48/apps/steam_icon_${app}.png`]),
  [home, '.local/share/icons/hicolor/128x128/apps/steam_icon_7.png'],
  [home, '.local/share/icons/hicolor/48x48/apps/steam_icon_4.png'],
  [home, '.local/share/icons/hicolor/apps/steam_icon_8.png'],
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
  [steamCache, '1/library_600x900_2x.jpg'],
  [steamCache, '2/library_600x900_2x.jpg'],
  [steamCache, '2/library_600x900.jpg'],
  [steamCache, '2/logo.png'],
  [steamCache, '3/library_600x900_2x.jpg'],
  [steamCache, '5/library_600x900.jpg'],
  [steamCache, '7/library_600x900_2x.jpg'],
  [steamCache, '8/library_600x900_2x.jpg'],
  [linkedCache, 'hashed/logo_2x.png'],
  [flatpakHome, '.icons/hicolor/48x48/apps/steam_icon_10.png'],
  [flatpakHome, '.local/share/icons/hicolor/48x48/apps/steam_icon_9.png'],
  [flatpakCache, '9/library_600x900_2x.jpg'],
  [flatpakAltCache, '10/logo_2x.png'],
  [steamCache, '4/logo.png'],
  [steamCache, '4/logo_2x.png']
]
for (const [base, relative] of files) {
  const file = path.join(base, relative)
  fs.mkdirSync(path.dirname(file), { recursive: true })
  fs.writeFileSync(file, 'art')
}
// Exercise find -L through an app directory that Steam stores elsewhere.
fs.symlinkSync(linkedCache, path.join(steamCache, '6'))
// Steam can leave a zero-byte placeholder behind when artwork did not download.
fs.writeFileSync(path.join(steamCache, '5/library_600x900.jpg'), '')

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
  env: { ...process.env, HOME: home, XDG_DATA_HOME: path.join(home, '.local/share'), XDG_DATA_DIRS: `${local}:${system}`, PATH: `${stubDir}:${process.env.PATH}`, FIND_CALLS: calls, PIXMAPS: pixmaps }
})
assertEqual(result.status, 0, 'icon scan completes')
const lines = result.stdout.trim().split('\n')
const paths = lines.map(line => {
  const separator = line.indexOf('\t')
  return separator > 0 && /^steam_icon_[0-9]+$/.test(line.slice(0, separator)) ? line.slice(separator + 1).split('\t')[0] : line
})
const expectedUnique = ['local', 'printer', 'shared', 'steam_icon_1', 'steam_icon_2', 'steam_icon_3', 'steam_icon_4', 'steam_icon_5', 'steam_icon_6', 'steam_icon_7', 'steam_icon_8', 'steam_icon_9', 'steam_icon_10', 'pngonly', 'name with spaces', 'application-x-executable', 'fallback']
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
const cover = path.join(steamCache, '2/library_600x900_2x.jpg')
const installedTwo = path.join(home, '.local/share/icons/hicolor/48x48/apps/steam_icon_2.png')
assert(lines.includes(`steam_icon_2\t${cover}\t${installedTwo}`), 'a tiny installed Steam icon falls back to the sharpest cached cover and keeps its installed icon as a secondary fallback')
const logo = path.join(steamCache, '4/logo_2x.png')
const installedFour = path.join(home, '.local/share/icons/hicolor/48x48/apps/steam_icon_4.png')
assert(lines.includes(`steam_icon_4\t${logo}\t${installedFour}`), 'a tiny Steam icon without cover art falls back to the larger cached logo and keeps its installed fallback')
const coverOnly = path.join(steamCache, '3/library_600x900_2x.jpg')
assert(lines.includes(`steam_icon_3\t${coverOnly}`), 'a cached cover is emitted even when Steam installed no icon')
const hashed = path.join(steamCache, '6/hashed/logo_2x.png')
const installedSix = path.join(home, '.local/share/icons/hicolor/48x48/apps/steam_icon_6.png')
assert(lines.includes(`steam_icon_6\t${hashed}\t${installedSix}`), 'cache art inside a symlinked app subdirectory is found')
const emptyCache = path.join(steamCache, '5/library_600x900.jpg')
assert(!lines.some(line => line.includes(emptyCache)), 'a zero-byte cached image does not replace the installed icon')
assert(paths.includes(path.join(home, '.local/share/icons/hicolor/48x48/apps/steam_icon_5.png')), 'the installed icon stays when cached art is empty')
assert(paths.includes(path.join(home, '.local/share/icons/hicolor/128x128/apps/steam_icon_7.png')), 'an installed icon at the 128px threshold is not treated as tiny')
assert(!lines.some(line => line.startsWith('steam_icon_7\t')), 'the 128px boundary keeps the installed icon')
assert(paths.includes(path.join(home, '.local/share/icons/hicolor/apps/steam_icon_8.png')), 'an installed icon without a size directory is kept')
assert(!lines.some(line => line.startsWith('steam_icon_8\t')), 'an unknown installed icon size is not treated as tiny')
const flatpakCover = path.join(flatpakCache, '9/library_600x900_2x.jpg')
const flatpakInstalled = path.join(flatpakHome, '.local/share/icons/hicolor/48x48/apps/steam_icon_9.png')
assert(lines.includes(`steam_icon_9\t${flatpakCover}\t${flatpakInstalled}`), 'Flatpak Steam covers and icons resolve under the sandbox data root')
const flatpakAltLogo = path.join(flatpakAltCache, '10/logo_2x.png')
const flatpakAltInstalled = path.join(flatpakHome, '.icons/hicolor/48x48/apps/steam_icon_10.png')
assert(lines.includes(`steam_icon_10\t${flatpakAltLogo}\t${flatpakAltInstalled}`), 'Flatpak Steam legacy roots resolve covers and icons')
assert(paths.includes(path.join(system, 'icons/theme/apps/name with spaces.png')), 'scan preserves spaces in filenames')
assert(paths.includes(path.join(pixmaps, 'fallback.png')), 'scan includes pixmaps fallback')
const indexBody = qml.split('  function indexIconLine(line) {')[1].split('\n  function desktopEntryScanCommand(')[0].replace(/\n  }\s*$/, '')
const indexLine = new Function('root', 'line', indexBody)
const indexed = {}
const fallback = {}
indexLine({ pendingIconIndex: indexed, pendingIconFallbackIndex: fallback }, `steam_icon_2\t${cover}\t${installedTwo}`)
assertEqual(indexed.steam_icon_2, cover, 'cache fallback lines index under the Steam icon name')
assertEqual(fallback.steam_icon_2, installedTwo, 'the installed icon behind a cache fallback is indexed separately')
indexLine({ pendingIconIndex: indexed, pendingIconFallbackIndex: fallback }, `steam_icon_3\t${coverOnly}`)
assertEqual(fallback.steam_icon_3, undefined, 'a fallback-only cache cover records no installed icon fallback')
const fallbackFn = qml.match(/function iconFallbackSource\(icon\) \{[\s\S]*?\n  \}/)[0]
const fallbackState = {
  themeRevision: 3,
  userIconsPath: '/user/icons/',
  iconIndex: { steam_icon_2: '/home/user/.steam/steam/appcache/librarycache/2/library.jpg', steam_icon_3: '/home/user/.steam/steam/appcache/librarycache/3/cover.jpg', local: '/cache/local.jpg', other: '/cache/other.jpg' },
  iconFallbackIndex: { steam_icon_2: '/user/icons/steam_icon_2.png', local: '/cache/local-installed.png' },
  iconSource: function(name) { return name === 'application-x-executable' ? 'image://icon/application-x-executable' : '' }
}
const fallbackCtx = {
  root: fallbackState,
  Util: { fileUrl: value => 'file://' + value },
  Quickshell: { iconPath: name => name === 'known' ? 'image://icon/known' : '' }
}
vm.runInNewContext(fallbackFn, fallbackCtx)
assertEqual(fallbackCtx.iconFallbackSource(['missing', 'steam_icon_2']), 'file:///user/icons/steam_icon_2.png?theme=3', 'a covered tiny icon resolves its installed file with the theme revision')
assertEqual(fallbackCtx.iconFallbackSource('local'), 'file:///cache/local-installed.png', 'installed fallbacks outside the user icon path are not theme-busted')
assertEqual(fallbackCtx.iconFallbackSource(['known', 'steam_icon_2']), '', 'a primary resolved outside the cache alias has no installed fallback')
assertEqual(fallbackCtx.iconFallbackSource([{ bad: true }, '/abs/path.png']), '', 'direct paths and invalid candidates resolve no fallback')
assertEqual(fallbackCtx.iconFallbackSource('steam_icon_3'), 'image://icon/application-x-executable', 'a cover-only cache icon falls back to the generic application icon')
assertEqual(fallbackCtx.iconFallbackSource('other'), '', 'an indexed non-cache icon does not short-circuit with the generic fallback')
assertEqual(fallbackCtx.iconFallbackSource('steam_icon_9'), '', 'an unindexed icon alias has no fallback')
const roots = fs.readFileSync(calls, 'utf8').trim().split('\n')
assertEqual(new Set(roots).size, 10, 'scan visits each icon root, pixmaps, and one Steam cache')
assertEqual(roots.length, 10, 'scan visits each root only once')
assert(roots.includes(steamCache), 'scan searches the real Steam cache location')
assert(roots.includes(flatpakCache), 'scan searches the Flatpak Steam data cache')
assert(roots.includes(flatpakAltCache), 'scan searches the Flatpak Steam legacy cache')
assert(roots.includes(path.join(flatpakHome, '.local/share/icons')), 'scan searches Flatpak installed icons')
assert(roots.includes(path.join(flatpakHome, '.icons')), 'scan searches legacy Flatpak installed icons')
assert(!roots.includes(homeCache), 'scan skips a Steam cache that resolves to the same directory')
assertEqual(roots.filter(root => root === steamCache).length, 1, 'scan does not walk the same Steam cache twice')
JS

run_qml_fixture app-icon-fallback "dock icon fallback replaces and fades without blanking" Commons
