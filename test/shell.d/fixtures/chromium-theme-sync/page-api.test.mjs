import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import test from 'node:test';
import vm from 'node:vm';

const extension = new URL('../../../../default/chromium/extensions/theme-sync/', import.meta.url);
const scripts = Object.fromEntries(['policy.js', 'content.js', 'page-api.js'].map(name =>
  [name, readFileSync(new URL(name, extension), 'utf8')]));
const id = 'ppnnomfimbfcofidkfmghapellfbgklc';
const palette = { type: 'palette', mode: 'dark', name: 'private name', colors: {
  background: '#1a1b26', bright_green: '#9ece6a', broken: '#123456;color:red', api_token: 'synthetic-secret',
  accent: 'url(https://invalid.example/pixel)', red: '#abc',
} };
const light = { type: 'palette', mode: 'light', colors: { background: '#abcdef' } };
const plain = value => JSON.parse(JSON.stringify(value));

function styleDeclaration() {
  const values = new Map();
  const style = {
    get length() { return values.size; },
    setProperty(name, value) { values.set(name, value); index(); },
    removeProperty(name) { values.delete(name); index(); },
    getPropertyValue(name) { return values.get(name) ?? ''; },
    [Symbol.iterator]() { return values.keys(); },
  };
  function index() {
    for (const key of Object.keys(style)) if (/^\d+$/.test(key)) delete style[key];
    [...values.keys()].forEach((name, i) => { style[i] = name; });
  }
  return style;
}

function element() {
  const removed = [];
  return { style: styleDeclaration(), dataset: {}, removed, removeAttribute: name => removed.push(name) };
}

function page({ noRoot = false, existingApi, prerendering = false } = {}) {
  const document = new EventTarget();
  let root = element();
  document.documentElement = noRoot ? null : root;
  document.prerendering = prerendering;
  const window = existingApi ? { omarchy: existingApi } : {};
  const requests = [], pending = [], listeners = [], injections = [], observers = [];
  // The browser keeps one copy of a listener, however often a script adds it.
  const shows = new Set(), activations = new Set();
  const listen = document.addEventListener.bind(document);
  document.addEventListener = (type, listener) => {
    if (type === 'prerenderingchange') activations.add(listener);
    else listen(type, listener);
  };
  const timers = new Map();
  let now = 0, timerId = 0, held = false;
  // The page changes a node: each observer that watches this change runs, as in the browser.
  class MutationObserver {
    constructor(callback) { this.callback = callback; this.targets = new Map(); observers.push(this); }
    observe(target, options) { this.targets.set(target, options); }
    disconnect() { this.targets.clear(); }
    watches(node, attribute) {
      const options = this.targets.get(node);
      if (!options) return false;
      if (attribute === undefined) return Boolean(options.childList);
      return Boolean(options.attributes) && (!options.attributeFilter || options.attributeFilter.includes(attribute));
    }
  }
  const runtime = {
    id,
    onMessage: { addListener: listener => listeners.push(listener) },
    sendMessage: (message, callback) => {
      requests.push(plain(message));
      if (message.type === 'omarchy-get-palette') pending.push(callback);
      // The worker injects the page API later, never inside this call.
      if (message.type === 'omarchy-enable-api') injections.push(callback);
    },
  };
  const globals = { Event, CustomEvent, document, URL };
  const main = vm.createContext({ ...globals, window });
  const isolated = vm.createContext({ ...globals, MutationObserver, chrome: { runtime },
    performance: { now: () => now },
    setTimeout: (callback, delay) => { timers.set(++timerId, { callback, at: now + delay }); return timerId; },
    clearTimeout: timer => { timers.delete(timer); },
    addEventListener: (type, listener) => { if (type === 'pageshow') shows.add(listener); } });
  vm.runInContext(scripts['policy.js'], isolated);
  vm.runInContext(scripts['content.js'], isolated);
  const p = {
    window, document, requests, pending, main,
    get root() { return root; },
    get api() { return window.omarchy; },
    // The worker runs the injections that the content script asked for.
    inject() {
      for (const callback of injections.splice(0)) {
        vm.runInContext(scripts['page-api.js'], main);
        callback(true);
      }
    },
    // Hold the injections until the next call of inject().
    hold() { held = true; },
    settle() { if (!held) p.inject(); },
    reply(value = palette, index = 0) { pending.splice(index, 1)[0](value); p.settle(); },
    broadcast(sender = { id }) { listeners.forEach(listener => listener({ type: 'omarchy-palette', palette }, sender)); },
    clear() { listeners.forEach(listener => listener({ type: 'omarchy-clear-palette' }, { id })); },
    show(persisted, isTrusted = true) { shows.forEach(listener => listener({ persisted, isTrusted })); },
    activate(isTrusted = true) { activations.forEach(listener => listener({ isTrusted })); },
    injectAgain() { vm.runInContext(scripts['policy.js'], isolated); vm.runInContext(scripts['content.js'], isolated); },
    // The page changed an attribute of a node, or the children of the document.
    changed(node = root, attribute = 'style') {
      const change = node === document ? undefined : attribute;
      observers.forEach(observer => { if (observer.watches(node, change)) observer.callback([], observer); });
      p.settle();
    },
    // What a client-side router does when it replaces the attributes of the root element.
    wipe() {
      for (const name of [...root.style]) root.style.removeProperty(name);
      for (const name of Object.keys(root.dataset)) delete root.dataset[name];
      p.changed();
    },
    // The page takes the root element out of the document.
    detach() {
      document.documentElement = null;
      p.changed(document);
      return root;
    },
    // The page puts a new root element into the document.
    attach() {
      root = element();
      document.documentElement = root;
      p.changed(document);
    },
    // The page puts a copy of the root element in its place, as cloneNode() makes one.
    replace() {
      const copy = element();
      for (const name of root.style) copy.style.setProperty(name, root.style.getPropertyValue(name));
      Object.assign(copy.dataset, root.dataset);
      root = copy;
      document.documentElement = root;
      p.changed(document);
    },
    // document.open() removes each listener of the document and its window, and the root element.
    open() {
      shows.clear();
      activations.clear();
      return p.detach();
    },
    // Time passes in a hidden tab, where the browser holds the timers of the page.
    sleep(milliseconds) { now += milliseconds; },
    advance(milliseconds) {
      now += milliseconds;
      for (const [timer, { callback, at }] of [...timers]) {
        if (at <= now) { timers.delete(timer); callback(); }
      }
      p.settle();
    },
    // The user removed, turned off or reloaded the extension. The script stays in the page.
    orphan() { runtime.id = undefined; },
  };
  return p;
}

