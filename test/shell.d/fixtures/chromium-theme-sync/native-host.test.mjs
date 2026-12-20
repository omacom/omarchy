import assert from 'node:assert/strict';
import { execFile, spawn } from 'node:child_process';
import { once } from 'node:events';
import { mkdtemp, mkdir, readdir, readFile, rename, rm, writeFile } from 'node:fs/promises';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { fileURLToPath } from 'node:url';
import { promisify } from 'node:util';
import test from 'node:test';

const root = fileURLToPath(new URL('../../../../', import.meta.url));
const host = join(root, 'bin/omarchy-chromium-theme-sync-host');
const run = promisify(execFile);
const LIMIT = 1024 * 1024;
const source = 'background = "#112233"\nforeground = "#ddeeff"\naccent = "#445566"\n';
const colors = { accent: '#445566', background: '#112233', foreground: '#ddeeff' };
const delay = ms => new Promise(resolve => setTimeout(resolve, ms));

function frame(message) {
  const body = Buffer.from(JSON.stringify(message));
  const header = Buffer.alloc(4);
  header.writeUInt32LE(body.length);
  return Buffer.concat([header, body]);
}

async function sandbox(t, prefix = 'omarchy-native-') {
  const directory = await mkdtemp(join(tmpdir(), prefix));
  const home = join(directory, 'home');
  const state = join(home, '.local/state/omarchy/current');
  await mkdir(join(state, 'theme'), { recursive: true });
  // A browser starts the host with its own environment, without Omarchy's.
  const env = { ...process.env, HOME: home };
  delete env.OMARCHY_PATH;
  t.after(() => rm(directory, { recursive: true, force: true }));

  async function theme(text = source) {
    await writeFile(join(state, 'theme/colors.toml'), text);
    await writeFile(join(state, 'theme.name'), 'Synthetic private name never exported');
  }

  function start() {
    // Exercise the actual executable and main loop, not a sourced fixture.
    const child = spawn(host, [], { env, stdio: ['pipe', 'pipe', 'pipe'] });
    const messages = [];
    let buffer = Buffer.alloc(0);
    let stderr = '';
    child.stderr.on('data', chunk => { stderr += chunk; });
    child.stdin.on('error', () => {});
    child.stdout.on('data', chunk => {
      buffer = Buffer.concat([buffer, chunk]);
      while (buffer.length >= 4) {
        const length = buffer.readUInt32LE();
        assert.ok(length > 0 && length <= LIMIT);
        if (buffer.length < length + 4) break;
        messages.push(JSON.parse(buffer.subarray(4, length + 4).toString()));
        buffer = buffer.subarray(length + 4);
      }
    });
    const finished = once(child, 'close');
    const timeout = setTimeout(() => child.kill('SIGKILL'), 10000);
    t.after(() => { clearTimeout(timeout); child.kill('SIGKILL'); });
    async function until(count) {
      for (let i = 0; i < 1000 && messages.length < count; i++) await delay(10);
      assert.ok(messages.length >= count, `received ${count} frames: ${stderr}`);
      return messages.at(-1);
    }
    async function close(input = Buffer.alloc(0)) {
      child.stdin.end(input);
      const [code, signal] = await finished;
      clearTimeout(timeout);
      assert.equal(signal, null, stderr);
      assert.equal(code, 0, stderr);
      assert.equal(buffer.length, 0, 'every emitted frame is complete');
      return messages;
    }
    return { child, messages, until, close, finished };
  }
  return { state, theme, start };
}

test('the host pushes the palette once and ignores what the browser sends', async t => {
  const s = await sandbox(t);
  await s.theme(source);
  const messages = await s.start().close(Buffer.concat([
    frame({}), frame({ type: 'set-theme', name: 'no' }), frame({ type: 'install-theme', colors }), Buffer.from([255, 0, 1]),
  ]));
  assert.equal(messages.length, 1, 'no input gets a reply');
  assert.equal(messages[0].mode, 'dark');
  assert.deepEqual(Object.fromEntries(Object.keys(colors).map(key => [key, messages[0].colors[key]])), colors);
  assert.equal(await readFile(join(s.state, 'theme.name'), 'utf8'), 'Synthetic private name never exported');
});

test('only the fixed keys are exported, as hex colors; identifiers, names and CSS URLs stay private', async t => {
  const s = await sandbox(t);
  await s.theme([
    'accent = "#ABCDEF"', 'background = "url(https://invalid.example/pixel)"',
    'mode = "private-mode"', 'client_0123456789abcdef = "#000000"',
    'profile = "synthetic-private"', 'red = "rgba(0,0,0,1)"',
    '[private]', 'api_token = "synthetic-secret"', '',
  ].join('\n'));
  assert.deepEqual((await s.start().close())[0], { type: 'palette', mode: 'dark', colors: { accent: '#abcdef' } });
});

