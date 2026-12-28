// The notification plugin's pure JS modules, plus the service's own functions
// lifted out of Service.qml and run against a fake ListModel and fake senders.
const assert = require('node:assert/strict'), fs = require('node:fs'), vm = require('node:vm')
const { URL } = require('node:url')
const load = require('./loader.cjs')
const S = load('Security'), M = load('Markup'), D = load('Detect'), Store = load('Store')
const Layout = load('Layout'), Delivery = load('Delivery'), Icons = load('Icons')
const snap = (n, key = 'k') => Store.snapshot(n, key, { Normal: 1 })

function newNotificationDesktop() {
  const service = runIn(newCapacityScope(), 'windowsForSource', 'raiseUrgent')
  const windows = [], commands = []
  service.Hyprland.toplevels = { values: windows }
  service.Hyprland.dispatch = command => commands.push(command)

  function openWindow(wmClass, pid) {
    const id = (windows.length + 1).toString(16)
    windows.push({ lastIpcObject: { class: wmClass, pid, address: '0x' + id } })
    return id
  }

  function clickNotification({ senderPid, ...fields }) {
    const notification = Object.assign(service.fakeNotification(1), fields)
    if (senderPid) notification.hints = { 'sender-pid': senderPid }
    // Quickshell dismisses a non-resident notification without waiting for the app to raise its window.
    notification.actions = [{ identifier: 'default', invoke: () => notification.dismiss() }]
    service.admit(notification)
    service.activate(service.newestLive())
  }

  function expectFocusOn(id) {
    assert.deepEqual(commands, ['hl.dsp.focus({window = hl.get_window("address:0x' + id + '")})'])
  }
  function expectNoFocusChange() { assert.deepEqual(commands, []) }
  return { openWindow, clickNotification, markUrgent: service.raiseUrgent, expectFocusOn, expectNoFocusChange }
}

// ---------------------------------------------------------------- URL policy
// Hosts a WHATWG parser reads as IPv4. Node's URL proves each canonicalisation
// is real before the policy is checked to refuse it.
const numericHosts = [
  ['http://0x7f.0x0.0x0.0x1/', '127.0.0.1'], ['http://0X7F.0X0.0X0.0X1/', '127.0.0.1'],
  ['http://0xa.0x0.0x0.0x1/', '10.0.0.1'], ['http://0177.0.0.1/', '127.0.0.1'],
  ['http://0177.00.00.01/', '127.0.0.1'], ['http://2130706433/', '127.0.0.1'],
  ['http://0x7f000001/', '127.0.0.1'], ['http://10.0.0x0.0x1/', '10.0.0.1'],
  ['http://10.0.00.01/', '10.0.0.1'], ['http://127.0x/', '127.0.0.0'], ['https://127.1', '127.0.0.1'],
]
for (const [u, ip] of numericHosts) assert.equal(new URL(u).hostname, ip, 'sanity: ' + u)
const bad = ['https://paypal.com@evil.example', 'https://user:pass@example.com', 'javascript:alert(1)', 'file:///etc/passwd',
  'smb://server/share', 'data:text/html,test', 'https://example.com/\n', 'https://example.com/%0d%0a', 'https://example.com/%250a',
  'https://example.com%40evil.example', 'https://[::1]', 'https://[::ffff:127.0.0.1]', 'https://éxample.com', 'https://example..com',
  'https://example.com:99999', 'https://example.com\\@evil.example', 'https://example.com/' + 'x'.repeat(4096),
  ...numericHosts.map(([u]) => u)]
for (const u of bad) {
  assert.equal(S.safeExternalUrl(u), '', u)
  assert.equal(S.openExternalUrl(u), false, u)
  assert.ok(!M.render('<a href="' + u + '">click</a>').includes('<a href='), u)
  for (const detected of D.links(u)) assert.ok(S.safeHttpUrl(detected))
}
for (const u of ['https://example.com', 'http://example.com/path?q=1', 'https://xn--bcher-kva.example', 'https://example.com/a%40b',
                 'https://sub.example.co.uk/', 'https://x0.example.com/', 'mailto:user@example.com'])
  assert.ok(S.safeExternalUrl(u), u)
assert.equal(S.safeHttpUrl('HTTPS://Example.COM.:443/a'), 'https://example.com:443/a')
assert.equal(S.safeMailtoUrl('mailto:user@example.com?attach=/etc/passwd'), '')

// -------------------------------------------------------------------- markup
// Only the safe subset survives, however it is spelled.
for (const body of ['<img src="file:///etc/passwd">', '<svg><image href="https://example.com"/></svg>', '<script>alert(1)</script>',
                    '<iframe src="x">', 'https://example.com/"onmouseover="x', '<style>a{}</style>x', '<font color=red>x</font>',
                    '&lt;img src="file:///etc/passwd"&gt;', '&amp;lt;img src=x&amp;gt;', '<b><i>x', '<img src=x', '<<img src=x>>',
                    '<a href="qrc:/x">x</a>', '<a href="image://icon/x">x</a>', '<a href="javascript:alert(1)">x</a>',
                    '<a href="https://paypal.com@evil.example">paypal.com</a>Your code is 1234'])
  assert.ok(!/<(?:img|svg|script|iframe|object|embed|style|font)\b|<a[^>]+onmouseover=|href="(?:qrc|image|javascript|file|data):/i
    .test(M.render(body)), body)

// A bare URL is a link even beside formatting, but never inside the sender's own anchor.
assert.equal(M.render('<b>Standup</b> https://example.com/x'), '<b>Standup</b> <a href="https://example.com/x">https://example.com/x</a>')
assert.equal(M.render('<a href="https://example.com/">https://example.com/</a>'), '<a href="https://example.com/">https://example.com/</a>')

{ // Escaped sender markup must not leak into collapsed or restored previews.
  const body = 'Thread in #support: &lt;b&gt;Sam&lt;/b&gt;&lt;br/&gt;the preview is readable &amp; compact'
  const expected = 'Thread in #support: Sam the preview is readable & compact'
  assert.equal(snap({ appName: 'Slack', summary: 'Slack', body }).bodyLine, expected)
  assert.equal(Store.restored({ key: 'markup', body: body.replace(/&/g, '&amp;'), bodyLine: 'stale' }).bodyLine, expected)
  const literals = 'List&lt;String&gt;: Sam &lt;sam@example.com&gt; asks if 3 &lt; 5\n&amp; 5 &gt; 2; &lt;3'
  const literalLine = 'List<String>: Sam <sam@example.com> asks if 3 < 5 & 5 > 2; <3'
  assert.equal(snap({ body: literals }).bodyLine, literalLine)
  assert.equal(Store.restored({ key: 'literal', body: literals, bodyLine: 'stale' }).bodyLine, literalLine)
  assert.equal(M.oneLine('<b>Sam</b><br/><a href="https://example.com">read &lt;details&gt;</a>'), 'Sam read <details>')
  assert.equal(M.oneLine('&lt;img src="file:///etc/passwd"&gt; &lt;b class="literal"&gt;'), '<img src="file:///etc/passwd"> <b class="literal">')
  // Reverse only our own escaping; no fourth sender-decoding pass.
  assert.equal(M.oneLine('&amp;amp;amp;lt;b&amp;amp;amp;gt;'), '&lt;b&gt;')
  assert.equal(M.oneLine('&#128512; &#x1F600;'), '\u{1F600} \u{1F600}')
}

{ // Clipboard previews preserve literal entities and never turn text into links.
  const body = '<b>Text</b> &amp;\n<a href="https://example.com/">label</a>'
  const row = snap({ appName: 'Taildrop', body, hints: { 'omarchy-plain-body': true } })
  const rendered = '&lt;b&gt;Text&lt;/b&gt; &amp;amp;<br/>&lt;a href="https://example.com/"&gt;label&lt;/a&gt;'
  assert.equal(row.bodyRich, rendered)
  assert.equal(row.bodyLine, body.replace('\n', ' '))
  assert.equal(row.link, '')
  const restored = Store.restored(Store.persistable(row))
  assert.equal(restored.bodyRich, rendered)
  assert.equal(restored.link, '')
}

// Parsers stay fast on hostile input, and a generated corpus never yields a
// non-idempotent URL or a dangerous tag.
const start = Date.now()
for (const text of ['<'.repeat(32768), '&amp;'.repeat(6500), '9'.repeat(32768), 'https://'.repeat(4000)]) { M.render(text); D.scan('', text) }
assert.ok(Date.now() - start < 3000, 'parsers exceeded 3-second budget')
let seed = 17
for (let i = 0; i < 1000; i++) {
  let s = ''
  for (let j = 0; j < 80; j++) { seed = (seed * 1664525 + 1013904223) >>> 0; s += String.fromCharCode(seed % 128) }
  const u = S.safeExternalUrl(s)
  if (u) assert.equal(S.safeExternalUrl(u), u)
  assert.ok(!/<(?:img|script|iframe|object|svg)\b/i.test(M.render(s)))
}

// ------------------------------------------------------------------ identity
{ // Only a browser's leading origin anchor names a site; only an http(s) href
  // can be that origin; a label never stands in for it.
  const id = (app, body, summary) => snap({ appName: app, summary: summary || 'hi', body })
  for (const href of ['javascript:alert(1)', 'data:text/html,hello', 'qrc:/x', 'file:///etc/passwd', 'https://bank.example']) {
    const chat = id('Chat', '<a href="' + href + '">bank.example</a>message')
    assert.equal(chat.groupKey, 'app:chat', href)
    assert.equal(chat.source, 'Chat')
  }
  for (const href of ['javascript:alert(1)', 'data:text/html,hello', 'qrc:/x', 'file:///etc/passwd', 'https://user@bank.example'])
    assert.equal(id('Google Chrome', '<a href="' + href + '">bank.example</a>message').groupKey, 'app:google-chrome', href)
  const real = id('Google Chrome', '<a href="https://app.slack.com/">app.slack.com</a>Dominic: hi')
  assert.equal(real.groupKey, 'web:app.slack.com')
  assert.equal(real.source, 'app.slack.com')
  assert.equal(id('Chromium', '<a href="https://evil.example/">bank.example</a>hi').source, 'evil.example', 'the href is the origin')
  assert.equal(id('Brave Origin', '<a href="https://app.basecamp.com/">app.basecamp.com</a>\n\nKendall: hi').groupKey, 'web:app.basecamp.com')
  // A restored row cannot claim a site either unless it came from a browser.
  assert.equal(Store.restored({ key: 'r', app: 'Chat', source: 'bank.example' }).groupKey, 'app:chat')
  assert.equal(Store.restored({ key: 'r', app: 'Chromium', source: 'app.slack.com' }).groupKey, 'web:app.slack.com')
  // An unnamed sender's toasts each stand alone rather than stacking.
  for (const app of ['omarchy-action', 'notify-send'])
    assert.notEqual(Store.restored({ key: 'a', app }).groupKey, Store.restored({ key: 'b', app }).groupKey, app)
}

{ // `-i name` is an icon name, not a picture; only the strict charset is kept.
  // A sender's file is kept as its path, read whole, once the policy accepts it.
  const long = '/tmp/' + 'a'.repeat(400) + '.png'
  for (const [image, appIcon, kept] of [['image://icon/kitty', 'kitty', ''], ['image://qsimage/12/1', '', 'image://qsimage/12/1'],
      ['image://icon/../../etc/passwd', '', ''], ['image://icon/' + 'a'.repeat(500), 'a'.repeat(243), ''],
      ['image://icon//tmp/.org.chromium.Chromium.Xk3lQa/1', '', '/tmp/.org.chromium.Chromium.Xk3lQa/1'],
      ['file:///home/u/Pictures/cover%20art.png', '', '/home/u/Pictures/cover art.png'], ['image://icon/' + long, '', long],
      ['file:///proc/self/environ', '', ''], ['https://example/image.png', '', ''], ['image://icon//tmp/../etc/x.png', '', '']]) {
    const row = snap({ appName: 'Test', summary: 's', body: 'b', image })
    assert.equal(row.appIcon, appIcon, image)
    assert.equal(row.image, kept, image)
  }
  for (const [image, kept] of [['/tmp/a.png', '/tmp/a.png'], ['image://icon//tmp/a.png', '/tmp/a.png'], ['image://qsimage/1/2', 'image://qsimage/1/2'],
                               ['image://icon//tmp/../etc/x.png', ''], ['/dev/zero', ''], ['image://qsimage/1/2/../3', ''], ['data:image/png;base64,AAAA', '']])
    assert.equal(Store.normalise({ image }).image, kept, image)
  // Images belong to the live sender: never persisted, never read back.
  assert.ok(!('image' in Store.persistable({ key: 'p', image: '/tmp/a.png' })))
  assert.equal(Store.restored(Store.parseLive(JSON.stringify([{ key: 'p', image: '/tmp/a.png' }]))[0]).image, '')
  assert.equal(Store.normalise({ body: 'hello', bodyRich: '<img src="x">' }).bodyRich, 'hello')
  assert.equal(snap({ body: 'x'.repeat(100000), summary: 'y'.repeat(3000) }).body.length, 32768)
}

// ---------------------------------------------------------- store transforms
for (const body of ['Your verification code is 938271', 'Your code is 938 271', 'Your code is 938-271', 'Your code is &#57;38271',
                    'Your code is A9F3K2']) {
  const saved = Store.sanitiseForPersistence(snap({ appName: 'Test', summary: 'Verification', body }))
  assert.equal(saved.body, '[redacted]', body)
  // Shown translated: the stored placeholder, restored or listed, is recognised.
  assert.ok(Store.redacted(Store.restored(Object.assign(saved, { key: 'r' }))), body)
  for (const secret of ['938271', '938 271', '938-271', 'A9F3K2']) assert.ok(!JSON.stringify(saved).includes(secret))
}
{ // Literal attributes must not move legacy/raw-only codes outside the scan window.
  const body = 'Your code is <span title="' + 'x'.repeat(100) + '">938271</span>'
  for (const entry of [{ body }, { rawBody: body.replace(/</g, '&lt;').replace(/>/g, '&gt;') }]) {
    const saved = Store.sanitiseForPersistence(entry)
    assert.equal(saved.body, '[redacted]')
    assert.ok(!JSON.stringify(saved).includes('938271'))
  }
}

{ // A code is read whole across its keyword's window, and counts only when it starts inside it.
  for (const [summary, body, codes] of [['123456', 'Your verification code is 123456', '123456'],
      ['AB12CD34', 'Use the sign-in code AB12CD34', 'AB12CD34'],
      ['Sign in', 'Your code is below. It expires in ten minutes, so please use it right away: 48291375', '48291375'],
      ['Sign in', '12345678' + '.'.repeat(20) + 'code A9F3K2', 'A9F3K2']])
    assert.equal(D.scan(summary, body).codes, codes, summary + ' / ' + body)
}

{ // Restore recomputes the link from the text under today's policy, never
  // trusting the field on the stored entry.
  const entry = body => ({ key: 'n1', app: 'Chat', summary: 'New message', body, rawBody: body, urgency: 1 })
  const row = Store.restored(entry('Join https://meet.google.com/abc-defg-hij'))
  assert.equal(row.link, 'https://meet.google.com/abc-defg-hij')
  assert.equal(row.restored, true)
  const tampered = Store.restored({ ...entry('Nothing to see here'), link: 'https://evil.example/phish' })
  assert.equal(tampered.link, '')
  assert.equal(Store.restored(entry('See http://127.0.0.1/admin for details')).link, '')
}

{ // The --exec click argv: structural, fails closed, stays discrete arguments.
  const shot = JSON.stringify(['omasnap', '--edit', '/tmp/shot.png'])
  const literal = ['printf', '%s|', '$(touch /tmp/x)', '`id`', 'a; rm -rf /', "q'uote", 'new\nline', '-dash']
  for (const good of [shot, ['mpv', '--', '/tmp/a b.mp4'], JSON.stringify(['bash', '-c', 'id']), JSON.stringify(literal)]) {
    const text = typeof good === 'string' ? good : JSON.stringify(good)
    assert.equal(JSON.stringify(S.parseExecArgv(good)), text)
  }
  for (const bad of ['', 'not json', '{}', '[]', '[1]', '["mpv", 2]', '[""]', '["-rf"]', '["--help"]',
                     JSON.stringify(Array(33).fill('x')), JSON.stringify(['x'.repeat(4097)]),
                     // A NUL cannot travel in an argv; Qt would cut the argument short.
                     JSON.stringify(['/usr/bin/printf\u0000ignored', '%s']), JSON.stringify(['echo', 'safe\u0000TRUNCATED'])])
    assert.equal(S.parseExecArgv(bad), null, bad)
  assert.equal(snap({ appName: 'x', summary: 'y', hints: { 'omarchy-exec-argv': '["-x"]' } }).execArgv, '')
  for (const app of ['omarchy-action', 'Crash watch', 'notify-send']) {
    const row = snap({ appName: app, summary: 'Action', hints: { 'omarchy-exec-argv': shot } })
    assert.equal(row.execArgv, shot, app)
    // A toast restored after a shell restart clicks through like the live one.
    assert.equal(Store.restored(Store.sanitiseForPersistence(row)).execArgv, shot)
  }
  // A verification-code card is redacted whole, its command and glyph included.
  const secret = Store.sanitiseForPersistence(snap({ appName: 'x', summary: 'Sign in', body: 'Your verification code is 482913',
    hints: { 'omarchy-exec-argv': shot, 'omarchy-glyph': '\u{f0306}' } }))
  assert.deepEqual([secret.execArgv, secret.glyph], ['', ''])
}

