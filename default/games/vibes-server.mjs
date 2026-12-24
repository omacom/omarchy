#!/usr/bin/env node

// Game Vibes Studio local server: hosts the Studio shell and API on one loopback
// port and serves games from a second loopback port so untrusted games cannot
// access the shell's token or invoke the coding agent.

import http from 'node:http';
import fs from 'node:fs';
import path from 'node:path';
import crypto from 'node:crypto';
import { spawn, execFile, execFileSync } from 'node:child_process';

const OMARCHY_PATH = process.env.OMARCHY_PATH;
if (!OMARCHY_PATH) {
  console.error('OMARCHY_PATH is not set');
  process.exit(1);
}

const HOME = process.env.HOME;
const VIBES_DIR = path.join(HOME, 'Games', 'vibes');
const SHIPPED_DIR = path.join(OMARCHY_PATH, 'default', 'games', 'vibes');
const STUDIO_HTML_PATH = path.join(OMARCHY_PATH, 'default', 'games', 'vibes-studio.html');
const THEME_CURRENT_DIR = path.join(HOME, '.local', 'state', 'omarchy', 'current');
const STATE_DIR = process.env.XDG_STATE_HOME || path.join(HOME, '.local', 'state');
const PREFS_FILE = path.join(STATE_DIR, 'omarchy', 'game-vibes.json');
const CHATS_DIR = path.join(STATE_DIR, 'omarchy', 'game-vibes', 'chats');
const LOCAL_MODELS_DIR = path.join(STATE_DIR, 'omarchy', 'agent-local');
const LOCAL_STATUS_FILE = path.join(LOCAL_MODELS_DIR, 'status.json');
const NETWORK_MODELS_FILE = path.join(LOCAL_MODELS_DIR, 'network.json');
let networkRefreshInFlight = null;
let lastNetworkModels = null;     // { data, at }
const RUNTIME_DIR = process.env.XDG_RUNTIME_DIR || path.join(STATE_DIR, 'omarchy', 'run');
const RUNTIME_FILE = path.join(RUNTIME_DIR, 'omarchy-game-vibes.json');
fs.mkdirSync(RUNTIME_DIR, { recursive: true, mode: 0o700 });
const WINDOW_CLASS = 'chrome-127.0.0.1__game-vibes-Default';
const SLUG_RE = /^[a-z0-9][a-z0-9-]*$/;
const MODEL_RE = /^[A-Za-z0-9][A-Za-z0-9._:/@-]{0,127}$/;
const modelCache = new Map();     // agentId -> Promise<Array<{id, label}>>

fs.mkdirSync(VIBES_DIR, { recursive: true });

// Parse CLI flags: --open <game> --new --agent <id> --model <id> --ready-file <path> --no-idle-exit
let initialGame = '';
let initialNew = false;
let initialAgent = '';
let initialModel = '';
let readyFile = '';
let noIdleExit = false;
for (let i = 2; i < process.argv.length; i++) {
  if (process.argv[i] === '--open' && process.argv[i + 1]) initialGame = process.argv[++i];
  else if (process.argv[i] === '--new') initialNew = true;
  else if (process.argv[i] === '--agent' && process.argv[i + 1]) initialAgent = process.argv[++i];
  else if (process.argv[i] === '--model' && process.argv[i + 1]) initialModel = process.argv[++i];
  else if (process.argv[i] === '--ready-file' && process.argv[i + 1]) readyFile = process.argv[++i];
  else if (process.argv[i] === '--no-idle-exit') noIdleExit = true;
}
if (initialGame && !SLUG_RE.test(initialGame)) initialGame = '';
if (initialModel && !MODEL_RE.test(initialModel)) initialModel = '';

// Cryptographic per-launch secrets (never exposed to the games origin).
let bootNonce = crypto.randomBytes(32).toString('hex');
const sessionCookie = crypto.randomBytes(32).toString('hex');
const apiToken = crypto.randomBytes(32).toString('hex');
const ipcToken = crypto.randomBytes(32).toString('hex');

let shellPort = 0;
let gamesPort = 0;
let shellHost = '';
let shellOrigin = '';
let gamesHost = '';
let gamesOrigin = '';

// Active SSE clients, per-game agent state, multi-step Undo stacks, and watchers.
const sseClients = new Set();
const chatStores = new Map();     // gameSlug | '__new__' -> { active, chats: [chat] }, see loadChatStore
const MAX_SAVED_CHATS = 10;
const MAX_SAVED_MESSAGES = 200;
const MAX_SAVED_TEXT = 20000;
const snapshots = new Map();      // gameSlug -> Array<Map<relPath, Buffer>> (capped stack)
const MAX_UNDO_STEPS = 10;
const activeTurns = new Map();    // key -> { proc, game, stopped }
let idleTimer = null;
let shuttingDown = false;
let vibesWatcher = null;
let knownUserGames = new Set();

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

