#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command node

# Verify Game Vibes Studio's security isolation (one-time boot nonce, HttpOnly
# cookie, Host/Origin/Sec-Fetch-Site checks, cross-origin games port, path
# traversal guard, mode-0600 runtime IPC descriptor) and live SSE hot-reload.
node --input-type=module - "$ROOT" <<'NODE'
import http from 'node:http';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import vm from 'node:vm';
import assert from 'node:assert/strict';
import { spawn } from 'node:child_process';

const root = process.argv[2];

// A manual Persistent choice follows one chat and ends with New chat.
const fields = {};
const field = id => fields[id] ??= {
  addEventListener(event, handler) { this[event] = handler; },
  classList: { toggle() {} }, replaceChildren() {},
};
const storage = new Map();
const model = { id: 'demo', defaultEffort: 'medium', efforts: ['medium', 'high', 'persistent'] };
const studioJs = fs.readFileSync(path.join(root, 'default/studio/studio.js'), 'utf8');
const effort = await vm.runInNewContext(`(async () => {
  ${studioJs}
  activeItem = 'demo-test';
  await loadModelsForAgent(selectedAgent);
  updateDeck();
  return key => {
    if (key) {
      activeItem = key;
      updateDeck();
    }
    return selectedEffort;
  };
})()`, {
  BOOT: { token: 'test', agents: [{ id: 'codex' }] },
  studio: { kind: 'game', find() {}, emptyChat() {} },
  document: { getElementById: field, querySelectorAll: () => [] },
  window: { addEventListener() {} }, setInterval() {}, matchMedia() {}, Option: class {},
  sessionStorage: {
    getItem: key => storage.get(key), setItem: (key, value) => storage.set(key, value), removeItem: key => storage.delete(key),
  },
  fetch: async () => ({ ok: true, json: async () => ({ models: [model] }) }),
});
const picker = field('effort-select');
for (const level of ['high', 'persistent']) {
  picker.value = level;
  picker.onchange();
}
assert.equal(effort(), 'persistent');
assert.equal(effort('other'), 'high', 'a different project uses the usual level');
assert.equal(effort('demo-test'), 'persistent', 'returning resumes the same chat');
await field('btn-reset-chat').click();
assert.equal(effort(), 'high', 'New chat clears Persistent');

// Colemak N is on physical KeyJ. Old physical KeyN now types K.
const cardsHtml = fs.readFileSync(path.join(root, 'default/games/vibes/cards/index.html'), 'utf8');
const cardsKeys = cardsHtml.slice(cardsHtml.indexOf('const ACTIONS = {'), cardsHtml.indexOf('// The mouse,'));
const listeners = {};
const cardsInput = vm.runInNewContext(cardsKeys + '\n({ wasPressed, isHeld })', {
  KEY_REPEAT: true,
  _unlockSound() {},
  addEventListener(type, listener) { listeners[type] = listener; },
});
listeners.keydown({ code: 'KeyN', key: 'k', preventDefault() {} });
assert.equal(cardsInput.wasPressed('deal'), false, 'Colemak K must not deal');
listeners.keydown({ code: 'KeyJ', key: 'N', preventDefault() {} });
assert.equal(cardsInput.wasPressed('deal'), true, 'Colemak N must deal');
assert.equal(cardsInput.isHeld('deal'), true);
listeners.keydown({ code: 'KeyJ', key: 'j', repeat: true, preventDefault() {} });
assert.equal(cardsInput.isHeld('deal'), true, 'A layout change during auto-repeat must preserve the held binding');
listeners.keyup({ code: 'KeyJ' });  // Studio releases held keys by code on blur.
assert.equal(cardsInput.isHeld('deal'), false);
const tmpHome = fs.mkdtempSync(path.join(os.tmpdir(), 'vibes-test-home-'));
const tmpState = path.join(tmpHome, '.local', 'state');
fs.mkdirSync(path.join(tmpState, 'omarchy', 'agent-local'), { recursive: true });
fs.writeFileSync(path.join(tmpState, 'omarchy', 'agent-local', 'network.json'), JSON.stringify({ schema: 1, updated_ms: Date.now(), models: {} }));
const tmpRuntime = fs.mkdtempSync(path.join(os.tmpdir(), 'vibes-test-run-'));
const demoDir = path.join(tmpHome, 'Games', 'vibes', 'demo-test');
fs.mkdirSync(demoDir, { recursive: true });
fs.writeFileSync(
  path.join(demoDir, 'index.html'),
  '<!doctype html><html><head><title>Demo $& Test</title><meta name="description" content="A test game"></head><body><h1>DEMO</h1></body></html>'
);
fs.writeFileSync(path.join(demoDir, '.secret'), 'top-secret');
fs.writeFileSync(path.join(demoDir, 'notes.txt'), 'not-a-game-asset');
const outsideDir = fs.mkdtempSync(path.join(os.tmpdir(), 'vibes-outside-'));
fs.writeFileSync(path.join(outsideDir, 'index.html'), '<!doctype html><title>Outside</title>');
fs.symlinkSync(outsideDir, path.join(tmpHome, 'Games', 'vibes', 'escape-link'));

const server = spawn(
  process.execPath,
  [path.join(root, 'default/games/vibes-server.mjs'), '--ready-file', '/dev/stdout', '--no-idle-exit'],
  {
    env: { ...process.env, OMARCHY_PATH: root, HOME: tmpHome, XDG_STATE_HOME: tmpState, XDG_RUNTIME_DIR: tmpRuntime },
    stdio: ['ignore', 'pipe', 'pipe'],
  }
);

let readyLine = '';
await new Promise((resolve, reject) => {
  server.stdout.on('data', chunk => {
    readyLine += chunk.toString();
    if (readyLine.includes('\n')) resolve();
  });
  server.stderr.on('data', d => process.stderr.write(d));
  server.on('exit', code => reject(new Error(`Server exited early: ${code}`)));
});

const ready = JSON.parse(readyLine.trim());
const shellUrl = new URL(ready.shellOrigin);
const gamesUrl = new URL(ready.gamesOrigin);

function req(port, method, urlPath, headers = {}, body = null, hostname = '127.0.0.1') {
  return new Promise((resolve, reject) => {
    const r = http.request({ hostname, port, method, path: urlPath, headers }, res => {
      const chunks = [];
      res.on('data', c => chunks.push(c));
      res.on('end', () => resolve({ status: res.statusCode, headers: res.headers, body: Buffer.concat(chunks).toString('utf8') }));
    });
    r.on('error', reject);
    if (body) r.write(body);
    r.end();
  });
}