{ // --action buttons: up to three, each a label and an argv held to the click's rules.
  const actions = JSON.stringify([{ label: 'Edit', argv: ['omasnap', '--file', '/tmp/a b.png'] },
                                  { label: 'Copy path', argv: ['wl-copy', '--', '/tmp/a b.png'] }])
  assert.equal(JSON.stringify(S.parseExecActions(actions)), actions)
  const one = { label: 'Go', argv: ['true'] }
  for (const bad of ['', '[]', '{}', JSON.stringify([one, one, one, one]), JSON.stringify([{ label: ' ', argv: ['true'] }]),
                     JSON.stringify([{ label: 'Go', argv: ['-rf'] }]), JSON.stringify([{ label: 'Go' }]), JSON.stringify([one, 'x'])])
    assert.equal(S.parseExecActions(bad), null, bad)
  // Stored with the row, so a restored card keeps its buttons; redacted with a code.
  const row = snap({ appName: 'omasnap', summary: 'Screenshot saved', hints: { 'omarchy-actions': actions } })
  assert.equal(Store.restored(Store.sanitiseForPersistence(row)).execActions, actions)
  const secret = snap({ appName: 'x', summary: 'Sign in', body: 'Your verification code is 482913', hints: { 'omarchy-actions': actions } })
  assert.equal(Store.sanitiseForPersistence(secret).execActions, '')
}

{ // Sender image paths: absolute, one spelling, bounded, and never a kernel interface or service state.
  for (const path of ['/tmp/.org.chromium.Chromium.Xk3lQa/1', '/tmp/.org.chromium.Chromium.Xk3lQa/notification-icon', '/home/u/.cache/app/avatar.png',
                      '/usr/share/icons/hicolor/48x48/apps/slack.png', '/run/user/1000/app/com.slack.Slack/icon.png', '/tmp/a b#c?.png',
                      '/home/u/' + 'x'.repeat(1000)])
    assert.equal(S.localImagePath(path), path, path)
  assert.equal(S.localImagePath('file:///tmp/a%20b.png'), '/tmp/a b.png')
  assert.equal(S.localImagePath('image://icon/file:///tmp/a.png'), '/tmp/a.png')
  assert.equal(S.localImagePath('FILE:///tmp/a.png'), '/tmp/a.png')
  for (const bad of ['', 'a.png', './a.png', '~/a.png', 'tmp/a.png', '/', '/tmp/', '/tmp//a.png', '/tmp/./a.png', '/tmp/../etc/passwd',
                     '/tmp/..', '/proc/self/environ', '/proc', '/sys/kernel/notes', '/dev/zero', '/dev/tty', '/run/dbus/system_bus_socket',
                     '/var/run/x.png', '/run/user/1000', '/run/user//a.png', '/tmp/a\u0000.png', '/tmp/a\n.png', '/tmp/\u007f.png',
                     '/home/u/' + 'x'.repeat(1020), 'file:///tmp/%2e%2e/etc/passwd', 'file:///tmp/a%00.png', 'file:///proc/self/environ',
                     'file:///tmp/%ZZ.png', 'file://localhost/tmp/a.png', 'file://host/tmp/a.png', 'file:///tmp/a.png?x', 'file:///tmp/a.png#y',
                     'http://example.com/a.png', 'https://example.com/a.png', 'data:image/png;base64,AAAA', 'qrc:/a.png', 'image://qsimage/1/2',
                     'image://other//tmp/a.png', 'smb://host/a.png', null, undefined, 42, { path: '/tmp/a.png' }])
    assert.equal(S.localImagePath(bad), '', String(bad))
  // What Qt loads: each segment escaped, so a # or ? stays part of the name.
  assert.equal(S.localImageUrl('/tmp/a b#c?.png'), 'file:///tmp/a%20b%23c%3F.png')
  assert.equal(S.localImageUrl('/dev/zero'), '')
}

{ // The desktop-entry hint names the icon when the sender gave none; a path there (Chrome's) does not.
  assert.equal(snap({ appName: 'Slack', desktopEntry: 'slack' }).appIcon, 'slack')
  assert.equal(snap({ appName: 'Slack', appIcon: 'slack-tray', desktopEntry: 'slack' }).appIcon, 'slack-tray')
  assert.equal(snap({ appName: 'Google Chrome', desktopEntry: '/tmp/.org.chromium.Chromium.x/google-chrome' }).appIcon, '')
}

{ // Icon names: a site by its own names first and its browser last, never fetched.
  const same = (actual, expected, message = '') => assert.equal(JSON.stringify(actual), JSON.stringify(expected), message)
  same(Icons.siteNames('app.slack.com'), ['app.slack.com', 'slack'])
  same(Icons.siteNames('mail.google.com'), ['mail.google.com', 'google', 'mail'])
  same(Icons.siteNames('www.x.com'), ['www.x.com', 'x'])
  for (const bad of ['', 'localhost', '127.0.0.1', '0x7f.0x1', 'a..b', 'slack', '-x.com', 'x'.repeat(300) + '.com'])
    same(Icons.siteNames(bad), [], bad)
  // Only the browser is looked up among desktop entries: a fuzzy match on a
  // domain label is how mail.google.com would wear Google Contacts.
  same(Icons.candidates(Store.restored({ key: 'w', app: 'Google Chrome', appIcon: 'google-chrome', source: 'app.slack.com' })), {
    themed: ['app.slack.com', 'slack', 'google-chrome'],
    entries: ['google-chrome', 'Google Chrome'] })
  // An app: its hint, then its source and name, as given and slugged; a name
  // with a space is no theme name.
  same(Icons.candidates(Store.restored({ key: 'a', app: 'Spotify', appIcon: 'spotify-client' })), {
    themed: ['spotify-client', 'Spotify', 'spotify'],
    entries: ['spotify-client', 'Spotify'] })
  // A hostname-looking app is not a site unless a browser lifted it.
  same(Icons.candidates({ app: 'example.com', source: 'example.com', groupKey: 'app:example-com' }).themed, ['example.com'])
  same(Icons.candidates({}), { themed: [], entries: [] })
  // An anonymous sender names no app, so its glyph is not covered by the logo.
  same(Icons.candidates(snap({ appName: 'omarchy-action', summary: 'Reminder', hints: { 'omarchy-glyph': '\u{f088c}' } })), { themed: [], entries: [] })
  same(Icons.candidates(snap({ appName: 'notify-send', appIcon: 'dialog-information', summary: 'Hi' })).themed, ['dialog-information'])
  assert.equal(Icons.slug('  Google Chrome!! '), 'google-chrome')
  assert.equal(Icons.slug('../../etc/passwd'), 'etc-passwd')
  // Fall back to exact case-insensitive desktop entry Name= matching for apps
  // like Claude and Codex whose Name differs from desktop ID and WM_CLASS.
  const entries = [
    { name: 'No Icon', icon: '' },
    { name: 'Claude', icon: 'claude-desktop' },
    { name: 'Codex', icon: 'omarchy-agent-codex' },
    { name: 'Claude Code', icon: 'omarchy-agent-claude' }
  ]
  assert.equal(Icons.entryByName(entries, 'Claude').icon, 'claude-desktop')
  assert.equal(Icons.entryByName(entries, 'claude').icon, 'claude-desktop')
  assert.equal(Icons.entryByName(entries, 'Codex').icon, 'omarchy-agent-codex')
  assert.equal(Icons.entryByName(entries, 'Claude Code').icon, 'omarchy-agent-claude')
  assert.equal(Icons.entryByName(entries, 'No Icon'), null)
  assert.equal(Icons.entryByName(entries, 'Missing'), null)
  assert.equal(Icons.entryByName(entries, ''), null)
  assert.equal(Icons.entryByName(null, 'Claude'), null)
  // One-colour icons go by their freedesktop name, as a theme name or a file.
  for (const mono of ['image://icon/audio-volume-high-symbolic', 'file:///usr/share/icons/Adwaita/symbolic/apps/x.svg',
                      'file:///icons/signal-symbolic.svg', 'image://icon/x-symbolic?fallback=y'])
    assert.ok(Icons.isSymbolic(mono), mono)
  for (const colour of ['image://icon/signal', 'image://icon/symbolic-thing', 'file:///icons/slack.png', '', 'image://qsimage/1/2'])
    assert.ok(!Icons.isSymbolic(colour), colour)
}

{ // The glyph hint: a short mark for the icon slot, persisted with the row.
  const row = snap({ appName: 'omarchy-action', summary: '14:02', hints: { 'omarchy-glyph': '\u{f0954}' } })
  assert.equal(Store.restored(Store.sanitiseForPersistence(row)).glyph, '\u{f0954}')
  for (const bad of ['x'.repeat(17), 'a\u0007', 12]) assert.equal(S.safeGlyph(bad), '')
  assert.equal(snap({ appName: 'Slack', summary: 'typing', hints: { transient: true } }).transient, true)
}

// ------------------------------------------------------------------ delivery
{
  for (const [row, dnd, fullscreen, expected] of [
    [{ app: 'Slack', urgency: 1 }, false, false, ''],
    [{ app: 'Slack', urgency: 1 }, true, false, 'silenced'],
    [{ app: 'Slack', urgency: 2 }, true, false, 'silenced'],      // a branded critical does not punch through
    [{ app: 'notify-send', urgency: 2 }, true, false, ''],
    [{ app: 'notify-send', urgency: 1 }, true, false, 'silenced'],
    [{ app: 'omarchy-action', urgency: 0 }, true, false, ''],
    [{ app: 'Google', urgency: 1, code: '482913' }, true, false, ''],
    [{ app: 'Slack', urgency: 1 }, false, true, 'fullscreen'],
    [{ app: 'Slack', urgency: 2 }, false, true, 'fullscreen'],
    [{ app: 'notify-send', urgency: 1 }, false, true, 'fullscreen'],
    [{ app: 'notify-send', urgency: 2 }, false, true, ''],
    [{ app: 'omarchy-action', urgency: 0 }, false, true, ''],
    [{ app: 'Google', urgency: 1, code: '482913' }, false, true, ''],
    [{ app: 'Slack', urgency: 1 }, true, true, 'silenced'],
  ]) assert.equal(Delivery.quietReason(row, dnd, fullscreen), expected, JSON.stringify([row, dnd, fullscreen]))
  // The number keys count buttons in the order the card draws them: codes, --action, the sender's.
  const deeds = Delivery.deeds({ codes: '482913 771204', execActions: JSON.stringify([{ label: 'Edit', argv: ['omasnap'] }]) },
                               [{ id: 'join', text: 'Join call' }])
  assert.equal(JSON.stringify(Array.from(deeds, d => d.kind + ':' + d.value)), JSON.stringify(['code:482913', 'code:771204', 'exec:0', 'action:join']))
  assert.equal(Delivery.deeds({}, []).length, 0)
  for (const [row, ephemeral] of [[{ app: 'notify-send' }, true], [{ app: 'omarchy-action' }, true],
                                  [{ app: 'Slack', transient: true }, true], [{ app: 'Slack' }, false]])
    assert.equal(Delivery.isEphemeral(row), ephemeral, row.app)
  assert.ok(Delivery.summaryStartsWithGlyph('\u{f009b}  Silenced'))
  assert.ok(!Delivery.summaryStartsWithGlyph('Silenced  notifications'))
  assert.ok(!Delivery.summaryStartsWithGlyph(''))
  // Omarchy's marks share code points with Nerd Font devicons.
  assert.ok(Delivery.omarchyGlyph(''))
  assert.ok(Delivery.omarchyGlyph(''))
  assert.ok(!Delivery.omarchyGlyph('\u{f048a}'))
  assert.ok(!Delivery.omarchyGlyph(''))
  assert.ok(!Delivery.omarchyGlyph(''))

  // The deck clears the bar only on the top and right edges it touches.
  const bar = { barHidden: false, barSize: 26, barSizeFor: name => name === 'notched' ? 40 : 26 }
  assert.equal(Delivery.barThickness(bar, 'notched', 26), 40)
  assert.equal(Delivery.barThickness(bar, 'plain', 26), 26)
  assert.equal(Delivery.barThickness({ barHidden: true }, 'plain', 26), 0)
  assert.equal(Delivery.barThickness(null, 'plain', 28), 28)
  for (const [position, thickness, top, right] of [['top', 26, 36, 10], ['right', 40, 10, 50], ['bottom', 26, 10, 10], ['left', 26, 10, 10]])
    assert.deepEqual({ ...Delivery.deckMargins(position, thickness, 10) }, { top, right }, position)
}

// --------------------------------------------------- Service.qml functions
const source = fs.readFileSync(load.dir + '/Service.qml', 'utf8')
// One QML function by name: its own line when that balances,
// else up to the closing brace at its indent. QML return types are dropped.
function fn(name, code = source) {
  const m = code.match(new RegExp('^( *)function ' + name + '\\(.*$', 'm'))
  if (!m) throw new Error('QML has no function ' + name)
  let text = m[0]
  const opens = text.split('{').length - 1
  if (!opens || opens > text.split('}').length - 1) {
    const end = code.indexOf('\n' + m[1] + '}', m.index)
    if (end < 0) throw new Error('QML function ' + name + ' never closes')
    text = code.slice(m.index, end + m[1].length + 2)
  }
  return text.replace(/^( *function \w+\([^)]*\))\s*:\s*\w+/, '$1')
}
function runIn(scope, ...names) {
  vm.createContext(scope)
  vm.runInContext(names.map(name => fn(name)).join('\n'), scope)
  return scope
}

for (const completion of ['onLoaded', 'onSaved']) { // A failure stays pending through a reload or an overlapping write.
  const historyEntries = [{ key: 'pending' }]
  const saved = [], warnings = []
  let cached = '[]\n'
  let canWrite = false
  let reloadPending = false
  const fileView = source.match(/^    id: historyFile\n[^]*?^  }/m)[0]
  const failed = fileView.match(/^    onSaveFailed: (.*)$/m)
  const methods = ['flushFile', 'storeSaveFailed', 'storeRead', 'storeResumed'].filter(name => source.includes('function ' + name + '('))
  const s = runIn({
    Store, historyEntries, historyLoaded: true, unsaved: { history: true }, storeReloads: {},
    console: { warn: message => warnings.push(message) },
    text: () => cached,
    saveTimer: { running: false, start() { this.running = true } },
    historyFile: {
      setText(text) {
        if (cached === text) return
        cached = text
        if (canWrite) saved.push(JSON.parse(text))
      },
      reload() { reloadPending = true }
    }
  }, 'flushStore', 'saveSoon', 'loadHistory', ...methods)
  s.service = s
  s.flushStore()
  if (failed) vm.runInContext('(' + failed[1] + ')(1)', s)

  s.flushStore(true)
  assert.equal(reloadPending, false, 'shutdown starts no recovery read')
  canWrite = true
  s.flushStore()
  if (reloadPending) {
    cached = '[]\n' // The file was read, or an older payload finished writing.
    vm.runInContext(fileView.match(new RegExp('^    ' + completion + ': (.*)$', 'm'))[1], s)
    assert.equal(s.saveTimer.running, true, 'FileView completion schedules the retry')
  }
  s.flushStore()
  s.flushStore()
  assert.deepEqual(saved, [historyEntries], 'the next flush retries the lost write once')
  assert.equal(warnings.length, 1)
}

{ // Leaving the bottom edge must not hide actions until the deck collapses.
  const s = runIn({ pointerIn: false, keyboardMode: false }, 'showActions')
  assert.equal(s.showActions(true, true, false), true)
  s.keyboardMode = true
  assert.equal(s.showActions(true, true, false), false)
  assert.equal(s.showActions(false, true, true), true)
}

{ // A cached themed miss must not hide an installed icon, or invent a generic one.
  const toast = fs.readFileSync(load.dir + '/Toast.qml', 'utf8')
  const library = { iconIndex: {}, themeRevision: 0, userIconsPath: '/user/icons/' }
  const scope = { card: { scene: { shell: { appLibrary: library } } }, root: library,
    Quickshell: { iconPath: name => ['existing', 'slack', 'application-x-executable'].includes(name) ? 'image://icon/' + name : '' },
    Util: { fileUrl: name => 'file://' + name } }
  vm.createContext(scope)
  vm.runInContext(fn('entryIcon', toast) + '\n' + fn('iconSource', fs.readFileSync(load.dir + '/../../services/AppLibrary.qml', 'utf8')), scope)
  library.iconSource = scope.iconSource
  assert.equal(scope.entryIcon('late'), '')
  library.iconIndex = { late: '/icons/late.png', existing: '/icons/other.png', slack: '/user/icons/hicolor/scalable/apps/slack.svg' }
  assert.equal(scope.entryIcon('late'), 'file:///icons/late.png')
  assert.equal(scope.entryIcon('existing'), 'image://icon/existing', 'the active theme still wins for system icons')
  assert.equal(scope.entryIcon('slack'), 'file:///user/icons/hicolor/scalable/apps/slack.svg?theme=0', 'user icon sets override cached themed lookup')
  library.themeRevision = 2
  assert.equal(scope.entryIcon('slack'), 'file:///user/icons/hicolor/scalable/apps/slack.svg?theme=2', 'user icon sets bust cache on theme switch')
  assert.equal(scope.entryIcon('missing'), '', 'missing icons retain the letter/glyph fallback')
  for (const name of ['constructor', 'toString', '__proto__']) assert.equal(scope.entryIcon(name), '', name)
  assert.equal(scope.entryIcon('/icons/absolute.png'), 'file:///icons/absolute.png')
  assert.equal(scope.entryIcon(''), '')
  scope.card.scene.shell.appLibrary = {}
  assert.equal(scope.entryIcon('late'), '')
  scope.card.scene = null
  assert.equal(scope.entryIcon('late'), '')
}

