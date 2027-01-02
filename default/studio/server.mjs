// What Omarchy's studios share: a window that shows the thing being made beside
// a chat with a coding agent. This hosts the page and its API on a loopback
// port, runs the agent's turns, and streams both to the page. A studio passes
// startStudio() what it makes and how; see vibes-server.mjs and
// theme-server.mjs.

import http from 'node:http';
import fs from 'node:fs';
import path from 'node:path';
import crypto from 'node:crypto';
import { spawn, execFile } from 'node:child_process';
import {
  OMARCHY_PATH, OMARCHY_BIN, HOME, STATE_DIR, MODEL_RE, VALID_AGENT_IDS, modelCache,
  readCachedNetworkModels, fetchNetworkModelsStatus, readPalette, listAvailableAgents, getDefaultAgent,
  fetchModelsForAgent, readModelDefaults, buildAgentCommand, formatToolStatus,
  extractPartialToolInput, formatToolProgress, parseAgentLine, getLocalModelWarmupRecipe,
} from './agents.mjs';

const THEME_CURRENT_DIR = path.join(HOME, '.local', 'state', 'omarchy', 'current');
const RUNTIME_DIR = process.env.XDG_RUNTIME_DIR || path.join(STATE_DIR, 'omarchy', 'run');
fs.mkdirSync(RUNTIME_DIR, { recursive: true, mode: 0o700 });
export const SLUG_RE = /^[a-z0-9][a-z0-9-]*$/;
let slugRe = SLUG_RE;

// The studio being run. `kind` ('game', 'theme') names what it makes in every
// message: { type, [kind]: slug }, new[Kind] for one not made yet, and [kind]s
// for the list.
let studio = null;
let newField = '';
let runtimeFile = '';
let windowClass = '';

// Parse CLI flags: --open <slug> --new --agent <id> --model <id> --ready-file <path> --no-idle-exit
let initialItem = '';
let initialNew = false;
let initialAgent = '';
let initialModel = '';
let readyFile = '';
let noIdleExit = false;
for (let i = 2; i < process.argv.length; i++) {
  if (process.argv[i] === '--open' && process.argv[i + 1]) initialItem = process.argv[++i];
  else if (process.argv[i] === '--new') initialNew = true;
  else if (process.argv[i] === '--agent' && process.argv[i + 1]) initialAgent = process.argv[++i];
  else if (process.argv[i] === '--model' && process.argv[i + 1]) initialModel = process.argv[++i];
  else if (process.argv[i] === '--ready-file' && process.argv[i + 1]) readyFile = process.argv[++i];
  else if (process.argv[i] === '--no-idle-exit') noIdleExit = true;
}
if (initialModel && !MODEL_RE.test(initialModel)) initialModel = '';

// Cryptographic per-launch secrets (never exposed to what a studio makes).
let bootNonce = crypto.randomBytes(32).toString('hex');
const sessionCookie = crypto.randomBytes(32).toString('hex');
const apiToken = crypto.randomBytes(32).toString('hex');
const ipcToken = crypto.randomBytes(32).toString('hex');

let shellHost = '';
export let shellOrigin = '';

const sseClients = new Set();
const sessions = new Map();       // slug | '__new__' -> { agent, sessionId, cwd }
export const activeTurns = new Map();    // slug | '__new__' -> { proc, key, stopped }
let idleTimer = null;
let shuttingDown = false;
let rootWatcher = null;
let knownItems = new Set();

function safeEqual(a, b) {
  if (typeof a !== 'string' || typeof b !== 'string') return false;
  const ab = Buffer.from(a);
  const bb = Buffer.from(b);
  return ab.length === bb.length && crypto.timingSafeEqual(ab, bb);
}

function parseCookies(header) {
  const out = {};
  for (const part of String(header || '').split(';')) {
    const idx = part.indexOf('=');
    if (idx > 0) out[part.slice(0, idx).trim()] = part.slice(idx + 1).trim();
  }
  return out;
}

export function readJsonBody(req, maxBytes = 256 * 1024) {
  return new Promise((resolve, reject) => {
    let size = 0;
    const chunks = [];
    req.on('data', chunk => {
      size += chunk.length;
      if (size > maxBytes) {
        reject(new Error('Body too large'));
        req.destroy();
        return;
      }
      chunks.push(chunk);
    });
    req.on('end', () => {
      if (!chunks.length) return resolve({});
      try {
        resolve(JSON.parse(Buffer.concat(chunks).toString('utf8')));
      } catch {
        reject(new Error('Invalid JSON'));
      }
    });
    req.on('error', reject);
  });
}

export function sendJson(res, status, data, extraHeaders = {}) {
  const body = JSON.stringify(data);
  res.writeHead(status, {
    'Content-Type': 'application/json; charset=utf-8',
    'Cache-Control': 'no-store',
    'X-Content-Type-Options': 'nosniff',
    ...extraHeaders,
  });
  res.end(body);
}

