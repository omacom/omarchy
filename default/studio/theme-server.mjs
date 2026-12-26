#!/usr/bin/env node

// Theme Studio: make a theme with a coding agent while watching it drawn as a
// desktop. Colors and wallpapers can be changed by hand too, and nothing
// touches the real desktop until the person applies the theme.

import fs from 'node:fs';
import path from 'node:path';
import crypto from 'node:crypto';
import { spawn, execFile, execFileSync } from 'node:child_process';
import { OMARCHY_PATH, OMARCHY_BIN, HOME } from './agents.mjs';
import {
  startStudio, activeTurns, broadcastList, isKnownItem,
  isContainedDir, readFilePrefix, readJsonBody, sendJson, verifyShellSecurity,
} from './server.mjs';

const THEMES_DIR = path.join(HOME, '.config', 'omarchy', 'themes');
const CURRENT_DIR = path.join(HOME, '.local', 'state', 'omarchy', 'current');
const CACHE_DIR = path.join(process.env.XDG_CACHE_HOME || path.join(HOME, '.cache'), 'omarchy', 'theme-studio');
// Wallpapers the agent found, by theme, for the person to pick from.
const CANDIDATES_DIR = path.join(CACHE_DIR, 'candidates');
const THUMBS_DIR = path.join(CACHE_DIR, 'thumbs');
const UNDO_DIR = path.join(CACHE_DIR, `undo-${process.pid}`);
const MAX_UNDO_STEPS = 10;
// As omarchy-theme-install names them.
const THEME_RE = /^[a-z0-9_][a-z0-9._+-]*$/;
const IMAGE_TYPES = { '.jpg': 'image/jpeg', '.jpeg': 'image/jpeg', '.png': 'image/png', '.webp': 'image/webp', '.gif': 'image/gif', '.bmp': 'image/bmp' };
const VIDEO_RE = /\.(mp4|m4v|mov|webm|mkv|avi)$/i;
const COLOR_RE = /^#[0-9a-f]{6}$/i;

for (const dir of [CANDIDATES_DIR, THUMBS_DIR]) fs.mkdirSync(dir, { recursive: true });
const undoStacks = new Map();     // slug -> directory identity and snapshots

const colorsFile = slug => path.join(THEMES_DIR, slug, 'colors.toml');

// As omarchy-theme-color reads it: what is between the quotes.
function readColors(slug) {
  const colors = {};
  for (const [, key, value] of (readFilePrefix(colorsFile(slug), 65536) || '').matchAll(/^\s*([a-z0-9_]+)\s*=\s*["']([^"'\n]*)["']/gm)) {
    colors[key] = value;
  }
  return colors;
}

// Every color as the desktop gets it, those the file leaves out included.
const resolved = new Map();       // slug -> { text, colors }
function resolveColors(slug) {
  const text = readFilePrefix(colorsFile(slug), 65536);
  if (resolved.get(slug)?.text !== text) {
    const colors = {};
    try {
      const out = execFileSync(path.join(OMARCHY_BIN, 'omarchy-theme-color'), ['--file', colorsFile(slug), '--all'], { encoding: 'utf8', timeout: 5000 });
      for (const line of out.trim().split('\n')) colors[line.split('\t')[0]] = line.split('\t')[1];
    } catch {}
    resolved.set(slug, { text, colors });
  }
  return resolved.get(slug).colors;
}

const wallpaperDir = (slug, picked) => (picked ? path.join(THEMES_DIR, slug, 'backgrounds') : path.join(CANDIDATES_DIR, slug));

// A theme can come from a git repo, so neither a folder of images nor an image
// in it may be a link to somewhere else.
function listImages(dir) {
  if (!isContainedDir(path.dirname(dir), path.basename(dir))) return [];
  let names = [];
  try { names = fs.readdirSync(dir).sort(); } catch { return []; }
  return names.flatMap(name => {
    if (name.startsWith('.') || name.startsWith('omarchy.') || !(IMAGE_TYPES[path.extname(name).toLowerCase()] || VIDEO_RE.test(name))) return [];
    try {
      const st = fs.lstatSync(path.join(dir, name));
      return st.isFile() && st.size ? [{ name, v: Math.round(st.mtimeMs), size: st.size }] : [];
    } catch {
      return [];
    }
  });
}