test('mode follows explicit mode, theme_type, light.mode, background brightness and dark fallback', async t => {
  const s = await sandbox(t);
  for (const [text, marker, mode] of [
    ['mode="dark"\ntheme_type="light"\nbackground="#ffffff"', true, 'dark'],
    ['theme_type="light"\nbackground="#000000"', false, 'light'],
    ['background="#000000"', true, 'light'],
    ['background="#ffffff"', false, 'light'],
    ['color0="#ffffff"', false, 'light'],
    ['bg="#ffffff"', false, 'light'],
    ['background="#7f7f80"', false, 'dark'],
    ['background="#7f7f81"', false, 'light'],
    ['background="rgb(255, 255, 255)"', false, 'dark'],
    // The desktop is light only for the word "light": other text is dark, also on a light background.
    ['mode="Light"\nbackground="#ffffff"', false, 'dark'],
  ]) {
    await s.theme(text + '\n');
    await rm(join(s.state, 'theme/light.mode'), { force: true });
    if (marker) await writeFile(join(s.state, 'theme/light.mode'), '');
    assert.equal((await s.start().close())[0].mode, mode, text);
  }
});

test('missing, oversized, malformed and non-UTF8 palettes fail closed', async t => {
  const s = await sandbox(t);
  const file = join(s.state, 'theme/colors.toml');
  const empty = { type: 'palette', mode: 'dark', colors: {} };
  const oversized = 'background="#112233"\n' + '#'.repeat(65536);
  for (const text of [oversized, 'background="unterminated\n', Buffer.from([255, 254, 10])]) {
    await writeFile(file, text);
    assert.deepEqual(await s.start().close(), [empty]);
  }
  // A theme directory with no palette file is a theme switch that is not complete.
  await rm(file);
  assert.deepEqual(await s.start().close(), []);
  // A FIFO is no palette file, and the read does not wait for a process that writes to it.
  await run('mkfifo', [file]);
  const script = 'import json,pathlib,runpy,sys; print(json.dumps(runpy.run_path(sys.argv[1])["palette_message"](pathlib.Path(sys.argv[2]))))';
  const { stdout } = await run('/usr/bin/python3', ['-I', '-c', script, host, join(s.state, 'theme')], { timeout: 5000 });
  assert.deepEqual(JSON.parse(stdout), empty);
});

test('live updates survive spaces, direct palette edits, light.mode edits and theme directory replacement', async t => {
  const s = await sandbox(t, 'omarchy host with spaces-');
  await s.theme();
  const host = s.start();
  await host.until(1);
  await s.theme();
  await delay(400);
  assert.equal(host.messages.length, 1, 'a write that changes no color is no theme change');
  await writeFile(join(s.state, 'theme/colors.toml'), 'background="#ffffff"\n');
  assert.equal((await host.until(2)).mode, 'light');
  await writeFile(join(s.state, 'theme/colors.toml'), 'background="#000000"\n');
  assert.equal((await host.until(3)).mode, 'dark');
  await writeFile(join(s.state, 'theme/light.mode'), '');
  assert.equal((await host.until(4)).mode, 'light');
  await mkdir(join(s.state, 'next-theme'));
  await writeFile(join(s.state, 'next-theme/colors.toml'), 'accent="#123456"\n');
  // A theme switch removes the files, then the directory, then moves the new
  // directory in. Each step can take time, and no empty palette goes out.
  await rm(join(s.state, 'theme/colors.toml'));
  await delay(400);
  await rm(join(s.state, 'theme'), { recursive: true });
  await delay(400);
  assert.ok(host.messages.every(message => Object.keys(message.colors).length), 'no palette without colors');
  await rename(join(s.state, 'next-theme'), join(s.state, 'theme'));
  assert.deepEqual((await host.until(5)).colors, { accent: '#123456' });
  // The next switch starts. The palette file goes first, and no empty palette
  // goes out. A directory that arrives can also go away again before the host
  // sends its palette.
  await rm(join(s.state, 'theme/colors.toml'));
  await delay(400);
  await rm(join(s.state, 'theme'), { recursive: true });
  await mkdir(join(s.state, 'next-theme'));
  await writeFile(join(s.state, 'next-theme/colors.toml'), 'accent="#abcdef"\n');
  await rename(join(s.state, 'next-theme'), join(s.state, 'theme'));
  await delay(50);
  await rename(join(s.state, 'theme'), join(s.state, 'old-theme'));
  await delay(400);
  assert.ok(host.messages.every(message => Object.keys(message.colors).length), 'no palette without colors');
  await host.close();
});

test('a host that starts with no theme directory waits for a theme, and a theme with no palette removes the colors', async t => {
  const s = await sandbox(t);
  await rm(join(s.state, 'theme'), { recursive: true });
  const host = s.start();
  await delay(400);
  assert.equal(host.messages.length, 0, 'no palette before a theme directory exists');
  // A program can also exchange the 2 directories. The last event for the name
  // theme is then the one of the directory that leaves. The exchange needs
  // coreutils 9.5 or later, and a temporary directory that supports it.
  for (const [count, text, expected, exchange] of [[1, 'accent="#123456"\n', { accent: '#123456' }], [2, null, {}],
    [3, 'accent="#654321"\n', { accent: '#654321' }, true], [4, null, {}, true]]) {
    await rm(join(s.state, exchange ? 'next-theme' : 'theme'), { recursive: true, force: true });
    await mkdir(join(s.state, 'next-theme'));
    if (text) await writeFile(join(s.state, 'next-theme/colors.toml'), text);
    if (exchange) await run('mv', ['--exchange', '-T', join(s.state, 'next-theme'), join(s.state, 'theme')]);
    else await rename(join(s.state, 'next-theme'), join(s.state, 'theme'));
    assert.deepEqual((await host.until(count)).colors, expected);
  }
  await host.close();
});

