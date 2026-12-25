// Keep this filename versioned. Chromium caches service workers for extensions
// loaded via --load-extension, so a new URL forces registration of new code.
// Change the version in the manifest together with the name: Chromium does not
// start a renamed worker while the version stays the same. A change to
// policy.js needs both too, because the cache holds that import.
//
// Only a browser-toolbar gesture can approve an origin. Websites have no read
// consent bridge, and no message is ever sent to the read-only native host.
importScripts('policy.js');

const SCRIPT_ID = 'omarchy-theme-sync';
const RETRY_ALARM = 'omarchy-theme-sync-reconnect';
const STOP_ALL = 'omarchy-theme-sync-stop-all';
const SHARE_TITLE = 'Share desktop colors with this site';
const STOP_TITLE = 'Stop sharing desktop colors with this site';
const policy = ThemeSyncPolicy;
let approved = new Set();
let epoch = 0;
let port = null;
// The palette of the open native port. It is null whenever port is null.
let palette = null;
let changes = Promise.resolve();
// The clicks that showed an approval and kept it, each as "tab origin".
const shown = new Set();

function serialize(change) {
  const next = changes.then(change);
  changes = next.catch(() => {});
  return next;
}

async function allowed(url, incognito = false) {
  const origin = policy.origin(url);
  return !incognito && approved.has(origin) &&
    await chrome.permissions.contains({ origins: [policy.pattern(origin)] });
}

// The browser resets the badge and the title of a tab when the tab goes to a
// new document. The worker sets them again when an approved document asks for
// the palette. So no navigation listener is necessary: such a listener would
// start the worker on each page load of each user.
//
// These writes can arrive after that reset, when the tab already shows another
// site. So the worker examines the tab after the writes, and removes them if
// that site is not approved. Without `text`, the badge stays as it is.
async function showSharing(tabId, text) {
  const writes = [chrome.action.setTitle({ tabId, title: STOP_TITLE })];
  if (text !== undefined) writes.push(chrome.action.setBadgeText({ tabId, text }));
  await Promise.all(writes);
  const tab = await chrome.tabs.get(tabId);
  if (!await allowed(tab.url, tab.incognito)) hideSharing(tabId);
}

function hideSharing(tabId) {
  chrome.action.setBadgeText({ tabId, text: '' }).catch(() => {});
  chrome.action.setTitle({ tabId, title: SHARE_TITLE }).catch(() => {});
}

// Clear each page that must not hold a palette now. The decision is made when
// the message is sent, so a newer palette cannot cancel the clear for a revoked
// page, and a late clear cannot remove a palette from an approved page.
async function clearPages() {
  for (const tab of await chrome.tabs.query({})) {
    if (tab.id === undefined) continue;
    const sharing = await allowed(tab.url, tab.incognito);
    if (sharing && palette) continue;
    chrome.tabs.sendMessage(tab.id, { type: 'omarchy-clear-palette' }, { frameId: 0 }).catch(() => {});
    // An approved page keeps its title: the next click on it stops the share.
    if (sharing) chrome.action.setBadgeText({ tabId: tab.id, text: '' }).catch(() => {});
    else hideSharing(tab.id);
  }
}

async function broadcast() {
  const current = palette;
  const version = epoch;
  if (!current) return;
  for (const tab of await chrome.tabs.query({})) {
    if (tab.id === undefined || !await allowed(tab.url, tab.incognito)) continue;
    if (version !== epoch || current !== palette) return;
    // Only a notice. The page asks for the palette, and that request is
    // authorized again for the document that is in the tab at that time. The
    // badge changes then too, so it never shows a palette that no page has.
    chrome.tabs.sendMessage(tab.id, { type: 'omarchy-palette' }, { frameId: 0 }).catch(() => {});
  }
}

async function retry() {
  // An alarm starts a stopped worker again, and a timer does not. The alarm
  // stays until one of its ticks finds a palette. So a host that sends a
  // palette and then exits does not start again every 30 seconds.
  if (!approved.size || await chrome.alarms.get(RETRY_ALARM)) return;
  await chrome.alarms.create(RETRY_ALARM, { delayInMinutes: 0.5, periodInMinutes: 0.5 });
}

