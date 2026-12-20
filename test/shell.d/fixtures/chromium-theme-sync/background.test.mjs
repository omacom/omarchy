import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import test from 'node:test';
import vm from 'node:vm';

const extension = new URL('../../../../default/chromium/extensions/theme-sync/', import.meta.url);
const manifest = JSON.parse(readFileSync(new URL('manifest.json', extension), 'utf8'));
const source = readFileSync(new URL(manifest.background.service_worker, extension), 'utf8');
const policySource = readFileSync(new URL('policy.js', extension), 'utf8');
const id = 'ppnnomfimbfcofidkfmghapellfbgklc';
const origin = 'https://approved.example';
const match = `${origin}:443/*`;
const palette = { type: 'palette', mode: 'dark', colors: { background: '#112233', accent: '#445566' } };
const sender = { id, url: `${origin}/page`, origin, frameId: 0, documentId: 'document-1', tab: { id: 1, incognito: false } };
// The sender of the top document at a URL, in tab 1 unless `tab` says otherwise.
const from = (url, tab = 1) => ({ ...sender, url, origin: new URL(url).origin, tab: { id: tab, incognito: false } });
const SHARE_TITLE = 'Share desktop colors with this site';
const STOP_TITLE = 'Stop sharing desktop colors with this site';
const plain = value => JSON.parse(JSON.stringify(value));
const flush = () => new Promise(setImmediate);

function event() {
  const listeners = [];
  return { addListener: listener => listeners.push(listener), emit: (...args) => listeners.map(listener => listener(...args)) };
}