try {
  // Unauthenticated access to shell rejected.
  let r = await req(shellUrl.port, 'GET', '/game-vibes', { Host: shellUrl.host });
  assert.equal(r.status, 403);

  // One-time boot succeeds once and sets HttpOnly SameSite=Strict cookie.
  const bootPath = new URL(ready.bootUrl).pathname + new URL(ready.bootUrl).search;
  r = await req(shellUrl.port, 'GET', bootPath, { Host: shellUrl.host });
  assert.equal(r.status, 200);
  const setCookie = String(r.headers['set-cookie'] || '');
  assert.match(setCookie, /game-vibes-session=[0-9a-f]{64}/);
  assert.match(setCookie, /HttpOnly/i);
  assert.match(setCookie, /SameSite=Strict/i);
  assert.equal(r.headers['access-control-allow-origin'], undefined);

  const cookie = setCookie.split(';')[0];
  const tokMatch = r.body.match(/"token":"([0-9a-f]{64})"/);
  assert.ok(tokMatch);
  const token = tokMatch[1];

  // Replaying consumed boot nonce without cookie fails.
  r = await req(shellUrl.port, 'GET', bootPath, { Host: shellUrl.host });
  assert.equal(r.status, 403);

  // Refreshing with cookie succeeds WITHOUT re-exposing the API token (same-tab refresh uses sessionStorage).
  r = await req(shellUrl.port, 'GET', '/game-vibes', { Host: shellUrl.host, Cookie: cookie });
  assert.equal(r.status, 200);
  assert.match(r.body, /"token":""/, 'cookie-only refresh must not re-embed API token');
  assert.ok(!r.body.includes(token), 'API token must never appear in cookie-only refresh');
  assert.match(r.body, /"title":"Demo \$& Test"/, 'dollar replacement patterns in title must not corrupt bootstrap');
  assert.notEqual(gamesUrl.hostname, shellUrl.hostname, 'games origin must use a distinct loopback host from shell');

  // Host, Sec-Fetch-Site, Origin, and token guards on API endpoints.
  r = await req(shellUrl.port, 'GET', '/api/state', { Host: 'evil.com', Cookie: cookie, 'X-Vibes-Token': token });
  assert.equal(r.status, 403);

  r = await req(shellUrl.port, 'GET', '/api/state', { Host: shellUrl.host, Cookie: cookie, 'X-Vibes-Token': token, 'Sec-Fetch-Site': 'cross-site' });
  assert.equal(r.status, 403);

  r = await req(shellUrl.port, 'GET', '/api/state', { Host: shellUrl.host, Cookie: cookie });
  assert.equal(r.status, 403);

  r = await req(shellUrl.port, 'POST', '/api/vibe', {
    Host: shellUrl.host, Cookie: cookie, 'X-Vibes-Token': token,
    Origin: 'https://evil.com', 'Content-Type': 'application/json',
  }, JSON.stringify({ game: 'demo-test', prompt: 'hi' }));
  assert.equal(r.status, 403);

  // Games origin cannot invoke shell API.
  r = await req(shellUrl.port, 'POST', '/api/vibe', {
    Host: shellUrl.host, Cookie: cookie, 'X-Vibes-Token': token,
    Origin: ready.gamesOrigin, 'Content-Type': 'application/json',
  }, JSON.stringify({ game: 'demo-test', prompt: 'hi' }));
  assert.equal(r.status, 403);

  // Valid /api/state succeeds.
  r = await req(shellUrl.port, 'GET', '/api/state', {
    Host: shellUrl.host, Cookie: cookie, 'X-Vibes-Token': token, 'Sec-Fetch-Site': 'same-origin',
  });
  assert.equal(r.status, 200);
  const state = JSON.parse(r.body);
  assert.ok(state.games.some(g => g.name === 'demo-test'));

  // Games origin serves game HTML with bridge, serves three.min.js, blocks traversal, symlinks, dotfiles, unknown types & POST.
  r = await req(gamesUrl.port, 'GET', '/demo-test/index.html', { Host: gamesUrl.host }, null, gamesUrl.hostname);
  assert.equal(r.status, 200);
  assert.match(r.body, /vibes:leave/);

  const bridgeKeys = [];
  const bridgeMessages = [];
  const heading = { textContent: 'Inventory' };
  vm.runInNewContext(r.body.match(/<script>([\s\S]*?)<\/script>/)[1], {
    window: {
      parent: { postMessage(message) { bridgeMessages.push(message.type); } },
      addEventListener(type, listener) { if (type === 'keydown') bridgeKeys.push(listener); },
    },
    document: {
      readyState: 'loading',
      addEventListener() {},
      querySelector(selector) { return selector.startsWith('.screen.show') ? heading : null; },
    },
    history: { pushState() {} },
    location: { href: 'about:blank' },
  });
  function pressBridgeKey(key, code, modifiers = {}) {
    const event = { key, code, defaultPrevented: false, preventDefault() { this.defaultPrevented = true; }, ...modifiers };
    for (const listener of bridgeKeys) listener(event);
    return event.defaultPrevented;
  }
  assert.equal(pressBridgeKey('q', 'KeyQ'), false, 'custom overlays must keep their game shortcuts');
  assert.deepEqual(bridgeMessages, []);
  heading.textContent = 'NO 3D';
  assert.equal(pressBridgeKey('q', 'KeyQ', { ctrlKey: true }), false, 'modified Q must stay available to the browser');
  assert.equal(pressBridgeKey('Escape', 'Escape'), true);
  assert.equal(pressBridgeKey('Q', 'KeyQ'), true);
  assert.deepEqual(bridgeMessages, ['vibes:leave', 'vibes:leave']);

  r = await req(gamesUrl.port, 'GET', '/three.min.js', { Host: gamesUrl.host }, null, gamesUrl.hostname);
  assert.equal(r.status, 200);

  r = await req(gamesUrl.port, 'GET', '/demo-test/..%2f..%2f..%2fetc/passwd', { Host: gamesUrl.host }, null, gamesUrl.hostname);
  assert.ok(r.status === 403 || r.status === 404);

  r = await req(gamesUrl.port, 'GET', '/demo-test/.secret', { Host: gamesUrl.host }, null, gamesUrl.hostname);
  assert.equal(r.status, 403);

  r = await req(gamesUrl.port, 'GET', '/demo-test/notes.txt', { Host: gamesUrl.host }, null, gamesUrl.hostname);
  assert.equal(r.status, 403);

  r = await req(gamesUrl.port, 'GET', '/escape-link/index.html', { Host: gamesUrl.host }, null, gamesUrl.hostname);
  assert.equal(r.status, 404);

  r = await req(gamesUrl.port, 'POST', '/api/vibe', { Host: gamesUrl.host }, null, gamesUrl.hostname);
  assert.equal(r.status, 403);

  // Malformed URLs like GET // must return 400 without crashing either server.
  r = await req(gamesUrl.port, 'GET', '//', { Host: gamesUrl.host }, null, gamesUrl.hostname);
  assert.equal(r.status, 400);
  r = await req(shellUrl.port, 'GET', '//', { Host: shellUrl.host });
  assert.equal(r.status, 400);

  // Live SSE hot-reload fires automatically when any user game changes on disk.
  const reloadedEvent = await new Promise((resolve, reject) => {
    const sseReq = http.request({
      hostname: '127.0.0.1', port: shellUrl.port, method: 'GET', path: '/api/events',
      headers: { Host: shellUrl.host, Cookie: cookie, 'X-Vibes-Token': token, 'Sec-Fetch-Site': 'same-origin' },
    }, res => {
      let buf = '';
      res.on('data', chunk => {
        buf += chunk.toString();
        if (buf.includes('"type":"reload"')) {
          sseReq.destroy();
          resolve(buf);
        }
      });
      setTimeout(() => {
        fs.writeFileSync(path.join(demoDir, 'index.html'), '<!doctype html><html><head><title>Demo Test v2</title></head><body><h1>V2</h1></body></html>');
      }, 150);
    });
    sseReq.on('error', () => {});
    sseReq.end();
    setTimeout(() => reject(new Error('Timed out waiting for reload SSE')), 3000);
  });
  assert.match(reloadedEvent, /"game":"demo-test"/);

  // Runtime IPC file is strictly owner-only (0600), and /ipc/open rejects when no SSE client is connected.
  const runtimePath = path.join(tmpRuntime, 'omarchy-game-vibes.json');
  const mode = fs.statSync(runtimePath).mode & 0o777;
  assert.equal(mode, 0o600);
  const { ipcToken } = JSON.parse(fs.readFileSync(runtimePath, 'utf8'));
  r = await req(shellUrl.port, 'POST', '/ipc/open', {
    Host: shellUrl.host, 'X-Vibes-IPC': ipcToken, 'Content-Type': 'application/json',
  }, JSON.stringify({ new: true }));
  assert.equal(r.status, 409, '/ipc/open must reject when no Studio SSE client is connected');

  // Delayed index.html creation inside a new game folder still emits added over SSE.
  const delayedAdded = await new Promise((resolve, reject) => {
    const sseReq = http.request({
      hostname: '127.0.0.1', port: shellUrl.port, method: 'GET', path: '/api/events',
      headers: { Host: shellUrl.host, Cookie: cookie, 'X-Vibes-Token': token, 'Sec-Fetch-Site': 'same-origin' },
    }, res => {
      let buf = '';
      res.on('data', chunk => {
        buf += chunk.toString();
        if (buf.includes('"added":["delayed-game"]')) {
          sseReq.destroy();
          resolve(buf);
        }
      });
      const delayedDir = path.join(tmpHome, 'Games', 'vibes', 'delayed-game');
      setTimeout(() => fs.mkdirSync(delayedDir, { recursive: true }), 100);
      setTimeout(() => fs.writeFileSync(path.join(delayedDir, 'index.html'), '<!doctype html><title>Delayed</title>'), 550);
    });
    sseReq.on('error', () => {});
    sseReq.end();
    setTimeout(() => reject(new Error('Timed out waiting for delayed game added SSE')), 3000);
  });
  assert.match(delayedAdded, /"delayed-game"/);

  // Duplicate and delete endpoints enforce slug validation, isolate fork NAME saves, and never delete shipped games.
  fs.writeFileSync(
    path.join(demoDir, 'index.html'),
    '<!doctype html><html><head><title>Demo Test v2</title></head><body><script>const NAME = \'demo-test\';</script></body></html>'
  );
  r = await req(shellUrl.port, 'POST', '/api/game/duplicate', {
    Host: shellUrl.host, Cookie: cookie, 'X-Vibes-Token': token,
    Origin: ready.shellOrigin, 'Sec-Fetch-Site': 'same-origin', 'Content-Type': 'application/json',
  }, JSON.stringify({ game: 'demo-test', name: 'demo-test-2' }));
  assert.equal(r.status, 200);
  assert.equal(JSON.parse(r.body).game, 'demo-test-2');
  const forkedHtml = fs.readFileSync(path.join(tmpHome, 'Games', 'vibes', 'demo-test-2', 'index.html'), 'utf8');
  assert.match(forkedHtml, /const NAME = 'demo-test-2';/, 'forked game must receive its own NAME save namespace');

  r = await req(shellUrl.port, 'POST', '/api/game/duplicate', {
    Host: shellUrl.host, Cookie: cookie, 'X-Vibes-Token': token,
    Origin: ready.shellOrigin, 'Sec-Fetch-Site': 'same-origin', 'Content-Type': 'application/json',
  }, JSON.stringify({ game: 'demo-test', name: '../escape' }));
  assert.equal(r.status, 400);

  r = await req(shellUrl.port, 'POST', '/api/game/delete', {
    Host: shellUrl.host, Cookie: cookie, 'X-Vibes-Token': token,
    Origin: ready.shellOrigin, 'Sec-Fetch-Site': 'same-origin', 'Content-Type': 'application/json',
  }, JSON.stringify({ game: 'demo-test-2' }));
  assert.equal(r.status, 200);
  assert.equal(fs.existsSync(path.join(tmpHome, 'Games', 'vibes', 'demo-test-2')), false);

  r = await req(shellUrl.port, 'POST', '/api/game/delete', {
    Host: shellUrl.host, Cookie: cookie, 'X-Vibes-Token': token,
    Origin: ready.shellOrigin, 'Sec-Fetch-Site': 'same-origin', 'Content-Type': 'application/json',
  }, JSON.stringify({ game: 'checkmate' }));
  assert.equal(r.status, 400, 'shipped games must never be deletable');

  // The music mute and launcher theme preferences persist server-side across restarts (different shell ports).
  r = await req(shellUrl.port, 'POST', '/api/prefs', {
    Host: shellUrl.host, Cookie: cookie, 'X-Vibes-Token': token,
    Origin: ready.shellOrigin, 'Sec-Fetch-Site': 'same-origin', 'Content-Type': 'application/json',
  }, JSON.stringify({ musicMuted: true }));
  assert.equal(r.status, 200);
  assert.equal(JSON.parse(r.body).prefs.musicMuted, true);
  for (const patch of [{ launcherTheme: 'arcade' }, { launcherTheme: '</script>' }, { musicMuted: true }]) {
    r = await req(shellUrl.port, 'POST', '/api/prefs', {
      Host: shellUrl.host, Cookie: cookie, 'X-Vibes-Token': token,
      Origin: ready.shellOrigin, 'Sec-Fetch-Site': 'same-origin', 'Content-Type': 'application/json',
    }, JSON.stringify(patch));
    assert.deepEqual(JSON.parse(r.body).prefs, { musicMuted: true, launcherTheme: 'arcade' });
  }

  // Premature Dodge boot guard, /ipc/open non-clobbering, and persisted prefs on a fresh server.
  const mockBin = fs.mkdtempSync(path.join(os.tmpdir(), 'vibes-mock-agent-'));
  const fakeAgy = path.join(mockBin, 'agy');
  fs.writeFileSync(fakeAgy, `#!/bin/bash
mkdir -p "$HOME/Games/vibes/premature-test"
printf '<!doctype html><title>Dodge</title>' > "$HOME/Games/vibes/premature-test/index.html"
sleep 0.6
printf '<!doctype html><title>Malibu Arkanoid</title>' > "$HOME/Games/vibes/premature-test/index.html"
printf '{"event":"result","result":{"status":"SUCCESS","response":"Built Malibu Arkanoid."}}\\n'
`, { mode: 0o755 });
  const srv2 = spawn(
    process.execPath,
    [path.join(root, 'default/games/vibes-server.mjs'), '--ready-file', '/dev/stdout', '--no-idle-exit'],
    {
      env: { ...process.env, OMARCHY_PATH: root, HOME: tmpHome, XDG_STATE_HOME: tmpState, XDG_RUNTIME_DIR: tmpRuntime, PATH: `${mockBin}:${process.env.PATH}` },
      stdio: ['ignore', 'pipe', 'pipe'],
    }
  );
  let r2Line = '';
  await new Promise((resolve, reject) => {
    srv2.stdout.on('data', d => { r2Line += d; if (r2Line.includes('\n')) resolve(); });
    srv2.on('exit', c => reject(new Error(`srv2 exited: ${c}`)));
  });
  try {
    const r2 = JSON.parse(r2Line.trim());
    const u2 = new URL(r2.shellOrigin);
    const bp2 = new URL(r2.bootUrl).pathname + new URL(r2.bootUrl).search;
    const boot2 = await req(u2.port, 'GET', bp2, { Host: u2.host });
    assert.match(boot2.body, /"prefs":\{"musicMuted":true,"launcherTheme":"arcade"\}/, 'preferences must survive shell port change');
    const c2 = String(boot2.headers['set-cookie'] || '').split(';')[0];
    const t2 = boot2.body.match(/"token":"([0-9a-f]{64})"/)[1];
    const { ipcToken: ipc2 } = JSON.parse(fs.readFileSync(runtimePath, 'utf8'));
    const events = [];
    let stopOtherResult = null;
    await new Promise((resolve, reject) => {
      const sse2 = http.request({
        hostname: '127.0.0.1', port: u2.port, method: 'GET', path: '/api/events',
        headers: { Host: u2.host, Cookie: c2, 'X-Vibes-Token': t2, 'Sec-Fetch-Site': 'same-origin' },
      }, res => {
        let b = '';
        res.on('data', chunk => {
          b += chunk.toString();
          let idx;
          while ((idx = b.indexOf('\n\n')) !== -1) {
            const blk = b.slice(0, idx); b = b.slice(idx + 2);
            for (const l of blk.split('\n')) if (l.startsWith('data: ')) {
              const ev = JSON.parse(l.slice(6));
              events.push(ev);
              if (ev.type === 'agent:done') { sse2.destroy(); resolve(); }
            }
          }
        });
        setTimeout(() => {
          req(u2.port, 'POST', '/api/vibe', {
            Host: u2.host, Cookie: c2, 'X-Vibes-Token': t2,
            Origin: r2.shellOrigin, 'Sec-Fetch-Site': 'same-origin', 'Content-Type': 'application/json',
          }, JSON.stringify({ newGame: true, prompt: 'malibu arkanoid', agent: 'agy' }));
        }, 100);
        // Opening another game via /ipc/open mid-build must NOT adopt/steal the __new__ turn.
        setTimeout(async () => {
          await req(u2.port, 'POST', '/ipc/open', {
            Host: u2.host, 'X-Vibes-IPC': ipc2, 'Content-Type': 'application/json',
          }, JSON.stringify({ open: 'demo-test' }));
          const stopRes = await req(u2.port, 'POST', '/api/vibe/stop', {
            Host: u2.host, Cookie: c2, 'X-Vibes-Token': t2,
            Origin: r2.shellOrigin, 'Sec-Fetch-Site': 'same-origin', 'Content-Type': 'application/json',
          }, JSON.stringify({ game: 'demo-test' }));
          stopOtherResult = JSON.parse(stopRes.body);
        }, 250);
      });
      sse2.on('error', () => {});
      sse2.end();
      setTimeout(() => reject(new Error('Timed out waiting for __new__ turn')), 5000);
    });
    assert.ok(events.some(e => e.type === 'open' && e.game === 'demo-test'), '/ipc/open opens the game asked for');
    assert.equal(stopOtherResult?.stopped, false, '/ipc/open must not transfer __new__ turn onto an opened game');
    const addedEvents = events.filter(e => e.type === 'games' && Array.isArray(e.added) && e.added.includes('premature-test'));
    assert.equal(addedEvents.length, 1, 'premature-test should be added exactly once');
    const addedGame = addedEvents[0].games.find(g => g.name === 'premature-test');
    assert.equal(addedGame?.title, 'Malibu Arkanoid', 'must open finished game, not premature Dodge template');
  } finally {
    srv2.kill('SIGTERM');
    fs.rmSync(mockBin, { recursive: true, force: true });
  }

  // Stopped local models must be started via omarchy-models-warmup before launching pi.
  const localRoot = fs.mkdtempSync(path.join(os.tmpdir(), 'vibes-local-root-'));
  const localBin = path.join(localRoot, 'bin');
  const warmupLog = path.join(localRoot, 'order.log');
  fs.mkdirSync(localBin, { recursive: true });
  fs.symlinkSync(path.join(root, 'default'), path.join(localRoot, 'default'));
  fs.writeFileSync(path.join(localBin, 'omarchy-models'), `#!/bin/bash
if [[ "$1" == "status" ]]; then
  printf '{"last":"stopped-demo","models":{"stopped-demo":{"recipe":"stopped-demo","unit":"inactive","sub_state":"dead"}}}\\n'
elif [[ "$1" == "overlay" ]]; then
  printf '/tmp/ext.ts\\nomarchy-local\\nstopped-demo\\n'
fi
`, { mode: 0o755 });
  fs.writeFileSync(path.join(localBin, 'omarchy-models-warmup'), `#!/bin/bash
printf 'warmup:%s\\n' "$1" >> "${warmupLog}"
`, { mode: 0o755 });
  fs.writeFileSync(path.join(localBin, 'pi'), `#!/bin/bash
printf 'pi:%s:%s\\n' "$PWD" "$*" >> "${warmupLog}"
mkdir -p "$HOME/Games/vibes/pong-local"
printf '<!doctype html><title>Pong</title>' > "$HOME/Games/vibes/pong-local/index.html"
printf '{"type":"session","version":3,"id":"pi-sess-1"}\\n'
printf '{"type":"message_update","assistantMessageEvent":{"type":"text_delta","contentIndex":0,"delta":"Built with local model."}}\\n'
`, { mode: 0o755 });
  const srv3 = spawn(
    process.execPath,
    [path.join(localRoot, 'default/games/vibes-server.mjs'), '--ready-file', '/dev/stdout', '--no-idle-exit'],
    {
      env: { ...process.env, OMARCHY_PATH: localRoot, HOME: tmpHome, XDG_STATE_HOME: tmpState, XDG_RUNTIME_DIR: tmpRuntime, PATH: `${localBin}:${process.env.PATH}` },
      stdio: ['ignore', 'pipe', 'pipe'],
    }
  );
  let r3Line = '';
  await new Promise((resolve, reject) => {
    srv3.stdout.on('data', d => { r3Line += d; if (r3Line.includes('\n')) resolve(); });
    srv3.on('exit', c => reject(new Error(`srv3 exited: ${c}`)));
  });
  try {
    const r3 = JSON.parse(r3Line.trim());
    const u3 = new URL(r3.shellOrigin);
    const bp3 = new URL(r3.bootUrl).pathname + new URL(r3.bootUrl).search;
    const boot3 = await req(u3.port, 'GET', bp3, { Host: u3.host });
    const c3 = String(boot3.headers['set-cookie'] || '').split(';')[0];
    const t3 = boot3.body.match(/"token":"([0-9a-f]{64})"/)[1];
    const apiHeaders3 = {
      Host: u3.host, Cookie: c3, 'X-Vibes-Token': t3,
      Origin: r3.shellOrigin, 'Sec-Fetch-Site': 'same-origin', 'Content-Type': 'application/json',
    };
    const runTurn3 = body => new Promise((resolve, reject) => {
      const sse3 = http.request({
        hostname: '127.0.0.1', port: u3.port, method: 'GET', path: '/api/events',
        headers: { Host: u3.host, Cookie: c3, 'X-Vibes-Token': t3, 'Sec-Fetch-Site': 'same-origin' },
      }, res => {
        let b = '';
        res.on('data', chunk => {
          b += chunk.toString();
          if (b.includes('"type":"agent:done"') || b.includes('"type":"agent:error"')) { sse3.destroy(); resolve(b); }
        });
        setTimeout(() => {
          req(u3.port, 'POST', '/api/vibe', apiHeaders3, JSON.stringify(body));
        }, 100);
      });
      sse3.on('error', () => {});
      sse3.end();
      setTimeout(() => reject(new Error('Timed out waiting for local warmup + pi turn')), 5000);
    });

    const piStream = await runTurn3({ newGame: true, prompt: 'pong', agent: 'local', model: 'stopped-demo' });
    assert.match(piStream, /Built with local model\./, 'pi JSONL text_delta events must stream to Studio');

    // Follow-up turn on the newly adopted game must resume the session in the original cwd.
    await runTurn3({ game: 'pong-local', prompt: 'give it a cool malibu background', agent: 'local', model: 'stopped-demo' });

    // After resetting chat ("New chat"), the next turn starts a fresh session inside the game dir.
    const resetRes = await req(u3.port, 'POST', '/api/vibe/reset', apiHeaders3, JSON.stringify({ game: 'pong-local' }));
    assert.equal(resetRes.status, 200);
    await runTurn3({ game: 'pong-local', prompt: 'make paddles wider', agent: 'local', model: 'stopped-demo' });

    const lines = fs.readFileSync(warmupLog, 'utf8').trim().split('\n');
    const vibesDir = path.join(tmpHome, 'Games', 'vibes');
    const pongDir = path.join(vibesDir, 'pong-local');
    assert.equal(lines[0], 'warmup:stopped-demo', 'stopped local model must be warmed up first');
    const piLines = lines.filter(l => l.startsWith('pi:'));
    assert.equal(piLines.length, 3);
    assert.ok(piLines[0].startsWith(`pi:${vibesDir}:`), `new game turn must run in vibes dir (${vibesDir}), got: ${piLines[0]}`);
    assert.match(piLines[0], /--model stopped-demo/, 'pi must run after warmup with the model overlay');
    assert.ok(piLines[1].startsWith(`pi:${vibesDir}:`), `resumed session must keep original cwd (${vibesDir}), got: ${piLines[1]}`);
    assert.match(piLines[1], /--session pi-sess-1/, 'follow-up turn must resume adopted session');
    assert.ok(piLines[2].startsWith(`pi:${pongDir}:`), `fresh session after reset must run in game dir (${pongDir}), got: ${piLines[2]}`);
    assert.ok(!piLines[2].includes('--session'), 'fresh session after reset must not pass --session');
  } finally {
    srv3.kill('SIGTERM');
    fs.rmSync(localRoot, { recursive: true, force: true });
  }

  // Unconfigured Pi (Omarchy's base package) and non-text/installing/removing local models
  // must NOT count as available agents, while a configured Pi lists its models from `pi --list-models`
  // and drops cached models once credentials are removed.
  const piRoot = fs.mkdtempSync(path.join(os.tmpdir(), 'vibes-pi-root-'));
  const piBin = path.join(piRoot, 'bin');
  const piHome = fs.mkdtempSync(path.join(os.tmpdir(), 'vibes-pi-home-'));
  const piModelsFlag = path.join(piRoot, 'pi-models-ready');
  fs.mkdirSync(piBin, { recursive: true });
  fs.symlinkSync(path.join(root, 'default'), path.join(piRoot, 'default'));
  fs.writeFileSync(path.join(piBin, 'omarchy-models'), `#!/bin/bash
if [[ "$1" == "status" ]]; then
  printf '{"models":{"flux-img":{"recipe":"flux-img","kind":"image","unit":"inactive"},"dl-text":{"recipe":"dl-text","kind":"text","unit":"installing"},"rm-text":{"recipe":"rm-text","kind":"text","unit":"removing"}}}\\n'
fi
`, { mode: 0o755 });
  fs.writeFileSync(path.join(piBin, 'pi'), `#!/bin/bash
if [[ "$1" == "--list-models" ]]; then
  if [[ -f "${piModelsFlag}" ]]; then
    printf 'provider  model       context  max-out  thinking  images\\n'
    printf 'openai    gpt-5.4     272K     128K     yes       yes\\n'
  else
    printf 'No models available.\\n'
  fi
fi
`, { mode: 0o755 });
  const srv4 = spawn(
    process.execPath,
    [path.join(piRoot, 'default/games/vibes-server.mjs'), '--ready-file', '/dev/stdout', '--no-idle-exit', '--agent', 'local', '--model', 'host/paired-qwen'],
    {
      env: { OMARCHY_PATH: piRoot, HOME: piHome, XDG_STATE_HOME: tmpState, XDG_RUNTIME_DIR: tmpRuntime, PATH: piBin },
      stdio: ['ignore', 'pipe', 'pipe'],
    }
  );
  let r4Line = '';
  await new Promise((resolve, reject) => {
    srv4.stdout.on('data', d => { r4Line += d; if (r4Line.includes('\n')) resolve(); });
    srv4.on('exit', c => reject(new Error(`srv4 exited: ${c}`)));
  });
  try {
    const r4 = JSON.parse(r4Line.trim());
    const u4 = new URL(r4.shellOrigin);
    const bp4 = new URL(r4.bootUrl).pathname + new URL(r4.bootUrl).search;
    const boot4 = await req(u4.port, 'GET', bp4, { Host: u4.host });
    assert.match(boot4.body, /"agents":\[\{"id":"local","label":"Local Model"\}\]/, '--agent local --model <paired> must preserve local on boot');
    const c4 = String(boot4.headers['set-cookie'] || '').split(';')[0];
    const t4 = boot4.body.match(/"token":"([0-9a-f]{64})"/)[1];
    const h4 = { Host: u4.host, Cookie: c4, 'X-Vibes-Token': t4, 'Sec-Fetch-Site': 'same-origin' };
    const postH4 = { ...h4, Origin: r4.shellOrigin, 'Content-Type': 'application/json' };

    let res4 = await req(u4.port, 'GET', '/api/agents', h4);
    assert.deepEqual(JSON.parse(res4.body).agents, [], 'unconfigured pi and image/installing/removing local models must yield no agents');

    // Failing local overlay returns an explicit configuration error instead of falling through to bare pi.
    res4 = await req(u4.port, 'POST', '/api/vibe', postH4, JSON.stringify({ newGame: true, prompt: 'pong', agent: 'local' }));
    assert.equal(res4.status, 400);
    assert.match(JSON.parse(res4.body).error, /Failed to configure local model/);

    // Configured Pi with an empty model list yields [] (not cached), then populates once models appear.
    const piAuthPath = path.join(piHome, '.pi', 'agent', 'auth.json');
    fs.mkdirSync(path.dirname(piAuthPath), { recursive: true });
    fs.writeFileSync(piAuthPath, JSON.stringify({ openai: { type: 'api_key', key: 'sk-test' } }));
    res4 = await req(u4.port, 'GET', '/api/agents', h4);
    assert.deepEqual(JSON.parse(res4.body).agents, [{ id: 'pi', label: 'Pi' }]);

    res4 = await req(u4.port, 'GET', '/api/models?agent=pi', h4);
    assert.deepEqual(JSON.parse(res4.body).models, [], 'empty pi --list-models output must return []');

    fs.writeFileSync(piModelsFlag, '1');
    res4 = await req(u4.port, 'GET', '/api/models?agent=pi', h4);
    assert.deepEqual(JSON.parse(res4.body).models, [{ id: 'openai/gpt-5.4', label: 'openai/gpt-5.4' }]);

    // Removing credentials immediately drops cached Pi models even without calling /api/agents first.
    fs.unlinkSync(piAuthPath);
    res4 = await req(u4.port, 'GET', '/api/models?agent=pi', h4);
    assert.deepEqual(JSON.parse(res4.body).models, [], 'removing pi credentials must invalidate cached pi models');
  } finally {
    srv4.kill('SIGTERM');
    fs.rmSync(piRoot, { recursive: true, force: true });
    fs.rmSync(piHome, { recursive: true, force: true });
  }

  // Paired active network-shared text models must make Local Model available even
  // with zero local models installed, filter out unpaired/offline/stopped/image ones,
  // and launch via overlay without running local warmup.
  const netRoot = fs.mkdtempSync(path.join(os.tmpdir(), 'vibes-net-root-'));
  const netBin = path.join(netRoot, 'bin');
  const netHome = fs.mkdtempSync(path.join(os.tmpdir(), 'vibes-net-home-'));
  const netState = path.join(netHome, '.local', 'state');
  const netLog = path.join(netRoot, 'calls.log');
  fs.mkdirSync(netBin, { recursive: true });
  fs.symlinkSync(path.join(root, 'default'), path.join(netRoot, 'default'));
  fs.writeFileSync(path.join(netBin, 'omarchy-models'), `#!/bin/bash
if [[ "$1" == "status" ]]; then
  printf '{"models":{}}\\n'
elif [[ "$1" == "network" ]]; then
  printf '%s\n' '{"schema":1,"models":{"spark1/deepseek-pair":{"recipe":"deepseek-pair","name":"DeepSeek Flash","kind":"text","unit":"active","host":"spark1","paired":true,"offline":""},"spark1/flux-img":{"recipe":"flux-img","name":"FLUX","kind":"image","unit":"active","host":"spark1","paired":true,"offline":""},"spark2/unpaired-llm":{"recipe":"unpaired-llm","name":"Unpaired","kind":"text","unit":"active","host":"spark2","paired":false,"offline":""},"spark3/offline-llm":{"recipe":"offline-llm","name":"Offline","kind":"text","unit":"active","host":"spark3","paired":true,"offline":"offline"},"spark4/stopped-llm":{"recipe":"stopped-llm","name":"Stopped","kind":"text","unit":"inactive","host":"spark4","paired":true,"offline":""}}}'
elif [[ "$1" == "overlay" ]]; then
  printf 'overlay:%s\\n' "$*" >> "${netLog}"
  printf '/tmp/net-ext.ts\\nomarchy-local-spark1\\ndeepseek-pair\\n'
fi
`, { mode: 0o755 });
  fs.writeFileSync(path.join(netBin, 'omarchy-models-warmup'), `#!/bin/bash
printf 'warmup:%s\\n' "$*" >> "${netLog}"
`, { mode: 0o755 });
  fs.writeFileSync(path.join(netBin, 'pi'), `#!/bin/bash
printf 'pi:%s\\n' "$*" >> "${netLog}"
printf '{"type":"message_update","assistantMessageEvent":{"type":"text_delta","contentIndex":0,"delta":"Built on spark1."}}\\n'
`, { mode: 0o755 });
  const srvNet = spawn(
    process.execPath,
    [path.join(netRoot, 'default/games/vibes-server.mjs'), '--ready-file', '/dev/stdout', '--no-idle-exit'],
    {
      env: { OMARCHY_PATH: netRoot, HOME: netHome, XDG_STATE_HOME: netState, XDG_RUNTIME_DIR: tmpRuntime, PATH: netBin },
      stdio: ['ignore', 'pipe', 'pipe'],
    }
  );
  let rNetLine = '';
  await new Promise((resolve, reject) => {
    srvNet.stdout.on('data', d => { rNetLine += d; if (rNetLine.includes('\n')) resolve(); });
    srvNet.on('exit', c => reject(new Error(`srvNet exited: ${c}`)));
  });
  try {
    const rNet = JSON.parse(rNetLine.trim());
    const uNet = new URL(rNet.shellOrigin);
    const bpNet = new URL(rNet.bootUrl).pathname + new URL(rNet.bootUrl).search;
    const bootNet = await req(uNet.port, 'GET', bpNet, { Host: uNet.host });
    assert.match(bootNet.body, /"agents":\[\{"id":"local","label":"Local Model"\}\]/, 'paired active network model must enable Local Model on boot');
    const cNet = String(bootNet.headers['set-cookie'] || '').split(';')[0];
    const tNet = bootNet.body.match(/"token":"([0-9a-f]{64})"/)[1];
    const hNet = { Host: uNet.host, Cookie: cNet, 'X-Vibes-Token': tNet, 'Sec-Fetch-Site': 'same-origin' };
    const postHNet = { ...hNet, Origin: rNet.shellOrigin, 'Content-Type': 'application/json' };

    const modelsRes = JSON.parse((await req(uNet.port, 'GET', '/api/models?agent=local', hNet)).body);
    assert.deepEqual(modelsRes.models, [{ id: 'spark1/deepseek-pair', label: 'DeepSeek Flash (spark1)' }], 'must expose only paired active online text network models');
    assert.equal(modelsRes.defaultModel, 'spark1/deepseek-pair');

    const netStream = await new Promise((resolve, reject) => {
      const sse = http.request({ hostname: '127.0.0.1', port: uNet.port, method: 'GET', path: '/api/events', headers: hNet }, res => {
        let b = '';
        res.on('data', chunk => {
          b += chunk.toString();
          if (b.includes('"type":"agent:done"') || b.includes('"type":"agent:error"')) { sse.destroy(); resolve(b); }
        });
        setTimeout(() => {
          req(uNet.port, 'POST', '/api/vibe', postHNet, JSON.stringify({ newGame: true, prompt: 'pong', agent: 'local', model: 'spark1/deepseek-pair' }));
        }, 80);
      });
      sse.on('error', () => {});
      sse.end();
      setTimeout(() => reject(new Error('Timed out waiting for network model turn')), 5000);
    });
    assert.match(netStream, /Built on spark1\./);
    const netCalls = fs.readFileSync(netLog, 'utf8');
    assert.ok(!netCalls.includes('warmup:'), 'network-shared model must not invoke local warmup');
    assert.match(netCalls, /overlay:overlay pi spark1\/deepseek-pair/);
    assert.match(netCalls, /pi:.*--provider omarchy-local-spark1 --model deepseek-pair/);
  } finally {
    srvNet.kill('SIGTERM');
    fs.rmSync(netRoot, { recursive: true, force: true });
    fs.rmSync(netHome, { recursive: true, force: true });
  }

  // Streaming thinking, live tool-call drafting, and step completion across all 5 agents.
  const streamBin = fs.mkdtempSync(path.join(os.tmpdir(), 'vibes-stream-bin-'));
  const claudeArgsFile = path.join(streamBin, 'claude-args.txt');
  fs.mkdirSync(path.join(tmpHome, '.codex'), { recursive: true });
  fs.writeFileSync(path.join(tmpHome, '.codex/models_cache.json'), JSON.stringify({
    models: [
      { slug: 'test-model', default_reasoning_level: 'low', supported_reasoning_levels: [{ effort: 'low' }, { effort: 'high' }] },
      { slug: 'long-task', supported_reasoning_levels: [{ effort: 'ultra' }, { effort: 'persistent' }] },
    ],
  }));
  const writeMockJsonl = (name, records, prelude = '') => {
    const body = records.map(r => `cat <<'JSON'\n${JSON.stringify(r)}\nJSON`).join('\n');
    fs.writeFileSync(path.join(streamBin, name), `#!/bin/bash\n${prelude}${body}\n`, { mode: 0o755 });
  };
  writeMockJsonl('pi', [
    { type: 'session', version: 3, id: 'pi-s-1' },
    { type: 'message_start', message: { role: 'assistant', content: [] } },
    { type: 'message_update', assistantMessageEvent: { type: 'thinking_start', contentIndex: 0 } },
    { type: 'message_update', assistantMessageEvent: { type: 'thinking_delta', contentIndex: 0, delta: 'Planning ' } },
    { type: 'message_update', assistantMessageEvent: { type: 'thinking_delta', contentIndex: 0, delta: 'hit effects.' } },
    { type: 'message_update', assistantMessageEvent: { type: 'toolcall_start', contentIndex: 1, id: 'tc1', toolName: 'write' } },
    { type: 'message_update', assistantMessageEvent: { type: 'toolcall_delta', contentIndex: 1, delta: JSON.stringify({ path: 'index.html', content: 'a\nb\nc\nd\ne\nf' }) } },
    { type: 'tool_execution_start', toolCallId: 'tc1', toolName: 'write', args: { path: 'index.html' } },
    { type: 'tool_execution_end', toolCallId: 'tc1', toolName: 'write', isError: false, durationMs: 420 },
    { type: 'message_update', assistantMessageEvent: { type: 'text_delta', contentIndex: 2, delta: 'Added hit flashes.' } },
    { type: 'message_end', message: { role: 'assistant', content: [{ type: 'thinking', thinking: 'Planning hit effects.' }, { type: 'text', text: 'Added hit flashes.' }] } },
  ]);
  writeMockJsonl('claude', [
    { type: 'stream_event', session_id: 'cl-1', event: { type: 'message_start' } },
    { type: 'stream_event', session_id: 'cl-1', event: { type: 'content_block_start', index: 0, content_block: { type: 'thinking' } } },
    { type: 'stream_event', session_id: 'cl-1', event: { type: 'content_block_delta', index: 0, delta: { type: 'thinking_delta', thinking: 'Checking physics loop' } } },
    { type: 'stream_event', session_id: 'cl-1', event: { type: 'content_block_start', index: 1, content_block: { type: 'tool_use', id: 'tu1', name: 'Edit' } } },
    { type: 'stream_event', session_id: 'cl-1', event: { type: 'content_block_delta', index: 1, delta: { type: 'input_json_delta', partial_json: JSON.stringify({ file_path: 'index.html' }) } } },
    { type: 'stream_event', session_id: 'cl-1', event: { type: 'content_block_start', index: 2, content_block: { type: 'text' } } },
    { type: 'stream_event', session_id: 'cl-1', event: { type: 'content_block_delta', index: 2, delta: { type: 'text_delta', text: 'Boosted speed.' } } },
    { type: 'assistant', session_id: 'cl-1', message: { content: [{ type: 'thinking', thinking: 'Checking physics loop' }, { type: 'tool_use', id: 'tu1', name: 'Edit', input: { file_path: 'index.html' } }, { type: 'text', text: 'Boosted speed.' }] } },
    { type: 'user', session_id: 'cl-1', message: { content: [{ type: 'tool_result', tool_use_id: 'tu1', is_error: false }] } },
    { type: 'result', session_id: 'cl-1', result: 'Boosted speed.' },
  ], `printf '%s\\n' "$@" > "${claudeArgsFile}"\n`);
  writeMockJsonl('agy', [
    { event: 'step_update', step_update: { conversation_id: 'agy-1', step_index: 1, state: 'ACTIVE', step_type: 'agent_response', thought_delta: 'Inspecting layout' } },
    { event: 'step_update', step_update: { conversation_id: 'agy-1', step_index: 2, state: 'ACTIVE', step_type: 'tool', tool_name: 'view_file', tool_info: { name: 'view_file', parameters: { Path: 'index.html' } } } },
    { event: 'step_update', step_update: { conversation_id: 'agy-1', step_index: 2, state: 'DONE', step_type: 'tool', tool_name: 'view_file', duration_seconds: 0.2, tool_info: { name: 'view_file', parameters: { Path: 'index.html' } } } },
    { event: 'step_update', step_update: { conversation_id: 'agy-1', step_index: 3, state: 'ACTIVE', step_type: 'agent_response', text_delta: 'Tuned camera.' } },
    { event: 'result', result: { conversation_id: 'agy-1', status: 'SUCCESS', response: 'Tuned camera.' } },
  ], `if [[ $1 == "models" ]]; then
  printf '%s\\n' 'calm  Calm' 'quick  Storm (Low)' 'slow  Storm (High)'
  exit 0
else
  printf '%s\\n' "$*" > "${streamBin}/agy-args"
fi
`);
  writeMockJsonl('codex', [
    { type: 'thread.started', thread_id: 'cx-1' },
    { type: 'item.updated', item: { id: 'r1', type: 'reasoning', text: '**Tuning gravity**' } },
    { type: 'item.completed', item: { id: 'r1', type: 'reasoning', text: '**Tuning gravity**\nLowering fall speed.' } },
    { type: 'item.started', item: { id: 'fc1', type: 'file_change', changes: [{ path: 'index.html', kind: 'update' }] } },
    { type: 'item.completed', item: { id: 'fc1', type: 'file_change', changes: [{ path: 'index.html', kind: 'update' }] } },
    { type: 'item.updated', item: { id: 'm1', type: 'agent_message', text: 'Gravity' } },
    { type: 'item.completed', item: { id: 'm1', type: 'agent_message', text: 'Gravity updated.' } },
  ], `printf '%s\\n' "$*" > "${streamBin}/codex-args"\n`);
  writeMockJsonl('opencode', [
    { type: 'reasoning', sessionID: 'oc-1', part: { type: 'reasoning', text: 'Checking audio synth' } },
    { type: 'tool_use', sessionID: 'oc-1', part: { type: 'tool', callID: 'oc-t1', tool: 'edit', state: { status: 'completed', input: { file_path: 'index.html' } } } },
    { type: 'text', sessionID: 'oc-1', part: { type: 'text', text: 'Sound polished.' } },
  ]);
  const claudeHome = path.join(tmpHome, '.claude');
  fs.mkdirSync(claudeHome, { recursive: true });
  fs.writeFileSync(path.join(claudeHome, 'settings.json'), JSON.stringify({ env: { CLAUDE_CODE_EFFORT_LEVEL: 'high' } }));
  const srv5 = spawn(
    process.execPath,
    [path.join(root, 'default/games/vibes-server.mjs'), '--ready-file', '/dev/stdout', '--no-idle-exit'],
    {
      env: {
        ...process.env, OMARCHY_PATH: root, HOME: tmpHome, XDG_STATE_HOME: tmpState, XDG_RUNTIME_DIR: tmpRuntime,
        OPENAI_API_KEY: 'sk-test', OMARCHY_AGENT_CLAUDE_HOME: claudeHome, CLAUDE_CODE_EFFORT_LEVEL: 'medium', PATH: `${streamBin}:${process.env.PATH}`,
      },
      stdio: ['ignore', 'pipe', 'pipe'],
    }
  );
  let r5Line = '';
  await new Promise((resolve, reject) => {
    srv5.stdout.on('data', d => { r5Line += d; if (r5Line.includes('\n')) resolve(); });
    srv5.on('exit', c => reject(new Error(`srv5 exited: ${c}`)));
  });
  try {
    const r5 = JSON.parse(r5Line.trim());
    const u5 = new URL(r5.shellOrigin);
    const bp5 = new URL(r5.bootUrl).pathname + new URL(r5.bootUrl).search;
    const boot5 = await req(u5.port, 'GET', bp5, { Host: u5.host });
    const c5 = String(boot5.headers['set-cookie'] || '').split(';')[0];
    const t5 = boot5.body.match(/"token":"([0-9a-f]{64})"/)[1];
    const h5 = { Host: u5.host, Cookie: c5, 'X-Vibes-Token': t5, 'Sec-Fetch-Site': 'same-origin' };
    const postH5 = { ...h5, Origin: r5.shellOrigin, 'Content-Type': 'application/json' };

    const collectTurn = (agent, options = {}) => new Promise((resolve, reject) => {
      const evs = [];
      const sse = http.request({ hostname: '127.0.0.1', port: u5.port, method: 'GET', path: '/api/events', headers: h5 }, res => {
        let b = '';
        res.on('data', chunk => {
          b += chunk.toString();
          let idx;
          while ((idx = b.indexOf('\n\n')) !== -1) {
            const blk = b.slice(0, idx); b = b.slice(idx + 2);
            for (const l of blk.split('\n')) if (l.startsWith('data: ')) {
              const ev = JSON.parse(l.slice(6));
              evs.push(ev);
              if (ev.type === 'agent:done' || ev.type === 'agent:error') { sse.destroy(); resolve(evs); }
            }
          }
        });
        setTimeout(() => {
          req(u5.port, 'POST', '/api/vibe', postH5, JSON.stringify({ game: 'demo-test', prompt: 'polish', agent, ...options }));
        }, 80);
      });
      sse.on('error', () => {});
      sse.end();
      setTimeout(() => reject(new Error(`Timed out waiting for ${agent} streaming turn`)), 5000);
    });

    const joinText = (evs, type) => evs.filter(e => e.type === type).map(e => e.text).join('');

    const piEvs = await collectTurn('pi');
    assert.equal(joinText(piEvs, 'agent:thinking'), 'Planning hit effects.');
    assert.equal(joinText(piEvs, 'agent:delta'), 'Added hit flashes.');
    assert.ok(piEvs.some(e => e.type === 'agent:activity' && e.id === 'tc1' && e.label === 'Writing index.html' && e.detail === '5 lines'), 'pi toolcall_delta must upgrade filename and line count');
    assert.ok(piEvs.some(e => e.type === 'agent:activity' && e.id === 'tc1' && e.state === 'done'), 'pi tool_execution_end must finish activity');

    const claudeEvs = await collectTurn('claude');
    assert.doesNotMatch(fs.readFileSync(claudeArgsFile, 'utf8'), /--effort|--settings/, 'leave the agent default alone');
    assert.match(fs.readFileSync(claudeArgsFile, 'utf8'), /--include-partial-messages/, 'claude must enable --include-partial-messages');
    assert.equal(joinText(claudeEvs, 'agent:thinking'), 'Checking physics loop', 'claude thinking must stream once without assistant-message duplication');
    assert.equal(joinText(claudeEvs, 'agent:delta'), 'Boosted speed.', 'claude text must stream once without assistant-message duplication');
    assert.ok(claudeEvs.some(e => e.type === 'agent:activity' && e.id === 'tu1' && e.label === 'Editing index.html' && e.state === 'done'));

    const claude = JSON.parse((await req(u5.port, 'GET', '/api/models?agent=claude', h5)).body);
    await collectTurn('claude', { model: 'opus', effort: 'low' });
    const args = fs.readFileSync(claudeArgsFile, 'utf8').split('\n');
    const settings = args.indexOf('--settings');
    assert.equal(settings < 0 ? undefined : JSON.parse(args[settings + 1]).env?.CLAUDE_CODE_EFFORT_LEVEL, 'low', 'override the configured Claude environment for this turn');
    assert.equal(claude.models.find(m => m.id === 'opus').defaultEffort, 'high', 'Claude settings.env takes priority over the process environment');

    const agyModels = async () => JSON.parse((await req(u5.port, 'GET', '/api/models?agent=agy', h5)).body);
    assert.equal((await agyModels()).models.find(m => m.label === 'Storm').id, 'slow');
    const agyDir = path.join(tmpHome, '.gemini/antigravity-cli');
    fs.mkdirSync(agyDir, { recursive: true });
    fs.writeFileSync(path.join(agyDir, 'settings.json'), JSON.stringify({ model: 'quick' }));
    const agy = await agyModels();
    assert.equal(agy.defaultModel, 'quick', 'grouping thinking levels must preserve the configured model ID');
    assert.deepEqual(agy.models.filter(m => m.label === 'Storm'), [{ id: 'quick', label: 'Storm', efforts: ['low', 'high'], defaultEffort: 'low' }]);
    const agyEvs = await collectTurn('agy', { model: agy.defaultModel, effort: 'high' });
    assert.match(fs.readFileSync(path.join(streamBin, 'agy-args'), 'utf8'), /--model slow/);
    assert.equal(joinText(agyEvs, 'agent:thinking'), 'Inspecting layout');
    assert.equal(joinText(agyEvs, 'agent:delta'), 'Tuned camera.');
    assert.ok(agyEvs.some(e => e.type === 'agent:activity' && e.label === 'Reading index.html' && e.state === 'done'), 'agy tool_info.parameters.Path must format file label');

    const codexModels = async () => JSON.parse((await req(u5.port, 'GET', '/api/models?agent=codex', h5)).body).models;
    const config = path.join(tmpHome, '.codex/config.toml');
    fs.writeFileSync(config, '[profiles.unused]\nmodel_reasoning_effort = "high"\n');
    const codex = await codexModels();
    assert.equal(codex[0].defaultEffort, 'low', 'an inactive profile must not override the model default');
    fs.writeFileSync(config, 'model_reasoning_effort = "persistent"\n');
    const configured = await codexModels();
    assert.equal(configured[1].defaultEffort, 'persistent', 'refresh preferences even with a cached catalog');
    assert.equal(configured[0].defaultEffort, undefined, 'do not guess an unsupported level');
    assert.deepEqual(codex[0].efforts, ['low', 'high']);
    assert.deepEqual(codex[1].efforts, ['ultra', 'persistent']);
    const unsupported = { game: 'demo-test', prompt: 'polish', agent: 'codex', model: 'test-model', effort: 'persistent' };
    assert.equal((await req(u5.port, 'POST', '/api/vibe', postH5, JSON.stringify(unsupported))).status, 400);
    const codexEvs = await collectTurn('codex', { model: 'test-model', effort: 'high' });
    assert.match(fs.readFileSync(path.join(streamBin, 'codex-args'), 'utf8'), /--model test-model --effort high/);
    assert.equal(joinText(codexEvs, 'agent:thinking'), '**Tuning gravity**\nLowering fall speed.', 'codex reasoning snapshots must emit incremental deltas without duplication');
    assert.equal(joinText(codexEvs, 'agent:delta'), 'Gravity updated.', 'codex agent_message snapshots must emit incremental deltas without duplication');
    assert.ok(codexEvs.some(e => e.type === 'agent:activity' && e.label === 'Editing index.html' && e.state === 'done'));
    await collectTurn('codex', { model: 'long-task', effort: 'persistent' });
    assert.match(fs.readFileSync(path.join(streamBin, 'codex-args'), 'utf8'), /--model long-task --effort persistent resume cx-1/);

    const ocEvs = await collectTurn('opencode');
    assert.equal(joinText(ocEvs, 'agent:thinking'), 'Checking audio synth');
    assert.equal(joinText(ocEvs, 'agent:delta'), 'Sound polished.');
    assert.ok(ocEvs.some(e => e.type === 'agent:activity' && e.label === 'Editing index.html' && e.state === 'done'));
  } finally {
    srv5.kill('SIGTERM');
    fs.rmSync(streamBin, { recursive: true, force: true });
  }
} finally {
  server.kill('SIGTERM');
  fs.rmSync(tmpHome, { recursive: true, force: true });
  fs.rmSync(tmpRuntime, { recursive: true, force: true });
  fs.rmSync(outsideDir, { recursive: true, force: true });
}
NODE