test('unapproved documents receive no API, attributes, colors or page-to-worker bridge', () => {
  const p = page();
  p.root.style.setProperty('--omarchy-background', '#123456');
  p.reply(null);
  assert.equal(p.api, undefined);
  assert.deepEqual(p.root.dataset, {});
  assert.deepEqual(p.root.removed, []);
  assert.equal(p.root.style.getPropertyValue('--omarchy-background'), '#123456', 'does not erase a site-owned fallback');
  vm.runInContext(scripts['page-api.js'], p.main);
  assert.equal(p.api, undefined, 'main-world script itself also refuses an unapproved DOM');
  for (const type of ['__omarchy_request', 'omarchy-get-palette']) {
    p.document.dispatchEvent(new CustomEvent(type, { detail: JSON.stringify({ kind: 'install', name: 'unsafe' }) }));
  }
  assert.deepEqual(p.requests, [{ type: 'omarchy-get-palette' }]);
});

test('authorized delivery exports only fixed validated colors and mode, never a theme name', () => {
  const p = page();
  p.reply();
  assert.equal(p.api.theme, null);
  assert.equal(p.api.mode, 'dark');
  assert.deepEqual(p.root.dataset, { omarchyMode: 'dark', omarchySharing: 'true' });
  assert.deepEqual(plain(p.api.colors()), { background: '#1a1b26', bright_green: '#9ece6a' });
  assert.equal(p.api.color('bright-green'), '#9ece6a');
  for (const key of ['api_token', 'broken', 'accent', 'red', 'missing', '__proto__', 'toString', 'constructor']) {
    assert.equal(p.api.color(key), null, key);
  }
  assert.ok(Object.isFrozen(p.api));
  assert.equal(Object.getPrototypeOf(p.api.colors()), null);
});

test('theme changes preserve the API, remove vanished colors and notify frozen snapshots once', () => {
  const p = page();
  p.reply();
  const api = p.api;
  const seen = [];
  const stop = api.onChange(value => seen.push(value));
  p.broadcast();
  // The new palette has a key of the old one, with a new value: a theme switch.
  p.reply(light);
  assert.equal(p.api, api);
  assert.equal(p.api.mode, 'light');
  assert.deepEqual(plain(p.api.colors()), { background: '#abcdef' });
  assert.equal(seen.length, 1);
  assert.ok(Object.isFrozen(seen[0]));
  stop();
  p.broadcast();
  p.reply(palette);
  assert.equal(seen.length, 1);
});

