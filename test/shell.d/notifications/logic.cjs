// The notification plugin's pure JS modules, plus the service's own functions
// lifted out of Service.qml and run against a fake ListModel and fake senders.
const assert = require('node:assert/strict'), fs = require('node:fs'), vm = require('node:vm')
const { URL } = require('node:url')
const load = require('./loader.cjs')
const S = load('Security'), M = load('Markup'), D = load('Detect'), Store = load('Store')
const Layout = load('Layout'), Delivery = load('Delivery'), Icons = load('Icons'), Gesture = load('Gesture')
const snap = (n, key = 'k') => Store.snapshot(n, key, { Normal: 1 })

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
  const s = runIn({ pointerIn: false, keyboardMode: false, swipeLive: false }, 'showActions')
  assert.equal(s.showActions(true, true, false), true)
  s.keyboardMode = true
  assert.equal(s.showActions(true, true, false), false)
  assert.equal(s.showActions(false, true, true), true)
  // A card dragged past the deck's edge keeps its buttons, as under the pointer.
  s.keyboardMode = false
  s.swipeLive = true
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
  'nextKey', 'rowIndexFor', 'keyForOriginal', 'keyForDuplicate', 'handleNotification', 'notify', 'deliver', 'watchNotification', 'showRow', 'release', 'closeToast',
  'closeToasts', 'unmarkLeaving', 'finishDeparted', 'newestLive', 'finishLeaving', 'finishClose', 'clearAll', 'dismissNewest', 'dismissBySummary', 'releaseHeld', 'restoreRows', 'actionsOf', 'senderActions', 'dismissOne',
  'deedsFor', 'runDeed', 'invokeAction', 'invokeSenderAction', 'actOnNewest', 'act', 'clickable', 'activate', 'openWindows', 'windowForPid', 'focusWindow',
  'actionCloses',
  'storePut', 'storeClose', 'storeDrop', 'storeRecord', 'saveSoon', 'loadLive']