function readJsonBody(req, maxBytes = 256 * 1024) {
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

function sendJson(res, status, data, extraHeaders = {}) {
  const body = JSON.stringify(data);
  res.writeHead(status, {
    'Content-Type': 'application/json; charset=utf-8',
    'Cache-Control': 'no-store',
    'X-Content-Type-Options': 'nosniff',
    ...extraHeaders,
  });
  res.end(body);
}

const OMARCHY_BIN = path.join(OMARCHY_PATH, 'bin');

function runOmarchy(cmd, args = [], timeout = 2000) {
  try {
    return execFileSync(path.join(OMARCHY_BIN, cmd), args, { encoding: 'utf8', timeout }).trim();
  } catch {
    return '';
  }
}

function readLocalModelsStatus({ live = false } = {}) {
  const fromFile = () => {
    try { return JSON.parse(fs.readFileSync(LOCAL_STATUS_FILE, 'utf8')); } catch { return null; }
  };
  const fromCli = () => {
    const out = runOmarchy('omarchy-models', ['status', '--json']);
    try { return out ? JSON.parse(out) : null; } catch { return null; }
  };
  return live ? (fromCli() || fromFile()) : (fromFile() || fromCli());
}

function rememberNetworkModels(parsed) {
  lastNetworkModels = { data: parsed || null, at: Math.max(Date.now(), Number(parsed?.updated_ms) || 0) };
  return lastNetworkModels.data;
}

function readCachedNetworkModels() {
  let file = null;
  try { file = JSON.parse(fs.readFileSync(NETWORK_MODELS_FILE, 'utf8')); } catch {}
  const fileAt = Number(file?.updated_ms) || 0;
  if (lastNetworkModels && (!file || lastNetworkModels.at >= fileAt)) return lastNetworkModels;
  return file ? { data: file, at: fileAt } : null;
}

function fetchNetworkModelsStatus() {
  if (!networkRefreshInFlight) {
    networkRefreshInFlight = new Promise(resolve => {
      execFile(path.join(OMARCHY_BIN, 'omarchy-models'), ['network', '--json'], { timeout: 6000 }, (err, stdout) => {
        if (!err && stdout) {
          try { return resolve(rememberNetworkModels(JSON.parse(stdout))); } catch {}
        }
        resolve(rememberNetworkModels(readCachedNetworkModels()?.data || null));
      });
    }).finally(() => { networkRefreshInFlight = null; });
  }
  return networkRefreshInFlight;
}

function readPinnedLocalModel() {
  try {
    return fs.readFileSync(path.join(HOME, '.config', 'omarchy', 'defaults', 'local-model'), 'utf8').trim();
  } catch {
    return '';
  }
}

function readPalette() {
  const fallback = {
    mode: 'dark', background: '#1a1b26', dark_background: '#13141c', darker_background: '#0e0e14',
    lighter_background: '#24283b', selection: '#292e42', foreground: '#a9b1d6',
    bright_foreground: '#c0caf5', dark_foreground: '#565f89', accent: '#7aa2f7',
    muted: '#414868', red: '#f7768e', green: '#9ece6a', yellow: '#e0af68',
    blue: '#7aa2f7', magenta: '#bb9af7', cyan: '#0db9d7', orange: '#ff9e64',
  };
  const out = runOmarchy('omarchy-theme-color', ['--all'], 3000);
  if (!out) return fallback;
  const palette = { ...fallback };
  for (const line of out.split('\n')) {
    const [key, value] = line.split('\t');
    if (key && value) palette[key.trim()] = value.trim();
  }
  return palette;
}

const SUPPORTED_AGENTS = [
  { id: 'agy', label: 'Antigravity', bin: 'agy' },
  { id: 'claude', label: 'Claude Code', bin: 'claude' },
  { id: 'codex', label: 'Codex', bin: 'codex' },
  { id: 'opencode', label: 'OpenCode', bin: 'opencode' },
  { id: 'pi', label: 'Pi', bin: 'pi' },
];
const VALID_AGENT_IDS = new Set([...SUPPORTED_AGENTS.map(a => a.id), 'local']);

// Environment variables Pi recognizes as provider credentials.
const PI_PROVIDER_ENV_VARS = [
  'ANTHROPIC_API_KEY', 'ANTHROPIC_OAUTH_TOKEN', 'CLAUDE_CODE_OAUTH_TOKEN',
  'OPENAI_API_KEY', 'AZURE_OPENAI_API_KEY',
  'GEMINI_API_KEY', 'GOOGLE_API_KEY',
  'DEEPSEEK_API_KEY', 'OPENROUTER_API_KEY', 'XAI_API_KEY', 'MISTRAL_API_KEY',
  'GROQ_API_KEY', 'CEREBRAS_API_KEY', 'FIREWORKS_API_KEY', 'TOGETHER_API_KEY',
  'HF_TOKEN', 'COPILOT_GITHUB_TOKEN', 'OPENCODE_API_KEY',
  'ZAI_API_KEY', 'ZAI_CODING_CN_API_KEY', 'MINIMAX_API_KEY', 'MINIMAX_CN_API_KEY',
  'KIMI_API_KEY', 'MOONSHOT_API_KEY', 'NVIDIA_API_KEY', 'AI_GATEWAY_API_KEY',
  'BASETEN_API_KEY', 'META_API_KEY', 'ANT_LING_API_KEY', 'RADIUS_API_KEY',
  'TYPESAFE_API_KEY', 'QWEN_TOKEN_PLAN_TEAM_API_KEY',
  'AWS_ACCESS_KEY_ID', 'AWS_BEARER_TOKEN_BEDROCK',
];

function commandExists(bin) {
  for (const dir of String(process.env.PATH || '').split(path.delimiter)) {
    if (!dir) continue;
    try {
      fs.accessSync(path.join(dir, bin), fs.constants.X_OK);
      return true;
    } catch {}
  }
  return false;
}

function getPiAgentDir() {
  return process.env.PI_CODING_AGENT_DIR || path.join(HOME, '.pi', 'agent');
}

function hasPiConfigured() {
  if (PI_PROVIDER_ENV_VARS.some(k => Boolean(process.env[k]?.trim()))) return true;
  const piDir = getPiAgentDir();
  try {
    const auth = JSON.parse(fs.readFileSync(path.join(piDir, 'auth.json'), 'utf8'));
    if (auth && typeof auth === 'object' && Object.values(auth).some(v =>
      v && (typeof v === 'string' ? v.trim() : typeof v === 'object' && Object.keys(v).length > 0)
    )) return true;
  } catch {}
  try {
    const models = JSON.parse(fs.readFileSync(path.join(piDir, 'models.json'), 'utf8'));
    if (models?.providers && typeof models.providers === 'object' && Object.keys(models.providers).length > 0) {
      return true;
    }
  } catch {}
  return false;
}

function extractLocalTextModels(status) {
  return Object.entries(status?.models || {})
    .filter(([id, info]) =>
      MODEL_RE.test(id) &&
      (!info?.kind || info.kind === 'text') &&
      info?.unit !== 'installing' &&
      info?.unit !== 'removing'
    )
    .map(([id, info]) => ({
      id,
      label: (typeof info?.name === 'string' && info.name.trim()) || id,
      running: `${info?.unit || ''}/${info?.sub_state || ''}` === 'active/running',
    }));
}

function extractNetworkTextModels(network) {
  return Object.entries(network?.models || {})
    .filter(([id, info]) =>
      MODEL_RE.test(id) &&
      id.includes('/') &&
      (!info?.kind || info.kind === 'text') &&
      info?.paired === true &&
      info?.unit === 'active' &&
      !info?.offline
    )
    .map(([id, info]) => {
      const host = String(info?.host || id.split('/')[0] || '').trim();
      const name = String(info?.name || info?.recipe || id.split('/')[1] || id).trim();
      return { id, label: host ? `${name} (${host})` : name, running: true };
    });
}

function readLocalTextModels(network = undefined, status = undefined) {
  const local = extractLocalTextModels(status === undefined ? readLocalModelsStatus() : status);
  const net = extractNetworkTextModels(network === undefined ? readCachedNetworkModels()?.data : network);
  return [...local, ...net];
}

function hasLocalModel(network = undefined) {
  return readLocalTextModels(network).length > 0;
}

function listAvailableAgents(includeAgent = '', includeModel = '', network = undefined) {
  const list = [];
  for (const a of SUPPORTED_AGENTS) {
    if (!commandExists(a.bin)) continue;
    if (a.id === 'pi' && !hasPiConfigured()) continue;
    list.push({ id: a.id, label: a.label });
  }
  if (commandExists('pi') && (hasLocalModel(network) || (includeAgent === 'local' && Boolean(includeModel)))) {
    list.push({ id: 'local', label: 'Local Model' });
  }
  return list;
}

const getAccountHome = agent => runOmarchy('omarchy-agent-account-home', [agent]);
const getDefaultAgent = () => runOmarchy('omarchy-default-agent');

function fetchModelsForAgent(agent) {
  if (agent === 'pi' && !hasPiConfigured()) {
    modelCache.delete('pi');
    return Promise.resolve([]);
  }
  if (agent === 'local') {
    const cached = readCachedNetworkModels();
    if (cached) {
      if (Date.now() - cached.at > 20000) {
        const key = net => JSON.stringify(extractNetworkTextModels(net).map(({ id, label }) => [id, label]));
        const before = key(cached.data);
        fetchNetworkModelsStatus().then(fresh => {
          if (key(fresh) !== before) broadcast({ type: 'models:changed', agent: 'local' });
        }).catch(() => {});
      }
      return Promise.resolve(readLocalTextModels(cached.data));
    }
    return fetchNetworkModelsStatus().then(network => readLocalTextModels(network));
  }
  if (modelCache.has(agent)) return modelCache.get(agent);

  const task = (async () => {
    if (agent === 'claude') {
      return [
        { id: 'fable', label: 'Fable' },
        { id: 'opus', label: 'Opus' },
        { id: 'sonnet', label: 'Sonnet' },
        { id: 'haiku', label: 'Haiku' },
      ];
    }

    if (agent === 'agy') {
      return await new Promise(resolve => {
        execFile('agy', ['models'], { timeout: 8000 }, (err, stdout) => {
          if (err || !stdout) return resolve([]);
          // Group thinking-level variants ("Model (Low|Medium|High|XHigh|Max)") into
          // one clean model entry, keeping each model's default (first non-low) variant.
          const EFFORT_RE = /\s*\((Low|Medium|High|XHigh|Max)\)\s*$/i;
          const byBase = new Map();
          for (const line of stdout.split('\n')) {
            const match = line.trim().match(/^(\S+)(?:\t+|\s{2,})(.+)$/);
            if (!match) continue;
            const id = match[1].trim();
            const rawLabel = match[2].trim();
            if (!MODEL_RE.test(id)) continue;
            const effort = (rawLabel.match(EFFORT_RE)?.[1] || '').toLowerCase();
            const label = rawLabel.replace(EFFORT_RE, '').trim();
            const existing = byBase.get(label);
            if (!existing || (existing.effort === 'low' && effort !== 'low')) {
              byBase.set(label, { id, label, effort });
            }
          }
          resolve([...byBase.values()].map(({ id, label }) => ({ id, label })));
        });
      });
    }

    if (agent === 'codex') {
      const codexHome = getAccountHome('codex') || path.join(HOME, '.codex');
      const cachePath = path.join(codexHome, 'models_cache.json');
      try {
        const data = JSON.parse(fs.readFileSync(cachePath, 'utf8'));
        return (data.models || [])
          .filter(m => {
            const id = m.slug || m.id || '';
            return MODEL_RE.test(id) && !id.includes('auto-review');
          })
          .map(m => ({ id: m.slug || m.id, label: m.display_name || m.slug || m.id }));
      } catch {
        return [];
      }
    }

    if (agent === 'opencode') {
      return await new Promise(resolve => {
        execFile('opencode', ['models'], { timeout: 5000 }, (err, stdout) => {
          if (err || !stdout) return resolve([]);
          const models = [];
          for (const raw of stdout.split('\n')) {
            const id = raw.trim();
            if (MODEL_RE.test(id)) models.push({ id, label: id });
          }
          resolve(models);
        });
      });
    }

    if (agent === 'pi') {
      if (!hasPiConfigured()) return [];
      return await new Promise(resolve => {
        execFile('pi', ['--list-models'], { timeout: 5000 }, (err, stdout) => {
          if (err || !stdout) return resolve([]);
          const models = [];
          const seen = new Set();
          let inTable = false;
          for (const raw of stdout.split('\n')) {
            const line = raw.trim();
            if (!line) continue;
            if (!inTable) {
              if (/^provider\s+model\b/i.test(line)) inTable = true;
              continue;
            }
            const cols = line.split(/\s+/);
            if (cols.length < 2) continue;
            const id = `${cols[0]}/${cols[1]}`;
            if (!MODEL_RE.test(id) || seen.has(id)) continue;
            seen.add(id);
            models.push({ id, label: id });
          }
          resolve(models);
        });
      });
    }

    return [];
  })();

  modelCache.set(agent, task);
  task.then(list => { if (!list.length) modelCache.delete(agent); });
  return task;
}

function readDefaultModelForAgent(agent, models) {
  const matchOrFirst = want => {
    if (want) {
      const exact = models.find(m => m.id === want);
      if (exact) return exact.id;
      const lower = want.toLowerCase();
      const loose = models.find(m => m.id.toLowerCase().includes(lower) || lower.includes(m.id.toLowerCase()));
      if (loose) return loose.id;
    }
    return models[0]?.id || '';
  };

  if (agent === 'claude') {
    const claudeDir = getAccountHome('claude') || path.join(HOME, '.claude');
    try {
      const settings = JSON.parse(fs.readFileSync(path.join(claudeDir, 'settings.json'), 'utf8'));
      if (settings?.model) return matchOrFirst(String(settings.model));
    } catch {}
    return matchOrFirst('opus');
  }

  if (agent === 'codex') {
    const codexHome = getAccountHome('codex') || path.join(HOME, '.codex');
    try {
      const toml = fs.readFileSync(path.join(codexHome, 'config.toml'), 'utf8');
      const m = toml.match(/^\s*model\s*=\s*"([^"]+)"/m);
      if (m?.[1]) return matchOrFirst(m[1]);
    } catch {}
    return matchOrFirst('');
  }

  if (agent === 'agy') {
    try {
      const settings = JSON.parse(fs.readFileSync(path.join(HOME, '.gemini', 'antigravity-cli', 'settings.json'), 'utf8'));
      if (settings?.model) return matchOrFirst(String(settings.model));
    } catch {}
    return matchOrFirst('');
  }

  if (agent === 'pi') {
    try {
      const settings = JSON.parse(fs.readFileSync(path.join(getPiAgentDir(), 'settings.json'), 'utf8'));
      const provider = settings?.defaultProvider ? String(settings.defaultProvider) : '';
      const model = settings?.defaultModel ? String(settings.defaultModel) : '';
      if (provider && model) return matchOrFirst(`${provider}/${model}`);
      if (model) return matchOrFirst(model);
    } catch {}
    return matchOrFirst('');
  }

  if (agent === 'local') {
    const pinned = readPinnedLocalModel();
    if (pinned && models.some(m => m.id === pinned)) return pinned;
    const running = models.find(m => m.running);
    if (running) return running.id;
    const last = readLocalModelsStatus()?.last || '';
    return matchOrFirst(last);
  }

  return matchOrFirst('');
}

