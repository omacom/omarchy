#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')

const pluginsDir = path.join(root, 'shell/plugins')
const kindEntryPoints = {
  'bar': 'bar',
  'bar-widget': 'barWidget',
  'menu': 'menu',
  'overlay': 'overlay',
  'panel': 'panel',
  'service': 'service'
}

function isPlainObject(value) {
  return !!value && typeof value === 'object' && !Array.isArray(value)
}

function walk(dir) {
  const rows = []
  for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
    const fullPath = path.join(dir, entry.name)
    if (entry.isDirectory()) {
      rows.push(...walk(fullPath))
    } else if (entry.isFile() && (entry.name === 'manifest.json' || entry.name.endsWith('.manifest.json'))) {
      rows.push(fullPath)
    }
  }
  return rows.sort()
}

function relativeFromPlugins(filePath) {
  return path.relative(pluginsDir, filePath).split(path.sep).join('/')
}

function sourceDirForManifest(manifestPath) {
  return path.dirname(manifestPath)
}

const errors = []

function check(condition, detail) {
  if (!condition) errors.push(detail)
}

function assertSafeEntryPoint(manifest, manifestPath, key, value) {
  const label = `${manifest.id} ${key} entry point`
  check(typeof value === 'string' && value.length > 0, `${label} must be a non-empty string`)
  check(!path.isAbsolute(value), `${label} must be relative`)
  check(!String(value).split(/[\\/]+/).includes('..'), `${label} must stay inside plugin source`)
  check(fs.existsSync(path.join(sourceDirForManifest(manifestPath), String(value))), `${label} file must exist`)
}

const manifests = walk(pluginsDir)
const manifestPaths = manifests.map(relativeFromPlugins)
const manifestSet = new Set(manifestPaths)
const groupedPluginRoots = new Set(['panels', 'services'])

assert(manifests.length > 0, 'plugin manifests are present')

for (const entry of fs.readdirSync(pluginsDir, { withFileTypes: true })) {
  if (!entry.isDirectory() || groupedPluginRoots.has(entry.name)) continue
  check(
    manifestSet.has(`${entry.name}/manifest.json`),
    `top-level plugin ${entry.name} must have a manifest`
  )
}

for (const groupName of groupedPluginRoots) {
  const groupRoot = path.join(pluginsDir, groupName)
  if (!fs.existsSync(groupRoot)) continue

  for (const entry of fs.readdirSync(groupRoot, { withFileTypes: true })) {
    if (!entry.isDirectory()) continue
    check(
      manifestSet.has(`${groupName}/${entry.name}/manifest.json`),
      `${groupName} plugin ${entry.name} must have a manifest`
    )
  }
}

for (const manifestPath of manifestPaths) {
  const depth = manifestPath.split('/').length
  check(depth >= 2 && depth <= 3, `${manifestPath} must be discoverable by PluginRegistry`)
}

