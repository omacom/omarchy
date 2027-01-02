#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/theme-core.sh"

require_command node
require_command magick
require_command rsvg-convert

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mkdir -p "$test_tmp/bin" "$test_tmp/run"
themes="$test_tmp/home/.config/omarchy/themes"
candidates="$test_tmp/home/.cache/omarchy/theme-studio/candidates/tea-house"
mkdir -p "$themes/tea-house/backgrounds" "$themes/tea-house/.git" "$candidates"
cp "$ROOT/themes/tokyo-night/colors.toml" "$themes/tea-house/colors.toml"
printf 'lantern' >"$themes/tea-house/backgrounds/1-lantern.jpg"
printf 'garden' >"$themes/tea-house/backgrounds/2-garden.jpg"
printf 'temple' >"$candidates/temple.jpg"
printf 'kept' >"$themes/tea-house/.git/HEAD"
mkdir "$themes/tea-house/backgrounds/intros"
printf 'opening' >"$themes/tea-house/backgrounds/intros/2-garden.mp4"

# A stand-in agent: makes a theme and works on until it is stopped, or changes
# the one it runs in and finishes once told to.
cat >"$test_tmp/bin/claude" <<'AGENT'
#!/bin/bash
printf '%s\n' "$*" >>"$HOME/agent.log"
echo '{"type":"system","session_id":"s1"}'
if [[ $* == *"Create a new Omarchy theme"* ]]; then
  mkdir "$HOME/.config/omarchy/themes/made"
  printf 'mode = "dark"\naccent = "#112233"\n' >"$HOME/.config/omarchy/themes/made/colors.toml"
  sleep 60
else
  sed -i 's/^accent = .*/accent = "#445566"/' colors.toml
  until [[ -e $HOME/finish ]]; do sleep 0.05; done
fi
echo '{"type":"result","result":"Done"}'
AGENT
chmod +x "$test_tmp/bin/claude"

