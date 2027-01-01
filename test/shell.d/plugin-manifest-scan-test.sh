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

  // Exercise ensureUserDir() binary discovery across bin/, cmd/*/build/, and PATH.
  const qml = fs.readFileSync(path.join(root, 'shell/services/PluginRegistry.qml'), 'utf8')
  const initBody = qml.split('  function ensureUserDir() {')[1].split('\n  function localPluginIdForPath')[0].replace(/\n  }\s*$/, '')
  const runInit = (omarchyPath, extraPath) => {
    const init = {}
    new Function('initProcess', 'registry', initBody)(init, { omarchyPath, pluginsDir: third })
    const env = { ...process.env, PATH: extraPath ? `${extraPath}:${process.env.PATH}` : process.env.PATH }
    const r = spawnSync(init.command[0], init.command.slice(1), { encoding: 'utf8', env })
    assertEqual(r.status, 0, 'ensureUserDir command succeeds')
    return r.stdout.trim()
  }
  const fakeRoot = path.join(scratch, 'fake-omarchy')
  const fakeBinCore = path.join(fakeRoot, 'bin/omarchy-plugin-watch-core')
  const fakeBuildCore = path.join(fakeRoot, 'cmd/omarchy-plugin-watch/build/omarchy-plugin-watch-core')
  const fakePathDir = path.join(scratch, 'fake-path')
  const fakePathCore = path.join(fakePathDir, 'omarchy-plugin-watch-core')
  for (const p of [fakeBinCore, fakeBuildCore, fakePathCore]) {
    fs.mkdirSync(path.dirname(p), { recursive: true })
    fs.writeFileSync(p, '#!/bin/sh\nexit 0\n', { mode: 0o755 })
  }
  assertEqual(runInit(fakeRoot, fakePathDir), fakeBinCore, 'ensureUserDir prefers checkout bin/omarchy-plugin-watch-core')
  fs.unlinkSync(fakeBinCore)
  assertEqual(runInit(fakeRoot, fakePathDir), fakeBuildCore, 'ensureUserDir falls back to cmd/omarchy-plugin-watch/build/omarchy-plugin-watch-core')
  fs.unlinkSync(fakeBuildCore)
  assertEqual(runInit(fakeRoot, fakePathDir), fakePathCore, 'ensureUserDir falls back to omarchy-plugin-watch-core on PATH')

  // Exercise the actual shell command assembled by QML, without a compositor.
  const body = qml.split('  function rescan() {')[1].split('\n  function ensureUserDir()')[0].replace(/\n  }\s*$/, '')
  const resolvedBin = runInit(root, '')
  const variants = [{ label: 'scan-plugins', pluginWatchBin: '' }]
  if (resolvedBin) variants.push({ label: 'pluginWatchBin', pluginWatchBin: resolvedBin })

  for (const variant of variants) {
    const scan = {}
    new Function('scanProcess', 'registry', 'scanning', body)(
      scan,
      { omarchyPath: root, firstPartyDir: first, pluginsDir: third, pluginWatchBin: variant.pluginWatchBin },
      false
    )
    const result = spawnSync(scan.command[0], scan.command.slice(1), { encoding: 'utf8' })
    assertEqual(result.status, 0, `manifest scan (${variant.label}) completes`)
    assertEqual(result.stderr, '', `manifest scan (${variant.label}) has no read errors`)

    const lines = result.stdout.split('\n')
    const parsed = []
    for (let i = 0; i < lines.length; i++) {
      const match = lines[i].match(/^===(firstparty|thirdparty)::(\d+)::(.+)===$/)
      if (!match) continue
      const count = parseInt(match[2], 10)
      const payload = lines.slice(i + 1, i + 1 + count).join('\n')
      i += count
      assertEqual(lines[i + 1], '=== EOM ===', `scan (${variant.label}) frames ${match[3]} with EOM marker`)
      i++
      parsed.push({ kind: match[1], source: match[3], payload })
    }
    assertEqual(parsed.length, fixtures.length, `scan (${variant.label}) includes grouped, sibling, local, and delimiter-bearing manifests`)
    for (const [base, relative, content] of fixtures) {
      const kind = base === first ? 'firstparty' : 'thirdparty'
      const directory = path.dirname(path.join(base, relative))
      const entry = parsed.find(value => value.kind === kind && value.source === directory)
      assert(entry !== undefined, `scan (${variant.label}) preserves source directory for ${relative}`)
      assertEqual(entry.payload.trimEnd(), content.trimEnd(), `scan (${variant.label}) preserves manifest content for ${relative}`)
    }
  }
} finally {
  fs.rmSync(scratch, { recursive: true, force: true })
}
JS
