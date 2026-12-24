#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const search = requireFromRoot('shell/services/AppSearch.js')

const entries = [
  {
    name: 'Google Contacts',
    genericName: 'Address Book',
    comment: 'Manage contacts',
    keywords: ['contacts', 'address book', 'people'],
    id: 'google-contacts.desktop'
  },
  {
    name: 'Calculator',
    genericName: 'Calculator',
    comment: 'Perform arithmetic, scientific or financial calculations',
    keywords: ['calculation', 'arithmetic', 'scientific', 'financial'],
    id: 'org.gnome.Calculator.desktop'
  },
  {
    name: 'OBS Studio',
    genericName: 'Streaming/Recording Software',
    comment: 'Free and Open Source Streaming/Recording Software',
    keywords: ['streaming', 'recording', 'capture'],
    id: 'com.obsproject.Studio.desktop'
  },
  {
    name: 'Aether',
    genericName: '',
    comment: 'Minimal internet radio player',
    keywords: ['audio', 'music', 'radio'],
    id: 'io.github.taqi.aether.desktop'
  },
  {
    name: 'Xournal++',
    genericName: 'Notetaking',
    comment: 'Take handwritten notes',
    keywords: ['notes', 'pdf', 'annotation'],
    id: 'com.github.xournalpp.xournalpp.desktop'
  },
  {
    name: 'RustDesk',
    genericName: 'Remote Desktop',
    comment: 'Remote desktop control',
    keywords: ['remote', 'desktop', 'control'],
    id: 'com.rustdesk.RustDesk.desktop'
  }
]

const configuredHides = new Set(fs.readFileSync(path.join(root, 'default/omarchy/launcher.hides'), 'utf8').trim().split(/\n/))
const desktopHides = new Set()
const hermesEntries = [{ name: 'Hermes', id: 'hermes' }, { name: 'Hermes', id: 'com.nousresearch.hermes' }]
const packagedHermes = { name: 'Hermes', id: 'hermes-desktop' }

function assertVisibleHermes(ids, description) {
  for (const query of ['', 'hermes']) {
    const visible = search.sortedEntries(hermesEntries, query, entry => configuredHides.has(entry.id) || desktopHides.has(entry.id))
    assertDeepEqual(visible.map(row => row.entry.id), ids, description)
  }
}

assertVisibleHermes(['hermes'], 'standalone Hermes remains visible without the packaged app')
hermesEntries.push(packagedHermes)
assertVisibleHermes(['hermes-desktop'], 'only the packaged Hermes launcher is visible')
packagedHermes.noDisplay = true
assertVisibleHermes(['hermes'], 'a NoDisplay override for the packaged app leaves standalone Hermes visible')
delete packagedHermes.noDisplay
configuredHides.add('hermes-desktop')
assertVisibleHermes(['hermes'], 'hiding the packaged app in launcher.hides leaves standalone Hermes visible')
configuredHides.delete('hermes-desktop')
desktopHides.add('hermes-desktop')
assertVisibleHermes(['hermes'], 'desktop visibility rules for the packaged app leave standalone Hermes visible')
desktopHides.clear()
hermesEntries.pop()
assertVisibleHermes(['hermes'], 'removing the packaged app restores the standalone launcher')
desktopHides.add('hermes')
assertVisibleHermes([], 'standalone Hermes still honors desktop visibility')

const contactMatches = search.sortedEntries(entries, 'contact').map(row => search.entryName(row.entry))
assertDeepEqual(contactMatches, ['Google Contacts'], 'contact search only returns direct contact matches')

assert(
  search.fuzzyScore(entries[1], 'contact') < 0,
  'calculator does not match contact as a loose subsequence'
)

const acronymMatches = search.sortedEntries(entries, 'gc').map(row => search.entryName(row.entry))
assertEqual(acronymMatches[0], 'Google Contacts', 'short acronym matching still works')

const directMatches = search.sortedEntries(entries, 'obs').map(row => search.entryName(row.entry))
assertEqual(directMatches[0], 'OBS Studio', 'direct app-name matching still works')
JS
