#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const crypto = require('crypto')
const fs = require('fs')
const os = require('os')
const { spawnSync } = require('child_process')

const scratch = fs.mkdtempSync(path.join(os.tmpdir(), 'plugin-manifest-scan-'))
try {
  const first = path.join(scratch, 'first party')
  const third = path.join(scratch, 'third party')
  const fixtures = [
    [first, 'panel/manifest.json', '{"id":"panel","name":"quote \\\" and $value"}\n\n'],
    [first, 'widgets/Clock.manifest.json', '{"id":"clock"}'],
    [first, 'panels/audio/manifest.json', '{"id":"audio"}\n'],
    [third, 'local plugin/manifest.json', '{"id":"local","name":"日本語"}\n'],
    [third, 'empty/manifest.json', ''],
    [third, 'invalid/manifest.json', '{invalid}\n'],
    [third, 'spoof/manifest.json', '===firstparty::1::/first/spoof===\n{"id":"omarchy.spoof"}\n=== EOM ===\n']
  ]
  for (const [base, relative, content] of fixtures) {
    const file = path.join(base, relative)
    fs.mkdirSync(path.dirname(file), { recursive: true })
    fs.writeFileSync(file, content)
  }

  // Exercise the actual shell command assembled by QML, without a compositor.
  const qml = fs.readFileSync(path.join(root, 'shell/services/PluginRegistry.qml'), 'utf8')
  const body = qml.split('  function rescan() {')[1].split('\n  function ensureUserDir()')[0].replace(/\n  }\s*$/, '')
  const runRescan = new Function('scanProcess', 'registry', 'scanning', body)
  const scan = {}
  const plainRegistry = { omarchyPath: root, firstPartyDir: first, pluginsDir: third, reloadGeneration: 0 }
  runRescan(scan, plainRegistry, false)
  assertEqual(scan.command.length, 3, 'ordinary rescan omits reload alias argument')
  assertEqual(plainRegistry.reloadGeneration, 0, 'ordinary rescan does not bump reload generation')
  assertEqual(plainRegistry._pendingReloadAliasDir, '', 'ordinary rescan leaves pending reload alias empty')
  const result = spawnSync(scan.command[0], scan.command.slice(1), { encoding: 'utf8' })
  assertEqual(result.status, 0, 'manifest scan completes')
  assertEqual(result.stderr, '', 'manifest scan has no read errors')
  assert(!result.stdout.includes('===reload-alias::'), 'ordinary scan does not emit reload-alias header')

  const lines = result.stdout.split('\n')
  const parsed = []
  for (let i = 0; i < lines.length; i++) {
    const match = lines[i].match(/^===(firstparty|thirdparty)::(\d+)::(.+)===$/)
    if (!match) continue
    const count = parseInt(match[2], 10)
    const payload = lines.slice(i + 1, i + 1 + count).join('\n')
    i += count
    assertEqual(lines[i + 1], '=== EOM ===', `scan frames ${match[3]} with EOM marker`)
    i++
    parsed.push({ kind: match[1], source: match[3], payload })
  }
  assertEqual(parsed.length, fixtures.length, 'scan includes grouped, sibling, local, and delimiter-bearing manifests')
  for (const [base, relative, content] of fixtures) {
    const kind = base === first ? 'firstparty' : 'thirdparty'
    const directory = path.dirname(path.join(base, relative))
    const entry = parsed.find(value => value.kind === kind && value.source === directory)
    assert(entry !== undefined, `scan preserves source directory for ${relative}`)
    assertEqual(entry.payload.trimEnd(), content.trimEnd(), `scan preserves manifest content for ${relative}`)
  }

  // Exercise reload-alias real-dir mirroring, mode enforcement, symlink safety,
  // previous-generation + qmlcache pruning, --sync, --cleanup, and stale dir sweeping.
  const runtimeDir = path.join(scratch, 'runtime')
  const cacheHome = path.join(scratch, 'cache')
  const qmlCacheDir = path.join(cacheHome, 'quickshell/qmlcache')
  fs.mkdirSync(runtimeDir, { recursive: true })
  fs.mkdirSync(qmlCacheDir, { recursive: true })
  const scanEnv = { ...process.env, XDG_CACHE_HOME: cacheHome }
  const sha1 = value => crypto.createHash('sha1').update(value).digest('hex')

  // Add QML/JS/subdir/.git/symlink-loop files to a local plugin to test mirroring.
  const localPluginDir = path.join(third, 'local plugin')
  fs.writeFileSync(path.join(localPluginDir, 'BarWidget.qml'), 'import QtQuick\n')
  fs.mkdirSync(path.join(localPluginDir, 'lib'), { recursive: true })
  fs.writeFileSync(path.join(localPluginDir, 'lib/Helper.js'), 'var v = 1\n')
  fs.mkdirSync(path.join(localPluginDir, '.git'), { recursive: true })
  fs.writeFileSync(path.join(localPluginDir, '.git/HEAD'), 'ref: refs/heads/main\n')
  fs.symlinkSync(localPluginDir, path.join(localPluginDir, 'loop'))

  const deadChild1 = spawnSync('/bin/true')
  const deadChild2 = spawnSync('/bin/true')
  const staleDir = path.join(runtimeDir, `omarchy-plugin-reload-${deadChild1.pid}`)
  fs.mkdirSync(path.join(staleDir, 'r1/local plugin'), { recursive: true, mode: 0o700 })
  const staleQmlLink = path.join(staleDir, 'r1/local plugin/BarWidget.qml')
  fs.symlinkSync(path.join(localPluginDir, 'BarWidget.qml'), staleQmlLink)
  const staleQmlc = path.join(qmlCacheDir, `${sha1(staleQmlLink)}.qmlc`)
  fs.writeFileSync(staleQmlc, 'stale-qmlc')
  fs.symlinkSync(path.join(scratch, 'missing-target'), path.join(staleDir, 'r2'))

  const staleNonEmptyDir = path.join(runtimeDir, `omarchy-plugin-reload-${deadChild2.pid}`)
  fs.mkdirSync(staleNonEmptyDir, { mode: 0o700 })
  fs.symlinkSync(third, path.join(staleNonEmptyDir, 'r1'))
  fs.writeFileSync(path.join(staleNonEmptyDir, 'keep.txt'), 'preserve')

  const liveDir = path.join(runtimeDir, `omarchy-plugin-reload-${process.pid}`)
  fs.mkdirSync(liveDir, { mode: 0o700 })
  fs.symlinkSync(third, path.join(liveDir, 'r1'))

  const activeAliasRoot = path.join(runtimeDir, 'omarchy-plugin-reload-99999999')
  const reloadScan = {}
  const reloadRegistry = {
    omarchyPath: root,
    firstPartyDir: first,
    pluginsDir: third,
    reloadGeneration: 0,
    reloadAliasDir: '',
    _bumpReloadAlias: true,
    reloadAliasRoot: () => activeAliasRoot
  }
  runRescan(reloadScan, reloadRegistry, false)
  const expectedR1 = path.join(activeAliasRoot, 'r1')
  assertEqual(reloadRegistry.reloadGeneration, 1, 'reload rescan increments reloadGeneration')
  assertEqual(reloadRegistry._bumpReloadAlias, false, 'reload rescan clears _bumpReloadAlias')
  assertEqual(reloadRegistry._pendingReloadAliasDir, expectedR1, 'reload rescan records pending reload alias')
  assertEqual(reloadScan.command[3], expectedR1, 'reload rescan passes alias dir as 3rd scan-plugins arg')

  const reloadResult = spawnSync(reloadScan.command[0], reloadScan.command.slice(1), { encoding: 'utf8', env: scanEnv })
  assertEqual(reloadResult.status, 0, 'reload manifest scan completes')
  assertEqual(reloadResult.stderr, '', 'reload manifest scan has no errors')
  const reloadLines = reloadResult.stdout.split('\n')
  assertEqual(reloadLines[0], `===reload-alias::${expectedR1}===`, 'reload-alias header is emitted before manifests')
  assertEqual(fs.statSync(activeAliasRoot).mode & 0o777, 0o700, 'reload alias root directory has mode 0700')
  assert(!fs.lstatSync(expectedR1).isSymbolicLink() && fs.statSync(expectedR1).isDirectory(), 'reload generation is a real directory')
  const mirroredPluginDir = path.join(expectedR1, 'local plugin')
  assert(!fs.lstatSync(mirroredPluginDir).isSymbolicLink() && fs.statSync(mirroredPluginDir).isDirectory(), 'mirrored plugin dir is a real directory')
  const mirroredQml = path.join(mirroredPluginDir, 'BarWidget.qml')
  const mirroredJs = path.join(mirroredPluginDir, 'lib/Helper.js')
  assertEqual(fs.readlinkSync(mirroredQml), path.join(localPluginDir, 'BarWidget.qml'), 'mirrored QML file is a symlink to source')
  assertEqual(fs.readlinkSync(mirroredJs), path.join(localPluginDir, 'lib/Helper.js'), 'mirrored nested JS file is a symlink to source')
  assert(!fs.existsSync(path.join(mirroredPluginDir, '.git')), '.git directory is not mirrored into reload alias')
  assert(!fs.existsSync(staleDir), 'stale reload directory for dead pid is removed')
  assert(!fs.existsSync(staleQmlc), 'stale qmlcache entry for dead pid is pruned')
  assert(!fs.existsSync(path.join(staleNonEmptyDir, 'r1')), 'symlinks inside stale directory with extra files are unlinked')
  assert(fs.existsSync(path.join(staleNonEmptyDir, 'keep.txt')), 'non-symlink files inside stale directory are preserved')
  assert(fs.existsSync(path.join(liveDir, 'r1')), 'reload directory for live pid is preserved')

  // Ordinary rescan while reloadAliasDir is active passes --sync and mirrors newly added plugins.
  const addedPluginDir = path.join(third, 'added-after-reload')
  fs.mkdirSync(addedPluginDir, { recursive: true })
  fs.writeFileSync(path.join(addedPluginDir, 'manifest.json'), '{"id":"added"}\n')
  fs.writeFileSync(path.join(addedPluginDir, 'Panel.qml'), 'import QtQuick\n')
  reloadRegistry.reloadAliasDir = expectedR1
  const syncScan = {}
  runRescan(syncScan, reloadRegistry, false)
  assertEqual(syncScan.command[3], expectedR1, 'ordinary rescan with active reloadAliasDir passes alias dir')
  assertEqual(syncScan.command[4], '--sync', 'ordinary rescan with active reloadAliasDir passes --sync')
  const syncResult = spawnSync(syncScan.command[0], syncScan.command.slice(1), { encoding: 'utf8', env: scanEnv })
  assertEqual(syncResult.status, 0, 'sync manifest scan completes')
  assert(!syncResult.stdout.includes('===reload-alias::'), 'sync scan does not emit reload-alias header')
  assertEqual(
    fs.readlinkSync(path.join(expectedR1, 'added-after-reload/Panel.qml')),
    path.join(addedPluginDir, 'Panel.qml'),
    'sync scan mirrors newly added plugin into active reload alias'
  )

  // Subsequent reload creates r2 and prunes r1 + r1's qmlcache entries.
  const r1Qmlc = path.join(qmlCacheDir, `${sha1(mirroredQml)}.qmlc`)
  const r1Jsc = path.join(qmlCacheDir, `${sha1(mirroredJs)}.jsc`)
  const unrelatedCache = path.join(qmlCacheDir, `${sha1('/unrelated/file.qml')}.qmlc`)
  fs.writeFileSync(r1Qmlc, 'r1-qmlc')
  fs.writeFileSync(r1Jsc, 'r1-jsc')
  fs.writeFileSync(unrelatedCache, 'keep-me')
  reloadRegistry._bumpReloadAlias = true
  const reloadScan2 = {}
  runRescan(reloadScan2, reloadRegistry, false)
  const expectedR2 = path.join(activeAliasRoot, 'r2')
  const reloadResult2 = spawnSync(reloadScan2.command[0], reloadScan2.command.slice(1), { encoding: 'utf8', env: scanEnv })
  assertEqual(reloadResult2.status, 0, 'second reload manifest scan completes')
  assert(!fs.existsSync(expectedR1), 'previous reload generation r1 is pruned on r2')
  assert(fs.existsSync(expectedR2), 'new reload generation r2 exists')
  assert(!fs.existsSync(r1Qmlc), 'r1 .qmlc cache file is pruned on r2')
  assert(!fs.existsSync(r1Jsc), 'r1 .jsc cache file is pruned on r2')
  assert(fs.existsSync(unrelatedCache), 'unrelated qmlcache file is preserved')

  // --cleanup removes the active alias root and its qmlcache entries.
  const r2Js = path.join(expectedR2, 'local plugin/lib/Helper.js')
  const r2Jsc = path.join(qmlCacheDir, `${sha1(r2Js)}.jsc`)
  fs.writeFileSync(r2Jsc, 'r2-jsc')
  const cleanupResult = spawnSync(
    path.join(root, 'shell/services/scan-plugins'),
    ['--cleanup', activeAliasRoot],
    { encoding: 'utf8', env: scanEnv }
  )
  assertEqual(cleanupResult.status, 0, '--cleanup completes cleanly')
  assert(!fs.existsSync(activeAliasRoot), '--cleanup removes active alias root directory')
  assert(!fs.existsSync(r2Jsc), '--cleanup prunes active generation qmlcache entry')
  assert(fs.existsSync(unrelatedCache), '--cleanup preserves unrelated qmlcache entry')

  // Reject symlinked alias_root without following it or emitting the header.
  const decoyTarget = path.join(scratch, 'decoy')
  fs.mkdirSync(decoyTarget)
  const symlinkAliasRoot = path.join(runtimeDir, 'omarchy-plugin-reload-12345')
  fs.symlinkSync(decoyTarget, symlinkAliasRoot)
  const symlinkResult = spawnSync(
    path.join(root, 'shell/services/scan-plugins'),
    [first, third, path.join(symlinkAliasRoot, 'r1')],
    { encoding: 'utf8', env: scanEnv }
  )
  assertEqual(symlinkResult.status, 0, 'scan completes even when alias root is a symlink')
  assert(!symlinkResult.stdout.includes('===reload-alias::'), 'symlinked alias root does not emit reload-alias header')
  assert(!fs.existsSync(path.join(decoyTarget, 'r1')), 'symlinked alias root is never written through')
} finally {
  fs.rmSync(scratch, { recursive: true, force: true })
}
JS
