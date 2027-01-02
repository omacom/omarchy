#!/usr/bin/env node

// Theme Studio: make a theme with a coding agent while watching it drawn as a
// desktop. Colors, wallpapers and the main settings of a theme.toml can be
// changed by hand too, and nothing touches the real desktop until the person
// applies the theme.

import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import crypto from 'node:crypto';
import { isDeepStrictEqual } from 'node:util';
import { spawn, execFile, execFileSync } from 'node:child_process';
import { OMARCHY_PATH, OMARCHY_BIN, HOME } from './agents.mjs';
import {
  startStudio, activeTurns, broadcast, broadcastList, isKnownItem,
  isContainedDir, readFilePrefix, readJsonBody, sendJson, verifyShellSecurity,
} from './server.mjs';

const THEMES_DIR = path.join(HOME, '.config', 'omarchy', 'themes');
const CURRENT_DIR = path.join(HOME, '.local', 'state', 'omarchy', 'current');
const TOGGLES_DIR = path.join(HOME, '.local', 'state', 'omarchy', 'toggles');
// Light or dark, as omarchy theme mode remembers it.
const MODE_FILE = path.join(HOME, '.local', 'state', 'omarchy', 'theme-mode');
const CACHE_DIR = path.join(process.env.XDG_CACHE_HOME || path.join(HOME, '.cache'), 'omarchy', 'theme-studio');
// Wallpapers the agent found, by theme, for the person to pick from.
const CANDIDATES_DIR = path.join(CACHE_DIR, 'candidates');
const THUMBS_DIR = path.join(CACHE_DIR, 'thumbs');
const UNDO_DIR = path.join(CACHE_DIR, `undo-${process.pid}`);
const MAX_UNDO_STEPS = 10;
// As omarchy-theme-install names them.
const THEME_RE = /^[a-z0-9_][a-z0-9._+-]*$/;
const IMAGE_TYPES = { '.jpg': 'image/jpeg', '.jpeg': 'image/jpeg', '.png': 'image/png', '.webp': 'image/webp', '.gif': 'image/gif', '.bmp': 'image/bmp' };
// Prefer the same format as omarchy-theme-bg-boot-intro when a clip comes in several.
const VIDEO_TYPES = { '.mp4': 'video/mp4', '.m4v': 'video/mp4', '.mov': 'video/quicktime', '.webm': 'video/webm', '.mkv': 'video/x-matroska', '.avi': 'video/x-msvideo' };
const VIDEO_EXTENSIONS = Object.keys(VIDEO_TYPES);
const videoRank = name => VIDEO_EXTENSIONS.indexOf(path.extname(name).toLowerCase());
const videoType = name => VIDEO_TYPES[path.extname(name).toLowerCase()];
const COLOR_RE = /^#[0-9a-f]{6}$/i;

// The commands run here find each other on the PATH.
process.env.PATH = `${OMARCHY_BIN}${path.delimiter}${process.env.PATH}`;
for (const dir of [CANDIDATES_DIR, THUMBS_DIR, TOGGLES_DIR]) fs.mkdirSync(dir, { recursive: true });
const undoStacks = new Map();     // slug -> [snapshot dir]

// A theme.toml holds everything, and takes the place of a colors.toml.
const MAIN_FILES = ['theme.toml', 'colors.toml'];
const mainFile = slug => MAIN_FILES.map(name => path.join(THEMES_DIR, slug, name)).find(file => readFilePrefix(file, 1) !== null);

// As omarchy-theme-color reads it: what is between the quotes.
function parseColors(text) {
  return Object.fromEntries([...text.matchAll(/^\s*([a-z0-9_]+)\s*=\s*["']([^"'\n]*)["']/gm)].map(([, key, value]) => [key, value]));
}