function connect() {
  if (port || !approved.size) return;
  let connection;
  try {
    connection = chrome.runtime.connectNative('com.omarchy.theme');
  } catch {
    retry().catch(() => {});
    return;
  }
  port = connection;
  connection.onMessage.addListener(message => {
    if (port !== connection) return;
    const next = policy.palette(message);
    if (!next) return;
    palette = next;
    broadcast().catch(() => {});
  });
  connection.onDisconnect.addListener(() => {
    void chrome.runtime.lastError;
    if (port !== connection) return;
    const published = palette !== null;
    epoch++;
    port = null;
    palette = null;
    // No page holds a palette before the first one arrives on a connection, so
    // a host that cannot start does not message every tab on each attempt.
    if (published) clearPages().catch(() => {});
    retry().catch(() => {});
  });
}

async function configure() {
  epoch++;
  await clearPages();
  await chrome.scripting.unregisterContentScripts({ ids: [SCRIPT_ID] }).catch(() => {});
  if (approved.size) {
    await chrome.scripting.registerContentScripts([{
      id: SCRIPT_ID,
      matches: [...approved].map(policy.pattern),
      js: ['policy.js', 'content.js'],
      runAt: 'document_start', allFrames: false, persistAcrossSessions: true,
    }]);
    connect();
    // An approval also takes effect on pages that are open, and a page can
    // load before the registration takes effect. Inject immediately, not when
    // the page is complete. Do not wait for an injection: one page that does
    // not finish its load must not hold the replies to all other pages.
    for (const tab of await chrome.tabs.query({})) {
      if (tab.id !== undefined && await allowed(tab.url, tab.incognito)) {
        chrome.scripting.executeScript({ target: { tabId: tab.id, frameIds: [0] }, injectImmediately: true,
          files: ['policy.js', 'content.js'] }).catch(() => {});
      }
    }
    await broadcast();
  } else {
    const previous = port;
    port = null;
    palette = null;
    previous?.disconnect();
    await chrome.alarms.clear(RETRY_ALARM);
  }
}

// Storage first: a failed write leaves the approvals as they were, in memory
// and on disk. The new set and its epoch then take effect in one step.
async function save(next) {
  await chrome.storage.local.set({ approvedOrigins: [...next].sort() });
  approved = next;
  for (const click of shown) {
    if (!approved.has(click.slice(click.indexOf(' ') + 1))) shown.delete(click);
  }
  await configure();
}

const ready = (async () => {
  // Content scripts cannot read or mutate approval state. Discard all old
  // persistent palettes: a cold worker never exposes historical theme data.
  await chrome.storage.local.setAccessLevel({ accessLevel: 'TRUSTED_CONTEXTS' });
  await chrome.storage.local.remove('palette');
  const stored = await chrome.storage.local.get('approvedOrigins');
  const origins = Array.isArray(stored.approvedOrigins) ? stored.approvedOrigins : [];
  for (const origin of origins) {
    if (typeof origin === 'string' && policy.origin(origin) === origin &&
        await chrome.permissions.contains({ origins: [policy.pattern(origin)] })) approved.add(origin);
  }
  // Forget an approval whose browser grant is gone. If the approval stays in
  // the storage, a grant that returns from the browser settings brings it
  // back. No click on the toolbar button is necessary then.
  if (approved.size !== origins.length) {
    await chrome.storage.local.set({ approvedOrigins: [...approved].sort() });
  }
  await configure();
})();
// Fail closed if browser storage or dynamic registration is unavailable.
ready.catch(() => {});

chrome.runtime.onMessage.addListener((message, sender, sendResponse) => {
  if (!message || !['omarchy-get-palette', 'omarchy-enable-api'].includes(message.type)) return false;
  (async () => {
    await ready;
    // A change of the approvals can be in the queue. Without this wait, a
    // request that crosses the change gets null from the epoch check below.
    // A page would then lose its palette until the notice after the change.
    // That would tell it the time of a change for a different site. A request
    // for the API would get no API, and the page does not ask for it again.
    await changes;
    const version = epoch;
    // The origin of the document must be the origin of its URL. A sandboxed
    // document has an origin of its own, which no approval covers.
    if (sender.id !== chrome.runtime.id || sender.frameId !== 0 ||
        typeof sender.documentId !== 'string' || typeof sender.tab?.id !== 'number' ||
        sender.origin !== policy.origin(sender.url) ||
        !await allowed(sender.url, sender.tab.incognito) || version !== epoch) return null;
    if (message.type === 'omarchy-get-palette') {
      showSharing(sender.tab.id, palette ? 'ON' : '').catch(() => {});
      return palette;
    }
    if (!palette) return null;
    // documentIds prevents an asynchronous authorization for one document
    // from injecting the API into a different document after navigation.
    await chrome.scripting.executeScript({ target: { tabId: sender.tab.id, documentIds: [sender.documentId] },
      world: 'MAIN', injectImmediately: true, files: ['page-api.js'] });
    return true;
  })().then(sendResponse, () => sendResponse(null));
  return true;
});