{ // Hostile compositor metadata must not become Lua; only a hex address dispatches.
  const calls = [], s = runIn({ Hyprland: { dispatch: x => calls.push(x) } }, 'focusWindow')
  s.focusWindow({ wmClass: 'x\\"}); os.execute("bad") --' })
  s.focusWindow({ address: '0x123);bad()', wmClass: 'x' })
  assert.equal(calls.length, 0)
  s.focusWindow({ address: '0x123abc' })
  assert.deepEqual(calls, ['hl.dsp.focus({window = hl.get_window("address:0x123abc")})'])
}

{ // An app name of several words finds the class that ends in them, and only that.
  // The decoy was focused last, so it would win any match it wrongly made.
  const windows = ['telegram-desktop-notes', 'org.telegram.desktop', 'brave-browser', 'desktop']
    .map((c, i) => ({ lastIpcObject: { class: c, title: '', address: '0x' + (i + 1), pid: 0, focusHistoryID: i } }))
  const s = runIn({ Hyprland: { toplevels: { values: windows } } }, 'openWindows', 'mostRecent', 'windowsForSource', 'windowForSource')
  const at = name => (s.windowForSource(name) || {}).wmClass
  assert.equal(at('Telegram Desktop'), 'org.telegram.desktop')
  assert.equal(at('Brave Browser'), 'brave-browser')
  assert.equal(at('Desktop'), 'desktop')
  assert.equal(at('Notes Desktop'), undefined)
}

{ // After an action the sender's window going urgent is focused, once; another
  // app's is not, and does not spend the sender's turn.
  const windows = ['google-chrome', 'signal']
    .map((c, i) => ({ lastIpcObject: { class: c, title: '', address: '0x' + (i + 10).toString(16), pid: 0, focusHistoryID: i } }))
  const calls = []
  const s = runIn({ Hyprland: { toplevels: { values: windows }, dispatch: x => calls.push(x) },
    raiseUntil: Date.now() + 3000, raiseFor: { pid: 0, source: '', app: 'Google Chrome' } },
    'openWindows', 'windowsForSource', 'focusWindow', 'raiseUrgent')
  s.raiseUrgent('b')
  assert.equal(calls.length, 0)
  s.raiseUrgent('a')
  s.raiseUrgent('a')
  assert.deepEqual(calls, ['hl.dsp.focus({window = hl.get_window("address:0xa")})'])
}

// Admission, close and replay run for real; only the ListModel, QObject
// signals, the deferred event loop and external effects are faked.
const capacityFunctions = ['pinDeckDisplay', 'showsOn', 'fullscreenOn',
  'durationFor', 'liveCount', 'reserveLive', 'releaseLive',
  'nextKey', 'rowIndexFor', 'keyForOriginal', 'keyForDuplicate', 'floodSummaryKey', 'noteFlood', 'handleNotification', 'notify', 'deliver', 'watchNotification', 'showRow', 'release', 'closeToast',
  'closeToasts', 'unmarkLeaving', 'finishDeparted', 'newestLive', 'finishLeaving', 'finishClose', 'clearAll', 'dismissNewest', 'rowSummary', 'dismissBySummary', 'releaseHeld', 'restoreRows', 'parkable', 'pruneParked', 'unpark', 'replayHistory', 'currentHistory', 'actionsOf', 'senderActions', 'dismissOne',
  'deedsFor', 'runDeed', 'invokeAction', 'invokeSenderAction', 'actOnNewest', 'act', 'clickable', 'activate', 'openWindows', 'windowForPid', 'focusWindow',
  'storePut', 'storeClose', 'storeDrop', 'storeRecord', 'saveSoon', 'loadLive']

// The service's own display times, so the tests hold what the shell uses.
const durations = Object.fromEntries(['lowDuration', 'normalDuration', 'maxDuration'].map(name =>
  [name, Number(source.match(new RegExp('property int ' + name + ': (\\d+)'))[1])]))

function newCapacityScope() {
  const toasts = { rows: [],
    get count() { return this.rows.length },
    get(i) { return this.rows[i] },
    insert(i, row) { this.rows.splice(i, 0, { ...row }) },
    setProperty(i, role, value) { this.rows[i][role] = value },
    remove(i) { this.rows.splice(i, 1); if (this.rows.length === 0) s.deckDisplayName = '' } }
  const later = []
  const s = {
    toasts, refs: {}, parked: {}, replayCount: 6, refsRevision: 0, keySeed: 0, liveKeys: Object.create(null),
    floodBuckets: {}, floodCounts: {}, floodBurst: 0, floodRefillMs: 3000,
    maxLiveNotifications: 100, heights: {}, widths: {}, fresh: {}, leaving: {}, departures: {}, pendingSizes: {}, layoutRevision: 0,
    arriving: '', jumping: false, travel: 24, arriveDuration: 250, leaveDuration: 200, placements: {},
    notificationWidth: 380,
    held: [], doNotDisturb: false,
    liveEntries: [], historyEntries: [], unsaved: {}, liveLoaded: false,
    saveTimer: { running: false, start() {} },
    deckDisplayName: '',
    hyprRevision: 0,
    displayNames: ['fixture-display'], focusedDisplayName: 'fixture-display',
    get targetDisplayName() {
      return this.displayNames.indexOf(this.deckDisplayName) >= 0 ? this.deckDisplayName : this.focusedDisplayName
    },
    Quickshell: { screens: [] }, Hyprland: { monitorFor: screen => screen.monitor },
    ...durations,
    Security: S, Delivery, Store, Markup: M,
    NotificationUrgency: { Critical: 2, Normal: 1, Low: 0 },
    Qt: { callLater: f => later.push(f),
      md5: value => require('node:crypto').createHash('md5').update(value).digest('hex') },
    Style: { space: n => n, duration: n => n },
    I18n: {
      tn: (key, n) => ({ arg: v => key + ':' + n + ':' + v }),
      t: key => key,
      formatNumber: n => String(n),
    },
    departureDeadline: { running: false, start() {}, restart() {} },
    holding: () => s.pointerHolding === true,
    snapshot: () => ({}), deckHeight: 0, retarget: () => {}, land: () => {}, layout: { placements: {} }, layoutWith: () => ({ placements: {} }),
  }
  // Bare QML properties and service-qualified accesses are the same object.
  s.service = s
  runIn(s, ...capacityFunctions)
  s.drainCallLater = () => { while (later.length) later.shift()() }
  // Each fake says something of its own: word for word the same, two arriving
  // together would be one card.
  let serial = 0
  s.fakeNotification = (id = 0, summary = 'Synthetic', urgency = 1) => {
    let tracked = false, destroyed = false
    const signal = () => {
      const listeners = []
      return { connect: f => listeners.push(f), emit: () => listeners.slice().forEach(f => f()) }
    }
    const close = reason => {
      n.closeAttempts++
      if (destroyed) { n.destroyedCloseAttempts++; return }
      destroyed = true
      tracked = false
      if (reason === 'expired') n.expiries++
      else n.dismissals++
      n.closed.emit()
    }
    const n = { id, summary, body: 'Synthetic body ' + (++serial) + ': ' + summary, urgency, appName: 'Fixture',
      actions: [{ identifier: 'open', text: summary }], dismissals: 0, expiries: 0,
      closeAttempts: 0, destroyedCloseAttempts: 0, closed: signal(),
      get tracked() { return tracked },
      set tracked(value) { if (value) tracked = true; else close('dismissed') },
      dismiss() { close('dismissed') },
      expire() { close('expired') },
      // NotificationServer::Notify mutates the same QObject; no new server event.
      replace(properties) {
        const changed = Object.keys(properties).filter(field => n[field] !== properties[field])
        Object.assign(n, properties)
        if (properties.hints) n.desktopEntry = properties.hints['desktop-entry'] || ''
        for (const field of changed) n[field + 'Changed'].emit()
      },
    }
    for (const field of ['summary', 'body', 'appName', 'appIcon', 'image', 'urgency', 'expireTimeout', 'hints', 'actions'])
      n[field + 'Changed'] = signal()
    return n
  }
  s.admit = (...notes) => { for (const n of notes) s.handleNotification(n); s.drainCallLater() }
  return s
}
const summaries = rows => Array.from(rows, row => row.summary)

{ // When two windows share a desktop entry, focus the one that responds to the click.
  const desktop = newNotificationDesktop()
  desktop.openWindow('org.omarchy.agent')
  const sender = desktop.openWindow('org.omarchy.agent')

  // Some apps (e.g. Ghostty) omit appName but provide desktopEntry.
  desktop.clickNotification({ appName: '', desktopEntry: 'org.omarchy.agent' })
  desktop.markUrgent(sender)
  desktop.expectFocusOn(sender)
}

{ // Claude sends no PID, and its app name alone does not match its window's class.
  const desktop = newNotificationDesktop()
  const claude = desktop.openWindow('com.anthropic.Claude')

  desktop.clickNotification({ appName: 'Claude', desktopEntry: 'com.anthropic.Claude' })
  desktop.markUrgent(claude)
  desktop.expectFocusOn(claude)
}

for (const missed of ['expired', 'fullscreen']) { // A missed card replayed from history still reaches its sender.
  const s = newCapacityScope(), clicks = []
  if (missed === 'fullscreen') s.fullscreenOn = () => true
  const send = (id, app = 'Claude') => {
    const n = Object.assign(s.fakeNotification(id, 'Session ' + id), { appName: app, desktopEntry: 'com.anthropic.Claude' })
    n.actions = [{ identifier: 'default', invoke: () => { clicks.push(id); n.dismiss() } }]
    s.admit(n)
    if (missed === 'expired') s.finishClose(s.keyForOriginal(id), 'expired')
    return n
  }
  const replay = () => { s.fullscreenOn = () => false; s.replayHistory(); s.drainCallLater() }
  const [first, second] = [send(1), send(2)]
  assert.deepEqual([first.closeAttempts, second.closeAttempts], [0, 0])

  replay()
  s.activate(s.toasts.rows.find(row => row.summary === 'Session 1').key)
  assert.deepEqual(clicks, [1])
  assert.equal(s.raiseFor.desktopEntry, 'com.anthropic.Claude', 'its window is still recognised')
  s.clearAll('expired', true)
  s.finishLeaving()
  assert.equal(second.closeAttempts, 0, 'missed again, it still waits')

  // An update to a missed notification arrives as a new card.
  second.replace({ summary: 'Session 2 again' })
  s.drainCallLater()
  assert.equal(s.toasts.get(0).summary, 'Session 2 again')
  assert.equal(s.refs[s.toasts.get(0).key], second)
  s.clearAll('dismissed', true)
  s.finishLeaving()

  // Only what a replay can show stays open, and one its sender withdraws is let go.
  if (missed === 'fullscreen') s.fullscreenOn = () => true
  const third = send(3)
  for (let id = 4; id < 10; id++) send(id)
  assert.equal(third.expiries, 1)
  const last = send(10)
  last.dismiss()
  assert.ok(!Object.values(s.parked).includes(last))
  // A script waiting on notify-send is told at once.
  assert.equal(send(11, 'notify-send').closeAttempts, 1)
}

{ // When no window matches the sender PID, fall back to the desktop entry.
  const desktop = newNotificationDesktop()
  const obsidian = desktop.openWindow('md.obsidian.Obsidian', 41)
  const notifySendPid = 42

  // A script sends a reminder via notify-send and asks Obsidian to raise its window on click.
  desktop.clickNotification({ appName: 'Daily reminder', desktopEntry: 'md.obsidian.Obsidian', senderPid: notifySendPid })
  desktop.markUrgent(obsidian)
  desktop.expectFocusOn(obsidian)
}

{ // The sender PID identifies the right Firefox profile even when another matches the app name.
  const desktop = newNotificationDesktop()
  const personal = desktop.openWindow('firefox', 41)
  // Firefox launched with --name firefox-work --class firefox-work still sends "firefox".
  const work = desktop.openWindow('firefox-work', 42)

  desktop.clickNotification({ appName: 'Firefox', desktopEntry: 'firefox', senderPid: 42 })
  desktop.markUrgent(personal)
  desktop.expectNoFocusChange()
  desktop.markUrgent(work)
  desktop.expectFocusOn(work)
}

{ // Step aside for fullscreen windows, but not merely maximised ones.
  const s = newCapacityScope()
  const game = { lastIpcObject: { fullscreen: 1, class: 'steam_app_31' } }
  s.Quickshell.screens = [{ name: 'game',
    monitor: { activeWorkspace: { hasFullscreen: true, toplevels: { values: [game] } } } }]
  assert.equal(s.fullscreenOn('game'), false)
  game.lastIpcObject.fullscreen = 2
  assert.equal(s.fullscreenOn('game'), true)
}

{ // A real fullscreen window on the target display silences ordinary notifications
  // into history without flipping manual Do Not Disturb, while bypassing rows still show.
  const s = newCapacityScope()
  const game = { lastIpcObject: { fullscreen: 2, class: 'steam_app_31' } }
  s.displayNames = ['game', 'desk']
  s.focusedDisplayName = 'game'
  s.Quickshell.screens = [
    { name: 'game', monitor: { activeWorkspace: { hasFullscreen: true, toplevels: { values: [game] } } } },
    { name: 'desk', monitor: { activeWorkspace: { hasFullscreen: false, toplevels: { values: [] } } } },
  ]

  const chat = s.fakeNotification(1, 'Chat ping', 1)
  chat.appName = 'Slack'
  const brandedCritical = s.fakeNotification(2, 'Chat urgent', 2)
  brandedCritical.appName = 'Slack'
  const ephemeral = s.fakeNotification(3, 'Minor CLI', 1)
  ephemeral.appName = 'notify-send'
  s.admit(chat, brandedCritical, ephemeral)
  assert.equal(s.toasts.count, 0)
  assert.equal(s.doNotDisturb, false, 'fullscreen silencing never overwrites manual DND')
  assert.deepEqual(
    Array.from(s.historyEntries, e => e.summary + ':' + e.closed_reason),
    ['Chat urgent:fullscreen', 'Chat ping:fullscreen'],
    'non-ephemeral notifications are recorded in history under fullscreen',
  )

  // Omarchy actions, bare notify-send critical alerts, and verification codes still show.
  const action = s.fakeNotification(4, 'Screenshot saved', 0)
  action.appName = 'omarchy-action'
  const alert = s.fakeNotification(5, 'Disk full', 2)
  alert.appName = 'notify-send'
  const otp = s.fakeNotification(6, 'Sign in', 1)
  otp.appName = 'Google'
  otp.body = 'Your verification code is 482913'
  s.admit(action, alert, otp)
  assert.deepEqual(summaries(s.toasts.rows), ['Sign in', 'Disk full', 'Screenshot saved'])

  // Clear the deck, then check a merely maximised window does not silence.
  s.clearAll('dismissed', true)
  s.drainCallLater()
  game.lastIpcObject.fullscreen = 1
  s.admit(s.fakeNotification(7, 'Maximised shows', 1))
  assert.deepEqual(summaries(s.toasts.rows), ['Maximised shows'])

  // With the game fullscreen again, focusing the non-fullscreen monitor delivers there.
  s.clearAll('dismissed', true)
  s.drainCallLater()
  game.lastIpcObject.fullscreen = 2
  s.focusedDisplayName = 'desk'
  s.admit(s.fakeNotification(8, 'On desk monitor', 1))
  assert.deepEqual(summaries(s.toasts.rows), ['On desk monitor'])
  assert.equal(s.deckDisplayName, 'desk')
}

{ // A special workspace covers the base workspace: a non-fullscreen scratchpad
  // over a fullscreen game does not silence, while a fullscreen window inside
  // the visible special workspace does.
  const s = newCapacityScope()
  const game = { lastIpcObject: { fullscreen: 2, class: 'steam_app_31' } }
  const scratchpad = { workspace: { name: 'special:scratchpad' }, lastIpcObject: { fullscreen: 0 } }
  const otherSpecial = { workspace: { name: 'special:other' }, lastIpcObject: { fullscreen: 2 } }
  s.displayNames = ['game', 'desk']
  s.focusedDisplayName = 'game'
  s.Hyprland.toplevels = { values: [scratchpad, otherSpecial] }
  s.Quickshell.screens = [
    { name: 'game', monitor: {
      activeWorkspace: { hasFullscreen: true, toplevels: { values: [game] } },
      lastIpcObject: { specialWorkspace: { id: -99, name: 'special:scratchpad' } },
    } },
    { name: 'desk', monitor: {
      activeWorkspace: { hasFullscreen: false, toplevels: { values: [] } },
      lastIpcObject: { specialWorkspace: { id: -99, name: 'special:scratchpad' } },
    } },
  ]

  assert.equal(s.fullscreenOn('game'), false, 'non-fullscreen special workspace over fullscreen base does not silence')
  s.admit(s.fakeNotification(1, 'Over scratchpad', 1))
  assert.deepEqual(summaries(s.toasts.rows), ['Over scratchpad'])

  // Maximized in the special workspace still does not silence.
  s.clearAll('dismissed', true)
  s.drainCallLater()
  scratchpad.lastIpcObject.fullscreen = 1
  assert.equal(s.fullscreenOn('desk'), false)

  // True fullscreen inside the visible special workspace silences even over a non-fullscreen base.
  scratchpad.lastIpcObject.fullscreen = 2
  s.focusedDisplayName = 'desk'
  assert.equal(s.fullscreenOn('desk'), true)
  const muted = s.fakeNotification(2, 'Inside fullscreen special', 1)
  muted.appName = 'Slack'
  s.admit(muted)
  assert.equal(s.toasts.count, 0)
  assert.deepEqual(
    Array.from(s.historyEntries, e => e.summary + ':' + e.closed_reason),
    ['Inside fullscreen special:fullscreen', 'Over scratchpad:dismissed'],
  )
}

