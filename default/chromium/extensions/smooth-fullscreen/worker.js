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
// One video moves at a time, and only the page it is in is heard and answered: the one that
// asked, while its tab is the one in front.
let mover = null;
let moving = false;

async function enable(on) {
  const ids = (await chrome.scripting.getRegisteredContentScripts()).map((script) => script.id);
  if (on && !ids.length) await chrome.scripting.registerContentScripts(scripts);
  if (!on && ids.length) await chrome.scripting.unregisterContentScripts();
}

function answer(page, message) {
  if (pages.has(page)) page.postMessage(message);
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
      if (message.op === "off") for (const page of pages) page.postMessage(message);
      if (!pages.size) leave();
    } else {
      if (message.op === "no" || message.op === "done") moving = false;
      answer(mover, message);
    }
  });
  native.onDisconnect.addListener(() => {
    void chrome.runtime.lastError;
    native = null;
    moving = false;
    answer(mover, { op: "no" });
  });
  return native;
}

async function inFront(page) {
  try {
    const tab = await chrome.tabs.get(page.sender.tab.id);
    return tab.active && (await chrome.windows.get(tab.windowId)).focused;
  } catch {
    return false; // closed meanwhile
  }
}

async function hear(page, message) {
  if ((message.op === "enter" || message.op === "leave") && !message.turn) {
    const may = page === mover || (message.op === "enter" && !moving);
    if (!may || !(await inFront(page)) || !pages.has(page)) return answer(page, { op: "no" });
    mover = page;
    moving = true;
  } else if (message.op !== "hello" && page !== mover) return;
  if (message.op === "clean" || message.op === "cancel") moving = false;
  desktop().postMessage(message);
}

// One after the other: looking whether a tab is in front takes a moment, and nothing may overtake it.
let last = Promise.resolve();

chrome.runtime.onStartup.addListener(desktop);
chrome.runtime.onInstalled.addListener(desktop);
chrome.runtime.onConnect.addListener((page) => {
  pages.add(page);
  page.onDisconnect.addListener(() => {
    pages.delete(page);
    if (page === mover) {
      if (moving) native?.postMessage({ op: "cancel" });
      mover = null;
      moving = false;
    }
    if (!pages.size) leave();
  });
  page.onMessage.addListener((message) => {
    last = last.then(() => hear(page, message)).catch((error) => console.log(error.message));
  });
});