export function readFilePrefix(filePath, maxBytes = 8192) {
  let fd = null;
  try {
    fd = fs.openSync(filePath, fs.constants.O_RDONLY | fs.constants.O_NONBLOCK | fs.constants.O_NOFOLLOW);
    if (!fs.fstatSync(fd).isFile()) return null;
    const buf = Buffer.allocUnsafe(maxBytes);
    const n = fs.readSync(fd, buf, 0, maxBytes, 0);
    return buf.subarray(0, n).toString('utf8');
  } catch {
    return null;
  } finally {
    if (fd !== null) { try { fs.closeSync(fd); } catch {} }
  }
}

export function isContainedDir(baseDir, slug) {
  const dir = path.join(baseDir, slug);
  try {
    if (!fs.lstatSync(dir).isDirectory()) return null;
    const baseReal = fs.realpathSync(baseDir);
    const dirReal = fs.realpathSync(dir);
    if (dirReal !== path.join(baseReal, slug)) return null;
    return dirReal;
  } catch {
    return null;
  }
}

export function broadcast(event) {
  const payload = `data: ${JSON.stringify(event)}\n\n`;
  for (const res of sseClients) {
    try { res.write(payload); } catch { sseClients.delete(res); }
  }
}

const listEvent = () => ({ type: `${studio.kind}s`, [`${studio.kind}s`]: studio.list() });
const turnEvent = (type, turn, data = {}) => broadcast({ type, [studio.kind]: turn.key, ...data });

export function broadcastList() {
  broadcast(listEvent());
}

export function forgetItem(slug) {
  knownItems.delete(slug);
  sessions.delete(slug);
}

export const rememberItem = slug => knownItems.add(slug);
export const isKnownItem = slug => knownItems.has(slug);

function scanItems() {
  const ready = new Set();
  try {
    for (const entry of fs.readdirSync(studio.root, { withFileTypes: true })) {
      if (!entry.isDirectory() || entry.isSymbolicLink() || !slugRe.test(entry.name)) continue;
      if (studio.mainFiles.some(name => readFilePrefix(path.join(studio.root, entry.name, name), 1) !== null)) {
        ready.add(entry.name);
      }
    }
  } catch {}
  return ready;
}

function adoptNewTurn(createdSlug) {
  if (!createdSlug || activeTurns.has(createdSlug)) return false;
  let adopted = false;
  const turn = activeTurns.get('__new__');
  if (turn) {
    activeTurns.delete('__new__');
    turn.key = createdSlug;
    activeTurns.set(createdSlug, turn);
    adopted = true;
  }
  const sess = sessions.get('__new__');
  if (sess && !sessions.has(createdSlug)) {
    sessions.delete('__new__');
    sessions.set(createdSlug, sess);
    adopted = true;
  }
  return adopted;
}

function syncItems({ adoptNew = false } = {}) {
  if (studio.deferNew && !adoptNew && activeTurns.has('__new__')) return { added: [], adoptedFromNew: false };

  const ready = scanItems();
  const added = [...ready].filter(name => !knownItems.has(name));
  knownItems = ready;

  let adoptedFromNew = false;
  if (added.length && (activeTurns.has('__new__') || sessions.has('__new__'))) {
    adoptedFromNew = adoptNewTurn(added[0]);
  }
  return { added, adoptedFromNew };
}

// One recursive watcher on the root handles both live reload for every item and
// discovery of new ones (including a main file written after its folder).
function watchRoot() {
  knownItems = scanItems();
  const reloadTimers = new Map();
  let rootDebounce = null;
  try {
    rootWatcher = fs.watch(studio.root, { recursive: true, persistent: false }, (_type, filename) => {
      const rel = String(filename || '').replace(/\\/g, '/');
      const parts = rel.split('/').filter(Boolean);
      const slug = parts[0];
      const file = parts.slice(1).join('/');

      if (slug && slugRe.test(slug) && file && !parts.some(p => p.startsWith('.')) && file !== 'scratch.html') {
        if (knownItems.has(slug)) {
          clearTimeout(reloadTimers.get(slug));
          reloadTimers.set(slug, setTimeout(() => {
            reloadTimers.delete(slug);
            broadcast({ type: 'reload', [studio.kind]: slug, file, at: Date.now() });
            broadcastList();
          }, 180));
        }
      }

      clearTimeout(rootDebounce);
      rootDebounce = setTimeout(() => {
        const { added, adoptedFromNew } = syncItems();
        broadcast({ ...listEvent(), added, ...(adoptedFromNew ? { from: '__new__' } : {}) });
      }, 200);
    });
    rootWatcher.on('error', () => {});
  } catch {}
}

// Watch Omarchy's current theme symlink for live theme switching.
function watchTheme() {
  let debounce = null;
  let watcher = null;
  const arm = () => {
    try { watcher?.close(); } catch {}
    if (!fs.existsSync(THEME_CURRENT_DIR)) return;
    try {
      watcher = fs.watch(THEME_CURRENT_DIR, { persistent: false }, () => {
        clearTimeout(debounce);
        debounce = setTimeout(() => {
          broadcast({ type: 'palette', palette: readPalette() });
          broadcastList();
          arm();
        }, 200);
      });
      watcher.on('error', () => {});
    } catch {}
  };
  arm();
}