async function worker({ approved = [], grants = [], stored = {}, tabs, alarms = new Map() } = {}) {
  const storage = { ...stored, approvedOrigins: [...approved] };
  const permissions = new Set(grants);
  const ports = [], sent = [], executions = [], registrations = [], posts = [], requests = [], saves = [];
  const onMessage = event(), onAction = event(), onRemoved = event(), onAlarm = event(), onMenu = event();
  const onStartup = event();
  const badges = new Map(), titles = new Map();
  const availableTabs = tabs || [
    { id: 1, url: `${origin}/page` }, { id: 2, url: 'https://unapproved.example/' },
    { id: 3, url: `${origin}/private`, incognito: true }, { id: 4 },
  ];
  let accessLevel, gesture = false, connectError = false, permissionAccepted = true, queryGate = null;
  let storageError = false;
  const context = vm.createContext({ URL,
    // Reconnection must not depend on an in-memory timer or network API.
    setTimeout: () => { throw new Error('worker-lifetime timers are not durable'); },
    chrome: {
      runtime: {
        id, onMessage, onStartup, onInstalled: event(),
        connectNative: name => {
          if (connectError) throw new Error('native host unavailable');
          const port = { name, onMessage: event(), onDisconnect: event(), disconnected: false,
            postMessage: message => posts.push(message), disconnect() { this.disconnected = true; } };
          ports.push(port);
          return port;
        },
      },
      storage: { local: {
        get: async key => ({ [key]: storage[key] }),
        set: async items => {
          if (storageError) throw new Error('storage unavailable');
          Object.assign(storage, plain(items));
          if (items.approvedOrigins) saves.forEach(listener => listener(plain(items.approvedOrigins)));
        },
        remove: async key => { delete storage[key]; },
        setAccessLevel: async value => { accessLevel = value.accessLevel; },
      } },
      permissions: {
        onRemoved,
        contains: async query => query.origins.every(origin => permissions.has(origin)),
        request: async query => {
          assert.ok(gesture, 'browser permission requested synchronously inside the toolbar gesture');
          requests.push(plain(query));
          if (permissionAccepted) query.origins.forEach(origin => permissions.add(origin));
          return permissionAccepted;
        },
        remove: async query => {
          query.origins.forEach(origin => permissions.delete(origin));
          onRemoved.emit(query);
          return true;
        },
      },
      tabs: {
        query: async () => { await queryGate; return availableTabs; },
        get: async tabId => {
          const tab = availableTabs.find(value => value.id === tabId);
          if (!tab) throw new Error(`No tab with id: ${tabId}`);
          return tab;
        },
        sendMessage: async (tabId, message, target) => { sent.push(plain({ tabId, message, target })); },
      },
      scripting: {
        unregisterContentScripts: async () => { registrations.length = 0; },
        registerContentScripts: async scripts => { registrations.push(...plain(scripts)); },
        executeScript: async script => { executions.push(plain(script)); },
      },
      action: { onClicked: onAction,
        setBadgeText: async value => { badges.set(value.tabId, value.text); },
        setTitle: async value => { titles.set(value.tabId, value.title); },
        // A tab with no title of its own has the title of the manifest.
        getTitle: async value => titles.get(value.tabId) ?? manifest.action.default_title },
      contextMenus: { onClicked: onMenu, removeAll: async () => {}, create: () => {} },
      alarms: {
        onAlarm,
        get: async name => alarms.get(name),
        create: async (name, configuration) => { alarms.set(name, plain(configuration)); },
        clear: async name => alarms.delete(name),
      },
    },
  });
  context.importScripts = file => { assert.equal(file, 'policy.js'); vm.runInContext(policySource, context); };
  vm.runInContext(source, context);
  async function idle() {
    await vm.runInContext('Promise.all([ready, changes])', context);
    await flush();
    await vm.runInContext('changes', context);
    await flush();
  }
  await idle();
  return {
    storage, permissions, ports, sent, executions, registrations, posts, requests, alarms, badges, titles,
    accessLevel: () => accessLevel,
    port: () => ports.at(-1), idle,
    async message(message, from = sender) {
      return new Promise(resolve => {
        const claimed = onMessage.emit(message, from, resolve);
        if (claimed.every(value => !value)) resolve(undefined);
      });
    },
    async click(tab = { id: 1, url: `${origin}/page` }) {
      this.press(tab);
      await idle();
    },
    press(tab) {
      gesture = true;
      onAction.emit(tab);
      gesture = false;
    },
    // Hold every chrome.tabs.query call until the returned function is called.
    holdTabs() {
      let release;
      queryGate = new Promise(resolve => { release = resolve; });
      return () => { queryGate = null; release(); };
    },
    async revoke(pattern = match) { permissions.delete(pattern); onRemoved.emit({ origins: [pattern] }); await idle(); },
    async stopAll() { onMenu.emit({ menuItemId: 'omarchy-theme-sync-stop-all' }); await idle(); },
    async startup() { onStartup.emit(); await idle(); },
    async alarm() {
      const name = 'omarchy-theme-sync-reconnect';
      onAlarm.emit({ name, ...alarms.get(name) });
      await idle();
    },
    failConnect(value = true) { connectError = value; },
    failStorage(value = true) { storageError = value; },
    // Call the listener with each set of approvals that the worker stores.
    onSave(listener) { saves.push(listener); },
    denyPermission() { permissionAccepted = false; },
  };
}

test('first install is private: no content scripts, native process, or historical palette delivery', async () => {
  const w = await worker({ stored: { palette: { ...palette, name: 'private old name' } } });
  assert.equal(w.ports.length, 0);
  assert.equal(w.registrations.length, 0);
  assert.equal(w.storage.palette, undefined);
  assert.equal(w.accessLevel(), 'TRUSTED_CONTEXTS');
  assert.equal(await w.message({ type: 'omarchy-get-palette' }), null);
  assert.equal(await w.message({ type: 'omarchy-approve-origin', origin }), undefined);
  assert.deepEqual(w.storage.approvedOrigins, []);
  assert.ok(w.sent.every(({ message }) => message.type === 'omarchy-clear-palette'));
  await w.startup();
  assert.equal(w.ports.length, 0, 'a browser start with no approved site starts no native host');
});

test('only an accepted browser-toolbar gesture authorizes the exact origin', async () => {
  const w = await worker();
  await w.click();
  assert.deepEqual(w.storage.approvedOrigins, [origin]);
  assert.equal(w.ports.length, 1);
  assert.deepEqual(w.registrations[0], { id: 'omarchy-theme-sync', matches: [match], js: ['policy.js', 'content.js'],
    runAt: 'document_start', allFrames: false, persistAcrossSessions: true });
  assert.deepEqual(w.executions, [{ target: { tabId: 1, frameIds: [0] }, injectImmediately: true, files: ['policy.js', 'content.js'] }]);
  assert.equal(w.titles.get(1), STOP_TITLE, 'the next click on this tab stops the share');
  const denied = await worker();
  denied.denyPermission();
  await denied.click();
  assert.deepEqual(denied.storage.approvedOrigins, []);
  assert.equal(denied.ports.length, 0);
});