function readFilePrefix(filePath, maxBytes = 8192) {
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

function isContainedDir(baseDir, slug) {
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
        canUndo: undoDepth > 0,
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

function broadcast(event) {
  const payload = `data: ${JSON.stringify(event)}\n\n`;
  for (const res of sseClients) {
    try { res.write(payload); } catch { sseClients.delete(res); }
  }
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
    knownUserGames.add(targetSlug);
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
    knownUserGames.delete(slug);
    forgetChatStore(slug);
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
  knownUserGames.add(slug);
  return { dir: path.join(VIBES_DIR, slug), copied: true };
}

function scanUserSlugs() {
  const ready = new Set();
  try {
    for (const entry of fs.readdirSync(VIBES_DIR, { withFileTypes: true })) {
      if (!entry.isDirectory() || entry.isSymbolicLink() || !SLUG_RE.test(entry.name)) continue;
      if (readFilePrefix(path.join(VIBES_DIR, entry.name, 'index.html'), 1) !== null) {
        ready.add(entry.name);
      }
    }
  } catch {}
  return ready;
}

function readPrefs() {
  try {
    const data = JSON.parse(fs.readFileSync(PREFS_FILE, 'utf8'));
    return { musicMuted: Boolean(data?.musicMuted) };
  } catch {
    return { musicMuted: false };
  }
}

function writePrefs(patch) {
  const next = { ...readPrefs() };
  if (typeof patch?.musicMuted === 'boolean') next.musicMuted = patch.musicMuted;
  try {
    fs.mkdirSync(path.dirname(PREFS_FILE), { recursive: true });
    fs.writeFileSync(PREFS_FILE, JSON.stringify(next) + '\n', { mode: 0o600 });
  } catch {}
  return next;
}

// Each game keeps its last MAX_SAVED_CHATS vibe chats in
// $XDG_STATE_HOME/omarchy/game-vibes/chats/<slug>.json: the agent and its
// session id, so a later turn resumes the agent's own conversation, and the
// prompts and replies, so the Studio can show the chat again. `active` names
// the chat the next prompt continues; New chat clears it and keeps the chat
// in the list. The New Game chat ('__new__') lives in memory until the game it
// builds appears, and is then saved under that game.
const CHAT_ID_RE = /^[0-9a-f]{12}$/;
const SESSION_ID_RE = /^[A-Za-z0-9][A-Za-z0-9._:-]{0,199}$/;

const chatStoreFile = key => (SLUG_RE.test(key) ? path.join(CHATS_DIR, `${key}.json`) : '');
const isChatKey = key => key === '__new__' || SLUG_RE.test(key);
const clipText = text => String(text || '').slice(0, MAX_SAVED_TEXT);

function readSavedChat(raw) {
  if (!raw || typeof raw !== 'object' || !CHAT_ID_RE.test(raw.id) || !VALID_AGENT_IDS.has(raw.agent)) return null;
  const cwd = typeof raw.cwd === 'string' && (raw.cwd === VIBES_DIR || raw.cwd.startsWith(VIBES_DIR + path.sep)) ? raw.cwd : null;
  const sessionId = typeof raw.sessionId === 'string' && SESSION_ID_RE.test(raw.sessionId) && cwd ? raw.sessionId : null;
  const messages = (Array.isArray(raw.messages) ? raw.messages : []).flatMap(m => {
    if (m?.role === 'user' && typeof m.text === 'string') return [{ role: 'user', text: clipText(m.text) }];
    if (m?.role !== 'assistant') return [];
    const steps = (Array.isArray(m.steps) ? m.steps : [])
      .filter(s => typeof s?.label === 'string')
      .map(s => ({ label: s.label, detail: typeof s.detail === 'string' ? s.detail : '', state: s.state === 'error' ? 'error' : 'done' }));
    return [{
      role: 'assistant',
      text: clipText(m.text),
      error: clipText(m.error),
      stopped: Boolean(m.stopped),
      durationMs: Number.isFinite(m.durationMs) ? m.durationMs : 0,
      steps,
    }];
  }).slice(-MAX_SAVED_MESSAGES);
  return {
    id: raw.id,
    agent: raw.agent,
    model: typeof raw.model === 'string' ? raw.model : '',
    sessionId,
    cwd,
    title: typeof raw.title === 'string' ? raw.title : '',
    createdAt: Number.isFinite(raw.createdAt) ? raw.createdAt : 0,
    updatedAt: Number.isFinite(raw.updatedAt) ? raw.updatedAt : 0,
    messages,
  };
}

function loadChatStore(key) {
  if (chatStores.has(key)) return chatStores.get(key);
  const store = { active: '', chats: [] };
  const file = chatStoreFile(key);
  if (file) {
    try {
      const data = JSON.parse(fs.readFileSync(file, 'utf8'));
      store.chats = (Array.isArray(data?.chats) ? data.chats : []).map(readSavedChat).filter(Boolean).slice(0, MAX_SAVED_CHATS);
      if (store.chats.some(c => c.id === data.active)) store.active = data.active;
    } catch {}
  }
  chatStores.set(key, store);
  return store;
}

function saveChatStore(key) {
  const file = chatStoreFile(key);
  const store = chatStores.get(key);
  if (!file || !store) return;
  try {
    if (!store.chats.length) {
      fs.rmSync(file, { force: true });
      return;
    }
    fs.mkdirSync(CHATS_DIR, { recursive: true, mode: 0o700 });
    const tmp = `${file}.${process.pid}.tmp`;
    fs.writeFileSync(tmp, JSON.stringify(store) + '\n', { mode: 0o600 });
    fs.renameSync(tmp, file);
  } catch {}
}

function forgetChatStore(key) {
  chatStores.delete(key);
  const file = chatStoreFile(key);
  if (file) fs.rmSync(file, { force: true });
}

const activeChatOf = key => {
  const store = loadChatStore(key);
  return store.chats.find(c => c.id === store.active) || null;
};

// Move a chat to the front of its game's list and drop the oldest past the
// cap, never the active one.
function touchChat(store, chat) {
  chat.updatedAt = Date.now();
  store.chats = [chat, ...store.chats.filter(c => c !== chat)];
  while (store.chats.length > MAX_SAVED_CHATS) {
    const drop = store.chats.findLastIndex(c => c.id !== store.active);
    store.chats.splice(drop, 1);
  }
}

function startChat(key, agent, model, prompt) {
  const store = loadChatStore(key);
  const now = Date.now();
  const chat = {
    id: crypto.randomBytes(6).toString('hex'),
    agent,
    model,
    sessionId: null,
    cwd: null,
    title: prompt.replace(/\s+/g, ' ').trim().slice(0, 80),
    createdAt: now,
    updatedAt: now,
    messages: [],
  };
  store.active = chat.id;
  touchChat(store, chat);
  return chat;
}

function addChatMessage(key, chat, message) {
  chat.messages.push(message);
  if (chat.messages.length > MAX_SAVED_MESSAGES) chat.messages.splice(0, chat.messages.length - MAX_SAVED_MESSAGES);
  const store = loadChatStore(key);
  if (store.chats.includes(chat)) touchChat(store, chat);
  saveChatStore(key);
}

const chatSummary = chat => ({
  id: chat.id,
  agent: chat.agent,
  model: chat.model,
  title: chat.title,
  createdAt: chat.createdAt,
  updatedAt: chat.updatedAt,
  prompts: chat.messages.filter(m => m.role === 'user').length,
});

function chatListing(key) {
  const store = loadChatStore(key);
  const active = activeChatOf(key);
  return {
    active: active ? { ...chatSummary(active), messages: active.messages } : null,
    chats: store.chats.map(chatSummary),
  };
}

function adoptNewGameTurn(createdSlug) {
  if (!createdSlug || activeTurns.has(createdSlug)) return false;
  let adopted = false;
  const turn = activeTurns.get('__new__');
  if (turn) {
    activeTurns.delete('__new__');
    turn.game = createdSlug;
    activeTurns.set(createdSlug, turn);
    adopted = true;
  }
  const chat = chatStores.has('__new__') ? activeChatOf('__new__') : null;
  if (chat) {
    chatStores.delete('__new__');
    const store = loadChatStore(createdSlug);
    store.active = chat.id;
    touchChat(store, chat);
    saveChatStore(createdSlug);
    adopted = true;
  }
  return adopted;
}

function syncUserGames({ adoptNew = false } = {}) {
  // While a New Game turn is still running, don't auto-open newly created folders
  // mid-build (agents copy template.html / Dodge first before editing it into the
  // real game). Defer adoption until the turn finishes.
  if (!adoptNew && activeTurns.has('__new__')) return { added: [], adoptedFromNew: false };

  const ready = scanUserSlugs();
  const added = [...ready].filter(name => !knownUserGames.has(name));
  knownUserGames = ready;

  let adoptedFromNew = false;
  if (added.length && (activeTurns.has('__new__') || (chatStores.has('__new__') && activeChatOf('__new__')))) {
    adoptedFromNew = adoptNewGameTurn(added[0]);
  }
  return { added, adoptedFromNew };
}

// One recursive watcher on ~/Games/vibes handles both live hot-reload for every
// game and discovery of newly created games (including delayed index.html writes).
function watchVibesRoot() {
  knownUserGames = scanUserSlugs();
  const reloadTimers = new Map();
  let rootDebounce = null;
  try {
    vibesWatcher = fs.watch(VIBES_DIR, { recursive: true, persistent: false }, (_type, filename) => {
      const rel = String(filename || '').replace(/\\/g, '/');
      const parts = rel.split('/').filter(Boolean);
      const slug = parts[0];
      const file = parts.slice(1).join('/');

      if (slug && SLUG_RE.test(slug) && file && !parts.some(p => p.startsWith('.')) && file !== 'scratch.html') {
        if (knownUserGames.has(slug)) {
          clearTimeout(reloadTimers.get(slug));
          reloadTimers.set(slug, setTimeout(() => {
            reloadTimers.delete(slug);
            broadcast({ type: 'reload', game: slug, file, at: Date.now() });
            broadcast({ type: 'games', games: listGames() });
          }, 180));
        }
      }

      clearTimeout(rootDebounce);
      rootDebounce = setTimeout(() => {
        const { added, adoptedFromNew } = syncUserGames();
        broadcast({ type: 'games', games: listGames(), added, ...(adoptedFromNew ? { from: '__new__' } : {}) });
      }, 200);
    });
    vibesWatcher.on('error', () => {});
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
    OMARCHY_GAME_VIBES_STUDIO: '1',
    PATH: `${OMARCHY_BIN}${path.delimiter}${process.env.PATH || ''}`,
  };
}

// Build agent command and parse normalized streaming events across Omarchy's agents.
function buildAgentCommand(agent, prompt, sessionId, model) {
  const env = studioChildEnv();
  const safeModel = (typeof model === 'string' && MODEL_RE.test(model)) ? model : '';

  const applyAccountHome = (name, envVar) => {
    const home = getAccountHome(name);
    if (home) env[envVar] = home;
  };

  if (agent === 'agy') {
    const args = ['--dangerously-skip-permissions', '--print', prompt, '--output-format', 'stream-json'];
    if (safeModel) args.push('--model', safeModel);
    if (sessionId) args.push('--conversation', sessionId);
    return { cmd: 'agy', args, env, format: 'agy' };
  }
  if (agent === 'claude') {
    applyAccountHome('claude', 'CLAUDE_CONFIG_DIR');
    const args = ['--permission-mode', 'auto', '--print', '--output-format', 'stream-json', '--verbose', '--include-partial-messages'];
    if (safeModel) args.push('--model', safeModel);
    if (sessionId) args.push('--resume', sessionId);
    args.push('--', prompt);
    return { cmd: 'claude', args, env, format: 'claude' };
  }
  if (agent === 'codex') {
    applyAccountHome('codex', 'CODEX_HOME');
    const args = ['exec', '--dangerously-bypass-approvals-and-sandbox', '--json'];
    if (safeModel) args.push('--model', safeModel);
    if (sessionId) args.push('resume', sessionId);
    args.push('--', prompt);
    return { cmd: 'codex', args, env, format: 'codex' };
  }
  if (agent === 'opencode') {
    const args = ['run', '--format', 'json'];
    if (safeModel) args.push('--model', safeModel);
    if (sessionId) args.push('--session', sessionId);
    args.push(prompt);
    return { cmd: 'opencode', args, env, format: 'opencode' };
  }
  if (agent === 'pi' || agent === 'local') {
    const args = ['--print', '--mode', 'json'];
    if (sessionId) args.push('--session', sessionId);
    if (agent === 'local') {
      const target = resolveLocalModelTarget(safeModel);
      const out = runOmarchy('omarchy-models', target ? ['overlay', 'pi', target] : ['overlay', 'pi'], 6000);
      const overlay = out ? out.split('\n') : [];
      if (overlay.length !== 3) return null;
      args.push('--extension', overlay[0], '--provider', overlay[1], '--model', overlay[2]);
    } else if (safeModel) {
      args.push('--model', safeModel);
    }
    args.push(prompt);
    return { cmd: 'pi', args, env, format: 'pi' };
  }
  return null;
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

function formatToolStatus(name, input) {
  const tool = String(name || '').toLowerCase();
  const hasWord = re => re.test(tool);
  const filePath = input?.file_path || input?.path || input?.target_file
    || input?.Path || input?.TargetFile || input?.AbsolutePath || input?.file || '';
  const base = filePath ? path.basename(String(filePath)) : '';
  if (tool.includes('read') || tool.includes('view')) return base ? `Reading ${base}` : 'Reading files';
  if (tool.includes('write') || tool.includes('create')) return base ? `Writing ${base}` : 'Writing file';
  if (tool.includes('edit') || tool.includes('replace') || hasWord(/(^|[^a-z])(sed|patch)($|[^a-z])/)) {
    return base ? `Editing ${base}` : 'Editing code';
  }
  if (tool.includes('bash') || tool.includes('command') || tool.includes('shell') || hasWord(/(^|[^a-z])exec($|[^a-z])/)) {
    const cmd = String(input?.command || input?.cmd || input?.CommandLine || '').trim();
    const summary = String(input?.toolSummary || input?.description || '').replace(/\s+/g, ' ').trim();
    if (cmd.includes('look page')) return 'Checking game in browser';
    if (cmd.includes('magick')) return 'Rendering icon preview';
    if (cmd.includes('cp ') && cmd.includes('template.html')) return 'Starting from template';
    if (summary) return summary.slice(0, 48);
    return 'Running check';
  }
  if (tool.includes('grep') || tool.includes('glob') || tool.includes('find') || tool.includes('search') || hasWord(/(^|[^a-z])list($|[^a-z])/)) {
    return base ? `Inspecting ${base}` : 'Inspecting workspace';
  }
  if (tool === 'skill') return input?.skill ? `Loading ${String(input.skill).slice(0, 32)}` : 'Loading skill';
  return name ? `Running ${String(name).slice(0, 28)}` : '';
}

const PARTIAL_FIELD_RE = /"(file_path|path|Path|target_file|TargetFile|AbsolutePath|command|cmd|CommandLine|description|toolSummary)"\s*:\s*"((?:[^"\\]|\\.)*)"/g;

