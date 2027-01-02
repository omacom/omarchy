#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const clipboard = requireFromRoot('shell/plugins/clipboard/ClipboardHistory.js')

assertDeepEqual(
  clipboard.normalizeEntry('hello'),
  { type: 'text', text: 'hello' },
  'clipboard normalizes string entries'
)

assertDeepEqual(
  clipboard.normalizeEntry({ kind: 'image', path: '/tmp/a.png' }),
  { type: 'image', path: '/tmp/a.png', mime: 'image/png' },
  'clipboard normalizes image entries with default mime'
)

assertDeepEqual(
  clipboard.normalizeEntry({ type: 'image', path: '/tmp/a.png', mime: 'image/png', capturedAt: 'Friday 14:42' }),
  { type: 'image', path: '/tmp/a.png', mime: 'image/png', capturedAt: 'Friday 14:42' },
  'clipboard keeps image capture timestamps'
)

assertDeepEqual(
  clipboard.parseHistory(JSON.stringify(['one', '', { type: 'text', text: 'two' }, { type: 'image', path: '/tmp/a.jpg', mime: 'image/jpeg' }])),
  [
    { type: 'text', text: 'one' },
    { type: 'text', text: 'two' },
    { type: 'image', path: '/tmp/a.jpg', mime: 'image/jpeg' }
  ],
  'clipboard history parser drops invalid entries'
)

assertDeepEqual(clipboard.parseHistory(JSON.stringify([' ', '\n', { type: 'text', text: '\t' }])), [], 'clipboard history parser drops whitespace-only text')

const maxTextLength = 256 * 1024
assertEqual(clipboard.normalizeEntry('x'.repeat(maxTextLength + 1)), null, 'clipboard normalizeEntry rejects oversized text strings')
assertEqual(clipboard.normalizeEntry({ type: 'text', text: 'x'.repeat(maxTextLength + 1) }), null, 'clipboard normalizeEntry rejects oversized text entries')
assert(clipboard.normalizeEntry({'__proto__': null, type: 'text', text: 'x'.repeat(maxTextLength)}).text.length === maxTextLength, 'clipboard normalizeEntry keeps text at the entry limit')
assertDeepEqual(
  clipboard.parseHistory(JSON.stringify([
    { type: 'text', text: 'kept' },
    { type: 'text', text: 'x'.repeat(maxTextLength + 1) },
    { type: 'image', path: '/tmp/after.png', mime: 'image/png' }
  ])),
  [
    { type: 'text', text: 'kept' },
    { type: 'image', path: '/tmp/after.png', mime: 'image/png' }
  ],
  'clipboard history parser drops legacy oversized text entries'
)

const historyTextLimit = 1024 * 1024
const largeEntries = []
for (let i = 0; i < 4; i++) largeEntries.push({ type: 'text', text: String(i) + 'y'.repeat(240 * 1024) })
const boundedAdded = clipboard.addEntry(largeEntries, { type: 'text', text: 'new' + 'y'.repeat(240 * 1024) }, 100)
assert(
  boundedAdded.length === 4 && boundedAdded[0].text.startsWith('new') &&
    boundedAdded.reduce((total, entry) => total + entry.text.length, 0) <= historyTextLimit,
  'clipboard addEntry bounds total stored text length'
)
const boundedParsed = clipboard.parseHistory(JSON.stringify([
  ...largeEntries,
  { type: 'text', text: '4' + 'y'.repeat(240 * 1024) }
]))
assert(
  boundedParsed.length === 4 &&
    boundedParsed.reduce((total, entry) => total + entry.text.length, 0) <= historyTextLimit,
  'clipboard history parser bounds total stored text length'
)

const history = [
  { type: 'text', text: 'old' },
  { type: 'text', text: 'new' },
  { type: 'image', path: '/tmp/a.png', mime: 'image/png' }
]

assertDeepEqual(
  clipboard.addEntry(history, { type: 'text', text: 'new' }, 100),
  [
    { type: 'text', text: 'new' },
    { type: 'text', text: 'old' },
    { type: 'image', path: '/tmp/a.png', mime: 'image/png' }
  ],
  'clipboard addEntry moves duplicate text to front'
)

assertDeepEqual(
  clipboard.removeEntryAt(history, 1),
  [
    { type: 'text', text: 'old' },
    { type: 'image', path: '/tmp/a.png', mime: 'image/png' }
  ],
  'clipboard removeEntryAt removes the requested entry'
)

assertDeepEqual(clipboard.removeEntryAt(history, 10), history, 'clipboard removeEntryAt ignores invalid indexes')
assertDeepEqual(clipboard.clearHistory(), [], 'clipboard clearHistory returns an empty history')

assertDeepEqual(
  clipboard.displayRows(history, 'image', 50).map(row => ({ type: row.entryType, preview: row.previewText, mime: row.mime })),
  [{ type: 'image', preview: 'Image', mime: 'image/png' }],
  'clipboard display rows search image metadata'
)

assertDeepEqual(
  clipboard.displayRows([{ type: 'image', path: '/tmp/a.png', mime: 'image/png', capturedAt: 'Friday 14:42' }], '', 50)[0].previewText,
  'Screenshot from Friday 14:42',
  'clipboard labels timestamped png image entries as screenshots'
)

assertDeepEqual(
  clipboard.displayRows([{ type: 'image', path: '/tmp/a.jpg', mime: 'image/jpeg', capturedAt: 'Friday 14:42' }], '', 50)[0].previewText,
  'Image from Friday 14:42',
  'clipboard labels timestamped non-png image entries as images'
)

assertDeepEqual(
  clipboard.displayRows(history, 'image', 50).map(row => row.index),
  [2],
  'clipboard display rows preserve original history indexes'
)

assertDeepEqual(
  clipboard.displayRows([{ type: 'text', text: 'line one\nline two' }], '', 50)[0].previewText,
  'line one line two',
  'clipboard display rows collapse text whitespace'
)

assertDeepEqual(
  clipboard.displayRows([{ type: 'text', text: 'file:///home/dhh/Videos/screenrecording-2026-05-29_13-56-43-720p.gif\n' }], '', 50)[0],
  {
    entryType: 'file',
    fullText: '/home/dhh/Videos/screenrecording-2026-05-29_13-56-43-720p.gif',
    previewText: 'screenrecording-2026-05-29_13-56-43-720p.gif',
    previewImage: '/home/dhh/Videos/screenrecording-2026-05-29_13-56-43-720p.gif',
    path: '/home/dhh/Videos/screenrecording-2026-05-29_13-56-43-720p.gif',
    mime: 'text/plain',
    index: 0
  },
  'clipboard display rows show file uri entries as files'
)

assertDeepEqual(
  clipboard.displayRows([{ type: 'text', text: 'file:///home/dhh/One.txt\nfile:///home/dhh/Two.txt\n' }], '', 50)[0].previewText,
  '2 files',
  'clipboard display rows summarize multiple file uri entries'
)

assertDeepEqual(
  clipboard.displayRows([{ type: 'text', text: 'file:///home/dhh/Videos/demo.mp4\n' }], '', 50)[0].previewImage,
  '',
  'clipboard display rows do not preview video file uri entries inline'
)

assertDeepEqual(clipboard.displayRows(history, '', 0), [], 'clipboard display rows supports zero result limit')
assertDeepEqual(clipboard.addEntry(history, 'next', 0), [], 'clipboard addEntry supports zero history limit')

assertDeepEqual(
  clipboard.displayRows([{ type: 'text', text: 'a'.repeat(8192) + 'needle' }], 'needle', 50),
  [],
  'clipboard display rows do not search text past the cap'
)

assertDeepEqual(
  clipboard.displayRows([{ type: 'text', text: 'needle' + 'a'.repeat(100000) }], 'needle', 50).map(row => row.index),
  [0],
  'clipboard display rows search text up to the cap'
)

const hugeTextRow = clipboard.displayRows([{ type: 'text', text: 'z'.repeat(100000) }], '', 50)[0]
assert(
  hugeTextRow.fullText.length === 8192 && hugeTextRow.previewText.length === 8192,
  'clipboard display rows cap what a huge text entry renders'
)

const splitEmojiRow = clipboard.displayRows([{ type: 'text', text: 'a'.repeat(8191) + '😀tail' }], '', 50)[0]
assert(
  !/[\uD800-\uDBFF](?![\uDC00-\uDFFF])|(^|[^\uD800-\uDBFF])[\uDC00-\uDFFF]/.test(splitEmojiRow.fullText),
  'clipboard display rows do not split a surrogate pair at the text cap'
)

const hugeFileList = []
for (let i = 0; i < 5000; i++) hugeFileList.push('file:///home/dhh/clip-' + i + '.mp4')
const hugeFileRow = clipboard.displayRows([{ type: 'text', text: hugeFileList.join('\n') + '\n' }], '', 50)[0]
assert(
  hugeFileRow.entryType === 'file' && hugeFileRow.fullText.split('\n').every(path => path.endsWith('.mp4')),
  'clipboard display rows cap a huge file list without truncating a path'
)