const ids = new Set()
for (const manifestPath of manifests) {
  const relativePath = relativeFromPlugins(manifestPath)
  let manifest = null
  try {
    manifest = JSON.parse(fs.readFileSync(manifestPath, 'utf8'))
  } catch (error) {
    errors.push(`${relativePath} must parse as JSON: ${error.message}`)
    continue
  }

  check(isPlainObject(manifest), `${relativePath} must parse to an object`)
  if (!isPlainObject(manifest)) continue

  check(manifest.schemaVersion === 1, `${relativePath} must use schema version 1`)

  for (const field of ['id', 'name', 'version', 'description']) {
    check(typeof manifest[field] === 'string' && manifest[field].length > 0, `${manifest.id || relativePath} must have ${field}`)
  }

  check(String(manifest.id).startsWith('omarchy.'), `${manifest.id} must use the first-party namespace`)
  check(!String(manifest.id).includes('/') && !String(manifest.id).includes('..'), `${manifest.id} must be safe as a plugin id`)
  check(!ids.has(manifest.id), `${manifest.id} must be unique`)
  ids.add(manifest.id)

  check(Array.isArray(manifest.kinds) && manifest.kinds.length > 0, `${manifest.id} must declare plugin kinds`)
  check(
    JSON.stringify([...new Set(manifest.kinds || [])]) === JSON.stringify(manifest.kinds || []),
    `${manifest.id} must not duplicate plugin kinds`
  )
  check(isPlainObject(manifest.entryPoints), `${manifest.id} must have an entryPoints object`)

  for (const kind of manifest.kinds || []) {
    check(kindEntryPoints[kind], `${manifest.id} must use supported plugin kind ${kind}`)
    const entryPointKey = kindEntryPoints[kind]
    check(manifest.entryPoints && manifest.entryPoints[entryPointKey], `${manifest.id} must declare ${entryPointKey} entry point`)
  }

  for (const key of Object.keys(manifest.entryPoints || {})) {
    check(Object.values(kindEntryPoints).includes(key), `${manifest.id} entry point ${key} must be a supported key`)
    assertSafeEntryPoint(manifest, manifestPath, key, manifest.entryPoints[key])
  }

  if (manifest.keepLoaded !== undefined) {
    check(typeof manifest.keepLoaded === 'boolean', `${manifest.id} keepLoaded must be boolean when present`)
  }

  if ((manifest.kinds || []).includes('bar-widget')) {
    check(isPlainObject(manifest.barWidget), `${manifest.id} must have barWidget metadata`)
    for (const field of ['displayName', 'description', 'category']) {
      check(
        manifest.barWidget && typeof manifest.barWidget[field] === 'string' && manifest.barWidget[field].length > 0,
        `${manifest.id} barWidget metadata must have ${field}`
      )
    }
    check(manifest.barWidget && typeof manifest.barWidget.allowMultiple === 'boolean', `${manifest.id} barWidget allowMultiple must be boolean`)
    if (manifest.barWidget && manifest.barWidget.defaultSection !== undefined) {
      check(
        ['left', 'centerBegin', 'center', 'centerEnd', 'right'].includes(manifest.barWidget.defaultSection),
        `${manifest.id} barWidget defaultSection must be left, centerBegin, center, centerEnd, or right`
      )
    }
  }

  if (relativePath.endsWith('.manifest.json')) {
    check(JSON.stringify(manifest.kinds) === JSON.stringify(['bar-widget']), `${manifest.id} sibling manifest must be a bar widget`)
  }

  const clonePaths = manifest.omarchy?.clonePaths
  if (clonePaths !== undefined) {
    check(Array.isArray(clonePaths), `${manifest.id} omarchy.clonePaths must be an array`)
    const cloneTargets = new Set()
    for (const clonePath of Array.isArray(clonePaths) ? clonePaths : []) {
      const valid = isPlainObject(clonePath)
        && typeof clonePath.source === 'string'
        && /^[A-Za-z0-9_./-]+$/.test(clonePath.source)
        && typeof clonePath.target === 'string'
        && /^[A-Za-z0-9_./-]+$/.test(clonePath.target)
        && !clonePath.target.startsWith('/')
        && !clonePath.target.includes('..')
      check(
        valid,
        `${manifest.id} clone paths must have safe source and target paths`
      )
      if (valid) {
        check(
          fs.existsSync(path.resolve(path.dirname(manifestPath), clonePath.source)),
          `${manifest.id} clone source ${clonePath.source} must exist`
        )
        check(!cloneTargets.has(clonePath.target), `${manifest.id} clone target ${clonePath.target} must be unique`)
        cloneTargets.add(clonePath.target)
      }
    }
  }
}

// A plugin rescan recreates every service that is not kept loaded. For the
// lock, a polkit prompt or the idle timer that locks the session, that means a
// lock or an authentication dropped mid-flight.
const manifestsById = Object.fromEntries(manifests.map(manifestPath => {
  const manifest = JSON.parse(fs.readFileSync(manifestPath, 'utf8'))
  return [manifest.id, manifest]
}))
for (const id of ['omarchy.lock', 'omarchy.polkit', 'omarchy.idle']) {
  check(manifestsById[id]?.keepLoaded === true, `${id} must stay loaded across plugin reloads`)
}