function extractPartialToolInput(raw) {
  const out = {};
  for (const [, key, val] of raw.matchAll(PARTIAL_FIELD_RE)) {
    if (out[key]) continue;
    try { out[key] = JSON.parse(`"${val}"`); } catch { out[key] = val; }
  }
  return out;
}

function formatToolProgress(bytes, lines) {
  if (lines >= 5) return `${lines} lines`;
  if (bytes >= 512) return `${(bytes / 1024).toFixed(1)} KB`;
  return '';
}

function formatCodexFileChange(changes) {
  if (!Array.isArray(changes) || !changes.length) return 'Updating game files';
  const files = changes.map(c => c?.path ? path.basename(String(c.path)) : '').filter(Boolean);
  if (files.length === 1) {
    const kind = String(changes[0]?.kind || '').toLowerCase();
    return `${kind === 'add' || kind === 'create' ? 'Writing' : 'Editing'} ${files[0]}`;
  }
  return files.length > 1 ? `Updating ${files.length} files` : 'Updating game files';
}

function parseAgentLine(format, line, ctx) {
  let obj;
  try { obj = JSON.parse(line); } catch {
    if (line.trim()) ctx.emitDelta(line + '\n');
    return;
  }

  if (format === 'agy') {
    if (obj.conversation_id) ctx.setSession(obj.conversation_id);
    if (obj.event === 'step_update' && obj.step_update) {
      const s = obj.step_update;
      if (s.conversation_id) ctx.setSession(s.conversation_id);
      const thought = s.thought_delta || s.thinking_delta
        || ((s.step_type === 'thinking' || s.step_type === 'thought') ? (s.text_delta || s.text || s.thought) : '');
      if (typeof thought === 'string' && thought) ctx.emitThinking(thought);
      if (s.step_type === 'agent_response') {
        if (s.text_delta) {
          if (s.step_index != null && s.step_index !== ctx.lastAgyStep) {
            if (ctx.lastAgyStep !== -1) ctx.startText();
            ctx.lastAgyStep = s.step_index;
          }
          ctx.emitDelta(s.text_delta);
        } else if (s.state === 'DONE' && s.usage?.thinking_tokens > 0) {
          ctx.emitStatus('Thinking…');
        }
      } else if (s.tool_name || s.step_type?.includes('tool')) {
        const params = s.tool_info?.parameters || s.tool_input || s.args || {};
        const id = s.step_index != null ? `agy-${s.step_index}` : (s.tool_name || s.step_type);
        const status = formatToolStatus(s.tool_name || s.tool_info?.name || s.step_type, params);
        const state = s.state === 'DONE' ? 'done' : 'running';
        const durationMs = s.state === 'DONE' && s.duration_seconds ? Math.round(s.duration_seconds * 1000) : 0;
        ctx.activity(id, status, { state, durationMs });
      }
    } else if (obj.event === 'result' && obj.result) {
      ctx.finishActivities();
      if (obj.result.conversation_id) ctx.setSession(obj.result.conversation_id);
      if (obj.result.response && !ctx.sawDelta) ctx.emitDelta(obj.result.response);
    }
    return;
  }

  if (format === 'claude') {
    if (obj.session_id) ctx.setSession(obj.session_id);
    if (obj.type === 'stream_event' && obj.event) {
      const ev = obj.event;
      if (ev.type === 'message_start') {
        ctx.resetMessage();
      } else if (ev.type === 'content_block_start' && ev.content_block) {
        const b = ev.content_block;
        if (b.type === 'thinking') ctx.startThinking();
        else if (b.type === 'text') ctx.startText();
        else if (b.type === 'tool_use') ctx.startToolDraft(ev.index, b.id, b.name);
      } else if (ev.type === 'content_block_delta' && ev.delta) {
        const d = ev.delta;
        if (d.type === 'thinking_delta' && d.thinking) ctx.emitThinking(d.thinking);
        else if (d.type === 'text_delta' && d.text) ctx.emitDelta(d.text);
        else if (d.type === 'input_json_delta' && d.partial_json) ctx.appendToolDraft(ev.index, d.partial_json);
      }
    } else if (obj.type === 'assistant' && Array.isArray(obj.message?.content)) {
      for (const block of obj.message.content) {
        if (block.type === 'thinking' && block.thinking && !ctx.sawMsgThinking) {
          ctx.startThinking();
          ctx.emitThinking(block.thinking);
        } else if (block.type === 'text' && block.text && !ctx.sawMsgText) {
          ctx.startText();
          ctx.emitDelta(block.text);
        } else if (block.type === 'tool_use') {
          ctx.activity(block.id, formatToolStatus(block.name, block.input));
        }
      }
      ctx.resetMessage();
    } else if (obj.type === 'user' && Array.isArray(obj.message?.content)) {
      for (const block of obj.message.content) {
        if (block.type === 'tool_result' && block.tool_use_id) {
          ctx.activity(block.tool_use_id, '', { state: block.is_error ? 'error' : 'done' });
        }
      }
    } else if (obj.type === 'result') {
      ctx.finishActivities();
      if (obj.result && !ctx.sawDelta) ctx.emitDelta(String(obj.result));
    }
    return;
  }

  if (format === 'codex') {
    if (obj.thread_id) ctx.setSession(obj.thread_id);
    const item = obj.item;
    if (!item) return;
    const id = item.id || '';
    const state = err => (obj.type === 'item.completed' ? (err ? 'error' : 'done') : 'running');
    if (item.type === 'reasoning' && item.text) {
      ctx.emitSnapshot('thinking', id || 'reasoning', item.text);
    } else if (item.type === 'agent_message' && item.text) {
      ctx.emitSnapshot('text', id || 'message', item.text);
    } else if (item.type === 'command_execution') {
      ctx.activity(id, formatToolStatus('bash', { command: item.command }), { state: state(item.exit_code && item.exit_code !== 0) });
    } else if (item.type === 'file_change') {
      ctx.activity(id, formatCodexFileChange(item.changes), { state: state(false) });
    } else if (item.type === 'mcp_tool_call') {
      ctx.activity(id, formatToolStatus(item.tool || 'tool', item.arguments || {}), { state: state(item.error) });
    } else if (item.type === 'web_search') {
      ctx.activity(id || 'web_search', 'Searching web', { state: state(false) });
    }
    return;
  }

  if (format === 'pi') {
    if (obj.type === 'session' && obj.id) ctx.setSession(obj.id);
    if (obj.type === 'message_start' && obj.message?.role === 'assistant') {
      ctx.resetMessage();
    } else if (obj.type === 'message_update' && obj.assistantMessageEvent) {
      const ev = obj.assistantMessageEvent;
      if (ev.type === 'thinking_start') ctx.startThinking();
      else if (ev.type === 'thinking_delta' && ev.delta) ctx.emitThinking(ev.delta);
      else if (ev.type === 'thinking_end' && ev.content && !ctx.sawMsgThinking) ctx.emitThinking(ev.content);
      else if (ev.type === 'text_start') ctx.startText();
      else if (ev.type === 'text_delta' && ev.delta) ctx.emitDelta(ev.delta);
      else if (ev.type === 'text_end' && ev.content && !ctx.sawMsgText) { ctx.startText(); ctx.emitDelta(ev.content); }
      else if (ev.type === 'toolcall_start') {
        const tc = ev.partial?.content?.[ev.contentIndex];
        ctx.startToolDraft(ev.contentIndex, ev.id || tc?.id, ev.toolName || ev.name || tc?.name);
      }
      else if (ev.type === 'toolcall_delta' && ev.delta) ctx.appendToolDraft(ev.contentIndex, ev.delta);
      else if (ev.type === 'toolcall_end' && ev.toolCall) {
        const tc = ev.toolCall;
        ctx.activity(tc.id || `tool-${ev.contentIndex}`, formatToolStatus(tc.name || tc.toolName, tc.arguments || tc.args || {}));
      }
    } else if (obj.type === 'tool_execution_start') {
      ctx.activity(obj.toolCallId || obj.toolName || obj.name, formatToolStatus(obj.toolName || obj.name, obj.args || obj.input));
    } else if (obj.type === 'tool_execution_end') {
      ctx.activity(obj.toolCallId || obj.toolName || obj.name, '', { state: obj.isError ? 'error' : 'done', durationMs: obj.durationMs || 0 });
    } else if (obj.type === 'auto_retry_start') {
      ctx.emitStatus(`Retrying (${obj.attempt || 1}/${obj.maxAttempts || '?'})…`);
    } else if (obj.type === 'compaction_start') {
      ctx.emitStatus('Compacting context…');
    } else if (obj.type === 'message_end' && obj.message?.role === 'assistant' && Array.isArray(obj.message.content)) {
      for (const block of obj.message.content) {
        if (block.type === 'thinking' && block.thinking && !ctx.sawMsgThinking) ctx.emitThinking(block.thinking);
        else if (block.type === 'text' && block.text && !ctx.sawMsgText) { ctx.startText(); ctx.emitDelta(block.text); }
      }
      ctx.resetMessage();
    }
    return;
  }

  if (format === 'opencode') {
    if (obj.sessionID || obj.session_id || obj.session) ctx.setSession(obj.sessionID || obj.session_id || obj.session);
    const part = obj.part;
    if (obj.type === 'reasoning' || part?.type === 'reasoning') {
      const thought = obj.delta || part?.text || obj.text;
      if (typeof thought === 'string' && thought) ctx.emitThinking(thought);
    } else if (obj.type === 'tool_use' || part?.type === 'tool') {
      const id = part?.callID || part?.id || obj.id || '';
      const st = part?.state || {};
      const status = st.title || formatToolStatus(part?.tool || obj.tool || 'tool', st.input || {});
      const state = st.status === 'error' ? 'error' : (st.status === 'completed' ? 'done' : 'running');
      ctx.activity(id, status, { state });
    } else if (obj.type === 'step_start' || part?.type === 'step-start') {
      ctx.emitStatus('Thinking…');
    } else {
      const text = obj.delta || obj.text || part?.text || obj.message?.text;
      if (typeof text === 'string' && text) ctx.emitDelta(text);
    }
  }
}

