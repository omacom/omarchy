#!/bin/bash

set -euo pipefail

# Claude's Omarchy plugin reads the theme's colors as the template wrote them,
# so it must read every format a theme may use, as omarchy-theme-set-templates does.

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

ROOT="$ROOT" run_node_test <<'JS'
const { register } = requireFromRoot('default/agents/claude/hooks/theme.ts')

const hooks = {}
register((event, hook) => (hooks[event] = hook))

async function paint(theme) {
  const set = []
  const logs = []
  const $ = {
    env: { get: async () => '/home/test' },
    fs: { read: async () => JSON.stringify(theme) },
    process: { spawn: () => (async function* () {})() },
    theme: { set: async (look) => set.push(look) },
    ui: { log: (text) => logs.push(text) },
  }
  await hooks['session.attach']($, { surface: 'desktop' }, async () => {})
  return { palette: set[0], logs }
}

const theme = (colors) => ({
  mode: 'dark',
  background: colors[0], foreground: colors[1], accent: colors[2],
  danger: '#f7768e', success: '#9ece6a', warning: '#e0af68', pro: '#bb9af7',
  git: { added: '#9ece6a', removed: '#f7768e', modified: '#e0af68', merged: '#bb9af7', closed: '#f7768e', conflicting: '#ff9e64', draft: '#565f89' },
})

;(async () => {
  const expected = (await paint(theme(['#1a1b26', '#c0caf5', '#7aa2f7']))).palette
  assert(expected && !JSON.stringify(expected).includes('NaN'), 'a theme in #rrggbb paints Claude')

  for (const colors of [
    ['rgb(1a1b26)', 'rgba(c0caf5ff)', '0xff7aa2f7'],
    ['rgb(26,27,38)', 'rgba(192,202,245,0.9)', '#7aa2f7ff'],
  ]) {
    assertDeepEqual((await paint(theme(colors))).palette, expected, `a theme written as ${colors.join(', ')} paints Claude the same`)
  }

  const unreadable = await paint(theme(['transparent', '#c0caf5', '#7aa2f7']))
  assert(!unreadable.palette && unreadable.logs.some((line) => line.includes('transparent')), 'an unreadable color leaves Claude as it is and says why')
})()
JS