function newCapacityScope() {
  const toasts = { rows: [],
    get count() { return this.rows.length },
    get(i) { return this.rows[i] },
    insert(i, row) { this.rows.splice(i, 0, { ...row }) },
    setProperty(i, role, value) { this.rows[i][role] = value },
    remove(i) { this.rows.splice(i, 1); if (this.rows.length === 0) s.deckDisplayName = '' } }
  const later = []
  const s = {
    toasts, refs: {}, refsRevision: 0, keySeed: 0, liveKeys: Object.create(null),
    maxLiveNotifications: 100, heights: {}, widths: {}, fresh: {}, leaving: {}, departures: {}, flung: {}, layoutRevision: 0,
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
    lowDuration: 5000, normalDuration: 8000, maxDuration: 30000,
    Security: S, Delivery, Store, Markup: M,
    NotificationUrgency: { Critical: 2, Normal: 1, Low: 0 },
    Qt: { callLater: f => later.push(f),
      md5: value => require('node:crypto').createHash('md5').update(value).digest('hex') },
    Style: { space: n => n, duration: n => n },
    departureDeadline: { running: false, start() {}, restart() {} },
    holding: () => s.pointerHolding === true,
    snapshot: () => ({}), deckHeight: 0, retarget: () => {}, land: () => {}, layout: { placements: {} },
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
  assert.equal(s.actionCloses(key), false, 'a resident card\'s button must not guard the spot for its own next click')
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

{ // A sender's button guards the spot for the next click only when it closes its card.
  for (const resident of [false, true]) {
    const s = newCapacityScope()
    runIn(s, 'notePointerClose', 'guardedAt', 'pointerGuarded', 'actionClicked')
    Object.assign(s, { Gesture, clickGuard: 450, clickGuardRadius: 24, layout: { placements: {}, width: 380 },
      lastPointerClose: null, hoverX: 300, hoverY: 40, stopKeyboard: () => {} })
    const notice = s.fakeNotification(2, resident ? 'Confirm agent action' : 'Build finished')
    if (resident) notice.hints = { resident: true }
    notice.actions = [{ identifier: 'go', text: 'Go', invoke: () => {} }]
    s.admit(notice)
    const key = s.keyForOriginal(2)
    s.actionClicked(key, 'go')
    if (resident) {
      assert.equal(s.lastPointerClose, null, 'a resident card stays up, so its button leaves the next click there unguarded')
      assert.ok(!s.leaving[key], 'and the card stays')
    } else {
      assert.ok(s.pointerGuarded(), 'a button that closes its card guards the spot')
      assert.ok(s.leaving[key], 'and the card leaves')
    }
  }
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

{ // Visible replacements keep their position and expose only the latest sender's actions.
  const s = newCapacityScope()
  const updated = s.fakeNotification(1, 'Original')
  s.handleNotification(updated)
  for (let i = 2; i <= 100; i++) s.handleNotification(s.fakeNotification(i))
  s.drainCallLater()
  const key = s.keyForOriginal(1), index = s.rowIndexFor(key)
  s.pointerHolding = true
  updated.replace({ summary: 'Updated', actions: [{ identifier: 'open', text: 'Updated' }] })
  updated.replace({ summary: 'Same object latest', body: 'Latest body', expireTimeout: 12345 })
  s.drainCallLater()
  assert.equal(s.rowIndexFor(key), index)
  assert.equal(s.toasts.get(index).summary, 'Same object latest')
  assert.equal(s.toasts.get(index).body, 'Latest body')
  assert.equal(s.toasts.get(index).duration, 12345)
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

{ // Non-text updates refresh the snapshot too: urgency, and the sender-pid hint.
  const s = newCapacityScope()
  const n = s.fakeNotification(1, 'Unchanged text')
  s.admit(n)
  n.replace({ urgency: 2 })
  s.drainCallLater()
  assert.equal(s.toasts.get(0).urgency, 2)
  assert.equal(s.toasts.get(0).duration, 0)
  n.replace({ hints: { 'sender-pid': 1234 } })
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

// ------------------------------------------------------------------ pointer
{ // A point lands on the card going there, the front one where a stack
  // overlaps, and never on one leaving or hidden behind the front.
  const places = {
    front: { y: 0, height: 60, width: 380, z: 1000 },
    behind: { y: 10, height: 60, width: 380, z: 999 },
    hidden: { y: 20, height: 60, width: 380, z: 998, hidden: true },
    narrow: { y: 100, height: 40, width: 200, z: 1000 },
    gone: { y: 160, height: 60, width: 380, z: 1000, leaving: true },
  }
  const at = (x, y) => Gesture.keyAt(places, x, y, 380, 58, 380)
  assert.equal(at(300, 30), 'front')
  assert.equal(at(300, 65), 'behind', 'the peek under a stack is the card behind')
  assert.equal(at(300, 75), '', 'a hidden card takes nothing')
  assert.equal(at(300, 120), 'narrow')
  assert.equal(at(100, 120), '', 'a narrow card hangs from the right edge')
  assert.equal(at(300, 180), '', 'a leaving card takes nothing')
  assert.equal(at(300, 85), '', 'the gap between cards is nobody\'s')
}

{ // The close corner runs from just before the face to the card's top and
  // trailing edges, and mirrors with the card.
  const face = { x: 340, y: 6, width: 26, height: 26 }
  const zone = Gesture.closeZone(face, 380, 8, false)
  assert.deepEqual({ ...zone }, { left: 332, top: 0, right: 380, bottom: 40 })
  assert.ok(Gesture.inZone(zone, 379, 0), 'the very corner closes')
  assert.ok(Gesture.inZone(zone, 333, 39))
  assert.ok(!Gesture.inZone(zone, 331, 10), 'the headline beside it does not')
  assert.ok(!Gesture.inZone(zone, 360, 41), 'nor the card under it')
  const mirrored = Gesture.closeZone({ x: 14, y: 6, width: 26, height: 26 }, 380, 8, true)
  assert.deepEqual({ ...mirrored }, { left: 0, top: 0, right: 48, bottom: 40 })
  assert.equal(Gesture.closeZone(null, 380, 8, false), null)
  assert.ok(!Gesture.inZone(null, 0, 0))
}

{ // A swipe goes toward the edge freely and gives only a little the other way.
  assert.equal(Gesture.resist(120), 120)
  assert.ok(Gesture.resist(-10) < 0 && Gesture.resist(-10) > -10)
  assert.ok(Gesture.resist(-10000) > -24.001, 'the wrong way stops short')
  // Speed comes from the last stretch only, and a held pointer has none.
  const samples = [{ t: 0, x: 0 }, { t: 50, x: 10 }, { t: 100, x: 60 }, { t: 150, x: 110 }]
  assert.equal(Gesture.velocity(samples, 150), 1000)
  assert.equal(Gesture.velocity(samples, 400), 0, 'held still before letting go')
  assert.equal(Gesture.velocity([{ t: 0, x: 0 }], 0), 0)
  assert.equal(Gesture.velocity([{ t: 0, x: 0 }, { t: 1, x: 12 }], 1), 0, 'one event a millisecond after the press is no flick')
  let kept = []
  for (let t = 0; t <= 500; t += 10) kept = Gesture.keepSamples(kept, { t, x: t })
  assert.ok(kept.length <= 13 && kept[kept.length - 1].t === 500, 'only the recent stretch is kept')
  assert.equal(Gesture.velocity(kept, 500), 1000)
  // Thrown far enough out or flicked outward; neither a slow nudge nor a
  // flick the wrong way.
  assert.ok(Gesture.thrown(152, 0, 380))
  assert.ok(!Gesture.thrown(140, 100, 380))
  assert.ok(Gesture.thrown(20, 900, 380))
  assert.ok(!Gesture.thrown(8, 900, 380), 'a twitch is not a flick')
  assert.ok(!Gesture.thrown(-120, -2000, 380))
  // Grabbed near the screen edge, most of the way there is far enough.
  assert.ok(Gesture.thrown(45, 0, 380, 60))
  assert.ok(!Gesture.thrown(20, 0, 380, 10), 'never less than the floor')
  assert.ok(!Gesture.thrown(100, 0, 0))
  // A card on its way out fades with the distance, gone where a toss ends.
  assert.equal(Gesture.thrownBottom({ a: { y: 0, height: 60 }, b: { y: 66, height: 60 } }, { b: { vx: 900 } }), 126,
    'a thrown bottom card keeps the room it is drawn in')
  assert.equal(Gesture.thrownBottom({ a: { y: 66, height: 60 } }, {}), 0, 'a card closed any other way rises away instead')
  assert.equal(Gesture.fadeFor(0, 412), 1)
  assert.equal(Gesture.fadeFor(-20, 412), 1, 'pulled the wrong way, it stays whole')
  assert.equal(Gesture.fadeFor(206, 412), 0.5)
  assert.equal(Gesture.fadeFor(412, 412), 0)
  assert.equal(Gesture.fadeFor(900, 412), 0)
}

{ // Thrown, it leaves at the speed it was let go: a hard throw goes quicker
  // than a soft one, both within bounds.
  const hard = Gesture.tossPlan(100, 3000, 412)
  const soft = Gesture.tossPlan(100, 600, 412)
  assert.equal(hard.x, 412)
  assert.ok(hard.duration < soft.duration)
  assert.ok(hard.duration >= 160 && soft.duration <= 280)
  assert.ok(Math.abs(hard.duration - 2000 * 312 / 3000) < 0.001, 'starts at the speed it was let go')
  assert.equal(Object.keys(hard).sort().join(), 'duration,x', 'sideways only')
  assert.equal(Gesture.tossPlan(100, 3000, 412, () => 0).duration, 0, 'reduced motion: gone at once')
  assert.equal(Gesture.tossPlan(500, 3000, 412).x, 500, 'already past the edge')
  // Clearly sideways scrolling is a swipe; down, or diagonal, is not.
  assert.ok(Gesture.sideways(10, 2))
  assert.ok(!Gesture.sideways(10, 9))
  assert.ok(!Gesture.sideways(0, 0))
  assert.ok(!Gesture.sideways(0, 12))
}

{ // Within a moment of the pointer closing a card, a click at the same spot
  // is guarded; elsewhere or later it is not.
  const last = { x: 100, y: 20, at: 1000 }
  assert.ok(Gesture.guarded(last, 110, 25, 1300, 450, 24))
  assert.ok(!Gesture.guarded(last, 110, 25, 1500, 450, 24), 'later')
  assert.ok(!Gesture.guarded(last, 100, 60, 1100, 450, 24), 'elsewhere')
  assert.ok(!Gesture.guarded(null, 100, 20, 1000, 450, 24))
}

// A deck of three open cards, stacked as Layout places them, with their
// close corners where the cards say they are.
function pointerScope(count = 3) {
  const s = newCapacityScope()
  runIn(s, 'cardAt', 'pointerPress', 'notePointerClose', 'guardedAt', 'pointerGuarded', 'pointerClick', 'swipeBegin', 'swipeMove', 'swipeEnd', 'fling',
    'swipeWheel', 'wheelSwipeEnd', 'wheelQuieted')
  Object.assign(s, { Gesture, clickGuard: 450, clickGuardRadius: 24, lastPointerClose: null, hoverX: -1, hoverY: -1,
    swipeKey: '', swipeDx: 0, swipeLive: false, swipeSource: '', swipeReach: Infinity, swipeSamples: [],
    tossDuration: 300, pointerPressed: null, closePressKey: '',
    wheelSwipe: false, wheelPhased: false, wheelTravel: 0, wheelLast: 0, pointerIn: true, keyboardMode: false,
    collapseGrace: { restarts: 0, restart() { this.restarts++ } }, wheelQuiet: { restart() {}, stop() {} },
    stopKeyboard: () => {} })
  Object.assign(s.Qt, { LeftButton: 1, RightButton: 2, MiddleButton: 4, NoScrollPhase: 0, ScrollBegin: 1, ScrollUpdate: 2, ScrollEnd: 3, ScrollMomentum: 4 })
  s.admit(...Array.from({ length: count }, (_, i) => s.fakeNotification(i + 1, 'Card ' + (i + 1))))
  // Rows are newest first; lay them out open, 60 tall with a 6 gap, 380 wide
  // unless cardWidths says otherwise, right-aligned in a deck as wide as the
  // widest of them.
  s.cardWidths = {}
  s.relayout = () => {
    const placements = {}
    let y = 0, width = 0
    for (const row of s.toasts.rows) {
      if (s.leaving[row.key]) continue
      const w = s.cardWidths[row.key] || 380
      placements[row.key] = { y, height: 60, width: w, z: 1000, hidden: false }
      width = Math.max(width, w)
      y += 66
    }
    for (const key in s.leaving) if (s.departures[key]) placements[key] = s.departures[key]
    s.placements = placements
    s.layout = { placements, width: width || 380 }
  }
  s.relayout()
  s.retarget = () => s.relayout()
  // A click as the deck routes it, pressed at `from` and let go at (x, y):
  // the corner is the top-right 48x40 of a card.
  const target = (x, y) => {
    const key = s.cardAt(x, y)
    const place = s.placements[key]
    return [key, !!place && x >= s.layout.width - 48 && y - place.y <= 40]
  }
  s.click = (x, y, button = 1, from = [x, y]) => {
    s.pointerPress(...target(...from), button)
    return s.pointerClick(...target(x, y), x, y, button)
  }
  s.activated = []
  s.activate = key => { s.activated.push(key); s.closeToast(key, 'activated') }
  return s
}

{ // Clicking the close corner over and over closes card after card, even as
  // the next slides into place under the pointer; none of them is opened.
  const s = pointerScope(3)
  const [first, second, third] = s.toasts.rows.map(row => row.key)
  assert.equal(s.click(370, 12), 'dismissed')
  assert.equal(s.leaving[first], 'dismissed')
  assert.equal(s.cardAt(370, 12), second, 'the corner is already the next card\'s')
  assert.equal(s.click(370, 12), 'dismissed')
  assert.equal(s.click(370, 12), 'dismissed')
  eq([s.leaving[second], s.leaving[third], s.activated], ['dismissed', 'dismissed', []])
  assert.equal(s.click(370, 12), 'none', 'nothing is left there')
}

{ // A quick second click at the spot a card was just closed from, but off the
  // next card's corner, opens nothing; once the moment has passed it does.
  const s = pointerScope(3)
  const [, second] = s.toasts.rows.map(row => row.key)
  assert.equal(s.click(370, 38), 'dismissed')
  assert.equal(s.click(355, 50), 'guarded', 'off the corner, a moment later')
  assert.deepEqual(s.activated, [])
  s.lastPointerClose.at -= 1000
  assert.equal(s.click(200, 50), 'activated')
  assert.deepEqual(s.activated, [second])
  // A double click on a card's body opens it, and not the one under it next.
  assert.equal(s.click(200, 50), 'guarded')
  assert.equal(s.activated.length, 1)
}

{ // The guard goes by where the pointer is, not by the deck's left edge: that
  // moves in when the widest card closes, under a pointer that stays put.
  const s = pointerScope(2)
  const [first, second] = s.toasts.rows.map(row => row.key)
  s.cardWidths[first] = 500
  s.relayout()
  assert.equal(s.click(300, 30, 2), 'dismissed', 'a right click on the wide card')
  assert.equal(s.layout.width, 380, 'the deck narrows to the card left')
  // The same spot on screen is now 120px further left in the deck, on the
  // body of the card that slid up under it.
  assert.equal(s.cardAt(180, 30), second)
  assert.equal(s.click(180, 30), 'guarded')
  assert.deepEqual(s.activated, [])
}

{ // Clicks the guard ignored do not restart it: tried again and again, the
  // next card opens once the moment after the close has passed.
  const s = pointerScope(3)
  const [, second] = s.toasts.rows.map(row => row.key)
  assert.equal(s.click(370, 38), 'dismissed')
  s.lastPointerClose.at -= 300
  assert.equal(s.click(355, 50), 'guarded', '300ms after the close')
  s.lastPointerClose.at -= 200
  assert.equal(s.click(355, 50), 'activated', '500ms after the close, though only 200ms after the ignored try')
  assert.deepEqual(s.activated, [second])
}

{ // A click ends where it began: pressed in a card's close corner and let go
  // just below it, or the other way round, or on another card, it does nothing.
  const s = pointerScope(2)
  const [first, second] = s.toasts.rows.map(row => row.key)
  assert.equal(s.click(370, 50, 1, [370, 12]), 'cancelled', 'pressed on the corner, let go on the body')
  assert.equal(s.click(370, 12, 1, [370, 50]), 'cancelled', 'pressed on the body, let go on the corner')
  assert.equal(s.click(200, 80, 1, [200, 30]), 'cancelled', 'let go on another card')
  assert.ok(!s.leaving[first] && !s.leaving[second] && !s.activated.length, 'nothing closed or opened')
  assert.equal(s.lastPointerClose, null, 'and nothing arms the guard')
  // Moving within the corner still closes, and only a left press gives the face.
  s.pointerPress(first, true, 2)
  assert.equal(s.closePressKey, '')
  assert.equal(s.click(370, 30, 1, [360, 12]), 'dismissed')
  assert.equal(s.closePressKey, first)
}

{ // Right and middle clicks close whatever is under them; a card's own buttons
  // are guarded the same way.
  const s = pointerScope(2)
  const [first, second] = s.toasts.rows.map(row => row.key)
  assert.equal(s.click(100, 30, 2), 'dismissed')
  assert.equal(s.leaving[first], 'dismissed')
  s.hoverX = 100; s.hoverY = 30
  assert.equal(s.pointerGuarded(), true)
  s.hoverX = 100; s.hoverY = 200
  assert.equal(s.pointerGuarded(), false)
  assert.equal(s.click(100, 30, 4), 'dismissed')
  assert.equal(s.leaving[second], 'dismissed')
}

{ // A card dragged out far enough is thrown: it leaves at its own height,
  // on top, while one let go short slides back and stays.
  const s = pointerScope(2)
  const [first, second] = s.toasts.rows.map(row => row.key)
  s.snapshot = () => Object.fromEntries(Object.entries(s.placements).map(([k, p]) => [k, { ...p, scale: 1, opacity: 1 }]))
  assert.equal(s.swipeBegin('drag', 200, 30, 190), first)
  s.swipeMove('drag', 60)
  assert.equal(s.swipeDx, 60)
  assert.equal(s.swipeEnd('wheel', false), 'none', 'a swipe does not end a drag')
  s.swipeSamples = [{ t: 0, x: 0 }, { t: 1, x: 60 }]    // long since stopped
  assert.equal(s.swipeEnd('drag', false), 'returned')
  assert.equal(s.leaving[first], undefined)
  eq([s.swipeKey, s.swipeDx, s.swipeLive], ['', 0, false])

  s.swipeBegin('drag', 200, 30, 190)
  const now = Date.now()
  s.swipeSamples = [{ t: now - 40, x: 100 }, { t: now, x: 160 }]
  s.swipeDx = 160
  assert.equal(s.swipeEnd('drag', false, now), 'thrown')
  assert.equal(s.leaving[first], 'dismissed')
  eq(s.flung[first], { vx: 1500 }, 'thrown at the speed it was let go')
  eq([s.departures[first].y, s.departures[first].opacity, s.departures[first].z], [0, 1, 2000])
  assert.ok(s.departures[first].until >= now + 300, 'it keeps its row while it flies out')
  // An ordinary close still rises and fades under the others.
  s.closeToast(second, 'dismissed')
  eq([s.departures[second].y, s.departures[second].opacity, s.departures[second].z], [0 - 24, 0, 0])
  // The scene's clock finishes the ordinary close; the thrown card goes on its own.
  s.finishLeaving()
  eq([Object.keys(s.flung), s.toasts.count], [[first], 1])
  s.finishDeparted(Date.now() + 1000)
  eq([s.flung, s.toasts.count], [{}, 0])
}

{ // A flick throws a card that has not gone far; a cancelled drag never does,
  // and the wrong way only gives a little.
  const s = pointerScope(1)
  const [only] = s.toasts.rows.map(row => row.key)
  s.swipeBegin('drag', 200, 30, 190)
  s.swipeMove('drag', -200)
  assert.ok(s.swipeDx > -25 && s.swipeDx < 0)
  assert.equal(s.swipeEnd('drag', false), 'returned')
  s.swipeBegin('drag', 200, 30, 190)
  s.swipeMove('drag', 200)
  assert.equal(s.swipeEnd('drag', true), 'returned', 'cancelled')
  s.swipeBegin('drag', 200, 30, 190)
  const now = Date.now()
  s.swipeSamples = [{ t: now - 60, x: 0 }, { t: now - 30, x: 15 }, { t: now, x: 30 }]
  s.swipeDx = 30
  assert.equal(s.swipeEnd('drag', false), 'thrown')
  assert.equal(s.leaving[only], 'dismissed')
  assert.equal(s.swipeBegin('drag', 200, 30, 190), '', 'a leaving card cannot be picked up')
  assert.equal(s.swipeBegin('drag', 200, 500, 190), '', 'nor can empty space')
}

{ // Two fingers across a card swipe it; scrolling down, or a stray momentum
  // event, is left alone, and lifting the fingers decides.
  const s = pointerScope(2)
  const [first] = s.toasts.rows.map(row => row.key)
  assert.equal(s.swipeWheel(200, 30, 0, 12, s.Qt.ScrollUpdate), false, 'scrolling down is not a swipe')
  assert.equal(s.swipeWheel(200, 30, 0, 0, s.Qt.ScrollBegin), false)
  assert.equal(s.swipeWheel(200, 30, 0, 0, s.Qt.ScrollMomentum), false)
  assert.equal(s.swipeWheel(200, 30, 20, 2, s.Qt.ScrollUpdate), true)
  assert.equal(s.swipeKey, first)
  assert.equal(s.swipeBegin('drag', 200, 30, 190), '', 'a drag cannot start mid-swipe')
  for (let i = 0; i < 7; i++) s.swipeWheel(200, 30, 20, 30, s.Qt.ScrollUpdate)
  assert.equal(s.swipeDx, 160, 'once started, it keeps going whatever the fingers drift')
  assert.equal(s.swipeWheel(200, 30, 0, 0, s.Qt.ScrollEnd), true)
  assert.equal(s.leaving[first], 'dismissed')
  assert.equal(s.wheelSwipe, false)
  assert.equal(s.swipeWheel(200, 30, 0, 0, s.Qt.ScrollEnd), false)
  // A tilt wheel sends no end: the swipe settles when the events stop.
  s.swipeWheel(200, 30, 30, 0, s.Qt.NoScrollPhase)
  assert.equal(s.wheelSwipeEnd(Date.now() - 1000), 'returned')
}

{ // A pause with two fingers down still holds the card, whatever its speed
  // was: only a lift (ScrollEnd) lets go. A wheel with no phases ends its
  // swipe once the events stop, at the speed they had.
  for (const [phase, phased, outcome] of [['ScrollUpdate', true, 'returned'], ['NoScrollPhase', false, 'thrown']]) {
    const s = pointerScope(2)
    for (let i = 0; i < 4; i++) s.swipeWheel(200, 30, 20, 0, s.Qt[phase])
    assert.equal(s.wheelPhased, phased)
    // 80px in 64ms, and then nothing for half a second.
    const base = Date.now() - 564
    s.swipeSamples = [0, 1, 2, 3, 4].map(i => ({ t: base + 16 * i, x: 20 * i }))
    s.wheelLast = base + 64
    assert.equal(s.wheelQuieted(), outcome, phase)
  }
}

console.log('notification logic: passed')