function resolveLocalModelTarget(requestedModel, status = undefined) {
  const safe = (typeof requestedModel === 'string' && MODEL_RE.test(requestedModel)) ? requestedModel : '';
  if (safe) return safe;
  const pinned = readPinnedLocalModel();
  if (pinned) return pinned;
  const st = status === undefined ? readLocalModelsStatus() : status;
  if (st?.last && st?.models?.[st.last]) return st.last;
  const models = readLocalTextModels(undefined, st);
  return models.find(m => m.running)?.id || models[0]?.id || '';
}

function getLocalModelWarmupRecipe(requestedModel) {
  const status = readLocalModelsStatus({ live: true });
  const target = resolveLocalModelTarget(requestedModel, status);
  if (!target || target.includes('/')) return null; // paired machines start their own models
  const info = status?.models?.[target];
  if (!info) return null;
  return `${info.unit || ''}/${info.sub_state || ''}` === 'active/running' ? null : target;
}

function startVibeTurn(targetKey, promptText, isNewGame, requestedAgent, requestedModel) {
  if (activeTurns.has(targetKey)) return { error: 'Agent is already running for this game' };

  const agent = (typeof requestedAgent === 'string' && VALID_AGENT_IDS.has(requestedAgent))
    ? requestedAgent
    : getDefaultAgent();
  if (!agent) {
    return { error: 'No default agent configured. Pick an agent above or run: omarchy default agent <name>' };
  }

  let cwd = VIBES_DIR;
  let copied = false;
  if (!isNewGame) {
    try {
      const res = ensureEditableCopy(targetKey);
      if (res.error) return { error: res.error };
      cwd = res.dir;
      copied = res.copied;
      snapshotGame(targetKey);
    } catch (err) {
      return { error: `Failed to copy game: ${err.message}` };
    }
  }

  // Continue the active chat, or start a new one when there is none or the
  // agent changed, since one agent cannot resume another's session.
  let chat = activeChatOf(targetKey);
  if (chat && (chat.agent !== agent || (chat.cwd && !fs.existsSync(chat.cwd)))) chat = null;
  // Keep a resumed session in the cwd where it started (e.g. a __new__ game
  // session adopted from ~/Games/vibes), since agents like pi and claude scope
  // session lookup by project directory.
  const resumeId = chat?.sessionId || null;
  if (resumeId && chat.cwd) cwd = chat.cwd;
  const fullPrompt = buildGamePrompt(targetKey, promptText, !resumeId, isNewGame);
  const warmupRecipe = agent === 'local' ? getLocalModelWarmupRecipe(requestedModel) : null;
  const initialSpec = warmupRecipe ? null : buildAgentCommand(agent, fullPrompt, resumeId, requestedModel);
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

  const model = typeof requestedModel === 'string' ? requestedModel : '';
  if (chat) chat.model = model || chat.model;
  else chat = startChat(targetKey, agent, model, promptText);
  addChatMessage(targetKey, chat, { role: 'user', text: clipText(promptText) });

  const startedAt = Date.now();
  const turn = { proc: null, game: targetKey, stopped: false };
  activeTurns.set(targetKey, turn);

  // Save the reply once, under the game the turn ends on (a New Game chat
  // moves to the game it created), whichever way the turn ends.
  let replySaved = false;
  const saveReply = ({ text = '', error = '', stopped = false, steps = [] } = {}) => {
    if (replySaved) return;
    replySaved = true;
    addChatMessage(turn.game, chat, {
      role: 'assistant',
      text: clipText(text),
      error: clipText(error),
      stopped,
      durationMs: Date.now() - startedAt,
      steps: steps.map(({ label, detail, state }) => ({ label, detail: detail || '', state: state === 'error' ? 'error' : 'done' })),
    });
  };

  broadcast({ type: 'agent:start', game: turn.game, agent, model: chat.model, copied, prompt: promptText, chatId: chat.id });
  if (copied) broadcast({ type: 'games', games: listGames() });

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
        if (chat.sessionId === id && chat.cwd === cwd) return;
        chat.sessionId = id;
        chat.cwd = cwd;
        saveChatStore(turn.game);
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
        broadcast({ type: 'agent:thinking', game: turn.game, text: prefix + text });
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
        broadcast({ type: 'agent:delta', game: turn.game, text });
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
        broadcast({ type: 'agent:activity', game: turn.game, ...entry, ...(durationMs ? { durationMs } : {}) });
      },
      finishActivities() {
        for (const entry of activities.values()) {
          if (entry.state === 'running') ctx.activity(entry.id, '', { state: 'done' });
        }
      },
      emitStatus(status) {
        if (status) broadcast({ type: 'agent:status', game: turn.game, status });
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
      activeTurns.delete(turn.game);
      saveReply({ error: `Failed to start ${spec.cmd}: ${err.message}` });
      broadcast({ type: 'agent:error', game: turn.game, message: `Failed to start ${spec.cmd}: ${err.message}` });
    });

    proc.on('close', code => {
      if (errored) return;
      if (buf.trim()) parseAgentLine(spec.format, buf.trim(), ctx);
      ctx.finishActivities();

      // Re-scan before finishing so a newly created game is adopted and opened
      // once the agent finishes building it (never prematurely on template copy).
      const prevKey = turn.game;
      const { added, adoptedFromNew } = syncUserGames({ adoptNew: true });
      const finalKey = turn.game;
      const renamedFrom = adoptedFromNew && prevKey === '__new__' && finalKey !== '__new__' ? '__new__' : '';
      activeTurns.delete(finalKey);
      const steps = [...activities.values()];

      const games = listGames();
      broadcast({ type: 'games', games, added, ...(renamedFrom ? { from: renamedFrom } : {}) });

      const undoDepth = snapshots.get(finalKey)?.length || 0;
      if (turn.stopped) {
        saveReply({ text: responseText, stopped: true, steps });
        broadcast({ type: 'agent:done', game: finalKey, ...(renamedFrom ? { from: renamedFrom } : {}), stopped: true, canUndo: undoDepth > 0, undoDepth, durationMs: Date.now() - startedAt });
      } else if (code !== 0 && !responseText.trim()) {
        const msg = errBuf.trim().split('\n').slice(-4).join('\n') || `${spec.cmd} exited with code ${code}`;
        saveReply({ error: msg, steps });
        broadcast({ type: 'agent:error', game: finalKey, ...(renamedFrom ? { from: renamedFrom } : {}), message: msg });
      } else {
        saveReply({ text: responseText, steps });
        broadcast({ type: 'agent:done', game: finalKey, ...(renamedFrom ? { from: renamedFrom } : {}), stopped: false, canUndo: undoDepth > 0, undoDepth, durationMs: Date.now() - startedAt });
      }
    });
  };

  if (warmupRecipe) {
    const warmLabel = `Starting local model ${warmupRecipe}`;
    broadcast({ type: 'agent:activity', game: turn.game, id: 'warmup', label: warmLabel, state: 'running' });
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
      activeTurns.delete(turn.game);
      saveReply({ error: `Failed to start local model ${warmupRecipe}: ${err.message}` });
      broadcast({ type: 'agent:activity', game: turn.game, id: 'warmup', label: warmLabel, state: 'error' });
      broadcast({ type: 'agent:error', game: turn.game, message: `Failed to start local model ${warmupRecipe}: ${err.message}` });
    });
    warmup.on('close', code => {
      if (warmErrored) return;
      if (turn.stopped) {
        activeTurns.delete(turn.game);
        saveReply({ stopped: true });
        broadcast({ type: 'agent:done', game: turn.game, stopped: true, canUndo: snapshots.has(turn.game), durationMs: Date.now() - startedAt });
        return;
      }
      if (code !== 0) {
        activeTurns.delete(turn.game);
        broadcast({ type: 'agent:activity', game: turn.game, id: 'warmup', label: warmLabel, state: 'error' });
        const msg = warmErr.trim().split('\n').slice(-4).join('\n') || `Local model ${warmupRecipe} failed to start (exit ${code})`;
        saveReply({ error: msg });
        broadcast({ type: 'agent:error', game: turn.game, message: msg });
        return;
      }
      broadcast({ type: 'agent:activity', game: turn.game, id: 'warmup', label: warmLabel, state: 'done', durationMs: Date.now() - startedAt });
      broadcast({ type: 'agent:status', game: turn.game, status: 'Thinking…' });
      const spec = buildAgentCommand(agent, fullPrompt, resumeId, requestedModel);
      if (!spec) {
        activeTurns.delete(turn.game);
        saveReply({ error: `Failed to configure local model ${warmupRecipe}` });
        broadcast({ type: 'agent:error', game: turn.game, message: `Failed to configure local model ${warmupRecipe}` });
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

function stopVibeTurn(targetKey) {
  const turn = activeTurns.get(targetKey);
  if (!turn) return false;
  turn.stopped = true;
  signalProcessGroup(turn.proc, 'SIGTERM');
  setTimeout(() => {
    if (activeTurns.get(turn.game) === turn) signalProcessGroup(turn.proc, 'SIGKILL');
  }, 1500).unref();
  return true;
}

// Hyprland window control scoped strictly to Game Vibes's unique window class.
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

function findGameVibesAddress(cb) {
  hyprctl(['clients', '-j'], (err, stdout) => {
    if (err || !stdout) return cb(null);
    try {
      const list = JSON.parse(stdout);
      const win = list.find(c => c.class === WINDOW_CLASS);
      cb(win?.address || null);
    } catch {
      cb(null);
    }
  });
}

function closeGameVibesWindow(cb) {
  findGameVibesAddress(addr => {
    if (!addr) return cb?.(null);
    hyprDispatch(`hl.dsp.window.close({ window = "address:${addr}" })`, ['closewindow', `address:${addr}`], cb);
  });
}

function toggleFullscreen(cb) {
  hyprctl(['activewindow', '-j'], (err, stdout) => {
    if (err || !stdout) return cb?.(null);
    try {
      if (JSON.parse(stdout)?.class !== WINDOW_CLASS) return cb?.(null);
    } catch {
      return cb?.(null);
    }
    hyprDispatch('hl.dsp.window.fullscreen({ mode = "fullscreen" })', ['fullscreen', '0'], cb);
  });
}

function focusGameVibesWindow(cb) {
  findGameVibesAddress(addr => {
    if (!addr) return cb?.(null);
    hyprDispatch(`hl.dsp.focus({ window = "address:${addr}" })`, ['focuswindow', `address:${addr}`], cb);
  });
}

function cleanupRuntimeFile() {
  try {
    const raw = fs.readFileSync(RUNTIME_FILE, 'utf8');
    if (JSON.parse(raw).pid === process.pid) fs.unlinkSync(RUNTIME_FILE);
  } catch {}
}

function armIdleExit(delayMs) {
  if (noIdleExit) return;
  clearTimeout(idleTimer);
  idleTimer = setTimeout(() => {
    if (sseClients.size === 0) shutdown(false);
  }, delayMs);
}

function shutdown(closeWindow = false) {
  if (shuttingDown) return;
  shuttingDown = true;
  clearTimeout(idleTimer);
  try { vibesWatcher?.close(); } catch {}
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
      try { gamesServer.close(); } catch {}
      process.exit(0);
    });
  };
  if (closeWindow) {
    closeGameVibesWindow(() => setTimeout(finish, 80));
  } else {
    finish();
  }
}

