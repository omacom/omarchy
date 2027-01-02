// The coding agents a Studio can drive: which are set up, their models, the
// command that runs one, and its streaming output as events every agent shares.

import fs from 'node:fs';
import path from 'node:path';
import { execFile, execFileSync } from 'node:child_process';

export const OMARCHY_PATH = process.env.OMARCHY_PATH;
if (!OMARCHY_PATH) {
  console.error('OMARCHY_PATH is not set');
  process.exit(1);
}

export const HOME = process.env.HOME;
export const STATE_DIR = process.env.XDG_STATE_HOME || path.join(HOME, '.local', 'state');
const LOCAL_MODELS_DIR = path.join(STATE_DIR, 'omarchy', 'agent-local');
const LOCAL_STATUS_FILE = path.join(LOCAL_MODELS_DIR, 'status.json');
const NETWORK_MODELS_FILE = path.join(LOCAL_MODELS_DIR, 'network.json');
let networkRefreshInFlight = null;
let lastNetworkModels = null;     // { data, at }
export const MODEL_RE = /^[A-Za-z0-9][A-Za-z0-9._:/@-]{0,127}$/;
export const modelCache = new Map();     // agentId -> Promise<Array<{id, label}>>

export const OMARCHY_BIN = path.join(OMARCHY_PATH, 'bin');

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

export function readCachedNetworkModels() {
  let file = null;
  try { file = JSON.parse(fs.readFileSync(NETWORK_MODELS_FILE, 'utf8')); } catch {}
  const fileAt = Number(file?.updated_ms) || 0;
  if (lastNetworkModels && (!file || lastNetworkModels.at >= fileAt)) return lastNetworkModels;
  return file ? { data: file, at: fileAt } : null;
}

