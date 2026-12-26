#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test "Dropbox transfer status" <<'JS'
const model = requireFromRoot('shell/plugins/panels/dropbox/Model.js')
const messages = requireFromRoot('default/i18n/en/shell.json')
assert(!model.isSyncing('Syncing paused') && !model.isSyncing('Not syncing'), 'paused Dropbox does not show progress')
const upload = model.syncDetails('Uploading "Archive of 42 files.zip" (1,866 KB/sec, 52 mins)')
assertEqual(upload.remaining, 1, 'a filename is one transfer even when it contains a file count')
assertEqual(upload.label, messages['dropbox.uploadingOne'].replace('%1', '1'), 'a named upload uses the singular label')
assertEqual(upload.detail, '1.87 MB/s · ' + messages['dropbox.etaMinutes'].replace('%1', '52'), 'a single transfer keeps its inline ETA')
const both = 'Downloading 3 files\nUploading 2 files (10 KB/sec, 1 min)'
assert(model.isSyncing(both), 'upload and download lines indicate activity')
assertEqual(model.syncDetails(both).remaining, 5, 'both directions count without a summary')
const partial = model.syncDetails('Syncing 9 files\nUploading 2 files')
assertEqual(partial.label, messages['dropbox.uploadingFiles'].replace('%1', '2'), 'a directional label counts only its own transfers')
const overall = model.syncDetails('Syncing 9 files • 6 mins\n' + both)
assertEqual(overall.remaining, 9, 'an overall count takes precedence')
assertEqual(overall.detail, '10 KB/s · ' + messages['dropbox.etaMinutes'].replace('%1', '6'), 'an overall ETA takes precedence')
JS
