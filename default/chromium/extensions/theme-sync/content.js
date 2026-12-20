// A dynamic top-frame script, registered only for approved origins. The worker
// still approves this document before this script publishes anything: a
// sandboxed document at an approved URL has an origin of its own. No page event
// and no postMessage call reaches the worker.
(() => {
  if (globalThis.__omarchyThemeSync) return;
  globalThis.__omarchyThemeSync = true;
  const RESTORE_INTERVAL = 1000;
  let updates = 0;
  // The palette that the worker gave to this document, or null. `published` is
  // true after the page got an event for that palette. `written` is the root
  // element that holds what this script wrote, or null.
  let palette = null;
  let published = false;
  let written = null;
  let restoredAt = -RESTORE_INTERVAL;
  let restoreTimer = null;

  const property = key => '--omarchy-' + key.replace(/_/g, '-');

  // The root of an HTML or SVG document. Other XML roots have no inline style.
  function styledRoot() {
    const root = document.documentElement;
    return root?.style && root.dataset ? root : null;
  }

  function removeColors(root) {
    for (const name of [...root.style]) {
      if (name.startsWith('--omarchy-')) root.style.removeProperty(name);
    }
  }

  function erase(root) {
    removeColors(root);
    if (!root.style.length) root.removeAttribute('style');
    delete root.dataset.omarchySharing;
    delete root.dataset.omarchyMode;
  }

  // True while the root that this script wrote has a value for each part of
  // the palette. A value that the page changed counts as present. If a part is
  // gone, write() writes the whole palette again, and a changed value goes back
  // too.
  function complete(root) {
    return root === written && root.dataset.omarchySharing === 'true' && Boolean(root.dataset.omarchyMode) &&
      Object.keys(palette.colors).every(key => root.style.getPropertyValue(property(key)));
  }

  function write(root) {
    // A root element that the page replaced does not keep the palette.
    if (written && written !== root) erase(written);
    written = root;
    removeColors(root);
    for (const [key, value] of Object.entries(palette.colors)) root.style.setProperty(property(key), value);
    root.dataset.omarchyMode = palette.mode;
    root.dataset.omarchySharing = 'true';
    // Watch this root from now on. A disconnect also drops the records of the
    // writes above, so the observer sees only what the page does.
    observer.disconnect();
    observer.observe(document, { childList: true });
    observer.observe(root, { attributes: true, attributeFilter: ['style', 'data-omarchy-sharing', 'data-omarchy-mode'] });
  }

  // The worker injects the main-world API only after it approves this request.
  function enableApi() {
    chrome.runtime.sendMessage({ type: 'omarchy-enable-api' }, () => { void chrome.runtime.lastError; });
  }

  function publish(root) {
    write(root);
    published = true;
    enableApi();
    document.dispatchEvent(new Event('omarchythemechange'));
  }

  // Bring the root element in line with the palette. A palette that is new for
  // the page goes out immediately, with an event.
  //
  // A page can replace what this script wrote. Examples are a client-side
  // router that swaps the attributes of the root element, and a script that
  // sets the style attribute. This script then writes the same palette again
  // with no event: for the page, the palette did not change. One second must
  // pass between two such writes, so a page that removes the palette each time
  // cannot make a loop. A script of an extension that is gone writes nothing.
  function sync() {
    clearTimeout(restoreTimer);
    restoreTimer = null;
    const root = styledRoot();
    if (!palette || !root || !chrome.runtime?.id) return;
    if (!published) { publish(root); return; }
    if (complete(root)) return;
    const wait = restoredAt + RESTORE_INTERVAL - performance.now();
    if (wait > 0) {
      restoreTimer = setTimeout(sync, wait);
      return;
    }
    restoredAt = performance.now();
    const sharing = root.dataset.omarchySharing === 'true';
    write(root);
    // The page API installs itself only on a root that has the attribute. An
    // injection that came while the attribute was gone did nothing. Ask again.
    if (!sharing) enableApi();
  }

  function clear() {
    palette = null;
    published = false;
    clearTimeout(restoreTimer);
    restoreTimer = null;
    // Watch only the document from now on. See listen().
    observer.disconnect();
    observer.observe(document, { childList: true });
    // Remove only what this script wrote. A page that is not approved gets no
    // event and no DOM change, so it cannot detect the extension.
    if (!written) return;
    erase(written);
    // The page can have put a copy of that root element in its place. A copy
    // has the attribute of this script and the palette, and a write to it can
    // still wait for its second. So a root element that has the attribute
    // counts as such a copy. A root element with no such attribute keeps its
    // values. The page made that element, or it removed the attribute from a
    // copy. Such a copy keeps colors that the page had.
    const root = styledRoot();
    if (root && root !== written && root.dataset.omarchySharing === 'true') erase(root);
    written = null;
    document.dispatchEvent(new Event('omarchythemechange'));
  }

  function apply(message) {
    const next = ThemeSyncPolicy.palette(message);
    if (!next) { clear(); return; }
    // The worker sends a notice after each change of the approvals, also to
    // pages that the change does not concern. The same palette is no event for
    // the page, no message to the worker and no write to the page. A write that
    // waits for its second keeps its time. So the notice does not tell a page
    // the time of a change that is for a different site.
    if (JSON.stringify(next) !== JSON.stringify(palette)) published = false;
    else if (published) return;
    palette = next;
    // If the document has no root element now, the observer calls sync() when
    // one arrives.
    sync();
  }

  chrome.runtime.onMessage.addListener((message, sender) => {
    if (sender.id !== chrome.runtime.id || sender.tab) return;
    // Reauthorize broadcasts too: a palette notification queued before a
    // revocation cannot republish data after its clear message arrived.
    if (message?.type === 'omarchy-palette') request();
    if (message?.type === 'omarchy-clear-palette') { updates++; clear(); }
  });
  function request() {
    // A script of an extension that is gone has no worker to ask.
    if (!chrome.runtime?.id) return;
    const requestedAt = ++updates;
    chrome.runtime.sendMessage({ type: 'omarchy-get-palette' }, reply => {
      void chrome.runtime.lastError;
      // A delayed reply must not overwrite a newer broadcast or revocation.
      if (updates === requestedAt) apply(reply);
    });
  }

  // The worker sends its messages to the active document of a tab. A document
  // that returns from the back/forward cache, or that leaves prerendering, did
  // not get them, so it asks again. A revoked page gets no palette and clears.
  // A page can send these events too. Only an event from the browser counts,
  // so a page cannot make this script send requests to the worker.
  const shown = event => { if (event.isTrusted && event.persisted) request(); };
  const activated = event => { if (event.isTrusted) request(); };
  // document.open() removes each event listener of the document and of its
  // window, also the listeners of this script. It removes the root element
  // too, so the observer runs and adds the listeners again. The browser does
  // not add a listener a second time.
  function listen() {
    addEventListener('pageshow', shown);
    if (document.prerendering) document.addEventListener('prerenderingchange', activated);
  }
  const observer = new MutationObserver(() => { listen(); if (restoreTimer === null) sync(); });
  observer.observe(document, { childList: true });
  listen();
  request();
})();