export function fetchNetworkModelsStatus() {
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

export function readPalette() {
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
  { id: 'hermes', label: 'Hermes', bin: 'hermes' },
  { id: 'opencode', label: 'OpenCode', bin: 'opencode' },
  { id: 'pi', label: 'Pi', bin: 'pi' },
];

export const VALID_AGENT_IDS = new Set([...SUPPORTED_AGENTS.map(a => a.id), 'local']);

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

function getHermesHome() {
  const raw = (process.env.HERMES_HOME || '').trim();
  if (!raw) return path.join(HOME, '.hermes');
  if (raw === '~') return HOME;
  if (raw.startsWith('~/')) return path.join(HOME, raw.slice(2));
  return raw;
}

function getHermesConfigPath() {
  const hermesHome = getHermesHome();
  try {
    const profile = fs.readFileSync(path.join(hermesHome, 'active_profile'), 'utf8').trim().toLowerCase();
    if (profile && profile !== 'default' && !/[/\\]/.test(profile) && profile !== '.' && profile !== '..') {
      const profileDir = path.join(hermesHome, 'profiles', profile);
      if (fs.existsSync(profileDir) && fs.statSync(profileDir).isDirectory()) {
        return path.join(profileDir, 'config.yaml');
      }
    }
  } catch {}
  return path.join(hermesHome, 'config.yaml');
}

function readHermesDefaultModel() {
  try {
    const yaml = fs.readFileSync(getHermesConfigPath(), 'utf8');
    const unquote = v => v.replace(/\s+#.*$/, '').trim().replace(/^(['"])(.*)\1$/, '$2').trim();
    let inModel = false;
    let modelIndent = -1;
    let fallback = '';
    for (const raw of yaml.split('\n')) {
      if (/^\s*(#|$)/.test(raw)) continue;
      const indent = raw.match(/^\s*/)[0].length;
      if (inModel) {
        if (indent <= modelIndent) {
          inModel = false;
        } else {
          const m = raw.match(/^\s*(default|model|name)\s*:\s*(.+)$/);
          if (m) {
            const val = unquote(m[2]);
            if (m[1] === 'default' && MODEL_RE.test(val)) return val;
            if (!fallback && MODEL_RE.test(val)) fallback = val;
          }
          continue;
        }
      }
      const top = raw.match(/^model\s*:\s*(.*)$/);
      if (top) {
        const val = unquote(top[1]);
        if (val && !val.startsWith('{') && MODEL_RE.test(val)) return val;
        inModel = true;
        modelIndent = indent;
      }
    }
    return fallback;
  } catch {
    return '';
  }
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

export function listAvailableAgents(includeAgent = '', includeModel = '', network = undefined) {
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

export const getDefaultAgent = () => runOmarchy('omarchy-default-agent');

export function fetchModelsForAgent(agent, onChange) {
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
          if (key(fresh) !== before) onChange('local');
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

    if (agent === 'hermes') {
      const model = readHermesDefaultModel();
      return model ? [{ id: model, label: model }] : [];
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

export function readDefaultModelForAgent(agent, models) {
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

// Build agent command and parse normalized streaming events across Omarchy's agents.
export function buildAgentCommand(agent, prompt, sessionId, model, env) {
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
  if (agent === 'hermes') {
    delete env.HERMES_SESSION_SOURCE;
    const args = ['chat', '--yolo', '--format', 'stream-json'];
    if (safeModel) args.push('--model', safeModel);
    if (sessionId) args.push('--resume', sessionId);
    args.push(`--query=${prompt}`);
    return { cmd: 'hermes', args, env, format: 'hermes' };
  }
  if (agent === 'opencode') {
    const args = ['run', '--format', 'json'];
    if (safeModel) args.push('--model', safeModel);
    if (sessionId) args.push('--session', sessionId);
    args.push('--', prompt);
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
    args.push('--', prompt);
    return { cmd: 'pi', args, env, format: 'pi' };
  }
  return null;
}

export function formatToolStatus(name, input) {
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
    if (cmd.includes('look page')) return 'Checking page in browser';
    if (cmd.includes('look theme')) return 'Checking theme';
    if (cmd.includes('wallhaven.cc')) return 'Finding wallpapers';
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

export function extractPartialToolInput(raw) {
  const out = {};
  for (const [, key, val] of raw.matchAll(PARTIAL_FIELD_RE)) {
    if (out[key]) continue;
    try { out[key] = JSON.parse(`"${val}"`); } catch { out[key] = val; }
  }
  return out;
}

export function formatToolProgress(bytes, lines) {
  if (lines >= 5) return `${lines} lines`;
  if (bytes >= 512) return `${(bytes / 1024).toFixed(1)} KB`;
  return '';
}

function formatCodexFileChange(changes) {
  if (!Array.isArray(changes) || !changes.length) return 'Updating files';
  const files = changes.map(c => c?.path ? path.basename(String(c.path)) : '').filter(Boolean);
  if (files.length === 1) {
    const kind = String(changes[0]?.kind || '').toLowerCase();
    return `${kind === 'add' || kind === 'create' ? 'Writing' : 'Editing'} ${files[0]}`;
  }
  return files.length > 1 ? `Updating ${files.length} files` : 'Updating files';
}

export function parseAgentLine(format, line, ctx) {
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

  if (format === 'hermes') {
    if (obj.session_id) ctx.setSession(obj.session_id);
    if (obj.type === 'text') {
      if (typeof obj.text === 'string' && obj.text) ctx.emitDelta(obj.text);
    } else if (obj.type === 'tool_use') {
      ctx.activity(obj.tool_call_id || obj.name, formatToolStatus(obj.name, obj.input || {}));
    } else if (obj.type === 'tool_result') {
      ctx.activity(obj.tool_call_id || obj.name, '', {
        state: obj.is_error ? 'error' : 'done',
        durationMs: obj.duration_ms || 0,
      });
      ctx.startText();
    } else if (obj.type === 'result') {
      ctx.finishActivities();
      if (obj.text && !ctx.sawDelta) ctx.emitDelta(String(obj.text));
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

export function getLocalModelWarmupRecipe(requestedModel) {
  const status = readLocalModelsStatus({ live: true });
  const target = resolveLocalModelTarget(requestedModel, status);
  if (!target || target.includes('/')) return null; // paired machines start their own models
  const info = status?.models?.[target];
  if (!info) return null;
  return `${info.unit || ''}/${info.sub_state || ''}` === 'active/running' ? null : target;
}
