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
const undoStacks = new Map();     // slug -> [snapshot dir]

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

// Compare large videos without loading them into the server. Reuse the
// result across list events until either file changes or is replaced.
const comparisons = new Map();
function sameMedia(source, target) {
  const versions = [source, target].map(file => {
    const stat = fs.lstatSync(file, { bigint: true });
    if (!stat.isFile()) throw new Error('Expected a media file');
    return `${stat.dev}:${stat.ino}:${stat.ctimeNs}`;
  }).join('/');
  const key = `${source}\0${target}`;
  const cached = comparisons.get(key);
  if (cached?.versions === versions) return cached.equal;
  let equal = true;
  try {
    execFileSync('cmp', ['-s', '--', source, target]);
  } catch (err) {
    if (err.status !== 1) throw err;
    equal = false;
  }
  comparisons.set(key, { versions, equal });
  return equal;
}

// Whether the desktop shows this theme as it is now, edits included.
let failedBackground = null;
function isApplied(slug, wallpapers) {
  try {
    if (failedBackground === slug || fs.readFileSync(path.join(CURRENT_DIR, 'theme.name'), 'utf8').trim() !== slug) return false;
    const dir = path.join(CURRENT_DIR, 'theme', 'backgrounds');
    const current = listImages(dir);
    return fs.readFileSync(path.join(CURRENT_DIR, 'theme', 'colors.toml'), 'utf8') === fs.readFileSync(colorsFile(slug), 'utf8')
      && current.length === wallpapers.length
      && wallpapers.every(({ name, size }, i) => name === current[i].name && size === current[i].size
        && sameWallpaper(wallpaperDir(slug, true), name, dir, name));
  } catch {
    return false;
  }
}