const imageDir = '/state/omarchy/clipboard-images'
assertDeepEqual(
  clipboard.removedImageEntries(
    [
      { type: 'image', path: `${imageDir}/kept.png`, mime: 'image/png', inode: '10' },
      { type: 'image', path: `${imageDir}/removed.png`, mime: 'image/png', inode: '20' },
      { type: 'image', path: `${imageDir}/legacy.png`, mime: 'image/png' },
      { type: 'image', path: `${imageDir}/nested/ignored.png`, mime: 'image/png', inode: '30' },
      { type: 'image', path: `${imageDir}/../escape.png`, mime: 'image/png', inode: '40' },
      { type: 'image', path: '/home/user/Pictures/photo.png', mime: 'image/png', inode: '50' },
      { type: 'text', text: `file://${imageDir}/text-ref.png` }
    ],
    [{ type: 'image', path: `${imageDir}/kept.png`, mime: 'image/png', inode: '10' }],
    imageDir
  ),
  [{ path: `${imageDir}/removed.png`, inode: '20' }],
  'clipboard removedImageEntries deletes only unreferenced direct children of clipboard-images'
)

assertDeepEqual(
  clipboard.addEntry(
    [{ type: 'image', path: `${imageDir}/same.png`, mime: 'image/png', inode: '200', gen: 2 }],
    { type: 'image', path: `${imageDir}/same.png`, mime: 'image/png', inode: '100', gen: 1 },
    10
  ),
  [{ type: 'image', path: `${imageDir}/same.png`, mime: 'image/png', inode: '200', gen: 2 }],
  'clipboard addEntry keeps newer on-disk inode when duplicate image captures arrive out of order'
)

const fs = require('fs')
const { execFileSync, spawnSync } = require('child_process')
const os = require('os')
const clipboardQml = fs.readFileSync(path.join(root, 'shell/plugins/clipboard/Clipboard.qml'), 'utf8')
const startupDir = fs.mkdtempSync(path.join(os.tmpdir(), 'clipboard-startup-'))
try {
  const initProc = clipboardQml.match(/id: initProc\n +command: (\[[\s\S]*?\])\n +onExited: (function\(exitCode\) \{[\s\S]*?\n    \})/)
  const historyPath = path.join(startupDir, 'history.json')
  const existingHistory = JSON.stringify([{ type: 'text', text: 'x'.repeat(300 * 1024) }, { type: 'text', text: 'kept' }])
  fs.writeFileSync(historyPath, existingHistory)
  fs.writeFileSync(path.join(startupDir, 'pkill'), '#!/bin/bash\nexit 0\n', { mode: 0o700 })
  let retries = 0
  let warnings = 0
  const initContext = {
    root: { historyReady: false, compactRetried: false, historyPath, imageDir: startupDir, compactScript: '/usr/bin/false', sweepScript: '/usr/bin/true' },
    initRetryTimer: { restart() { retries++ } },
    console: { warn() { warnings++ } },
    currentProc: { running: false },
    textWatchProc: { running: false },
    imageWatchProc: { running: false }
  }
  const vm = require('vm')
  const [program, ...args] = vm.runInNewContext(initProc[1], initContext)
  const result = spawnSync(program, args, { env: { ...process.env, PATH: startupDir + ':' + process.env.PATH } })
  assertEqual(result.status, 1, 'clipboard startup propagates a failed legacy rewrite')
  const onInitExited = vm.runInNewContext('(' + initProc[2] + ')', initContext)
  onInitExited(result.status)
  assertEqual(retries, 1, 'clipboard schedules a retry after the first compaction failure')
  assertEqual(warnings, 0, 'clipboard waits for the retry before warning about compaction failure')
  onInitExited(result.status)
  assertEqual(retries, 1, 'clipboard does not retry a second time')
  assertEqual(warnings, 1, 'clipboard logs the lasting startup failure')
  assertEqual(initContext.root.historyReady, false, 'clipboard leaves uncompacted disk entries unavailable')
  assertEqual(initContext.textWatchProc.running, false, 'clipboard does not start saving over uncompacted history')
  assertEqual(fs.readFileSync(historyPath, 'utf8') === existingHistory, true, 'clipboard preserves history for a later startup retry')
} finally {
  fs.rmSync(startupDir, { recursive: true, force: true })
}

const qmlFns = [
  clipboardQml.match(/function pruneRemovedImages\(previousHistory, nextHistory\) \{[\s\S]*?\n  \}/)[0],
  clipboardQml.match(/function loadHistory\(raw\) \{[\s\S]*?\n  \}/)[0],
  clipboardQml.match(/function saveHistory\(\) \{[\s\S]*?\n  \}/)[0],
  clipboardQml.match(/function addClipboardEntry\(entry\) \{[\s\S]*?\n  \}/)[0],
  clipboardQml.match(/function inHistory\(key\) \{[\s\S]*?\n  \}/)[0],
  clipboardQml.match(/function persistEntry\(entry\) \{[\s\S]*?\n  \}/)[0],
  clipboardQml.match(/function handleWatcherEmpty\(source\) \{[\s\S]*?\n  \}/)[0],
  clipboardQml.match(/function addClipboardJson\(line\) \{[\s\S]*?\n  \}/)[0],
  clipboardQml.match(/function confirmClearHistory\(\) \{[\s\S]*?\n  \}/)[0]
].join('\n')

const savedWrites = []
const removedCalls = []
const persistRuns = []
const ctx = {
  history: [],
  historyLoaded: false,
  pendingEntries: [],
  persistableEntry: null,
  expectingPersistedKey: '',
  textWatcherEmpty: false,
  imageWatcherEmpty: false,
  historyLimit: 2,
  opened: false,
  selectedIndex: 0,
  cursorActive: true,
  clearConfirmOpen: true,
  imageDir,
  persistScript: '/omarchy/shell/plugins/clipboard/persist.sh',
  ClipboardHistory: clipboard,
  historyFile: { setText(v) { savedWrites.push(JSON.parse(v)) } },
  Quickshell: { execDetached(argv) { removedCalls.push(argv) } },
  textWatchProc: { running: true },
  imageWatchProc: { running: true },
  persistProc: {
    command: [],
    payload: '',
    stdinEnabled: false,
    busy: false,
    get running() { return this.busy },
    set running(v) { persistRuns.push({ command: this.command.slice(), payload: this.payload }) }
  },
  Qt: { callLater() {} },
  keyCatcher: { forceActiveFocus() {} },
  disarmPointer() {},
  rebuildDisplay() {}
}
ctx.root = ctx
require('vm').runInNewContext(qmlFns, ctx)

// Captures arriving before historyFile finishes loading must queue instead of
// writing [] + [new] and wiping existing history on disk.
ctx.addClipboardEntry({ type: 'text', text: 'early-copy' })
assertEqual(savedWrites.length, 0, 'clipboard does not overwrite history before disk history loads')
ctx.loadHistory(JSON.stringify([
  { type: 'text', text: 'persisted' },
  { type: 'image', path: `${imageDir}/evicted.png`, mime: 'image/png', inode: '101' }
]))
assertDeepEqual(
  ctx.history.map(e => e.text || e.path),
  ['early-copy', 'persisted'],
  'clipboard merges pre-load captures onto loaded history without data loss'
)
assertEqual(savedWrites.length, 1, 'clipboard persists merged pre-load captures once history loads')
const savedBeforeOversized = savedWrites.length
ctx.addClipboardJson(JSON.stringify({ type: 'text', text: 'x'.repeat(256 * 1024 + 1) }))
assertDeepEqual(
  ctx.history.map(e => e.text || e.path),
  ['early-copy', 'persisted'],
  'clipboard ignores oversized watcher text entries'
)
assertEqual(savedWrites.length, savedBeforeOversized, 'clipboard does not persist oversized watcher text entries')
assertDeepEqual(
  removedCalls[0].slice(-2),
  [`${imageDir}/evicted.png`, '101'],
  'clipboard schedules removal of cached image files evicted by historyLimit'
)

// Run the real prune command against a real directory to prove inode matching
// preserves a re-captured image while deleting an unchanged removed image.
const pruneDir = fs.mkdtempSync(path.join(os.tmpdir(), 'clipboard-prune-'))
try {
  const realImageDir = path.join(pruneDir, 'clipboard-images')
  fs.mkdirSync(realImageDir, { recursive: true })
  const shotPath = path.join(realImageDir, 'shot.png')
  fs.writeFileSync(shotPath, 'first')
  const firstInode = String(fs.statSync(shotPath).ino)

  ctx.imageDir = realImageDir
  ctx.addClipboardEntry({ type: 'image', path: shotPath, mime: 'image/png', inode: firstInode })
  ctx.confirmClearHistory()
  const stalePruneCmd = removedCalls[removedCalls.length - 1]

  // Simulate a concurrent re-capture replacing the file atomically with a new inode.
  const tmpPath = path.join(realImageDir, 'clipboard.new')
  fs.writeFileSync(tmpPath, 'second')
  fs.renameSync(tmpPath, shotPath)
  const secondInode = String(fs.statSync(shotPath).ino)
  assert(secondInode !== firstInode, 'atomic recapture allocates a new inode')

  execFileSync(stalePruneCmd[0], stalePruneCmd.slice(1))
  assert(fs.existsSync(shotPath), 'stale prune preserves a freshly re-captured image with a new inode')

  ctx.addClipboardEntry({ type: 'image', path: shotPath, mime: 'image/png', inode: secondInode })
  ctx.confirmClearHistory()
  const currentPruneCmd = removedCalls[removedCalls.length - 1]
  execFileSync(currentPruneCmd[0], currentPruneCmd.slice(1))
  assert(!fs.existsSync(shotPath), 'prune deletes the cached image when its inode still matches')
} finally {
  fs.rmSync(pruneDir, { recursive: true, force: true })
}

