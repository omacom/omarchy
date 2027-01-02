#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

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
mkdir -p "$current/theme"
cp -r "$HOME/.config/omarchy/themes/$1/"* "$current/theme/"
printf '%s\n' "$1" >"$current/theme.name"
# As the real one does for the theme already on: on to the next wallpaper.
ln -sfn "$current/theme/backgrounds/2-garden.jpg" "$current/background"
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
  assert.equal((await change('color', { key: 'accent', value: '#000000' })).status, 403, 'changes need the page session');
  assert.equal((await request('GET', '/wallpaper?theme=tea-house&name=1-lantern.jpg&picked=1')).status, 403);

  const page = await request('GET', ready.bootUrl.slice(ready.shellOrigin.length));
  assert.equal(page.status, 200);
  assert.ok(!page.text.includes('/*STUDIO_'), 'the shared style and script are filled in');
  headers.Cookie = page.cookie.split(';')[0];
  headers['X-Vibes-Token'] = page.text.match(/"token":"([0-9a-f]{64})"/)[1];

  const [listed, ...others] = await state();
  assert.equal(others.length, 0, 'stock themes are not offered');
  assert.equal(listed.title, 'Tea House');
  assert.equal(listed.colors.accent, '#7aa2f7');
  assert.deepEqual(listed.candidates.map(i => i.name), ['temple.jpg']);
  assert.equal(listed.applied, false);

  assert.equal((await request('GET', '/wallpaper?theme=tea-house&name=1-lantern.jpg&picked=1')).text, 'lantern');
  assert.equal((await request('GET', '/wallpaper?theme=tea-house&name=../colors.toml&picked=1')).status, 404);
  assert.equal((await request('GET', '/wallpaper?theme=..&name=1-lantern.jpg&picked=1')).status, 404);

  const before = colors();
  assert.equal((await change('color', { key: 'accent', value: '#abcdef' })).status, 200);
  assert.equal(colors(), before.replace('accent = "#7aa2f7"', 'accent = "#abcdef"'), 'only the one color changes');
  assert.equal((await change('color', { key: 'accent', value: 'red"\nx = "' })).status, 400);
  assert.equal((await change('color', { key: 'nope', value: '#abcdef' })).status, 400);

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
  assert.deepEqual((await state())[0].candidates.map(i => i.name), ['lantern.jpg'], 'a dropped wallpaper can be picked again');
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
  assert.deepEqual((await state())[0].wallpapers, []);
  assert.equal((await change('wallpaper', { action: 'drop', name: 'family.jpg' })).status, 400);
  assert.equal((await change('wallpaper', { action: 'pick', name: 'temple.jpg' })).status, 400);
  assert.equal(fs.readdirSync(elsewhere).join(), 'family.jpg');
  fs.unlinkSync(path.join(theme, 'backgrounds'));
  fs.renameSync(path.join(theme, '.backgrounds'), path.join(theme, 'backgrounds'));

  assert.equal((await change('apply')).status, 400, 'a desktop that cannot be reached is not called applied');
  assert.equal((await state())[0].applied, false);
  fs.writeFileSync(path.join(process.env.HOME, 'shell-runs'), '');
  assert.equal((await change('apply')).status, 200);
  assert.equal((await state())[0].applied, true);
  assert.match(fs.readlinkSync(path.join(process.env.HOME, '.local/state/omarchy/current/background')), /1-lantern\.jpg$/, 'the first wallpaper is shown');
  fs.writeFileSync(path.join(theme, 'backgrounds/1-lantern.jpg'), 'another picture');
  assert.equal((await state())[0].applied, false, 'another image under the same name can be applied');
  await change('color', { key: 'accent', value: '#abcdef' });
  assert.equal((await state())[0].applied, false, 'a change after applying can be applied again');

  assert.equal((await change('apply')).status, 200);
  assert.equal((await state())[0].applied, true);

  // Themes are named as installed ones can be, and drawn in the colors the desktop
  // gives them; videos and animations show as their first frame.
  const legacy = path.join(themes, 'my_theme.v2');
  fs.mkdirSync(path.join(legacy, 'backgrounds'), { recursive: true });
  execFileSync('magick', ['-size', '1920x1080', 'xc:#223344', 'xc:#445566', path.join(legacy, 'backgrounds/1-waves.webp')]);
  fs.writeFileSync(path.join(legacy, 'backgrounds/2-sea.mp4'), 'broken');
  fs.writeFileSync(path.join(legacy, 'colors.toml'), 'bg = "#101010"\nfg = "#eeeeee"\ncolor1 = "#cc3333"\n');
  await until(async () => (await state()).some(t => t.name === 'my_theme.v2'));
  const drawn = (await state()).find(t => t.name === 'my_theme.v2');
  assert.deepEqual([drawn.drawn.background, drawn.drawn.foreground, drawn.drawn.red], ['#101010', '#eeeeee', '#cc3333']);
  assert.deepEqual(drawn.wallpapers.map(i => i.name), ['1-waves.webp', '2-sea.mp4']);
  assert.equal((await request('GET', '/wallpaper?theme=my_theme.v2&name=1-waves.webp&picked=1&thumb=1')).status, 200);
  assert.equal((await request('GET', '/wallpaper?theme=my_theme.v2&name=2-sea.mp4&picked=1&thumb=1')).status, 404);
  const { problems } = (await request('POST', '/api/theme/check', { theme: 'my_theme.v2' })).json();
  assert.ok(!problems.some(p => p.includes('1-waves.webp is bright')), 'only the first frame of an animation is measured');
  fs.rmSync(legacy, { recursive: true });

  await request('POST', '/api/vibe', { theme: 'tea-house', prompt: 'calmer', agent: 'claude' });
  assert.equal((await change('color', { key: 'accent', value: '#abcdef' })).status, 400, 'the agent has the theme to itself');
  fs.writeFileSync(path.join(process.env.HOME, 'finish'), '');
  await until(async () => (await change('color', { key: 'red', value: '#aa0000' })).status === 200);
  assert.match(colors(), /^accent = "#445566"$/m);

  // A new theme shows up, and is the turn's, while the agent is still working on it.
  await request('POST', '/api/vibe', { newTheme: true, prompt: 'fog', agent: 'claude' });
  await until(async () => (await state()).some(t => t.name === 'made'));
  assert.equal((await request('POST', '/api/theme/color', { theme: 'made', key: 'accent', value: '#abcdef' })).status, 400);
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