const baseName = name => name.replace(/^\d+-/, '');

// Whether the desktop shows this theme as it is now, edits included.
function isApplied(slug, wallpapers) {
  const files = images => images.map(i => `${i.name}:${i.size}`).join('/');
  try {
    return fs.readFileSync(path.join(CURRENT_DIR, 'theme.name'), 'utf8').trim() === slug
      && fs.readFileSync(path.join(CURRENT_DIR, 'theme', 'colors.toml'), 'utf8') === fs.readFileSync(colorsFile(slug), 'utf8')
      && files(listImages(path.join(CURRENT_DIR, 'theme', 'backgrounds'))) === files(wallpapers);
  } catch {
    return false;
  }
}

function listThemes() {
  let names = [];
  try { names = fs.readdirSync(THEMES_DIR).sort(); } catch {}
  // Another theme installed under a removed one's name must not undo to it.
  for (const slug of undoStacks.keys()) if (!names.includes(slug)) discardHistory(slug);
  return names
    // Only once known: until then a new theme is not yet its agent's.
    .filter(slug => isKnownItem(slug) && isContainedDir(THEMES_DIR, slug) && readFilePrefix(colorsFile(slug), 1) !== null)
    .map(slug => {
      const wallpapers = listImages(wallpaperDir(slug, true));
      const picked = new Set(wallpapers.map(i => baseName(i.name)));
      return {
        name: slug,
        title: slug.split(/[-_]/).map(word => word.charAt(0).toUpperCase() + word.slice(1)).join(' '),
        colors: readColors(slug),
        drawn: resolveColors(slug),
        wallpapers,
        candidates: listImages(wallpaperDir(slug, false)).filter(i => !picked.has(baseName(i.name))),
        applied: isApplied(slug, wallpapers),
        undoDepth: undoStack(slug).length,
      };
    });
}

// ---- Undo ------------------------------------------------------------------
// A copy of the whole theme, wallpapers included, on disk, where a filesystem
// with reflinks makes it free. A .git beside them is left alone both ways.
const visible = dir => fs.readdirSync(dir).filter(name => !name.startsWith('.'));

function copyInto(from, to) {
  for (const name of visible(from)) {
    fs.cpSync(path.join(from, name), path.join(to, name), { recursive: true, verbatimSymlinks: true, mode: fs.constants.COPYFILE_FICLONE });
  }
}

function discardHistory(slug) {
  const history = undoStacks.get(slug);
  if (!history) return;
  undoStacks.delete(slug);
  fs.closeSync(history.fd);
  fs.rmSync(path.join(UNDO_DIR, slug), { recursive: true, force: true });
}

// Pin the directory while it has snapshots. A reinstall between scans cannot
// reuse its inode, even on filesystems without a birth time.
function undoStack(slug) {
  const history = undoStacks.get(slug);
  if (!history) return [];
  const original = fs.fstatSync(history.fd, { bigint: true });
  const current = fs.lstatSync(path.join(THEMES_DIR, slug), { bigint: true, throwIfNoEntry: false });
  if (current?.dev === original.dev && current.ino === original.ino) return history.stack;
  discardHistory(slug);
  return [];
}

function snapshot(slug) {
  const stack = undoStack(slug);
  const theme = path.join(THEMES_DIR, slug);
  const dir = path.join(UNDO_DIR, slug, crypto.randomBytes(6).toString('hex'));
  if (!stack.length) {
    const fd = fs.openSync(theme, fs.constants.O_DIRECTORY | fs.constants.O_NOFOLLOW);
    undoStacks.set(slug, { fd, stack });
  }
  try {
    fs.mkdirSync(dir, { recursive: true });
    copyInto(theme, dir);
  } catch (error) {
    if (!stack.length) discardHistory(slug);
    else fs.rmSync(dir, { recursive: true, force: true });
    throw error;
  }
  stack.push(dir);
  if (stack.length > MAX_UNDO_STEPS) fs.rmSync(stack.shift(), { recursive: true, force: true });
}