pass "Game Vibes Studio enforces cross-origin isolation, auth guards, and live hot-reload"

# Verify omarchy studio game routes straight to Game Vibes Studio --new
# with the requested agent/local model pre-selected.
make_tmp=$(mktemp -d)
trap 'rm -rf "$make_tmp"' EXIT
mkdir -p "$make_tmp/bin"
cat >"$make_tmp/bin/omarchy-games-vibes-launch" <<'SH'
#!/bin/bash
printf 'launch:%s\n' "$*"
SH
cat >"$make_tmp/bin/omarchy-agent" <<'SH'
#!/bin/bash
printf 'agent:%s\n' "$*"
SH
chmod +x "$make_tmp/bin/omarchy-games-vibes-launch" "$make_tmp/bin/omarchy-agent"

out=$(PATH="$make_tmp/bin:$PATH" "$ROOT/bin/omarchy-studio" --new game)
[[ $out == "launch:--new" ]] || fail "omarchy studio game: got '$out'"
pass "omarchy studio game opens New Game Studio"

out=$(PATH="$make_tmp/bin:$PATH" "$ROOT/bin/omarchy-studio" --new --agent claude game)
[[ $out == "launch:--new --agent claude" ]] || fail "omarchy studio --agent claude game: got '$out'"
pass "omarchy studio --agent claude game pre-selects claude"

out=$(PATH="$make_tmp/bin:$PATH" "$ROOT/bin/omarchy-studio" --new --local-model qwen4-35b-a3b-gufo game)
[[ $out == "launch:--new --agent local --model qwen4-35b-a3b-gufo" ]] || fail "omarchy studio --local-model game: got '$out'"
pass "omarchy studio --local-model game pre-selects local model"

out=$(PATH="$make_tmp/bin:$PATH" "$ROOT/bin/omarchy-studio" --new --provider fireworks game)
[[ $out == *"agent:--provider fireworks"* ]] || fail "omarchy studio --provider fireworks game: got '$out'"
pass "unsupported provider still falls back to omarchy-agent"

