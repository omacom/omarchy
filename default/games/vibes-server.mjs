#!/usr/bin/env node

// Game Vibes Studio: the shared studio server, with games served from a second
// loopback port so untrusted games cannot access the shell's token or invoke
// the coding agent.

import http from 'node:http';
import fs from 'node:fs';
import path from 'node:path';
import crypto from 'node:crypto';
import { execFileSync } from 'node:child_process';
import { OMARCHY_PATH, OMARCHY_BIN, HOME, STATE_DIR } from '../studio/agents.mjs';
import {
  startStudio, shellOrigin, activeTurns, broadcast, broadcastList, forgetItem, rememberItem,
  SLUG_RE, isContainedDir, readFilePrefix, readJsonBody, sendJson, parseRequestUrl, verifyShellSecurity,
} from '../studio/server.mjs';

const VIBES_DIR = path.join(HOME, 'Games', 'vibes');
const SHIPPED_DIR = path.join(OMARCHY_PATH, 'default', 'games', 'vibes');
const PREFS_FILE = path.join(STATE_DIR, 'omarchy', 'game-vibes.json');

let gamesHost = '';
let gamesOrigin = '';
const snapshots = new Map();      // gameSlug -> Array<Map<relPath, Buffer>> (capped stack)
const MAX_UNDO_STEPS = 10;

const MIME = {
  '.html': 'text/html; charset=utf-8',
  '.js': 'text/javascript; charset=utf-8',
  '.css': 'text/css; charset=utf-8',
  '.svg': 'image/svg+xml; charset=utf-8',
  '.png': 'image/png',
  '.jpg': 'image/jpeg',
  '.jpeg': 'image/jpeg',
  '.webp': 'image/webp',
  '.gif': 'image/gif',
  '.json': 'application/json; charset=utf-8',
  '.wav': 'audio/wav',
  '.mp3': 'audio/mpeg',
  '.ogg': 'audio/ogg',
  '.woff2': 'font/woff2',
};