function studioChildEnv() {
  return {
    ...process.env,
    OMARCHY_PATH,
    ...studio.env,
    PATH: `${OMARCHY_BIN}${path.delimiter}${process.env.PATH || ''}`,
  };
}

function startTurn(targetKey, promptText, isNew, requestedAgent, requestedModel, effort) {
  if (activeTurns.has(targetKey)) return { error: 'Agent is already running here' };

  const agent = (typeof requestedAgent === 'string' && VALID_AGENT_IDS.has(requestedAgent))
    ? requestedAgent
    : getDefaultAgent();
  if (!agent) {
    return { error: 'No default agent configured. Pick an agent above or run: omarchy default agent <name>' };
  }

  let cwd = studio.root;
  let copied = false;
  if (!isNew) {
    try {
      const res = studio.prepareTurn(targetKey);
      if (res.error) return { error: res.error };
      cwd = res.dir;
      copied = Boolean(res.copied);
    } catch (err) {
      return { error: `Failed to prepare ${targetKey}: ${err.message}` };
    }
  }

  let sess = sessions.get(targetKey) || { agent, sessionId: null, cwd: null };
  if (sess.agent !== agent || (sess.cwd && !fs.existsSync(sess.cwd))) {
    sess = { agent, sessionId: null, cwd: null };
    sessions.set(targetKey, sess);
  }
  // Keep a resumed session in the cwd where it started (e.g. a __new__
  // session adopted from the root), since agents like pi and claude scope
  // session lookup by project directory.
  if (sess.sessionId && sess.cwd) cwd = sess.cwd;
  const fullPrompt = studio.buildPrompt(targetKey, promptText, !sess.sessionId, isNew);
  const warmupRecipe = agent === 'local' ? getLocalModelWarmupRecipe(requestedModel) : null;
  const initialSpec = warmupRecipe ? null : buildAgentCommand(agent, fullPrompt, sess.sessionId, requestedModel, studioChildEnv(), effort);
  if (!warmupRecipe && !initialSpec) {
    if (agent === 'local') {
      const isNetwork = typeof requestedModel === 'string' && requestedModel.includes('/');
      return {
        error: isNetwork
          ? `Failed to connect to network model ${requestedModel}. Check that it is running and paired in the Agents panel.`
          : 'Failed to configure local model. Check that a local or network model is available in the Agents panel.',
      };
    }
    return { error: `Agent "${agent}" does not support streaming mode yet. Pick Antigravity, Claude Code, Codex, OpenCode, or Pi.` };
  }

  const startedAt = Date.now();
  const turn = { proc: null, key: targetKey, stopped: false };
  activeTurns.set(targetKey, turn);

  turnEvent('agent:start', turn, { agent, copied, prompt: promptText });
  if (copied) broadcastList();

  const launchAgentProc = spec => {
    const proc = spawn(spec.cmd, spec.args, { cwd, env: spec.env, detached: true, stdio: ['ignore', 'pipe', 'pipe'] });
    turn.proc = proc;

    let buf = '';
    let errBuf = '';
    let responseText = '';
    let errored = false;
    let hasThinking = false;
    let needTextBreak = false;
    let needThinkingBreak = false;
    const drafts = new Map();
    const activities = new Map();
    const snapshotsById = new Map();
    const ctx = {
      sawDelta: false,
      sawMsgText: false,
      sawMsgThinking: false,
      lastAgyStep: -1,
      setSession(id) {
        sess.sessionId = id;
        sess.cwd = cwd;
        sessions.set(turn.key, sess);
      },
      resetMessage() {
        ctx.sawMsgText = false;
        ctx.sawMsgThinking = false;
        drafts.clear();
      },
      startThinking() {
        if (hasThinking) needThinkingBreak = true;
        ctx.emitStatus('Thinking…');
      },
      emitThinking(text) {
        if (!text) return;
        ctx.sawMsgThinking = true;
        const prefix = needThinkingBreak && !text.startsWith('\n') ? '\n\n' : '';
        needThinkingBreak = false;
        hasThinking = true;
        turnEvent('agent:thinking', turn, { text: prefix + text });
      },
      startText() {
        if (responseText) needTextBreak = true;
      },
      emitDelta(text) {
        if (!text) return;
        ctx.sawDelta = true;
        ctx.sawMsgText = true;
        if (needTextBreak) {
          text = (responseText.endsWith('\n\n') ? '' : responseText.endsWith('\n') ? '\n' : '\n\n') + text;
          needTextBreak = false;
        }
        responseText += text;
        turnEvent('agent:delta', turn, { text });
      },
      emitSnapshot(kind, id, fullText) {
        const key = `${kind}:${id}`;
        const prev = snapshotsById.get(key) || '';
        if (fullText === prev) return;
        snapshotsById.set(key, fullText);
        const delta = fullText.startsWith(prev) ? fullText.slice(prev.length) : fullText;
        if (kind === 'thinking') {
          if (!prev && hasThinking) needThinkingBreak = true;
          ctx.emitThinking(delta);
        } else {
          if (!prev) ctx.startText();
          ctx.emitDelta(delta);
        }
      },
      startToolDraft(index, id, name) {
        const key = String(id || `tool-${index}`);
        const label = formatToolStatus(name, {});
        drafts.set(index, { id: key, name: String(name || ''), json: '', bytes: 0, lines: 0, label, lastEmit: 0 });
        ctx.activity(key, label);
      },
      appendToolDraft(index, chunk) {
        const draft = drafts.get(index);
        if (!draft || !chunk) return;
        draft.bytes += chunk.length;
        draft.lines += (chunk.match(/\\n/g) || []).length;
        let upgraded = false;
        if (draft.json.length < 2048) {
          draft.json += chunk.slice(0, 2048 - draft.json.length);
          const next = formatToolStatus(draft.name, extractPartialToolInput(draft.json));
          if (next && next !== draft.label) { draft.label = next; upgraded = true; }
        }
        const now = Date.now();
        if (upgraded || now - draft.lastEmit >= 250) {
          draft.lastEmit = now;
          ctx.activity(draft.id, draft.label, { detail: formatToolProgress(draft.bytes, draft.lines) });
        }
      },
      activity(id, label, { detail = '', state = 'running', durationMs = 0 } = {}) {
        const key = String(id || label || '');
        const prev = activities.get(key);
        const nextLabel = label || prev?.label;
        if (!key || !nextLabel) return;
        const nextDetail = detail || prev?.detail || '';
        if (prev && prev.label === nextLabel && prev.detail === nextDetail && prev.state === state) return;
        const entry = { id: key, label: nextLabel, detail: nextDetail, state };
        activities.set(key, entry);
        turnEvent('agent:activity', turn, { ...entry, ...(durationMs ? { durationMs } : {}) });
      },
      finishActivities() {
        for (const entry of activities.values()) {
          if (entry.state === 'running') ctx.activity(entry.id, '', { state: 'done' });
        }
      },
      emitStatus(status) {
        if (status) turnEvent('agent:status', turn, { status });
      },
    };

    proc.stdout.on('data', chunk => {
      buf += chunk.toString('utf8');
      let nl;
      while ((nl = buf.indexOf('\n')) !== -1) {
        const line = buf.slice(0, nl).trim();
        buf = buf.slice(nl + 1);
        if (line) parseAgentLine(spec.format, line, ctx);
      }
    });

    proc.stderr.on('data', chunk => {
      errBuf += chunk.toString('utf8');
      if (errBuf.length > 8192) errBuf = errBuf.slice(-8192);
    });

    proc.on('error', err => {
      errored = true;
      activeTurns.delete(turn.key);
      turnEvent('agent:error', turn, { message: `Failed to start ${spec.cmd}: ${err.message}` });
    });

    proc.on('close', code => {
      if (errored) return;
      if (buf.trim()) parseAgentLine(spec.format, buf.trim(), ctx);
      ctx.finishActivities();

      // Re-scan before finishing so a newly created item is adopted and opened
      // once the agent finishes building it (never prematurely on template copy).
      const prevKey = turn.key;
      const { added, adoptedFromNew } = syncItems({ adoptNew: true });
      const finalKey = turn.key;
      const renamedFrom = adoptedFromNew && prevKey === '__new__' && finalKey !== '__new__' ? '__new__' : '';
      activeTurns.delete(finalKey);
      if (sess.sessionId) sessions.set(finalKey, sess);

      broadcast({ ...listEvent(), added, ...(renamedFrom ? { from: renamedFrom } : {}) });

      if (turn.stopped) {
        turnEvent('agent:done', turn, { ...(renamedFrom ? { from: renamedFrom } : {}), stopped: true, durationMs: Date.now() - startedAt });
      } else if (code !== 0 && !responseText.trim()) {
        const msg = errBuf.trim().split('\n').slice(-4).join('\n') || `${spec.cmd} exited with code ${code}`;
        turnEvent('agent:error', turn, { ...(renamedFrom ? { from: renamedFrom } : {}), message: msg });
      } else {
        turnEvent('agent:done', turn, { ...(renamedFrom ? { from: renamedFrom } : {}), stopped: false, durationMs: Date.now() - startedAt });
      }
    });
  };

  if (warmupRecipe) {
    const warmLabel = `Starting local model ${warmupRecipe}`;
    turnEvent('agent:activity', turn, { id: 'warmup', label: warmLabel, state: 'running' });
    const warmup = spawn(path.join(OMARCHY_BIN, 'omarchy-models-warmup'), [warmupRecipe], {
      cwd,
      env: studioChildEnv(),
      detached: true,
      stdio: ['ignore', 'ignore', 'pipe'],
    });
    turn.proc = warmup;
    let warmErr = '';
    let warmErrored = false;
    warmup.stderr.on('data', chunk => {
      warmErr += chunk.toString('utf8');
      if (warmErr.length > 4096) warmErr = warmErr.slice(-4096);
    });
    warmup.on('error', err => {
      warmErrored = true;
      activeTurns.delete(turn.key);
      turnEvent('agent:activity', turn, { id: 'warmup', label: warmLabel, state: 'error' });
      turnEvent('agent:error', turn, { message: `Failed to start local model ${warmupRecipe}: ${err.message}` });
    });
    warmup.on('close', code => {
      if (warmErrored) return;
      if (turn.stopped) {
        activeTurns.delete(turn.key);
        broadcastList();
        turnEvent('agent:done', turn, { stopped: true, durationMs: Date.now() - startedAt });
        return;
      }
      if (code !== 0) {
        activeTurns.delete(turn.key);
        turnEvent('agent:activity', turn, { id: 'warmup', label: warmLabel, state: 'error' });
        const msg = warmErr.trim().split('\n').slice(-4).join('\n') || `Local model ${warmupRecipe} failed to start (exit ${code})`;
        turnEvent('agent:error', turn, { message: msg });
        return;
      }
      turnEvent('agent:activity', turn, { id: 'warmup', label: warmLabel, state: 'done', durationMs: Date.now() - startedAt });
      turnEvent('agent:status', turn, { status: 'Thinking…' });
      const spec = buildAgentCommand(agent, fullPrompt, sess.sessionId, requestedModel, studioChildEnv());
      if (!spec) {
        activeTurns.delete(turn.key);
        turnEvent('agent:error', turn, { message: `Failed to configure local model ${warmupRecipe}` });
        return;
      }
      launchAgentProc(spec);
    });
  } else {
    launchAgentProc(initialSpec);
  }

  return { ok: true, agent, copied };
}