{ // Silenced replacements with the same key deduplicate history instead of
  // stacking duplicates and evicting older items.
  const s = newCapacityScope()
  const game = { lastIpcObject: { fullscreen: 2, class: 'steam_app_31' } }
  s.displayNames = ['game']
  s.focusedDisplayName = 'game'
  s.Quickshell.screens = [
    { name: 'game', monitor: { activeWorkspace: { hasFullscreen: false, toplevels: { values: [game] } } } },
  ]
  const progress = s.fakeNotification(1, 'Downloading 10%', 1)
  progress.appName = 'Browser'
  s.admit(progress)
  const key = s.keyForOriginal(1)

  // Fullscreen starts; a muted replacement records under the same key, and closing
  // the card later replaces that key in history rather than adding a second row.
  s.Quickshell.screens[0].monitor.activeWorkspace.hasFullscreen = true
  progress.replace({ summary: 'Downloading 50%' })
  s.drainCallLater()
  assert.equal(s.historyEntries.length, 1)
  assert.equal(s.historyEntries[0].key, key)
  assert.equal(s.historyEntries[0].summary, 'Downloading 50%')
  s.finishClose(key, 'expired')
  assert.equal(s.historyEntries.length, 1, 'same key is not duplicated in history')
  assert.equal(s.historyEntries[0].key, key)
  assert.equal(s.historyEntries[0].summary, 'Downloading 50%', 'closing the old visible card keeps the newer silenced update')
  assert.equal(s.historyEntries[0].closed_reason, 'fullscreen')

  // Repeated updates for one key never evict unrelated history entries, and a
  // stale arrival timestamp never overwrites a newer entry for the same key.
  const now = 1e6
  let history = []
  for (let i = 0; i < 99; i++) history = Store.addHistory(history, { key: 'msg-' + i, summary: 'Msg ' + i, ts: now - 200 + i, closed_ts: now - 200 + i, closed_reason: 'fullscreen' }, now)
  for (let pct = 1; pct <= 150; pct++) history = Store.addHistory(history, { key: 'progress', summary: 'Progress ' + pct + '%', ts: now - 10 + pct / 1000, closed_ts: now - 10 + pct / 1000, closed_reason: 'fullscreen' }, now)
  history = Store.addHistory(history, { key: 'progress', summary: 'Progress 1%', ts: now - 20, closed_ts: now, closed_reason: 'expired' }, now)
  assert.equal(history.length, 100)
  assert.equal(history[0].key, 'progress')
  assert.equal(history[0].summary, 'Progress 150%')
  assert.equal(history.filter(e => e.key === 'progress').length, 1)
  assert.equal(history[99].key, 'msg-0', 'earlier real history items are not evicted')
}

{ // Rapid single dismissals must skip rows that are leaving but not yet removed.
  const s = newCapacityScope()
  assert.equal(s.dismissOne(), 'none')
  const senders = [1, 2, 3, 4].map(id => s.fakeNotification(id))
  s.admit(...senders)
  const keys = s.toasts.rows.map(row => row.key)
  s.closeToast(keys[0], 'expired')
  for (const key of keys.slice(1)) {
    assert.equal(s.dismissOne(), 'ok')
    assert.equal(s.leaving[key], 'dismissed', 'each press selects the next live card')
  }
  assert.equal(s.dismissOne(), 'none', 'departing cards are not dismissible')
  assert.equal(s.toasts.count, 4, 'leaving rows keep their model slots until the next tick')
  assert.equal(s.leaving[keys[0]], 'expired', 'dismissal preserves an earlier expiry')
  s.drainCallLater()
  assert.equal(s.toasts.count, 0, 'the next tick removes every leaving row')
  assert.equal(Object.keys(s.leaving).length, 0)
  assert.equal(senders[3].expiries, 1)
  for (const sender of senders.slice(0, 3)) assert.equal(sender.dismissals, 1)
  for (const sender of senders) assert.equal(sender.closeAttempts, 1)
}

{ // Acting on the newest card dismisses it bare, presses its lone button, or picks among several.
  const s = newCapacityScope()
  const picking = []
  s.startKeyboard = key => { picking.push(key); return true }
  assert.equal(s.act(), 'none')
  const bare = s.fakeNotification(1), single = s.fakeNotification(2), several = s.fakeNotification(3)
  let pressed = 0
  bare.actions = []
  single.actions = [{ identifier: 'open', text: 'Open', invoke: () => { pressed += 1 } }]
  several.actions = [{ identifier: 'reply', text: 'Reply' }, { identifier: 'archive', text: 'Archive' }]
  s.admit(bare, single, several)
  const [severalKey, singleKey, bareKey] = s.toasts.rows.map(row => row.key)
  assert.equal(s.act(), 'ok')
  assert.deepEqual(picking, [severalKey], 'several buttons hand that card the keyboard')
  assert.equal(s.leaving[severalKey], undefined)
  s.closeToast(severalKey, 'dismissed')
  assert.equal(s.act(), 'ok')
  assert.equal(pressed, 1, 'a lone button is pressed')
  assert.equal(s.leaving[singleKey], 'activated')
  assert.equal(s.act(), 'ok')
  assert.equal(s.leaving[bareKey], 'dismissed', 'a card with no buttons is dismissed')

  // A web notification's only action is its click: it opens rather than going away.
  const web = s.fakeNotification(4)
  let opened = 0
  web.actions = [{ identifier: 'default', text: 'Activate', invoke: () => { opened += 1 } }]
  s.admit(web)
  const webKey = s.toasts.get(0).key
  assert.equal(s.act(), 'ok')
  assert.equal(opened, 1, 'a card whose one action is its click is clicked')
  assert.equal(s.leaving[webKey], 'activated')

  // Its click and a button make two things to choose from.
  const both = s.fakeNotification(5)
  both.actions = [{ identifier: 'default', text: 'Activate' }, { identifier: 'reply', text: 'Reply' }]
  s.admit(both)
  assert.equal(s.act(), 'ok')
  assert.deepEqual(picking, [severalKey, s.toasts.get(0).key], 'a click and a button hand the card the keyboard')

  // A native app with no actions at all still has its own window to go to.
  const focused = []
  s.Hyprland.toplevels = { values: [{ lastIpcObject: { class: 'signal', pid: 42, address: '0xabc' } }] }
  s.Hyprland.dispatch = x => focused.push(x)
  const native = s.fakeNotification(6)
  native.actions = []
  native.hints = { 'sender-pid': 42 }
  s.admit(native)
  assert.equal(s.act(), 'ok')
  assert.equal(focused.length, 1, "a card from an app with a window open focuses that window")
  assert.equal(s.leaving[s.toasts.get(0).key], 'activated')
}

{ // A clicked card rises out before it goes; a keypress clears every card with one jump.
  const s = newCapacityScope()
  s.admit(...[1, 2, 3].map(id => s.fakeNotification(id)))
  let lands = 0, moves = 0
  s.land = () => { lands += 1 }
  s.retarget = () => { moves += 1 }
  s.closeToast(s.toasts.get(0).key, 'dismissed')
  s.drainCallLater()
  assert.equal(moves, 1)
  assert.equal(s.toasts.count, 3, 'a clicked card keeps its row until its exit move finishes')
  assert.equal(s.clearAll('dismissed', true), 3)
  assert.equal(lands, 1)
  s.drainCallLater()
  assert.equal(s.toasts.count, 0, 'the jump takes the card already on its way out too')
}

{ // A card on its way out is passed over by the shortcuts, and goes on its own deadline
  // however often an update restarts the scene.
  const s = newCapacityScope()
  s.admit(...[1, 2].map(id => s.fakeNotification(id)))
  const [front, back] = s.toasts.rows.map(row => row.key)
  const at = { y: 0, scale: 1, opacity: 1, height: 58 }
  s.snapshot = () => ({ [front]: at, [back]: at })
  s.closeToast(front, 'dismissed')
  assert.equal(s.newestLive(), back, 'the activation shortcut must not run the departing card again')
  s.finishDeparted(Date.now())
  assert.equal(s.toasts.count, 2, 'the card rises out before it goes')
  s.finishDeparted(Date.now() + 1000)
  assert.deepEqual(s.toasts.rows.map(row => row.key), [back], 'its deadline removes it without the scene settling')
}

{ // IPC invokeAction(n) must skip a leaving front toast and act on the newest live card.
  const s = newCapacityScope()
  const first = s.fakeNotification(1, 'Older'), second = s.fakeNotification(2, 'Newer')
  let invoked = ''
  first.actions = [{ identifier: 'reply', text: 'Reply', invoke: () => { invoked = 'older' } }]
  second.actions = [{ identifier: 'reply', text: 'Reply', invoke: () => { invoked = 'newer' } }]
  s.admit(first, second)
  const [front, back] = s.toasts.rows.map(row => row.key)
  const at = { y: 0, scale: 1, opacity: 1, height: 58 }
  s.snapshot = () => ({ [front]: at, [back]: at })
  s.closeToast(front, 'dismissed')
  const ipcBlock = source.slice(source.indexOf('target: "notifications"'))
  const ipcInvokeAction = fn('invokeAction', ipcBlock)
    .replace(/function invokeAction\([^)]*\)/, 'function ipcInvokeAction(n)')
  vm.runInContext(ipcInvokeAction, s)
  assert.equal(s.ipcInvokeAction(1), 'ok')
  assert.equal(invoked, 'older', 'invokeAction IPC skips a leaving toast and invokes the newest live card')
}

{ // A sender replacing a card during its exit brings it back instead of losing the update.
  const s = newCapacityScope()
  const sender = s.fakeNotification(1, 'Expiring')
  s.admit(sender)
  const key = s.keyForOriginal(1)
  s.snapshot = () => ({ [key]: { y: 0, scale: 1, opacity: 1, height: 58 } })
  s.closeToast(key, 'expired')
  sender.replace({ summary: 'Still going', expireTimeout: 12345 })
  s.drainCallLater()
  s.finishDeparted(Date.now() + 1000)
  assert.equal(s.toasts.count, 1)
  assert.equal(s.toasts.get(0).summary, 'Still going')
  assert.equal(sender.expiries, 0, 'the fresh notification must not be reported expired')
}

{ // An approval updates the resident card even with quiet mode and the deck held open.
  const s = newCapacityScope()
  const notice = s.fakeNotification(1, 'Confirm agent action')
  notice.appName = 'omarchy-action'
  notice.hints = { resident: true }
  let continued = false
  notice.actions = [{ identifier: 'continue', text: 'Continue', invoke: () => { continued = true } }]
  s.doNotDisturb = true
  s.admit(notice)
  const key = s.keyForOriginal(1)
  s.holding = () => true
  s.invokeAction(key, 'continue')
  assert.ok(continued && !s.leaving[key], 'Continue must keep the card visible for the countdown')
  notice.replace({ summary: 'Agent continues in 3s', actions: [{ identifier: 'cancel', text: 'Cancel' }] })
  s.drainCallLater()
  assert.equal(s.toasts.get(0).summary, 'Agent continues in 3s')
  assert.equal(s.senderActions(notice)[0].id, 'cancel')
  notice.replace({ summary: 'Agent continues in 2s' })
  s.closeToast(key, 'dismissed')
  assert.equal(notice.dismissals, 1, 'dismissal must tell the sender before the animation finishes')
  s.drainCallLater()
  assert.ok(s.leaving[key], 'a queued replacement must not revive the dismissed confirmation')
  s.finishClose(key, 'dismissed')
  assert.equal(notice.closeAttempts, 1)
}

{ // A code must not outlive its toast, even in source metadata.
  const s = newCapacityScope()
  const code = s.fakeNotification(1, 'Your verification code is 938271')
  code.appName = 'Source 938271'
  s.admit(code)
  s.finishClose(s.keyForOriginal(1), 'expired')
  assert.ok(Store.redacted(s.historyEntries[0]))
  assert.ok(!Store.redacted({ summary: 'Verification notification', body: 'a real message' }))
  assert.ok(!JSON.stringify(s.historyEntries).includes('938271'))
}

{ // The keyboard only selects cards that fit on screen: the deck does not scroll.
  const s = newCapacityScope()
  const other = s.fakeNotification(9, 'Other app')
  other.appName = 'Other'
  s.admit(other, ...[1, 2, 3, 4, 5].map(id => s.fakeNotification(id, 'Card ' + id)))
  Object.assign(s, { Layout, gap: 6, marginsFor: () => ({ top: 10, right: 10 }),
    Quickshell: { screens: [{ name: 'fixture-display', height: 300 }] }, keyboardMode: true, keyboardRejected: {} })
  runIn(s, 'layoutWith', 'reachable', 'moveSelection', 'keepSelectionInReach', 'keyboardOrder')
  for (const row of s.toasts.rows) s.heights[row.key] = 100
  Object.defineProperty(s, 'layout', { get: () => s.layoutWith(true, s.openDeck) })
  s.selectCard = key => { s.keyboardKey = key; s.openDeck = Layout.groupKeyFor(s.toasts.get(s.rowIndexFor(key))) }
  const summary = () => s.toasts.get(s.rowIndexFor(s.keyboardKey)).summary
  s.selectCard(s.keyboardOrder()[0])
  s.moveSelection(1)
  // 300 tall, 10 down, 6 apart: two 100-tall cards fit, the third would end at 322...
  assert.equal(summary(), 'Card 4')
  // ...so Down skips the rest of that deck for the next one, which fits once it opens.
  s.moveSelection(1)
  assert.equal(summary(), 'Other app')
  s.moveSelection(-1)
  assert.equal(summary(), 'Card 4')
  // A selected card that grows past the bottom (its buttons, its body) gives way.
  const grown = s.keyboardKey
  s.heights[grown] = 200
  s.keepSelectionInReach()
  assert.equal(summary(), 'Card 5')
  // Its buttons hide again once it is not selected; Down passes it rather than
  // landing on it and giving way again, forever.
  s.heights[grown] = 100
  s.moveSelection(1)
  assert.equal(summary(), 'Other app')
}

for (const held of [true, false]) { // Capacity: at most 100 live senders, held or deferred.
  const s = newCapacityScope()
  s.pointerHolding = held
  const arrivals = Array.from({ length: 150 }, (_, i) => s.fakeNotification(i + 1))
  arrivals.forEach(n => s.handleNotification(n))
  assert.equal(s.toasts.count, 0, 'held/deferred arrivals have not entered the model')
  assert.equal(arrivals.filter(n => n.tracked).length, 100)
  assert.equal(s.liveCount(), 100)
  if (held) assert.equal(s.held.length, 100)
  const updated = arrivals[0]
  for (const summary of ['First replacement', 'Second replacement', 'Latest replacement']) {
    updated.replace({ summary, body: 'Synthetic body: ' + summary, actions: [{ identifier: 'open', text: summary }] })
    assert.equal(updated.tracked, true, 'pending replacement stays accepted at capacity')
    assert.equal(s.liveCount(), 100)
    if (held) assert.equal(s.held.length, 100, 'replacement does not queue a second card')
  }
  s.pointerHolding = false
  s.releaseHeld()
  s.drainCallLater()
  assert.equal(s.toasts.count, 100)
  const replacements = s.toasts.rows.filter(row => row.originalId === 1)
  assert.equal(replacements.length, 1)
  assert.equal(replacements[0].summary, 'Latest replacement')
  assert.equal(replacements[0].body, 'Synthetic body: Latest replacement')
}

{ // What its sender withdraws stays readable, but a resident one, whose buttons only that sender hears, goes.
  const s = newCapacityScope()
  const message = s.fakeNotification(1, 'Message'), approval = s.fakeNotification(2, 'Approve?')
  approval.hints = { resident: true }
  s.admit(message, approval)
  message.dismiss()
  approval.dismiss()
  s.finishLeaving()
  s.drainCallLater()
  assert.deepEqual(summaries(s.toasts.rows), ['Message'])
}

{ // Visible replacements keep their position and expose only the latest sender's actions.
  const s = newCapacityScope()
  const updated = s.fakeNotification(1, 'Original')
  s.handleNotification(updated)
  for (let i = 2; i <= 100; i++) s.handleNotification(s.fakeNotification(i))
  s.drainCallLater()
  const key = s.keyForOriginal(1), index = s.rowIndexFor(key)
  s.pointerHolding = true
  updated.replace({ summary: 'Updated', actions: [{ identifier: 'open', text: 'Updated' }] })
  updated.replace({ summary: 'Same object latest', body: 'Latest body', expireTimeout: 23456 })
  s.drainCallLater()
  assert.equal(s.rowIndexFor(key), index)
  assert.equal(s.toasts.get(index).summary, 'Same object latest')
  assert.equal(s.toasts.get(index).body, 'Latest body')
  assert.equal(s.toasts.get(index).duration, 23456)
  assert.equal(s.actionsOf(key)[0].text, 'Updated')
  assert.equal(s.held.length, 0)
  assert.equal(s.toasts.count, 100)
  const rejected = s.fakeNotification(1001)
  s.handleNotification(rejected)
  assert.equal(rejected.tracked, false)
  updated.replace({ summary: 'Cancelled visible update' })
  s.closeToast(key, 'expired')
  assert.equal(s.liveCount(), 100, 'a leaving visible row retains its reservation')
  s.finishClose(key, 'expired')
  s.finishClose(key, 'expired')
  s.drainCallLater()
  assert.equal(s.toasts.count, 99, 'a pending visible update cannot resurrect a closed card')
  assert.equal(updated.expiries, 1)
  assert.equal(updated.closeAttempts, 1, 'expire must not be followed by a second close via tracked=false')
  assert.equal(updated.destroyedCloseAttempts, 0)
  assert.equal(updated.tracked, false)
  assert.equal(s.actionsOf(key).length, 0)
  assert.equal(s.liveCount(), 99)
}

