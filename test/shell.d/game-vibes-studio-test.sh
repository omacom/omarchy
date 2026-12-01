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
import assert from 'node:assert/strict';
import { spawn } from 'node:child_process';

const root = process.argv[2];
const tmpHome = fs.mkdtempSync(path.join(os.tmpdir(), 'vibes-test-home-'));
const tmpState = path.join(tmpHome, '.local', 'state');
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
  assert.match(setCookie, /vibes_session=[0-9a-f]{64}/);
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
  }, JSON.stringify({ newGame: true }));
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

  // Music mute preference persists server-side across restarts (different shell ports).
  r = await req(shellUrl.port, 'POST', '/api/prefs', {
    Host: shellUrl.host, Cookie: cookie, 'X-Vibes-Token': token,
    Origin: ready.shellOrigin, 'Sec-Fetch-Site': 'same-origin', 'Content-Type': 'application/json',
  }, JSON.stringify({ musicMuted: true }));
  assert.equal(r.status, 200);
  assert.equal(JSON.parse(r.body).prefs.musicMuted, true);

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
    assert.match(boot2.body, /"prefs":\{"musicMuted":true\}/, 'musicMuted preference must survive shell port change');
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
          }, JSON.stringify({ game: 'demo-test' }));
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
} finally {
  server.kill('SIGTERM');
  fs.rmSync(tmpHome, { recursive: true, force: true });
  fs.rmSync(tmpRuntime, { recursive: true, force: true });
  fs.rmSync(outsideDir, { recursive: true, force: true });
}
NODE

pass "Game Vibes Studio enforces cross-origin isolation, auth guards, and live hot-reload"

# Verify omarchy-agent-make game routes straight to Game Vibes Studio --new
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

out=$(PATH="$make_tmp/bin:$PATH" "$ROOT/bin/omarchy-agent-make" game)
[[ $out == "launch:--new" ]] || fail "omarchy-agent-make game: got '$out'"
pass "omarchy-agent-make game opens New Game Studio"

out=$(PATH="$make_tmp/bin:$PATH" "$ROOT/bin/omarchy-agent-make" --agent claude game)
[[ $out == "launch:--new --agent claude" ]] || fail "omarchy-agent-make --agent claude game: got '$out'"
pass "omarchy-agent-make --agent claude game pre-selects claude"

out=$(PATH="$make_tmp/bin:$PATH" "$ROOT/bin/omarchy-agent-make" --local-model qwen3.8-27b-gufo game)
[[ $out == "launch:--new --agent local --model qwen3.8-27b-gufo" ]] || fail "omarchy-agent-make --local-model game: got '$out'"
pass "omarchy-agent-make --local-model game pre-selects local model"

out=$(PATH="$make_tmp/bin:$PATH" "$ROOT/bin/omarchy-agent-make" --provider fireworks game)
[[ $out == *"agent:--provider fireworks"* ]] || fail "omarchy-agent-make --provider fireworks game: got '$out'"
pass "unsupported provider still falls back to omarchy-agent"