function signalProcessGroup(proc, signal) {
  if (!proc?.pid) return;
  try {
    process.kill(-proc.pid, signal);
  } catch {
    try { proc.kill(signal); } catch {}
  }
}

function stopTurn(targetKey) {
  const turn = activeTurns.get(targetKey);
  if (!turn) return false;
  turn.stopped = true;
  signalProcessGroup(turn.proc, 'SIGTERM');
  setTimeout(() => {
    if (activeTurns.get(turn.key) === turn) signalProcessGroup(turn.proc, 'SIGKILL');
  }, 1500).unref();
  return true;
}

// Hyprland window control scoped strictly to the studio's own window class.
// Omarchy runs Hyprland's Lua dispatcher syntax with legacy dispatcher fallback.
function hyprctl(args, cb) {
  execFile('hyprctl', args, { timeout: 2000 }, (err, stdout) => cb?.(err, stdout));
}

function hyprDispatch(luaExpr, legacyArgs, cb) {
  hyprctl(['dispatch', luaExpr], err => {
    if (!err) return cb?.(null);
    hyprctl(['dispatch', ...legacyArgs], cb);
  });
}

function findWindowAddress(cb) {
  hyprctl(['clients', '-j'], (err, stdout) => {
    if (err || !stdout) return cb(null);
    try {
      const list = JSON.parse(stdout);
      const win = list.find(c => c.class === windowClass);
      cb(win?.address || null);
    } catch {
      cb(null);
    }
  });
}