test('the browser permission and the content script cover one origin with its port, not the host', async () => {
  // A pattern with no port covers each port of the host, so the port is always there.
  for (const [url, pattern] of [
    ['https://approved.example/page', 'https://approved.example:443/*'],
    ['http://approved.example/', 'http://approved.example:80/*'],
    ['http://localhost:3000/app?a=b#c', 'http://localhost:3000/*'],
    ['https://[::1]:8443/', 'https://[::1]:8443/*'],
  ]) {
    const w = await worker({ tabs: [{ id: 1, url }] });
    await w.click({ id: 1, url });
    assert.deepEqual(w.requests, [{ origins: [pattern] }], url);
    assert.deepEqual(w.registrations[0].matches, [pattern], url);
    assert.deepEqual([...w.permissions], [pattern], url);
  }
  // A `*` in the host name makes the pattern cover more than one host.
  for (const url of ['http://*/', 'https://*.approved.example/', 'http://a*b.example:8080/']) {
    const w = await worker({ tabs: [{ id: 1, url }] });
    await w.click({ id: 1, url });
    assert.deepEqual(w.requests, [], url);
  }
});

test('a grant alone, another port, a frame, a sandboxed document, a forged sender or a private tab gets no palette or API', async () => {
  const w = await worker({ approved: [origin], grants: [match] });
  w.port().onMessage.emit({ ...palette, name: 'private', colors: { ...palette.colors, api_token: 'synthetic', client_id: '#ffffff' } });
  await w.idle();
  const reads = w.sent.filter(({ message }) => message.type === 'omarchy-palette');
  assert.deepEqual(reads.map(value => value.tabId), [1]);
  assert.deepEqual(reads[0].message, { type: 'omarchy-palette' }, 'the notice carries no palette');
  assert.deepEqual(reads[0].target, { frameId: 0 });
  assert.equal(w.storage.palette, undefined, 'a fresh palette never goes to disk');
  assert.deepEqual(plain(await w.message({ type: 'omarchy-get-palette' })), palette);
  w.executions.length = 0;
  for (const other of [
    { ...sender, frameId: 1 }, from('https://unapproved.example/'),
    from('https://approved.example:8443/'), from('http://approved.example/'), { ...sender, id: 'another-extension' },
    { ...sender, documentId: undefined }, { ...sender, tab: { id: 1, incognito: true } },
    // A document that the site put in a sandbox has an origin of its own.
    { ...sender, origin: 'null' }, { ...sender, origin: undefined },
  ]) {
    assert.equal(await w.message({ type: 'omarchy-get-palette' }, other), null);
    assert.equal(await w.message({ type: 'omarchy-enable-api' }, other), null);
  }
  assert.deepEqual(w.executions, []);
  // The browser grant is the authority. An approval gives nothing without it.
  w.permissions.delete(match);
  assert.equal(await w.message({ type: 'omarchy-get-palette' }), null);
  const permissionOnly = await worker({ grants: [match] });
  assert.equal(await permissionOnly.message({ type: 'omarchy-get-palette' }), null);
});

test('main-world injection is bound to the approved document, not a later navigation', async () => {
  const w = await worker({ approved: [origin], grants: [match] });
  w.port().onMessage.emit(palette);
  await w.idle();
  w.executions.length = 0;
  assert.equal(await w.message({ type: 'omarchy-enable-api' }), true);
  assert.deepEqual(w.executions, [{ target: { tabId: 1, documentIds: ['document-1'] }, world: 'MAIN',
    injectImmediately: true, files: ['page-api.js'] }]);
});

