#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/theme-core.sh"

require_command node
require_command magick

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
ln -s "$ROOT/default" "$ROOT/themes" "$test_tmp/omarchy/"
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

const [, , root, themes, candidates] = process.argv;
// Exercise the shared deck with responses we can deliver after a selection changes.
{
  const nodes = {};
  const document = {
    getElementById(id) {
      return nodes[id] ??= {
        style: {}, classList: { add() {}, toggle() {} }, querySelector() {},
        addEventListener(event, handler) { this[event] = handler; },
      };
    },
  };
  const requests = [];
  const page = new Function('BOOT', 'studio', 'document', 'window', 'matchMedia', 'setInterval', 'setTimeout', 'fetch',
    fs.readFileSync(path.join(root, 'default/studio/studio.js'), 'utf8') + `
    return { adoptNewChat, chatOf, open(key) { activeItem = key; renderChat(); }, loadModelsForAgent, sendPrompt };`);
  const deck = page({ token: 'test', agents: [{ id: 'a' }, { id: 'b' }] },
    { kind: 'theme', showing: () => true, update() {}, emptyChat: () => '' }, document, { addEventListener() {} },
    () => ({}), () => {}, () => {}, (url, opts) => new Promise((resolve, reject) => {
      requests.push({ body: JSON.parse(opts.body || 'null'), reject,
        reply(data) { resolve({ ok: true, json: async () => data }); } });
    }));

  const input = nodes['prompt-input'];
  deck.open('tea');
  input.value = 'Keep the dark background';
  deck.open('__new__');
  assert.equal(input.value, '');
  deck.open('tea');
  assert.equal(input.value, 'Keep the dark background');
  deck.chatOf('tea').messages.push({ role: 'user', text: 'tea' });
  deck.chatOf('tea').queue.push({ text: 'pending' });
  deck.chatOf('sky').messages.push({ role: 'user', text: 'sky' });
  const reset = nodes['btn-reset-chat'].click;
  const offline = reset();
  nodes['prompt-input'].value = 'next prompt';
  nodes['send-btn'].click();
  nodes['queue-list'].click({ target: { closest: () => ({ dataset: { runQueue: '0' } }) } });
  assert.equal(nodes['prompt-input'].value, 'next prompt');
  assert.equal(requests.length, 1);
  requests.shift().reject(new Error('offline'));
  await offline;
  assert.equal(deck.chatOf('tea').messages[0].text, 'tea');
  assert.equal(deck.chatOf('tea').queue[0].text, 'pending');
  assert.match(nodes['toast-text'].textContent, /offline/);
  assert.equal(input.value, 'next prompt');

  const retry = reset();
  deck.open('sky');
  requests.shift().reply({ ok: true });
  await retry;
  assert.equal(deck.chatOf('tea').messages.length, 0);
  assert.equal(deck.chatOf('tea').queue.length, 0);
  assert.equal(deck.chatOf('sky').messages[0].text, 'sky');

  deck.open('tea');
  assert.equal(input.value, '');

  const slow = reset();
  input.value = 'typed while resetting';
  deck.open('sky');
  requests.shift().reply({ ok: true });
  await slow;
  deck.open('tea');
  assert.equal(input.value, 'typed while resetting');

  deck.open('__new__');
  const pending = reset();
  deck.adoptNewChat('dusk');
  deck.open('dusk');
  requests.shift().reply({ ok: true });
  await pending;
  deck.sendPrompt('continue');
  assert.equal(requests.shift()?.body.theme, 'dusk');
  deck.open('sky');

  const models = id => ({ models: [{ id, label: id }] });
  const first = deck.loadModelsForAgent('a');
  const refresh = deck.loadModelsForAgent('a');
  requests.pop().reply(models('new'));
  await refresh;
  requests.pop().reply(models('old'));
  await first;
  assert.equal(nodes['model-select'].value, 'new');
  await deck.loadModelsForAgent('a');
  assert.equal(nodes['model-select'].value, 'new');

  nodes['agent-select'].change({ target: { value: 'b' } });
  const loading = requests.shift();
  input.value = 'draft';
  nodes['send-btn'].click();
  nodes['toast-text'].textContent = '';
  deck.sendPrompt('quick prompt');
  assert.match(nodes['toast-text'].textContent, /loading/);
  assert.equal(input.value, 'draft');
  assert.equal(requests.length, 0);
  assert.equal(deck.chatOf('sky').queue.length, 0);
  loading.reply(models('b-only'));
  await new Promise(resolve => setImmediate(resolve));
  input.keydown({ key: 'Enter', isComposing: true, preventDefault: assert.fail });
  assert.equal(input.value, 'draft');
  assert.equal(requests.length, 0);
  input.keydown({ key: 'Enter', preventDefault() {} });
  const { body } = requests.shift();
  assert.deepEqual([body.agent, body.model, body.prompt], ['b', 'b-only', 'draft']);
}

const theme = path.join(themes, 'tea-house');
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

  const page = await request('GET', ready.bootUrl.slice(ready.shellOrigin.length));
  assert.equal(page.status, 200);
  assert.ok(!page.text.includes('/*STUDIO_'), 'the shared style and script are filled in');
  headers.Cookie = page.cookie.split(';')[0];
  headers['X-Vibes-Token'] = page.text.match(/"token":"([0-9a-f]{64})"/)[1];

  const [listed, ...others] = await state();
  assert.equal(others.length, 0, 'stock themes are not offered');
  assert.equal(listed.title, 'Tea House');
  assert.equal(listed.modes.dark.settings.colors.accent, '#7aa2f7');
  assert.deepEqual(listed.modes.dark.candidates.map(i => i.name), ['temple.jpg']);
  assert.equal(listed.applied, '');

  assert.equal((await request('GET', '/wallpaper?theme=tea-house&name=1-lantern.jpg&picked=1')).text, 'lantern');
  assert.equal((await request('GET', '/wallpaper?theme=tea-house&name=../colors.toml&picked=1')).status, 404);
  assert.equal((await request('GET', '/wallpaper?theme=..&name=1-lantern.jpg&picked=1')).status, 404);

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

  // A full theme: both modes, each with its wallpapers, and settings that change
  // where the file has them, comments and all.
  const full = path.join(themes, 'full');
  for (const dir of ['', 'light', 'dark']) fs.mkdirSync(path.join(full, 'backgrounds', dir), { recursive: true });
  for (const file of ['light/1-day.jpg', 'dark/1-night.jpg', '2-both.jpg']) fs.writeFileSync(path.join(full, 'backgrounds', file), file);
  execFileSync('magick', ['-size', '1920x1080', 'gradient:', path.join(full, 'backgrounds/2-both.jpg')]);
  const toml = `[theme]
mode = "dark"

[hyprland]
gaps_out = [10, 20, 10, 20] # wide
shadow = { enabled = true }

[dark.colors]
background = "#101010"
foreground = "#eeeeee"
accent = "#3366cc" # the lake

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
  const { mode, modes } = await fullTheme();
  assert.equal(mode, 'dark');
  assert.deepEqual(modes.light.wallpapers.map(i => i.name), ['light/1-day.jpg', '2-both.jpg'], 'a mode shows its own wallpapers and the shared ones');
  assert.deepEqual([modes.dark.palette.background, modes.light.palette.background], ['#101010', '#fafafa']);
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