function undo(slug) {
  const theme = isContainedDir(THEMES_DIR, slug);
  const stack = theme && undoStack(slug);
  const dir = stack?.at(-1);
  if (!dir) return false;
  // Copied beside the theme's files first, so a copy that fails costs nothing.
  const restored = fs.mkdtempSync(path.join(theme, '.undo-'));
  try {
    copyInto(dir, restored);
    for (const name of visible(theme)) fs.rmSync(path.join(theme, name), { recursive: true, force: true });
    for (const name of visible(restored)) fs.renameSync(path.join(restored, name), path.join(theme, name));
  } finally {
    fs.rmSync(restored, { recursive: true, force: true });
  }
  stack.pop();
  if (stack.length) fs.rmSync(dir, { recursive: true, force: true });
  else discardHistory(slug);
  return true;
}

// ---- Changes made by hand --------------------------------------------------
function setColor(slug, key, value) {
  const text = fs.readFileSync(colorsFile(slug), 'utf8');
  const line = new RegExp(`^(\\s*${key}\\s*=\\s*)(["'])[^"'\\n]*\\2`, 'm');
  if (!line.test(text)) throw new Error(`No ${key} in colors.toml`);
  snapshot(slug);
  fs.writeFileSync(colorsFile(slug), text.replace(line, `$1"${value}"`));
}

// Backgrounds are shown in name order, so their numbers are their order. Every
// one goes through a name of its own first, since the new names can be taken.
function orderWallpapers(slug, names) {
  const dir = wallpaperDir(slug, true);
  const stem = name => path.parse(name).name;
  const moves = names.flatMap((name, i) => {
    const next = `${i + 1}-${baseName(name)}`;
    // An intro or loop belongs to the wallpaper it shares its name with, or to the
    // first of several.
    const videos = ['intros', 'loops'].map(sub => path.join(dir, sub)).flatMap(sub => listImages(sub)
      .filter(video => stem(video.name) === stem(name) && names.findIndex(other => stem(other) === stem(name)) === i)
      .map(video => [sub, video.name, stem(next) + path.extname(video.name)]));
    return [[dir, name, next], ...videos];
  });
  moves.forEach(([folder, name], i) => fs.renameSync(path.join(folder, name), path.join(folder, `.moving-${i}`)));
  moves.forEach(([folder, , next], i) => fs.renameSync(path.join(folder, `.moving-${i}`), path.join(folder, next)));
}

// Pick a candidate, put a wallpaper back among them, or show one first.
function changeWallpaper(slug, action, name) {
  const picked = listImages(wallpaperDir(slug, true)).map(i => i.name);
  const from = action === 'pick' ? listImages(wallpaperDir(slug, false)).map(i => i.name) : picked;
  if (!from.includes(name)) throw new Error(`No wallpaper ${name}`);
  snapshot(slug);
  if (action === 'pick') {
    const added = `${picked.length + 1}-${baseName(name)}`;
    fs.mkdirSync(wallpaperDir(slug, true), { recursive: true });
    if (!isContainedDir(path.join(THEMES_DIR, slug), 'backgrounds')) throw new Error('backgrounds/ is a link to another folder');
    fs.copyFileSync(path.join(wallpaperDir(slug, false), name), path.join(wallpaperDir(slug, true), added), fs.constants.COPYFILE_EXCL);
    orderWallpapers(slug, [...picked, added]);
  } else if (action === 'drop') {
    const file = path.join(wallpaperDir(slug, true), name);
    const kept = path.join(wallpaperDir(slug, false), baseName(name));
    fs.mkdirSync(path.dirname(kept), { recursive: true });
    // Usually still there from when it was picked; another image of its name stays too.
    if (!fs.existsSync(kept)) fs.copyFileSync(file, kept);
    else if (!fs.readFileSync(kept).equals(fs.readFileSync(file))) fs.copyFileSync(file, path.join(path.dirname(kept), name));
    fs.unlinkSync(file);
    orderWallpapers(slug, picked.filter(other => other !== name));
  } else {
    orderWallpapers(slug, [name, ...picked.filter(other => other !== name)]);
  }
}

// What omarchy agent look theme, which the agent answers to as well, finds wrong.
function checkTheme(slug) {
  return new Promise(resolve => {
    const out = path.join(CACHE_DIR, `look-${process.pid}.png`);
    execFile(path.join(OMARCHY_BIN, 'omarchy-agent-look-theme'), [path.join(THEMES_DIR, slug), '--out', out], { timeout: 60000 }, (err, stdout) => {
      fs.rmSync(out, { force: true });
      const problems = [...String(stdout).matchAll(/^  - (.+)$/gm)].map(m => m[1]);
      resolve(err && !problems.length ? ['the theme could not be drawn; a wallpaper may be damaged'] : problems);
    });
  });
}