for (const held of [true, false]) { // A cancelled pending card frees exactly one slot.
  const s = newCapacityScope()
  s.pointerHolding = held
  const dropped = s.fakeNotification(1, 'Cancelled')
  s.handleNotification(dropped)
  for (let i = 2; i <= 100; i++) s.handleNotification(s.fakeNotification(i))
  dropped.replace({ summary: 'Cancelled pending update' })
  const key = s.keyForOriginal(1)
  s.closeToast(key, 'dismissed')
  s.closeToast(key, 'dismissed')
  assert.equal(dropped.dismissals, 1)
  assert.equal(dropped.closeAttempts, 1, 'dismiss must not be followed by tracked=false')
  assert.equal(dropped.destroyedCloseAttempts, 0)
  assert.equal(dropped.tracked, false)
  assert.equal(s.liveCount(), 99)
  const replacement = s.fakeNotification(1, 'Reused sender ID')
  s.handleNotification(replacement)
  assert.equal(replacement.tracked, true)
  dropped.closed.emit()
  const rejected = s.fakeNotification(1001)
  s.handleNotification(rejected)
  assert.equal(rejected.tracked, false, 'cancellation frees exactly one slot')
  s.pointerHolding = false
  s.releaseHeld()
  s.drainCallLater()
  assert.equal(s.toasts.count, 100)
  assert.equal(s.toasts.rows.filter(r => r.summary === 'Cancelled').length, 0)
  assert.equal(s.toasts.rows.filter(r => r.summary === 'Reused sender ID').length, 1)
}

{ // A callback queued before the pointer arrived must not insert or overwrite the held update.
  const s = newCapacityScope()
  const pending = s.fakeNotification(1, 'Deferred')
  s.handleNotification(pending)
  s.pointerHolding = true
  pending.replace({ summary: 'Held update' })
  s.drainCallLater()
  assert.equal(s.toasts.count, 0)
  s.pointerHolding = false
  s.releaseHeld()
  pending.replace({ summary: 'Update after release' })
  s.drainCallLater()
  assert.deepEqual(summaries(s.toasts.rows), ['Update after release'])
}

{ // Sender withdrawal cancels pending cards but leaves an already visible snapshot intact.
  const s = newCapacityScope()
  const withdrawn = s.fakeNotification(1, 'Withdrawn')
  s.handleNotification(withdrawn)
  withdrawn.replace({ summary: 'Withdrawn pending update' })
  withdrawn.tracked = false
  s.drainCallLater()
  assert.equal(s.liveCount(), 0)
  assert.equal(s.toasts.count, 0)
  const visible = s.fakeNotification(2, 'Visible')
  s.admit(visible)
  const key = s.keyForOriginal(2)
  visible.tracked = false
  assert.equal(s.toasts.get(0).summary, 'Visible')
  assert.equal(s.actionsOf(key).length, 0)
  assert.equal(s.liveCount(), 1)
  s.finishClose(key, 'dismissed')
  assert.equal(s.liveCount(), 0)
}

for (const holding of [false, true]) { // Silencing closes a muted update; only Omarchy and bare notify-send critical get through.
  const s = newCapacityScope()
  s.pointerHolding = holding
  const muted = s.fakeNotification(1, 'Before quiet')
  s.handleNotification(muted)
  s.doNotDisturb = true
  muted.replace({ summary: 'Quiet update' })
  s.releaseHeld()
  s.drainCallLater()
  assert.equal(muted.tracked, false)
  assert.equal(s.liveCount(), 0)
  assert.equal(muted.closeAttempts, 1)
  assert.equal(s.toasts.count, 0)
  for (const [id, summary, urgency, app, shows] of [[2, 'Branded critical', 2, 'Fixture', false],
                                                     [3, 'Critical', 2, 'notify-send', true],
                                                     [4, 'Theme changed', 0, 'omarchy-action', true]]) {
    const before = s.toasts.count, n = s.fakeNotification(id, summary, urgency)
    n.appName = app
    s.handleNotification(n)
    s.releaseHeld()
    s.drainCallLater()
    assert.equal(s.toasts.count - before, shows ? 1 : 0, (holding ? 'holding: ' : '') + summary)
    if (shows) assert.equal(s.toasts.get(0).summary, summary)
  }
}

{ // A muted visible replacement keeps the old card, not a previously queued update.
  const s = newCapacityScope()
  const visible = s.fakeNotification(1, 'Visible original')
  s.admit(visible)
  visible.replace({ summary: 'Pending update' })
  s.doNotDisturb = true
  visible.replace({ summary: 'Muted update' })
  s.drainCallLater()
  assert.equal(s.toasts.get(0).summary, 'Visible original')
  assert.equal(s.liveCount(), 1)
  assert.equal(s.actionsOf(s.keyForOriginal(1)).length, 0)
}

{ // Low is brief only from Omarchy itself; any sender may ask for up to 30s.
  const s = newCapacityScope()
  const lasts = (app, urgency, expireTimeout = 0, sticky = false) => s.durationFor({ app, urgency, expireTimeout, sticky })
  assert.equal(lasts('omarchy-action', 0), 5000)
  assert.equal(lasts('omarchy-action', 1), 16000)
  assert.equal(lasts('Claude', 0), 16000)
  assert.equal(lasts('Claude', 0, 20000), 20000)
  assert.equal(lasts('Claude', 1, 60000), 30000)
  assert.equal(lasts('Claude', 2), 0)
  assert.equal(lasts('omarchy-action', 0, 0, true), 0)
}

{ // Non-text updates refresh the snapshot too, including urgency and sender identity.
  const s = newCapacityScope()
  const n = s.fakeNotification(1, 'Unchanged text')
  s.admit(n)
  n.replace({ urgency: 2 })
  s.drainCallLater()
  assert.equal(s.toasts.get(0).urgency, 2)
  assert.equal(s.toasts.get(0).duration, 0)
  n.replace({ hints: { 'sender-pid': 1234, 'desktop-entry': 'org.gnome.Fractal' } })
  s.drainCallLater()
  assert.equal(s.toasts.get(0).senderPid, 1234)
  assert.equal(s.toasts.count, 1)
}

const storedRows = count => Array.from({ length: count }, (_, i) => ({ key: 'stored-' + i, summary: 'Stored ' + i }))
for (const replay of [false, true]) { // Replay and startup restore share held reservations.
  const s = newCapacityScope()
  s.pointerHolding = true
  for (let i = 1; i <= 98; i++) s.handleNotification(s.fakeNotification(i))
  s.restoreRows(storedRows(4), replay)
  assert.equal(s.liveCount(), 100)
  s.restoreRows([{ key: 'overflow', summary: 'Overflow' }], !replay)
  s.drainCallLater()
  assert.equal(s.toasts.count, 2)
  s.finishClose(s.toasts.get(0).key, 'dismissed')
  s.restoreRows([{ key: 'reused-slot', summary: 'Slot reused' }], !replay)
  s.pointerHolding = false
  s.releaseHeld()
  s.drainCallLater()
  assert.equal(s.toasts.count, 100)
  assert.equal(s.toasts.rows.filter(r => r.summary === 'Slot reused').length, 1)
  assert.equal(s.toasts.rows.filter(r => r.summary === 'Overflow').length, 0)
  assert.equal(new Set(s.toasts.rows.map(r => r.key)).size, 100)
}

{ // Startup itself is bounded, including a replay before its deferred insertions drain.
  const s = newCapacityScope()
  s.restoreRows(storedRows(150), false)
  s.restoreRows([{ key: 'history-a' }, { key: 'history-b' }], true)
  s.drainCallLater()
  assert.equal(s.toasts.count, 100)
  assert.equal(s.liveCount(), 100)
  assert.equal(s.toasts.get(0).summary, 'Stored 99', 'startup order remains newest first')
  s.clearAll('dismissed')
  for (const row of [...s.toasts.rows]) s.finishClose(row.key, 'dismissed')
  s.restoreRows([{ key: 'history-a' }, { key: 'history-b' }], true)
  s.drainCallLater()
  assert.equal(s.toasts.count, 2)
}

{ // Repeated replay creates distinct cards; restore cannot overwrite an admitted key.
  const s = newCapacityScope()
  s.restoreRows([{ key: 'same', app: 'notify-send', summary: 'Original' }], true)
  s.restoreRows([{ key: 'same', app: 'notify-send', summary: 'Replay' }], true)
  s.restoreRows([{ key: 'same', app: 'notify-send', summary: 'Stale startup' }], false)
  s.drainCallLater()
  assert.deepEqual(summaries(s.toasts.rows), ['Replay', 'Original'])
  assert.equal(new Set(s.toasts.rows.map(r => r.key)).size, 2)
  assert.equal(new Set(s.toasts.rows.map(r => r.groupKey)).size, 2, 'the replayed card is its own deck')
}

{ // Clearing pending rows cancels their callbacks even if replay reuses the exact key.
  const s = newCapacityScope()
  s.restoreRows([{ key: 'same', summary: 'Cancelled replay' }], true)
  s.pointerHolding = true
  const held = s.fakeNotification(1, 'Cancelled held')
  s.handleNotification(held)
  s.clearAll('cleared')
  assert.equal(s.liveCount(), 0)
  assert.equal(held.tracked, false)
  s.restoreRows([{ key: 'same', summary: 'Latest replay' }], true)
  s.releaseHeld()
  s.drainCallLater()
  assert.deepEqual(summaries(s.toasts.rows), ['Latest replay'])
  assert.equal(s.liveCount(), 1)
}

{ // A restarted server may allocate an ID that persisted rows carried last session.
  const s = newCapacityScope()
  s.restoreRows([{ key: 'previous-session', originalId: 1, summary: 'Previous session' }], false)
  s.drainCallLater()
  s.admit(s.fakeNotification(1, 'New session'))
  assert.deepEqual(summaries(s.toasts.rows), ['New session', 'Previous session'])
}

{ // ID zero never replaces a pending notification or a restored card.
  const s = newCapacityScope()
  s.restoreRows([{ key: 'restored-zero', summary: 'Restored zero' }], false)
  s.admit(s.fakeNotification(0, 'First zero'), s.fakeNotification(0, 'Second zero'))
  assert.equal(s.toasts.count, 3)
  assert.equal(new Set(s.toasts.rows.map(r => r.key)).size, 3)
  assert.equal(s.liveCount(), 3)
}


// ---------------------------------------------------------------- persistence
const plain = value => JSON.parse(JSON.stringify(value))
// Arrays from the module's own realm compare by value.
const eq = (actual, expected, message) => assert.deepEqual(plain(actual), plain(expected), message)

{ // A stored row keeps only its scalar fields: no codes, links, images or
  // derived text.
  const saved = Store.persistable({ key: 'n1', app: 'Chat', summary: 'Hi', body: 'See https://example.com',
    code: '1234', codes: '1234', link: 'https://example.com', image: '/tmp/a.png',
    bodyRich: '<b>x</b>', transient: true })
  eq(Object.keys(saved).sort(), [...Store.STORED].sort())
  assert.equal(saved.rawBody, '', 'a raw body the same as the body is not stored twice')
}

{ // Codes persist only as the redacted placeholder, on write and on read back,
  // while numbered ordinary messages survive whole.
  const secrets = [{ code: '938271', body: '938271' }, { codes: '938271', rawBody: '&#57;38271' }, { body: 'Your code is 938271' },
    { body: 'Your code is G-938271' }, { body: 'Your OTP is 938 271' }, { body: 'Your OTP is 938\t271' }, { body: 'Your OTP is 938\n271' },
    { body: 'Your code is 72-9182' }, { body: 'Your code is A9F3K2' }, { body: 'Your code is &#57;38271' },
    { body: 'Your code is &amp;#57;38271' }, { body: 'Your OTP is 938<br/>271' },
    { body: 'Your code to finish signing in to your account in this browser is 938271' },
    { body: '938271 is your verification code' }, { body: 'Please confirm 938271' }, { body: 'Your security key is 938271' },
    { body: 'Your Verification Code is 938271' }, { summary: 'Your code is', body: '938271' }, { summary: 'Your OTP is 938271' },
    { rawBody: 'Your OTP is 938\n271', body: 'Open the app' }]
  for (const text of secrets) {
    const entry = { key: 'k', urgency: 1, app: 'alternate-secret', source: 'alternate-secret', appIcon: 'alternate-secret',
                    image: '/etc/passwd', glyph: '\u{f0306}',
                    execArgv: JSON.stringify(['xdg-open', 'https://example.com/938271']), ...text }
    for (const saved of [Store.persistable(entry), Store.parseLive(JSON.stringify([entry]))[0],
                         Store.parseHistory(JSON.stringify([{ ...entry, closed_ts: 1 }]))[0]]) {
      assert.ok(Store.redacted(Store.restored(saved)), JSON.stringify(text))
      eq([saved.app, saved.source, saved.appIcon, saved.glyph, saved.execArgv], ['', '', '', '', ''])
      assert.ok(!/938|9182|A9F3K2|alternate|passwd/.test(JSON.stringify(saved)), JSON.stringify(saved))
    }
  }
  for (const [app, summary, body] of [['Visual Studio Code', 'Build finished', 'Build 4123 completed successfully'],
      ['Assistant', 'Task finished', 'Claude Code finished build 4123'], ['Chat', 'New message', 'Please review the code from 2025'],
      ['VS Code', 'Build finished', 'VS Code finished build 4123'], ['Xcode', 'Build finished', 'Xcode build 4123 completed'],
      ['Chat', 'Review requested', 'Please review code abc123'], ['OTP Monitor', 'Build finished', 'Build 4123 completed successfully'],
      ['Auth', 'Verification completed successfully', 'Account ready'], ['Settings', 'PIN configuration updated', 'Settings saved']]) {
    const [saved] = Store.parseLive(JSON.stringify([Store.persistable({ key: 'notification-4123', app, summary, body, urgency: 1 })]))
    eq([saved.app, saved.summary, saved.body], [app, summary, body], body)
  }
}

{ // Rows are bounded: a live row stays restorable, a history row stays small,
  // and text is cut from the end before the click command goes.
  const argv = JSON.stringify(['notify-send', 'x'.repeat(3000)])
  for (const body of ['x'.repeat(30000), '中'.repeat(30000), '\u{1F600}'.repeat(16000), '\u0001'.repeat(30000)]) {
    const live = Store.persistable({ key: 'big', summary: 'Long', body, rawBody: 'raw ' + body, execArgv: argv })
    assert.ok(JSON.stringify(live).length <= Store.LIVE_ROW_CHARS)
    assert.ok(live.body.length > 500 && body.startsWith(live.body) && live.execArgv === argv)
    const closed = Store.closedEntry(live, 'dismissed', 1)
    assert.ok(JSON.stringify(closed).length <= Store.HISTORY_ROW_CHARS + 64)
    assert.ok(body.startsWith(closed.body) && closed.rawBody.startsWith('raw '))
  }
  const huge = Store.closedEntry({ key: 'h', summary: '\u0001'.repeat(2048), body: 'b', execArgv: JSON.stringify(['run', 'y'.repeat(4000)]) }, 'x', 1)
  assert.ok(JSON.stringify(huge).length <= Store.HISTORY_ROW_CHARS + 64)
  assert.equal(huge.execArgv, '')
}

{ // History is newest first, capped, and kept for a day.
  const now = 1e6, entry = (key, age, reason = 'dismissed') => ({ key, closed_ts: now - age, closed_reason: reason })
  let history = []
  for (let i = 0; i < 150; i++) history = Store.addHistory(history, entry('n' + i, 150 - i), now)
  assert.equal(history.length, 100)
  assert.equal(history[0].key, 'n149')
  eq(Store.retain([entry('a', 60), entry('b', 24 * 3600 - 1), entry('c', 24 * 3600 + 1)], now).map(e => e.key), ['a', 'b'])
  assert.equal(Store.closedEntry({ key: 'x' }, 'Bad reason!', 1).closed_reason, '')
}

{ // Live rows: one per key, replaced in place, the oldest dropped past capacity.
  let live = []
  for (let i = 0; i < 120; i++) live = Store.putLive(live, { key: 'n' + i })
  assert.equal(live.length, 100)
  assert.equal(live[0].key, 'n20')
  live = Store.putLive(live, { key: 'n50', summary: 'updated' })
  assert.equal(live.length, 100)
  assert.equal(live[30].summary, 'updated')
  assert.equal(Store.liveEntry(live, 'n50').summary, 'updated')
  assert.equal(Store.liveEntry(Store.dropLive(live, 'n50'), 'n50'), null)
  const merged = Store.mergeLive([{ key: 'a', summary: 'stored' }, { key: 'b' }], [{ key: 'a', summary: 'arrived' }, { key: 'c' }])
  eq(merged.map(e => e.key + (e.summary ? ':' + e.summary : '')), ['a:arrived', 'b', 'c'])
}

