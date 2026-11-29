#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Verify Game Vibes Studio's security isolation (one-time boot nonce, HttpOnly
# cookie, Host/Origin/Sec-Fetch-Site checks, cross-origin games port, path
# traversal guard, mode-0600 runtime IPC descriptor) and live SSE hot-reload.
/usr/bin/node - "$ROOT" <<'NODE'
import http from 'node:http';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import assert from 'node:assert/strict';
import { spawn } from 'node:child_process';

const root = process.argv[2];
const tmpHome = fs.mkdtempSync(path.join(os.tmpdir(), 'vibes-test-home-'));
const tmpRuntime = fs.mkdtempSync(path.join(os.tmpdir(), 'vibes-test-run-'));
const demoDir = path.join(tmpHome, 'Games', 'vibes', 'demo-test');
fs.mkdirSync(demoDir, { recursive: true });
fs.writeFileSync(
  path.join(demoDir, 'index.html'),
  '<!doctype html><html><head><title>Demo Test</title><meta name="description" content="A test game"></head><body><h1>DEMO</h1></body></html>'
);

const server = spawn(
  '/usr/bin/node',
  [path.join(root, 'default/games/vibes-server.mjs'), '--print-ready', '--no-idle-exit'],
  {
    env: { ...process.env, OMARCHY_PATH: root, HOME: tmpHome, XDG_RUNTIME_DIR: tmpRuntime },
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

function req(port, method, urlPath, headers = {}, body = null) {
  return new Promise((resolve, reject) => {
    const r = http.request({ hostname: '127.0.0.1', port, method, path: urlPath, headers }, res => {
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

  // Refreshing with cookie succeeds.
  r = await req(shellUrl.port, 'GET', '/game-vibes', { Host: shellUrl.host, Cookie: cookie });
  assert.equal(r.status, 200);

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

  // Games origin serves game HTML with bridge, serves three.min.js, blocks traversal & POST.
  r = await req(gamesUrl.port, 'GET', '/demo-test/index.html', { Host: gamesUrl.host });
  assert.equal(r.status, 200);
  assert.match(r.body, /vibes:leave/);

  r = await req(gamesUrl.port, 'GET', '/three.min.js', { Host: gamesUrl.host });
  assert.equal(r.status, 200);

  r = await req(gamesUrl.port, 'GET', '/demo-test/..%2f..%2f..%2fetc/passwd', { Host: gamesUrl.host });
  assert.ok(r.status === 403 || r.status === 404);

  r = await req(gamesUrl.port, 'POST', '/api/vibe', { Host: gamesUrl.host });
  assert.equal(r.status, 403);

  // Live SSE hot-reload fires when the watched game changes on disk.
  r = await req(shellUrl.port, 'POST', '/api/watch', {
    Host: shellUrl.host, Cookie: cookie, 'X-Vibes-Token': token,
    Origin: ready.shellOrigin, 'Sec-Fetch-Site': 'same-origin', 'Content-Type': 'application/json',
  }, JSON.stringify({ game: 'demo-test' }));
  assert.equal(r.status, 200);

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

  // Runtime IPC file is strictly owner-only (0600).
  const mode = fs.statSync(path.join(tmpRuntime, 'omarchy-game-vibes.json')).mode & 0o777;
  assert.equal(mode, 0o600);
} finally {
  server.kill('SIGTERM');
  fs.rmSync(tmpHome, { recursive: true, force: true });
  fs.rmSync(tmpRuntime, { recursive: true, force: true });
}
NODE

pass "Game Vibes Studio enforces cross-origin isolation, auth guards, and live hot-reload"