// The shell's own choice of bar text over a wallpaper: a color, or "mist" for
// the theme's text on a faint background.
function barText(slug, name, picked) {
  if (!listImages(wallpaperDir(slug, picked)).some(i => i.name === name)) throw new Error(`No wallpaper ${name}`);
  const { foreground, background } = resolveColors(slug);
  return new Promise(resolve => {
    execFile(path.join(OMARCHY_BIN, 'omarchy-bar-text-color'), ['top', '26', foreground, background,
      '--background', path.join(wallpaperDir(slug, picked), name), '--screen', '1280x720', '--spans', '0-0.12,0.42-0.58,0.88-1'],
    { timeout: 10000 }, (_err, stdout) => resolve(String(stdout).trim()));
  });
}

async function applyTheme(slug) {
  // omarchy theme set succeeds without the shell, leaving the old bar and wallpaper up.
  await new Promise((resolve, reject) => {
    execFile(path.join(OMARCHY_BIN, 'omarchy-shell'), ['shell', 'ping'], { timeout: 5000 },
      err => (err ? reject(new Error('Not applied: the Omarchy shell did not answer')) : resolve()));
  });
  await new Promise((resolve, reject) => {
    // Its background jobs outlive it, so wait for its exit and not its output.
    const proc = spawn(path.join(OMARCHY_BIN, 'omarchy-theme-set'), [slug], { stdio: 'ignore' });
    proc.on('error', reject);
    proc.on('exit', code => (code === 0 ? resolve() : reject(new Error(`omarchy theme set failed (exit ${code})`))));
  });
  // It moves on to the next wallpaper, or back to the last one shown; the page promises the first.
  const first = path.join(CURRENT_DIR, 'theme', 'backgrounds', listImages(wallpaperDir(slug, true))[0]?.name || '');
  if (fs.existsSync(first) && fs.realpathSync(path.join(CURRENT_DIR, 'background')) !== fs.realpathSync(first)) {
    await new Promise(resolve => execFile(path.join(OMARCHY_BIN, 'omarchy-theme-bg-set'), [first], { timeout: 10000 }, resolve));
  }
}

// ---- Routes ----------------------------------------------------------------
// A still of the first frame, which is all a video or an animation shows here.
function still(file, v, size) {
  const thumb = path.join(THUMBS_DIR, `${crypto.createHash('sha256').update(`${file}\0${v}\0${size}`).digest('hex').slice(0, 32)}.jpg`);
  return new Promise(resolve => {
    if (fs.existsSync(thumb)) return resolve(thumb);
    const temp = `${thumb}.${crypto.randomBytes(4).toString('hex')}.jpg`;
    execFile('magick', [`${file}[0]`, '-thumbnail', `${size}^`, '-gravity', 'center', '-extent', size, '-quality', '82', temp], { timeout: 20000 }, err => {
      if (err) return resolve(null);
      fs.renameSync(temp, thumb);
      resolve(thumb);
    });
  });
}

async function sendWallpaper(req, res, url) {
  const err = verifyShellSecurity(req, { requireToken: false });
  if (err) return sendJson(res, 403, { error: err });
  const slug = url.searchParams.get('theme') || '';
  const dir = wallpaperDir(slug, url.searchParams.has('picked'));
  const image = THEME_RE.test(slug) && listImages(dir).find(i => i.name === url.searchParams.get('name'));
  const file = image && path.join(dir, image.name);
  const size = url.searchParams.has('thumb') ? '320x180' : VIDEO_RE.test(file) && '1920x1080';
  const shown = file && size ? await still(file, image.v, size) : file;
  if (!shown) return sendJson(res, 404, { error: 'No such wallpaper' });
  res.writeHead(200, {
    'Content-Type': IMAGE_TYPES[path.extname(shown).toLowerCase()],
    'Cache-Control': 'private, max-age=3600',
    'X-Content-Type-Options': 'nosniff',
  });
  fs.createReadStream(shown).on('error', () => res.destroy()).pipe(res);
}