{ // Hostile or broken files read as nothing, never as a crash or a capability.
  for (const text of ['', '   ', 'not json', '{"key":"a"}', '"text"', '42', 'null', '[1, "a", null, [], true]',
                      '[{"summary":"no key"}]', '[{"key":"../escape"}]', '[{"key":""}]', '[{"key":7}]',
                      '[{"key":"' + 'k'.repeat(121) + '"}]', '[' + '['.repeat(5000) + ']'.repeat(5000) + ']'])
    for (const parse of [Store.parseLive, Store.parseHistory]) eq(parse(text), [], text.slice(0, 40))
  const big = JSON.stringify(Array.from({ length: 150 }, (_, i) => ({ key: 'n' + i, summary: 's', closed_ts: 1 })))
  assert.equal(Store.parseLive(big).length, 100)
  assert.equal(Store.parseHistory(big).length, 100)
  eq(Store.parseLive(' '.repeat(Store.LIVE_LIMIT * Store.LIVE_ROW_CHARS * 2 + 1) + '[{"key":"a"}]'), [],
                   'an oversized file is not parsed at all')
  const [row] = Store.parseLive(JSON.stringify([{ key: '__proto__', summary: 's', image: '/tmp/a.png', bodyRich: '<img src=x>',
    link: 'https://evil.example/', urgency: 'high', ts: 'soon', glyph: '\n' }]))
  eq([row.key, row.image, row.link, row.urgency, row.ts, row.glyph, 'bodyRich' in row],
                   ['__proto__', undefined, undefined, 1, 0, '', false])
  assert.equal(Store.parseLive('[{"key":"a","summary":"first"},{"key":"a","summary":"second"}]').length, 1)
  // The previous engine's rows had no key; rows without a close time are not history.
  eq(Store.parseHistory('[{"id":7,"summary":"Legacy","timestamp":1},{"key":"n1","summary":"open"}]'), [])
  eq(Store.parseHistory('[{"key":"n1","closed_ts":"1"},{"key":"n2","closed_ts":1e999}]'), [])
}

{ // What is written reads back as itself, so a clean file is never rewritten.
  const rows = [Store.persistable(snap({ appName: 'Google Chrome', summary: '#design',
                  body: '<a href="https://app.slack.com/">app.slack.com</a>\n\nGurbinder: <b>look</b>',
                  hints: { 'omarchy-exec-argv': JSON.stringify(['omarchy-update']), 'omarchy-glyph': '\u{f0954}' } }, 'n1')),
                Store.persistable({ key: 'n2', summary: 'Your code is 938271' }),
                Store.persistable({ key: 'n3', body: '中'.repeat(30000) })]
  const text = Store.serialise(rows)
  assert.equal(Store.serialise(Store.parseLive(text)), text)
  const history = rows.map((row, i) => Store.closedEntry(row, 'expired', 1000 + i))
  assert.equal(Store.serialise(Store.parseHistory(Store.serialise(history))), Store.serialise(history))
  // Restored, a card clicks through and draws its glyph like the live one.
  const restored = Store.restored(Store.parseLive(text)[0])
  eq([restored.restored, restored.duration, restored.execArgv, restored.glyph, restored.source],
                   [true, Store.RESTORE_GRACE, '["omarchy-update"]', '\u{f0954}', 'app.slack.com'])
  assert.equal(Store.normalise(history[0]).bodyLine, restored.bodyLine)
}

{ // quiet.json keeps today's shape, and anything else in it is ignored.
  const state = { dnd: true }
  eq(Store.parseQuiet(Store.serialiseQuiet(state)), state)
  eq(JSON.parse(Store.serialiseQuiet(state)), state)
  for (const text of ['', 'nope', '[]', '"dnd"', 'null'])
    assert.equal(Store.parseQuiet(text), null, text)
  const odd = Store.parseQuiet('{"snoozes":{"a":{"until":5}},"dnd":"yes","silencedSince":"later","codesBypassQuiet":"no"}')
  eq(odd, { dnd: false })
}

{ // The service: shown rows are saved live, closed ones move to history, quiet
  // ones go straight there, and ephemeral ones are never written.
  const s = newCapacityScope()
  s.admit(s.fakeNotification(1, 'Shown'))
  const key = s.keyForOriginal(1)
  eq(s.liveEntries.map(e => e.summary), ['Shown'])
  s.finishClose(key, 'expired')
  eq([s.liveEntries.length, s.historyEntries[0].summary, s.historyEntries[0].closed_reason], [0, 'Shown', 'expired'])
  s.doNotDisturb = true
  s.handleNotification(s.fakeNotification(2, 'Silenced'))
  const quiet = s.fakeNotification(3, 'Ephemeral')
  quiet.appName = 'notify-send'
  s.handleNotification(quiet)
  eq(s.historyEntries.map(e => e.summary + ':' + e.closed_reason), ['Silenced:silenced', 'Shown:expired'])
  assert.equal(s.liveEntries.length, 0)
  assert.ok(s.unsaved.live && s.unsaved.history)
}

{ // The shell's own notification has no sender: it is shown and closed like
  // any other card and, as an Omarchy notice, gets through Do Not Disturb.
  const s = newCapacityScope()
  s.notify('Could not update charge limit', '', 1)
  s.drainCallLater()
  // A repeat within moments refreshes the card instead of stacking a copy.
  s.notify('Could not update charge limit', '', 1)
  s.drainCallLater()
  eq(summaries(s.toasts.rows), ['Could not update charge limit'])
  s.finishClose(s.toasts.get(0).key, 'dismissed')
  eq([s.toasts.count, s.liveCount()], [0, 0])
  s.doNotDisturb = true
  s.notify('Still shown', '', 1)
  s.drainCallLater()
  eq(summaries(s.toasts.rows), ['Still shown'])
}

{ // A transient card is shown but never stored, so the next login does not
  // restore it next to the sender's fresh copy; it leaves no history either.
  const s = newCapacityScope()
  const reminder = () => Object.assign(s.fakeNotification(0, 'Pending migrations', 2), { hints: { transient: true } })
  s.admit(reminder())
  eq([s.toasts.count, s.liveEntries.length], [1, 0])
  s.finishClose(s.toasts.get(0).key, 'dismissed')
  eq([s.liveEntries.length, s.historyEntries.length], [0, 0])
  // An update that turns a stored card transient takes its row out.
  const update = s.fakeNotification(5, 'Stored')
  s.admit(update)
  assert.equal(s.liveEntries.length, 1)
  update.replace({ hints: { transient: true } })
  s.drainCallLater()
  assert.equal(s.liveEntries.length, 0)
}

{ // One reminder from a web app open in two tabs arrives as two notifications
  // in the same moment, each with its own id and its own copy of the picture.
  // It is one card: the copy takes over the slot, like a replaces_id update.
  const s = newCapacityScope()
  const reminder = (id, site = 'app.hey.com') => Object.assign(s.fakeNotification(id, 'Træning', 2), { appName: 'Chromium',
    body: '<a href="https://' + site + '/">' + site + '</a>\n\nToday, 10:00 AM', image: '/tmp/.org.chromium.Chromium.' + id + '/icon.png' })
  const first = reminder(9), second = reminder(10), third = reminder(11)
  // The second lands while the first still waits to be shown; the third, on the shown card.
  s.handleNotification(first)
  s.handleNotification(second)
  s.drainCallLater()
  eq([s.toasts.count, s.liveCount(), s.liveEntries.length, s.toasts.get(0).originalId], [1, 1, 1, 10])
  const key = s.toasts.get(0).key
  s.admit(third)
  eq([s.toasts.count, s.liveCount(), s.liveEntries.length, s.toasts.get(0).originalId], [1, 1, 1, 11])
  assert.equal(s.toasts.get(0).key, key)
  // The copies it superseded are closed at the sender; the last one answers a click.
  eq([first, second, third].map(n => [n.tracked, n.dismissals]), [[false, 1], [false, 1], [true, 0]])
  assert.equal(s.refs[key], third)
  // Another site saying the same, or the same toast opening another file, is its own card.
  s.admit(reminder(12, 'calendar.example.com'))
  assert.equal(s.toasts.count, 2)
  const shot = file => Object.assign(s.fakeNotification(0, 'Screenshot saved'), { appName: 'omarchy-action', body: '3,840 × 2,160',
    hints: { 'omarchy-exec-argv': JSON.stringify(['xdg-open', file]) } })
  s.admit(shot('/tmp/one.png'), shot('/tmp/two.png'))
  assert.equal(s.toasts.count, 4)
  // Each of those unnamed toasts is its own deck, grouped by the key it ended up with.
  eq(s.toasts.rows.slice(0, 2).map(r => r.groupKey), s.toasts.rows.slice(0, 2).map(r => 'toast:' + r.key))
  // The same words after the moment has passed are a second message, not a copy.
  s.toasts.get(s.rowIndexFor(key)).ts -= 10
  s.admit(reminder(13))
  assert.equal(s.toasts.count, 5)
  // A card on its way out is not brought back by a copy of itself.
  const leavingKey = s.toasts.get(0).key
  s.closeToast(leavingKey, 'dismissed')
  s.admit(reminder(14))
  eq([s.toasts.count, s.rowIndexFor(leavingKey) >= 0, !!s.leaving[leavingKey]], [6, true, true])
  // The same words offering different buttons are two cards, each keeping its own.
  const call = (id, button) => Object.assign(s.fakeNotification(id, 'Standup'), { body: 'Starting now',
    actions: [{ identifier: button.toLowerCase(), text: button }] })
  const before = s.toasts.count
  s.admit(call(20, 'Reply'), call(21, 'Join'), call(22, 'Join'))
  assert.equal(s.toasts.count, before + 2)
  eq(s.toasts.rows.slice(0, 2).map(r => [r.originalId, s.actionsOf(r.key).map(a => a.text)]), [[22, ['Join']], [20, ['Reply']]])
  // One card, one history entry.
  const t = newCapacityScope()
  t.admit(Object.assign(t.fakeNotification(1, 'Twice'), { body: 'Same' }), Object.assign(t.fakeNotification(2, 'Twice'), { body: 'Same' }))
  t.finishClose(t.toasts.get(0).key, 'dismissed')
  eq([t.toasts.count, t.liveEntries.length, t.historyEntries.length], [0, 0, 1])
}

{ // A pending card silenced before it showed leaves nothing to restore.
  const s = newCapacityScope()
  s.pointerHolding = true
  const pending = s.fakeNotification(1, 'Pending')
  s.handleNotification(pending)
  assert.equal(s.liveEntries.length, 1)
  s.doNotDisturb = true
  pending.replace({ summary: 'Silenced update' })
  s.drainCallLater()
  eq([s.liveEntries.length, s.historyEntries[0].summary], [0, 'Silenced update'])
}

{ // Startup restore: stored rows come back under any newer arrival, and a row
  // with no room is not kept to haunt the next restart.
  const s = newCapacityScope()
  s.admit(s.fakeNotification(1, 'Arrived first'))
  const text = Store.serialise([...Array.from({ length: 100 }, (_, i) => Store.persistable({ key: 'old' + i, summary: 'Old ' + i }))])
  s.loadLive(text)
  s.drainCallLater()
  assert.equal(s.toasts.count, 100)
  assert.equal(s.liveEntries.length, 100)
  assert.ok(s.liveEntries.every(e => s.liveKeys[e.key]))
  assert.equal(s.liveEntries[99].summary, 'Arrived first')
  assert.ok(s.toasts.rows.filter(r => r.restored).every(r => r.duration === Store.RESTORE_GRACE))
  s.loadLive('[]')
  assert.equal(s.liveEntries.length, 100, 'a second load event is ignored')
}

{ // Dynamic card widths: a collapsed deck shares its front card's width, an
  // open deck gives each card its own, and the deck width fits the widest card.
  const rows = [
    { key: 'a1', groupKey: 'app:chat' },
    { key: 'a2', groupKey: 'app:chat' },
    { key: 'b1', groupKey: 'toast:battery' },
  ]
  const widths = { a1: 220, a2: 380, b1: 450 }
  const shut = Layout.compute(rows, { expanded: false, widthOf: k => widths[k] })
  assert.equal(shut.placements.a1.width, 220)
  assert.equal(shut.placements.a2.width, 220, 'collapsed cards behind a front card match its width')
  assert.equal(shut.placements.b1.width, 450)
  assert.equal(shut.width, 450)

  const open = Layout.compute(rows, { expanded: true, openDeck: 'app:chat', widthOf: k => widths[k] })
  assert.equal(open.placements.a1.width, 220)
  assert.equal(open.placements.a2.width, 380, 'opening a deck restores each card to its own width')
  assert.equal(open.width, 450)
}

{ // Deferred card size updates: synchronous Toast size changes triggered during
  // placements / leaving / expanded / sole updates must queue to Qt.callLater
  // instead of reading placements or incrementing layoutRevision mid-update,
  // while preserving instant jumps for keyboard dismissals.
  const s = newCapacityScope()
  Object.assign(s, {
    Layout, gap: 6, expanded: false, openDeck: '', hoverKey: '',
    keyboardMode: false, keyboardKey: '', pendingSizes: {}, jumpedSinceMove: false,
    sceneRun: { running: false, restart() { s.sceneRun.running = true }, stop() { s.sceneRun.running = false } },
    t: 1, was: {}, deckWas: 0,
    settled() {},
    keepSelectionInReach() {},
  })
  runIn(s, 'at', 'layoutWith', 'snapshot', 'commit', 'retarget', 'land', 'landed', 'queueSize', 'flushSizes', 'applySizes')
  let notifyingPlacements = false, reentrantReads = 0, rev = 0, retargetCalls = 0
  const baseRetarget = s.retarget
  s.retarget = function(...args) { retargetCalls++; return baseRetarget.apply(this, args) }

  let leavingState = {}
  const syncToastSizes = () => {
    const pl = s.placements
    notifyingPlacements = true
    try {
      for (let i = 0; i < s.toasts.count; i++) {
        const row = s.toasts.get(i)
        const p = pl[row.key]
        if (!p) continue
        const h = (p.front || (s.expanded && s.hoverKey === row.key)) ? 93 : 58
        const w = (s.hoverKey === row.key) ? 210 : 180
        s.queueSize(row.key, w, h)
      }
    } finally {
      notifyingPlacements = false
    }
  }
  Object.defineProperty(s, 'layout', {
    get() { return s.layoutWith(s.expanded, s.openDeck) }
  })
  Object.defineProperty(s, 'placements', {
    get() {
      if (notifyingPlacements) reentrantReads++
      const out = {}
      const base = s.layout.placements
      for (const k in base) out[k] = base[k]
      for (const k in s.leaving) if (s.departures[k]) out[k] = s.departures[k]
      return out
    }
  })
  Object.defineProperty(s, 'leaving', {
    get() { return leavingState },
    set(v) {
      leavingState = v
      syncToastSizes()
    }
  })
  Object.defineProperty(s, 'layoutRevision', {
    get() { return rev },
    set(v) {
      rev = v
      if (notifyingPlacements) reentrantReads++
    }
  })
  Object.defineProperty(s, 'deckHeight', { get() { return s.layout.height } })

  const n1 = s.fakeNotification(1, 'First'), n2 = s.fakeNotification(2, 'Second')
  s.admit(n1, n2)
  const [frontKey, backKey] = s.toasts.rows.map(r => r.key)
  s.heights[frontKey] = 93
  s.heights[backKey] = 58
  s.widths[frontKey] = 180
  s.widths[backKey] = 180
  retargetCalls = 0

  // Animated close promotes backKey while leaving is notifying: must defer cleanly.
  s.closeToast(frontKey, 'dismissed', false)
  assert.equal(reentrantReads, 0, 'closing a toast never re-enters placements synchronously')
  assert.equal(retargetCalls, 1, 'animated close retargets once before deferred flush')
  s.drainCallLater()
  assert.equal(s.heights[backKey], 93, 'deferred flush applies promoted front card height')
  assert.equal(retargetCalls, 2, 'deferred flush commits the promoted height in one move')
  s.finishLeaving()

  // Instant keyboard dismissal promotes the next card and jumps with it, then clears the jump flag.
  const n3 = s.fakeNotification(3, 'Third')
  s.admit(n3)
  const [topKey, nextKey] = s.toasts.rows.map(r => r.key)
  s.heights[topKey] = 93
  s.heights[nextKey] = 58
  s.widths[topKey] = 180
  s.widths[nextKey] = 180
  retargetCalls = 0
  s.closeToast(topKey, 'dismissed', true)
  assert.equal(reentrantReads, 0, 'instant dismissal never re-enters placements synchronously')
  s.drainCallLater()
  assert.equal(s.heights[nextKey], 93, 'instant dismissal applies promoted card height')
  assert.equal(s.t, 1, 'promoted card size jumps with the keyboard dismissal')
  assert.equal(s.jumpedSinceMove, false, 'jumpedSinceMove clears after flushing')
  assert.equal(retargetCalls, 0, 'instant dismissal does not start an animation for the promoted height')

  // A jump that queues no sizes still clears jumpedSinceMove via landed(), so a later resize animates.
  s.land()
  s.drainCallLater()
  assert.equal(s.jumpedSinceMove, false, 'landed() clears jumpedSinceMove even with no queued sizes')
  s.fresh = {}
  s.queueSize(nextKey, 210, 93)
  s.drainCallLater()
  assert.equal(s.widths[nextKey], 210)
  assert.equal(retargetCalls, 1, 'subsequent size change after a jump animates instead of jumping')

  // Sizes queued for a card on its way out must not move the deck.
  s.queueSize(nextKey, 240, 110)
  s.closeToast(nextKey, 'dismissed', false)
  const beforeLeavingFlush = retargetCalls
  s.drainCallLater()
  assert.equal(retargetCalls, beforeLeavingFlush, 'a queued size does not move the deck during departure')
}