test('a stop on one port does not stop another approved origin on the same host', async () => {
  const first = 'https://approved.example:8443';
  const second = 'https://approved.example:9443';
  const w = await worker({ approved: [first, second], grants: [`${first}/*`, `${second}/*`], tabs: [
    {id: 1, url: `${first}/`}, {id: 2, url: `${second}/`},
  ] });
  w.port().onMessage.emit(palette);
  await w.idle();
  await w.message({type: 'omarchy-get-palette'}, from(`${first}/`));
  await w.idle();
  await w.click({id: 1, url: `${first}/`});
  assert.deepEqual(w.storage.approvedOrigins, [second]);
  assert.deepEqual([...w.permissions], [`${second}/*`]);
  assert.equal(w.port().disconnected, false);
  assert.equal(await w.message({type: 'omarchy-get-palette'}, from(`${first}/`)), null);
  assert.deepEqual(plain(await w.message({type: 'omarchy-get-palette'}, from(`${second}/`, 2))), palette);
});

test('a palette that arrives during a revocation does not cancel the cleanup of the revoked page', async () => {
  const first = 'https://approved.example:8443';
  const second = 'https://approved.example:9443';
  const w = await worker({ approved: [first, second], grants: [`${first}/*`, `${second}/*`], tabs: [
    {id: 1, url: `${first}/`}, {id: 2, url: `${second}/`},
  ] });
  w.port().onMessage.emit(palette);
  await w.idle();
  for (const [site, tab] of [[first, 1], [second, 2]]) await w.message({type: 'omarchy-get-palette'}, from(`${site}/`, tab));
  await w.idle();
  assert.deepEqual([w.badges.get(1), w.badges.get(2)], ['ON', 'ON']);
  w.sent.length = 0;
  const release = w.holdTabs();
  w.press({id: 1, url: `${first}/`});
  await flush();
  w.port().onMessage.emit({ ...palette, mode: 'light' });
  await flush();
  release();
  await w.idle();
  const cleared = w.sent.filter(({message}) => message.type === 'omarchy-clear-palette').map(value => value.tabId);
  assert.deepEqual(cleared, [1], 'only the revoked page is cleared');
  assert.deepEqual([w.badges.get(1), w.titles.get(1)], ['', SHARE_TITLE]);
  assert.deepEqual([w.badges.get(2), w.titles.get(2)], ['ON', STOP_TITLE]);
});

test('an approval whose browser grant is gone does not return when the site is granted again', async () => {
  const stale = await worker({ approved: [origin] });
  // The grant returns from the browser settings, with no toolbar gesture.
  const w = await worker({ approved: stale.storage.approvedOrigins, grants: [match] });
  assert.equal(w.ports.length, 0);
  assert.equal(await w.message({ type: 'omarchy-get-palette' }), null);
});

test('the toolbar shows the approval again when an approved document asks for the palette', async () => {
  const w = await worker({ approved: [origin], grants: [match] });
  await w.message({type: 'omarchy-get-palette'});
  await w.idle();
  assert.deepEqual([w.badges.get(1), w.titles.get(1)], ['', STOP_TITLE], 'no badge before the page has a palette');
  w.port().onMessage.emit(palette);
  await w.idle();
  assert.equal(w.badges.get(1), '', 'the badge waits for the page to ask');
  // The browser resets the badge and the title of a tab on each navigation.
  w.badges.clear();
  w.titles.clear();
  await w.message({type: 'omarchy-get-palette'});
  await w.idle();
  assert.deepEqual([w.badges.get(1), w.titles.get(1)], ['ON', STOP_TITLE]);
});

test('a reply to a document that the tab left does not mark the next site as shared', async () => {
  // The approved document asked, then the tab went to a site that is not approved.
  const w = await worker({ approved: [origin], grants: [match], tabs: [{ id: 1, url: 'https://unapproved.example/' }] });
  w.port().onMessage.emit(palette);
  await w.idle();
  await w.message({type: 'omarchy-get-palette'});
  await w.idle();
  assert.deepEqual([w.badges.get(1), w.titles.get(1)], ['', SHARE_TITLE]);
});