process.on('SIGINT', () => shutdown(false));
process.on('SIGTERM', () => shutdown(false));

// ---- Shell + API server (strictly isolated from the games origin) ----------
function verifyShellSecurity(req, { requireToken = true, requireOrigin = false } = {}) {
  const fetchSite = req.headers['sec-fetch-site'];
  if (fetchSite && fetchSite !== 'same-origin' && fetchSite !== 'none') return 'Cross-site request blocked';
  if (requireOrigin) {
    const origin = req.headers.origin;
    if (!origin || origin !== shellOrigin) return 'Invalid Origin';
  }
  const cookies = parseCookies(req.headers.cookie);
  if (!safeEqual(cookies.vibes_session || '', sessionCookie)) return 'Missing session';
  if (requireToken) {
    const tok = req.headers['x-vibes-token'];
    if (!safeEqual(typeof tok === 'string' ? tok : '', apiToken)) return 'Invalid token';
  }
  return null;
}

function parseRequestUrl(req, origin) {
  try { return new URL(req.url, origin); } catch { return null; }
}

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

  // Local CLI IPC (single-instance focus / switch game), authorized by mode-0600 ipcToken.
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
      const game = typeof body.game === 'string' && SLUG_RE.test(body.game) ? body.game : '';
      const newGame = Boolean(body.newGame);
      const agent = typeof body.agent === 'string' && VALID_AGENT_IDS.has(body.agent) ? body.agent : '';
      const model = typeof body.model === 'string' && MODEL_RE.test(body.model) ? body.model : '';
      const keepMode = Boolean(body.keepMode);
      broadcast({ type: 'open', game, newGame, agent, model, keepMode, games: listGames(), agents: listAvailableAgents(agent, model) });
      focusGameVibesWindow();
      return sendJson(res, 200, { ok: true });
    } catch (err) {
      return sendJson(res, 400, { error: err.message });
    }
  }

  // Main Studio shell entry point: requires one-time boot nonce or active HttpOnly session cookie.
  if (req.method === 'GET' && url.pathname === '/game-vibes') {
    const fetchSite = req.headers['sec-fetch-site'];
    if (fetchSite && fetchSite !== 'none' && fetchSite !== 'same-origin') {
      res.writeHead(403, { 'Content-Type': 'text/plain' });
      return res.end('Forbidden');
    }
    const givenBoot = url.searchParams.get('boot') || '';
    const cookies = parseCookies(req.headers.cookie);
    const hasCookie = safeEqual(cookies.vibes_session || '', sessionCookie);
    const hasBoot = bootNonce && safeEqual(givenBoot, bootNonce);
    if (!hasBoot && !hasCookie) {
      res.writeHead(403, { 'Content-Type': 'text/plain' });
      return res.end('Forbidden: launch Game Vibes through omarchy-games-vibes-launch');
    }
    const headers = {
      'Content-Type': 'text/html; charset=utf-8',
      'Cache-Control': 'no-store',
      'X-Frame-Options': 'DENY',
      'X-Content-Type-Options': 'nosniff',
      'Content-Security-Policy': `default-src 'self'; script-src 'self' 'unsafe-inline'; style-src 'self' 'unsafe-inline'; img-src 'self' data:; frame-src ${gamesOrigin}; connect-src 'self';`,
    };
    if (hasBoot) {
      bootNonce = '';  // single-use
      headers['Set-Cookie'] = `vibes_session=${sessionCookie}; HttpOnly; SameSite=Strict; Path=/`;
    }
    const safeInitialAgent = VALID_AGENT_IDS.has(initialAgent) ? initialAgent : '';
    const cachedNet = readCachedNetworkModels();
    const bootNetwork = cachedNet ? cachedNet.data : await fetchNetworkModelsStatus();
    const bootstrap = {
      // Only issue the API token on initial one-time boot redemption; same-tab refreshes
      // recover it from origin+port-scoped sessionStorage so a stolen loopback cookie alone
      // cannot mint API credentials.
      token: hasBoot ? apiToken : '',
      gamesOrigin,
      initialGame,
      initialNew,
      initialAgent: safeInitialAgent,
      initialModel,
      agent: getDefaultAgent(),
      agents: listAvailableAgents(safeInitialAgent, initialModel, bootNetwork),
      palette: readPalette(),
      games: listGames(),
      prefs: readPrefs(),
    };
    const payload = JSON.stringify(bootstrap).replace(/</g, '\\u003c');
    const html = fs.readFileSync(STUDIO_HTML_PATH, 'utf8')
      .replace('/*BOOTSTRAP*/null', () => payload);
    res.writeHead(200, headers);
    return res.end(html);
  }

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
      games: listGames(),
      palette: readPalette(),
      agent: getDefaultAgent(),
      agents: listAvailableAgents(),
      gamesOrigin,
    });
  }

  if (req.method === 'GET' && url.pathname === '/api/models') {
    const agent = url.searchParams.get('agent') || getDefaultAgent();
    if (!VALID_AGENT_IDS.has(agent)) return sendJson(res, 200, { agent, models: [], defaultModel: '' });
    const models = await fetchModelsForAgent(agent);
    const defaultModel = readDefaultModelForAgent(agent, models);
    return sendJson(res, 200, { agent, models: models.map(({ id, label }) => ({ id, label })), defaultModel });
  }

  if (req.method === 'POST' && url.pathname === '/api/prefs') {
    const body = await readJsonBody(req).catch(() => ({}));
    return sendJson(res, 200, { ok: true, prefs: writePrefs(body) });
  }

  if (req.method === 'POST' && url.pathname === '/api/vibe') {
    let body;
    try { body = await readJsonBody(req); } catch (e) { return sendJson(res, 400, { error: e.message }); }
    const prompt = typeof body.prompt === 'string' ? body.prompt.trim() : '';
    const isNewGame = Boolean(body.newGame);
    const game = isNewGame ? '__new__' : (typeof body.game === 'string' ? body.game : '');
    const requestedAgent = typeof body.agent === 'string' ? body.agent : '';
    const requestedModel = typeof body.model === 'string' ? body.model : '';
    if (!prompt) return sendJson(res, 400, { error: 'Prompt is required' });
    if (!isNewGame && !SLUG_RE.test(game)) return sendJson(res, 400, { error: 'Invalid game name' });
    const result = startVibeTurn(game, prompt, isNewGame, requestedAgent, requestedModel);
    return sendJson(res, result.error ? 400 : 200, result);
  }

  if (req.method === 'POST' && url.pathname === '/api/vibe/stop') {
    const body = await readJsonBody(req).catch(() => ({}));
    const key = body.newGame ? '__new__' : (typeof body.game === 'string' ? body.game : '');
    return sendJson(res, 200, { stopped: stopVibeTurn(key) });
  }

  if (req.method === 'POST' && url.pathname === '/api/vibe/reset') {
    const body = await readJsonBody(req).catch(() => ({}));
    const key = body.newGame ? '__new__' : (typeof body.game === 'string' ? body.game : '');
    if (!isChatKey(key)) return sendJson(res, 400, { error: 'Invalid game' });
    if (activeTurns.has(key)) return sendJson(res, 409, { error: 'Stop the running agent before starting a new chat' });
    // The chat stays in the game's list, so it can be picked up again later.
    if (key === '__new__') {
      chatStores.delete(key);
    } else {
      loadChatStore(key).active = '';
      saveChatStore(key);
    }
    return sendJson(res, 200, { ok: true });
  }

  if (req.method === 'GET' && url.pathname === '/api/chats') {
    const key = url.searchParams.get('game') || '';
    if (!SLUG_RE.test(key)) return sendJson(res, 400, { error: 'Invalid game' });
    return sendJson(res, 200, chatListing(key));
  }

  if (req.method === 'POST' && url.pathname === '/api/vibe/resume') {
    const body = await readJsonBody(req).catch(() => ({}));
    const key = typeof body.game === 'string' ? body.game : '';
    if (!SLUG_RE.test(key)) return sendJson(res, 400, { error: 'Invalid game' });
    if (activeTurns.has(key)) return sendJson(res, 409, { error: 'Stop the running agent before switching chats' });
    const store = loadChatStore(key);
    const chat = store.chats.find(c => c.id === body.chat);
    if (!chat) return sendJson(res, 404, { error: 'That chat is no longer saved' });
    store.active = chat.id;
    saveChatStore(key);
    return sendJson(res, 200, chatListing(key));
  }

  if (req.method === 'POST' && url.pathname === '/api/vibe/undo') {
    const body = await readJsonBody(req).catch(() => ({}));
    const game = typeof body.game === 'string' && SLUG_RE.test(body.game) ? body.game : '';
    if (!game) return sendJson(res, 400, { error: 'Invalid game' });
    const ok = restoreSnapshot(game);
    if (ok) {
      broadcast({ type: 'reload', game, file: 'index.html (restored)', at: Date.now() });
      broadcast({ type: 'games', games: listGames() });
    }
    return sendJson(res, ok ? 200 : 404, { ok, undoDepth: snapshots.get(game)?.length || 0 });
  }

  if (req.method === 'POST' && url.pathname === '/api/game/duplicate') {
    const body = await readJsonBody(req).catch(() => ({}));
    const game = typeof body.game === 'string' ? body.game.trim() : '';
    const name = typeof body.name === 'string' ? body.name.trim() : '';
    const result = duplicateGame(game, name);
    if (result.error) return sendJson(res, 400, result);
    broadcast({ type: 'games', games: listGames() });
    return sendJson(res, 200, result);
  }

  if (req.method === 'POST' && url.pathname === '/api/game/delete') {
    const body = await readJsonBody(req).catch(() => ({}));
    const game = typeof body.game === 'string' ? body.game.trim() : '';
    const result = deleteUserGame(game);
    if (result.error) return sendJson(res, 400, result);
    broadcast({ type: 'games', games: listGames() });
    if (result.reverted) broadcast({ type: 'reload', game, file: 'reverted to shipped', at: Date.now() });
    return sendJson(res, 200, result);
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

  res.writeHead(404, { 'Content-Type': 'text/plain' });
  res.end('Not found');
});