// A colors.toml theme can supply shell.toml or replace its [lock] section
// with shell.lock.toml. Read the same simple values as Color.parseShell.
function lockStyle(shell) {
  const lock = {};
  let active = false;
  for (const raw of shell.split('\n')) {
    const line = raw.trim();
    const section = line.match(/^\[([\w-]+)\]\s*(?:#.*)?$/);
    if (section) active = section[1] === 'lock';
    if (!active || section) continue;
    const pair = line.match(/^([a-z][\w-]*)\s*=\s*["']([^"']+)["']\s*(?:#.*)?$/i)
      || line.match(/^([a-z][\w-]*)\s*=\s*([a-z][\w-]*|-?\d+(?:\.\d+)?(?:\s+-?\d+(?:\.\d+)?){0,3})\s*(?:#.*)?$/i);
    if (pair && pair[2].length <= 300) lock[pair[1].replaceAll('-', '_')] = pair[2];
  }
  return lock;
}

// Every mode's settings as the file has them, and its palette as the desktop
// gets it, colors the file leaves out included.
function describe(file, text, shell) {
  if (path.basename(file) === 'theme.toml') {
    return JSON.parse(execFileSync(path.join(OMARCHY_BIN, 'omarchy-theme-unpack'), ['--json', file], { encoding: 'utf8', timeout: 5000, stdio: ['ignore', 'pipe', 'ignore'] }));
  }
  const out = execFileSync(path.join(OMARCHY_BIN, 'omarchy-theme-color'), ['--file', file, '--all'], { encoding: 'utf8', timeout: 5000 });
  const palette = Object.fromEntries(out.trim().split('\n').map(line => line.split('\t')));
  const mode = palette.mode === 'light' ? 'light' : 'dark';
  const settings = { colors: parseColors(text) };
  if (shell) {
    const lock = lockStyle(shell);
    if (Object.keys(lock).length) settings.shell = { lock };
  }
  return { mode, modes: { [mode]: { palette, settings } } };
}

const described = new Map();      // slug -> { key, theme }
function readTheme(slug, file = mainFile(slug)) {
  const text = file ? readFilePrefix(file, 262144) : '';
  let shell;
  if (file && path.basename(file) === 'colors.toml') {
    const dir = path.dirname(file);
    const lock = readFilePrefix(path.join(dir, 'shell.lock.toml'), 65536);
    shell = lock === null ? readFilePrefix(path.join(dir, 'shell.toml'), 262144) : `[lock]\n${lock}`;
  }
  // The chosen mode is part of the answer.
  const key = [file, text, shell, readFilePrefix(MODE_FILE, 16)].join('\0');
  const last = described.get(slug);
  if (last?.key !== key) {
    // One an agent is halfway through writing keeps showing as it last was.
    let theme = last?.theme || { mode: 'dark', modes: { dark: { palette: {}, settings: {} } } };
    try {
      const read = describe(file, text, shell);
      if (read.mode) theme = read;
    } catch {}
    described.set(slug, { key, theme });
  }
  return described.get(slug).theme;
}

const inMode = (slug, mode) => {
  const theme = readTheme(slug);
  return theme.modes[mode] ? mode : theme.mode;
};

// Only the pictures and fonts used by this mode's lock screen. The browser
// asks for a part of the preview, never a path into the theme.
const FONT_TYPES = { '.ttf': 'font/ttf', '.otf': 'font/otf', '.ttc': 'font/collection' };
function lockFiles({ lock, shell }) {
  const files = new Map();
  const picture = (part, name) => {
    if (typeof name === 'string' && /^(?:[\w-][\w .-]*\/)*[\w-][\w .-]*\.(png|svg)$/.test(name)) files.set(part, name);
  };
  const font = (part, name) => {
    if (typeof name === 'string' && /^[\p{L}\p{N}_-][\p{L}\p{N}_ .-]*\.(ttf|otf|ttc)$/iu.test(name)) files.set(part, `fonts/${name}`);
  };
  if (!lock && !shell?.lock) return files;
  font('font', shell?.font?.file);
  picture('frame', shell?.lock?.frame_image);
  if (lock?.layout === 'splash') picture('mark', 'splash/unlock.png');
  if (!lock?.layout && Array.isArray(lock?.widgets) && lock.widgets.length <= 64) {
    lock.widgets.forEach((widget, i) => {
      if (widget?.id === 'picture') picture(String(i), widget.image);
      if (['clock', 'date'].includes(widget?.id)) font(String(i), widget.font);
    });
  }
  return files;
}

// Rendering a row of small buttons at 1024px can exhaust the SVG timeout.
// Allow twice the largest button size, and draw panel frames at the same
// size as shell_pictures in omarchy-theme-unpack.
function svgSize(file, part, shell) {
  if (!file.endsWith('.svg')) return;
  if (part.startsWith('button')) return 128;
  if (!['menu', 'popups', 'notifications', 'lock'].includes(part)) return 1024;
  const frame = shell[part];
  const size = Number(frame.frame_size ?? 12);
  const slice = Number(frame.frame_slice ?? 12);
  const repeat = Number(frame.frame_repeat ?? 12);
  if (![size, slice, repeat].every(n => Number.isInteger(n) && n > 0)) return 1024;
  return Math.min(1024, Math.floor((2 * slice + repeat) * size * 2 / slice));
}

// One file can supply more than one size of picture or face of a font.
const revision = (stat, variant = 0) => `${stat.ino}-${stat.ctimeMs}-${variant}`;

function lockAssets(slug, mode, settings) {
  const files = lockFiles(settings);
  if (!files.size) return;
  const dir = isContainedDir(THEMES_DIR, slug);
  const assets = {};
  const urls = new Map();
  for (const [part, name] of files) {
    try {
      const size = svgSize(name, part === 'frame' ? 'lock' : part, settings.shell);
      const key = name + ':' + (size ?? 0);
      if (!urls.has(key)) {
        const file = path.join(dir, name);
        const stat = fs.lstatSync(file);
        if (!stat.isFile() || fs.realpathSync.native(file) !== file) continue;
        // Share one URL between widgets using the same font. A picture
        // redrawn under the same name, on the other hand, gets a new URL.
        urls.set(key, `/lock-asset?${new URLSearchParams({ theme: slug, mode, part, v: revision(stat, size) })}`);
      }
      assets[part] = urls.get(key);
    } catch {}
  }
  return assets;
}

const wallpaperDir = (slug, picked) => (picked ? path.join(THEMES_DIR, slug, 'backgrounds') : path.join(CANDIDATES_DIR, slug));

// A theme can come from a git repo, so neither a folder of images nor an image
// in it may be a link to somewhere else.
function listImages(dir) {
  if (!isContainedDir(path.dirname(dir), path.basename(dir))) return [];
  let names = [];
  try { names = fs.readdirSync(dir).sort(); } catch { return []; }
  return names.flatMap(name => {
    if (name.startsWith('.') || name.startsWith('omarchy.') || !(IMAGE_TYPES[path.extname(name).toLowerCase()] || videoType(name))) return [];
    try {
      const st = fs.lstatSync(path.join(dir, name));
      return st.isFile() && st.size ? [{ name, v: Math.round(st.mtimeMs), size: st.size }] : [];
    } catch {
      return [];
    }
  });
}

const baseName = name => path.basename(name).replace(/^\d+-/, '');

// Compare matching names once per file revision, even for a large video.
const comparisons = new Map();
function sameFile(...files) {
  const key = files.join('\0');
  const version = files.map(file => fs.lstatSync(file, { bigint: true, throwIfNoEntry: false })?.ctimeNs).join('/');
  const last = comparisons.get(key);
  if (last?.version === version) return last.equal;
  let equal = true;
  try {
    execFileSync('cmp', ['-s', ...files]);
  } catch (err) {
    if (err.status !== 1) return false;
    equal = false;
  }
  comparisons.set(key, { version, equal });
  return equal;
}

const stem = name => path.parse(name).name;
function companions(file, root = path.dirname(file)) {
  const videos = new Map();
  // As in theme-unpack, files under the mode replace shared ones of the same name.
  for (const dir of new Set([root, path.dirname(file)])) {
    for (const kind of ['intros', 'loops']) {
      for (const { name } of listImages(path.join(dir, kind))) {
        if (stem(name) !== stem(file)) continue;
        const ext = path.extname(name);
        videos.set(kind + ext, { dir, kind, ext, file: path.join(dir, kind, name) });
      }
    }
  }
  return videos;
}

function samePicture(slug, candidate, image) {
  if (candidate.size !== image.size || baseName(candidate.name) !== baseName(image.name)) return false;
  const cached = path.join(wallpaperDir(slug, false), candidate.name);
  const file = path.join(wallpaperDir(slug, true), image.name);
  if (!sameFile(cached, file)) return false;
  const videos = companions(cached);
  const picked = companions(file, wallpaperDir(slug, true));
  return videos.size === picked.size && [...videos].every(([key, video]) =>
    picked.has(key) && sameFile(video.file, picked.get(key).file));
}

// The browser asks for the font of a desktop widget, never a path into a theme.
function widgetFontName({ desktop, shell }, index) {
  const widgets = desktop?.widgets;
  if (!Array.isArray(widgets) || widgets.length > 64) return;
  const widget = widgets[index];
  if (!['clock', 'date', 'playing'].includes(widget?.id || widget)) return;
  const name = widget?.font || shell?.font?.file;
  if (typeof name === 'string' && /^[\p{L}\p{N}_-][\p{L}\p{N}_ .-]*\.(ttf|otf|ttc)$/iu.test(name)) return name;
}

function fontVersion(stat) {
  if (stat.isFile() && stat.size > 0 && stat.size <= 16 * 1024 * 1024) return `${stat.ino}-${stat.ctimeMs}`;
}

function widgetFonts(slug, mode, settings) {
  const widgets = settings.desktop?.widgets;
  if (!Array.isArray(widgets) || !widgets.length || widgets.length > 64) return;
  const dir = isContainedDir(path.join(THEMES_DIR, slug), 'fonts');
  if (!dir) return;
  const urls = {};
  const seen = new Map();
  for (const i of widgets.keys()) {
    const name = widgetFontName(settings, i);
    if (!name) continue;
    try {
      if (!seen.has(name)) {
        const v = fontVersion(fs.lstatSync(path.join(dir, name)));
        if (!v) continue;
        seen.set(name, `/widget-font?${new URLSearchParams({ theme: slug, mode, i, v })}`);
      }
      urls[i] = seen.get(name);
    } catch {}
  }
  return urls;
}

function sendWidgetFont(req, res, url) {
  const err = verifyShellSecurity(req, { requireToken: false });
  if (err) return sendJson(res, 403, { error: err });
  const missing = () => sendJson(res, 404, { error: 'No such widget font' });
  const { theme, mode, i, v } = Object.fromEntries(url.searchParams);
  const dir = isKnownItem(theme) && isContainedDir(THEMES_DIR, theme);
  const view = dir && ['light', 'dark'].includes(mode) && readTheme(theme).modes[mode];
  const name = view && widgetFontName(view.settings, i);
  if (!name || !v) return missing();
  const file = path.join(dir, 'fonts', name);
  let fd, data;
  try {
    fd = fs.openSync(file, fs.constants.O_RDONLY | fs.constants.O_NOFOLLOW | fs.constants.O_NONBLOCK);
    const stat = fs.fstatSync(fd);
    if (fontVersion(stat) !== v || fs.readlinkSync(`/proc/self/fd/${fd}`) !== file) return missing();
    data = Buffer.alloc(stat.size);
    if (fs.readSync(fd, data) !== stat.size) return missing();
  } catch {
    return missing();
  } finally {
    if (fd !== undefined) fs.closeSync(fd);
  }
  const type = { '.ttf': 'font/ttf', '.otf': 'font/otf', '.ttc': 'font/collection' }[path.extname(name).toLowerCase()];
  res.writeHead(200, { 'Content-Type': type, 'Cache-Control': 'private, max-age=3600', 'X-Content-Type-Options': 'nosniff' });
  res.end(data);
}

// The wallpapers a mode shows: its own, from backgrounds/light or dark, and the
// shared ones, whose names it can take over. Named by their path in backgrounds/.
function listWallpapers(slug, mode) {
  if (!isContainedDir(path.join(THEMES_DIR, slug), 'backgrounds')) return [];
  const dir = wallpaperDir(slug, true);
  const shown = new Map();
  for (const image of listImages(dir)) shown.set(image.name, image);
  for (const image of listImages(path.join(dir, mode))) shown.set(image.name, { ...image, name: `${mode}/${image.name}` });
  return [...shown.keys()].sort().map(name => shown.get(name));
}

// Titles and terminals name a family. A theme can put both families in
// one collection, as Omadore 64 does. Scan once per revision of its fonts.
const windowFonts = new Map();
function fontFamilies(dir) {
  const folder = isContainedDir(dir, 'fonts');
  if (!folder) return;
  try {
    const files = new Map();
    for (const name of fs.readdirSync(folder)) {
      if (!/\.(ttf|otf|ttc)$/i.test(name) || /[\t\r\n]/.test(name)) continue;
      const file = path.join(folder, name);
      const stat = fs.lstatSync(file);
      if (stat.isFile() && stat.size && stat.size <= 16 * 1024 * 1024) files.set(file, stat.ctimeMs);
    }
    if (!files.size) return;
    const key = JSON.stringify([...files]);
    if (windowFonts.get(dir)?.key !== key) {
      const faces = new Map();
      windowFonts.set(dir, { key, faces });
      const scan = execFileSync('fc-scan', ['--format', '%{file}\\t%{index}\\t%{family[0]}\\t%{style[0]}\\n', ...files.keys()],
        { encoding: 'utf8', timeout: 1000, stdio: ['ignore', 'pipe', 'ignore'] });
      for (const line of scan.split('\n')) {
        const [file, index, name, style] = line.split('\t');
        if (!name || !files.has(file) || !/^\d+$/.test(index)) continue;
        if (!faces.has(name) || style === 'Regular') faces.set(name, { file, index: Number(index) });
      }
    }
    return windowFonts.get(dir).faces;
  } catch {}
}

// Only the artwork referenced by this mode, never a path from the request.
function windowFiles(dir, { windows, shell, terminal }) {
  const files = new Map();
  const picture = (part, name) => {
    if (typeof name === 'string' && /^(?:[\w-][\w .-]*\/)*[\w-][\w .-]*\.(png|svg)$/.test(name)) files.set(part, { file: path.join(dir, name) });
  };
  const font = (part, name) => {
    if (typeof name === 'string' && /^[\p{L}\p{N}_-][\p{L}\p{N}_ .+-]*\.(ttf|otf|ttc)$/iu.test(name)) files.set(part, { file: path.join(dir, 'fonts', name) });
  };
  const paired = (part, entry) => {
    picture(part, entry?.image);
    picture(part + 'Inactive', entry?.image_inactive);
  };
  const bar = windows?.titlebar;
  paired('title', bar);
  if (windows?.frame?.image) paired('frame', windows.frame);
  if (Array.isArray(bar?.buttons)) bar.buttons.slice(0, 8).forEach((button, i) => paired('button' + i, button));
  for (const name of ['menu', 'popups', 'notifications']) picture(name, shell?.[name]?.frame_image);
  picture('art', shell?.menu?.art);
  font('shellFont', shell?.font?.file);
  font('barIcons', shell?.bar?.icon_file);
  if (bar?.font || terminal?.font) {
    const faces = fontFamilies(dir);
    if (faces?.has(bar?.font)) files.set('titleFont', faces.get(bar.font));
    if (faces?.has(terminal?.font)) files.set('terminalFont', faces.get(terminal.font));
  }
  return files;
}

function windowAssets(slug, mode, settings) {
  const dir = isContainedDir(THEMES_DIR, slug);
  if (!dir) return;
  const files = windowFiles(dir, settings);
  if (!files.size) return;
  const parts = {}, urls = new Map();
  for (const [part, { file, index }] of files) {
    try {
      const stat = fs.lstatSync(file);
      if (!stat.isFile() || !stat.size || stat.size > (/\.(svg|png)$/.test(file) ? 1 : 16) * 1024 * 1024 || fs.realpathSync.native(file) !== file) continue;
      const v = revision(stat, index ?? svgSize(file, part, settings.shell));
      const key = file + ':' + v;
      if (!urls.has(key)) urls.set(key, `/window-asset?${new URLSearchParams({ theme: slug, mode, part, v })}`);
      parts[part] = urls.get(key);
    } catch {}
  }
  return parts;
}

const newest = dir => Math.max(fs.statSync(dir).mtimeMs, ...visible(dir).map(name => {
  const st = fs.lstatSync(path.join(dir, name));
  return st.isDirectory() ? newest(path.join(dir, name)) : st.mtimeMs;
}));

// The first picture is the still. As in splashPictureEncode, a gap ends
// the sequence. Keep the revisions so a redraw under the same name shows up.
function splashFrames(dir, kind) {
  const frames = [];
  for (let i = 1; i <= 16; i++) {
    const name = `${kind}${i === 1 ? '' : '-' + i}.png`;
    const st = fs.lstatSync(path.join(dir, name), { throwIfNoEntry: false });
    if (!st?.isFile() || !st.size || st.size > 8 * 1024 * 1024) break;
    frames.push({ name, v: st.ctimeMs });
  }
  return frames;
}

function splashPictures(dir) {
  const splash = isContainedDir(dir, 'splash');
  if (!splash) return;
  try {
    return { unlock: splashFrames(splash, 'unlock'), shutdown: splashFrames(splash, 'shutdown') };
  } catch {}
}

// The mode the desktop shows this theme in, as it is now, edits included.
function appliedMode(slug) {
  try {
    const set = path.join(CURRENT_DIR, 'theme.name');
    if (fs.readFileSync(set, 'utf8').trim() !== slug || newest(path.join(THEMES_DIR, slug)) > fs.statSync(set).mtimeMs) return '';
    return inMode(slug, parseColors(fs.readFileSync(path.join(CURRENT_DIR, 'theme', 'colors.toml'), 'utf8')).mode);
  } catch {
    return '';
  }
}

// Index the intro and loop directories once for the whole row of wallpapers.
// A mode can supply a clip for a shared still. Only list files Studio can serve.
function withMotion(images, dir, mode) {
  if (!images.length) return images;
  const clips = new Map();
  const folders = mode && isContainedDir(dir, mode) ? ['', mode] : [''];
  for (const folder of folders) {
    for (const kind of ['intro', 'loop']) {
      const sub = path.join(folder, kind + 's');
      for (const clip of listImages(path.join(dir, sub))) {
        if (!videoType(clip.name)) continue;
        const key = stem(clip.name);
        if (!clips.has(key)) clips.set(key, {});
        const motion = clips.get(key);
        if (!motion[kind] || videoRank(clip.name) <= videoRank(motion[kind].name)) {
          motion[kind] = { ...clip, name: path.join(sub, clip.name) };
        }
      }
    }
  }
  return images.map(image => {
    const motion = videoType(image.name) ? { video: image } : clips.get(stem(image.name));
    return motion ? { ...image, motion } : image;
  });
}

// The browser may request the end of an MP4 first, or seek back to loop.
function sendClip(req, res, dir, clip) {
  const { name, size } = clip;
  const headers = {
    'Content-Type': videoType(name),
    'X-Content-Type-Options': 'nosniff',
    'Cache-Control': 'private, no-store',
    'Accept-Ranges': 'bytes',
  };
  let start = 0, end = size - 1;
  const range = /^bytes=(\d*)-(\d*)$/.exec(req.headers.range);
  if (range && (range[1] || range[2])) {
    start = range[1] ? Number(range[1]) : Math.max(0, size - Number(range[2]));
    if (range[1] && range[2]) end = Math.min(end, Number(range[2]));
    if (start > end) {
      res.writeHead(416, { 'Content-Range': 'bytes */' + size });
      return res.end();
    }
    headers['Content-Range'] = `bytes ${start}-${end}/${size}`;
  }
  headers['Content-Length'] = end - start + 1;
  const stream = fs.createReadStream(path.join(dir, name), { start, end, flags: fs.constants.O_RDONLY | fs.constants.O_NOFOLLOW });
  res.on('close', () => stream.destroy());
  stream.on('error', () => res.destroy());
  res.writeHead(headers['Content-Range'] ? 206 : 200, headers);
  stream.pipe(res);
}

function listThemes() {
  let names = [];
  try { names = fs.readdirSync(THEMES_DIR).sort(); } catch {}
  // Another theme installed under a removed one's name must not undo to it.
  for (const slug of undoStacks.keys()) if (!names.includes(slug)) undoStacks.delete(slug);
  return names
    // Only once known: until then a new theme is not yet its agent's.
    .filter(slug => isKnownItem(slug) && isContainedDir(THEMES_DIR, slug))
    .flatMap(slug => {
      const file = mainFile(slug);
      if (!file) return [];
      const { mode, modes } = readTheme(slug, file);
      const cache = wallpaperDir(slug, false);
      const candidates = withMotion(listImages(cache), cache);
      return {
        name: slug,
        splash: splashPictures(path.dirname(file)),
        title: slug.split(/[-_]/).map(word => word.charAt(0).toUpperCase() + word.slice(1)).join(' '),
        widgetFonts: Object.fromEntries(Object.entries(modes).map(([name, { settings }]) => [name, widgetFonts(slug, name, settings)])),
        full: path.basename(file) === 'theme.toml',
        icons: Boolean(isContainedDir(path.dirname(file), 'icons')),
        cursors: Boolean(isContainedDir(path.join(THEMES_DIR, slug), 'cursors')),
        saver: themeSaver(path.join(THEMES_DIR, slug)),
        mode,
        windowAssets: Object.fromEntries(Object.entries(modes).map(([name, { settings }]) => [name, windowAssets(slug, name, settings)])),
        modes: Object.fromEntries(Object.entries(modes).map(([name, { palette, settings }]) => {
          const wallpapers = withMotion(listWallpapers(slug, name), wallpaperDir(slug, true), name);
          const available = candidates.filter(candidate => !wallpapers.some(image => samePicture(slug, candidate, image)));
          return [name, { palette, settings, bar: previewBar(settings, palette), wallpapers, candidates: available }];
        })),
        lockAssets: Object.fromEntries(Object.entries(modes).map(([name, { settings }]) => [name, lockAssets(slug, name, settings)])),
        applied: appliedMode(slug),
        undoDepth: undoStacks.get(slug)?.length || 0,
      };
    });
}

// Movie first, as in omarchy-screensaver-run. Only the revision and kind travel
// with the theme list. Nothing is decoded until the preview is opened.
function themeSaver(root) {
  const dir = isContainedDir(root, 'screensaver');
  if (!dir) return;
  try {
    const files = fs.readdirSync(dir, { withFileTypes: true }).filter(entry => entry.isFile()
      && /^(screensaver\.(mp4|webm|frag|toml)|image[1-4]\.(png|jpg|webp))$/.test(entry.name));
    const kind = ['mp4', 'webm', 'frag'].find(ext => files.some(entry => entry.name === 'screensaver.' + ext));
    if (kind) return { kind, v: Math.max(fs.statSync(dir).ctimeMs, ...files.map(entry => fs.lstatSync(path.join(dir, entry.name)).ctimeMs)) };
  } catch {}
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

function snapshot(slug, change) {
  const stack = undoStacks.get(slug) || [];
  const dir = path.join(UNDO_DIR, slug, crypto.randomBytes(6).toString('hex'));
  fs.mkdirSync(dir, { recursive: true });
  let result;
  try {
    copyInto(path.join(THEMES_DIR, slug), dir);
    result = change?.();
  } catch (err) {
    fs.rmSync(dir, { recursive: true, force: true });
    throw err;
  }
  stack.push(dir);
  if (stack.length > MAX_UNDO_STEPS) fs.rmSync(stack.shift(), { recursive: true, force: true });
  undoStacks.set(slug, stack);
  return result;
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
const KEY_RE = /^[a-z][a-z0-9_]*$/;

// Changes one value where the file has it, and leaves the rest of the text as it
// is. The first of the tables that has the key is the one, or else the last gets it.
function editToml(text, tables, key, value) {
  const lines = text.split('\n');
  const headers = new Map();
  const found = new Map();
  let table = '';
  lines.forEach((line, i) => {
    const header = line.match(/^\s*\[\s*([^[\]]+?)\s*\]\s*(#.*)?$/);
    if (header) headers.set(table = header[1], i);
    else if (new RegExp(`^\\s*${key}\\s*=`).test(line)) found.set(table, i);
  });
  const at = tables.map(name => found.get(name)).find(i => i !== undefined);
  const last = tables.at(-1);
  if (at !== undefined) {
    lines[at] = lines[at].replace(/(=\s*)("(?:[^"\\]|\\.)*"|'[^']*'|\[[^\]]*\]|[^\s#]+)/, (_all, equals) => equals + JSON.stringify(value));
  } else if (headers.has(last)) {
    lines.splice(headers.get(last) + 1, 0, `${key} = ${JSON.stringify(value)}`);
  } else {
    lines.splice(lines.at(-1) ? lines.length : -1, 0, '', `[${last}]`, `${key} = ${JSON.stringify(value)}`);
  }
  return lines.join('\n');
}

// A setting by its path, such as hyprland.blur.size. One the mode shown has of its
// own changes there, and any other in both.
function setValue(slug, mode, name, value) {
  const file = mainFile(slug);
  const keys = name.split('.');
  // A colors.toml whose background turns light has turned into a light theme.
  const get = theme => keys.reduce((at, key) => at?.[key], (theme.modes[mode] || theme.modes[theme.mode]).settings);
  const text = fs.readFileSync(file, 'utf8');
  if (keys[0] === 'colors' && get(readTheme(slug)) === undefined) throw new Error(`No ${keys[1]} in ${path.basename(file)}`);
  const full = path.basename(file) === 'theme.toml';
  const table = keys.slice(0, -1).join('.');
  const edited = editToml(text, full ? [`${mode}.${table}`, table] : [''], keys.at(-1), value);
  // TOML can write the same thing in ways this doesn't read, so make sure of it.
  const scratch = fs.mkdtempSync(path.join(os.tmpdir(), 'theme-studio-'));
  try {
    const copy = path.join(scratch, path.basename(file));
    fs.writeFileSync(copy, edited);
    let landed = false;
    try { landed = isDeepStrictEqual(get(describe(copy, edited)), value); } catch {}
    if (!landed) throw new Error(`Couldn't change ${name} in ${path.basename(file)}; ask the agent to`);
  } finally {
    fs.rmSync(scratch, { recursive: true, force: true });
  }
  snapshot(slug);
  fs.writeFileSync(file, edited);
}

// Backgrounds are shown in name order, so their numbers are their order. A mode's
// own replaces the shared one of its name, so a name changes in every folder at once.
function orderWallpapers(slug, names) {
  const dir = wallpaperDir(slug, true);
  const folders = ['', 'light', 'dark'].filter(sub => isContainedDir(dir, sub)).map(sub => path.join(dir, sub));
  const all = folders.flatMap(folder => listImages(folder).map(image => image.name));
  const numbered = (name, i) => `${String(i).padStart(String(names.length).length, '0')}-${baseName(name)}`;
  const renamed = new Map(names.map((name, i) => [path.basename(name), numbered(name, i + 1)]));
  // One only the other mode shows keeps its name, unless that is now taken.
  const taken = new Set([...renamed.values()].map(stem));
  for (const name of all.filter(other => !renamed.has(other))) {
    let next = name;
    for (let i = names.length + 1; taken.has(stem(next)); i++) next = numbered(name, i);
    taken.add(stem(next));
    renamed.set(name, next);
  }
  const moves = folders.flatMap(folder => {
    const images = listImages(folder).map(({ name }) => [name, renamed.get(name)]);
    // An intro or loop belongs to the wallpaper it shares its name with, one beside
    // it before any other, or to the first of several.
    const stems = new Map([...[...renamed].reverse(), ...images.toSorted(([, a], [, b]) => parseInt(b, 10) - parseInt(a, 10))].map(([name, next]) => [stem(name), stem(next)]));
    const videos = ['intros', 'loops'].map(kind => path.join(folder, kind)).flatMap(kind => listImages(kind)
      .filter(({ name }) => stems.has(stem(name)))
      .map(({ name }) => [kind, name, stems.get(stem(name)) + path.extname(name)]));
    return [...images.map(move => [folder, ...move]), ...videos];
  }).filter(([, name, next]) => name !== next);
  if (!moves.length) return renamed;
  // Stage swaps together so a failed rename can be unwound in reverse order.
  const sources = new Set(moves.map(([folder, name]) => path.join(folder, name)));
  for (const [folder, , next] of moves) {
    const target = path.join(folder, next);
    if (!sources.has(target) && fs.lstatSync(target, { throwIfNoEntry: false })) throw new Error(`Cannot replace ${next}`);
  }
  stageFiles(dir, [...sources], put => moves.forEach(([folder, , next], i) => put(i, path.join(folder, next))));
  return renamed;
}

// Keep the originals until the whole reorder succeeds, including any removal.
function stageFiles(dir, files, action) {
  const stage = fs.mkdtempSync(path.join(dir, '.moving-'));
  const saved = i => path.join(stage, String(i));
  const undo = [];
  function move(from, to) {
    fs.renameSync(from, to);
    undo.push(() => fs.renameSync(to, from));
  }
  try {
    files.forEach((file, i) => move(file, saved(i)));
    action((i, target) => move(saved(i), target));
  } catch (err) {
    for (const restore of undo.reverse()) restore();
    fs.rmdirSync(stage);
    throw err;
  }
  fs.rmSync(stage, { recursive: true });
}

// A picture and its intro and loop travel together, even when their number changes.
function copyPicture(source, target, videos, finish) {
  const undo = [];
  function copy(from, to) {
    fs.copyFileSync(from, to, fs.constants.COPYFILE_EXCL);
    undo.push(() => fs.unlinkSync(to));
  }
  try {
    for (const { kind, ext, file } of videos.values()) {
      const dir = path.join(path.dirname(target), kind);
      if (fs.mkdirSync(dir, { recursive: true })) undo.push(() => fs.rmdirSync(dir));
      if (!isContainedDir(path.dirname(target), kind)) throw new Error(`Invalid ${kind} folder`);
      copy(file, path.join(dir, stem(target) + ext));
    }
    copy(source, target);
    return finish();
  } catch (err) {
    for (const restore of undo.reverse()) restore();
    throw err;
  }
}

// Pick a candidate, put a wallpaper back among them, or show one first.
function changeWallpaper(slug, mode, action, name) {
  const picked = listWallpapers(slug, mode).map(i => i.name);
  const from = action === 'pick' ? listImages(wallpaperDir(slug, false)).map(i => i.name) : picked;
  if (!from.includes(name)) throw new Error(`No wallpaper ${name}`);
  if (action === 'pick') {
    // With a light and a dark mode, it is picked for the one shown.
    const folder = Object.keys(readTheme(slug).modes).length > 1 ? mode : '';
    const used = new Set(picked.map(item => path.basename(item)));
    let i = picked.length + 1;
    while (used.has(`${i}-${baseName(name)}`)) i++;
    const added = path.join(folder, `${i}-${baseName(name)}`);
    const file = path.join(wallpaperDir(slug, true), added);
    if (fs.existsSync(wallpaperDir(slug, true)) && !isContainedDir(path.join(THEMES_DIR, slug), 'backgrounds')) throw new Error('backgrounds/ is a link to another folder');
    fs.mkdirSync(path.dirname(file), { recursive: true });
    if (!isContainedDir(wallpaperDir(slug, true), path.relative(wallpaperDir(slug, true), path.dirname(file)))) throw new Error(`backgrounds/${mode} is a link to another folder`);
    const source = path.join(wallpaperDir(slug, false), name);
    return copyPicture(source, file, companions(source), () => {
      const renamed = orderWallpapers(slug, [...picked, added]);
      return path.join(folder, renamed.get(path.basename(added)));
    });
  } else if (action === 'drop') {
    const root = wallpaperDir(slug, true);
    const file = path.join(root, name);
    const cache = wallpaperDir(slug, false);
    fs.mkdirSync(cache, { recursive: true });
    if (!isContainedDir(CANDIDATES_DIR, slug)) throw new Error('Invalid candidate folder');
    const candidates = listImages(cache);
    const image = { name, size: fs.statSync(file).size };
    // Hide the removed files until the newly exposed shared picture is renumbered.
    const dir = path.dirname(file);
    const videos = companions(file, root);
    const others = ['', 'light', 'dark'].map(sub => path.join(root, sub)).filter(folder =>
      listImages(folder).some(item => path.join(folder, item.name) !== file && stem(item.name) === stem(file)));
    const removed = [file];
    for (const video of videos.values()) {
      if (video.dir === root ? !others.length : !others.includes(dir)) removed.push(video.file);
    }
    const remove = () => stageFiles(dir, removed, () => {
      orderWallpapers(slug, listWallpapers(slug, mode).map(i => i.name));
    });
    if (candidates.some(candidate => samePicture(slug, candidate, image))) return remove();
    const used = new Set(candidates.map(item => stem(item.name)));
    const base = baseName(name);
    let next = base;
    for (let i = 2; used.has(stem(next)) || companions(path.join(cache, next)).size; i++) next = `${stem(base)}-${i}${path.extname(base)}`;
    copyPicture(file, path.join(cache, next), videos, remove);
  } else {
    orderWallpapers(slug, [name, ...picked.filter(other => other !== name)]);
  }
}

// What omarchy agent look theme, which the agent answers to as well, finds wrong.
function checkTheme(slug, mode) {
  return new Promise(resolve => {
    const out = path.join(CACHE_DIR, `look-${process.pid}.png`);
    execFile(path.join(OMARCHY_BIN, 'omarchy-agent-look-theme'), [path.join(THEMES_DIR, slug), ...(path.basename(mainFile(slug)) === 'theme.toml' ? ['--mode', mode] : []), '--out', out], { timeout: 60000 }, (err, stdout) => {
      fs.rmSync(out, { force: true });
      const problems = [...String(stdout).matchAll(/^  - (.+)$/gm)].map(m => m[1]);
      resolve(err && !problems.length ? ['the theme could not be drawn; a wallpaper may be damaged'] : problems);
    });
  });
}

const findWallpaper = (slug, name, picked) => (picked
  ? Object.keys(readTheme(slug).modes).flatMap(mode => listWallpapers(slug, mode))
  : listImages(wallpaperDir(slug, false))).find(i => i.name === name);

// Draw and sample the same strip of the 1280 by 720 preview.
function previewBar(settings, palette) {
  const { bar = {}, shell = {} } = settings;
  const position = ['left', 'right', 'bottom'].includes(bar.position) ? bar.position : 'top';
  const vertical = position === 'left' || position === 'right';
  const style = shell.bar || {};
  const positive = (n, fallback) => Number.isFinite(n) && n > 0 ? n : fallback;
  const scale = style.scale_with_font === false ? 1 : positive(shell.font?.base_size, 12) / 12;
  const size = vertical ? positive(style.size_vertical, 28) : positive(style.size_horizontal, 26);
  const color = typeof style.text === 'string' ? palette[style.text] ?? style.text : '';
  const hex = String(color).match(/^(?:#|rgba?\()([0-9a-f]{6}(?:[0-9a-f]{2})?)\)?$/i)?.[1];
  return { position, size: Math.min(vertical ? 1280 : 720, Math.max(1, Math.round(size * scale))), text: hex ? '#' + hex : palette.foreground };
}

// The shell's own choice of bar text over a wallpaper: a color, or "mist" for
// the theme's text on a faint background.
function barText(slug, mode, name, picked) {
  if (!findWallpaper(slug, name, picked)) throw new Error(`No wallpaper ${name}`);
  const { palette, settings } = readTheme(slug).modes[mode];
  const { position, size, text } = previewBar(settings, palette);
  return new Promise(resolve => {
    execFile(path.join(OMARCHY_BIN, 'omarchy-bar-text-color'), [position, String(size), text?.slice(0, 7), palette.background,
      '--background', path.join(wallpaperDir(slug, picked), name), '--screen', '1280x720', '--spans', '0-0.12,0.42-0.58,0.88-1'],
    { timeout: 10000 }, (_err, stdout) => resolve(String(stdout).trim()));
  });
}

// Read only a few icons. As in omarchy-theme-set-icons, a theme's own
// drawings take precedence over the set it names. Prefer familiar apps.
function sampleIcons(dir, name) {
  const sources = [isContainedDir(dir, 'icons')];
  const set = typeof name === 'string' && name.trim().toLowerCase().replaceAll(' ', '-');
  if (set && THEME_RE.test(set)) {
    for (const root of [path.join(HOME, '.config/omarchy/icons'), path.join(OMARCHY_PATH, 'icons')]) {
      sources.push(isContainedDir(root, set));
    }
  }

  const files = new Map();
  const preferred = ['folio', 'omarchy-terminal', 'omarchy-browser', 'omarchy-agent', 'omacalc', 'omawrite'];
  for (const folder of sources) {
    if (!folder) continue;
    let names;
    try { names = visible(folder).sort(); } catch { continue; }
    const available = new Map();
    for (const file of names) {
      const id = file.match(/^([\w-][\w .+-]*)\.svg(?:\.tpl)?$/)?.[1];
      if (id) available.set(id, file);
    }
    for (const id of [...preferred, ...available.keys()]) {
      if (files.size === 6) break;
      if (!available.has(id) || files.has(id)) continue;
      const file = available.get(id);
      let fd;
      try {
        const input = path.join(folder, file);
        fd = fs.openSync(input, fs.constants.O_RDONLY | fs.constants.O_NOFOLLOW | fs.constants.O_NONBLOCK);
        const st = fs.fstatSync(fd);
        if (!st.isFile() || !st.size || st.size > 1024 * 1024 || fs.readlinkSync(`/proc/self/fd/${fd}`) !== input) continue;
        const data = Buffer.alloc(st.size);
        if (fs.readSync(fd, data) === st.size) files.set(id, { data, template: file.endsWith('.tpl') });
      } catch {
        // A drawing being replaced can wait for the next refresh.
      } finally {
        if (fd !== undefined) fs.closeSync(fd);
      }
    }
  }
  return files;
}

// Render a template with the same palette as the icon switcher. Only checked
// bytes go into the scratch directory, never paths supplied by the theme.
async function drawIcons(icons, mode, view) {
  const colors = [`mode = "${mode}"`];
  // The unpacker adds the resolved [icons] roles to the palette.
  const colorsForIcons = { ...view.settings.colors };
  for (const [key, value] of Object.entries(view.palette)) {
    if (key.startsWith('icon_')) colorsForIcons[key] = value;
  }
  for (const [key, value] of Object.entries(colorsForIcons)) {
    if (key === 'mode' || !/^[a-z][a-z0-9_-]{0,63}$/i.test(key) || typeof value !== 'string') continue;
    if (/^(?:#[\da-f]{6}(?:[\da-f]{2})?|rgb\([\da-f]{6}\)|rgba\([\da-f]{8}\))$/i.test(value)) {
      colors.push(`${key} = "#${value.match(/[\da-f]{6}/i)[0]}"`);
    }
  }
  const templates = [...icons.values()].filter(icon => icon.template);
  if (templates.length) {
    const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'omarchy-icons-'));
    try {
      fs.writeFileSync(path.join(dir, 'colors.toml'), colors.join('\n'));
      templates.forEach(({ data }, i) => fs.writeFileSync(path.join(dir, `${i}.svg.tpl`), data));
      await new Promise(resolve => execFile(path.join(OMARCHY_BIN, 'omarchy-theme-set-templates'),
        ['--icons', dir, dir, dir], { timeout: 2500 }, resolve));
      templates.forEach((icon, i) => {
        try { icon.data = fs.readFileSync(path.join(dir, `${i}.svg`)); } catch { icon.data = null; }
      });
    } finally {
      fs.rmSync(dir, { recursive: true, force: true });
    }
  }

  // SVGs can contain a document of their own. Give Studio only the pixels.
  return Promise.all([...icons].map(async ([name, { data }]) => {
    const image = data && await new Promise(resolve => {
      const draw = execFile('rsvg-convert', ['-a', '-w', '128', '-h', '128'], { encoding: 'base64', timeout: 1500 },
        (err, png) => resolve(err ? null : png));
      draw.stdin.on('error', () => {}).end(data);
    });
    return { name, image };
  }));
}

async function previewIcons(slug, mode) {
  const dir = isContainedDir(THEMES_DIR, slug);
  const view = readTheme(slug).modes[mode];
  if (!dir || !['light', 'dark'].includes(mode) || !view) throw new Error('Unknown theme or mode');
  const apps = sampleIcons(dir, view.settings.icons?.name);
  const folder = isContainedDir(dir, 'cursors');
  const name = folder ? '' : view.settings.cursors?.name;
  const colors = ['foreground', 'background', 'accent'].map(key => view.palette[key]);
  let cursors;
  if ((folder || name) && typeof name === 'string' && name.length <= 100 && !name.includes('\0') && colors.every(c => COLOR_RE.test(c))) {
    cursors = new Promise(resolve => execFile(path.join(OMARCHY_BIN, 'omarchy-cursors'), ['studio-preview', folder || '', name, ...colors],
      { encoding: 'base64', timeout: 3000 }, (err, png) => resolve(err ? null : png)));
  }
  return { apps: await drawIcons(apps, mode, view), cursors: await cursors };
}

async function applyTheme(slug, mode) {
  // omarchy theme set succeeds without the shell, leaving the old bar and wallpaper up.
  await new Promise((resolve, reject) => {
    execFile(path.join(OMARCHY_BIN, 'omarchy-shell'), ['shell', 'ping'], { timeout: 5000 },
      err => (err ? reject(new Error('Not applied: the Omarchy shell did not answer')) : resolve()));
  });
  const chosen = readFilePrefix(MODE_FILE, 16);
  if (Object.keys(readTheme(slug).modes).length > 1) fs.writeFileSync(MODE_FILE, `${mode}\n`);
  await new Promise((resolve, reject) => {
    // Its background jobs outlive it, so wait for its exit and not its output.
    const proc = spawn(path.join(OMARCHY_BIN, 'omarchy-theme-set'), [slug], { stdio: 'ignore' });
    proc.on('error', reject);
    proc.on('exit', code => (code === 0 ? resolve() : reject(new Error(`omarchy theme set failed (exit ${code})`))));
  }).catch(err => {
    if (chosen === null) fs.rmSync(MODE_FILE, { force: true });
    else fs.writeFileSync(MODE_FILE, chosen);
    throw err;
  });
  // It moves on to the next wallpaper, or back to the last one shown; the page promises the first.
  const first = path.join(CURRENT_DIR, 'theme', 'backgrounds', path.basename(listWallpapers(slug, mode)[0]?.name || ''));
  if (fs.existsSync(first) && fs.realpathSync(path.join(CURRENT_DIR, 'background')) !== fs.realpathSync(first)) {
    await new Promise(resolve => execFile(path.join(OMARCHY_BIN, 'omarchy-theme-bg-set'), [first], { timeout: 10000 }, resolve));
  }
}

// ---- Screensaver preview ---------------------------------------------------
// Only the fixed filenames below. Check the open file too, in case the folder
// was replaced while the agent edited the theme.
function openSaverFile(dir, name) {
  const file = path.join(dir, name);
  let fd;
  try {
    fd = fs.openSync(file, fs.constants.O_RDONLY | fs.constants.O_NOFOLLOW | fs.constants.O_NONBLOCK);
    const stat = fs.fstatSync(fd);
    if (stat.isFile() && stat.size && fs.readlinkSync(`/proc/self/fd/${fd}`) === file) return { fd, size: stat.size };
  } catch {}
  if (fd !== undefined) fs.closeSync(fd);
}

function saverFile(dir, name, limit = 65536) {
  const file = openSaverFile(dir, name);
  if (!file) return;
  try {
    if (file.size > limit) return;
    const data = Buffer.alloc(file.size);
    if (fs.readSync(file.fd, data) === file.size) return data;
  } catch {
    return;
  } finally {
    fs.closeSync(file.fd);
  }
}

// A shader from an arbitrary theme could hang the GPU. Draw only an exact
// copy of one shipped with Omarchy. Never load QML from a theme.
let shippedShaders;
function saverShader(dir) {
  const source = saverFile(dir, 'screensaver.frag');
  if (!source) return;
  if (!shippedShaders) {
    const stock = fs.realpathSync(path.join(OMARCHY_PATH, 'themes'));
    shippedShaders = fs.readdirSync(stock).map(name => saverFile(path.join(stock, name, 'screensaver'), 'screensaver.frag')).filter(Boolean);
  }
  const shader = shippedShaders.find(file => file.equals(source));
  if (!shader) return;
  const settings = saverFile(dir, 'screensaver.toml')?.toString() || '';
  const options = {};
  for (const [, key, value] of settings.matchAll(/^ *(fps|rows|smooth|feedback) *= *(\d{1,4}|true|false) *(?:#.*)?$/gm)) {
    options[key] = /^\d/.test(value) ? Number(value) : value === 'true';
  }
  const images = {};
  for (let i = 1; i <= 4; i++) {
    if (!shader.includes('sampler2D image' + i)) continue;
    for (const ext of ['.png', '.jpg', '.webp']) {
      const image = saverFile(dir, 'image' + i + ext, 1024 * 1024);
      if (image) images[i] = `data:${IMAGE_TYPES[ext]};base64,${image.toString('base64')}`;
    }
    if (!images[i]) return { missingImage: i };
  }
  return { source: shader.toString(), options, images };
}

function sendSaver(req, res, url) {
  const error = verifyShellSecurity(req, { requireToken: false });
  if (error) return sendJson(res, 403, { error });
  if (url.pathname === '/theme-shader.js') {
    res.writeHead(200, { 'Content-Type': 'text/javascript', 'X-Content-Type-Options': 'nosniff' });
    return res.end(fs.readFileSync(path.join(import.meta.dirname, 'theme-shader.js')));
  }
  const slug = url.searchParams.get('theme');
  const root = isKnownItem(slug) && isContainedDir(THEMES_DIR, slug);
  const saver = root && themeSaver(root);
  const missing = () => sendJson(res, 404, { error: 'No such screensaver' });
  if (!saver || url.searchParams.get('v') !== String(saver.v)) return missing();
  const dir = path.join(root, 'screensaver');
  if (saver.kind === 'frag') {
    try {
      return sendJson(res, 200, saverShader(dir) || { unsupported: true });
    } catch {
      return missing();
    }
  }

  const file = openSaverFile(dir, 'screensaver.' + saver.kind);
  if (!file) return missing();
  const { size, fd } = file;
  const headers = { 'Content-Type': 'video/' + saver.kind, 'Accept-Ranges': 'bytes', 'Cache-Control': 'private, no-store', 'X-Content-Type-Options': 'nosniff' };
  let start = 0, end = size - 1;
  const range = /^bytes=(\d*)-(\d*)$/.exec(req.headers.range);
  if (range && (range[1] || range[2])) {
    start = range[1] ? Number(range[1]) : Math.max(0, size - Number(range[2]));
    if (range[1] && range[2]) end = Math.min(end, Number(range[2]));
    if (start > end) {
      fs.closeSync(fd);
      res.writeHead(416, { 'Content-Range': 'bytes */' + size });
      return res.end();
    }
    headers['Content-Range'] = `bytes ${start}-${end}/${size}`;
  }
  const stream = fs.createReadStream(null, { fd, start, end });
  res.on('close', () => stream.destroy());
  stream.on('error', () => res.destroy());
  res.writeHead(headers['Content-Range'] ? 206 : 200, { ...headers, 'Content-Length': end - start + 1 });
  stream.pipe(res);
}

// ---- Routes ----------------------------------------------------------------
// Use the first frame for thumbnails and for a video before playback.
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

// Send only rendered pixels. Reading from stdin gives the SVG no file base URL.
function renderSvg(data, size) {
  return new Promise(resolve => {
    const draw = execFile('rsvg-convert', ['-a', '-w', String(size), '-h', String(size)], { encoding: 'buffer', timeout: 1000, maxBuffer: 5 * 1024 * 1024 },
      (err, png) => resolve(err ? null : png));
    draw.stdin.on('error', () => {}).end(data);
  });
}

async function sendWindowAsset(req, res, url) {
  const err = verifyShellSecurity(req, { requireToken: false });
  if (err) return sendJson(res, 403, { error: err });
  const missing = () => sendJson(res, 404, { error: 'No such window asset' });
  const { theme, mode, part, v } = Object.fromEntries(url.searchParams);
  const dir = isKnownItem(theme) && isContainedDir(THEMES_DIR, theme);
  const view = dir && ['dark', 'light'].includes(mode) && readTheme(theme).modes[mode];
  const asset = view && windowFiles(dir, view.settings).get(part);
  if (!asset) return missing();
  const { file, index } = asset;
  const size = svgSize(file, part, view.settings.shell);
  const font = { '.ttf': 'font/ttf', '.otf': 'font/otf', '.ttc': 'font/collection' }[path.extname(file).toLowerCase()];
  let fd, data;
  try {
    fd = fs.openSync(file, fs.constants.O_RDONLY | fs.constants.O_NOFOLLOW | fs.constants.O_NONBLOCK);
    const stat = fs.fstatSync(fd);
    if (!stat.isFile() || !stat.size || stat.size > (font ? 16 : 1) * 1024 * 1024 ||
        revision(stat, index ?? size) !== v || fs.readlinkSync(`/proc/self/fd/${fd}`) !== file) return missing();
    data = Buffer.alloc(stat.size);
    if (fs.readSync(fd, data) !== stat.size) return missing();
  } catch {
    return missing();
  } finally {
    if (fd !== undefined) fs.closeSync(fd);
  }
  if (font === 'font/collection' && index) {
    // Chromium uses the first face. Swap offsets only in this response.
    const offset = 12 + index * 4;
    if (offset + 4 > data.length || data.toString('ascii', 0, 4) !== 'ttcf' || index >= data.readUInt32BE(8)) return missing();
    const first = data.readUInt32BE(12);
    data.writeUInt32BE(data.readUInt32BE(offset), 12);
    data.writeUInt32BE(first, offset);
  } else if (size) {
    data = await renderSvg(data, size);
    if (!data) return missing();
  } else if (!font && (data.length < 24 || data.readUInt32BE() !== 0x89504e47 || data.readUInt32BE(4) !== 0x0d0a1a0a ||
      data.readUInt32BE(12) !== 0x49484452 || [16, 20].some(i => !data.readUInt32BE(i) || data.readUInt32BE(i) > 1024))) return missing();
  res.writeHead(200, { 'Content-Type': font || 'image/png', 'Cache-Control': 'private, max-age=3600', 'X-Content-Type-Options': 'nosniff' });
  res.end(data);
}

async function sendSplash(req, res, url) {
  const err = verifyShellSecurity(req, { requireToken: false });
  if (err) return sendJson(res, 403, { error: err });
  const slug = url.searchParams.get('theme');
  const dir = isKnownItem(slug) && isContainedDir(THEMES_DIR, slug);
  const pictures = dir && splashPictures(dir);
  const frame = pictures && [...pictures.unlock, ...pictures.shutdown].find(({ name }) => name === url.searchParams.get('name'));
  const missing = () => sendJson(res, 404, { error: 'No such splash picture' });
  if (!frame || String(frame.v) !== url.searchParams.get('v')) return missing();

  let fd;
  try {
    fd = fs.openSync(path.join(dir, 'splash', frame.name), fs.constants.O_RDONLY | fs.constants.O_NOFOLLOW | fs.constants.O_NONBLOCK);
    if (fs.readlinkSync(`/proc/self/fd/${fd}`) !== path.join(fs.realpathSync(THEMES_DIR), slug, 'splash', frame.name)) return missing();
    const st = fs.fstatSync(fd);
    if (!st.isFile() || st.size > 8 * 1024 * 1024 || st.ctimeMs !== frame.v) return missing();
    let data = Buffer.alloc(st.size);
    if (fs.readSync(fd, data) !== data.length || data.length < 24 || data.readUInt32BE() !== 0x89504e47 ||
        data.readUInt32BE(12) !== 0x49484452 || data.readUInt32BE(16) * data.readUInt32BE(20) > 8 * 1024 * 1024) return missing();
    // Omarchy reads one still per file. Do not let an animated PNG play
    // independently of the sequence or the reduced-motion preference.
    if (data.includes('acTL')) {
      data = await new Promise(resolve => {
        const child = execFile('magick', ['png:-[0]', '-strip', 'png:-'], { encoding: 'buffer', timeout: 1500, maxBuffer: 8 * 1024 * 1024 },
          (err, png) => resolve(err ? null : png));
        child.stdin.on('error', () => {}).end(data);
      });
      if (!data) return missing();
    }
    res.writeHead(200, { 'Content-Type': 'image/png', 'Cache-Control': 'private, max-age=3600', 'X-Content-Type-Options': 'nosniff' });
    res.end(data);
  } catch {
    missing();
  } finally {
    if (fd !== undefined) fs.closeSync(fd);
  }
}

async function sendWallpaper(req, res, url) {
  const err = verifyShellSecurity(req, { requireToken: false });
  if (err) return sendJson(res, 403, { error: err });
  const slug = url.searchParams.get('theme') || '';
  const picked = url.searchParams.has('picked');
  const name = url.searchParams.get('name');
  if (!THEME_RE.test(slug) || !isContainedDir(THEMES_DIR, slug)) return sendJson(res, 404, { error: 'No such wallpaper' });
  const dir = wallpaperDir(slug, picked);
  if (url.searchParams.has('clip')) {
    // Resolve the clip from a listed wallpaper. Never accept a media path.
    const mode = url.searchParams.get('mode');
    const kind = url.searchParams.get('clip');
    if (!['intro', 'loop', 'video'].includes(kind) || !Object.hasOwn(readTheme(slug).modes, mode)) return sendJson(res, 404, { error: 'No such clip' });
    const images = picked ? listWallpapers(slug, mode) : listImages(dir);
    const image = images.find(item => item.name === name);
    const clip = image && withMotion([image], dir, picked ? mode : null)[0].motion?.[kind];
    if (!clip) return sendJson(res, 404, { error: 'No such clip' });
    return sendClip(req, res, dir, clip);
  }
  const image = findWallpaper(slug, name, picked);
  if (!image) return sendJson(res, 404, { error: 'No such wallpaper' });
  const file = path.join(dir, image.name);
  const size = url.searchParams.has('thumb') ? '320x180' : videoType(file) && '1920x1080';
  const shown = size ? await still(file, image.v, size) : file;
  if (!shown) return sendJson(res, 404, { error: 'No such wallpaper' });
  res.writeHead(200, {
    'Content-Type': IMAGE_TYPES[path.extname(shown).toLowerCase()],
    'Cache-Control': 'private, max-age=3600',
    'X-Content-Type-Options': 'nosniff',
  });
  fs.createReadStream(shown).on('error', () => res.destroy()).pipe(res);
}

async function sendLockAsset(req, res, url) {
  const err = verifyShellSecurity(req, { requireToken: false });
  if (err) return sendJson(res, 403, { error: err });
  if (url.pathname === '/logo.svg') {
    res.writeHead(200, { 'Content-Type': 'image/svg+xml' });
    return fs.createReadStream(path.join(OMARCHY_PATH, 'logo.svg')).on('error', () => res.destroy()).pipe(res);
  }
  const missing = () => sendJson(res, 404, { error: 'No such lock screen asset' });
  const { theme, mode, part, v } = Object.fromEntries(url.searchParams);
  const dir = isKnownItem(theme) && isContainedDir(THEMES_DIR, theme);
  const view = dir && ['dark', 'light'].includes(mode) && readTheme(theme).modes[mode];
  const name = view && lockFiles(view.settings).get(part);
  if (!name) return missing();
  const size = svgSize(name, part === 'frame' ? 'lock' : part, view.settings.shell);
  const file = path.join(dir, name);
  const font = FONT_TYPES[path.extname(name).toLowerCase()];
  let fd, data;
  try {
    fd = fs.openSync(file, fs.constants.O_RDONLY | fs.constants.O_NOFOLLOW | fs.constants.O_NONBLOCK);
    const stat = fs.fstatSync(fd);
    if (!stat.isFile() || revision(stat, size) !== v || fs.readlinkSync(`/proc/self/fd/${fd}`) !== file) return missing();
    if (!stat.size || stat.size > (font ? 16 : part === 'mark' ? 4 : 1) * 1024 * 1024) return missing();
    data = Buffer.alloc(stat.size);
    if (fs.readSync(fd, data) !== stat.size) return missing();
  } catch {
    return missing();
  } finally {
    if (fd !== undefined) fs.closeSync(fd);
  }
  if (size) {
    data = await renderSvg(data, size);
    if (!data) return missing();
  } else if (!font) {
    const limit = part === 'mark' ? 4096 : 1024;
    if (data.length < 24 || data.readUInt32BE() !== 0x89504e47 || data.readUInt32BE(12) !== 0x49484452 ||
        data.readUInt32BE(16) > limit || data.readUInt32BE(20) > limit) return missing();
  }
  res.writeHead(200, { 'Content-Type': font || 'image/png', 'Cache-Control': 'private, max-age=3600', 'X-Content-Type-Options': 'nosniff' });
  res.end(data);
}

async function themeRoute(req, res, url) {
  if (req.method === 'GET' && ['/lock-asset', '/logo.svg'].includes(url.pathname)) return sendLockAsset(req, res, url);
  if (req.method === 'GET' && url.pathname === '/widget-font') return sendWidgetFont(req, res, url);
  if (req.method === 'GET' && url.pathname === '/wallpaper') return sendWallpaper(req, res, url);
  if (req.method === 'GET' && ['/theme-saver', '/theme-shader.js'].includes(url.pathname)) return sendSaver(req, res, url);
  if (req.method === 'GET' && url.pathname === '/window-asset') return sendWindowAsset(req, res, url);
  const action = url.pathname.match(/^\/api\/theme\/(check|bar|icons|set|wallpaper|apply)$/)?.[1];
  if (req.method === 'GET' && url.pathname === '/splash-preview') return sendSplash(req, res, url);
  if (req.method === 'GET' && url.pathname === '/api/animations') {
    const enabled = await new Promise(resolve => execFile(path.join(OMARCHY_BIN, 'omarchy-hyprland-animations-off'), { timeout: 1000 },
      err => resolve(err?.code === 1)));
    return sendJson(res, 200, { enabled });
  }
  if (req.method !== 'POST' || !action) return;

  const body = await readJsonBody(req).catch(() => ({}));
  const slug = body.theme;
  if (!listThemes().some(theme => theme.name === slug)) return sendJson(res, 404, { error: 'No such theme' });
  const mode = inMode(slug, body.mode);
  try {
    if (action === 'check') return sendJson(res, 200, { problems: await checkTheme(slug, mode) });
    if (action === 'icons') return sendJson(res, 200, await previewIcons(slug, mode));
    if (action === 'bar') return sendJson(res, 200, { text: await barText(slug, mode, body.name, Boolean(body.picked)) });
    if (activeTurns.has(slug)) throw new Error('The agent is still working on this theme');
    let name;
    if (action === 'apply') {
      await applyTheme(slug, mode);
    } else if (action === 'set') {
      const [section, ...keys] = String(body.key).split('.');
      if (!keys.length || ![section, ...keys].every(key => KEY_RE.test(key))) throw new Error('Invalid setting');
      if (section === 'colors' ? !COLOR_RE.test(body.value) : !['number', 'boolean'].includes(typeof body.value) && !/^[a-z]+$/.test(body.value)) throw new Error('Invalid value');
      setValue(slug, mode, body.key, body.value);
    } else {
      if (!['pick', 'drop', 'first'].includes(body.action)) throw new Error('Invalid action');
      name = snapshot(slug, () => changeWallpaper(slug, mode, body.action, body.name));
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
    isNew ? `- Write colors.toml first, or theme.toml for a full theme, in one go with its final values, so there is something to look at while you find wallpapers.` : '',
    `- Asked for a full theme, or for more than colors and wallpapers, follow "A Full Theme" in the skill. A wallpaper for one mode goes in backgrounds/light/ or backgrounds/dark/.`,
    `- Download wallpaper candidates to ${CANDIDATES_DIR}/${isNew ? '<slug>' : slug}/, not /tmp/candidates, under short descriptive names. Leave there the six to twelve that suit the theme, delete the rest, and copy your best two to four to backgrounds/. The person picks from the others by eye.`,
    `- Colors, wallpapers and settings can also be changed by hand here, so read the files again before each edit and keep what changed.`,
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

// The toggle can change both flags together, or create hypr on its first use.
let animationTimer;
const animationWatcher = fs.watch(TOGGLES_DIR, { recursive: true, persistent: false }, (_, name) => {
  if (!['hypr', 'hypr/no-animations.lua', 'animations-without-gpu'].includes(name)) return;
  clearTimeout(animationTimer);
  animationTimer = setTimeout(() => broadcast({ type: 'animations' }), 50);
});
animationWatcher.on('error', () => {});

await startStudio({
  kind: 'theme',
  name: 'Theme Studio',
  id: 'theme-studio',
  launcher: 'omarchy studio theme',
  page: path.join(OMARCHY_PATH, 'default', 'studio', 'theme-studio.html'),
  root: THEMES_DIR,
  mainFiles: MAIN_FILES,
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
