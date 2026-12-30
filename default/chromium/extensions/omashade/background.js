// Service worker: keeps the native-host connection to Omarchy, resolves the active palette
// into storage for the content scripts and fetches cross-origin CSS.
importScripts('src/color.js', 'src/theme.js', 'src/net.js');

let port = null;

// Always the Omarchy palette, whatever the modes: Dark is a fixed palette that content
// scripts and the popup build themselves, so sites can use different modes side by side.
async function recompute() {
  const { settings, omarchy, active: last } = await chrome.storage.local.get(['settings', 'omarchy', 'active']);
  const active = {
    name: omarchy ? omarchy.name : 'fallback',
    palette: OmashadeTheme.normalize(omarchy && omarchy.colors),
  };
  if (JSON.stringify(active) !== JSON.stringify(last)) await chrome.storage.local.set({ active });
  return { settings, active };
}

let chain = Promise.resolve();
function queueRecompute() {
  chain = chain.then(recompute, recompute);
  return chain;
}

function connect() {
  if (port) return;
  try {
    port = chrome.runtime.connectNative('com.omarchy.omashade');
  } catch (e) {
    port = null;
    chrome.storage.local.set({ host: { connected: false, error: String(e.message || e) } });
    return;
  }
  chrome.alarms.clear('reconnect');
  port.onMessage.addListener((msg) => {
    if (!msg || msg.type !== 'state') return;
    chrome.storage.local.set({ omarchy: msg.current, host: { connected: true, error: null } });
  });
  port.onDisconnect.addListener(() => {
    const err = chrome.runtime.lastError && chrome.runtime.lastError.message;
    port = null;
    chrome.storage.local.set({ host: { connected: false, error: err || 'Native host exited' } });
    // Nothing announces that a missing or crashed host can start again, so retry once a
    // minute while it is down. A connected host keeps the worker alive and needs no timer.
    chrome.alarms.create('reconnect', { delayInMinutes: 1 });
  });
}

// Cross-origin stylesheets and background pictures for content scripts. A page decides
// which URLs end up here, so the request must not be more powerful than an anonymous fetch
// from anywhere: no cookies or auth, one content type, no reaching into private networks
// from public pages.
const TIMEOUT_MS = 10000;
const MAX_BYTES = 5 * 1024 * 1024;
const { isPrivateHost, isPrivateOrigin } = OmashadeNet;
const failed = (error) => ({ ok: false, error: String(error) });

async function fetchPublic(url, allowPrivate, accept) {
  const target = new URL(url);
  if (!/^https?:$/.test(target.protocol)) return failed('unsupported scheme');
  if (!allowPrivate && isPrivateHost(target.hostname)) return failed('private address');
  // The hostname check above cannot see where a public name resolves (DNS rebinding,
  // names pointing at 127.0.0.1). targetAddressSpace makes Chrome refuse any connection,
  // redirect hop or cache hit whose actual peer address is not public.
  const space = allowPrivate ? {} : { targetAddressSpace: 'public' };
  const res = await fetch(target.href, { credentials: 'omit', cache: 'force-cache', signal: AbortSignal.timeout(TIMEOUT_MS), ...space });
  // An answer nobody reads keeps downloading until it is cancelled.
  const refuse = (error) => {
    res.body?.cancel();
    return failed(error);
  };
  if (!allowPrivate && isPrivateHost(new URL(res.url).hostname)) return refuse('redirected to private address');
  if (!res.ok) return refuse(`HTTP ${res.status}`);
  const type = (res.headers.get('content-type') || '').toLowerCase();
  if (!type.startsWith(accept)) return refuse(`unexpected type (${type || 'no type'})`);
  if (Number(res.headers.get('content-length')) > MAX_BYTES) return refuse('too large');
  // Content-Length can be absent, or describe a compressed body that expands past the cap,
  // so count the bytes as they arrive. Leaving the loop cancels the download.
  const chunks = [];
  let size = 0;
  for await (const chunk of res.body || []) {
    size += chunk.byteLength;
    if (size > MAX_BYTES) return failed('too large');
    chunks.push(chunk);
  }
  return { ok: true, url: res.url, body: new Blob(chunks, { type }) };
}

async function fetchCss(url, allowPrivate) {
  const res = await fetchPublic(url, allowPrivate, 'text/css');
  return res.ok ? { ok: true, url: res.url, text: await res.body.text() } : res;
}

// A background picture's average color and coverage (16×16 sample) and natural size.
// Only these numbers go back to the tab, never the bytes, except SVG text: a worker
// cannot rasterize SVG, so the content script draws it from a blob URL of its own.
async function imageStats(url, allowPrivate) {
  const res = await fetchPublic(url, allowPrivate, 'image/');
  if (!res.ok) return res;
  if (res.body.type.startsWith('image/svg')) return { ok: true, svg: await res.body.text() };
  const bitmap = await createImageBitmap(res.body);
  const g = new OffscreenCanvas(16, 16).getContext('2d');
  g.drawImage(bitmap, 0, 0, 16, 16);
  const stats = OmashadeColor.sampleStats(g.getImageData(0, 0, 16, 16).data, bitmap.width, bitmap.height);
  bitmap.close();
  return { ok: true, stats };
}