// Clipboard persistence state machine: re-offers the live non-sensitive entry
// once all running watchers observe an empty clipboard, without looping on its
// own wl-copy echo or resurrecting entries after sensitive/clear/delete events.
savedWrites.length = 0
removedCalls.length = 0
persistRuns.length = 0
ctx.history = []
ctx.historyLimit = 10

// 1. Copy text, close source app (image watcher sees empty before text watcher
// finishes capturing): waits for both watchers, then restores the new text.
ctx.addClipboardJson(JSON.stringify({ type: 'text', text: 'older' }))
ctx.addClipboardJson(JSON.stringify({ type: 'empty', source: 'image' }))
assertEqual(persistRuns.length, 0, 'clipboard waits for all running watchers before persisting')
ctx.addClipboardJson(JSON.stringify({ type: 'text', text: 'closing\0app' }))
assertEqual(persistRuns.length, 0, 'clipboard does not persist while text watcher still has not reported empty')
ctx.addClipboardJson(JSON.stringify({ type: 'empty', source: 'text' }))
assertEqual(persistRuns.length, 1, 'clipboard persists latest text once both watchers report empty')
assertEqual(persistRuns[0].payload, JSON.stringify('closing\0app'), 'clipboard persists latest text including NUL bytes')

// 2. Echo from our own wl-copy clears expectingPersistedKey without re-arming,
// so a subsequent nil event leaves the clipboard empty.
const runsBeforeEcho = persistRuns.length
ctx.addClipboardJson(JSON.stringify({ type: 'text', text: 'closing\0app' }))
ctx.addClipboardJson(JSON.stringify({ type: 'empty', source: 'text' }))
ctx.addClipboardJson(JSON.stringify({ type: 'empty', source: 'image' }))
assertEqual(persistRuns.length, runsBeforeEcho, 'clipboard does not re-persist after an already persisted selection is cleared')

// 3. Re-copying the same text later in a new app re-arms persistence.
const runsBeforeRecopy = persistRuns.length
ctx.addClipboardJson(JSON.stringify({ type: 'text', text: 'closing\0app' }))
ctx.addClipboardJson(JSON.stringify({ type: 'empty', source: 'text' }))
ctx.addClipboardJson(JSON.stringify({ type: 'empty', source: 'image' }))
assertEqual(persistRuns.length, runsBeforeRecopy + 1, 'clipboard re-arms persistence when the same text is copied again later')
ctx.addClipboardJson(JSON.stringify({ type: 'text', text: 'closing\0app' }))

// 4. Sensitive copy disarms persistence so closing the password manager never
// resurrects the previous history entry.
const runsBeforeSensitive = persistRuns.length
ctx.addClipboardJson(JSON.stringify({ type: 'text', text: 'before-secret' }))
ctx.addClipboardJson(JSON.stringify({ type: 'sensitive' }))
ctx.addClipboardJson(JSON.stringify({ type: 'empty', source: 'text' }))
ctx.addClipboardJson(JSON.stringify({ type: 'empty', source: 'image' }))
assertEqual(persistRuns.length, runsBeforeSensitive, 'clipboard does not restore previous entry after a sensitive copy')

// 5. Explicit clear, failed capture disarm, and whitespace-only copies also disarm persistence.
ctx.addClipboardJson(JSON.stringify({ type: 'text', text: 'before-clear' }))
ctx.addClipboardJson(JSON.stringify({ type: 'clear' }))
ctx.addClipboardJson(JSON.stringify({ type: 'empty', source: 'text' }))
ctx.addClipboardJson(JSON.stringify({ type: 'empty', source: 'image' }))
assertEqual(persistRuns.length, runsBeforeSensitive, 'clipboard does not restore previous entry after an explicit clear')

ctx.addClipboardJson(JSON.stringify({ type: 'text', text: 'before-failed-capture' }))
ctx.addClipboardJson(JSON.stringify({ type: 'disarm' }))
ctx.addClipboardJson(JSON.stringify({ type: 'empty', source: 'text' }))
ctx.addClipboardJson(JSON.stringify({ type: 'empty', source: 'image' }))
assertEqual(persistRuns.length, runsBeforeSensitive, 'clipboard does not restore previous entry after a failed capture disarm')

ctx.addClipboardJson(JSON.stringify({ type: 'text', text: 'before-spaces' }))
ctx.addClipboardJson(JSON.stringify({ type: 'text', text: '   \n' }))
ctx.addClipboardJson(JSON.stringify({ type: 'empty', source: 'text' }))
ctx.addClipboardJson(JSON.stringify({ type: 'empty', source: 'image' }))
assertEqual(persistRuns.length, runsBeforeSensitive, 'clipboard does not restore previous entry after a whitespace-only copy')

// 6. Image copy persists when owner closes, and its re-capture echo still
// updates history with the refreshed on-disk inode and generation.
const runsBeforeImage = persistRuns.length
ctx.addClipboardJson(JSON.stringify({ type: 'empty', source: 'text' }))
ctx.addClipboardJson(JSON.stringify({ type: 'image', path: `${imageDir}/shot.png`, mime: 'image/png', inode: '10', gen: 1 }))
ctx.addClipboardJson(JSON.stringify({ type: 'empty', source: 'image' }))
assertEqual(persistRuns.length, runsBeforeImage + 1, 'clipboard persists image once both watchers report empty')
assertDeepEqual(persistRuns[persistRuns.length - 1].command, ['/omarchy/shell/plugins/clipboard/persist.sh', 'image', 'image/png', `${imageDir}/shot.png`], 'clipboard passes image mime and path to persist script')
ctx.addClipboardJson(JSON.stringify({ type: 'image', path: `${imageDir}/shot.png`, mime: 'image/png', inode: '11', gen: 2 }))
assertEqual(ctx.history[0].inode, '11', 'clipboard updates image inode on its own persisted image echo')
ctx.addClipboardJson(JSON.stringify({ type: 'empty', source: 'text' }))
ctx.addClipboardJson(JSON.stringify({ type: 'empty', source: 'image' }))
assertEqual(persistRuns.length, runsBeforeImage + 1, 'clipboard does not re-persist image after persisted echo clears')

// 7. An entry deleted before its app closes is not restored, whatever else
// history still holds.
const runsBeforeDelete = persistRuns.length
ctx.addClipboardJson(JSON.stringify({ type: 'text', text: 'kept' }))
ctx.addClipboardJson(JSON.stringify({ type: 'text', text: 'deleted' }))
ctx.history = clipboard.removeEntryAt(ctx.history, 0)
ctx.addClipboardJson(JSON.stringify({ type: 'empty', source: 'text' }))
ctx.addClipboardJson(JSON.stringify({ type: 'empty', source: 'image' }))
assertEqual(persistRuns.length, runsBeforeDelete, 'clipboard does not restore an entry deleted from history')

// 8. Clearing history while a restore is in flight cannot stop a wl-copy that
// already started, so its echo is dropped instead: the entry stays out of
// history, is not re-armed, and an image's re-captured file is pruned.
ctx.addClipboardJson(JSON.stringify({ type: 'image', path: `${ctx.imageDir}/cleared.png`, mime: 'image/png', inode: '20', gen: 3 }))
ctx.addClipboardJson(JSON.stringify({ type: 'empty', source: 'text' }))
ctx.addClipboardJson(JSON.stringify({ type: 'empty', source: 'image' }))
assertEqual(persistRuns.length, runsBeforeDelete + 1, 'clipboard restores an image still in history')
ctx.confirmClearHistory()
ctx.addClipboardJson(JSON.stringify({ type: 'image', path: `${ctx.imageDir}/cleared.png`, mime: 'image/png', inode: '21', gen: 4 }))
assertEqual(ctx.history.length, 0, 'clipboard drops the echo of an image cleared during its restore')
assertEqual(ctx.persistableEntry, null, 'clipboard does not re-arm an image cleared during its restore')
assertDeepEqual(removedCalls[removedCalls.length - 1].slice(-2), [`${ctx.imageDir}/cleared.png`, '21'], 'clipboard prunes the re-captured file of an image cleared during its restore')

// 9. A restore requested while the previous one is still running is not
// started, and leaves no echo key behind for a wl-copy that never runs.
const runsBeforeBusy = persistRuns.length
ctx.persistProc.busy = true
ctx.addClipboardJson(JSON.stringify({ type: 'text', text: 'copied-meanwhile' }))
ctx.addClipboardJson(JSON.stringify({ type: 'empty', source: 'text' }))
ctx.addClipboardJson(JSON.stringify({ type: 'empty', source: 'image' }))
assert(persistRuns.length === runsBeforeBusy && ctx.expectingPersistedKey === '', 'clipboard starts no second restore while one is still running')
ctx.persistProc.busy = false

// 10. Single running watcher still persists when the other watcher is down.
const runsBeforeSolo = persistRuns.length
ctx.imageWatchProc.running = false
ctx.addClipboardJson(JSON.stringify({ type: 'text', text: 'solo-watcher' }))
ctx.addClipboardJson(JSON.stringify({ type: 'empty', source: 'text' }))
assertEqual(persistRuns.length, runsBeforeSolo + 1, 'clipboard persists when all currently running watchers report empty')
ctx.imageWatchProc.running = true

