// Off unless `omarchy toggle smooth-fullscreen` is on. The native host answers
// "on" or "off" when it starts, and only "on" lets the page scripts run: until
// then no website is touched.
const matches = ["https://*.youtube.com/*", "https://*.twitch.tv/*"];
const scripts = [
  { id: "page", matches, js: ["fullscreen.js"], runAt: "document_start", world: "MAIN" },
  { id: "bridge", matches, js: ["bridge.js"], runAt: "document_start" },
];
const pages = new Set();
let native = null;

async function enable(on) {
  const ids = (await chrome.scripting.getRegisteredContentScripts()).map((script) => script.id);
  if (on && !ids.length) await chrome.scripting.registerContentScripts(scripts);
  if (!on && ids.length) await chrome.scripting.unregisterContentScripts();
}

function tell(message) {
  for (const page of pages) page.postMessage(message);
}

// No video to talk about: the host goes, and with it the shell's part, until there is one.
function leave() {
  native?.disconnect();
  native = null;
}

function desktop() {
  if (native) return native;
  native = chrome.runtime.connectNative("com.omarchy.smooth_fullscreen");
  native.onMessage.addListener((message) => {
    if (message.op === "on" || message.op === "off") {
      enable(message.op === "on");
      // A restored tab may have started with the scripts of before.
      if (message.op === "off") tell(message);
      if (!pages.size) leave();
    } else tell(message);
  });
  native.onDisconnect.addListener(() => {
    void chrome.runtime.lastError;
    native = null;
    tell({ op: "no" });
  });
  return native;
}

chrome.runtime.onStartup.addListener(desktop);
chrome.runtime.onInstalled.addListener(desktop);
chrome.runtime.onConnect.addListener((page) => {
  pages.add(page);
  page.onDisconnect.addListener(() => {
    pages.delete(page);
    if (!pages.size) leave();
  });
  page.onMessage.addListener((message) => desktop().postMessage(message));
});