test('the end of the input and SIGTERM stop the host, which starts no other process', async t => {
  const s = await sandbox(t);
  await s.theme();
  for (const terminate of [false, true]) {
    const host = s.start();
    await host.until(1);
    assert.equal((await readFile(`/proc/${host.child.pid}/task/${host.child.pid}/children`, 'utf8')).trim(), '');
    if (terminate) {
      host.child.kill('SIGTERM');
      assert.deepEqual(await host.finished, [null, 'SIGTERM']);
    } else {
      await host.close();
    }
  }
});

test('the worker and native host keep the same fixed palette schema', async () => {
  const source = await readFile(new URL('../../../../default/chromium/extensions/theme-sync/policy.js', import.meta.url), 'utf8');
  const { default: vm } = await import('node:vm');
  const context = vm.createContext({ URL });
  vm.runInContext(source, context);
  const script = 'import runpy,json; print(json.dumps(runpy.run_path(__import__("sys").argv[1])["COLOR_KEYS"]))';
  const { stdout } = await run('/usr/bin/python3', ['-I', '-c', script, host]);
  assert.deepEqual(JSON.parse(stdout), JSON.parse(JSON.stringify(context.ThemeSyncPolicy.colorKeys)));
});

test('the host resolves the colors that omarchy-theme-color resolves: shipped themes, ANSI names, and a file that is not valid TOML', async t => {
  const directory = await mkdtemp(join(tmpdir(), 'omarchy-native-palette-'));
  t.after(() => rm(directory, { recursive: true, force: true }));
  const ansi = Array.from({ length: 16 }, (_, i) =>
    `color${i} = "#${(i * 17).toString(16).padStart(2, '0')}${(255 - i * 9).toString(16)}${(i * 7 + 16).toString(16)}"\n`).join('');
  // The desktop reads lines, so it accepts what a TOML parser refuses: a value
  // with no quotes, a key that occurs twice, and keys below a table header. It
  // ignores a line with a character that it refuses, and a last line that has
  // no newline. It drops a NUL byte and one "=" at the end of a value, and it
  // does not trim a no-break space. It has no cursor key, and it takes magenta
  // from purple and muted from dark_foreground. It keeps a value that is not a
  // hex color, which a page does not get. It makes a shade also from a color
  // that has no "#".
  const loose = [
    '# comment = "#ffffff"', '[colors]', 'background = \'#101112\' # inline "comment"', 'foreground = #e0e1e2',
    '  accent = "#203040"', '"red" = "#aa0000"', 'green="#00aa00"', 'green = "#00bb00"', 'yellow = "#cccc00"\r',
    'blue = "#0000cc"', 'blue = "#0000ff;"', 'purple = "#cc00cc"', 'cyan = "#00cc\0cc"', 'mode = light',
    'orange = #cc8800=', 'cursor = "#123456"', 'dark_foreground = "#808182"', 'bright_red = #ff0000\u00a0',
    'brown = "rgb(165, 42, 42)"', 'selection = "rgb(1, 2, 3)"', 'selection_background = "#445566"', 'green = 00bb00',
    'accent = "#ffffff"',
  ].join('\n');
  const themes = (await readdir(join(root, 'themes'))).map(name => join(root, 'themes', name));
  for (const [name, text] of [['ansi', ansi], ['loose', loose]]) {
    await mkdir(join(directory, name));
    await writeFile(join(directory, name, 'colors.toml'), text);
    themes.push(join(directory, name));
  }
  const script = 'import json,pathlib,runpy,sys; host=runpy.run_path(sys.argv[1]); ' +
    'print(json.dumps([[host["COLOR_KEYS"], host["palette_message"](pathlib.Path(path))] for path in sys.argv[2:]]))';
  const resolved = JSON.parse((await run('/usr/bin/python3', ['-I', '-c', script, host, ...themes])).stdout);
  for (const [index, theme] of themes.entries()) {
    const [keys, palette] = resolved[index];
    const { stdout } = await run(join(root, 'bin/omarchy-theme-color'), ['--file', join(theme, 'colors.toml'), '--all']);
    const desktop = Object.fromEntries(stdout.trimEnd().split('\n').map(line => line.split('\t')));
    assert.equal(palette.mode, desktop.mode === 'light' ? 'light' : 'dark', theme);
    const hex = keys.filter(key => /^#[0-9a-f]{6}$/i.test(desktop[key]));
    assert.equal(hex.length, theme.endsWith('loose') ? keys.length - 3 : keys.length, theme);
    assert.deepEqual(palette.colors, Object.fromEntries(hex.map(key => [key, desktop[key].toLowerCase()])), theme);
  }
});