const shellSource = fs.readFileSync(path.join(root, 'shell/shell.qml'), 'utf8')
const publicManifestMatch = shellSource.match(/function publicPluginManifest\(manifest\) \{[\s\S]*?\n  \}/)
check(!!publicManifestMatch, 'publicPluginManifest is defined')
if (publicManifestMatch) {
  const host = {}
  require('vm').runInNewContext(`${publicManifestMatch[0]}\nthis.publicPluginManifest = publicPluginManifest`, host)
  const raw = { id: 'acme.demo', __sourceDir: '/plugins/acme.demo', __isFirstParty: false, __hostCapabilities: ['authentication'] }
  const copy = host.publicPluginManifest(raw)
  check(copy.__sourceDir === '/plugins/acme.demo', 'third-party manifests keep their own source directory')
  check(!('__isFirstParty' in copy) && !('__hostCapabilities' in copy), 'third-party manifests drop host trust markers')
  copy.__sourceDir = '/elsewhere'
  check(raw.__sourceDir === '/plugins/acme.demo', 'a plugin editing its manifest copy cannot move the registry entry')
}

assert(errors.length === 0, 'plugin manifests match shell registry contract', errors.join('\n'))
JS

# A call shortcut can arrive before a panel without keepLoaded has been opened.
# Drive the real shell helpers: queue the call, then deliver it once the loader
# mounts, the same order the Instantiator uses.
run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')

const source = fs.readFileSync(path.join(root, 'shell/shell.qml'), 'utf8')
function qmlFunction(name) {
  const match = source.match(new RegExp(`  function ${name}\\([\\s\\S]*?\\n  \\}`))
  if (!match) fail(`shell.qml defines ${name}`)
  return match[0]
}

const calls = []
const shell = {
  pluginRegistry: {
    installedPlugins: {
      'acme.todos': { kinds: ['panel'] }
    },
    resolveEnabledId: id => id,
    isEnabled: id => id === 'acme.todos'
  },
  panelLoaders: {},
  pendingPayloads: {},
  pendingCalls: {},
  openPanelIds: {},
  serviceFor: () => null
}
shell.shell = shell
vm.createContext(shell)
for (const name of ['panelPluginCanLoad', 'queuePanelCall', 'deliverIfLoaded', 'invokeCallTarget', 'callIfLoaded']) {
  vm.runInContext(qmlFunction(name), shell)
}

assertEqual(shell.callIfLoaded('acme.todos', 'capture', '{}'), 'unknown', 'call on an unopened panel stays unknown until the method can run')
assertEqual(JSON.stringify(shell.pendingCalls['acme.todos']), JSON.stringify([{ method: 'capture', arg: '{}' }]), 'call on an unopened panel is queued until the loader mounts')

shell.panelLoaders['acme.todos'] = {
  item: {
    opened: false,
    capture(arg) { calls.push(arg) },
    open() { this.opened = true }
  }
}
shell.deliverIfLoaded('acme.todos')
assertEqual(JSON.stringify(calls), JSON.stringify(['{}']), 'queued panel call runs once the loader mounts')
assertEqual(shell.pendingCalls['acme.todos'], undefined, 'delivered panel calls leave the queue')
assertEqual(shell.callIfLoaded('acme.todos', 'open', '{}'), 'ok', 'call on a loaded panel runs the method')
assertEqual(shell.panelLoaders['acme.todos'].item.opened, true, 'calling open marks the panel opened')
shell.queuePanelCall('acme.todos', 'open', '{}')
shell.panelLoaders['acme.todos'].item.opened = false
shell.openPanelIds = {}
shell.deliverIfLoaded('acme.todos')
assertEqual(shell.openPanelIds['acme.todos'], true, 'a queued open keeps the host tracking the panel')
assertEqual(shell.callIfLoaded('acme.todos', 'capture', '{}'), 'ok', 'call on a loaded panel runs the method')
assertEqual(shell.callIfLoaded('acme.todos', 'ping', '{}'), 'unknown', 'missing method on a loaded panel stays unknown')
assertEqual(shell.pendingCalls['acme.todos'], undefined, 'missing method on a loaded panel is not queued')

assertEqual(shell.callIfLoaded('acme.missing', 'capture', '{}'), 'unknown', 'call on a plugin that cannot load stays unknown')
JS