// Good answers are kept, and shared by requests that arrive together.
function cached(limit, load) {
  const cache = new Map();
  return (url, sender) => {
    const allowPrivate = isPrivateOrigin(sender.origin || sender.url);
    const key = `${allowPrivate ? 'p' : 'o'}|${url}`;
    if (!cache.has(key)) {
      cache.set(key, load(url, allowPrivate).catch(failed).then((res) => {
        if (!res.ok) cache.delete(key);
        return res;
      }));
      if (cache.size > limit) cache.delete(cache.keys().next().value);
    }
    return cache.get(key);
  };
}
const loaders = { 'fetch-css': cached(100, fetchCss), 'image-stats': cached(200, imageStats) };

async function toggleSite(hostname) {
  if (!hostname) return;
  const { settings } = await chrome.storage.local.get('settings');
  await chrome.storage.local.set({ settings: OmashadeTheme.toggleSite(settings, hostname) });
}

async function injectIntoOpenTabs() {
  const tabs = await chrome.tabs.query({ url: ['http://*/*', 'https://*/*'] });
  for (const tab of tabs) {
    const target = { tabId: tab.id, allFrames: true };
    chrome.scripting.executeScript({ target, files: ['src/page-hook.js'], world: 'MAIN' }).catch(() => {});
    chrome.scripting
      .executeScript({ target, files: ['src/color.js', 'src/theme.js', 'src/transform.js', 'src/content.js'] })
      .catch(() => {});
  }
}

chrome.storage.onChanged.addListener((changes, area) => {
  if (area === 'local' && changes.omarchy) queueRecompute();
});

const fullscreenTabs = new Set(); // tabs showing a frame fullscreen
// Page background lightness by origin (content.js siteL). It amounts to a list of visited
// sites, so it stays in this worker's memory and a page is only told about its own origin.
const lightness = new Map();

chrome.runtime.onMessage.addListener((msg, { tab, ...sender }, reply) => {
  if (loaders[msg.type]) {
    if (tab) loaders[msg.type](String(msg.url), sender).then(reply);
    else reply(failed('bad sender'));
    return true;
  }
  if (msg.type === 'get-state') {
    queueRecompute().then(reply);
    return true;
  }
  if (msg.type === 'fullscreen-frame' && tab) {
    const active = !!msg.active;
    if (active) fullscreenTabs.add(tab.id);
    else fullscreenTabs.delete(tab.id);
    chrome.tabs.sendMessage(tab.id, { type: 'ancestor-fullscreen', active }).catch(() => {});
    reply(true);
  }
  if (msg.type === 'site-lightness') {
    if ('L' in msg) lightness.set(sender.origin, msg.L);
    reply(lightness.get(sender.origin));
  }
  if (msg.type === 'get-fullscreen') reply(!!tab && fullscreenTabs.has(tab.id));
  if (msg.type === 'reconnect') {
    if (port) port.disconnect();
    port = null;
    connect();
    reply(true);
  }
  return false;
});

// A page that crashed or was replaced may never have reported the end of its fullscreen.
chrome.tabs.onRemoved.addListener((tabId) => fullscreenTabs.delete(tabId));
chrome.tabs.onUpdated.addListener((tabId, { url }) => {
  if (url) fullscreenTabs.delete(tabId);
});

const GLOBAL_MODE_COMMANDS = { 'mode-normal': 'normal', 'mode-dark': 'dark', 'mode-omarchy': 'omarchy' };

chrome.commands.onCommand.addListener(async (command, tab) => {
  if (GLOBAL_MODE_COMMANDS[command]) {
    const { settings } = await chrome.storage.local.get('settings');
    await chrome.storage.local.set({
      settings: { ...OmashadeTheme.normalizeSettings(settings), mode: GLOBAL_MODE_COMMANDS[command] },
    });
    return;
  }
  if (command !== 'toggle-site') return;
  const t = tab || (await chrome.tabs.query({ active: true, currentWindow: true }))[0];
  try {
    await toggleSite(new URL(t.url).hostname);
  } catch {}
});

chrome.alarms.onAlarm.addListener((alarm) => {
  if (alarm.name === 'reconnect' && !port) connect();
});

chrome.runtime.onInstalled.addListener(async ({ reason }) => {
  if (reason !== 'install' && reason !== 'update') return;
  const { settings } = await chrome.storage.local.get('settings');
  await chrome.storage.local.set({ settings: OmashadeTheme.normalizeSettings(settings) });
  injectIntoOpenTabs();
});

connect();
queueRecompute();
