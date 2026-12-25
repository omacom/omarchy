#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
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
  const scan = {}
  const links = path.join(scratch, 'links')
  new Function('scanProcess', 'registry', 'scanning', body)(scan, { omarchyPath: root, firstPartyDir: first, pluginsDir: third, linkDir: links, installedPlugins: {} }, false)
  const result = spawnSync(scan.command[0], scan.command.slice(1), { encoding: 'utf8' })
  assertEqual(result.status, 0, 'manifest scan completes')
  assertEqual(result.stderr, '', 'manifest scan has no read errors')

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
    // A local plugin's folder comes through its link.
    const real = match[3].startsWith(links + '/') ? match[3].slice(match[3].indexOf('/', links.length + 1)) : match[3]
    parsed.push({ kind: match[1], source: real, payload })
  }
  assertEqual(parsed.length, fixtures.length, 'scan includes grouped, sibling, local, and delimiter-bearing manifests')
  for (const [base, relative, content] of fixtures) {
    const kind = base === first ? 'firstparty' : 'thirdparty'
    const directory = path.dirname(path.join(base, relative))
    const entry = parsed.find(value => value.kind === kind && value.source === directory)
    assert(entry !== undefined, `scan preserves source directory for ${relative}`)
    assertEqual(entry.payload.trimEnd(), content.trimEnd(), `scan preserves manifest content for ${relative}`)
  }

  const code = path.join(third, 'local plugin', 'Widget.qml')
  const sibling = path.join(third, 'local plugin-x')
  fs.mkdirSync(sibling)
  fs.writeFileSync(path.join(sibling, 'manifest.json'), '{}')
  const codeDirs = (...keep) => {
    const out = spawnSync(scan.command[0], [...scan.command.slice(1, 4), ...keep], { encoding: 'utf8' }).stdout
    return ['local plugin', 'local plugin-x'].map(name => out.match(new RegExp(`::(${links}/${name}-[0-9a-f]{32}/.*)===`))[1])
  }
  fs.writeFileSync(code, 'Item {}')
  const [before, siblingBefore] = codeDirs()
  assert(fs.existsSync(path.join(before, 'Widget.qml')), 'a local plugin loads through a link to its folder')
  fs.writeFileSync(path.join(third, 'local plugin', 'notes.txt'), 'x')
  fs.symlinkSync('user@host.1', path.join(third, 'local plugin', '.#Widget.qml'))
  assertEqual(codeDirs()[0], before, 'a data file or an editor lock file leaves a plugin on its link')
  fs.mkdirSync(path.join(third, 'local plugin', '.venv'))
  fs.writeFileSync(path.join(third, 'local plugin', '.venv', 'tool.js'), 'x')
  assertEqual(codeDirs()[0], before, 'code in a hidden folder leaves a plugin on its link')
  fs.rmSync(code)
  fs.writeFileSync(code, 'Item {}')
  assertEqual(codeDirs(before)[0], before, 'a plugin that keeps its running code keeps its link')
  const [after, siblingAfter] = codeDirs()
  assert(after !== before && !fs.existsSync(before), 'an edited plugin gets a new link in place of its old one')
  assertEqual(siblingAfter, siblingBefore, 'an edit leaves other plugins on their links')
  fs.mkdirSync(path.join(third, 'local plugin', 'node_modules'))
  fs.writeFileSync(path.join(third, 'local plugin', 'node_modules', 'dep.js'), 'x')
  assert(codeDirs()[0] !== after, 'an edit under node_modules reloads the plugin')
  const [withModules] = codeDirs()
  fs.mkdirSync(path.join(third, 'local plugin', 'sub'))
  fs.writeFileSync(path.join(third, 'local plugin', 'sub', 'manifest.json'), '{}')
  assertEqual(codeDirs()[0], withModules, 'a manifest.json in a subfolder leaves a plugin on its link')
  const manifest = path.join(third, 'local plugin', 'manifest.json')
  fs.writeFileSync(manifest, fs.readFileSync(manifest))
  assert(codeDirs()[0] !== withModules, 'saving the plugin manifest.json reloads the plugin')
} finally {
  fs.rmSync(scratch, { recursive: true, force: true })
}
JS