function toggleSharing(tab) {
  const origin = policy.origin(tab.url);
  if (!origin || tab.incognito) return;
  // Request in the gesture's original task, before any await. A page cannot
  // manufacture this browser event or answer the browser's permission prompt.
  // The change joins the queue only after the answer, so an open prompt does
  // not hold the replies to approved pages or the stop-everywhere action.
  return chrome.permissions.request({ origins: [policy.pattern(origin)] }).then(granted => granted && serialize(async () => {
    await ready;
    // A page of an approved site can have no script that asks for the palette,
    // such as an error page of the browser. The button then has the title of a
    // site that does not share. A click there shows the approval and keeps it.
    // The next click on that tab stops the share. The worker remembers the
    // first click, because a page that loads again resets the title. Such a
    // page must not hold the stop back.
    const click = `${tab.id} ${origin}`;
    if (approved.has(origin) && !shown.has(click) &&
        await chrome.action.getTitle({ tabId: tab.id }) === SHARE_TITLE) {
      shown.add(click);
      await showSharing(tab.id).catch(() => {});
      return;
    }
    const next = new Set(approved);
    if (!next.delete(origin)) {
      // The browser answered the request before this change got its turn. A
      // stop that was in the queue can have removed the grant after that.
      if (!await chrome.permissions.contains({ origins: [policy.pattern(origin)] })) throw new Error('The grant is gone');
      next.add(origin);
    }
    await save(next);
    if (approved.has(origin)) {
      // The page of the click can be such a page too.
      showSharing(tab.id).catch(() => {});
    } else {
      await chrome.permissions.remove({ origins: [policy.pattern(origin)] });
    }
  })).catch(async () => {
    // The permission prompt can stay open for a long time. Show the failure
    // only if the tab still shows the site of the click.
    const now = await chrome.tabs.get(tab.id).catch(() => null);
    if (policy.origin(now?.url) !== origin) return;
    chrome.action.setBadgeText({ tabId: tab.id, text: '!' }).catch(() => {});
    chrome.action.setTitle({ tabId: tab.id, title: 'Theme Sync could not update sharing. Click to try again.' }).catch(() => {});
  });
}
chrome.action.onClicked.addListener(toggleSharing);

chrome.contextMenus.onClicked.addListener(info => {
  if (info.menuItemId !== STOP_ALL) return;
  serialize(async () => {
    await ready;
    const origins = [...approved].map(policy.pattern);
    await save(new Set());
    if (origins.length) await chrome.permissions.remove({ origins });
  }).catch(() => {});
});

chrome.permissions.onRemoved.addListener(() => {
  serialize(async () => {
    await ready;
    const next = new Set();
    for (const origin of approved) {
      if (await chrome.permissions.contains({ origins: [policy.pattern(origin)] })) next.add(origin);
    }
    if (next.size !== approved.size) await save(next);
  }).catch(() => {});
});

chrome.alarms.onAlarm.addListener(alarm => {
  if (alarm.name !== RETRY_ALARM) return;
  ready.then(async () => {
    if (!approved.size || palette) {
      await chrome.alarms.clear(RETRY_ALARM);
      return;
    }
    // Each attempt doubles the wait, up to 30 minutes, so a host that cannot
    // start does not cost a new process every 30 seconds.
    const minutes = Math.min((alarm.periodInMinutes ?? 0.5) * 2, 30);
    await chrome.alarms.create(RETRY_ALARM, { delayInMinutes: minutes, periodInMinutes: minutes });
    connect();
  }).catch(() => {});
});
chrome.runtime.onStartup.addListener(() => ready.then(connect).catch(() => {}));
chrome.runtime.onInstalled.addListener(() => {
  chrome.contextMenus.removeAll().then(() => chrome.contextMenus.create({
    id: STOP_ALL, title: 'Stop sharing on all sites', contexts: ['action'],
  })).catch(() => {});
});