function listThemes() {
  let names = [];
  try { names = fs.readdirSync(THEMES_DIR).sort(); } catch {}
  // Another theme installed under a removed one's name must not undo to it.
  for (const slug of undoStacks.keys()) if (!names.includes(slug)) undoStacks.delete(slug);
  return names
    // Only once known: until then a new theme is not yet its agent's.
    .filter(slug => isKnownItem(slug) && isContainedDir(THEMES_DIR, slug) && readFilePrefix(colorsFile(slug), 1) !== null)
    .map(slug => {
      const dir = wallpaperDir(slug, true);
      const cache = wallpaperDir(slug, false);
      const wallpapers = listImages(dir);
      return {
        name: slug,
        title: slug.split(/[-_]/).map(word => word.charAt(0).toUpperCase() + word.slice(1)).join(' '),
        colors: readColors(slug),
        drawn: resolveColors(slug),
        wallpapers,
        candidates: listImages(cache).filter(item => !wallpapers.some(({ name }) =>
          baseName(name) === baseName(item.name) && sameWallpaper(dir, name, cache, item.name))),
        applied: isApplied(slug, wallpapers),
        undoDepth: undoStacks.get(slug)?.length || 0,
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

function snapshot(slug) {
  const stack = undoStacks.get(slug) || [];
  const dir = path.join(UNDO_DIR, slug, crypto.randomBytes(6).toString('hex'));
  fs.mkdirSync(dir, { recursive: true });
  copyInto(path.join(THEMES_DIR, slug), dir);
  stack.push(dir);
  if (stack.length > MAX_UNDO_STEPS) fs.rmSync(stack.shift(), { recursive: true, force: true });
  undoStacks.set(slug, stack);
}

function undo(slug) {
  const theme = isContainedDir(THEMES_DIR, slug);
  const dir = theme && undoStacks.get(slug)?.at(-1);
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
  undoStacks.get(slug).pop();
  fs.rmSync(dir, { recursive: true, force: true });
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

const stem = name => path.parse(name).name;
const numbered = (name, index, count) => `${String(index).padStart(String(count).length, '0')}-${baseName(name)}`;

function companions(dir, name) {
  return ['intros', 'loops'].flatMap(sub => listImages(path.join(dir, sub))
    .filter(video => stem(video.name) === stem(name))
    .map(video => ({ sub, name: video.name })));
}

function sameWallpaper(dir, name, otherDir, otherName, videos = companions(dir, name)) {
  try {
    if (!sameMedia(path.join(dir, name), path.join(otherDir, otherName))) return false;
    const other = companions(otherDir, otherName);
    return videos.length === other.length && videos.every((video, i) =>
      video.sub === other[i].sub && path.extname(video.name) === path.extname(other[i].name)
      && sameMedia(path.join(dir, video.sub, video.name), path.join(otherDir, video.sub, other[i].name)));
  } catch {
    return false;
  }
}

// Copy the whole selection before removing anything. A cache entry can have
// the same name but different contents, or belong to a different loop.
function copyWallpaper(from, to, name, next, videos) {
  fs.mkdirSync(to, { recursive: true });
  if (!isContainedDir(path.dirname(to), path.basename(to))) throw new Error('Invalid wallpaper folder');
  const copied = [];
  try {
    for (const video of videos) {
      const dir = path.join(to, video.sub);
      fs.mkdirSync(dir, { recursive: true });
      if (!isContainedDir(to, video.sub)) throw new Error('Invalid video folder');
      const target = path.join(dir, stem(next) + path.extname(video.name));
      fs.copyFileSync(path.join(from, video.sub, video.name), target, fs.constants.COPYFILE_EXCL);
      copied.push(target);
    }
    fs.copyFileSync(path.join(from, name), path.join(to, next), fs.constants.COPYFILE_EXCL);
  } catch (err) {
    for (const target of copied) fs.unlinkSync(target);
    throw err;
  }
}

// The desktop sorts names lexically. Pad all prefixes to the same width.
function orderWallpapers(dir, names) {
  const moves = names.flatMap((name, i) => {
    const next = numbered(name, i + 1, names.length);
    // An intro or loop shared by several images follows the first.
    const videos = names.findIndex(other => stem(other) === stem(name)) === i ? companions(dir, name) : [];
    return [[name, next], ...videos.map(video => [
      path.join(video.sub, video.name), path.join(video.sub, stem(next) + path.extname(video.name)),
    ])];
  }).filter(([name, next]) => name !== next);
  if (!moves.length) return;

  const sources = new Set(moves.map(([name]) => name));
  for (const [, next] of moves) {
    if (!sources.has(next) && fs.lstatSync(path.join(dir, next), { throwIfNoEntry: false }))
      throw new Error(`Cannot replace ${next}`);
  }
  const stage = fs.mkdtempSync(path.join(dir, '.moving-'));
  const undo = [];
  function move(from, to) {
    fs.renameSync(from, to);
    undo.push(() => fs.renameSync(to, from));
  }
  try {
    moves.forEach(([name], i) => move(path.join(dir, name), path.join(stage, String(i))));
    moves.forEach(([, next], i) => move(path.join(stage, String(i)), path.join(dir, next)));
  } catch (err) {
    for (const restore of undo.reverse()) restore();
    throw err;
  } finally {
    fs.rmdirSync(stage);
  }
}

// Pick a candidate, put a wallpaper back among them, or show one first.
function changeWallpaper(slug, action, name, preview) {
  const dir = wallpaperDir(slug, true);
  const cache = wallpaperDir(slug, false);
  const picked = listImages(dir).map(i => i.name);
  const from = action === 'pick' ? listImages(cache).map(i => i.name) : picked;
  if (!from.includes(name)) throw new Error(`No wallpaper ${name}`);
  snapshot(slug);
  if (action === 'pick') {
    const added = numbered(name, picked.length + 1, picked.length + 1);
    copyWallpaper(cache, dir, name, added, companions(cache, name));
    orderWallpapers(dir, [...picked, added]);
    return added;
  } else if (action === 'drop') {
    const remaining = picked.filter(other => other !== name);
    const videos = remaining.some(other => stem(other) === stem(name)) ? [] : companions(dir, name);
    const base = baseName(name);
    const candidates = listImages(cache);
    const matches = (folder, other) => baseName(other) === base && sameWallpaper(dir, name, folder, other, videos);
    if (!candidates.some(item => matches(cache, item.name)) || remaining.some(other => matches(dir, other))) {
      const used = new Set(remaining.map(other => stem(baseName(other))));
      for (const item of candidates) used.add(stem(item.name));
      let next = base;
      for (let n = 2; used.has(stem(next)) || companions(cache, next).length; n++)
        next = `${stem(base)}-${n}${path.extname(base)}`;
      copyWallpaper(dir, cache, name, next, videos);
    }
    for (const video of videos) fs.unlinkSync(path.join(dir, video.sub, video.name));
    fs.unlinkSync(path.join(dir, name));
    orderWallpapers(dir, remaining);
    const index = remaining.indexOf(preview);
    if (index !== -1) return numbered(preview, index + 1, remaining.length);
  } else {
    orderWallpapers(dir, [name, ...picked.filter(other => other !== name)]);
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
  const image = listImages(wallpaperDir(slug, true))[0];
  if (image) {
    const first = path.join(CURRENT_DIR, 'theme', 'backgrounds', image.name);
    const background = path.join(CURRENT_DIR, 'background');
    if (!fs.existsSync(background) || fs.realpathSync(background) !== first) {
      failedBackground = slug;
      await new Promise((resolve, reject) => {
        execFile(path.join(OMARCHY_BIN, 'omarchy-theme-bg-set'), [first], { timeout: 10000 },
          err => err ? reject(new Error('Theme set, but the first wallpaper could not be shown')) : resolve());
      });
    }
  }
  failedBackground = null;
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
    let name;
    if (action === 'apply') {
      await applyTheme(slug);
    } else if (action === 'color') {
      if (!/^[a-z0-9_]+$/.test(body.key) || !COLOR_RE.test(body.value)) throw new Error('Invalid color');
      setColor(slug, body.key, body.value);
    } else {
      if (!['pick', 'drop', 'first'].includes(body.action)) throw new Error('Invalid action');
      name = changeWallpaper(slug, body.action, body.name, body.preview);
    }
    broadcastList();
    sendJson(res, 200, { ok: true, name });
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