# An Omarchy whose theme set only stages the theme, leaving this desktop alone,
# and whose shell answers once told to.
mkdir -p "$test_tmp/omarchy/bin"
ln -s "$ROOT/default" "$ROOT/themes" "$ROOT/icons" "$test_tmp/omarchy/"
ln -s "$ROOT"/bin/* "$test_tmp/omarchy/bin/"
rm "$test_tmp/omarchy/bin/omarchy-theme-set" "$test_tmp/omarchy/bin/omarchy-shell" "$test_tmp/omarchy/bin/omarchy-theme-bg-set"
printf '#!/bin/bash\n[[ -e $HOME/shell-runs ]]\n' >"$test_tmp/omarchy/bin/omarchy-shell"
cat >"$test_tmp/omarchy/bin/omarchy-theme-set" <<'SET'
#!/bin/bash
current="$HOME/.local/state/omarchy/current"
rm -rf "$current/theme"
mkdir -p "$current/next-theme"
cp -r "$HOME/.config/omarchy/themes/$1/"* "$current/next-theme/"
if [[ -f $current/next-theme/theme.toml ]]; then
  omarchy-theme-unpack || exit 1
fi
mv "$current/next-theme" "$current/theme"
printf '%s\n' "$1" >"$current/theme.name"
# As the real one does for the theme already on: on to the next wallpaper.
ln -sfn "$(ls "$current/theme/backgrounds/"*.* | tail -1)" "$current/background"
SET
printf '#!/bin/bash\nln -sfn "$1" "$HOME/.local/state/omarchy/current/background"\n' >"$test_tmp/omarchy/bin/omarchy-theme-bg-set"
chmod +x "$test_tmp"/omarchy/bin/omarchy-{theme-set,theme-bg-set,shell}

# Only the user's own themes are offered, changes by hand and by the agent land
# in the theme's files and undo, and nothing is applied along the way.
HOME="$test_tmp/home" XDG_CONFIG_HOME="" XDG_CACHE_HOME="" XDG_STATE_HOME="$test_tmp/home/.local/state" \
  XDG_RUNTIME_DIR="$test_tmp/run" OMARCHY_PATH="$test_tmp/omarchy" PATH="$test_tmp/bin:$PATH" \
  node --input-type=module - "$ROOT" "$themes" "$candidates" <<'NODE'
import fs from 'node:fs';
import path from 'node:path';
import assert from 'node:assert/strict';
import { spawn, execFileSync } from 'node:child_process';
import vm from 'node:vm';

const [, , root, themes, candidates] = process.argv;
const theme = path.join(themes, 'tea-house');
// Creating hypr also signals an animation change, so do it before Studio starts watching.
const off = path.join(process.env.HOME, '.local/state/omarchy/toggles/hypr/no-animations.lua');
fs.mkdirSync(path.dirname(off), { recursive: true });
const server = spawn(process.execPath, [path.join(root, 'default/studio/theme-server.mjs'), '--ready-file', '/dev/stdout', '--no-idle-exit'], {
  stdio: ['ignore', 'pipe', 'inherit'],
});
const ready = await new Promise((resolve, reject) => {
  let out = '';
  server.stdout.on('data', chunk => { out += chunk; if (out.includes('\n')) resolve(JSON.parse(out)); });
  server.on('exit', code => reject(new Error(`Server exited early: ${code}`)));
});
const headers = { Origin: ready.shellOrigin };

async function request(method, url, body) {
  const res = await fetch(ready.shellOrigin + url, { method, headers, body: body && JSON.stringify(body) });
  const text = await res.text();
  return { status: res.status, cookie: res.headers.get('set-cookie'), text, json: () => JSON.parse(text) };
}
const change = (action, body) => request('POST', `/api/theme/${action}`, { theme: 'tea-house', ...body });
const state = async () => (await request('GET', '/api/state')).json().themes;
const colors = () => fs.readFileSync(path.join(theme, 'colors.toml'), 'utf8');
const wallpapers = () => fs.readdirSync(path.join(theme, 'backgrounds')).filter(name => name !== 'intros').join(' ');
const intros = () => fs.readdirSync(path.join(theme, 'backgrounds/intros')).join(' ');
async function until(check) {
  for (let i = 0; i < 100; i++) {
    if (await check()) return;
    await new Promise(resolve => setTimeout(resolve, 50));
  }
  assert.fail(`Timed out: ${check}`);
}

try {
  assert.equal((await change('set', { key: 'colors.accent', value: '#000000' })).status, 403, 'changes need the page session');
  assert.equal((await request('GET', '/wallpaper?theme=tea-house&name=1-lantern.jpg&picked=1')).status, 403);
  assert.equal((await request('GET', '/theme-saver?theme=tea-house')).status, 403);

  assert.equal((await request('GET', '/widget-font')).status, 403);
  assert.equal((await request('GET', '/splash-preview?theme=tea-house&name=unlock.png')).status, 403);
  const page = await request('GET', ready.bootUrl.slice(ready.shellOrigin.length));
  assert.equal(page.status, 200);
  assert.ok(!page.text.includes('/*STUDIO_'), 'the shared style and script are filled in');
  // Hold two image decodes and finish them in the opposite order.
  const style = { backgroundImage: 'url("old")' }, pending = [];
  const script = page.text.slice(page.text.indexOf('const wallpaperUrl ='), page.text.indexOf('function lockLayout('))
    + page.text.slice(page.text.indexOf('let loadingWallpaper;'), page.text.indexOf('function windowEffects('));
  const render = vm.runInNewContext(script + '\nrenderWallpapers', {
    activeItem: 'tea-house', shownWallpaper: null, previewWallpaper: '', URLSearchParams, $: () => ({ style }), esc: s => s,
    document: { querySelector: () => null }, paintBar() {}, renderPlayback() {}, renderLock() {},
    Image: class {
      getAttribute() { return this.src; }
      decode() { return new Promise(resolve => pending.push(resolve)); }
    },
  });
  render({ wallpapers: [{ name: 'lantern.jpg' }], candidates: [] });
  assert.equal(style.backgroundImage, 'url("old")', 'the previous wallpaper stays until the next one decodes');
  render({ wallpapers: [{ name: 'garden.jpg' }], candidates: [] });
  pending[1]();
  pending[0]();
  await new Promise(setImmediate);
  assert.match(style.backgroundImage, /garden\.jpg/, 'a late decode cannot replace a newer selection');

  headers.Cookie = page.cookie.split(';')[0];
  headers['X-Vibes-Token'] = page.text.match(/"token":"([0-9a-f]{64})"/)[1];

  const alternate = path.join(theme, 'backgrounds/intros/2-garden.webm');
  fs.writeFileSync(alternate, 'alternate');
  const [listed, ...others] = await state();
  assert.equal(others.length, 0, 'stock themes are not offered');
  assert.equal(listed.title, 'Tea House');
  assert.equal(listed.modes.dark.settings.colors.accent, '#7aa2f7');
  assert.deepEqual(listed.modes.dark.candidates.map(i => i.name), ['temple.jpg']);
  assert.equal(listed.applied, '');

  // A colors.toml theme can replace just [lock] without changing its palette.
  const lock = async () => (await state())[0].modes.dark.settings.shell?.lock;
  const shell = path.join(theme, 'shell.toml');
  const override = path.join(theme, 'shell.lock.toml');
  fs.writeFileSync(shell, '[lock]\nplaceholder = "accent"\n[menu]\nplaceholder = "red"\n');
  fs.writeFileSync(override, 'border-active = "#a9b1d6"\n');
  assert.deepEqual(await lock(), { border_active: '#a9b1d6' });
  fs.unlinkSync(override);
  assert.deepEqual(await lock(), { placeholder: 'accent' });
  fs.unlinkSync(shell);

  // A style follows the clock when the dock takes the middle. Supplying a
  // complete bar instead has to drop the sample widgets and their styles.
  const bar = page.text.slice(page.text.indexOf('function barLayout('), page.text.indexOf('let barHtml ='));
  const { barLayout, barTime, barContent } = vm.runInNewContext(bar + '\n({ barLayout, barTime, barContent })', { esc: String });
  const widgets = [{ id: 'omarchy.clock', format: 'ddd h:mm AP' }, { id: 'omarchy.screen-title' }];
  const styled = barLayout({ bar: { widgets }, dock: { position: 'bar' } });
  assert.equal(barTime(styled.right.at(-1).format), 'Sun 9:14 PM');
  assert.ok(!styled.right.some(item => item.id === 'omarchy.screen-title'));
  const custom = barLayout({ bar: { widgets, left: ['omarchy.clock'] } });
  assert.deepEqual([...custom.left, ...custom.center, ...custom.right], ['omarchy.clock']);

  // The flex gap needs separate items even when both widgets only show text.
  const adjacent = barContent({ bar: { left: [{ id: 'omarchy.screen-title', text: 'Demo' }, { id: 'omarchy.clock', format: 'HH:mm' }] } });
  assert.deepEqual([...adjacent.matchAll(/>([^<>]+)</g)].map(match => match[1]), ['Demo', '21:14']);

  assert.equal((await request('GET', '/wallpaper?theme=tea-house&name=1-lantern.jpg&picked=1')).text, 'lantern');
  assert.equal((await request('GET', '/wallpaper?theme=tea-house&name=../colors.toml&picked=1')).status, 404);
  assert.equal((await request('GET', '/wallpaper?theme=..&name=1-lantern.jpg&picked=1')).status, 404);

  // Only a selected wallpaper's matching clip is playable, including browser seeks.
  const clip = '/wallpaper?theme=tea-house&name=2-garden.jpg&picked=1&mode=dark&clip=intro';
  assert.equal(listed.modes.dark.wallpapers[0].motion, undefined);
  assert.equal(listed.modes.dark.wallpapers[1].motion.intro.name, 'intros/2-garden.mp4', 'the intro the desktop would play');
  const part = await fetch(ready.shellOrigin + clip, { headers: { ...headers, Range: 'bytes=1-3' } });
  assert.equal(part.status, 206);
  assert.equal(part.headers.get('content-range'), 'bytes 1-3/7');
  assert.equal(await part.text(), 'pen');
  assert.equal((await request('GET', clip.replace('2-garden', '1-lantern'))).status, 404);
  assert.equal((await request('GET', clip.replace('intro', 'loop'))).status, 404);
  assert.equal((await request('GET', clip.replace('dark', 'light'))).status, 404);
  fs.unlinkSync(alternate);

  const before = colors();
  assert.equal((await change('set', { key: 'colors.accent', value: '#abcdef' })).status, 200);
  assert.equal(colors(), before.replace('accent = "#7aa2f7"', 'accent = "#abcdef"'), 'only the one color changes');
  assert.equal((await change('set', { key: 'colors.accent', value: 'red"\nx = "' })).status, 400);
  assert.equal((await change('set', { key: 'colors.nope', value: '#abcdef' })).status, 400);

  await change('wallpaper', { action: 'pick', name: 'temple.jpg' });
  assert.equal(wallpapers(), '1-lantern.jpg 2-garden.jpg 3-temple.jpg');
  await change('wallpaper', { action: 'first', name: '3-temple.jpg' });
  assert.equal(wallpapers(), '1-temple.jpg 2-lantern.jpg 3-garden.jpg');
  assert.equal(intros(), '3-garden.mp4', 'an intro keeps the name of its wallpaper');
  fs.writeFileSync(path.join(theme, 'backgrounds/3-garden.png'), 'twin');
  assert.equal((await change('wallpaper', { action: 'first', name: '3-garden.png' })).status, 200, 'wallpapers can share an intro');
  assert.equal(wallpapers(), '1-garden.png 2-temple.jpg 3-lantern.jpg 4-garden.jpg');
  assert.equal(intros(), '1-garden.mp4');
  await request('POST', '/api/vibe/undo', { theme: 'tea-house' });
  fs.rmSync(path.join(theme, 'backgrounds/3-garden.png'));
  await change('wallpaper', { action: 'drop', name: '2-lantern.jpg' });
  assert.equal(wallpapers(), '1-temple.jpg 2-garden.jpg');
  assert.deepEqual((await state())[0].modes.dark.candidates.map(i => i.name), ['lantern.jpg'], 'a dropped wallpaper can be picked again');
  assert.equal((await change('wallpaper', { action: 'drop', name: '../colors.toml' })).status, 400);
  assert.equal(fs.readFileSync(path.join(candidates, 'temple.jpg'), 'utf8'), 'temple');
  fs.writeFileSync(path.join(candidates, 'temple.jpg'), 'other');
  await change('wallpaper', { action: 'drop', name: '1-temple.jpg' });
  assert.equal(fs.readFileSync(path.join(candidates, 'temple.jpg'), 'utf8'), 'other', 'a dropped wallpaper replaces no other');

  const undone = () => request('POST', '/api/vibe/undo', { theme: 'tea-house' });
  const undoCache = path.join(candidates, '../..', `undo-${server.pid}`);
  fs.renameSync(undoCache, `${undoCache}-gone`);
  const kept = [colors(), wallpapers()];
  assert.equal((await undone()).status, 404);
  assert.deepEqual([colors(), wallpapers()], kept, 'an undo that fails changes nothing');
  fs.renameSync(`${undoCache}-gone`, undoCache);
  for (let i = 0; i < 5; i++) assert.equal((await undone()).status, 200);
  assert.equal(wallpapers(), '1-lantern.jpg 2-garden.jpg', 'undo takes back added wallpapers too');
  assert.equal(intros(), '2-garden.mp4');
  assert.equal(colors(), before);
  assert.equal(fs.readFileSync(path.join(theme, '.git/HEAD'), 'utf8'), 'kept');

  // A movie wins, and only an unchanged copy of a shipped shader may reach WebGL.
  const saver = path.join(theme, 'screensaver');
  fs.cpSync(path.join(root, 'themes/omac-os-9/screensaver'), saver, { recursive: true });
  const saverUrl = async () => '/theme-saver?theme=tea-house&v=' + (await state())[0].saver.v;
  assert.ok((await request('GET', await saverUrl())).json().source);
  fs.unlinkSync(path.join(saver, 'image2.png'));
  fs.symlinkSync(path.join(saver, 'image1.png'), path.join(saver, 'image2.png'));
  assert.deepEqual((await request('GET', await saverUrl())).json(), { missingImage: 2 });
  fs.appendFileSync(path.join(saver, 'screensaver.frag'), '\n// changed');
  assert.deepEqual((await request('GET', await saverUrl())).json(), { unsupported: true });
  fs.writeFileSync(path.join(saver, 'screensaver.webm'), 'a movie');
  const movie = await saverUrl();
  const movieRange = range => fetch(ready.shellOrigin + movie, { headers: { ...headers, Range: range } });
  const tail = await movieRange('bytes=-5');
  assert.equal(tail.status, 206);
  assert.equal(tail.headers.get('content-range'), 'bytes 2-6/7');
  assert.equal(await tail.text(), 'movie');
  assert.equal((await movieRange('bytes=99-')).status, 416);
  fs.renameSync(saver, saver + '-old');
  fs.symlinkSync(saver + '-old', saver);
  assert.equal((await request('GET', movie)).status, 404);
  fs.unlinkSync(saver);
  fs.rmSync(saver + '-old', { recursive: true });

  // A theme from a git repo may not lead to pictures elsewhere.
  const elsewhere = path.join(process.env.HOME, 'Pictures');
  fs.mkdirSync(elsewhere);
  fs.writeFileSync(path.join(elsewhere, 'family.jpg'), 'family');
  fs.renameSync(path.join(theme, 'backgrounds'), path.join(theme, '.backgrounds'));
  fs.symlinkSync(elsewhere, path.join(theme, 'backgrounds'));
  assert.deepEqual((await state())[0].modes.dark.wallpapers, []);
  assert.equal((await change('wallpaper', { action: 'drop', name: 'family.jpg' })).status, 400);
  assert.equal((await change('wallpaper', { action: 'pick', name: 'temple.jpg' })).status, 400);
  assert.equal(fs.readdirSync(elsewhere).join(), 'family.jpg');
  fs.unlinkSync(path.join(theme, 'backgrounds'));
  fs.renameSync(path.join(theme, '.backgrounds'), path.join(theme, 'backgrounds'));

  assert.equal((await change('apply')).status, 400, 'a desktop that cannot be reached is not called applied');
  assert.equal((await state())[0].applied, '');
  fs.writeFileSync(path.join(process.env.HOME, 'shell-runs'), '');
  assert.equal((await change('apply')).status, 200);
  assert.equal((await state())[0].applied, 'dark');
  assert.match(fs.readlinkSync(path.join(process.env.HOME, '.local/state/omarchy/current/background')), /1-lantern\.jpg$/, 'the first wallpaper is shown');
  fs.writeFileSync(path.join(theme, 'backgrounds/1-lantern.jpg'), 'another picture');
  assert.equal((await state())[0].applied, '', 'another image under the same name can be applied');
  await change('set', { key: 'colors.accent', value: '#abcdef' });
  assert.equal((await state())[0].applied, '', 'a change after applying can be applied again');

  assert.equal((await change('apply')).status, 200);
  assert.equal((await state())[0].applied, 'dark');

  // A disabled direction must not inherit the stock window movement.
  const replay = page.text.slice(page.text.indexOf('function windowEffects('), page.text.indexOf('  const replay ='));
  const { windowEffects, closedWindow } = vm.runInNewContext(replay + '\n({ windowEffects, closedWindow })');
  const opening = { speed: 2.5, curve: [0.15, 0, 0.1, 1], style: 'slide top' };
  const effects = windowEffects({ windowsIn: opening, windowsOut: false });
  assert.equal(effects.windowsIn.duration, 250);
  assert.equal(windowEffects({ windowsIn: false }).windowsIn.duration, 0);
  const noFade = { fadeIn: false, fadeOut: false };
  assert.equal(windowEffects({ ...noFade, windowsIn: false }), undefined, 'closing alone is invisible without a fade');
  assert.equal(windowEffects({ ...noFade, windowsIn: { ...opening, style: 'popin 100%' } }), undefined);
  assert.ok(windowEffects({ ...noFade, windowsIn: opening }), 'an opening slide needs no fade');
  assert.equal(windowEffects({ windowsIn: { ...opening, curve: [-1, 0, 0.2, 1] } }), undefined);
  assert.equal(effects.windowsOut.duration, 0);
  assert.equal(closedWindow({}, effects.windowsOut), 'none');
  assert.equal(closedWindow({ offsetTop: 80, offsetHeight: 250, offsetParent: { clientHeight: 600 } }, effects.windowsIn), 'translateY(-330px)');
  assert.equal(windowEffects({ windows: opening }), undefined, 'only an explicit opening or closing overrides the defaults');

  assert.equal((await request('GET', '/api/animations')).json().enabled, true);
  // An open splash preview needs to hear about animation changes in both directions.
  const animationEvents = await fetch(ready.shellOrigin + '/api/events', { headers, signal: AbortSignal.timeout(5000) });
  const reader = animationEvents.body.pipeThrough(new TextDecoderStream()).getReader();
  for (const enabled of [false, true]) {
    if (enabled) fs.unlinkSync(off);
    else fs.writeFileSync(off, '');
    let data = '';
    await until(async () => (data += (await reader.read()).value).includes('"type":"animations"'));
    assert.equal((await request('GET', '/api/animations')).json().enabled, enabled);
  }
  await reader.cancel();

  // Themes are named as installed ones can be, and drawn in the colors the desktop
  // gives them; videos and animations show as their first frame.
  const legacy = path.join(themes, 'my_theme.v2');
  fs.mkdirSync(path.join(legacy, 'backgrounds'), { recursive: true });
  execFileSync('magick', ['-size', '1920x1080', 'xc:#223344', 'xc:#445566', path.join(legacy, 'backgrounds/1-waves.webp')]);
  fs.writeFileSync(path.join(legacy, 'backgrounds/2-sea.mp4'), 'broken');
  fs.writeFileSync(path.join(legacy, 'colors.toml'), 'bg = "#101010"\nfg = "#eeeeee"\ncolor1 = "#cc3333"\n');
  await until(async () => (await state()).some(t => t.name === 'my_theme.v2'));
  const drawn = (await state()).find(t => t.name === 'my_theme.v2');
  assert.deepEqual([drawn.modes.dark.palette.background, drawn.modes.dark.palette.foreground, drawn.modes.dark.palette.red], ['#101010', '#eeeeee', '#cc3333']);
  assert.deepEqual(drawn.modes.dark.wallpapers.map(i => i.name), ['1-waves.webp', '2-sea.mp4']);
  assert.equal((await request('GET', '/wallpaper?theme=my_theme.v2&name=1-waves.webp&picked=1&thumb=1')).status, 200);
  assert.equal((await request('GET', '/wallpaper?theme=my_theme.v2&name=2-sea.mp4&picked=1&thumb=1')).status, 404);
  const { problems } = (await request('POST', '/api/theme/check', { theme: 'my_theme.v2' })).json();
  assert.ok(!problems.some(p => p.includes('1-waves.webp is bright')), 'only the first frame of an animation is measured');
  fs.rmSync(legacy, { recursive: true });

  // Studio follows consecutive splash frames only, and rechecks a picture
  // even if its folder was replaced after it was listed.
  const splashDir = path.join(theme, 'splash');
  fs.mkdirSync(splashDir);
  for (const n of ['', '-2', '-4']) fs.copyFileSync(path.join(root, 'themes/omarchy-95/splash/unlock.png'), path.join(splashDir, `unlock${n}.png`));
  const frames = (await state()).find(t => t.name === 'tea-house').splash.unlock;
  assert.deepEqual(frames.map(f => f.name), ['unlock.png', 'unlock-2.png']);
  const splashFrame = () => request('GET', `/splash-preview?${new URLSearchParams({ theme: 'tea-house', ...frames[1] })}`);
  assert.equal((await splashFrame()).status, 200);
  fs.renameSync(splashDir, splashDir + '-old');
  fs.symlinkSync(splashDir + '-old', splashDir);
  assert.equal((await splashFrame()).status, 404);
  fs.unlinkSync(splashDir);
  fs.rmSync(splashDir + '-old', { recursive: true });

  // A colors.toml can turn light, and can't name another folder as its mode.
  const plain = path.join(themes, 'plain');
  fs.mkdirSync(path.join(plain, 'backgrounds'), { recursive: true });
  fs.writeFileSync(path.join(plain, 'colors.toml'), 'background = "#101010"\nforeground = "#eeeeee"\n');
  await until(async () => (await state()).some(t => t.name === 'plain'));
  assert.equal((await request('POST', '/api/theme/set', { theme: 'plain', mode: 'dark', key: 'colors.background', value: '#fafafa' })).status, 200);
  assert.equal((await state()).find(t => t.name === 'plain').mode, 'light');
  fs.writeFileSync(path.join(plain, 'colors.toml'), 'mode = "../../made/backgrounds"\nbackground = "#101010"\nforeground = "#eeeeee"\n');
  assert.deepEqual(Object.keys((await state()).find(t => t.name === 'plain').modes), ['dark']);
  fs.rmSync(plain, { recursive: true });

  // A titlebar uses a different face of the same collection from the terminal.
  const decorated = path.join(themes, 'decorated');
  fs.mkdirSync(path.join(decorated, 'fonts'), { recursive: true });
  fs.cpSync(path.join(root, 'themes/omadore-64/fonts/omadore.ttc'), path.join(decorated, 'fonts/faces.ttc'));
  fs.mkdirSync(path.join(decorated, 'art'));
  const frame = path.join(decorated, 'art/frame.svg');
  fs.writeFileSync(frame, '<svg xmlns="http://www.w3.org/2000/svg" width="8" height="8"><rect width="8" height="8"/></svg>');
  fs.writeFileSync(path.join(decorated, 'theme.toml'), `[colors]
background = "#101010"
foreground = "#eeeeee"
[terminal]
font = "Omadore 80"
[windows.titlebar]
font = "Omadore 64"
buttons = [{ action = "close", image = "art/frame.svg", size = 14 }]
[windows.frame]
image = "art/frame.svg"
[shell.popups]
frame_image = "art/frame.svg"
frame_size = 14
frame_slice = 28
frame_repeat = 56
`);
  const parts = async () => (await state()).find(t => t.name === 'decorated')?.windowAssets.dark;
  await until(parts);
  const assets = await parts();
  const assetData = async url => {
    const response = await fetch(ready.shellOrigin + url, { headers });
    assert.equal(response.status, 200);
    return Buffer.from(await response.arrayBuffer());
  };
  assert.notEqual((await assetData(assets.titleFont)).readUInt32BE(12), (await assetData(assets.terminalFont)).readUInt32BE(12));
  // Reusing an SVG for a button must not force it to render at full frame size.
  assert.ok((await assetData(assets.button0)).readUInt32BE(16) <= 128, 'a titlebar button needs at most twice its 64 pixel limit');
  assert.equal((await assetData(assets.popups)).readUInt32BE(16), 112, 'the panel frame uses the same tile size as the shell');
  assert.equal((await fetch(ready.shellOrigin + assets.frame)).status, 403);
  assert.equal((await request('GET', assets.frame)).status, 200);
  assert.equal((await request('GET', assets.frame.replace('mode=dark', 'mode=light'))).status, 404);
  fs.appendFileSync(frame, '\n');
  assert.equal((await request('GET', assets.frame)).status, 404, 'old artwork expires');
  const fresh = await parts();
  fs.renameSync(path.dirname(frame), path.join(decorated, 'old'));
  fs.symlinkSync('old', path.dirname(frame));
  assert.equal((await request('GET', fresh.frame)).status, 404, 'a parent folder cannot be a link');
  fs.rmSync(decorated, { recursive: true });

  // A full theme: both modes, each with its wallpapers, and settings that change
  // where the file has them, comments and all.
  const full = path.join(themes, 'full');
  for (const dir of ['', 'light', 'dark']) fs.mkdirSync(path.join(full, 'backgrounds', dir), { recursive: true });
  for (const file of ['light/1-day.jpg', 'dark/1-night.jpg', '2-both.jpg']) fs.writeFileSync(path.join(full, 'backgrounds', file), file);
  // Only the bottom 128 pixels are white. A 160 px bar spans both colors.
  execFileSync('magick', ['-size', '1280x592', 'xc:black', '-size', '1280x128', 'xc:white', '-append', path.join(full, 'backgrounds/2-both.jpg')]);
  const toml = `[theme]
mode = "dark"

[icons]
name = "Cutout"
main = "foreground"

[cursors]
name = " Kite "

[hyprland]
gaps_out = [10, 20, 10, 20] # wide
shadow = { enabled = true }

[dark.colors]
background = "#101010"
foreground = "#eeeeee"
accent = "#3366cc" # the lake

[dark.bar]
position = "bottom"

[dark.shell]
font.base_size = 24
bar.size_horizontal = 80

[light.colors]
background = "#fafafa"
foreground = "#222222"
accent = "#3366cc"

[light.terminal]
opacity = 0.9
`;
  fs.writeFileSync(path.join(full, 'theme.toml'), toml);
  const fullTheme = async () => (await state()).find(t => t.name === 'full');
  const set = (mode, key, value) => request('POST', '/api/theme/set', { theme: 'full', mode, key, value });
  const saved = () => fs.readFileSync(path.join(full, 'theme.toml'), 'utf8');
  await until(fullTheme);
  // A theme can draw over a named icon set. Templates and cursors must
  // follow the previewed mode without touching the installed set.
  const icons = path.join(full, 'icons');
  fs.mkdirSync(icons);
  fs.writeFileSync(path.join(icons, 'folio.svg.tpl'), '<svg xmlns="http://www.w3.org/2000/svg" width="24" height="24"><rect width="24" height="24" fill="{{ icon_main }}"/></svg>');
  const sheet = async mode => (await request('POST', '/api/theme/icons', { theme: 'full', mode })).json();
  const corner = png => execFileSync('magick', ['png:-', '-format', '%[hex:p{0,0}]', 'info:'],
    { input: Buffer.from(png, 'base64'), encoding: 'utf8' }).slice(0, 6);
  for (const [mode, color, paper] of [['dark', 'EEEEEE', '101010'], ['light', '222222', 'FAFAFA']]) {
    const { apps, cursors } = await sheet(mode);
    assert.equal(corner(apps.find(app => app.name === 'folio').image), color);
    assert.ok(apps.some(app => app.name === 'omarchy-terminal' && app.image));
    assert.equal(corner(cursors), paper);
  }
  assert.ok(!fs.existsSync(path.join(full, 'icons/folio.svg')));
  fs.symlinkSync(path.join(root, 'themes/omarchy-95/icons/folio.svg'), path.join(icons, 'linked.svg'));
  assert.ok(!(await sheet('light')).apps.some(app => app.name === 'linked'));
  fs.rmSync(icons, { recursive: true });

  const { mode, modes } = await fullTheme();
  assert.equal(mode, 'dark');
  assert.deepEqual(modes.light.wallpapers.map(i => i.name), ['light/1-day.jpg', '2-both.jpg'], 'a mode shows its own wallpapers and the shared ones');
  assert.deepEqual([modes.dark.palette.background, modes.light.palette.background], ['#101010', '#fafafa']);
  assert.equal(modes.dark.bar.size, 160, 'the bottom bar scales with the font');
  const barText = async mode => (await change('bar', { theme: 'full', mode, name: '2-both.jpg', picked: true })).json().text;
  assert.equal(await barText('dark'), 'mist', 'the bottom bar samples its full scaled height');
  assert.equal(await barText('light'), '#fafafa', 'the light mode bar uses light text on the black top edge');
  assert.equal((await set('dark', 'colors.accent', '#abcdef')).status, 200);
  assert.equal((await set('light', 'hyprland.gaps_out', 14)).status, 200);
  assert.equal((await set('light', 'terminal.opacity', 0.8)).status, 200);
  assert.equal((await set('light', 'terminal.blur', true)).status, 200);
  assert.equal(saved(), `${toml.replace('"#3366cc" # the lake', '"#abcdef" # the lake').replace('[10, 20, 10, 20]', '14').replace('0.9', '0.8')}
[terminal]
blur = true
`, 'only the mode that has a setting of its own keeps it apart');
  const unchanged = saved();
  assert.equal((await set('dark', 'hyprland.shadow.enabled', false)).status, 400, 'a setting written in a way that cannot be edited is left to the agent');
  assert.equal((await set('dark', 'hyprland.layout', 'x"\n[evil]')).status, 400);
  assert.equal(saved(), unchanged);
  await request('POST', '/api/theme/wallpaper', { theme: 'full', mode: 'light', action: 'first', name: '2-both.jpg' });
  assert.deepEqual((await fullTheme()).modes.light.wallpapers.map(i => i.name), ['1-both.jpg', 'light/2-day.jpg']);
  assert.ok((await request('POST', '/api/theme/check', { theme: 'full', mode: 'light' })).json().problems.some(p => p.includes('2-day.jpg')), 'the mode shown is checked');

  // A font belongs to one mode's widgets, and a theme can replace it while Studio is open.
  const fonts = path.join(full, 'fonts');
  fs.mkdirSync(fonts);
  const face = path.join(fonts, 'Clock.ttf');
  fs.writeFileSync(face, 'clock face');
  fs.writeFileSync(path.join(full, 'theme.toml'), unchanged + '\n[dark.desktop]\nwidgets = [{ id = "clock", font = "Clock.ttf" }, { id = "date", font = "Clock.ttf" }]\n');
  const { widgetFonts } = await fullTheme();
  assert.equal(widgetFonts.light, undefined);
  const fontUrl = widgetFonts.dark[0];
  assert.equal(widgetFonts.dark[1], fontUrl);
  assert.equal((await request('GET', fontUrl)).text, 'clock face');
  assert.equal((await request('GET', fontUrl.replace('mode=dark', 'mode=light'))).status, 404);
  fs.renameSync(fonts, fonts + '.old');
  fs.symlinkSync(fonts + '.old', fonts);
  assert.equal((await request('GET', fontUrl)).status, 404, 'a linked fonts folder cannot serve files');
  fs.unlinkSync(fonts);
  fs.renameSync(fonts + '.old', fonts);
  fs.writeFileSync(face, 'new clock face');
  assert.equal((await request('GET', fontUrl)).status, 404, 'old URLs never return a replacement font');
  assert.equal((await request('GET', (await fullTheme()).widgetFonts.dark[0])).text, 'new clock face');
  fs.writeFileSync(path.join(full, 'theme.toml'), unchanged);

  // Put back among the candidates, a wallpaper leaves others of its name alone.
  const dropped = path.join(process.env.HOME, '.cache/omarchy/theme-studio/candidates/full');
  fs.mkdirSync(dropped, { recursive: true });
  for (const name of ['day.jpg', '2-day.jpg']) fs.writeFileSync(path.join(dropped, name), name);
  await request('POST', '/api/theme/wallpaper', { theme: 'full', mode: 'light', action: 'drop', name: 'light/2-day.jpg' });
  assert.deepEqual(fs.readdirSync(dropped).map(name => fs.readFileSync(path.join(dropped, name), 'utf8')).sort(), ['2-day.jpg', 'day.jpg', 'light/1-day.jpg']);

  // Shared wallpapers and the ones that replace them stay together, and none is lost.
  const backgrounds = path.join(full, 'backgrounds');
  const images = () => Object.fromEntries(['', 'light', 'dark'].flatMap(dir => fs.readdirSync(path.join(backgrounds, dir))
    .filter(name => name.endsWith('.jpg')).map(name => [path.join(dir, name), fs.readFileSync(path.join(backgrounds, dir, name), 'utf8')])));
  const restart = files => {
    fs.rmSync(backgrounds, { recursive: true });
    for (const dir of ['light', 'dark']) fs.mkdirSync(path.join(backgrounds, dir), { recursive: true });
    for (const file of files) fs.writeFileSync(path.join(backgrounds, file), file);
  };
  const wallpaper = (action, name) => request('POST', '/api/theme/wallpaper', { theme: 'full', mode: 'light', action, name });
  const intro = name => path.join(backgrounds, 'intros', name + '.mp4');
  restart(['1-day.jpg', '2-hill.jpg']);
  fs.mkdirSync(path.join(backgrounds, 'intros'));
  for (const name of ['1-day', '1-hill', '2-hill']) fs.writeFileSync(intro(name), name);
  const depth = (await fullTheme()).undoDepth;
  const beforeDrop = fs.readdirSync(dropped, { recursive: true }).sort();
  assert.equal((await wallpaper('drop', '1-day.jpg')).status, 400);
  assert.equal((await fullTheme()).undoDepth, depth);
  assert.deepEqual(fs.readdirSync(dropped, { recursive: true }).sort(), beforeDrop);
  assert.deepEqual(images(), { '1-day.jpg': '1-day.jpg', '2-hill.jpg': '2-hill.jpg' });
  for (const name of ['1-day', '1-hill', '2-hill']) assert.equal(fs.readFileSync(intro(name), 'utf8'), name);

  restart(['1-forest.jpg', 'dark/1-forest.jpg', 'light/2-day.jpg', 'dark/2-forest.jpg']);
  await wallpaper('first', 'light/2-day.jpg');
  assert.deepEqual(images(), { '2-forest.jpg': '1-forest.jpg', 'dark/2-forest.jpg': 'dark/1-forest.jpg', 'dark/3-forest.jpg': 'dark/2-forest.jpg', 'light/1-day.jpg': 'light/2-day.jpg' });
  restart(['light/1-day.jpg', 'light/2-forest.jpg', 'dark/2-forest.png']);
  fs.mkdirSync(path.join(backgrounds, 'dark/intros'));
  fs.writeFileSync(path.join(backgrounds, 'dark/intros/2-forest.mp4'), 'intro');
  await wallpaper('first', 'light/2-forest.jpg');
  const dark = name => path.parse(fs.readdirSync(path.join(backgrounds, name)).find(file => /\.(png|mp4)$/.test(file))).name;
  assert.equal(dark('dark/intros'), dark('dark'), 'an intro stays with the wallpaper beside it');
  restart(Array.from({ length: 9 }, (_, i) => `light/${i + 1}-hill.jpg`));
  fs.writeFileSync(path.join(backgrounds, 'light/.moving-0'), 'keep');
  fs.writeFileSync(path.join(dropped, '1-sea.jpg'), 'blue');
  fs.writeFileSync(path.join(dropped, '2-sea.jpg'), 'grey');
  assert.equal((await wallpaper('pick', '1-sea.jpg')).json().name, 'light/10-sea.jpg');
  const light = (await fullTheme()).modes.light;
  assert.deepEqual(light.wallpapers.map(i => parseInt(path.basename(i.name), 10)), [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]);
  assert.deepEqual(light.candidates.filter(i => i.name.endsWith('sea.jpg')).map(i => i.name), ['2-sea.jpg']);
  assert.equal(fs.readFileSync(path.join(backgrounds, 'light/.moving-0'), 'utf8'), 'keep');
  restart(['1-coast.jpg', '2-coast.jpg', 'light/1-coast.jpg']);
  fs.mkdirSync(path.join(backgrounds, 'intros'));
  fs.writeFileSync(intro('1-coast'), 'dawn');
  fs.writeFileSync(intro('2-coast'), 'dusk');
  await wallpaper('drop', 'light/1-coast.jpg');
  assert.deepEqual(images(), { '1-coast.jpg': '1-coast.jpg', '2-coast.jpg': '2-coast.jpg' });
  assert.equal(fs.readFileSync(intro('1-coast'), 'utf8'), 'dawn');

  assert.equal((await wallpaper('drop', '1-coast.jpg')).status, 200);
  assert.deepEqual(images(), { '1-coast.jpg': '2-coast.jpg' });
  assert.equal(fs.readFileSync(intro('1-coast'), 'utf8'), 'dusk');
  const coast = (await fullTheme()).modes.light.candidates.find(i => fs.readFileSync(path.join(dropped, i.name), 'utf8') === '1-coast.jpg');
  const restored = (await wallpaper('pick', coast.name)).json().name;
  assert.equal(fs.readFileSync(path.join(backgrounds, 'light/intros', path.parse(restored).name + '.mp4'), 'utf8'), 'dawn');

  restart(['light/1-shore.jpg', 'light/2-shore.jpg']);
  fs.mkdirSync(path.join(backgrounds, 'intros'));
  for (const name of ['1-shore', '2-shore']) fs.writeFileSync(intro(name), name);
  assert.equal((await wallpaper('drop', 'light/1-shore.jpg')).status, 200);
  assert.equal(fs.readFileSync(intro('1-shore'), 'utf8'), '2-shore');
  const shore = (await wallpaper('pick', 'shore.jpg')).json().name;
  assert.equal(fs.readFileSync(path.join(backgrounds, 'light/intros', path.parse(shore).name + '.mp4'), 'utf8'), '1-shore');

  // Only the mode that draws the unlock picture may load it. A link swapped
  // in after the preview was drawn must not turn it into a file reader.
  fs.appendFileSync(path.join(full, 'theme.toml'), '\n[dark.lock]\nlayout = "splash"\n');
  const splash = path.join(full, 'splash');
  fs.mkdirSync(splash);
  execFileSync('magick', ['-size', '16x16', 'xc:red', path.join(splash, 'unlock.png')]);
  const mark = (await fullTheme()).lockAssets.dark?.mark;
  assert.ok(mark, 'a lock screen has its own unlock picture');
  const image = await fetch(ready.shellOrigin + mark, { headers });
  assert.deepEqual(Buffer.from(await image.arrayBuffer()), fs.readFileSync(path.join(splash, 'unlock.png')));
  assert.equal((await request('GET', mark.replace('mode=dark', 'mode=light'))).status, 404);
  fs.renameSync(splash, path.join(themes, 'outside'));
  fs.symlinkSync(path.join(themes, 'outside'), splash);
  assert.equal((await request('GET', mark)).status, 404);
  fs.unlinkSync(splash);

  fs.writeFileSync(path.join(full, 'theme.toml'), `${saved()}[`);
  assert.equal((await fullTheme()).modes.light.palette.background, '#fafafa', 'a file being written still shows');
  fs.writeFileSync(path.join(full, 'theme.toml'), toml);
  assert.equal((await request('POST', '/api/theme/apply', { theme: 'full', mode: 'light' })).status, 200);
  assert.equal(fs.readFileSync(path.join(process.env.HOME, '.local/state/omarchy/theme-mode'), 'utf8').trim(), 'light', 'a theme is applied in the mode shown');
  const applied = path.join(process.env.HOME, '.local/state/omarchy/current/theme/backgrounds');
  assert.equal(fs.readFileSync(path.join(applied, '1-shore.jpg'), 'utf8'), 'light/2-shore.jpg');
  assert.equal(fs.readFileSync(path.join(applied, 'intros/1-shore.mp4'), 'utf8'), '2-shore');
  fs.rmSync(full, { recursive: true });

  await request('POST', '/api/vibe', { theme: 'tea-house', prompt: 'calmer', agent: 'claude' });
  assert.equal((await change('set', { key: 'colors.accent', value: '#abcdef' })).status, 400, 'the agent has the theme to itself');
  fs.writeFileSync(path.join(process.env.HOME, 'finish'), '');
  await until(async () => (await change('set', { key: 'colors.red', value: '#aa0000' })).status === 200);
  assert.match(colors(), /^accent = "#445566"$/m);

  // A new theme shows up, and is the turn's, while the agent is still working on it.
  await request('POST', '/api/vibe', { newTheme: true, prompt: 'fog', agent: 'claude' });
  await until(async () => (await state()).some(t => t.name === 'made'));
  assert.equal((await request('POST', '/api/theme/set', { theme: 'made', key: 'colors.accent', value: '#abcdef' })).status, 400);
  assert.equal((await request('POST', '/api/vibe/stop', { theme: 'made' })).json().stopped, true);
} finally {
  server.kill('SIGTERM');
}
NODE

grep -Fq "NEVER run omarchy theme set" "$test_tmp/home/agent.log" || fail "the agent is told not to apply the theme"
pass "Theme Studio edits, undoes, and makes the user's themes"

[[ $(HOME="$test_tmp/home" "$ROOT/bin/omarchy-studio" theme 2>&1 nope) == "No theme called nope"* ]] || fail "omarchy studio theme rejects an unknown theme"
ln -s "$themes/tea-house" "$themes/linked"
[[ $(HOME="$test_tmp/home" "$ROOT/bin/omarchy-studio" theme 2>&1 linked) == "linked is a link"* ]] || fail "omarchy studio theme says why it can't open a linked theme"

cat >"$test_tmp/bin/omarchy-studio-launch" <<'SH2'
#!/bin/bash
printf 'studio:%s\n' "$*"
SH2
cat >"$test_tmp/bin/omarchy-agent" <<'SH2'
#!/bin/bash
printf 'agent:%s\n' "$*"
SH2
chmod +x "$test_tmp/bin/omarchy-studio-launch" "$test_tmp/bin/omarchy-agent"
cat >"$test_tmp/bin/omarchy-default-agent" <<'SH2'
#!/bin/bash
echo "${DEFAULT_AGENT:-}"
SH2
chmod +x "$test_tmp/bin/omarchy-default-agent"
make_theme() { PATH="$test_tmp/bin:$PATH" "$ROOT/bin/omarchy-studio" theme --new "$@"; }
make_theme --provider fireworks --model chosen 2>/dev/null && fail "an unsupported model is never silently discarded"
[[ $(make_theme) == "studio:theme-studio studio/theme-server.mjs  true   false" ]] || fail "make theme opens Theme Studio"
[[ $(make_theme --agent codex) == "studio:theme-studio studio/theme-server.mjs  true codex  false" ]] || fail "make theme pre-selects the agent"
[[ $(DEFAULT_AGENT=grok make_theme) == "agent:--pick"* ]] || fail "a default agent Theme Studio can't run makes the theme on its own"
[[ $(make_theme --agent grok) == "agent:--agent grok"* ]] || fail "an agent Theme Studio can't run makes the theme on its own"
[[ $(PATH="$test_tmp/bin:$PATH" HOME="$test_tmp/home" "$ROOT/bin/omarchy" studio theme tea-house) == "studio:theme-studio studio/theme-server.mjs tea-house false   false" ]] || fail "omarchy studio theme opens a theme by name"
cat >"$test_tmp/bin/omarchy-agent-account-use" <<'SH2'
#!/bin/bash
printf 'account:%s\n' "$*" >&2
SH2
chmod +x "$test_tmp/bin/omarchy-agent-account-use"
[[ $(DEFAULT_AGENT=claude make_theme --account work 2>&1) == "account:claude work"$'\n'"studio:"*" true claude  false" ]] || fail "an account on its own is one of the default agent's"
for kind in theme game; do
  [[ $(PATH="$test_tmp/bin:$PATH" "$ROOT/bin/omarchy-studio" 2>&1 "$kind" nope --agent claude --account work) == "No $kind called nope"* ]] || fail "a $kind that isn't there leaves the account alone"
done
pass "omarchy studio theme opens Theme Studio"
