#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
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

const library = fs.readFileSync(path.join(root, 'shell/services/AppLibrary.qml'), 'utf8')
const cliHermes = { name: 'Hermes', id: 'com.nousresearch.hermes' }
const packagedHermes = { name: 'Hermes', id: 'hermes-desktop' }
const appLibrary = { configuredHiddenEntryIds: {}, desktopHiddenEntryIds: {} }
const scope = vm.createContext({
  root: appLibrary,
  DesktopEntries: { byId: id => availableHermes.find(entry => entry.id === id) },
})
let availableHermes = [cliHermes]
for (const name of ['isHiddenDesktopId', 'isHiddenEntry']) {
  const source = library.match(new RegExp(`^  function ${name}\\([\\s\\S]*?^  \\}`, 'm'))
  if (source) {
    vm.runInContext(source[0], scope)
    appLibrary[name] = scope[name]
  }
}
const visibleHermes = () => search.sortedEntries(availableHermes, 'hermes', scope.isHiddenEntry).map(row => row.entry.id)
assertDeepEqual(visibleHermes(), [cliHermes.id], 'standalone Hermes CLI launcher is visible')
availableHermes.push(packagedHermes)
assertDeepEqual(visibleHermes(), [packagedHermes.id], 'visible packaged Hermes replaces the CLI launcher')
packagedHermes.noDisplay = true
assertDeepEqual(visibleHermes(), [cliHermes.id], 'NoDisplay on the packaged launcher keeps the CLI launcher visible')
packagedHermes.noDisplay = false
appLibrary.configuredHiddenEntryIds[packagedHermes.id] = true
assertDeepEqual(visibleHermes(), [cliHermes.id], 'a configured hide on the packaged launcher keeps the CLI launcher visible')
delete appLibrary.configuredHiddenEntryIds[packagedHermes.id]
appLibrary.desktopHiddenEntryIds[packagedHermes.id] = true
assertDeepEqual(visibleHermes(), [cliHermes.id], 'a scanner hide on the packaged launcher keeps the CLI launcher visible')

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
