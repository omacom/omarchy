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

// Keep the packaged launcher when upstream rebuilds register their own entry.
const configuredHides = new Set(fs.readFileSync(path.join(root, 'default/omarchy/launcher.hides'), 'utf8').trim().split(/\n/))
const hermesEntries = [{ name: 'Hermes', id: 'hermes' }, { name: 'Hermes', id: 'com.nousresearch.hermes' }, { name: 'Hermes', id: 'hermes-desktop' }]
for (const query of ['', 'hermes']) {
  const visible = search.sortedEntries(hermesEntries, query, entry => configuredHides.has(entry.id))
  assertDeepEqual(visible.map(row => row.entry.id), ['hermes-desktop'], 'only the packaged Hermes launcher is visible')
}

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

const duplicateApps = [
  { name: 'ChatGPT', genericName: 'Desktop App', id: 'chatgpt-desktop.desktop' },
  { name: 'ChatGPT', genericName: 'Web App', id: 'chatgpt-web.desktop' }
]
const duplicateResults = values => search.sortedEntries(values, 'chatgpt').map(row => [row.entry.id, row.label])
const expectedDuplicateResults = [
  ['chatgpt-desktop.desktop', 'ChatGPT (Desktop)'],
  ['chatgpt-web.desktop', 'ChatGPT (Web)']
]
assertDeepEqual(duplicateResults(duplicateApps), expectedDuplicateResults, 'duplicate app names show their distinct generic names in stable desktop-id order')
assertDeepEqual(duplicateResults(duplicateApps.slice().reverse()), expectedDuplicateResults, 'duplicate app labels and order do not depend on desktop-entry discovery order')

const duplicateFallback = [
  { name: 'ChatGPT', genericName: 'AI Assistant', comment: 'ChatGPT assistant', id: 'chatgpt-web.desktop' },
  { name: 'ChatGPT', genericName: 'AI Assistant', comment: 'ChatGPT assistant', id: 'chatgpt-desktop.desktop' }
]
assertDeepEqual(
  search.sortedEntries(duplicateFallback, '').map(row => row.label),
  ['ChatGPT (chatgpt-desktop.desktop)', 'ChatGPT (chatgpt-web.desktop)'],
  'duplicate names fall back to desktop ids when metadata cannot distinguish them'
)
JS