function closeWindow(cb) {
  findWindowAddress(addr => {
    if (!addr) return cb?.(null);
    hyprDispatch(`hl.dsp.window.close({ window = "address:${addr}" })`, ['closewindow', `address:${addr}`], cb);
  });
}

function toggleFullscreen(cb) {
  hyprctl(['activewindow', '-j'], (err, stdout) => {
    if (err || !stdout) return cb?.(null);
    try {
      if (JSON.parse(stdout)?.class !== windowClass) return cb?.(null);
    } catch {
      return cb?.(null);
    }
    hyprDispatch('hl.dsp.window.fullscreen({ mode = "fullscreen" })', ['fullscreen', '0'], cb);
  });
}

function focusWindow(cb) {
  findWindowAddress(addr => {
    if (!addr) return cb?.(null);
    hyprDispatch(`hl.dsp.focus({ window = "address:${addr}" })`, ['focuswindow', `address:${addr}`], cb);
  });
}

function cleanupRuntimeFile() {
  try {
    const raw = fs.readFileSync(runtimeFile, 'utf8');
    if (JSON.parse(raw).pid === process.pid) fs.unlinkSync(runtimeFile);
  } catch {}
}

function armIdleExit(delayMs) {
  if (noIdleExit) return;
  clearTimeout(idleTimer);
  idleTimer = setTimeout(() => {
    if (sseClients.size === 0) shutdown(false);
  }, delayMs);
}