{ // Ending a hover during dismissal still supplies the size if the card comes back.
  const s = newCapacityScope()
  Object.assign(s, { expanded: false, jumpedSinceMove: false, sceneRun: { running: false } })
  runIn(s, 'queueSize', 'flushSizes', 'applySizes')
  const note = s.fakeNotification(1, 'Compact toast')
  note.body = ''
  note.actions = []
  s.admit(note)
  const key = s.keyForOriginal(1)
  s.widths[key] = 256
  s.heights[key] = 58

  s.closeToast(key, 'dismissed')
  s.queueSize(key, 232, 58)
  s.drainCallLater()
  assert.equal(s.widths[key], 256, 'a departing card keeps its last drawn width')

  note.replace({ expireTimeout: 14000 })
  s.drainCallLater()
  assert.ok(!s.leaving[key], 'the replacement revives the card at the same key')
  assert.equal(s.widths[key], 232, 'the revived card uses its unhovered width')
}

{ // Dismissing by summary cancels held and queued cards as well as visible ones,
  // so an alert cleared while the deck is held open cannot appear after release.
  const s = newCapacityScope()
  s.admit(s.fakeNotification(1, 'Update needs your password', 2))
  s.pointerHolding = true
  const heldAlert = s.fakeNotification(2, 'Update needs your password', 2)
  heldAlert.body = 'Second copy while deck is open'
  s.handleNotification(heldAlert)
  s.pointerHolding = false
  const queuedAlert = s.fakeNotification(3, 'Update needs your password', 2)
  queuedAlert.body = 'Queued in Qt.callLater'
  s.handleNotification(queuedAlert)
  const unrelated = s.fakeNotification(4, 'Keep me')
  s.handleNotification(unrelated)

  assert.equal(s.dismissBySummary('Update needs your password'), true)
  s.finishLeaving()
  s.releaseHeld()
  s.drainCallLater()
  eq([s.toasts.count, s.liveCount(), s.held.length], [1, 1, 0])
  assert.equal(s.toasts.get(0).summary, 'Keep me')
  assert.equal(s.dismissBySummary('Update needs your password'), false)
}

{ // A progress step for a card the user closed does not bring it back.
  const step = { 'omarchy-progress': 40, 'omarchy-progress-update': true }
  assert.equal(Store.isOrphanedProgress(step, ''), true)
  assert.equal(Store.isOrphanedProgress(step, 'k'), false, 'a card still up takes the step')
  assert.equal(Store.isOrphanedProgress({ 'omarchy-progress': 0 }, ''), false, 'the first step makes the card')
  assert.equal(snap({ hints: step }).progress, 40)
  assert.equal(snap({ hints: {} }).progress, -1, 'the result takes the bar off')
}

// --------------------------------------------------------------- flood control
function withFloodClock(start, fn) {
  let clock = start
  const hadStoreDate = Object.prototype.hasOwnProperty.call(Store, 'Date')
  const prevStoreDate = Store.Date
  const fake = { now: () => clock }
  Store.Date = fake
  try {
    return fn({
      get now() { return clock },
      advance(ms) { clock += ms },
      scope() {
        const s = newCapacityScope()
        s.Date = fake
        s.floodBurst = 10
        return s
      },
    })
  } finally {
    if (hadStoreDate) Store.Date = prevStoreDate
    else delete Store.Date
  }
}

function newFloodedState(clk) {
  const s = clk.scope()
  const fakes = Array.from({ length: 13 }, (_, i) => s.fakeNotification(i + 1, 'Flood ' + (i + 1)))
  s.admit(...fakes)
  return { s, fakes }
}

{ // 1. floodAdmit worked sequence, clock going back, burst 1, and prune
  const b = {}
  const seq = []
  for (let i = 0; i < 12; i++) seq.push(Delivery.floodAdmit(b, 'k', 0, 10, 3000))
  for (const t of [2999, 3000, 5999, 6000, 6000, 36000]) seq.push(Delivery.floodAdmit(b, 'k', t, 10, 3000))
  assert.deepEqual(seq, [true, true, true, true, true, true, true, true, true, true, false, false, false, true, false, true, false, true])
  assert.deepEqual(plain(b), { k: { tokens: 9, at: 36000 } })

  const back = { k: { tokens: 0, at: 5000 } }
  assert.equal(Delivery.floodAdmit(back, 'k', 1000, 10, 3000), false)
  assert.deepEqual(plain(back), { k: { tokens: 0, at: 1000 } })

  const one = {}
  assert.equal(Delivery.floodAdmit(one, 'k', 0, 1, 3000), true)
  assert.deepEqual(plain(one), { k: { tokens: 0, at: 0 } })
  assert.equal(Delivery.floodAdmit(one, 'k', 0, 1, 3000), false)
  assert.deepEqual(plain(one), { k: { tokens: 0, at: 0 } })
  assert.equal(Delivery.floodAdmit(one, 'k', 2999, 1, 3000), false)
  assert.deepEqual(plain(one), { k: { tokens: 0, at: 0 } })
  assert.equal(Delivery.floodAdmit(one, 'k', 3000, 1, 3000), true)
  assert.deepEqual(plain(one), { k: { tokens: 0, at: 3000 } })

  const pruned = { a: { tokens: 0, at: 0 }, b: { tokens: 9, at: 0 } }
  assert.equal(Delivery.floodAdmit(pruned, 'c', 3000, 10, 3000), true)
  assert.deepEqual(plain(pruned), { a: { tokens: 0, at: 0 }, c: { tokens: 9, at: 3000 } })
}

{ // 2. floodAdmit off
  for (const [buckets, now, burst, refillMs] of [
    [{}, 0, 0, 3000],
    [{}, 0, 10, 0],
    [{}, NaN, 10, 3000],
    [null, 0, 10, 3000],
  ]) {
    for (let i = 0; i < 20; i++) assert.equal(Delivery.floodAdmit(buckets, 'k', now, burst, refillMs), true)
    if (buckets !== null) assert.deepEqual(plain(buckets), {})
  }
}

{ // 3. floodKey
  for (const [input, expected] of [
    [null, 'normal\n\n'],
    [undefined, 'normal\n\n'],
    [{}, 'normal\n\n'],
    [{ app: '   ', source: '\t' }, 'normal\n\n'],
    [{ app: ' Slack ', source: 'Slack', urgency: 1 }, 'normal\nslack\nslack'],
    [{ app: 'slack', source: 'slack', urgency: 2 }, 'critical\nslack\nslack'],
    [{ app: 'Google Chrome', source: 'app.slack.com' }, 'normal\ngoogle chrome\napp.slack.com'],
    [{ app: 'Google Chrome', source: '  Mail.Google.COM ' }, 'normal\ngoogle chrome\nmail.google.com'],
    [{ app: 'a', source: 'b' }, 'normal\na\nb'],
    [{ app: 'b', source: 'a' }, 'normal\nb\na'],
  ]) assert.equal(Delivery.floodKey(input), expected, JSON.stringify(input))
  assert.notEqual(Delivery.floodKey({ app: 'a', source: 'b' }), Delivery.floodKey({ app: 'b', source: 'a' }))
}

{ // 4. Excess is held back
  withFloodClock(1700000000000, clk => {
    const { s, fakes } = newFloodedState(clk)
    assert.equal(s.toasts.count, 11)
    const admittedRow = s.toasts.rows.find(r => r.summary === 'Flood 1')
    assert.ok(admittedRow)
    const summaryKey = s.floodSummaryKey({ app: 'Fixture', source: admittedRow.source, urgency: 1 })
    const summaryRows = s.toasts.rows.filter(r => r.key === summaryKey)
    assert.equal(summaryRows.length, 1)
    assert.equal(summaryRows[0].flood, 3)
    assert.equal(summaryRows[0].summary, '')
    assert.equal(admittedRow.ts, clk.now / 1000)
    assert.equal(summaryRows[0].ts, clk.now / 1000)
    const { placements } = Layout.compute(s.toasts.rows, { expanded: false })
    eq(s.toasts.rows.filter(r => placements[r.key].front).map(r => r.summary), ['', 'Flood 10'],
      'the summary does not cover the newest card of its sender')
    for (const f of fakes.slice(0, 10)) {
      assert.equal(f.tracked, true)
      assert.equal(f.dismissals, 0)
    }
    for (const f of fakes.slice(10)) assert.equal(f.closeAttempts, 1)
    const flooded = s.historyEntries.filter(e => e.closed_reason === 'flooded')
    assert.equal(flooded.length, 3)
    eq(flooded.map(e => e.summary), ['Flood 13', 'Flood 12', 'Flood 11'])
    assert.equal(s.liveEntries.length, 10)
    assert.ok(s.liveEntries.every(e => e.key !== summaryKey))
    eq(s.liveEntries.map(e => e.summary), fakes.slice(0, 10).map(f => f.summary))

    // Replayed from history, a flooded card still reaches its sender.
    let clicks = 0
    const clickable = s.fakeNotification(14, 'Flood 14')
    clickable.actions = [{ identifier: 'default', invoke: () => { clicks++; clickable.dismiss() } }]
    s.admit(clickable)
    assert.equal(clickable.closeAttempts, 0, 'a replayable flooded card stays open at its sender')
    s.replayHistory()
    s.drainCallLater()
    s.activate(s.toasts.rows.find(r => r.summary === 'Flood 14').key)
    assert.equal(clicks, 1)
  })
}

{ // 5. Per sender and per site
  withFloodClock(1700000000000, clk => {
    const { s } = newFloodedState(clk)
    const other = s.fakeNotification(20, 'From other')
    other.appName = 'Other'
    s.admit(other)
    assert.equal(s.toasts.count, 12)
    assert.equal(other.tracked, true)
    assert.ok(s.toasts.rows.some(r => r.summary === 'From other'))
    assert.equal(s.historyEntries.length, 3)

    const web = clk.scope()
    const siteFake = (id, site, summary) => Object.assign(web.fakeNotification(id, summary), {
      appName: 'Google Chrome',
      body: '<a href="https://' + site + '/">' + site + '</a>\n\nMessage ' + id,
    })
    web.admit(...Array.from({ length: 11 }, (_, i) => siteFake(i + 1, 'app.slack.com', 'Slack ' + (i + 1))))
    assert.equal(web.toasts.count, 11)
    const slackSummaryKey = web.floodSummaryKey({ app: 'Google Chrome', source: 'app.slack.com', urgency: 1 })
    const slackSummary = web.toasts.rows.find(r => r.key === slackSummaryKey)
    assert.equal(slackSummary.flood, 1)
    assert.equal(slackSummary.summary, '')
    assert.equal(web.historyEntries.filter(e => e.closed_reason === 'flooded').length, 1)

    const mail = siteFake(20, 'mail.google.com', 'Gmail 1')
    web.admit(mail)
    assert.equal(web.toasts.count, 12)
    assert.equal(mail.tracked, true)
    assert.ok(web.toasts.rows.some(r => r.summary === 'Gmail 1'))
    assert.equal(web.historyEntries.length, 1)
  })
}

{ // 6. Critical has its own allowance
  withFloodClock(1700000000000, clk => {
    const { s } = newFloodedState(clk)
    const normSummaryKey = s.floodSummaryKey({ app: 'Fixture', source: 'Fixture', urgency: 1 })
    const critSummaryKey = s.floodSummaryKey({ app: 'Fixture', source: 'Fixture', urgency: 2 })
    assert.notEqual(critSummaryKey, normSummaryKey)

    const firstCrit = s.fakeNotification(20, 'Crit 1', 2)
    s.admit(firstCrit)
    assert.equal(firstCrit.tracked, true)
    assert.equal(s.toasts.count, 12)

    for (let i = 2; i <= 10; i++) s.admit(s.fakeNotification(20 + i, 'Crit ' + i, 2))
    assert.equal(s.toasts.count, 21)

    const eleventh = s.fakeNotification(40, 'Crit 11', 2)
    s.admit(eleventh)
    assert.equal(eleventh.closeAttempts, 1)
    assert.equal(s.toasts.count, 22)
    const critSummary = s.toasts.rows.find(r => r.key === critSummaryKey)
    assert.ok(critSummary)
    assert.equal(critSummary.flood, 1)
    assert.equal(critSummary.summary, '')
    assert.equal(critSummary.urgency, 1)
    const normSummary = s.toasts.rows.find(r => r.key === normSummaryKey)
    assert.equal(normSummary.flood, 3)
    assert.equal(normSummary.summary, '')
    assert.equal(s.historyEntries.filter(e => e.closed_reason === 'flooded').length, 4)
  })
}

{ // 7. Updates and copies are free
  withFloodClock(1700000000000, clk => {
    for (const initial of [10, 9]) {
      // (a) replaces_id update
      const s = clk.scope()
      const fakes = Array.from({ length: initial }, (_, i) => s.fakeNotification(i + 1, 'Msg ' + (i + 1)))
      s.admit(...fakes)
      const first = fakes[0]
      const firstKey = s.keyForOriginal(first.id)
      const summaryKey = s.floodSummaryKey({ app: 'Fixture', source: 'Fixture', urgency: 1 })
      first.replace({ body: 'edited' })
      s.drainCallLater()
      assert.equal(s.toasts.count, initial)
      assert.equal(s.toasts.get(s.rowIndexFor(firstKey)).body, 'edited')
      assert.equal(first.tracked, true)
      assert.equal(s.rowIndexFor(summaryKey), -1)
      assert.equal(s.historyEntries.filter(e => e.closed_reason === 'flooded').length, 0)
      if (initial === 9) {
        const tenth = s.fakeNotification(50, 'Tenth')
        s.admit(tenth)
        assert.equal(tenth.tracked, true)
        assert.equal(s.toasts.count, 10)
        const eleventh = s.fakeNotification(51, 'Eleventh')
        s.admit(eleventh)
        assert.equal(eleventh.closeAttempts, 1)
        assert.equal(s.toasts.count, 11)
        const summaryRow = s.toasts.rows.find(r => r.key === summaryKey)
        assert.equal(summaryRow.flood, 1)
        assert.equal(summaryRow.summary, '')
      }

      // (b) word-for-word duplicate copy
      const d = clk.scope()
      const dupes = Array.from({ length: initial }, (_, i) => d.fakeNotification(i + 1, 'Msg ' + (i + 1)))
      d.admit(...dupes)
      const orig = dupes[0]
      const origKey = d.keyForOriginal(orig.id)
      const dupSummaryKey = d.floodSummaryKey({ app: 'Fixture', source: 'Fixture', urgency: 1 })
      const copy = Object.assign(d.fakeNotification(40, orig.summary), {
        body: orig.body, appName: orig.appName, actions: orig.actions.slice(),
      })
      d.admit(copy)
      assert.equal(d.toasts.count, initial)
      assert.equal(orig.tracked, false)
      assert.equal(orig.dismissals, 1)
      assert.equal(copy.tracked, true)
      assert.equal(d.refs[origKey], copy)
      assert.equal(d.rowIndexFor(dupSummaryKey), -1)
      assert.equal(d.historyEntries.filter(e => e.closed_reason === 'flooded').length, 0)
      if (initial === 9) {
        const tenth = d.fakeNotification(50, 'Tenth')
        d.admit(tenth)
        assert.equal(tenth.tracked, true)
        assert.equal(d.toasts.count, 10)
        const eleventh = d.fakeNotification(51, 'Eleventh')
        d.admit(eleventh)
        assert.equal(eleventh.closeAttempts, 1)
        assert.equal(d.toasts.count, 11)
        const dupSummary = d.toasts.rows.find(r => r.key === dupSummaryKey)
        assert.equal(dupSummary.flood, 1)
        assert.equal(dupSummary.summary, '')
      }
    }

    // (c) card not yet inserted: update before drain, and copy before drain
    {
      const s = clk.scope()
      s.admit(...Array.from({ length: 9 }, (_, i) => s.fakeNotification(i + 1, 'Msg ' + (i + 1))))
      const tenth = s.fakeNotification(10, 'Pending')
      const summaryKey = s.floodSummaryKey({ app: 'Fixture', source: 'Fixture', urgency: 1 })
      s.handleNotification(tenth)
      tenth.replace({ body: 'edited' })
      s.drainCallLater()
      assert.equal(s.toasts.count, 10)
      assert.equal(s.toasts.get(s.rowIndexFor(s.keyForOriginal(10))).body, 'edited')
      assert.equal(tenth.tracked, true)
      assert.equal(s.rowIndexFor(summaryKey), -1)
      assert.equal(s.historyEntries.filter(e => e.closed_reason === 'flooded').length, 0)
      const extra = s.fakeNotification(11, 'Extra')
      s.admit(extra)
      assert.equal(extra.closeAttempts, 1)
      const summaryRow = s.toasts.rows.find(r => r.key === summaryKey)
      assert.equal(summaryRow.flood, 1)
      assert.equal(summaryRow.summary, '')
    }
    {
      const s = clk.scope()
      s.admit(...Array.from({ length: 9 }, (_, i) => s.fakeNotification(i + 1, 'Msg ' + (i + 1))))
      const tenth = s.fakeNotification(10, 'Pending')
      const copy = Object.assign(s.fakeNotification(11, tenth.summary), {
        body: tenth.body, appName: tenth.appName, actions: tenth.actions.slice(),
      })
      const summaryKey = s.floodSummaryKey({ app: 'Fixture', source: 'Fixture', urgency: 1 })
      s.handleNotification(tenth)
      const tenthKey = s.keyForOriginal(10)
      s.handleNotification(copy)
      s.drainCallLater()
      assert.equal(s.toasts.count, 10)
      assert.equal(copy.tracked, true)
      assert.equal(tenth.tracked, false)
      assert.equal(s.refs[tenthKey], copy)
      assert.equal(s.rowIndexFor(summaryKey), -1)
      assert.equal(s.historyEntries.filter(e => e.closed_reason === 'flooded').length, 0)
      const extra = s.fakeNotification(12, 'Extra')
      s.admit(extra)
      assert.equal(extra.closeAttempts, 1)
      const summaryRow = s.toasts.rows.find(r => r.key === summaryKey)
      assert.equal(summaryRow.flood, 1)
      assert.equal(summaryRow.summary, '')
    }
  })
}