function listGames() {
  const map = new Map();
  const shippedSet = new Set();
  const scan = (baseDir, shipped) => {
    let entries = [];
    try { entries = fs.readdirSync(baseDir, { withFileTypes: true }); } catch { return; }
    for (const entry of entries) {
      if (!entry.isDirectory() || entry.isSymbolicLink() || !SLUG_RE.test(entry.name)) continue;
      const dir = isContainedDir(baseDir, entry.name);
      if (!dir) continue;
      const html = readFilePrefix(path.join(dir, 'index.html'), 8192);
      if (html === null) continue;
      if (shipped) shippedSet.add(entry.name);
      const titleMatch = html.match(/<title>([^<]*)<\/title>/i);
      const blurbMatch = html.match(/<meta\s+name=["']description["']\s+content=["']([^"']*)["']/i);
      const undoDepth = snapshots.get(entry.name)?.length || 0;
      map.set(entry.name, {
        name: entry.name,
        title: (titleMatch?.[1] || entry.name).trim(),
        blurb: (blurbMatch?.[1] || '').trim(),
        icon: fs.existsSync(path.join(dir, 'icon.svg')),
        shipped,
        overridesShipped: !shipped && shippedSet.has(entry.name),
        undoDepth,
      });
    }
  };
  scan(SHIPPED_DIR, true);
  scan(VIBES_DIR, false);
  return [...map.values()].sort((a, b) => a.name.localeCompare(b.name));
}

function resolveGameDir(slug) {
  if (!SLUG_RE.test(slug)) return null;
  const userDir = isContainedDir(VIBES_DIR, slug);
  if (userDir && readFilePrefix(path.join(userDir, 'index.html'), 1) !== null) return { dir: userDir, shipped: false };
  const shippedDir = isContainedDir(SHIPPED_DIR, slug);
  if (shippedDir && readFilePrefix(path.join(shippedDir, 'index.html'), 1) !== null) return { dir: shippedDir, shipped: true };
  return null;
}

function snapshotGame(slug) {
  const dir = path.join(VIBES_DIR, slug);
  if (!fs.existsSync(dir)) return;
  const snap = new Map();
  const walk = (rel = '') => {
    const abs = path.join(dir, rel);
    for (const entry of fs.readdirSync(abs, { withFileTypes: true })) {
      if (entry.name.startsWith('.')) continue;
      const childRel = rel ? path.join(rel, entry.name) : entry.name;
      const childAbs = path.join(dir, childRel);
      if (entry.isDirectory()) walk(childRel);
      else if (entry.isFile()) {
        const st = fs.statSync(childAbs);
        if (st.size <= 2 * 1024 * 1024) snap.set(childRel, fs.readFileSync(childAbs));
      }
    }
  };
  try {
    walk();
    const stack = snapshots.get(slug) || [];
    stack.push(snap);
    if (stack.length > MAX_UNDO_STEPS) stack.shift();
    snapshots.set(slug, stack);
  } catch {}
}

function restoreSnapshot(slug) {
  const stack = snapshots.get(slug);
  if (!stack || !stack.length) return false;
  const dir = isContainedDir(VIBES_DIR, slug);
  if (!dir) return false;
  const snap = stack.pop();
  if (!stack.length) snapshots.delete(slug);
  for (const [rel, buf] of snap.entries()) {
    const parts = rel.split(path.sep).filter(Boolean);
    if (!parts.length || parts.some(p => p === '.' || p === '..' || p.startsWith('.'))) continue;
    let cur = dir;
    let safe = true;
    for (const seg of parts.slice(0, -1)) {
      cur = path.join(cur, seg);
      try {
        const st = fs.lstatSync(cur);
        if (!st.isDirectory() || st.isSymbolicLink()) { safe = false; break; }
      } catch {
        fs.mkdirSync(cur, { mode: 0o755 });
      }
    }
    if (!safe) continue;
    const target = path.join(cur, parts.at(-1));
    if (!target.startsWith(dir + path.sep)) continue;
    const tmp = path.join(cur, `.vibes-undo-${process.pid}-${crypto.randomBytes(6).toString('hex')}`);
    try {
      fs.writeFileSync(tmp, buf, { flag: 'wx', mode: 0o644 });
      fs.renameSync(tmp, target);
    } catch {
      try { fs.unlinkSync(tmp); } catch {}
    }
  }
  return true;
}

function duplicateGame(slug, targetSlug) {
  if (!SLUG_RE.test(slug) || !SLUG_RE.test(targetSlug)) return { error: 'Invalid game name (lowercase letters, digits, dashes only)' };
  const resolved = resolveGameDir(slug);
  if (!resolved) return { error: `No game called ${slug}` };
  const dest = path.join(VIBES_DIR, targetSlug);
  try { fs.lstatSync(dest); return { error: `A game called ${targetSlug} already exists` }; } catch {}
  try {
    execFileSync(path.join(OMARCHY_BIN, 'omarchy-games-vibes-copy'), [slug, targetSlug], {
      encoding: 'utf8',
      timeout: 10000,
    });
    const destDir = isContainedDir(VIBES_DIR, targetSlug);
    if (destDir) {
      const indexPath = path.join(destDir, 'index.html');
      try {
        const html = fs.readFileSync(indexPath, 'utf8');
        const updated = html.replace(/(\b(?:const|let|var)\s+NAME\s*=\s*)(['"`])[^'"`]*\2/, `$1'${targetSlug}'`);
        if (updated !== html) fs.writeFileSync(indexPath, updated, 'utf8');
      } catch {}
    }
    rememberItem(targetSlug);
    return { ok: true, game: targetSlug };
  } catch (err) {
    return { error: err.stderr?.trim() || err.message || 'Failed to duplicate game' };
  }
}

function deleteUserGame(slug) {
  if (!SLUG_RE.test(slug)) return { error: 'Invalid game name' };
  if (activeTurns.has(slug)) return { error: 'Stop the running agent before removing this game' };
  const dir = isContainedDir(VIBES_DIR, slug);
  if (!dir) return { error: 'Shipped games cannot be deleted' };
  try {
    fs.rmSync(dir, { recursive: true, force: true });
    forgetItem(slug);
    snapshots.delete(slug);
    const reverted = Boolean(isContainedDir(SHIPPED_DIR, slug));
    return { ok: true, reverted };
  } catch (err) {
    return { error: err.message || 'Failed to delete game' };
  }
}

function ensureEditableCopy(slug) {
  const resolved = resolveGameDir(slug);
  if (!resolved) return { error: `No game called ${slug}` };
  if (!resolved.shipped) return { dir: resolved.dir, copied: false };
  execFileSync(path.join(OMARCHY_BIN, 'omarchy-games-vibes-copy'), [slug], {
    encoding: 'utf8',
    timeout: 10000,
  });
  rememberItem(slug);
  return { dir: path.join(VIBES_DIR, slug), copied: true };
}

function readPrefs() {
  try {
    const data = JSON.parse(fs.readFileSync(PREFS_FILE, 'utf8'));
    return { musicMuted: Boolean(data?.musicMuted), launcherTheme: String(data?.launcherTheme ?? '') };
  } catch {
    return { musicMuted: false, launcherTheme: '' };
  }
}

function writePrefs(patch) {
  const next = { ...readPrefs() };
  if (typeof patch?.musicMuted === 'boolean') next.musicMuted = patch.musicMuted;
  if (/^[a-z]{1,32}$/.test(patch?.launcherTheme ?? '')) next.launcherTheme = patch.launcherTheme;
  try {
    fs.mkdirSync(path.dirname(PREFS_FILE), { recursive: true });
    fs.writeFileSync(PREFS_FILE, JSON.stringify(next) + '\n', { mode: 0o600 });
  } catch {}
  return next;
}

function buildGamePrompt(slug, userPrompt, isFirstTurn, isNewGame) {
  const skillPath = path.join(OMARCHY_PATH, 'default', 'agents', 'skills', 'omarchy-make-game', 'SKILL.md');
  if (isNewGame) {
    if (!isFirstTurn) return userPrompt;
    return [
      `Create a new Game Vibes game in ~/Games/vibes/<slug>/index.html (and icon.svg) following ${skillPath}.`,
      `IMPORTANT: You are running inside Game Vibes Studio. It is already open and automatically loads new games from ~/Games/vibes — NEVER run omarchy-games-vibes-launch or open any browser window.`,
      `Share brief 1-line progress notes as you work so the player can follow along, and keep your final reply concise (1-3 sentences describing what you built and the controls).`,
      ``,
      `User request: ${userPrompt}`,
    ].join('\n');
  }
  if (!isFirstTurn) return userPrompt;
  return [
    `You are live-editing the Game Vibes game "${slug}" in ${path.join(VIBES_DIR, slug)} (main file: index.html).`,
    `Follow the omarchy-make-game conventions in ${skillPath}: keep the frame (pause/Esc/Q/theme PALETTE) intact and edit index.html in place.`,
    `IMPORTANT: You are running inside Game Vibes Studio. The game is already open beside you and hot-reloads automatically as soon as you save — NEVER run omarchy-games-vibes-launch or open any browser window.`,
    `Share brief 1-line progress notes as you work, and keep your final response short (1-3 sentences summarizing what changed).`,
    ``,
    `Requested change: ${userPrompt}`,
  ].join('\n');
}

async function gameRoute(req, res, url) {
  // Sandboxed SVG icons for the Studio launcher / top bar.
  const iconMatch = req.method === 'GET' && url.pathname.match(/^\/icons\/([a-z0-9][a-z0-9-]*)\.svg$/);
  if (iconMatch) {
    const err = verifyShellSecurity(req, { requireToken: false });
    if (err) return sendJson(res, 403, { error: err });
    const resolved = resolveGameDir(iconMatch[1]);
    if (!resolved) { res.writeHead(404); return res.end(); }
    const svgPath = path.join(resolved.dir, 'icon.svg');
    let fd;
    try {
      fd = fs.openSync(svgPath, fs.constants.O_RDONLY | fs.constants.O_NONBLOCK | fs.constants.O_NOFOLLOW);
      if (!fs.fstatSync(fd).isFile()) { fs.closeSync(fd); res.writeHead(404); return res.end(); }
    } catch {
      res.writeHead(404); return res.end();
    }
    res.writeHead(200, {
      'Content-Type': 'image/svg+xml; charset=utf-8',
      'Cache-Control': 'no-store',
      'Content-Security-Policy': "sandbox",
      'X-Content-Type-Options': 'nosniff',
    });
    return fs.createReadStream(null, { fd, autoClose: true }).pipe(res);
  }

  if (req.method === 'POST' && url.pathname === '/api/prefs') {
    const body = await readJsonBody(req).catch(() => ({}));
    return sendJson(res, 200, { ok: true, prefs: writePrefs(body) });
  }

  if (req.method === 'POST' && url.pathname === '/api/game/duplicate') {
    const body = await readJsonBody(req).catch(() => ({}));
    const game = typeof body.game === 'string' ? body.game.trim() : '';
    const name = typeof body.name === 'string' ? body.name.trim() : '';
    const result = duplicateGame(game, name);
    if (result.error) return sendJson(res, 400, result);
    broadcastList();
    return sendJson(res, 200, result);
  }

  if (req.method === 'POST' && url.pathname === '/api/game/delete') {
    const body = await readJsonBody(req).catch(() => ({}));
    const game = typeof body.game === 'string' ? body.game.trim() : '';
    const result = deleteUserGame(game);
    if (result.error) return sendJson(res, 400, result);
    broadcastList();
    if (result.reverted) broadcast({ type: 'reload', game, file: 'reverted to shipped', at: Date.now() });
    return sendJson(res, 200, result);
  }
}

function buildGameBridgeScript() {
  return `<script>
(function () {
  var PARENT_ORIGIN = ${JSON.stringify(shellOrigin)};
  if (window.parent === window) return;
  try { history.pushState({ vibesBridge: 1 }, '', location.href); } catch (e) {}
  var post = function (msg) { try { window.parent.postMessage(msg, PARENT_ORIGIN); } catch (e) {} };
  history.back = function () { post({ type: 'vibes:leave' }); };
  window.addEventListener('popstate', function () { post({ type: 'vibes:leave' }); });
  var bridgeHeld = new Set();
  window.addEventListener('keydown', function (e) { if (e.code) bridgeHeld.add(e.code); }, true);
  window.addEventListener('keyup', function (e) { if (e.code) bridgeHeld.delete(e.code); }, true);
  window.addEventListener('blur', function (e) {
    bridgeHeld.forEach(function (code) {
      window.dispatchEvent(new KeyboardEvent('keyup', { code: code, bubbles: true }));
    });
    bridgeHeld.clear();
    e.stopImmediatePropagation();
  }, true);
  var addPauseHint = function () {
    var pausedBox = document.querySelector('#paused > div');
    if (!pausedBox || pausedBox.querySelector('.vibes-studio-hint')) return;
    var style = document.createElement('style');
    style.textContent = '#paused > div p { pointer-events: auto; cursor: pointer; padding: 3px 10px; border-radius: 2px; transition: background 80ms; } #paused > div p:hover { background: color-mix(in srgb, var(--accent, #7aa2f7) 18%, transparent); }';
    document.head.appendChild(style);
    var firstLine = pausedBox.querySelector('p:not(.leave)');
    if (firstLine) {
      firstLine.addEventListener('click', function (e) {
        e.stopPropagation();
        window.dispatchEvent(new KeyboardEvent('keydown', { code: 'Escape', key: 'Escape', bubbles: true }));
      });
    }
    var leaveLine = pausedBox.querySelector('.leave');
    if (leaveLine) {
      leaveLine.addEventListener('click', function (e) {
        e.stopPropagation();
        post({ type: 'vibes:leave' });
      });
    }
    var p = document.createElement('p');
    p.className = 'vibes-studio-hint';
    p.innerHTML = 'Press <span class="key">V</span> to open Vibe Studio';
    p.addEventListener('click', function (e) {
      e.stopPropagation();
      post({ type: 'vibes:vibe' });
    });
    pausedBox.appendChild(p);
  };
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', addPauseHint);
  else addPauseHint();
  window.addEventListener('keydown', function (e) {
    var key = e.key.toLowerCase();
    if (e.altKey && !e.ctrlKey && !e.metaKey && key === 'v') { e.preventDefault(); post({ type: 'vibes:toggle-vibe' }); return; }
    if (e.altKey && !e.ctrlKey && !e.metaKey && key === 'f') { e.preventDefault(); post({ type: 'vibes:fullscreen' }); return; }
    if (e.ctrlKey || e.metaKey || e.altKey) return;
    // Older copies of the game template show this dialog without a key handler.
    if ((e.code === 'Escape' || key === 'q') &&
        document.querySelector('.screen.show:not([id]) > div > h1')?.textContent === 'NO 3D') {
      e.preventDefault();
      post({ type: 'vibes:leave' });
      return;
    }
    if (!document.querySelector('#title.show, #paused.show, #over.show')) return;
    if (key === 'v') { e.preventDefault(); post({ type: 'vibes:vibe' }); }
    else if (key === 'r') { e.preventDefault(); post({ type: 'vibes:reload' }); }
    else if (key === 'f') { e.preventDefault(); post({ type: 'vibes:fullscreen' }); }
  }, true);
  window.addEventListener('error', function (e) {
    post({ type: 'vibes:error', message: e.message || String(e.error || 'Runtime error'), line: e.lineno || 0 });
  });
  window.addEventListener('unhandledrejection', function (e) {
    post({ type: 'vibes:error', message: String(e.reason?.message || e.reason || 'Unhandled promise rejection'), line: 0 });
  });
  window.addEventListener('message', function (e) {
    if (e.origin !== PARENT_ORIGIN || !e.data) return;
    if (e.data.type === 'vibes:palette' && e.data.palette) {
      for (var k in e.data.palette) document.documentElement.style.setProperty('--' + k, e.data.palette[k]);
      try { window.dispatchEvent(new CustomEvent('vibes:palette', { detail: e.data.palette })); } catch (err) {}
    }
  });
})();
</script>`;
}

const gamesServer = http.createServer((req, res) => {
  if (req.method !== 'GET' || req.headers.host !== gamesHost) {
    res.writeHead(403, { 'Content-Type': 'text/plain' });
    return res.end('Forbidden');
  }

  const url = parseRequestUrl(req, gamesOrigin);
  if (!url) {
    res.writeHead(400, { 'Content-Type': 'text/plain' });
    return res.end('Bad Request');
  }
  if (url.pathname === '/three.min.js') {
    const file = path.join(SHIPPED_DIR, 'three.min.js');
    if (!fs.existsSync(file)) { res.writeHead(404); return res.end(); }
    res.writeHead(200, { 'Content-Type': MIME['.js'], 'Cache-Control': 'public, max-age=3600' });
    return fs.createReadStream(file).pipe(res);
  }

  const parts = url.pathname.replace(/^\/+/, '').split('/');
  const slug = parts[0];
  const rel = parts.slice(1).join('/') || 'index.html';
  const resolved = resolveGameDir(slug);
  if (!resolved) { res.writeHead(404); return res.end('Game not found'); }

  let decodedRel;
  try { decodedRel = decodeURIComponent(rel); } catch {
    res.writeHead(400); return res.end('Bad path');
  }
  const relParts = decodedRel.split('/');
  if (!relParts.length || relParts.some(seg => !seg || seg === '.' || seg === '..' || seg.startsWith('.'))) {
    res.writeHead(403); return res.end('Forbidden');
  }

  const target = path.resolve(resolved.dir, decodedRel);
  const baseReal = fs.realpathSync(resolved.dir);
  if (target !== resolved.dir && !target.startsWith(resolved.dir + path.sep)) {
    res.writeHead(403); return res.end('Forbidden');
  }
  let targetReal;
  try { targetReal = fs.realpathSync(target); } catch {
    res.writeHead(404); return res.end('Not found');
  }
  if (targetReal !== baseReal && !targetReal.startsWith(baseReal + path.sep)) {
    res.writeHead(403); return res.end('Forbidden');
  }

  const ext = path.extname(targetReal).toLowerCase();
  const mime = MIME[ext];
  if (!mime) {
    res.writeHead(403); return res.end('Forbidden');
  }

  let fd;
  try {
    fd = fs.openSync(targetReal, fs.constants.O_RDONLY | fs.constants.O_NONBLOCK | fs.constants.O_NOFOLLOW);
    if (!fs.fstatSync(fd).isFile()) {
      fs.closeSync(fd);
      res.writeHead(404); return res.end('Not found');
    }
  } catch {
    res.writeHead(404); return res.end('Not found');
  }

  if (decodedRel === 'index.html') {
    let html;
    try {
      const st = fs.fstatSync(fd);
      if (st.size > 16 * 1024 * 1024) { res.writeHead(413); return res.end('File too large'); }
      html = fs.readFileSync(fd, 'utf8');
    } finally {
      try { fs.closeSync(fd); } catch {}
    }
    const bridge = buildGameBridgeScript();
    if (/<head[^>]*>/i.test(html)) html = html.replace(/<head[^>]*>/i, m => `${m}\n${bridge}`);
    else html = `${bridge}\n${html}`;
    res.writeHead(200, {
      'Content-Type': MIME['.html'],
      'Cache-Control': 'no-store',
      'X-Content-Type-Options': 'nosniff',
    });
    return res.end(html);
  }

  res.writeHead(200, {
    'Content-Type': mime,
    'Cache-Control': 'no-store',
    'X-Content-Type-Options': 'nosniff',
  });
  fs.createReadStream(null, { fd, autoClose: true }).pipe(res);
});
// Prefer a deterministic port (47322) on 127.0.0.2 for the static games origin so
// per-game localStorage saves persist across restarts while keeping cookies
// strictly host-isolated from the shell on 127.0.0.1.
const PREFERRED_GAMES_PORT = 47322;
const GAMES_BIND_HOST = '127.0.0.2';
await new Promise((resolve, reject) => {
  const onErr = err => {
    if (err.code === 'EADDRINUSE') {
      gamesServer.listen(0, GAMES_BIND_HOST, resolve);
    } else {
      reject(err);
    }
  };
  gamesServer.once('error', onErr);
  gamesServer.listen(PREFERRED_GAMES_PORT, GAMES_BIND_HOST, () => {
    gamesServer.off('error', onErr);
    resolve();
  });
});
gamesHost = `${GAMES_BIND_HOST}:${gamesServer.address().port}`;
gamesOrigin = `http://${gamesHost}`;

await startStudio({
  kind: 'game',
  name: 'Game Vibes',
  id: 'game-vibes',
  launcher: 'omarchy-games-vibes-launch',
  env: { OMARCHY_GAME_VIBES_STUDIO: '1' },
  page: path.join(OMARCHY_PATH, 'default', 'games', 'vibes-studio.html'),
  root: VIBES_DIR,
  mainFiles: ['index.html'],
  // Agents copy template.html (a playable Dodge) before turning it into the real game.
  deferNew: true,
  list: listGames,
  prepareTurn(slug) {
    const res = ensureEditableCopy(slug);
    if (!res.error) snapshotGame(slug);
    return res;
  },
  buildPrompt: buildGamePrompt,
  undo: restoreSnapshot,
  bootstrap: () => ({ gamesOrigin, prefs: readPrefs() }),
  route: gameRoute,
  frameOrigin: gamesOrigin,
  close() { try { gamesServer.close(); } catch {} },
});