test('revocation clears pages, approval state, scripts, native port and reconnect alarms', async () => {
  for (const revoke of ['click', 'revoke', 'stopAll']) {
    const w = await worker({ approved: [origin], grants: [match] });
    const port = w.port();
    port.onMessage.emit(palette);
    await w.idle();
    await w.message({ type: 'omarchy-get-palette' });
    await w.idle();
    // The alarm of a host that did not start the first time is still there.
    w.alarms.set('omarchy-theme-sync-reconnect', { delayInMinutes: 1, periodInMinutes: 1 });
    w.sent.length = 0;
    await w[revoke]();
    assert.deepEqual(w.storage.approvedOrigins, [], revoke);
    assert.equal(w.registrations.length, 0);
    assert.equal(port.disconnected, true);
    assert.equal(w.permissions.has(match), false, 'the browser grant goes too');
    assert.equal(w.alarms.size, 0);
    assert.equal(await w.message({ type: 'omarchy-get-palette' }), null);
    assert.ok(w.sent.length > 0 && w.sent.every(({message}) => message.type === 'omarchy-clear-palette'));
  }
});

test('reconnect uses a worker-independent alarm; disconnect immediately invalidates the palette', async () => {
  const w = await worker({ approved: [origin], grants: [match] });
  // A host that cannot start closes the port before a palette. No page has a palette then.
  w.sent.length = 0;
  w.port().onDisconnect.emit();
  await w.idle();
  assert.deepEqual(w.sent, [], 'a host that cannot start sends no message to the tabs');
  assert.deepEqual([...w.alarms.values()], [{ delayInMinutes: 0.5, periodInMinutes: 0.5 }]);
  await w.alarm();
  assert.equal(w.ports.length, 2, 'the alarm connects again');
  w.port().onMessage.emit(palette);
  await w.idle();
  w.sent.length = 0;
  w.port().onDisconnect.emit();
  await w.idle();
  assert.deepEqual(w.sent.map(({ tabId, message }) => [tabId, message.type]), [[1, 'omarchy-clear-palette'],
    [2, 'omarchy-clear-palette'], [3, 'omarchy-clear-palette'], [4, 'omarchy-clear-palette']], 'no page keeps the palette');
  assert.equal(await w.message({ type: 'omarchy-get-palette' }), null);
  assert.deepEqual([...w.alarms.values()], [{ delayInMinutes: 1, periodInMinutes: 1 }],
    'a host that sends a palette and then exits keeps the wait that it had');
  w.failConnect();
  for (const minutes of [2, 4, 8, 16, 30, 30]) {
    await w.alarm();
    assert.deepEqual([...w.alarms.values()], [{ delayInMinutes: minutes, periodInMinutes: minutes }]);
  }
  // The browser-owned alarm survives discarding this vm/worker entirely.
  const restarted = await worker({ approved: [origin], grants: [match], alarms: w.alarms });
  restarted.port().onMessage.emit(palette);
  await restarted.idle();
  assert.equal(restarted.alarms.size, 1, 'the alarm stays until one of its ticks finds a palette');
  await restarted.alarm();
  assert.equal(restarted.alarms.size, 0);
  assert.equal(restarted.ports.length, 1, 'a tick that finds a palette starts no host');
  assert.deepEqual(plain(await restarted.message({ type: 'omarchy-get-palette' })), palette);
  assert.equal(restarted.posts.length, 0, 'never sends native messages');
});

test('neither native failures nor invalid messages publish arbitrary or stale data', async () => {
  const w = await worker({ approved: [origin], grants: [match] });
  w.sent.length = 0;
  for (const message of [null, {}, { ...palette, mode: 'private-mode' }, { type: 'install-theme' }]) w.port().onMessage.emit(message);
  await w.idle();
  assert.equal(w.sent.length, 0);
  for (const type of ['omarchy-set-theme', 'omarchy-install-theme', 'omarchy-can-set-theme']) {
    assert.equal(await w.message({ type }), undefined);
  }
  assert.equal(w.posts.length, 0);
});

test('file, browser-internal and incognito toolbar clicks cannot approve sharing', async () => {
  const w = await worker();
  // A permission pattern also covers the host name with a dot at its end.
  for (const tab of [{ url: 'file:///tmp/site.html' }, { url: 'chrome://extensions/' },
    { url: `${origin}/`, incognito: true }, { url: 'https://user:pass@approved.example/' },
    { url: 'https://approved.example./' }]) await w.click({ id: 1, ...tab });
  assert.deepEqual(w.requests, []);
  assert.deepEqual(w.storage.approvedOrigins, []);
});