test('revocation removes API, attributes and colors and prevents delayed reads from republishing', () => {
  const p = page();
  p.reply();
  p.broadcast();
  p.clear();
  p.reply(palette);
  assert.equal(p.api, undefined);
  assert.equal(p.root.style.length, 0);
  assert.deepEqual(p.root.dataset, {});
  assert.deepEqual(p.root.removed, ['style'], 'no empty style attribute stays');
  // A page that changes the root later gets nothing back.
  p.changed();
  p.advance(1000);
  assert.equal(p.root.style.length, 0);
  // An old broadcast does not itself authorize anything: it must ask again.
  p.broadcast();
  assert.equal(p.api, undefined);
  p.reply(null);
  assert.equal(p.api, undefined);
  const styled = page();
  styled.root.style.setProperty('color', 'red');
  styled.reply();
  assert.deepEqual(plain(styled.api.colors()), { background: '#1a1b26', bright_green: '#9ece6a' });
  styled.clear();
  assert.deepEqual([...styled.root.style], ['color'], 'the inline style of the site stays');
  assert.deepEqual(styled.root.removed, []);
});

test('a root that the page rewrites gets the same palette again, with no event and at most once per second', () => {
  const p = page();
  p.reply();
  const background = () => p.root.style.getPropertyValue('--omarchy-background');
  const requests = p.requests.length;
  let events = 0;
  p.document.addEventListener('omarchythemechange', () => events++);
  p.wipe();
  assert.equal(background(), '#1a1b26');
  assert.deepEqual(p.root.dataset, { omarchyMode: 'dark', omarchySharing: 'true' });
  // A page that removes the palette each time cannot make a loop.
  p.wipe();
  p.advance(999);
  assert.equal(p.root.style.length, 0, 'the next write waits for the end of the second');
  p.advance(1);
  assert.equal(background(), '#1a1b26');
  p.advance(1000);
  p.wipe();
  assert.equal(background(), '#1a1b26', 'the wait starts again at each write');
  // One attribute that is gone comes back with no other change.
  p.advance(1000);
  delete p.root.dataset.omarchySharing;
  p.changed(p.root, 'data-omarchy-sharing');
  assert.equal(p.root.dataset.omarchySharing, 'true');
  // A value that the page changed stays while no part is gone.
  p.advance(1000);
  p.root.style.setProperty('--omarchy-background', '#000000');
  p.changed();
  assert.equal(background(), '#000000');
  assert.equal(events, 0, 'for the page, the palette did not change');
  assert.ok(p.requests.slice(requests).every(message => message.type === 'omarchy-enable-api'), 'no new palette request');
  assert.equal(p.api.mode, 'dark');
});

test('the page API arrives when the page removed the sharing attribute before the injection', () => {
  const p = page();
  // The page removes the attribute 2 times before the worker injects the API.
  p.hold();
  p.reply();
  p.wipe();
  p.wipe();
  p.inject();
  assert.equal(p.api, undefined, 'the API does not install itself on a root with no attribute');
  p.advance(1000);
  p.inject();
  assert.equal(p.api.mode, 'dark');
});

test('a notice that brings the same palette is no change for the page', () => {
  const p = page();
  p.reply();
  const requests = p.requests.length;
  let events = 0;
  p.document.addEventListener('omarchythemechange', () => events++);
  p.broadcast();
  p.reply();
  // A page that removes a part of the palette each time gets no signal too. A
  // notice comes after each change of the approvals, also for a different site.
  for (let i = 0; i < 2; i++) {
    p.root.style.removeProperty('--omarchy-background');
    p.changed();
  }
  p.broadcast();
  p.reply();
  assert.equal(p.root.style.getPropertyValue('--omarchy-background'), '', 'the next write waits for the end of the second');
  assert.equal(events, 0);
  assert.deepEqual(p.requests.slice(requests), [{ type: 'omarchy-get-palette' }, { type: 'omarchy-get-palette' }],
    'the API is not injected again');
  // A notice that comes after the end of the second does not make the write.
  // The time of that write would tell the page the time of the notice.
  p.sleep(1000);
  p.broadcast();
  p.reply();
  assert.equal(p.root.style.getPropertyValue('--omarchy-background'), '', 'the write waits for its timer');
  p.advance(0);
  assert.equal(p.root.style.getPropertyValue('--omarchy-background'), '#1a1b26');
});

test('a copy of the root element that the page puts in its place gets the palette again, and a stop cleans it', () => {
  const p = page();
  p.reply();
  // The write to a copy can wait for the end of its second.
  p.wipe();
  p.replace();
  p.advance(1000);
  p.root.style.removeProperty('--omarchy-background');
  p.changed();
  p.advance(1000);
  assert.equal(p.root.style.getPropertyValue('--omarchy-background'), '#1a1b26', 'the script watches the copy');
  // A stop arrives before the write to the next copy.
  p.replace();
  p.clear();
  assert.deepEqual([p.root.dataset, p.root.style.length, p.api], [{}, 0, undefined]);
});