const utilQml = fs.readFileSync(path.join(root, 'shell/Commons/Util.qml'), 'utf8')
const utilCtx = { Style: { touchpadScrollFactor: 2.5 } }
require('vm').runInNewContext([
  utilQml.match(/function clampContentY\(flick, y\) \{[\s\S]*?\n  \}/)[0],
  utilQml.match(/function wheelScroll\(flick, event, step\) \{[\s\S]*?\n  \}/)[0]
].join('\n'), utilCtx)

const flick = { originY: 10, height: 100, contentHeight: 260, contentY: 10 }
const clamp = (f, y) => (utilCtx.clampContentY(f, y), f.contentY)
const wheel = (py, ay, step = 40) => {
  const ev = { pixelDelta: { y: py }, angleDelta: { y: ay }, accepted: false }
  utilCtx.wheelScroll(flick, ev, step)
  return ev.accepted
}
assertDeepEqual([clamp(flick, -20), clamp(flick, 95), clamp(flick, 500)], [10, 95, 170], 'Util.clampContentY clamps to [originY, originY + contentHeight - height]')
assertEqual(clamp({ originY: 10, height: 100, contentHeight: 40, contentY: 50 }, 50), 10, 'Util.clampContentY stays at originY when content fits')

flick.contentY = 10
assert(wheel(-10, -120) && flick.contentY === 35, 'Util.wheelScroll scales touchpad pixelDelta by Style.touchpadScrollFactor')
assert(wheel(0, -120) && flick.contentY === 75, 'Util.wheelScroll steps mouse wheel angleDelta when pixelDelta is zero')
assert(wheel(0, -1200) && flick.contentY === 170, 'Util.wheelScroll clamps downward scroll to bottom')
assert(wheel(0, 1200) && flick.contentY === 10, 'Util.wheelScroll clamps upward scroll to originY')
flick.contentY = 80
assert(wheel(0, 0) && flick.contentY === 80, 'Util.wheelScroll leaves contentY unchanged when delta is zero')

const rows = [], positioned = [], deferred = []
const scrollList = { originY: 0, height: 100, contentHeight: 0, contentY: 0, positionViewAtIndex(i, m) { positioned.push([i, m, this.contentY]) } }
const scrollCtx = {
  history: ['a', 'b', 'c', 'd', 'e', 'f'].map(text => ({ type: 'text', text })),
  filterText: '', selectedIndex: 4, cursorActive: true, resultList: scrollList,
  ClipboardHistory: clipboard, Util: utilCtx, ListView: { Contain: 1 }, Commons: { I18n: {} },
  Qt: { callLater(fn) { deferred.push(fn) } }, pruneRemovedImages() {}, saveHistory() {}, disarmPointer() {},
  displayModel: {
    get count() { return rows.length }, get(i) { return rows[i] },
    clear() { rows.length = 0; scrollList.contentY = scrollList.contentHeight = 0 },
    append(r) { rows.push(r); scrollList.contentHeight = rows.length * 50 }
  }
}
scrollCtx.root = scrollCtx
require('vm').runInNewContext([
  clipboardQml.match(/function removeDisplayIndex\(index\) \{[\s\S]*?\n  \}/)[0],
  clipboardQml.match(/function rebuildDisplay\(preserveScroll\) \{[\s\S]*?\n  \}/)[0]
].join('\n'), scrollCtx)
const flush = () => { positioned.length = 0; deferred.splice(0).forEach(fn => fn()) }
scrollCtx.rebuildDisplay(); flush()
scrollList.contentY = 180; scrollCtx.removeDisplayIndex(4); flush()
assertDeepEqual(positioned, [[4, 1, 150]], 'clipboard removeDisplayIndex preserves and clamps scroll before positioning selection')
scrollList.contentY = 120; scrollCtx.rebuildDisplay(); flush()
assertDeepEqual(positioned, [[4, 1, 0]], 'clipboard rebuildDisplay without preserveScroll does not restore prior scroll')
scrollCtx.history = [{ type: 'text', text: 'last' }]; scrollCtx.rebuildDisplay(); flush()
scrollCtx.removeDisplayIndex(0); flush()
assert(rows.length === 0 && !scrollCtx.cursorActive && positioned.length === 0, 'clipboard removeDisplayIndex skips positioning on empty list')
JS

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

mkdir -p "$TMPDIR/bin" "$TMPDIR/home/.local/state/omarchy"

# capture.sh bounds its reads at 2s; the stall scenarios shorten that bound
# here instead of waiting it out. Other durations pass through untouched.
cat >"$TMPDIR/bin/timeout" <<'SH'
#!/bin/bash
args=()
for arg in "$@"; do
  [[ $arg == "2s" || $arg == "1s" ]] && arg="0.3s"
  args+=("$arg")
done
exec /usr/bin/timeout "${args[@]}"
SH
chmod +x "$TMPDIR/bin/timeout"

cat >"$TMPDIR/bin/wl-copy" <<'SH'
#!/bin/bash
[[ -n ${WL_COPY_ARGS_OUT:-} ]] && printf '%s\n' "$*" >"$WL_COPY_ARGS_OUT"
cat >"$WL_COPY_OUT"
SH

cat >"$TMPDIR/bin/wl-paste" <<'SH'
#!/bin/bash
[[ -n ${WL_PASTE_IGNORE_TERM:-} ]] && trap '' TERM
if [[ $1 == "--list-types" ]]; then
  [[ ${WL_PASTE_STALL:-} == "list-types" ]] && sleep 10
  [[ ${WL_PASTE_EMPTY:-} == "1" ]] && exit 1
  printf '%b' "${WL_PASTE_TYPES:-text/plain\n}"
elif [[ $1 == "--type" && $2 == "text" ]]; then
  [[ ${WL_PASTE_STALL:-} == "text" ]] && sleep 10
  if [[ ${WL_PASTE_STALL:-} == "text-midway" ]]; then
    printf 'first half '
    sleep 10
  fi
  printf '%s' "${WL_PASTE_TEXT:-terminal copy}"
fi
SH

cat >"$TMPDIR/bin/wtype" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >"$WTYPE_OUT"
SH

cat >"$TMPDIR/bin/omarchy-launch-browser" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >"$BROWSER_OUT"
SH

cat >"$TMPDIR/bin/omarchy-launch-editor" <<'SH'
#!/bin/bash
printf '%s\n' "$1" >"$EDITOR_PATH_OUT"
cat "$1" >"$EDITOR_TEXT_OUT"
SH

cat >"$TMPDIR/bin/omasnap" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >"$OMASNAP_OUT"
SH

chmod +x "$TMPDIR/bin/wl-copy" "$TMPDIR/bin/wl-paste" "$TMPDIR/bin/wtype" "$TMPDIR/bin/omarchy-launch-browser" "$TMPDIR/bin/omarchy-launch-editor" "$TMPDIR/bin/omasnap"