function shutdown(andWindow = false) {
  if (shuttingDown) return;
  shuttingDown = true;
  clearTimeout(idleTimer);
  try { rootWatcher?.close(); } catch {}
  cleanupRuntimeFile();

  // Stop all running agent process groups cleanly before exiting.
  const running = [...activeTurns.values()];
  const stopAll = running.length === 0
    ? Promise.resolve()
    : new Promise(resolve => {
        let remaining = running.length;
        const done = () => { if (--remaining <= 0) resolve(); };
        for (const turn of running) {
          turn.stopped = true;
          if (!turn.proc || turn.proc.exitCode !== null || turn.proc.signalCode !== null) {
            done();
            continue;
          }
          turn.proc.once('close', done);
          signalProcessGroup(turn.proc, 'SIGTERM');
        }
        setTimeout(() => {
          for (const turn of running) signalProcessGroup(turn.proc, 'SIGKILL');
          setTimeout(resolve, 100);
        }, 1500).unref();
      });

  const finish = () => {
    stopAll.then(() => {
      try { shellServer.close(); } catch {}
      studio.close?.();
      process.exit(0);
    });
  };
  if (andWindow) {
    closeWindow(() => setTimeout(finish, 80));
  } else {
    finish();
  }
}

process.on('SIGINT', () => shutdown(false));
process.on('SIGTERM', () => shutdown(false));

// ---- Page + API server (strictly isolated from any other origin) ------------
// Cookies are shared by every port of a host, so each studio needs its own.
const cookieName = () => `${studio.id}-session`;

export function verifyShellSecurity(req, { requireToken = true, requireOrigin = false } = {}) {
  const fetchSite = req.headers['sec-fetch-site'];
  if (fetchSite && fetchSite !== 'same-origin' && fetchSite !== 'none') return 'Cross-site request blocked';
  if (requireOrigin) {
    const origin = req.headers.origin;
    if (!origin || origin !== shellOrigin) return 'Invalid Origin';
  }
  const cookies = parseCookies(req.headers.cookie);
  if (!safeEqual(cookies[cookieName()] || '', sessionCookie)) return 'Missing session';
  if (requireToken) {
    const tok = req.headers['x-vibes-token'];
    if (!safeEqual(typeof tok === 'string' ? tok : '', apiToken)) return 'Invalid token';
  }
  return null;
}

export function parseRequestUrl(req, origin) {
  try { return new URL(req.url, origin); } catch { return null; }
}

const slugIn = body => {
  const slug = body[studio.kind];
  return typeof slug === 'string' && slugRe.test(slug) ? slug : '';
};
const keyIn = body => (body[newField] ? '__new__' : slugIn(body));