test('a click under the share title of an approved site shows the approval and keeps it', async () => {
  // An error page of the browser and a sandboxed document have no script that asks for the palette.
  const w = await worker({ approved: [origin], grants: [match] });
  await w.click();
  assert.deepEqual([w.storage.approvedOrigins, w.titles.get(1)], [[origin], STOP_TITLE]);
  await w.click();
  assert.deepEqual([w.storage.approvedOrigins, w.titles.get(1)], [[], SHARE_TITLE], 'the next click stops the share');
  // A page that loads again resets the title of its tab before each click.
  await w.click();
  w.titles.clear();
  await w.click();
  assert.deepEqual(w.storage.approvedOrigins, [origin], 'a new approval starts with the first click again');
  w.titles.clear();
  await w.click();
  assert.deepEqual(w.storage.approvedOrigins, [], 'such a page cannot hold the stop back');
  // A stop on all sites and a revocation in the browser settings also forget the first click.
  for (const leave of ['stopAll', 'revoke']) {
    await w.click();
    w.titles.clear();
    await w.click();
    await w[leave]();
    await w.click();
    w.titles.clear();
    await w.click();
    assert.deepEqual(w.storage.approvedOrigins, [origin], `${leave} forgets the first click`);
    await w.click();
  }
});

test('the worker remembers the first click for one tab and one site, and a change for a different site keeps it', async () => {
  const other = 'https://other.example', third = 'https://third.example';
  const w = await worker({ approved: [origin, other], grants: [match, `${other}:443/*`],
    tabs: [{ id: 1, url: `${origin}/page` }, { id: 2, url: `${origin}/other` }, { id: 3, url: `${third}/page` }] });
  await w.click();
  await w.click({ id: 2, url: `${origin}/other` });
  assert.deepEqual(w.storage.approvedOrigins, [origin, other], 'a click on a different tab is the first click there');
  w.titles.clear();
  await w.click({ id: 1, url: `${other}/page` });
  assert.deepEqual(w.storage.approvedOrigins, [origin, other], 'a click for a different site is the first click for that site');
  // The user approves a third site and stops a different one. Then the page of the first click loads again.
  await w.click({ id: 3, url: `${third}/page` });
  await w.click({ id: 2, url: `${other}/page` });
  await w.click({ id: 2, url: `${other}/page` });
  assert.deepEqual(w.storage.approvedOrigins, [origin, third], 'a stop of a different site keeps this approval');
  w.titles.clear();
  await w.click();
  assert.deepEqual(w.storage.approvedOrigins, [third], 'the second click still stops the share');
});

test('an approval that lost its grant to a stop in the queue does not get into the storage', async () => {
  const w = await worker({ approved: [origin], grants: [match] });
  await w.message({type: 'omarchy-get-palette'});
  await w.idle();
  const saved = [];
  w.onSave(origins => saved.push(origins));
  // The browser answers the second click before the stop of the first click removes the grant.
  w.press({ id: 1, url: `${origin}/page` });
  w.press({ id: 1, url: `${origin}/page` });
  await w.idle();
  assert.deepEqual([saved, w.badges.get(1)], [[[]], '!']);
});

test('a change that the browser cannot save changes nothing, and the failure shows only on the site of the click', async () => {
  const w = await worker();
  w.failStorage();
  await w.click();
  assert.deepEqual([w.storage.approvedOrigins, w.registrations.length, w.ports.length], [[], 0, 0]);
  assert.equal(w.badges.get(1), '!');
  w.failStorage(false);
  await w.click();
  assert.deepEqual(w.storage.approvedOrigins, [origin], 'the next click makes the same change again');
  // A stop that the browser cannot save is a stop again at the next click.
  w.failStorage();
  await w.click();
  assert.deepEqual([w.storage.approvedOrigins, w.badges.get(1)], [[origin], '!']);
  w.failStorage(false);
  await w.click();
  assert.deepEqual(w.storage.approvedOrigins, []);
  // The tab went to a different site before the failure.
  const moved = await worker({ tabs: [{ id: 1, url: 'https://unapproved.example/' }] });
  moved.failStorage();
  await moved.click();
  assert.equal(moved.badges.get(1), '');
});

test('manifest has no automatic all-site scripts or required host grants', () => {
  assert.equal(manifest.content_scripts, undefined);
  assert.equal(manifest.host_permissions, undefined);
});