// ---- Games origin server (strictly cross-origin from Shell/API) ------------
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

// Start shellServer on a fresh ephemeral port on 127.0.0.1, and prefer a deterministic
// port (47322) on 127.0.0.2 for the static games origin so per-game localStorage saves
// persist across restarts while keeping cookies strictly host-isolated from 127.0.0.1.
const PREFERRED_GAMES_PORT = 47322;
const GAMES_BIND_HOST = '127.0.0.2';
await new Promise(resolve => shellServer.listen(0, '127.0.0.1', resolve));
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

shellPort = shellServer.address().port;
gamesPort = gamesServer.address().port;
shellHost = `127.0.0.1:${shellPort}`;
shellOrigin = `http://${shellHost}`;
gamesHost = `${GAMES_BIND_HOST}:${gamesPort}`;
gamesOrigin = `http://${gamesHost}`;
setTimeout(() => { bootNonce = ''; }, 15000).unref();
armIdleExit(30000);

watchVibesRoot();
watchTheme();

// Write mode-0600 runtime descriptor atomically via exclusive staging file.
const runtimeTmp = `${RUNTIME_FILE}.${process.pid}.${crypto.randomBytes(6).toString('hex')}`;
fs.writeFileSync(runtimeTmp, JSON.stringify({
  pid: process.pid,
  shellPort,
  ipcToken,
}), { flag: 'wx', mode: 0o600 });
fs.renameSync(runtimeTmp, RUNTIME_FILE);

const bootUrl = `${shellOrigin}/game-vibes?boot=${bootNonce}`;
const readyLine = JSON.stringify({ bootUrl, shellOrigin, gamesOrigin, pid: process.pid }) + '\n';
if (readyFile === '-' || readyFile === '/dev/stdout') {
  process.stdout.write(readyLine);
} else if (readyFile) {
  try { fs.writeFileSync(readyFile, readyLine); } catch {}
}