const shellServer = http.createServer(async (req, res) => {
  if (req.headers.host !== shellHost) {
    res.writeHead(403, { 'Content-Type': 'text/plain' });
    return res.end('Forbidden');
  }

  const url = parseRequestUrl(req, shellOrigin);
  if (!url) {
    res.writeHead(400, { 'Content-Type': 'text/plain' });
    return res.end('Bad Request');
  }

  if (req.method === 'GET' && url.pathname === '/favicon.ico') {
    res.writeHead(204, { 'Cache-Control': 'public, max-age=86400' });
    return res.end();
  }

  // Local CLI IPC (single-instance focus / switch item), authorized by mode-0600 ipcToken.
  if (req.method === 'POST' && url.pathname === '/ipc/open') {
    const tok = req.headers['x-vibes-ipc'];
    if (!safeEqual(typeof tok === 'string' ? tok : '', ipcToken)) {
      return sendJson(res, 403, { error: 'Forbidden' });
    }
    // Reject handoff if no Studio page is connected (e.g. during post-close grace period)
    // so the launcher starts a fresh window instead of dropping the request.
    if (shuttingDown || sseClients.size === 0) {
      return sendJson(res, 409, { error: 'No active Studio window' });
    }
    try {
      const body = await readJsonBody(req);
      const item = typeof body.open === 'string' && slugRe.test(body.open) ? body.open : '';
      const agent = typeof body.agent === 'string' && VALID_AGENT_IDS.has(body.agent) ? body.agent : '';
      const model = typeof body.model === 'string' && MODEL_RE.test(body.model) ? body.model : '';
      const keepMode = Boolean(body.keepMode);
      broadcast({ ...listEvent(), type: 'open', [studio.kind]: item, [newField]: Boolean(body.new), agent, model, keepMode, agents: listAvailableAgents(agent, model) });
      focusWindow();
      return sendJson(res, 200, { ok: true });
    } catch (err) {
      return sendJson(res, 400, { error: err.message });
    }
  }

  // Main Studio shell entry point: requires one-time boot nonce or active HttpOnly session cookie.
  if (req.method === 'GET' && url.pathname === `/${studio.id}`) {
    const fetchSite = req.headers['sec-fetch-site'];
    if (fetchSite && fetchSite !== 'none' && fetchSite !== 'same-origin') {
      res.writeHead(403, { 'Content-Type': 'text/plain' });
      return res.end('Forbidden');
    }
    const givenBoot = url.searchParams.get('boot') || '';
    const cookies = parseCookies(req.headers.cookie);
    const hasCookie = safeEqual(cookies[cookieName()] || '', sessionCookie);
    const hasBoot = bootNonce && safeEqual(givenBoot, bootNonce);
    if (!hasBoot && !hasCookie) {
      res.writeHead(403, { 'Content-Type': 'text/plain' });
      return res.end(`Forbidden: launch ${studio.name} through ${studio.launcher}`);
    }
    const headers = {
      'Content-Type': 'text/html; charset=utf-8',
      'Cache-Control': 'no-store',
      'X-Frame-Options': 'DENY',
      'X-Content-Type-Options': 'nosniff',
      'Content-Security-Policy': `default-src 'self'; script-src 'self' 'unsafe-inline'; style-src 'self' 'unsafe-inline'; img-src 'self' data:; frame-src ${studio.frameOrigin || "'none'"}; connect-src 'self';`,
    };
    if (hasBoot) {
      bootNonce = '';  // single-use
      headers['Set-Cookie'] = `${cookieName()}=${sessionCookie}; HttpOnly; SameSite=Strict; Path=/`;
    }
    const safeInitialAgent = VALID_AGENT_IDS.has(initialAgent) ? initialAgent : '';
    const cachedNet = readCachedNetworkModels();
    const bootNetwork = cachedNet ? cachedNet.data : await fetchNetworkModelsStatus();
    const bootstrap = {
      // Only issue the API token on initial one-time boot redemption; same-tab refreshes
      // recover it from origin+port-scoped sessionStorage so a stolen loopback cookie alone
      // cannot mint API credentials.
      token: hasBoot ? apiToken : '',
      initialItem,
      initialNew,
      initialAgent: safeInitialAgent,
      initialModel,
      agent: getDefaultAgent(),
      agents: listAvailableAgents(safeInitialAgent, initialModel, bootNetwork),
      palette: readPalette(),
      [`${studio.kind}s`]: studio.list(),
      ...studio.bootstrap?.(),
    };
    const payload = JSON.stringify(bootstrap).replace(/</g, '\\u003c');
    const html = fs.readFileSync(studio.page, 'utf8')
      .replace('/*STUDIO_CSS*/', () => fs.readFileSync(path.join(import.meta.dirname, 'studio.css'), 'utf8'))
      .replace('/*STUDIO_JS*/', () => fs.readFileSync(path.join(import.meta.dirname, 'studio.js'), 'utf8'))
      .replace('/*BOOTSTRAP*/null', () => payload);
    res.writeHead(200, headers);
    return res.end(html);
  }

  // All /api/* endpoints require session cookie + X-Vibes-Token, and mutating requests require Origin.
  if (url.pathname.startsWith('/api/')) {
    const err = verifyShellSecurity(req, { requireToken: true, requireOrigin: req.method !== 'GET' });
    if (err) return sendJson(res, 403, { error: err });
  }

  // Authenticated SSE stream (consumed via fetch() so X-Vibes-Token is enforced!).
  if (req.method === 'GET' && url.pathname === '/api/events') {
    res.writeHead(200, {
      'Content-Type': 'text/event-stream; charset=utf-8',
      'Cache-Control': 'no-store',
      'Connection': 'keep-alive',
    });
    res.write(': connected\n\n');
    sseClients.add(res);
    clearTimeout(idleTimer);
    req.on('close', () => {
      sseClients.delete(res);
      if (sseClients.size === 0) armIdleExit(4000);
    });
    return;
  }

  if (req.method === 'GET' && url.pathname === '/api/agents') {
    modelCache.delete('pi');
    const network = await fetchNetworkModelsStatus();
    return sendJson(res, 200, { agent: getDefaultAgent(), agents: listAvailableAgents('', '', network) });
  }

  if (req.method === 'GET' && url.pathname === '/api/state') {
    return sendJson(res, 200, {
      [`${studio.kind}s`]: studio.list(),
      palette: readPalette(),
      agent: getDefaultAgent(),
      agents: listAvailableAgents(),
      ...studio.bootstrap?.(),
    });
  }

  if (req.method === 'GET' && url.pathname === '/api/models') {
    const agent = url.searchParams.get('agent') || getDefaultAgent();
    if (!VALID_AGENT_IDS.has(agent)) return sendJson(res, 200, { agent, models: [], defaultModel: '' });
    const models = await fetchModelsForAgent(agent, changed => broadcast({ type: 'models:changed', agent: changed }));
    const { defaultModel, effort } = readModelDefaults(agent, models);
    const choices = models.map(({ id, label, variants, efforts, defaultEffort }) => {
      const model = variants?.has(defaultModel) ? defaultModel : id;
      const inherited = variants?.get(model) ?? effort ?? defaultEffort;
      return { id: model, label, efforts, defaultEffort: efforts?.includes(inherited) ? inherited : undefined };
    });
    return sendJson(res, 200, { agent, models: choices, defaultModel });
  }

  if (req.method === 'POST' && url.pathname === '/api/vibe') {
    let body;
    try { body = await readJsonBody(req); } catch (e) { return sendJson(res, 400, { error: e.message }); }
    const prompt = typeof body.prompt === 'string' ? body.prompt.trim() : '';
    const isNew = Boolean(body[newField]);
    const key = keyIn(body);
    const requestedAgent = typeof body.agent === 'string' ? body.agent : '';
    let requestedModel = typeof body.model === 'string' ? body.model : '';
    if (!prompt) return sendJson(res, 400, { error: 'Prompt is required' });
    if (!key) return sendJson(res, 400, { error: 'Invalid name' });
    if (body.effort != null && body.effort !== '') {
      const models = await modelCache.get(requestedAgent);
      const model = models?.find(m => m.id === requestedModel || m.variants?.has(requestedModel));
      if (!model?.efforts?.includes(body.effort)) return sendJson(res, 400, { error: 'Unsupported thinking level for this model' });
      if (model.variants) {
        const [id] = [...model.variants].find(([, effort]) => effort === body.effort);
        requestedModel = id;
      }
    }
    const result = startTurn(key, prompt, isNew, requestedAgent, requestedModel, body.effort);
    return sendJson(res, result.error ? 400 : 200, result);
  }

  if (req.method === 'POST' && url.pathname === '/api/vibe/stop') {
    const body = await readJsonBody(req).catch(() => ({}));
    const key = keyIn(body);
    return sendJson(res, 200, { stopped: stopTurn(key) });
  }

  if (req.method === 'POST' && url.pathname === '/api/vibe/reset') {
    const body = await readJsonBody(req).catch(() => ({}));
    const key = keyIn(body);
    sessions.delete(key);
    return sendJson(res, 200, { ok: true });
  }

  if (req.method === 'POST' && url.pathname === '/api/vibe/undo') {
    const body = await readJsonBody(req).catch(() => ({}));
    const slug = slugIn(body);
    if (!slug) return sendJson(res, 400, { error: 'Invalid name' });
    let ok = false;
    try { ok = !activeTurns.has(slug) && studio.undo(slug); } catch {}
    if (ok) {
      broadcast({ type: 'reload', [studio.kind]: slug, file: `${studio.mainFiles[0]} (restored)`, at: Date.now() });
      broadcastList();
    }
    return sendJson(res, ok ? 200 : 404, { ok });
  }

  if (req.method === 'POST' && url.pathname === '/api/agents/open') {
    execFile(path.join(OMARCHY_BIN, 'omarchy-shell'), ['omarchy.agents', 'open'], { timeout: 5000 }, () => {});
    return sendJson(res, 200, { ok: true });
  }

  if (req.method === 'POST' && url.pathname === '/api/fullscreen') {
    toggleFullscreen();
    return sendJson(res, 200, { ok: true });
  }

  if (req.method === 'POST' && url.pathname === '/api/quit') {
    sendJson(res, 200, { ok: true });
    setTimeout(() => shutdown(true), 40);
    return;
  }

  await studio.route?.(req, res, url);
  if (res.headersSent) return;

  res.writeHead(404, { 'Content-Type': 'text/plain' });
  res.end('Not found');
});