{ // 8. A verification code is free
  withFloodClock(1700000000000, clk => {
    const s = clk.scope()
    s.admit(...Array.from({ length: 9 }, (_, i) => s.fakeNotification(i + 1, 'Msg ' + (i + 1))))
    const bucketsBefore = plain(s.floodBuckets)
    const code1 = Object.assign(s.fakeNotification(20, 'Sign in'), { body: 'Your verification code is 938271' })
    s.admit(code1)
    assert.equal(s.toasts.count, 10)
    const code1Row = s.toasts.rows.find(r => r.summary === 'Sign in')
    assert.equal(code1Row.code, '938271')
    assert.deepEqual(plain(s.floodBuckets), bucketsBefore)

    const code2 = Object.assign(s.fakeNotification(21, 'Critical sign in', 2), { body: 'Your verification code is 938271' })
    s.admit(code2)
    assert.equal(s.toasts.count, 11)
    const code2Row = s.toasts.rows.find(r => r.summary === 'Critical sign in')
    assert.equal(code2Row.code, '938271')
    assert.notEqual(code2Row.key, code1Row.key)
    assert.deepEqual(plain(s.floodBuckets), bucketsBefore)
    assert.ok(!Object.keys(s.floodBuckets).some(k => k.startsWith('critical\n')))

    const tenth = s.fakeNotification(22, 'Tenth ordinary')
    s.admit(tenth)
    assert.equal(tenth.tracked, true)
    assert.equal(s.toasts.count, 12)
    const eleventh = s.fakeNotification(23, 'Eleventh ordinary')
    s.admit(eleventh)
    assert.equal(eleventh.closeAttempts, 1)
    assert.equal(s.toasts.count, 13)
    const summaryKey = s.floodSummaryKey({ app: 'Fixture', source: 'Fixture', urgency: 1 })
    const summaryRow = s.toasts.rows.find(r => r.key === summaryKey)
    assert.equal(summaryRow.flood, 1)
    assert.equal(summaryRow.summary, '')

    // Also with no token left (ten admissions)
    const empty = clk.scope()
    empty.admit(...Array.from({ length: 10 }, (_, i) => empty.fakeNotification(i + 1, 'Msg ' + (i + 1))))
    const otp = Object.assign(empty.fakeNotification(30, 'Late code'), { body: 'Your verification code is 938271' })
    empty.admit(otp)
    assert.equal(empty.toasts.count, 11)
    assert.equal(empty.toasts.rows.find(r => r.summary === 'Late code').code, '938271')
    assert.equal(empty.historyEntries.filter(e => e.closed_reason === 'flooded').length, 0)
  })
}

{ // 8b. The summary card is not a dedupe target
  withFloodClock(1700000000000, clk => {
    const { s } = newFloodedState(clk)
    const summaryKey = s.floodSummaryKey({ app: 'Fixture', source: 'Fixture', urgency: 1 })
    const mimic = Object.assign(s.fakeNotification(30, ''), { body: '', actions: [] })
    s.admit(mimic)
    const summaryRow = s.toasts.rows.find(r => r.key === summaryKey)
    assert.equal(summaryRow.flood, 4)
    assert.equal(summaryRow.summary, '')
    assert.equal(s.refs[summaryKey], undefined)
    assert.ok(s.liveEntries.every(e => e.key !== summaryKey))
    assert.equal(mimic.closeAttempts, 1)
  })
}

{ // 9. Refill and recount
  withFloodClock(1700000000000, clk => {
    const { s } = newFloodedState(clk)
    const summaryKey = s.floodSummaryKey({ app: 'Fixture', source: 'Fixture', urgency: 1 })

    clk.advance(3000)
    const refilled = s.fakeNotification(20, 'Refilled')
    const excess4 = s.fakeNotification(21, 'Excess 4')
    s.admit(refilled, excess4)
    assert.equal(refilled.tracked, true)
    assert.equal(excess4.closeAttempts, 1)
    assert.equal(s.toasts.count, 12)
    let summaryRow = s.toasts.rows.find(r => r.key === summaryKey)
    assert.equal(summaryRow.flood, 4)
    assert.equal(summaryRow.summary, '')

    // Dismiss without instant: excess arriving while leaving does not revive it.
    s.snapshot = () => ({ [summaryKey]: { y: 0, scale: 1, opacity: 1, height: 58 } })
    s.closeToast(summaryKey, 'dismissed')
    assert.equal(s.leaving[summaryKey], 'dismissed')
    const whileLeaving = s.fakeNotification(22, 'While leaving')
    s.admit(whileLeaving)
    assert.equal(s.leaving[summaryKey], 'dismissed')
    summaryRow = s.toasts.rows.find(r => r.key === summaryKey)
    assert.equal(summaryRow.flood, 4)
    assert.equal(summaryRow.summary, '')
    assert.ok(s.historyEntries.some(e => e.summary === 'While leaving' && e.closed_reason === 'flooded'))

    // Finish departure, then next excess starts a new summary card at 1.
    s.finishDeparted(clk.now + 1000)
    assert.equal(s.rowIndexFor(summaryKey), -1)
    assert.equal(s.liveKeys[summaryKey], undefined)
    assert.ok(s.historyEntries.every(e => e.key !== summaryKey))
    const afterGone = s.fakeNotification(23, 'After gone')
    s.admit(afterGone)
    summaryRow = s.toasts.rows.find(r => r.key === summaryKey)
    assert.equal(summaryRow.flood, 1)
    assert.equal(summaryRow.summary, '')

    // Repeat leaving check with instant flag before draining.
    s.closeToast(summaryKey, 'dismissed', true)
    assert.equal(s.leaving[summaryKey], 'dismissed')
    const duringInstant = s.fakeNotification(24, 'During instant')
    s.handleNotification(duringInstant)
    assert.equal(s.leaving[summaryKey], 'dismissed')
    summaryRow = s.toasts.rows.find(r => r.key === summaryKey)
    assert.equal(summaryRow.flood, 1)
    assert.equal(summaryRow.summary, '')
    assert.ok(s.historyEntries.some(e => e.summary === 'During instant' && e.closed_reason === 'flooded'))
    s.drainCallLater()
    assert.equal(s.rowIndexFor(summaryKey), -1)
    assert.equal(s.liveKeys[summaryKey], undefined)
    assert.ok(s.historyEntries.every(e => e.key !== summaryKey))
    s.admit(s.fakeNotification(25, 'Restarted after instant'))
    summaryRow = s.toasts.rows.find(r => r.key === summaryKey)
    assert.equal(summaryRow.flood, 1)
    assert.equal(summaryRow.summary, '')

    // Other order (excess queued before dismiss), for both instant=false and instant=true.
    for (const instant of [false, true]) {
      const { s: q } = newFloodedState(clk)
      const qKey = q.floodSummaryKey({ app: 'Fixture', source: 'Fixture', urgency: 1 })
      if (!instant) q.snapshot = () => ({ [qKey]: { y: 0, scale: 1, opacity: 1, height: 58 } })
      q.handleNotification(q.fakeNotification(30, 'Queued before dismiss'))
      q.closeToast(qKey, 'dismissed', instant)
      q.drainCallLater()
      if (!instant) q.finishDeparted(clk.now + 1000)
      assert.equal(q.rowIndexFor(qKey), -1)
      assert.equal(q.liveKeys[qKey], undefined)
      assert.equal(q.leaving[qKey], undefined)
      assert.ok(q.historyEntries.every(e => e.key !== qKey))
      assert.ok(q.historyEntries.every(e => e.closed_reason === 'flooded'))
      q.admit(q.fakeNotification(31, 'Fresh after queued dismiss'))
      const qSummary = q.toasts.rows.find(r => r.key === qKey)
      assert.equal(qSummary.flood, 1)
      assert.equal(qSummary.summary, '')
    }
  })
}

{ // 10. Ephemeral excess leaves no trace
  withFloodClock(1700000000000, clk => {
    for (const form of [
      { appName: 'notify-send' },
      { appName: 'omarchy-action' },
      { appName: 'Fixture', hints: { transient: true } },
    ]) {
      const s = clk.scope()
      const fakes = Array.from({ length: 13 }, (_, i) => Object.assign(s.fakeNotification(i + 1, 'Eph ' + (i + 1)), form))
      s.admit(...fakes)
      assert.equal(s.toasts.count, 11, form.appName)
      const summaryKey = s.floodSummaryKey({ app: form.appName, source: form.appName, urgency: 1 })
      const summaryRow = s.toasts.rows.find(r => r.key === summaryKey)
      assert.equal(summaryRow.flood, 3, form.appName)
      assert.equal(summaryRow.summary, '', form.appName)
      assert.equal(s.historyEntries.filter(e => e.closed_reason === 'flooded').length, 0, form.appName)
    }
  })
}

{ // 11. Quiet spends nothing
  withFloodClock(1700000000000, clk => {
    const dnd = clk.scope()
    dnd.doNotDisturb = true
    dnd.admit(...Array.from({ length: 13 }, (_, i) => dnd.fakeNotification(i + 1, 'Dnd ' + (i + 1))))
    assert.equal(dnd.toasts.count, 0)
    assert.equal(dnd.historyEntries.filter(e => e.closed_reason === 'silenced').length, 13)
    assert.equal(dnd.historyEntries.filter(e => e.closed_reason === 'flooded').length, 0)
    assert.deepEqual(plain(dnd.floodBuckets), {})
    dnd.doNotDisturb = false
    dnd.admit(...Array.from({ length: 10 }, (_, i) => dnd.fakeNotification(30 + i, 'After dnd ' + (i + 1))))
    assert.equal(dnd.toasts.count, 10)

    const fsScope = clk.scope()
    const game = { lastIpcObject: { fullscreen: 2, class: 'steam_app_31' } }
    fsScope.Quickshell.screens = [{ name: 'fixture-display',
      monitor: { activeWorkspace: { hasFullscreen: true, toplevels: { values: [game] } } } }]
    fsScope.admit(...Array.from({ length: 13 }, (_, i) => fsScope.fakeNotification(i + 1, 'Fs ' + (i + 1))))
    assert.equal(fsScope.toasts.count, 0)
    assert.equal(fsScope.historyEntries.filter(e => e.closed_reason === 'fullscreen').length, 13)
    assert.equal(fsScope.historyEntries.filter(e => e.closed_reason === 'flooded').length, 0)
    assert.deepEqual(plain(fsScope.floodBuckets), {})
  })
}

{ // 12. Capacity comes first
  withFloodClock(1700000000000, clk => {
    const s = clk.scope()
    s.maxLiveNotifications = 10
    s.admit(...Array.from({ length: 10 }, (_, i) => s.fakeNotification(i + 1, 'Cap ' + (i + 1))))
    const eleventh = s.fakeNotification(11, 'Cap 11')
    s.admit(eleventh)
    assert.equal(eleventh.tracked, false)
    assert.equal(s.toasts.count, 10)
    const summaryKey = s.floodSummaryKey({ app: 'Fixture', source: 'Fixture', urgency: 1 })
    assert.equal(s.rowIndexFor(summaryKey), -1)
    assert.equal(s.historyEntries.filter(e => e.closed_reason === 'flooded').length, 0)
    assert.equal(s.floodCounts[summaryKey], undefined)
  })
}

{ // 13. the count is data and the card translates it
  withFloodClock(1700000000000, clk => {
    const { s } = newFloodedState(clk)
    const summaryKey = s.floodSummaryKey({ app: 'Fixture', source: 'Fixture', urgency: 1 })
    const summaryRow = s.toasts.rows.find(r => r.key === summaryKey)
    assert.equal(summaryRow.flood, 3)
    assert.equal(summaryRow.summary, '')
    assert.ok(!('flood' in Store.persistable(summaryRow)))
    assert.equal(Store.normalise({ flood: 'x' }).flood, 0)
    assert.equal(Store.normalise({}).flood, 0)
  })

  const toast = fs.readFileSync(load.dir + '/Toast.qml', 'utf8')
  let lang = 'en'
  const scope = {
    card: { row: { flood: 3, summary: '' }, redacted: false },
    I18n: {
      tn: (key, n) => ({ arg: v => lang + ':' + key + ':' + v }),
      t: key => lang + ':' + key,
      formatNumber: n => '#' + n,
    },
  }
  vm.createContext(scope)
  vm.runInContext(fn('headline', toast), scope)
  assert.equal(scope.headline(), 'en:notifications.flooded:#3')
  lang = 'da'
  assert.equal(scope.headline(), 'da:notifications.flooded:#3')
  scope.card = { row: { flood: 0, summary: 'Hello' }, redacted: false }
  assert.equal(scope.headline(), 'Hello')
  lang = 'en'
  scope.card = { row: { flood: 3, summary: '' }, redacted: true }
  assert.equal(scope.headline(), 'en:notifications.redactedSummary')
  scope.card = { row: { summary: 'Stored summary' }, redacted: false }
  assert.equal(scope.headline(), 'Stored summary')
}

{ // 14. a new summary card waits while the deck is held
  withFloodClock(1700000000000, clk => {
    const s = clk.scope()
    s.admit(...Array.from({ length: 10 }, (_, i) => s.fakeNotification(i + 1, 'Held ' + (i + 1))))
    assert.equal(s.toasts.count, 10)
    const summaryKey = s.floodSummaryKey({ app: 'Fixture', source: 'Fixture', urgency: 1 })

    s.pointerHolding = true
    s.admit(s.fakeNotification(11, 'Excess 1'))
    assert.equal(s.toasts.count, 10)
    assert.equal(s.held.filter(k => k === summaryKey).length, 1)
    assert.equal(s.liveKeys[summaryKey].row.flood, 1)
    assert.ok(s.historyEntries.some(e => e.summary === 'Excess 1' && e.closed_reason === 'flooded'))

    s.admit(s.fakeNotification(12, 'Excess 2'))
    assert.equal(s.toasts.count, 10)
    assert.equal(s.held.filter(k => k === summaryKey).length, 1)
    assert.equal(s.liveKeys[summaryKey].row.flood, 2)
    assert.ok(s.historyEntries.some(e => e.summary === 'Excess 2' && e.closed_reason === 'flooded'))

    s.pointerHolding = false
    s.releaseHeld()
    s.drainCallLater()
    assert.equal(s.toasts.count, 11)
    const summaryRow = s.toasts.rows.find(r => r.key === summaryKey)
    assert.equal(summaryRow.flood, 2)
    assert.equal(summaryRow.summary, '')
    assert.equal(s.held.length, 0)
  })
}

{ // 15. a summary card on screen updates in place while the deck is held
  withFloodClock(1700000000000, clk => {
    const { s } = newFloodedState(clk)
    const summaryKey = s.floodSummaryKey({ app: 'Fixture', source: 'Fixture', urgency: 1 })
    assert.equal(s.toasts.rows.find(r => r.key === summaryKey).flood, 3)

    s.pointerHolding = true
    s.admit(s.fakeNotification(20, 'Excess on screen'))
    assert.equal(s.toasts.count, 11)
    const summaryRow = s.toasts.rows.find(r => r.key === summaryKey)
    assert.equal(summaryRow.flood, 4)
    assert.equal(summaryRow.summary, '')
    assert.ok(!s.held.includes(summaryKey))
  })
}

{ // 16. dismissBySummary matches visible and held flood summary cards by their translated headline
  withFloodClock(1700000000000, clk => {
    const { s } = newFloodedState(clk)
    const summaryKey = s.floodSummaryKey({ app: 'Fixture', source: 'Fixture', urgency: 1 })
    assert.ok(s.toasts.rows.some(r => r.key === summaryKey))

    assert.equal(s.dismissBySummary('notifications.flooded:3:3'), true)
    s.finishLeaving()
    s.drainCallLater()
    assert.ok(!s.toasts.rows.some(r => r.key === summaryKey))
    assert.equal(s.dismissBySummary('notifications.flooded'), false)
  })

  withFloodClock(1700000000000, clk => {
    const s = clk.scope()
    s.admit(...Array.from({ length: 10 }, (_, i) => s.fakeNotification(i + 1, 'Held ' + (i + 1))))
    const summaryKey = s.floodSummaryKey({ app: 'Fixture', source: 'Fixture', urgency: 1 })

    s.pointerHolding = true
    s.admit(s.fakeNotification(11, 'Excess held'))
    assert.equal(s.liveKeys[summaryKey].row.flood, 1)

    assert.equal(s.dismissBySummary('notifications.flooded:1:1'), true)
    s.finishLeaving()
    s.pointerHolding = false
    s.releaseHeld()
    s.drainCallLater()
    assert.ok(!s.toasts.rows.some(r => r.key === summaryKey))
  })
}

console.log('notification logic: passed')