async function themeRoute(req, res, url) {
  if (req.method === 'GET' && url.pathname === '/wallpaper') return sendWallpaper(req, res, url);
  const action = url.pathname.match(/^\/api\/theme\/(check|bar|color|wallpaper|apply)$/)?.[1];
  if (req.method !== 'POST' || !action) return;

  const body = await readJsonBody(req).catch(() => ({}));
  const slug = body.theme;
  if (!listThemes().some(theme => theme.name === slug)) return sendJson(res, 404, { error: 'No such theme' });
  try {
    if (action === 'check') return sendJson(res, 200, { problems: await checkTheme(slug) });
    if (action === 'bar') return sendJson(res, 200, { text: await barText(slug, body.name, Boolean(body.picked)) });
    if (activeTurns.has(slug)) throw new Error('The agent is still working on this theme');
    if (action === 'apply') {
      await applyTheme(slug);
    } else if (action === 'color') {
      if (!/^[a-z0-9_]+$/.test(body.key) || !COLOR_RE.test(body.value)) throw new Error('Invalid color');
      setColor(slug, body.key, body.value);
    } else {
      if (!['pick', 'drop', 'first'].includes(body.action)) throw new Error('Invalid action');
      changeWallpaper(slug, body.action, body.name);
    }
    broadcastList();
    sendJson(res, 200, { ok: true });
  } catch (err) {
    sendJson(res, 400, { error: err.message });
  }
}

function buildThemePrompt(slug, userPrompt, isFirstTurn, isNew) {
  if (!isFirstTurn) return userPrompt;
  const skill = path.join(OMARCHY_PATH, 'default', 'agents', 'skills', 'omarchy-make-theme', 'SKILL.md');
  return [
    isNew
      ? `Create a new Omarchy theme in ${THEMES_DIR}/<slug>/ following ${skill}. Use a slug that is neither there nor in ${OMARCHY_PATH}/themes yet.`
      : `You are editing the Omarchy theme "${slug}" in ${path.join(THEMES_DIR, slug)}. Follow the conventions in ${skill}.`,
    `IMPORTANT: You are running inside Theme Studio, which differs from the skill in these ways:`,
    `- The theme is drawn live beside you each time you save. NEVER run omarchy theme set or open a window: the person applies the theme with a button when they like it.`,
    isNew ? `- Write colors.toml first, in one go with its final values, so there is something to look at while you find wallpapers.` : '',
    `- Download wallpaper candidates to ${CANDIDATES_DIR}/${isNew ? '<slug>' : slug}/, not /tmp/candidates, under short descriptive names. Leave there the six to twelve that suit the theme, delete the rest, and copy your best two to four to backgrounds/. The person picks from the others by eye.`,
    `- Colors and wallpapers can also be changed by hand here, so read the files again before each edit and keep what changed.`,
    `Share brief 1-line progress notes as you work, and keep your final reply to 1-3 sentences.`,
    ``,
    `${isNew ? 'Look or inspiration' : 'Requested change'}: ${userPrompt}`,
  ].filter((line, i, all) => line || i === all.length - 2).join('\n');
}

let candidatesTimer = null;
const candidatesWatcher = fs.watch(CANDIDATES_DIR, { recursive: true, persistent: false }, () => {
  clearTimeout(candidatesTimer);
  candidatesTimer = setTimeout(broadcastList, 300);
});
candidatesWatcher.on('error', () => {});

await startStudio({
  kind: 'theme',
  name: 'Theme Studio',
  id: 'theme-studio',
  launcher: 'omarchy studio theme',
  page: path.join(OMARCHY_PATH, 'default', 'studio', 'theme-studio.html'),
  root: THEMES_DIR,
  mainFile: 'colors.toml',
  slugRe: THEME_RE,
  list: listThemes,
  prepareTurn(slug) {
    const dir = isContainedDir(THEMES_DIR, slug);
    if (!dir) return { error: `No theme called ${slug}` };
    snapshot(slug);
    return { dir };
  },
  buildPrompt: buildThemePrompt,
  undo,
  route: themeRoute,
  close() { fs.rmSync(UNDO_DIR, { recursive: true, force: true }); },
});