// Runs a studio:
//   kind, name, id, launcher        what it makes, and how its page, window and
//                                   runtime file are named
//   page, root, mainFiles           its HTML, the folder of what it makes, and
//                                   the file that makes a folder there one
//   slugRe                          what its folders are named, if not SLUG_RE
//   deferNew                        open a new item only once its turn is over
//   list()                          every item, with its undoDepth, for the page
//   prepareTurn(slug)               { dir, copied } to run the agent in, or { error }
//   buildPrompt(key, prompt, isFirstTurn, isNew)
//   undo(slug)
//   env, bootstrap(), route(req, res, url), frameOrigin, close()   optional extras
export async function startStudio(given) {
  studio = given;
  slugRe = studio.slugRe || SLUG_RE;
  if (!slugRe.test(initialItem)) initialItem = '';
  newField = `new${studio.kind[0].toUpperCase()}${studio.kind.slice(1)}`;
  runtimeFile = path.join(RUNTIME_DIR, `omarchy-${studio.id}.json`);
  windowClass = `chrome-127.0.0.1__${studio.id}-Default`;
  fs.mkdirSync(studio.root, { recursive: true });

  await new Promise(resolve => shellServer.listen(0, '127.0.0.1', resolve));
  const shellPort = shellServer.address().port;
  shellHost = `127.0.0.1:${shellPort}`;
  shellOrigin = `http://${shellHost}`;
  setTimeout(() => { bootNonce = ''; }, 15000).unref();
  armIdleExit(30000);

  watchRoot();
  watchTheme();

  // Write mode-0600 runtime descriptor atomically via exclusive staging file.
  const runtimeTmp = `${runtimeFile}.${process.pid}.${crypto.randomBytes(6).toString('hex')}`;
  fs.writeFileSync(runtimeTmp, JSON.stringify({ pid: process.pid, shellPort, ipcToken }), { flag: 'wx', mode: 0o600 });
  fs.renameSync(runtimeTmp, runtimeFile);

  const bootUrl = `${shellOrigin}/${studio.id}?boot=${bootNonce}`;
  const readyLine = JSON.stringify({ bootUrl, shellOrigin, ...studio.bootstrap?.(), pid: process.pid }) + '\n';
  if (readyFile === '-' || readyFile === '/dev/stdout') {
    process.stdout.write(readyLine);
  } else if (readyFile) {
    try { fs.writeFileSync(readyFile, readyLine); } catch {}
  }
}