capture_output=$(XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh")
[[ $capture_output == '{"type":"text","text":"terminal copy"}' ]] || fail "clipboard capture records normal text events"
pass "clipboard capture records normal text events"

capture_output=$(printf 'closing app copy' | WL_PASTE_TEXT="stale read" XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" text)
[[ $capture_output == '{"type":"text","text":"closing app copy"}' ]] || fail "clipboard capture records watched text from stdin"
pass "clipboard capture records watched text from stdin"

capture_output=$(head -c 262145 /dev/zero | tr '\0' 'a' | XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" text)
[[ $capture_output == '{"type":"disarm"}' ]] || fail "clipboard capture drops watched text past the entry limit" "actual size ${#capture_output}"
pass "clipboard capture drops watched text past the entry limit"

python3 -c "import sys; sys.stdout.write('😀' * 131073)" >"$TMPDIR/astral-over-limit"
capture_output=$(XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" text <"$TMPDIR/astral-over-limit")
[[ $capture_output == '{"type":"disarm"}' ]] || fail "clipboard capture counts astral text in UTF-16 units" "actual size ${#capture_output}"
pass "clipboard capture counts astral text in UTF-16 units"

head -c 2200000 /dev/zero | tr '\0' 'a' >"$TMPDIR/large-text"
capture_output=$(XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" text <"$TMPDIR/large-text")
[[ $capture_output == '{"type":"disarm"}' ]] || fail "clipboard capture bounds the raw text it reads" "actual size ${#capture_output}"
pass "clipboard capture bounds the raw text it reads"

capture_status=0
capture_output=$(WL_PASTE_IGNORE_TERM=1 WL_PASTE_STALL=text /usr/bin/timeout -k 1s 5s \
  env XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" \
  bash -c '"$1" || exit 42' _ "$ROOT/shell/plugins/clipboard/capture.sh") || capture_status=$?
(( capture_status == 42 )) || fail "clipboard capture kills an owner that ignores TERM" "unexpected snapshot status $capture_status"
[[ -z $capture_output ]] || fail "clipboard capture kills an owner that ignores TERM" "unexpected snapshot: $capture_output"
pass "clipboard capture kills an owner that ignores TERM"

compact_dir="$TMPDIR/compact"
mkdir -p "$compact_dir"
compact_file="$compact_dir/clipboard-history.json"

check_quarantine() {
  local scenario="$1"
  local backups=("$compact_file".corrupt.*)
  (( ${#backups[@]} == 1 )) || fail "$scenario" "expected one quarantine"
  [[ ! -e $compact_file && -f ${backups[0]} ]] || fail "$scenario"
  cmp -s "${backups[0]}" "$compact_dir/before" || fail "$scenario" "quarantined history was changed"
  rm -f "${backups[0]}"
  pass "$scenario"
}

python3 - "$compact_file" <<'COMPACT_PY'
import json
import sys
entries = [{"type": "text", "text": "x" * (700 * 1024)}]
entries.extend({"type": "text", "text": f"kept-{i}"} for i in range(500))
entries.append({"type": "image", "path": "/tmp/after.png", "mime": "image/png"})
with open(sys.argv[1], "w", encoding="utf-8") as stream:
  json.dump(entries, stream)
COMPACT_PY
"$ROOT/shell/plugins/clipboard/compact.sh" "$compact_file"
[[ $(stat -c %a "$compact_file") == "600" ]] || fail "clipboard history compaction preserves owner-only mode"
[[ $(jq 'length' "$compact_file") == 500 ]] || fail "clipboard history compaction keeps entries within the count limit"
jq -e '.[0].text == "kept-0" and .[499].text == "kept-499" and (all(.[]; .type == "text"))' "$compact_file" >/dev/null ||
  fail "clipboard history compaction drops oversized entries and keeps newer entries"
pass "clipboard history compaction bounds oversized legacy history"

printf 'not a history file but longer than the compaction threshold %s' "$(head -c 600000 /dev/zero | tr '\0' 'x')" >"$compact_file"
cp "$compact_file" "$compact_dir/before"
printf '%s\n' 'earlier quarantine' >"$compact_file.corrupt"
"$ROOT/shell/plugins/clipboard/compact.sh" "$compact_file"
check_quarantine "clipboard history compaction preserves malformed history for recovery"
[[ $(<"$compact_file.corrupt") == "earlier quarantine" ]] || fail "clipboard history compaction preserves the earlier quarantine"
pass "clipboard history compaction preserves the earlier quarantine"

python3 - "$compact_file" <<'COMPACT_PY'
import json
import sys
with open(sys.argv[1], "w", encoding="utf-8") as stream:
  json.dump([
    {"type": "text", "text": "x" * (300 * 1024)},
    {"type": "text", "text": "kept"}
  ], stream)
COMPACT_PY
"$ROOT/shell/plugins/clipboard/compact.sh" "$compact_file"
[[ $(stat -c %a "$compact_file") == "600" ]] || fail "clipboard history compaction rewrites medium files below the old cutoff with owner-only mode"
[[ $(jq 'length' "$compact_file") == 1 && $(jq -r '.[0].text' "$compact_file") == "kept" ]] ||
  fail "clipboard history compaction drops an oversized entry from a history smaller than 512 KiB"
pass "clipboard history compaction covers oversized entries in medium files"

python3 - "$compact_file" <<'COMPACT_PY'
import json
import sys

with open(sys.argv[1], "w", encoding="utf-8") as stream:
  json.dump([{"type": "text", "text": char * (200 * 1024)} for char in "xy"], stream)
COMPACT_PY
before_inode=$(stat -c %i "$compact_file")
"$ROOT/shell/plugins/clipboard/compact.sh" "$compact_file"
[[ $(stat -c %i "$compact_file") == "$before_inode" ]] ||
  fail "clipboard history compaction leaves an already bounded file in place"
pass "clipboard history compaction leaves an already bounded file in place"

python3 - "$compact_file" <<'COMPACT_PY'
import sys
with open(sys.argv[1], "w", encoding="utf-8") as stream:
  stream.write('[{"type":"text","text":"')
  chunk = "a" * (1024 * 1024)
  for _ in range(32):
    stream.write(chunk)
  stream.write('"},{"type":"text","text":"kept"}]')
COMPACT_PY
if ! (ulimit -v $((80 * 1024)); "$ROOT/shell/plugins/clipboard/compact.sh" "$compact_file"); then
  fail "clipboard history compaction skips a huge legacy text entry within bounded memory"
fi
[[ $(jq 'length' "$compact_file") == 1 && $(jq -r '.[0].text' "$compact_file") == "kept" ]] ||
  fail "clipboard history compaction skips a huge legacy text entry and keeps following entries"
pass "clipboard history compaction skips huge legacy text entries without retaining them"

python3 - "$compact_file" <<'COMPACT_PY'
import json
import sys

entries = [
  {"type": "text", "text": "\u0085"},
  {"type": "text", "text": "\u001c"},
  {"type": "text", "text": "﻿"},
  {"type": "text", "text": 12},
  {"type": ["text"], "text": "array type"},
  {"type": [], "kind": "text", "text": "empty array type"},
  {"type": "text", "text": "ok"},
  {"type": "image", "path": None},
  {"type": ["text", "x" * 1600000], "text": "nested oversized type"},
  {"type": "text", "text": ["x" * 1600000]},
  {"type": "image", "path": "/tmp/a.png", "mime": "", "inode": "123", "gen": 2.0, "capturedAt": "x"},
  {"type": "image", "path": "/tmp/null.png", "capturedAt": None},
]
entries.extend({"type": "text", "text": f"pad-{i}-" + "p" * 1200} for i in range(430))
with open(sys.argv[1], "w", encoding="utf-8") as stream:
  json.dump(entries, stream)
COMPACT_PY
"$ROOT/shell/plugins/clipboard/compact.sh" "$compact_file"
node - "$compact_file" <<'NODE'
const fs = require('fs')
const value = JSON.parse(fs.readFileSync(process.argv[2], 'utf8'))
const texts = value.slice(0, 5).map(entry => entry.text)
const expected = ['\u0085', '\u001c', '12', 'array type', 'ok']
if (JSON.stringify(texts) !== JSON.stringify(expected)) {
  console.error('expected', JSON.stringify(expected), 'actual', JSON.stringify(texts))
  process.exit(1)
}
const image = value[5]
if (!image || image.type !== 'image' || image.path !== '/tmp/a.png' || image.mime !== 'image/png'
  || image.inode !== '123' || image.gen !== 2 || image.capturedAt !== 'x') {
  console.error('unexpected compacted image entry', JSON.stringify(image))
  process.exit(1)
}
const nullImage = value[6]
if (!nullImage || nullImage.type !== 'image' || nullImage.path !== '/tmp/null.png'
  || Object.prototype.hasOwnProperty.call(nullImage, 'capturedAt')) {
  console.error('unexpected compacted image with null capturedAt', JSON.stringify(nullImage))
  process.exit(1)
}
NODE
pass "clipboard history compaction matches JavaScript trimming and coercion"

python3 - "$compact_file" <<'COMPACT_PY'
import sys
prefix = '[{"type":"text","text":"x"},'
obj = '{"type":"image","path":"/tmp/b.png","gen":1e2}]'
chunk = 1024 * 1024
pad = chunk - len(prefix) - obj.index("1e2") - 2
with open(sys.argv[1], "w", encoding="utf-8") as stream:
  stream.write(prefix + " " * pad + obj)
COMPACT_PY
"$ROOT/shell/plugins/clipboard/compact.sh" "$compact_file"
[[ $(jq -c '.[1]' "$compact_file") == '{"type":"image","path":"/tmp/b.png","mime":"image/png","gen":100}' ]] ||
  fail "clipboard history compaction parses a number split across its input chunk" "$(jq -c '.[1]' "$compact_file" 2>/dev/null)"
pass "clipboard history compaction parses a number split across its input chunk"

printf '[{"type":"text","text":"ok"}]%s' "$(head -c 600000 /dev/zero | tr '\0' 'x')" >"$compact_file"
cp "$compact_file" "$compact_dir/before"
"$ROOT/shell/plugins/clipboard/compact.sh" "$compact_file"
check_quarantine "clipboard history compaction quarantines JSON with trailing data"

python3 - "$compact_file" <<'COMPACT_PY'
import sys
with open(sys.argv[1], "w", encoding="utf-8") as stream:
  stream.write('[{"type":"image","path":"/tmp/a.png","gen":' + "9" * 5000 + '}]' + " " * 400000)
COMPACT_PY
cp "$compact_file" "$compact_dir/before"
"$ROOT/shell/plugins/clipboard/compact.sh" "$compact_file"
check_quarantine "clipboard history compaction quarantines valid JSON its bounded parser cannot read"

python3 - "$compact_file" <<'COMPACT_PY'
import sys
with open(sys.argv[1], "w", encoding="utf-8") as stream:
  stream.write('not json ' + "x" * (13 * 1024 * 1024))
COMPACT_PY
cp "$compact_file" "$compact_dir/before"
"$ROOT/shell/plugins/clipboard/compact.sh" "$compact_file"
check_quarantine "clipboard history compaction quarantines oversized malformed history without bricking startup"

# The stall scenarios below rely on the timeout stub shortening capture.sh's
# 2s read bounds; the outer 4s timeout only guards against them not firing.
if capture_output=$(printf 'watched copy after stalled types' | WL_PASTE_STALL="list-types" XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" timeout --preserve-status 4s "$ROOT/shell/plugins/clipboard/capture.sh" text); then
  capture_status=0
else
  capture_status=$?
fi
[[ $capture_status -eq 0 ]] || fail "clipboard watched text survives a stalled type query" "capture exited with status $capture_status"
[[ $capture_output == '{"type":"text","text":"watched copy after stalled types"}' ]] || fail "clipboard watched text remains intact after a stalled type query"
pass "clipboard watched text survives a stalled type query"
pass "clipboard watched text remains intact after a stalled type query"

if capture_output=$(WL_PASTE_STALL="text" XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" timeout --preserve-status 4s "$ROOT/shell/plugins/clipboard/capture.sh"); then
  capture_status=0
else
  capture_status=$?
fi
[[ $capture_status -eq 124 ]] || fail "clipboard snapshot text read uses its internal timeout" "capture exited with status $capture_status"
[[ -z $capture_output ]] || fail "clipboard snapshot timeout emits no partial entry" "actual: $capture_output"
pass "clipboard snapshot text read uses its internal timeout"
pass "clipboard snapshot timeout emits no partial entry"

if capture_output=$(WL_PASTE_STALL="text-midway" XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" timeout --preserve-status 4s "$ROOT/shell/plugins/clipboard/capture.sh"); then
  capture_status=0
else
  capture_status=$?
fi
[[ $capture_status -eq 124 ]] || fail "clipboard snapshot text read stalled midway uses its internal timeout" "capture exited with status $capture_status"
[[ -z $capture_output ]] || fail "clipboard snapshot stalled midway emits no partial entry" "actual: $capture_output"
pass "clipboard snapshot text read stalled midway uses its internal timeout"
pass "clipboard snapshot stalled midway emits no partial entry"

for watched_mime in text image/png; do
  if capture_output=$({ printf 'copy whose owner never closes'; sleep 1; } | XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" timeout --preserve-status 4s "$ROOT/shell/plugins/clipboard/capture.sh" "$watched_mime"); then
    capture_status=0
  else
    capture_status=$?
  fi
  [[ $capture_status -eq 0 ]] || fail "clipboard watched $watched_mime read is bounded when the owner stalls" "capture exited with status $capture_status"
  [[ $capture_output == '{"type":"disarm"}' ]] || fail "clipboard watched $watched_mime cut off by a stalled owner disarms persistence without emitting an entry" "actual: $capture_output"
  pass "clipboard watched $watched_mime read is bounded when the owner stalls"
  pass "clipboard watched $watched_mime cut off by a stalled owner disarms persistence without emitting an entry"
done

leftover=$(find "$TMPDIR/state/omarchy" -name 'clipboard.*' -print)
[[ -z $leftover ]] || fail "clipboard capture removes copies it dropped" "left: $leftover"
pass "clipboard capture removes copies it dropped"

capture_output=$(printf '%s' 'UTF-16 clipboard - fixed' | iconv -f UTF-8 -t UTF-16LE | XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" text)
[[ $capture_output == '{"type":"text","text":"UTF-16 clipboard - fixed"}' ]] || fail "clipboard capture decodes UTF-16LE text"
pass "clipboard capture decodes UTF-16LE text"

capture_output=$(printf '%s' 'https://example.com/image — preview …' | iconv -f UTF-8 -t UTF-16LE | XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" text)
[[ $capture_output == '{"type":"text","text":"https://example.com/image — preview …"}' ]] || fail "clipboard capture decodes mostly ASCII UTF-16LE text with Unicode punctuation"
pass "clipboard capture decodes mostly ASCII UTF-16LE text with Unicode punctuation"

capture_output=$(printf '%s' 'Text with 日本 and 😀' | iconv -f UTF-8 -t UTF-16BE | XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" text)
[[ $capture_output == '{"type":"text","text":"Text with 日本 and 😀"}' ]] || fail "clipboard capture decodes mostly ASCII UTF-16BE text with Unicode characters"
pass "clipboard capture decodes mostly ASCII UTF-16BE text with Unicode characters"

capture_output=$(printf '%s' 'ABC—' | iconv -f UTF-8 -t UTF-16LE | XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" text)
[[ $capture_output == '{"type":"text","text":"ABC—"}' ]] || fail "clipboard capture decodes UTF-16LE text at the padding threshold"
pass "clipboard capture decodes UTF-16LE text at the padding threshold"

printf '%s' 'ABCDEFGH————' | iconv -f UTF-8 -t UTF-16LE >"$TMPDIR/below-utf16-threshold"
expected=$(jq -cRs '{type:"text", text:.}' <"$TMPDIR/below-utf16-threshold")
capture_output=$(XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" text <"$TMPDIR/below-utf16-threshold")
[[ $capture_output == "$expected" ]] || fail "clipboard capture leaves UTF-16LE text below the padding threshold undecoded" "expected: $expected\nactual: $capture_output"
pass "clipboard capture leaves UTF-16LE text below the padding threshold undecoded"

printf '%s' 'ABCĀ' | iconv -f UTF-8 -t UTF-16LE >"$TMPDIR/opposite-nul-threshold"
expected=$(jq -cRs '{type:"text", text:.}' <"$TMPDIR/opposite-nul-threshold")
capture_output=$(XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" text <"$TMPDIR/opposite-nul-threshold")
[[ $capture_output == "$expected" ]] || fail "clipboard capture leaves UTF-16LE text at the opposite-byte NUL threshold undecoded" "expected: $expected\nactual: $capture_output"
pass "clipboard capture leaves UTF-16LE text at the opposite-byte NUL threshold undecoded"

capture_output=$(printf 'a\fb' | iconv -f UTF-8 -t UTF-16LE | XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" text)
[[ $capture_output == '{"type":"text","text":"a\fb"}' ]] || fail "clipboard capture preserves UTF-16LE form feeds"
pass "clipboard capture preserves UTF-16LE form feeds"

# BOM-less UTF-16LE "A" is byte-identical to UTF-8 "A\0". The padding
# heuristic intentionally resolves that ambiguity as UTF-16.
capture_output=$(printf 'A' | iconv -f UTF-8 -t UTF-16LE | XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" text)
[[ $capture_output == '{"type":"text","text":"A"}' ]] || fail "clipboard capture decodes exact NUL-padded UTF-16LE text"
pass "clipboard capture decodes exact NUL-padded UTF-16LE text"

capture_output=$(printf 'BE text' | iconv -f UTF-8 -t UTF-16BE | XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" text)
[[ $capture_output == '{"type":"text","text":"BE text"}' ]] || fail "clipboard capture decodes exact NUL-padded UTF-16BE text"
pass "clipboard capture decodes exact NUL-padded UTF-16BE text"

capture_output=$({ printf '\377\376'; printf '%s' 'Little endian 日本 😀' | iconv -f UTF-8 -t UTF-16LE; } | XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" text)
[[ $capture_output == '{"type":"text","text":"Little endian 日本 😀"}' ]] || fail "clipboard capture decodes BOM-tagged UTF-16LE text"
pass "clipboard capture decodes BOM-tagged UTF-16LE text"

capture_output=$({ printf '\376\377'; printf '%s' 'Big endian 日本 😀' | iconv -f UTF-8 -t UTF-16BE; } | XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" text)
[[ $capture_output == '{"type":"text","text":"Big endian 日本 😀"}' ]] || fail "clipboard capture decodes BOM-tagged UTF-16BE text"
pass "clipboard capture decodes BOM-tagged UTF-16BE text"

assert_ambiguous_utf16_falls_back() {
  local description="$1" value="$2" expected capture_output
  printf '%s' "$value" | iconv -f UTF-8 -t UTF-16LE >"$TMPDIR/ambiguous-utf16"
  expected=$(jq -cRs '{type:"text", text:.}' <"$TMPDIR/ambiguous-utf16")
  capture_output=$(XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" text <"$TMPDIR/ambiguous-utf16")
  [[ $capture_output == "$expected" ]] || fail "$description" "expected: $expected\nactual: $capture_output"
  pass "$description"
}

assert_ambiguous_utf16_falls_back "clipboard capture leaves BOM-less UTF-16 punctuation undecoded" '—'
assert_ambiguous_utf16_falls_back "clipboard capture leaves BOM-less UTF-16 CJK undecoded" '日本'
assert_ambiguous_utf16_falls_back "clipboard capture leaves BOM-less UTF-16 surrogate pairs undecoded" '😀'

printf 'foo\0bar\0' >"$TMPDIR/nul-separated-utf8"
expected=$(jq -cRs '{type:"text", text:.}' <"$TMPDIR/nul-separated-utf8")
capture_output=$(XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" text <"$TMPDIR/nul-separated-utf8")
[[ $capture_output == "$expected" ]] || fail "clipboard capture leaves sparse NUL-separated UTF-8 undecoded" "expected: $expected\nactual: $capture_output"
pass "clipboard capture leaves sparse NUL-separated UTF-8 undecoded"

printf 'Hello\0\0\0\0\0\0\0\0\0\0\0' >"$TMPDIR/nul-padded-utf8"
expected=$(jq -cRs '{type:"text", text:.}' <"$TMPDIR/nul-padded-utf8")
capture_output=$(XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" text <"$TMPDIR/nul-padded-utf8")
[[ $capture_output == "$expected" ]] || fail "clipboard capture leaves NUL-padded UTF-8 undecoded" "expected: $expected\nactual: $capture_output"
pass "clipboard capture leaves NUL-padded UTF-8 undecoded"

printf '\001\000\001\000\001\000\001\000' >"$TMPDIR/ambiguous-control-text"
expected=$(jq -cRs '{type:"text", text:.}' <"$TMPDIR/ambiguous-control-text")
capture_output=$(XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" text <"$TMPDIR/ambiguous-control-text")
[[ $capture_output == "$expected" ]] || fail "clipboard capture leaves endian-ambiguous control text undecoded" "expected: $expected\nactual: $capture_output"
pass "clipboard capture leaves endian-ambiguous control text undecoded"

printf '\377\376\075\330' >"$TMPDIR/malformed-utf16"
expected=$(jq -cRs '{type:"text", text:.}' <"$TMPDIR/malformed-utf16")
capture_output=$(XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" text <"$TMPDIR/malformed-utf16")
[[ $capture_output == "$expected" ]] || fail "clipboard capture falls back from malformed UTF-16" "expected: $expected\nactual: $capture_output"
pass "clipboard capture falls back from malformed UTF-16"

capture_output=$(printf 'png-data' | XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" image/png)
image_path=$(jq -r '.path' <<<"$capture_output")
jq -e '.type == "image" and .mime == "image/png" and (.capturedAt | type == "string")' <<<"$capture_output" >/dev/null || fail "clipboard capture records watched png images"
[[ -s $image_path && $(<"$image_path") == "png-data" ]] || fail "clipboard capture stores watched png image data"
pass "clipboard capture records watched png images"

capture_output=$(printf 'jpg-data' | XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" image/jpeg)
image_path=$(jq -r '.path' <<<"$capture_output")
jq -e '.mime == "image/jpeg"' <<<"$capture_output" >/dev/null && [[ $image_path == *.jpg ]] || fail "clipboard capture stores watched jpeg images with jpg extension"
pass "clipboard capture stores watched jpeg images with jpg extension"

image_dir_mode=$(stat -c '%a' "$TMPDIR/state/omarchy/clipboard-images")
[[ $image_dir_mode == "700" ]] || fail "clipboard image directory is owner-only" "actual: $image_dir_mode"
pass "clipboard image directory is owner-only"

capture_output=$(printf 'escape-data' | XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" 'image/../../escape')
[[ -z $capture_output && ! -e "$TMPDIR/state/omarchy/escape" ]] || fail "clipboard capture rejects path traversal in image mime subtype" "actual: $capture_output"
pass "clipboard capture rejects path traversal in image mime subtype"

printf 'secret' >"$TMPDIR/secret-payload"
capture_output=$(CLIPBOARD_STATE=sensitive XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" text <"$TMPDIR/secret-payload")
[[ $capture_output == '{"type":"sensitive"}' ]] || fail "clipboard capture signals sensitive watched text without recording it" "actual: $capture_output"
pass "clipboard capture signals sensitive watched text without recording it"

capture_output=$(WL_PASTE_TYPES="text/plain\nx-kde-passwordManagerHint\n" XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" text <"$TMPDIR/secret-payload")
[[ $capture_output == '{"type":"sensitive"}' ]] || fail "clipboard capture signals watched password manager hint without recording it" "actual: $capture_output"
pass "clipboard capture signals watched password manager hint without recording it"

capture_output=$(CLIPBOARD_STATE=nil WL_PASTE_STALL="list-types" XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" text)
[[ $capture_output == '{"type":"empty","source":"text"}' ]] || fail "clipboard capture reports empty watched text without querying types" "actual: $capture_output"
pass "clipboard capture reports empty watched text without querying types"

capture_output=$(CLIPBOARD_STATE=nil WL_PASTE_STALL="list-types" XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" image/png)
[[ $capture_output == '{"type":"empty","source":"image"}' ]] || fail "clipboard capture reports empty watched image without querying types" "actual: $capture_output"
pass "clipboard capture reports empty watched image without querying types"

capture_output=$(CLIPBOARD_STATE=clear XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh" text)
[[ $capture_output == '{"type":"clear"}' ]] || fail "clipboard capture reports explicit watched clear" "actual: $capture_output"
pass "clipboard capture reports explicit watched clear"

capture_output=$(CLIPBOARD_STATE=sensitive XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh")
[[ -z $capture_output ]] || fail "clipboard capture ignores sensitive clipboard events"
pass "clipboard capture ignores sensitive clipboard events"

capture_output=$(CLIPBOARD_STATE=nil XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh")
[[ -z $capture_output ]] || fail "clipboard capture ignores nil snapshot events"
pass "clipboard capture ignores nil snapshot events"

capture_output=$(WL_PASTE_TYPES="text/plain\nx-kde-passwordManagerHint\n" XDG_RUNTIME_DIR="$TMPDIR" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/capture.sh")
[[ -z $capture_output ]] || fail "clipboard capture ignores password manager hint"
pass "clipboard capture ignores password manager hint"

# persist.sh tests: re-offers text (with explicit text/plain and NUL preservation)
# or images only when wl-paste --list-types exits 1 (empty), exiting 2 otherwise.
rm -f "$TMPDIR/persist-out" "$TMPDIR/persist-args"
printf '%s' '"hello\u0000persist"' | WL_PASTE_EMPTY=1 WL_COPY_OUT="$TMPDIR/persist-out" WL_COPY_ARGS_OUT="$TMPDIR/persist-args" PATH="$TMPDIR/bin:$PATH" \
  "$ROOT/shell/plugins/clipboard/persist.sh" text
[[ $(<"$TMPDIR/persist-args") == "--type text/plain" ]] || fail "clipboard persist sets explicit text/plain mime type" "$(<"$TMPDIR/persist-args")"
[[ $(od -An -tx1 "$TMPDIR/persist-out" | tr -d ' \n') == "68656c6c6f0070657273697374" ]] || fail "clipboard persist preserves embedded NUL bytes" "$(od -An -tx1 "$TMPDIR/persist-out")"
pass "clipboard persist restores text with explicit text/plain and NUL bytes when empty"

rm -f "$TMPDIR/persist-out"
if printf '"skipped"' | WL_COPY_OUT="$TMPDIR/persist-out" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/persist.sh" text; then
  persist_status=0
else
  persist_status=$?
fi
(( persist_status == 2 )) && [[ ! -e $TMPDIR/persist-out ]] || fail "clipboard persist skips text and exits 2 when clipboard is non-empty" "status=$persist_status"
pass "clipboard persist skips text and exits 2 when clipboard is non-empty"

if printf '"stalled"' | WL_PASTE_STALL="list-types" WL_COPY_OUT="$TMPDIR/persist-out" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/persist.sh" text; then
  persist_status=0
else
  persist_status=$?
fi
(( persist_status == 2 )) && [[ ! -e $TMPDIR/persist-out ]] || fail "clipboard persist skips text and exits 2 when type check times out" "status=$persist_status"
pass "clipboard persist skips text and exits 2 when type check times out"

printf 'persist-png-bytes' >"$TMPDIR/persist.png"
rm -f "$TMPDIR/persist-out" "$TMPDIR/persist-args"
WL_PASTE_EMPTY=1 WL_COPY_OUT="$TMPDIR/persist-out" WL_COPY_ARGS_OUT="$TMPDIR/persist-args" PATH="$TMPDIR/bin:$PATH" \
  "$ROOT/shell/plugins/clipboard/persist.sh" image image/png "$TMPDIR/persist.png"
[[ $(<"$TMPDIR/persist-args") == "--type image/png" && $(<"$TMPDIR/persist-out") == "persist-png-bytes" ]] || fail "clipboard persist restores image bytes with mime type when empty"
pass "clipboard persist restores image bytes with mime type when empty"

rm -f "$TMPDIR/persist-out"
if WL_PASTE_EMPTY=1 WL_COPY_OUT="$TMPDIR/persist-out" PATH="$TMPDIR/bin:$PATH" "$ROOT/shell/plugins/clipboard/persist.sh" image image/png "$TMPDIR/missing.png"; then
  persist_status=0
else
  persist_status=$?
fi
(( persist_status == 2 )) && [[ ! -e $TMPDIR/persist-out ]] || fail "clipboard persist exits 2 when image file is missing" "status=$persist_status"
pass "clipboard persist exits 2 when image file is missing"

jq -n --arg text "$(printf 'large block line 1\nlarge block line 2\n')" '[{type:"text", text:"ignored"}, {type:"text", text:$text}]' >"$TMPDIR/home/.local/state/omarchy/clipboard-history.json"

WL_COPY_OUT="$TMPDIR/copied" WTYPE_OUT="$TMPDIR/wtype" HOME="$TMPDIR/home" PATH="$TMPDIR/bin:$PATH" \
  "$ROOT/bin/omarchy-clipboard-paste-text" --shift-insert --history-index 1

[[ $(<"$TMPDIR/copied") == "$(printf 'large block line 1\nlarge block line 2')" ]] || fail "clipboard paste helper copies history entry text"
pass "clipboard paste helper copies history entry text"

[[ $(<"$TMPDIR/wtype") == "-M shift -k Insert -m shift" ]] || fail "clipboard paste helper pastes history entries with shift insert"
pass "clipboard paste helper pastes history entries with shift insert"

rm -f "$TMPDIR/wtype"
WL_COPY_OUT="$TMPDIR/copied" WTYPE_OUT="$TMPDIR/wtype" HOME="$TMPDIR/home" PATH="$TMPDIR/bin:$PATH" \
  "$ROOT/bin/omarchy-clipboard-paste-text" --copy-only --history-index 1

[[ $(<"$TMPDIR/copied") == "$(printf 'large block line 1\nlarge block line 2')" ]] || fail "clipboard paste helper copy-only copies history entry text"
pass "clipboard paste helper copy-only copies history entry text"

[[ ! -e "$TMPDIR/wtype" ]] || fail "clipboard paste helper copy-only skips typing"
pass "clipboard paste helper copy-only skips typing"

printf 'image-data' >"$TMPDIR/image.png"
rm -f "$TMPDIR/wtype"
WL_COPY_OUT="$TMPDIR/copied" WTYPE_OUT="$TMPDIR/wtype" PATH="$TMPDIR/bin:$PATH" \
  "$ROOT/bin/omarchy-clipboard-paste-file" --copy-only image/png "$TMPDIR/image.png"

[[ $(<"$TMPDIR/copied") == "image-data" ]] || fail "clipboard file paste helper copy-only copies file content"
pass "clipboard file paste helper copy-only copies file content"

[[ ! -e "$TMPDIR/wtype" ]] || fail "clipboard file paste helper copy-only skips paste keystroke"
pass "clipboard file paste helper copy-only skips paste keystroke"

jq -n --arg url 'https://example.com/docs' --arg text "$(printf 'plain text\nsecond line')" --arg image "$TMPDIR/image.png" \
  '[{type:"text", text:$url}, {type:"text", text:$text}, {type:"image", mime:"image/png", path:$image}]' >"$TMPDIR/home/.local/state/omarchy/clipboard-history.json"

BROWSER_OUT="$TMPDIR/browser" HOME="$TMPDIR/home" PATH="$TMPDIR/bin:$PATH" \
  "$ROOT/bin/omarchy-clipboard-open" --history-index 0

[[ $(<"$TMPDIR/browser") == "https://example.com/docs" ]] || fail "clipboard open helper opens URL entries in browser"
pass "clipboard open helper opens URL entries in browser"

EDITOR_PATH_OUT="$TMPDIR/editor-path" EDITOR_TEXT_OUT="$TMPDIR/editor-text" HOME="$TMPDIR/home" XDG_STATE_HOME="$TMPDIR/state" PATH="$TMPDIR/bin:$PATH" \
  "$ROOT/bin/omarchy-clipboard-open" --history-index 1

[[ $(<"$TMPDIR/editor-text") == "$(printf 'plain text\nsecond line')" ]] || fail "clipboard open helper opens text entries in editor"
pass "clipboard open helper opens text entries in editor"

[[ $(<"$TMPDIR/editor-path") == "$TMPDIR"/state/omarchy/clipboard-open/clipboard.*.txt ]] || fail "clipboard open helper writes text entries to a temporary file"
pass "clipboard open helper writes text entries to a temporary file"

OMASNAP_OUT="$TMPDIR/omasnap" HOME="$TMPDIR/home" PATH="$TMPDIR/bin:$PATH" \
  "$ROOT/bin/omarchy-clipboard-open" --history-index 2

[[ $(<"$TMPDIR/omasnap") == "--notify $TMPDIR/image.png" ]] || fail "clipboard open helper opens image entries in Omasnap"
pass "clipboard open helper opens image entries in Omasnap"

# History reads happen in a single jq call so a concurrent copy shifting array
# indices between two reads cannot cause the wrong entry to be pasted or opened.
cat >"$TMPDIR/bin/jq" <<'SH'
#!/bin/bash
/usr/bin/jq "$@"
status=$?
if [[ -n ${JQ_SHIFT_HISTORY:-} && -f $JQ_SHIFT_HISTORY ]]; then
  printf '[{"type":"text","text":"shifted-wrong-entry"}]\n' >"$JQ_SHIFT_HISTORY"
fi
exit "$status"
SH
chmod +x "$TMPDIR/bin/jq"

printf '[{"type":"text","text":"original-entry"}]\n' >"$TMPDIR/home/.local/state/omarchy/clipboard-history.json"
JQ_SHIFT_HISTORY="$TMPDIR/home/.local/state/omarchy/clipboard-history.json" \
  WL_COPY_OUT="$TMPDIR/copied" HOME="$TMPDIR/home" PATH="$TMPDIR/bin:$PATH" \
  "$ROOT/bin/omarchy-clipboard-paste-text" --copy-only --history-index 0
[[ $(<"$TMPDIR/copied") == "original-entry" ]] ||
  fail "clipboard paste reads and validates history entry in a single jq call" "$(<"$TMPDIR/copied")"

printf '[{"type":"text","text":"https://example.com/original"}]\n' >"$TMPDIR/home/.local/state/omarchy/clipboard-history.json"
rm -f "$TMPDIR/browser"
JQ_SHIFT_HISTORY="$TMPDIR/home/.local/state/omarchy/clipboard-history.json" \
  BROWSER_OUT="$TMPDIR/browser" HOME="$TMPDIR/home" PATH="$TMPDIR/bin:$PATH" \
  "$ROOT/bin/omarchy-clipboard-open" --history-index 0
[[ $(<"$TMPDIR/browser") == "https://example.com/original" ]] ||
  fail "clipboard open reads and validates history entry in a single jq call" "$(<"$TMPDIR/browser")"
rm -f "$TMPDIR/bin/jq"
pass "clipboard history helpers read entries atomically in one jq call"

# Embedded NUL bytes in saved history text must survive extraction into wl-copy.
printf '[{"type":"text","text":"foo\\u0000bar\\u0000"}]\n' >"$TMPDIR/home/.local/state/omarchy/clipboard-history.json"
WL_COPY_OUT="$TMPDIR/copied-nul" HOME="$TMPDIR/home" PATH="$TMPDIR/bin:$PATH" \
  "$ROOT/bin/omarchy-clipboard-paste-text" --copy-only --history-index 0
[[ $(od -An -tx1 "$TMPDIR/copied-nul" | tr -d ' \n') == "666f6f0062617200" ]] ||
  fail "clipboard paste preserves embedded NUL bytes from history entries" "$(od -An -tx1 "$TMPDIR/copied-nul")"
pass "clipboard paste preserves embedded NUL bytes from history entries"

sweep_dir="$TMPDIR/sweep-images"
sweep_hist="$TMPDIR/sweep-history.json"
mkdir -p "$sweep_dir"
printf 'orphan' >"$sweep_dir/orphan.png"
printf 'kept' >"$sweep_dir/kept.png"
printf 'kept-kind' >"$sweep_dir/kept-kind.png"
printf 'recent' >"$sweep_dir/recent.png"
printf 'inflight' >"$sweep_dir/clipboard.abc123"
printf '5\n' >"$sweep_dir/.gen"
printf 'outside' >"$TMPDIR/outside.png"
ln -s "$TMPDIR/outside.png" "$sweep_dir/escape.png"
touch -d '2 minutes ago' "$sweep_dir/orphan.png" "$sweep_dir/kept.png" "$sweep_dir/kept-kind.png" "$sweep_dir/clipboard.abc123" "$sweep_dir/.gen" "$TMPDIR/outside.png"
touch -h -d '2 minutes ago' "$sweep_dir/escape.png"

# Missing or malformed history fails safe and deletes nothing.
"$ROOT/shell/plugins/clipboard/sweep.sh" "$TMPDIR/missing-history.json" "$sweep_dir"
[[ -f $sweep_dir/orphan.png ]] || fail "clipboard orphan sweep leaves images alone when history is missing"
printf 'not json {{{' >"$sweep_hist"
"$ROOT/shell/plugins/clipboard/sweep.sh" "$sweep_hist" "$sweep_dir"
[[ -f $sweep_dir/orphan.png ]] || fail "clipboard orphan sweep leaves images alone when history is malformed"
printf '{"not":"an-array"}' >"$sweep_hist"
"$ROOT/shell/plugins/clipboard/sweep.sh" "$sweep_hist" "$sweep_dir"
[[ -f $sweep_dir/orphan.png ]] || fail "clipboard orphan sweep leaves images alone when history is not an array"
pass "clipboard orphan sweep fails safe on missing or malformed history"

# Valid history removes only old unreferenced regular files.
jq -n --arg path "$sweep_dir/kept.png" --arg kind_path "$sweep_dir/kept-kind.png" \
  '[{type:"image", mime:"image/png", path:$path}, {kind:"image", path:$kind_path}]' >"$sweep_hist"
"$ROOT/shell/plugins/clipboard/sweep.sh" "$sweep_hist" "$sweep_dir"
[[ ! -e $sweep_dir/orphan.png ]] || fail "clipboard orphan sweep removes unreferenced old images"
[[ $(<"$sweep_dir/kept.png") == "kept" ]] || fail "clipboard orphan sweep keeps referenced images"
[[ $(<"$sweep_dir/kept-kind.png") == "kept-kind" ]] || fail "clipboard orphan sweep keeps legacy kind:image referenced images"
[[ $(<"$sweep_dir/recent.png") == "recent" ]] || fail "clipboard orphan sweep keeps recent unreferenced images"
[[ $(<"$sweep_dir/clipboard.abc123") == "inflight" ]] || fail "clipboard orphan sweep skips in-flight temp files"
[[ $(<"$sweep_dir/.gen") == "5" ]] || fail "clipboard orphan sweep skips dotfiles"
[[ -L $sweep_dir/escape.png && $(<"$TMPDIR/outside.png") == "outside" ]] || fail "clipboard orphan sweep skips symlinks and outside targets"
pass "clipboard orphan sweep removes only old unreferenced images"

# Cleared history ([]) sweeps remaining aged legacy images.
printf '[]\n' >"$sweep_hist"
"$ROOT/shell/plugins/clipboard/sweep.sh" "$sweep_hist" "$sweep_dir"
[[ ! -e $sweep_dir/kept.png && ! -e $sweep_dir/kept-kind.png ]] || fail "clipboard orphan sweep removes aged images after history is cleared"
[[ $(<"$sweep_dir/recent.png") == "recent" ]] || fail "clipboard orphan sweep still preserves recent images on empty history"
pass "clipboard orphan sweep cleans aged images when history is empty"