test('a stop keeps the values of a root element that the page made', () => {
  const p = page();
  p.reply();
  // The write to the new root element waits for the end of its second.
  p.wipe();
  p.attach();
  p.root.style.setProperty('--omarchy-background', '#123456');
  p.clear();
  assert.equal(p.root.style.getPropertyValue('--omarchy-background'), '#123456');
});

test('a script whose extension is gone writes nothing and asks for nothing', () => {
  const p = page();
  p.reply();
  p.orphan();
  p.wipe();
  assert.equal(p.root.style.length, 0, 'a stop in the new extension stays a stop');
  p.show(true);
  assert.equal(p.pending.length, 0);
});

test('a page listener that is older than the API sees the API arrive, and sees it gone after a revocation', () => {
  const p = page();
  const seen = [];
  p.document.addEventListener('omarchythemechange', () => seen.push(p.api !== undefined));
  p.reply();
  assert.equal(seen.at(-1), true);
  p.clear();
  assert.equal(seen.at(-1), false);
});

test('a document that returns from the back/forward cache or leaves prerendering asks again, so a revoked page clears', () => {
  const p = page({ prerendering: true });
  p.reply();
  p.show(false);
  assert.equal(p.pending.length, 0, 'a first show does not ask again');
  p.show(true, false);
  p.activate(false);
  assert.equal(p.pending.length, 0, 'an event that the page made does not reach the worker');
  p.activate();
  p.reply();
  // The revocation came while the document was in the cache, so it got no clear message.
  p.show(true);
  p.reply(null);
  assert.equal(p.api, undefined);
  assert.deepEqual(p.root.dataset, {});
});

test('document.open() removes the listeners and the root element, and the script puts both back', () => {
  const p = page();
  p.reply();
  const old = p.open();
  p.attach();
  assert.equal(p.root.style.getPropertyValue('--omarchy-background'), '#1a1b26');
  assert.deepEqual([old.dataset, old.style.length], [{}, 0], 'the root element that the page removed does not keep the palette');
  p.show(true);
  assert.equal(p.pending.length, 1, 'the document still asks when it returns from the cache');
  // A document that lost its listeners after a stop asks again too.
  p.reply(null);
  p.open();
  p.attach();
  p.show(true);
  assert.equal(p.pending.length, 1);
});

test('out-of-order snapshots cannot overwrite a newer palette', () => {
  const p = page();
  p.broadcast();
  p.reply(light, 1);
  p.reply(palette);
  assert.deepEqual(plain(p.api.colors()), { background: '#abcdef' });
});

test('a palette that arrives before the root element waits for it, and a revocation cancels the wait', () => {
  const p = page({ noRoot: true });
  p.reply();
  assert.equal(p.api, undefined);
  p.attach();
  assert.equal(p.api.mode, 'dark');
  const revoked = page({ noRoot: true });
  revoked.reply();
  revoked.clear();
  revoked.attach();
  assert.equal(revoked.api, undefined);
  assert.deepEqual(revoked.root.dataset, {});
  const late = page({ noRoot: true });
  late.reply();
  late.broadcast();
  late.reply(light);
  late.attach();
  assert.equal(late.api.mode, 'light', 'the palette that waited for the root does not replace a newer one');
});

test('a palette change or a stop while the document has no root element still reaches the page', () => {
  const p = page();
  p.reply();
  let events = 0;
  p.document.addEventListener('omarchythemechange', () => events++);
  p.detach();
  p.broadcast();
  p.reply(light);
  assert.equal(events, 0);
  p.attach();
  assert.deepEqual([events, p.api.mode], [1, 'light'], 'the new palette is an event when the root element arrives');
  const old = p.detach();
  p.clear();
  assert.deepEqual([old.dataset, old.style.length], [{}, 0], 'a root element outside the document does not keep the palette');
  assert.equal(p.api, undefined);
});

test('forged messages are ignored and repeated injection does not duplicate listeners', () => {
  const p = page();
  p.broadcast({ id: 'another-extension' });
  p.broadcast({ id, tab: { id: 123 } });
  assert.equal(p.pending.length, 1);
  p.injectAgain();
  assert.equal(p.pending.length, 1);
  p.reply();
  p.broadcast();
  assert.equal(p.pending.length, 1);
});

test('the API has no theme write methods and does not replace a site-owned window.omarchy', () => {
  const p = page();
  p.reply();
  assert.deepEqual(Object.keys(p.api).sort(), ['color', 'colors', 'mode', 'onChange', 'theme']);
  for (const method of ['setTheme', 'installTheme', 'canSetTheme']) assert.equal(p.api[method], undefined);
  const own = { site: true };
  const existing = page({ existingApi: own });
  existing.reply();
  existing.clear();
  assert.equal(existing.api, own);
});
