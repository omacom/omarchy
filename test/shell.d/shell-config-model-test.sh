#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const model = requireFromRoot('shell/Commons/ShellConfigModel.js')

const defaults = { version: 1, bar: { position: 'top' }, plugins: [] }
const user = { version: 1, bar: { position: 'bottom' }, plugins: [{ id: 'omakade.guide' }] }
const userRaw = JSON.stringify(user)

// Startup with empty file uses defaults and stays writable.
assertDeepEqual(
  model.resolveShellConfig('', defaults, defaults, false),
  { config: defaults, unreadable: false, hadValidUserConfig: false },
  'empty initial shell.json falls back to defaults'
)

// Valid user config becomes active and marks hadValidUserConfig.
assertDeepEqual(
  model.resolveShellConfig(userRaw, defaults, defaults, false),
  { config: user, unreadable: false, hadValidUserConfig: true },
  'valid user shell.json overrides defaults'
)

// A transient empty read after a valid load preserves previous config and blocks writes.
assertDeepEqual(
  model.resolveShellConfig('', defaults, user, true),
  { config: user, unreadable: true, hadValidUserConfig: true },
  'empty reload after valid user config preserves previous config and marks unreadable'
)

// Deleting shell.json after a valid load restores defaults and stays writable.
assertDeepEqual(
  model.resolveShellConfig('', defaults, user, true, false),
  { config: defaults, unreadable: false, hadValidUserConfig: false },
  'missing shell.json after valid user config restores defaults and clears the write guard'
)

// A missing file wins even if stale text is passed in.
assertDeepEqual(
  model.resolveShellConfig(userRaw, defaults, user, true, false),
  { config: defaults, unreadable: false, hadValidUserConfig: false },
  'missing shell.json ignores stale text and restores defaults'
)

// Invalid JSON after a valid load falls back to defaults and blocks writes.
assertDeepEqual(
  model.resolveShellConfig('{broken', defaults, user, true),
  { config: defaults, unreadable: true, hadValidUserConfig: true },
  'invalid reload after valid user config falls back to defaults and marks unreadable'
)

// Invalid JSON on startup falls back to defaults and blocks writes.
assertDeepEqual(
  model.resolveShellConfig('{"version": 2}', defaults, defaults, false),
  { config: defaults, unreadable: true, hadValidUserConfig: false },
  'wrong-version shell.json on startup falls back to defaults and marks unreadable'
)

// Once valid JSON returns, unreadable clears.
assertDeepEqual(
  model.resolveShellConfig(userRaw, defaults, user, true),
  { config: user, unreadable: false, hadValidUserConfig: true },
  'valid reload clears unreadable state'
)
JS
