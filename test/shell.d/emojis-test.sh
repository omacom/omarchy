#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('node:fs')
const dir = path.join(root, 'shell/plugins/emojis')
const { parseEmojis, filterEmojis } = require(path.join(dir, 'EmojiSearch.js'))
const emojis = parseEmojis(fs.readFileSync(path.join(dir, 'emojis.json'), 'utf8'))

for (const [query, emoji] of [['РАКЕТА', '🚀'], ['rocket', '🚀'], ['кошка', '🐈'], ['ёлка', '🌲'], ['елка', '🌲']]) {
  if (!filterEmojis(emojis, query).some(item => item.e === emoji)) {
    fail('emoji search matches Russian and English keywords', `No ${emoji} for "${query}"`)
  }
}
pass('emoji search matches Russian and English keywords')

if (filterEmojis([{ e: '🚀', k: 'rocket' }], 'ракета').length !== 0) {
  fail('emoji entries without Russian keywords are supported')
}
pass('emoji entries without Russian keywords are supported')
JS

require_quickshell "emoji picker scroll and pointer gate test"

run_qml_fixture emojis-scroll "emoji picker wheel scrolls by rows and gates hover under a stationary pointer" Ui Commons
