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

// Hide upstream Hermes entries only when the packaged launcher is available;
// keep standalone com.nousresearch.hermes visible when installed alone.
const configuredHides = search.parseConfiguredHides(fs.readFileSync(path.join(root, 'default/omarchy/launcher.hides'), 'utf8'))
const hermesEntries = [
  { name: 'Hermes', id: 'hermes' },
  { name: 'Hermes', id: 'com.nousresearch.hermes' },
  { name: 'Hermes', id: 'hermes-desktop' }
]
for (const query of ['', 'hermes']) {
  const visible = search.sortedEntries(
    hermesEntries,
    query,
    entry => search.isConfiguredHidden(entry, configuredHides, hermesEntries, {})
  )
  assertDeepEqual(visible.map(row => row.entry.id), ['hermes-desktop'], 'only the packaged Hermes launcher is visible when packaged is installed')
}
const standaloneOnly = [{ name: 'Hermes', id: 'com.nousresearch.hermes' }]
for (const query of ['', 'hermes']) {
  const visible = search.sortedEntries(
    standaloneOnly,
    query,
    entry => search.isConfiguredHidden(entry, configuredHides, standaloneOnly, {})
  )
  assertDeepEqual(visible.map(row => row.entry.id), ['com.nousresearch.hermes'], 'standalone Hermes launcher stays visible when packaged entry is absent')
}
const desktopHiddenPackaged = search.sortedEntries(
  hermesEntries,
  'hermes',
  entry => (entry.id === 'hermes-desktop') || search.isConfiguredHidden(entry, configuredHides, hermesEntries, { 'hermes-desktop': true })
)
assertDeepEqual(desktopHiddenPackaged.map(row => row.entry.id), ['com.nousresearch.hermes'], 'standalone Hermes launcher stays visible when packaged entry is desktop-hidden')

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
