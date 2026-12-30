// Isolated-world orchestrator. Every page stylesheet gets an index-aligned override sheet
// (same selectors, palette-mapped colors) adopted after the sources; inline colors and
// anonymous @layer blocks are rewritten in place, presentational attributes get
// value-matched rules in the lowest layer. Everything follows palette and setting changes
// live and is screen-only.
(() => {
  'use strict';
  const C = globalThis.OmashadeColor;
  const T = globalThis.OmashadeTheme;
  const X = globalThis.OmashadeTransform;
  const doc = document;
  if (!(doc instanceof HTMLDocument)) return;

  const extAlive = () => {
    try {
      return !!(chrome.runtime && chrome.runtime.id);
    } catch {
      return false;
    }
  };
  // After an extension reload/update the previous instance may still sit in this world;
  // a live one wins, a dead one is retired so it cannot keep painting a stale palette.
  const prior = globalThis.__omashade;
  if (prior && prior.alive()) return;
  if (prior) {
    try {
      prior.stop();
    } catch {}
  }
  globalThis.__omashade = { alive: extAlive, stop: () => stop() };

  // Disabling or removing the extension leaves this instance in open tabs with nothing to
  // tell it. The page's next change, or the tab coming back into view, finds the runtime
  // gone and puts the page back.
  function orphaned() {
    if (extAlive()) return false;
    stop();
    return true;
  }

  // The per-site switch follows the top-level site, so embedded frames go with their page.
  const site = (() => {
    try {
      const origins = location.ancestorOrigins;
      if (origins && origins.length) return new URL(origins[origins.length - 1]).hostname;
      return location.hostname;
    } catch {
      return '';
    }
  })();

  const host = location.hostname;
  const youtube = ['youtube.com', 'www.youtube.com', 'm.youtube.com'].includes(host);
  const gmail = host === 'mail.google.com';
  const googleHost = host === 'google.com' || host.endsWith('.google.com');
  const googleDocsSuite = host === 'docs.google.com';
  const googleSlides = googleDocsSuite && /^\/(?:a\/[^/]+\/)?presentation\//.test(location.pathname);
  const googleMaps = host === 'maps.google.com' || (googleHost && /^\/maps(\/|$)/.test(location.pathname));
  const googleFonts = host === 'fonts.google.com';
  const googleDevelopers = host === 'developers.google.com';
  // Apps that draw the document itself (cells, fills, gridlines, text) as pixels, out of
  // reach of CSS colors: Excel for the web in its *-excel.officeapps.live.com frame or as
  // excel.cloud.microsoft, the Google Sheets grid, Google Docs page tiles and Word viewer
  // page images. `surface` is the swatch white paper becomes: document pages sit one step
  // above the app around them (lighter than bg on both dark and light themes).
  const canvasApp = (() => {
    if (host === 'excel.cloud.microsoft' || (host.endsWith('.officeapps.live.com') && host.includes('excel'))) {
      return { sel: 'canvas', surface: 'bg' };
    }
    // The read-only Word viewer (Office Online view.aspx) ships each page as an image.
    if (host.endsWith('-word-view.officeapps.live.com')) return { sel: 'img.WACPageImg', surface: 'paper' };
    if (!googleDocsSuite) return null;
    if (/^\/(?:a\/[^/]+\/)?spreadsheets\//.test(location.pathname)) return { sel: '#waffle-grid-container canvas', surface: 'bg' };
    if (/^\/(?:a\/[^/]+\/)?document\//.test(location.pathname)) return { sel: 'canvas.kix-canvas-tile-content', surface: 'paper' };
    return null;
  })();
  const RAMP_ID = 'omashade-ramp';
  const ICON_ID = 'omashade-icon';
  const YOUTUBE_CANVAS = 'html,body,ytd-app,#page-manager,ytd-watch-flexy,ytd-watch-grid,#full-bleed-container';
  const FULLSCREEN_BG = '--omashade-fullscreen-bg';
  const FULLSCREEN_BG_PROPERTY = `@property ${FULLSCREEN_BG}{syntax:"*";inherits:false}`;
  const FULLSCREEN_IFRAME_ATTR = 'data-omashade-fullscreen-iframe';
  const FULLSCREEN_ANCESTOR_ATTR = 'data-omashade-fullscreen';

  const SVG_NS = 'http://www.w3.org/2000/svg';
  // A prefixed namespace is inert unless a selector uses it, and can precede the page's
  // own @namespace declarations. A @property marker would make those declarations invalid.
  const MARK = '@namespace omashade-sheet "urn:omashade:sheet";';
  const PLACEHOLDER = '@media not all{}';
  const PRES_SELECTOR =
    '[bgcolor],font[color],body[text],body[link],body[vlink],body[alink],[fill],[stroke],[stop-color],[flood-color]';
  const OBSERVED_ATTRS = ['style', 'bgcolor', 'color', 'text', 'link', 'vlink', 'alink', 'fill', 'stroke', 'stop-color',
    'flood-color', 'contenteditable', 'rel', 'href', 'media', 'disabled', 'class'];
  // Inline declarations players and animations rewrite every frame. They carry no color and
  // reveal no other background, so a style that differs only in them has not changed.
  const MOTION = new RegExp('(?<=^|;)\\s*(?:transform|translate|rotate|scale|(?:(?:min|max)-)?(?:width|height)|top|right|bottom|left|' +
    '(?:inset|margin|padding|transition|animation|font|flex|stroke-dash)[\\w-]*|will-change|cursor)\\s*:[^;]*;?', 'g');
  const INLINE_COLOR = /--|color|background|border|shadow|outline|fill|stroke|text-decoration|text-emphasis|column-rule/;
  // Built-in elements that can host a shadow root (custom elements can too).
  const HOST_TAGS = 'article,aside,blockquote,body,div,footer,h1,h2,h3,h4,h5,h6,header,main,nav,p,section,span';
  // Typed copies of an element's inline custom properties live in a varsSheet rule matched
  // by this attribute (see placeVars). Inline declarations beat every normal author rule;
  // the rule gets an id-heavy specificity instead (an id no page uses), so it still beats
  // the mirrored page rules on the same element.
  const VARS_ATTR = 'data-omashade-vars';
  const VARS_SPEC = ':not(#--omashade)'.repeat(8);
  let settings = null;
  let active = null;
  let palette = null;
  let activeKey = '';
  let running = false;
  let printing = false;
  let mapper = null;
  let siteL = 1;
  let siteLMeasured = false;
  let version = 0;
  let ctx = null;
  let baseEl = null;
  let rampEl = null;
  let presSheet = null;
  let propSheet = null;
  let varsSheet = null;
  let varsSeq = 0;
  let remoteVersion = 0;
  let renderHadPending = false;
  let copying = null;
  let inlineKeys = new WeakMap(); // element → inlineKey as this script left it
  let fullscreenIframeEl = null;
  let fullscreenNotified = false;
  let fullscreenRaf = 0;
  let ancestorFullscreen = false;

  const ours = new WeakSet();
  const scopes = new Map();
  const entries = new WeakMap();
  // Fetched cross-origin sheets by URL, retained only while a live source uses them.
  // Reachability includes imports and shadow roots, even when their overrides are cached.
  const remote = new Map();
  const remoteText = new WeakMap();
  const rawWanted = new Set();
  const rawStyles = new WeakMap(); // rule → its style in the raw copy, null when not found
  const inline = new WeakMap();
  const touched = new Set();
  const anonSlots = new WeakMap();
  const anonTouched = new Set();
  const presRules = new Map();
  const propRules = new Map();
  const varRules = new Map();

  const isMarked = (s) => {
    try {
      const r = s.cssRules[0];
      return r instanceof CSSNamespaceRule && r.prefix === 'omashade-sheet' && r.namespaceURI === 'urn:omashade:sheet';
    } catch {
      return false;
    }
  };
  const isOurs = (s) => ours.has(s) || isMarked(s);

  function newSheet(media = 'all') {
    const s = new CSSStyleSheet({ media });
    ours.add(s);
    return s;
  }

  // ---- rendering --------------------------------------------------------

  // The CSSOM drops a var() shorthand once one of its longhands is set again. Rules that miss
  // one are collected while a sheet renders and looked up in a private sheet parsed from the
  // same text (X.rawText), which has the same rules in the same places.
  function rawStyle(rule) {
    if (!rawStyles.has(rule)) rawWanted.add(rule);
    return rawStyles.get(rule);
  }

  // True when some of the collected rules have their source now and should render again.
  function recoverRaw() {
    const bySheet = Map.groupBy(rawWanted, (rule) => rule.parentStyleSheet);
    rawWanted.clear();
    let found = false;
    for (const [sheet, rules] of bySheet) {
      const owner = sheet && sheet.ownerNode;
      const text = remoteText.get(sheet) ?? (owner && owner.localName === 'style' ? owner.textContent : null);
      if (text !== null) {
        matchRaw(sheet, text, rules);
        found = true;
      } else if (owner && sheet.href) {
        fetch(sheet.href, { credentials: 'same-origin', cache: 'force-cache' })
          .then((r) => (r.ok ? r.text() : ''))
          .then((t) => {
            if (!running) return;
            matchRaw(sheet, t, rules);
            entries.delete(sheet);
            scheduleScan();
          })
          .catch(() => {});
      }
    }
    return found;
  }

  function matchRaw(sheet, text, wanted) {
    const raw = new CSSStyleSheet();
    raw.replaceSync(X.rawText(text));
    for (const rule of wanted) {
      rawStyles.set(rule, null);
      ctx.rules.delete(rule);
    }
    const walk = (rules, copies) => {
      let i = 0;
      for (const rule of rules) {
        if (rule instanceof CSSImportRule) continue; // constructed sheets drop these
        const copy = i++;
        // Edited through the CSSOM since, the two may no longer line up.
        if (rawStyles.get(rule) === null && copies[copy]?.selectorText === rule.selectorText) rawStyles.set(rule, copies[copy].style);
        if (rule.cssRules?.length && copies[copy]?.cssRules) walk(rule.cssRules, copies[copy].cssRules);
      }
    };
    walk(readRules(sheet) || [], raw.cssRules);
  }

  function onProperty(rule) {
    const text = X.propertyRules(rule, ctx);
    if (text && propRules.get(rule.name) !== text) {
      propRules.set(rule.name, text);
      queueSheetWrite();
    }
  }

  function newCtx() {
    return {
      mapper,
      values: {},
      rules: new WeakMap(),
      base: doc.baseURI,
      renderImport: renderImportText,
      rawStyle,
      onProperty,
      onAnonLayer,
      onImageRule,
    };
  }

  function readRules(sheet) {
    try {
      return sheet.cssRules;
    } catch {
      return null;
    }
  }

  function withBase(base, fn) {
    const prev = ctx.base;
    ctx.base = base;
    try {
      return fn();
    } finally {
      ctx.base = prev;
    }
  }

  function renderImportText(sheet, href) {
    const rules = readRules(sheet);
    if (rules === null) return renderRemote(sheet.href || href, new Set());
    if (!rules.length) renderHadPending = true;
    return withBase(sheet.href || doc.baseURI, () => X.renderRules(rules, ctx));
  }

  const renderTop = (rule) => X.renderRule(rule, ctx) || PLACEHOLDER;

  function forgetRule(rule) {
    ctx.rules.delete(rule);
    if (rule.cssRules) for (const r of rule.cssRules) forgetRule(r);
  }

  // Cross-origin sheets are unreadable through the CSSOM. The service worker fetches them
  // without credentials; they are parsed into a private sheet here.
  function renderRemote(href, seen) {
    if (!href || seen.has(href)) return '';
    seen.add(href);
    const entry = remote.get(href);
    if (!entry) {
      const pending = { state: 'pending' };
      remote.set(href, pending);
      fetchRemote(href, pending);
      renderHadPending = true;
      return '';
    }
    if (entry.state === 'pending') {
      renderHadPending = true;
      return '';
    }
    if (entry.state !== 'done') return '';
    let out = '';
    for (const imp of entry.imports) {
      let inner = renderRemote(imp.url, seen);
      if (!inner) continue;
      if (imp.layer !== null) {
        if (!imp.layer) continue;
        inner = `@layer ${imp.layer}{${inner}}`;
      }
      if (imp.supports) inner = `@supports (${imp.supports}){${inner}}`;
      out += `@media ${imp.media}{${inner}}`;
    }
    return out + withBase(entry.base, () => X.renderRules(entry.sheet.cssRules, ctx));
  }

  // Leading @import rules of a fetched sheet with their layer/supports/media conditions.
  function splitImports(text, base) {
    const src = text.replace(/\/\*[\s\S]*?\*\//g, '');
    const imports = [];
    const re = /\s*(?:@charset\s+"[^"]*"\s*;|@layer\s+[^{;]+;|@import\s+([^;]+);)/y;
    let i = 0;
    for (;;) {
      re.lastIndex = i;
      const m = re.exec(src);
      if (!m) break;
      i = re.lastIndex;
      if (!m[1]) continue;
      const u = /^(?:url\(\s*(['"]?)(.*?)\1\s*\)|(['"])(.*?)\3)\s*([\s\S]*)$/.exec(m[1].trim());
      if (!u) continue;
      let rest = u[5];
      let layer = null;
      let supports = '';
      const lm = /^layer(?:\(\s*([^)]*?)\s*\))?(?=\s|$)\s*/i.exec(rest);
      if (lm) {
        layer = lm[1] || '';
        rest = rest.slice(lm[0].length);
      }
      const sm = /^supports\(/i.exec(rest);
      if (sm) {
        let depth = 0;
        let j = 0;
        for (; j < rest.length; j++) {
          if (rest[j] === '(') depth++;
          else if (rest[j] === ')' && --depth === 0) break;
        }
        supports = rest.slice(sm[0].length, j).trim();
        rest = rest.slice(j + 1);
      }
      try {
        imports.push({ url: new URL(u[2] ?? u[4], base).href, layer, supports, media: rest.trim() || 'all' });
      } catch {}
    }
    return { imports, body: src.slice(i) };
  }

  async function fetchRemote(href, pending) {
    try {
      const res = await chrome.runtime.sendMessage({ type: 'fetch-css', url: href });
      if (!running || remote.get(href) !== pending) return;
      if (!res || !res.ok) throw new Error(res ? res.error : 'no response');
      const { imports, body } = splitImports(res.text, res.url || href);
      const sheet = new CSSStyleSheet();
      sheet.replaceSync(body);
      remoteText.set(sheet, body);
      remote.set(href, { state: 'done', sheet, imports, base: res.url || href });
      pruneRemote();
    } catch {
      if (!running || remote.get(href) !== pending) return;
      remote.set(href, { state: 'failed' });
    }
    remoteVersion++;
    scheduleScan();
  }

  // Imports are leading rules (possibly after @layer statements), so ordinary sheets cost
  // just one rule lookup, not a walk over their CSS.
  function importsOf(rules) {
    const imports = [];
    for (const rule of rules || []) {
      if (rule instanceof CSSImportRule) imports.push(rule);
      else if (!(rule instanceof CSSLayerStatementRule)) break;
    }
    return imports;
  }

  // Walk the sources, not the render timestamps: an unchanged live override may never
  // render again.
  function pruneRemote() {
    if (!remote.size) return;
    const live = new Set();
    const seen = new Set();
    function keepUrl(href) {
      if (!href || live.has(href)) return;
      live.add(href);
      for (const imp of remote.get(href)?.imports || []) keepUrl(imp.url);
    }
    function keepSheet(sheet) {
      if (!sheet || sheet.disabled || isOurs(sheet) || seen.has(sheet)) return;
      seen.add(sheet);
      const rules = readRules(sheet);
      if (rules === null) keepUrl(sheet.href);
      for (const rule of importsOf(rules)) {
        if (rule.styleSheet) keepSheet(rule.styleSheet);
        else keepUrl(rule.href);
      }
    }
    for (const [root] of scopes) {
      if (root !== doc && !root.host.isConnected) continue;
      for (const sheet of root.styleSheets) keepSheet(sheet);
      for (const sheet of root.adoptedStyleSheets) keepSheet(sheet);
    }
    for (const href of remote.keys()) if (!live.has(href)) remote.delete(href);
  }

  // Override sheets apply on screen only: printing keeps the page's own colors.
  function screenMedia(list) {
    const items = list ? Array.from(list) : [];
    if (!items.length) return 'screen';
    const out = [];
    for (const raw of items) {
      const m = raw.trim();
      const lm = m.toLowerCase();
      if (/^(only\s+)?print\b/.test(lm) || lm === 'not all') continue;
      if (/^not\s+print\b/.test(lm)) out.push('screen');
      else if (/^(only\s+)?screen\b/.test(lm)) out.push(m);
      else if (/^(only\s+)?all\b/.test(lm)) out.push(m.replace(/^(only\s+)?all/i, 'screen'));
      else if (lm.startsWith('(')) out.push(`screen and ${m}`);
      else out.push(m);
    }
    return out.length ? out.join(', ') : 'not all';
  }

  function fullRender(src, entry) {
    const rules = readRules(src);
    renderHadPending = false;
    rawWanted.clear();
    const list = rules && Array.from(rules);
    const render = () => (list
      ? withBase(src.href || doc.baseURI, () => list.map(renderTop).join(''))
      : renderRemote(src.href, new Set()));
    let text = render();
    if (rawWanted.size && recoverRaw()) text = render();
    entry.sheet.replaceSync(MARK + text);
    entry.rules = list;
    entry.aligned = !!list && entry.sheet.cssRules.length === list.length + 1;
    entry.version = version;
    entry.pending = renderHadPending;
    entry.remoteVersion = remoteVersion;
  }

  function insertMirror(sheet, rule, i) {
    try {
      sheet.insertRule(renderTop(rule), i);
    } catch {
      sheet.insertRule(PLACEHOLDER, i);
    }
  }

  // Patches the override by identity diff against the last mirrored rule list. `appended`
  // says that rules were only added at the end (CSS-in-JS), which needs no diff.
  function patch(src, entry, rules, appended = false) {
    const old = entry.rules;
    let pre = 0, suf = 0, list;
    if (appended && rules.length >= old.length && rules[old.length - 1] === old[old.length - 1]) {
      list = old.slice();
      for (pre = old.length; list.length < rules.length;) list.push(rules[list.length]);
    } else {
      list = Array.from(rules);
      while (pre < old.length && pre < list.length && old[pre] === list[pre]) pre++;
      while (suf < old.length - pre && suf < list.length - pre && old[old.length - 1 - suf] === list[list.length - 1 - suf]) suf++;
    }
    const del = old.length - pre - suf;
    const ins = list.length - pre - suf;
    if (!del && !ins) return;
    if (del + ins > Math.max(64, list.length / 2)) {
      fullRender(src, entry);
      return;
    }
    const sheet = entry.sheet;
    withBase(src.href || doc.baseURI, () => {
      for (let k = 0; k < del; k++) sheet.deleteRule(1 + pre);
      for (let k = 0; k < ins; k++) insertMirror(sheet, list[pre + k], 1 + pre + k);
    });
    entry.rules = list;
    if (sheet.cssRules.length !== list.length + 1) fullRender(src, entry);
  }

  function overrideFor(src, deep) {
    if (src.disabled) return null;
    let entry = entries.get(src);
    if (!entry) {
      entry = { sheet: newSheet(), media: null, version: -1, rules: null, aligned: false };
      entries.set(src, entry);
    }
    const media = src.media.mediaText;
    if (entry.media !== media) {
      entry.media = media;
      entry.sheet.media.mediaText = screenMedia(src.media);
    }
    const rules = readRules(src);
    if (entry.version !== version || (rules === null) !== (entry.rules === null)) fullRender(src, entry);
    else if (entry.pending && entry.remoteVersion !== remoteVersion) fullRender(src, entry);
    else if (rules && entry.rules) {
      const old = entry.rules;
      const changed = deep || rules.length !== old.length || rules[0] !== old[0] || rules[rules.length - 1] !== old[old.length - 1];
      if (changed) {
        if (entry.aligned) patch(src, entry, rules);
        else fullRender(src, entry);
      }
    }
    return entry.sheet;
  }

  // Changes reported by the page hook, by sheet index ('d' document.styleSheets, 'a' adopted)
  // as they stand now: sheets whose rule list changed, then rules edited in place. A sheet
  // whose mirror cannot take the change is rendered again by the scan.
  function applyEdits({ sheets, rules, all }) {
    let missed = false;
    const each = ([k, s], apply) => {
      const src = (k === 'd' ? doc.styleSheets : doc.adoptedStyleSheets)[s];
      const entry = src && entries.get(src);
      const list = entry && readRules(src);
      if (list && entry.aligned && entry.version === version && apply(src, entry, list) !== false) return;
      if (entry) entry.version = -1;
      missed = true;
    };
    for (const at of sheets) each(at, (src, entry, list) => patch(src, entry, list, at[2]));
    for (const at of rules) {
      each(at, (src, entry, list) => {
        const i = at[2];
        const rule = entry.rules[i];
        if (!rule || list[i] !== rule) return false;
        forgetRule(rule);
        withBase(src.href || doc.baseURI, () => {
          entry.sheet.deleteRule(i + 1);
          insertMirror(entry.sheet, rule, i + 1);
        });
      });
    }
    if (all) scheduleFullInvalidate();
    if (missed) scheduleScan();
    else scheduleDetect();
  }

  let invalidateTimer = 0;
  function scheduleFullInvalidate() {
    if (invalidateTimer) return;
    invalidateTimer = setTimeout(() => {
      invalidateTimer = 0;
      if (!running) return;
      version++;
      ctx = newCtx();
      scanAll(true);
    }, 200);
  }

  let sheetWriteQueued = false;
  let presText = '';
  let propText = '';
  function queueSheetWrite() {
    if (sheetWriteQueued) return;
    sheetWriteQueued = true;
    queueMicrotask(() => {
      sheetWriteQueued = false;
      if (!running) return;
      // Shared with every shadow root as well as the document. Multiply-blended product
      // pictures otherwise disappear into a recolored black background.
      const media = mapper.mode === 'dark' ? 'img,picture,video,canvas{mix-blend-mode:normal !important;}' : '';
      const pres = `${MARK}@layer omashade-base{${media}${fullscreenVideoCss()}${siteCss()}${scrimCss()}${[...presRules].map(([sel, css]) => `${sel}{${css}}`).join('')}}`;
      const prop = MARK + X.OWN_PROPERTIES + FULLSCREEN_BG_PROPERTY + [...propRules.values()].join('');
      // Replacing a sheet restyles the whole document, so an unchanged one is left alone.
      if (pres !== presText) presSheet.replaceSync(presText = pres);
      if (prop !== propText) propSheet.replaceSync(propText = prop);
    });
  }

  // ---- scopes (the document and each shadow root, open or closed) -------

  class Scope {
    constructor(root) {
      this.root = root;
      this.shadow = root !== doc;
      this.observer = new MutationObserver((m) => onMutations(this, m));
      this.observe();
      if (this.shadow) {
        root.addEventListener('load', onLoad, true);
        // Seen from the document, an event from inside a closed root is retargeted to
        // its host; each root listens itself so nested hosts are found.
        root.addEventListener('omashade:shadow', onShadowEvent);
      }
    }

    observe() {
      this.observer.observe(this.root, { childList: true, subtree: true, attributes: true, attributeFilter: OBSERVED_ATTRS });
    }

    scan(deep = false) {
      const outs = this.shadow ? [presSheet] : [propSheet, presSheet];
      for (const src of this.root.styleSheets) {
        if (baseEl && src.ownerNode === baseEl) continue;
        const o = overrideFor(src, deep);
        if (o) outs.push(o);
      }
      const current = this.root.adoptedStyleSheets;
      const page = current.filter((s) => !isOurs(s));
      for (const src of page) {
        const o = overrideFor(src, deep);
        if (o) outs.push(o);
      }
      outs.push(varsSheet);
      const wanted = page.concat(outs);
      if (wanted.length !== current.length || wanted.some((s, i) => s !== current[i])) {
        this.root.adoptedStyleSheets = wanted;
      }
    }

    destroy() {
      this.observer.disconnect();
      if (this.shadow) {
        this.root.removeEventListener('load', onLoad, true);
        this.root.removeEventListener('omashade:shadow', onShadowEvent);
      }
      this.root.adoptedStyleSheets = this.root.adoptedStyleSheets.filter((s) => !isOurs(s));
    }
  }

  function addScope(root) {
    if (!running || scopes.has(root)) return;
    const scope = new Scope(root);
    scopes.set(root, scope);
    processTree(root);
    discoverShadows(root);
    scope.scan();
  }

  // Open roots are a property read; closed ones need chrome.dom, about 1.5 µs a call.
  function closedRoot(el) {
    try {
      return chrome.dom.openOrClosedShadowRoot(el);
    } catch {
      return null;
    }
  }

  // Walks ask custom elements right away. attachShadow on a built-in host is announced by the
  // hook, except while the host is out of the document (`looseHosts`, from then on). Those
  // and roots made by the parser are looked for in idle time, when `sweepToo` asks for it.
  let looseHosts = false;
  function discoverShadows(node, sweepToo = true) {
    const walker = doc.createTreeWalker(node, NodeFilter.SHOW_ELEMENT);
    for (let el = node.nodeType === 1 ? node : walker.nextNode(); el; el = walker.nextNode()) {
      const root = el.shadowRoot || (el.localName.includes('-') ? closedRoot(el) : null);
      if (root) addScope(root);
    }
    if (!sweepToo) return;
    sweepQueue.add(node);
    if (!sweepId) sweepId = requestIdleCallback(sweep, { timeout: 1000 });
  }

  const sweepQueue = new Set();
  let sweepJob = null;
  let sweepId = 0;
  function sweep(deadline) {
    sweepId = 0;
    // A callback forced by the timeout reports no idle time; it still gets a short slice.
    const end = performance.now() + Math.max(4, deadline.timeRemaining());
    while (running) {
      if (!sweepJob) {
        const node = sweepQueue.values().next().value;
        if (!node) return;
        sweepQueue.delete(node);
        sweepJob = { list: [node, ...node.querySelectorAll(HOST_TAGS)], i: 0 };
      }
      const job = sweepJob;
      while (job.i < job.list.length) {
        const el = job.list[job.i++];
        if (!el.shadowRoot && el.isConnected) {
          const root = closedRoot(el);
          if (root) addScope(root);
        }
        if (!(job.i & 127) && performance.now() > end) {
          sweepId = requestIdleCallback(sweep, { timeout: 1000 });
          return;
        }
      }
      sweepJob = null;
    }
  }

  function stopSweep() {
    cancelIdleCallback(sweepId);
    sweepId = 0;
    sweepJob = null;
    sweepQueue.clear();
  }

  let scanQueued = false;
  let deepQueued = false;
  function scheduleScan(deep = false) {
    if (!running) return;
    if (deep === true) deepQueued = true;
    if (scanQueued) return;
    scanQueued = true;
    queueMicrotask(() => {
      scanQueued = false;
      const d = deepQueued;
      deepQueued = false;
      scanAll(d);
    });
  }

  function scanAll(deep = false) {
    if (!running || orphaned()) return;
    dropDetachedScopes();
    for (const scope of scopes.values()) scope.scan(deep);
    pruneRemote();
    scheduleDetect();
  }

  function dropDetachedScopes() {
    for (const [root, scope] of scopes) {
      if (root !== doc && !root.host.isConnected) {
        scope.destroy();
        scopes.delete(root);
      }
    }
  }

  // Removed elements leave typed-variable rules behind, and removed shadow hosts their
  // scopes. Both are dropped a second after removals, so a page that churns its DOM pays
  // for one pass a second and an idle page for none.
  let tidyTimer = 0;
  function scheduleTidy() {
    if (tidyTimer) return;
    tidyTimer = setTimeout(() => {
      tidyTimer = 0;
      if (!running) return;
      sweepVars();
      dropDetachedScopes();
      pruneRemote();
    }, 1000);
  }

  const isStyleNode = (n) => n.localName === 'style' || (n.localName === 'link' && /\bstylesheet\b/i.test(n.rel));

  function onMutations(scope, mutations) {
    if (!running || orphaned()) return;
    let scan = false;
    let detect = false;
    let removed = false;
    // Apps set inline properties one by one: map each element once per batch.
    const styled = new Set();
    // The parser reports a subtree node by node; walking its root has covered the rest.
    const covered = new Set();
    for (const m of mutations) {
      if (m.type === 'attributes') {
        const t = m.target;
        const a = m.attributeName;
        if (a === 'rel' || a === 'href' || a === 'media' || a === 'disabled') {
          if (t.localName === 'link' || t.localName === 'style') scan = detect = true;
        } else if (a === 'style') styled.add(t);
        else if (a === 'class') detect = true;
        else if (a === 'contenteditable') processTree(t);
        else collectPres(t);
        continue;
      }
      if (m.target === baseEl) continue;
      if (m.target.localName === 'style') scan = detect = true;
      for (const n of m.addedNodes) {
        if (n.nodeType !== 1 || n === baseEl) continue;
        detect = true;
        if (n === doc.documentElement) onNewRoot();
        else if (n === doc.body) onNewBody();
        const seen = covered.has(m.target);
        covered.add(n);
        if (seen) continue;
        if (isStyleNode(n) || (n.firstElementChild && n.querySelector('style,link[rel~="stylesheet" i]'))) scan = true;
        processTree(n);
        discoverShadows(n, looseHosts);
      }
      for (const n of m.removedNodes) {
        if (n === baseEl) {
          queueMicrotask(insertBase);
          continue;
        }
        if (n.nodeType === 1) {
          detect = removed = true;
          if (isStyleNode(n) || (n.firstElementChild && n.querySelector('style,link'))) scan = true;
        }
      }
    }
    for (const t of styled) if (processInline(t)) detect = true;
    if (scan) {
      scope.scan();
      pruneRemote();
    }
    if (detect) {
      scheduleDetect();
      requestScrims();
    }
    if (removed && (varRules.size || scopes.size > 1)) scheduleTidy();
  }

  function onLoad(e) {
    // Fired once a sheet's @imports have arrived (render it again), and by a <style> whenever
    // its text is parsed again, which makes a new sheet (goober edits the text node).
    const { sheet } = e.target;
    if (!sheet || (entries.has(sheet) && !importsOf(readRules(sheet)).length)) return;
    entries.delete(sheet);
    scheduleScan();
  }

  // ---- in-place rewrites -------------------------------------------------

  // Rewrites the color declarations of one declaration block in place: an inline style or
  // a rule inside an anonymous layer. `slot` keeps {orig, mapped, prio} per property and
  // the typed custom properties written, so later calls only touch what changed. With
  // `ownVars` false the typed copies are returned for the caller to place instead.
  function mapStyle(style, slot, canvasBackground = null, ownVars = true) {
    const decls = [];
    const vars = new Map();
    const masked = X.hasUrlMask(style);
    const propRole = (p) => (masked && (p === 'background-color' || p === 'background') ? 'text' : X.roleOf(p));
    let pending = false;
    for (let i = 0; i < style.length; i++) {
      const prop = style[i];
      if (prop.startsWith('--omashade-')) continue;
      const v = style.getPropertyValue(prop);
      if (prop.startsWith('--')) {
        const prio = style.getPropertyPriority(prop);
        for (const [k, tv] of X.typedVars(prop, v, ctx)) vars.set(k, [tv, prio]);
        continue;
      }
      if (!v) {
        pending = true;
        continue;
      }
      if (X.roleOf(prop)) decls.push([prop, v, style.getPropertyPriority(prop)]);
    }
    if (pending) {
      for (const sh of X.VAR_SHORTHANDS) {
        const v = style.getPropertyValue(sh);
        if (v && v.includes('var(')) decls.push([sh, v, style.getPropertyPriority(sh)]);
      }
    }
    const state = slot.state;
    const seen = new Set();
    for (const [prop, v, prio] of decls) {
      seen.add(prop);
      const rec = state.get(prop);
      if (prop === 'background-color' || prop === 'background') {
        // A literal inline color is read back from the slot instead (sourceBackground).
        const source = rec && v === rec.mapped ? rec.orig : v;
        if (ownVars || source.includes('var(')) vars.set(X.PAGE_BG, [X.backgroundColorOf(source), prio]);
      }
      if (rec && v === rec.mapped) {
        rec.prio = prio;
        continue;
      }
      let mapped = canvasBackground && prop === 'background-color' ? canvasBackground : X.transformValue(v, propRole(prop), ctx);
      if (mapped === v) {
        state.delete(prop);
        continue;
      }
      if (!canvasBackground && !ownVars && prio === 'important' && prop === 'background-color') {
        mapped = `var(${FULLSCREEN_BG}, ${mapped})`;
      }
      style.setProperty(prop, mapped, prio);
      state.set(prop, { orig: v, mapped: style.getPropertyValue(prop), prio });
    }
    for (const prop of [...state.keys()]) if (!seen.has(prop)) state.delete(prop);
    const shadow = style.getPropertyValue('box-shadow');
    if (shadow) vars.set(X.OWN_SHADOW, [X.ownShadow(shadow), style.getPropertyPriority('box-shadow')]);

    const stale = [];
    for (let i = 0; i < style.length; i++) {
      if (style[i].startsWith('--omashade-') && (!ownVars || !vars.has(style[i]))) stale.push(style[i]);
    }
    for (const k of stale) style.removeProperty(k);
    if (!ownVars) return vars;
    for (const [k, [v, prio]] of vars) {
      const prev = slot.vars.get(k);
      if (prev && prev[0] === v && prev[1] === prio &&
        (style.getPropertyValue(k) !== '' || Array.prototype.includes.call(style, k))) continue;
      style.setProperty(k, v, prio);
    }
    slot.vars = vars;
  }

  function unmapStyle(style, slot) {
    swapStyle(style, slot, false);
    if (!slot.vars.size) return;
    const own = [];
    for (let i = 0; i < style.length; i++) if (style[i].startsWith('--omashade-')) own.push(style[i]);
    for (const k of own) style.removeProperty(k);
  }

  // Originals back (or the mapped values again) without forgetting the mapping.
  function swapStyle(style, slot, mapped) {
    for (const [prop, rec] of slot.state) {
      const [from, to] = mapped ? [rec.orig, rec.mapped] : [rec.mapped, rec.orig];
      if (style.getPropertyValue(prop) === from) style.setProperty(prop, to, rec.prio);
    }
  }

  // ---- inline styles ----------------------------------------------------

  // Inline colors are rewritten in place so they keep inline precedence (losing to
  // !important rules, animations and :hover the way the originals do). Originals are
  // restored on disable, palette change, print and copy. Editable content is never touched.
  const editable = (el) =>
    doc.designMode === 'on' || el.isContentEditable || (el.parentElement && el.parentElement.isContentEditable);
  // Google Slides composes photos, background images, shapes and SVG text into one
  // WYSIWYG slide canvas; recoloring SVG text independently of slide images makes
  // dark text on light slide backgrounds unreadable.
  const slideArtwork = (el) =>
    googleSlides && !!el.closest && !!el.closest('#pages svg, .punch-filmstrip-thumbnails svg');

  function processTree(node) {
    if (node.nodeType === 1) {
      processInline(node);
      collectPres(node);
    }
    if (node.querySelectorAll && (node.firstElementChild || node instanceof ShadowRoot || node === doc)) {
      for (const el of node.querySelectorAll('[style]')) processInline(el);
      for (const el of node.querySelectorAll(PRES_SELECTOR)) collectPres(el);
    }
  }

  const inlineKey = (el) => (el.getAttribute('style') || '').replace(MOTION, '').trim();

  // Maps an element's inline colors. True when the page changed something that matters.
  function processInline(el) {
    if (!running || printing || el.nodeType !== 1 || el === baseEl) return false;
    if (copying) {
      copying.deferred.add(el);
      return false;
    }
    const style = el.style;
    if (!style) return false;
    if (editable(el) || slideArtwork(el)) {
      restoreInline(el);
      return false;
    }
    // Our own writes come back as mutations with the key they left behind.
    const key = inlineKey(el);
    if (key === (inlineKeys.get(el) ?? '')) return false;
    let slot = inline.get(el);
    if (!slot && !INLINE_COLOR.test(key)) {
      inlineKeys.set(el, key);
      return true;
    }
    ctx.base = doc.baseURI;
    const fresh = !slot;
    if (fresh) slot = { state: new Map(), vars: new Map(), rule: null, id: '', varsText: '' };
    // The variable switches canvas backgrounds to black in fullscreen, including
    // inline !important backgrounds, without rewriting styles during playback.
    const canvasBackground = youtube && el.matches(YOUTUBE_CANVAS)
      ? `var(--omashade-youtube-fullscreen-bg, ${mapper.swatch.bg})` : null;
    placeVars(el, slot, mapStyle(style, slot, canvasBackground, false));
    if (slot.state.size || slot.rule) {
      if (fresh) {
        inline.set(el, slot);
        touched.add(new WeakRef(el));
      }
    } else if (!fresh) inline.delete(el);
    inlineKeys.set(el, inlineKey(el));
    return true;
  }

  function restoreInline(el) {
    inlineKeys.delete(el);
    const slot = inline.get(el);
    if (!slot) return;
    inline.delete(el);
    dropVars(el, slot);
    unmapStyle(el.style, slot);
  }

  function restoreAllInline() {
    for (const ref of touched) {
      const el = ref.deref();
      if (el) restoreInline(el);
    }
    touched.clear();
    inlineKeys = new WeakMap();
    // Rules of collected elements.
    if (varsSheet && varRules.size) varsSheet.replaceSync(MARK);
    varRules.clear();
  }

  // ---- inline custom properties -----------------------------------------

  // Typed copies of inline custom properties go into one varsSheet rule per element, not
  // into the style attribute. Meta apps declare their whole theme (about 1000 variables)
  // inline on wrapper divs: four copies each, written one by one, made those attributes
  // 200 KB, and page observers that read every ancestor's style froze the tab.
  function placeVars(el, slot, vars) {
    let text = '';
    for (const [k, [v, prio]] of vars) text += `${k}:${v}${prio ? '!important' : ''};`;
    if (!text) {
      dropVars(el, slot);
      return;
    }
    if (!slot.rule) {
      slot.id = String(++varsSeq);
      const rules = varsSheet.cssRules;
      slot.rule = rules[varsSheet.insertRule(`[${VARS_ATTR}="${slot.id}"]${VARS_SPEC}{}`, rules.length)];
      slot.varsText = '';
      varRules.set(slot.rule, new WeakRef(el));
    }
    if (slot.varsText !== text) {
      slot.rule.style.cssText = text;
      slot.varsText = text;
    }
    if (el.getAttribute(VARS_ATTR) !== slot.id) el.setAttribute(VARS_ATTR, slot.id);
  }

  function forgetVars(el, slot) {
    varRules.delete(slot.rule);
    inlineKeys.delete(el);
    slot.rule = null;
    slot.varsText = '';
    if (el.getAttribute(VARS_ATTR) === slot.id) el.removeAttribute(VARS_ATTR);
  }

  function dropVars(el, slot) {
    if (!slot.rule) return;
    const i = Array.prototype.indexOf.call(varsSheet.cssRules, slot.rule);
    if (i >= 0) varsSheet.deleteRule(i);
    forgetVars(el, slot);
  }

  // Rules of elements that left the document. A reinserted element is mapped again.
  function sweepVars() {
    const dead = new Set();
    for (const [rule, ref] of varRules) {
      const el = ref.deref();
      if (el && el.isConnected) continue;
      dead.add(rule);
      const slot = el && inline.get(el);
      if (slot && slot.rule === rule) forgetVars(el, slot);
      else varRules.delete(rule);
    }
    if (!dead.size) return;
    const rules = varsSheet.cssRules;
    for (let i = rules.length - 1; i >= 0; i--) if (dead.has(rules[i])) varsSheet.deleteRule(i);
  }

  // ---- anonymous layers -------------------------------------------------

  // An anonymous @layer cannot be re-entered: a copy would become a new, later layer and
  // beat the page's later layers. Its colors are rewritten in the page's own CSSOM instead,
  // which keeps the exact cascade position (cross-origin sheets are read-only and stay
  // unthemed). Called while rendering the block (or an `@import … layer`).
  function onAnonLayer(rule) {
    if (printing || remoteText.has(rule.parentStyleSheet)) return;
    const rules = rule instanceof CSSImportRule ? rule.styleSheet && readRules(rule.styleSheet) : rule.cssRules;
    if (!rules) return;
    // url() stays as written: the rule keeps its own base URL.
    withBase(null, () => mapAnon(rules));
  }

  function mapAnon(rules) {
    for (const r of rules) {
      if (r.style) {
        let slot = anonSlots.get(r.style);
        const fresh = !slot;
        if (fresh) slot = { state: new Map(), vars: new Map() };
        mapStyle(r.style, slot);
        if (fresh && (slot.state.size || slot.vars.size)) {
          anonSlots.set(r.style, slot);
          anonTouched.add(new WeakRef(r.style));
        }
      }
      if (r instanceof CSSPropertyRule) onProperty(r);
      else if (r instanceof CSSImportRule) {
        const inner = r.styleSheet && readRules(r.styleSheet);
        if (inner) mapAnon(inner);
      }
      if (r.cssRules) mapAnon(r.cssRules);
    }
  }

  function swapAnon(mapped) {
    for (const ref of anonTouched) {
      const style = ref.deref();
      const slot = style && anonSlots.get(style);
      if (slot) swapStyle(style, slot, mapped);
    }
  }

  function restoreAllAnon() {
    for (const ref of anonTouched) {
      const style = ref.deref();
      const slot = style && anonSlots.get(style);
      if (!slot) continue;
      anonSlots.delete(style);
      unmapStyle(style, slot);
    }
    anonTouched.clear();
  }

  // ---- copy -------------------------------------------------------------

  // Copy and cut serialize computed colors into the clipboard HTML, own sheets included.
  // For the default action the page gets its own colors back (own sheets off, inline
  // originals around the selection, anonymous-layer originals); everything is re-applied
  // in the next animation frame, before anything is painted. (Drag data is serialized
  // before dragstart fires, so drags cannot be fixed this way.)
  const within = (anc, n) => {
    for (; n; n = n.parentNode || n.host) if (n === anc) return true;
    return false;
  };

  function onCopy() {
    if (!running || copying) return;
    const sel = getSelection();
    if (!sel || !sel.rangeCount || sel.isCollapsed) return;
    const anc = sel.getRangeAt(0).commonAncestorContainer;
    const sheets = ownSheets();
    for (const s of sheets) s.disabled = true;
    swapAnon(false);
    const restored = [];
    for (const ref of touched) {
      const el = ref.deref();
      if (!el) touched.delete(ref);
      else if (inline.has(el) && (within(anc, el) || within(el, anc))) {
        touched.delete(ref);
        restoreInline(el);
        restored.push(el);
      }
    }
    copying = { sheets, restored, deferred: new Set() };
    requestAnimationFrame(endCopy);
    setTimeout(endCopy, 250);
  }

  function endCopy() {
    const c = copying;
    if (!c) return;
    copying = null;
    for (const s of c.sheets) s.disabled = false;
    if (!running) return;
    swapAnon(true);
    for (const el of c.restored) processInline(el);
    for (const el of c.deferred) processInline(el);
  }

  // ---- presentational attributes ----------------------------------------

  const quote = (v) => `"${v.replace(/[\\"]/g, '\\$&').replace(/[\n\r\f]/g, (c) => `\\${c.charCodeAt(0).toString(16)} `)}"`;

  function addPres(selector, prop, color, role, source) {
    if (presRules.has(selector)) return;
    const css = `${prop}:${C.format(mapper.map(color, role))}${source ? `;${source}:${C.format(color)}` : ''}`;
    presRules.set(selector, css);
    const layer = presSheet.cssRules[1];
    if (layer) layer.insertRule(`${selector}{${css}}`, layer.cssRules.length);
    else queueSheetWrite();
  }

  // bgcolor="#fff", <font color>, <body text/link>, SVG fill="#000": one rule per distinct
  // value in the lowest layer, so any page CSS (hover fills, highlight classes) still wins.
  function collectPres(el) {
    if (!running || el.nodeType !== 1 || slideArtwork(el)) return;
    const legacy = (attr, sel, prop, role, source) => {
      const v = el.getAttribute(attr);
      const c = v !== null && C.parseLegacy(v);
      if (c) addPres(sel.replaceAll('$', `[${attr}=${quote(v)} i]`), prop, c, role, source);
    };
    if (el.hasAttribute('bgcolor')) legacy('bgcolor', '$', 'background-color', 'bg', X.PAGE_BG);
    const name = el.localName;
    if (name === 'font') legacy('color', 'font$', 'color', 'text');
    if (name === 'body') {
      legacy('text', 'body$', 'color', 'text');
      legacy('link', 'body$ :link', 'color', 'text');
      legacy('vlink', 'body$ :visited', 'color', 'text');
      legacy('alink', 'body$ :link:active,body$ :visited:active', 'color', 'text');
    }
    if (el.namespaceURI === SVG_NS) {
      const scope = googleSlides ? ':not(#pages svg *,.punch-filmstrip-thumbnails svg *)' : '';
      for (const attr of ['fill', 'stroke', 'stop-color', 'flood-color']) {
        const v = el.getAttribute(attr);
        const c = v && C.parse(v);
        if (c) addPres(`[${attr}=${quote(v)}]${scope}`, attr, c, 'text');
      }
    }
  }

  // ---- text over light background pictures -------------------------------

  // A pastel promo panel or a bright hero picture keeps its pixels while the dark copy
  // designed for it turns light (Boozt's Club Boozt popup: 1.15:1). An element with text
  // directly over a covering, mostly opaque, light picture gets an inset scrim in the
  // palette background: box-shadow paints over the background and under the content,
  // changes no layout, and goes away with one attribute. Dark palettes only.
  const SCRIM_ATTR = 'data-omashade-scrim';
  const SCRIM_ALPHA = 0.8;
  const imageSelectors = new Set();
  const imageStats = new Map(); // absolute URL → stats, null (unusable) or a pending promise
  const scrims = new Map(); // element → { id, shadow }
  let scrimNext = 0;
  let scrimTimer = 0;
  let scrimAfter = 0;

  // Called while rendering a rule whose background has a url(). Pseudo-elements and
  // nested relative selectors cannot be queried, so CSS.supports filters them out.
  function onImageRule(sel) {
    if (imageSelectors.has(sel) || imageSelectors.size >= 2000) return;
    try {
      if (!CSS.supports(`selector(${sel})`)) return;
    } catch {
      return;
    }
    imageSelectors.add(sel);
    requestScrims();
  }

  // At most one pass a second, and 5 % of the time: a carousel's DOM churn must not turn
  // into steady work.
  function requestScrims(delay = 300) {
    if (!running || scrimTimer) return;
    const wait = Math.max(delay, scrimAfter - performance.now());
    scrimTimer = setTimeout(() => {
      scrimTimer = 0;
      const from = performance.now();
      scrimPass();
      const now = performance.now();
      scrimAfter = now + Math.max(1000, 20 * (now - from));
    }, wait);
  }

  function scrimPass() {
    if (!running) return;
    if (mapper.mode !== 'dark') {
      clearScrims();
      return;
    }
    const query = imageSelectors.size ? `${[...imageSelectors].join(',')},[style*="url("]` : '[style*="url("]';
    const seen = new Set();
    let budget = 400;
    for (const root of scopes.keys()) {
      let list = [];
      try {
        list = root.querySelectorAll(query);
      } catch {}
      for (const el of list) {
        if (budget-- <= 0) break;
        seen.add(el);
        checkScrim(el);
      }
    }
    for (const el of [...scrims.keys()]) {
      if (!el.isConnected || (budget > 0 && !seen.has(el))) setScrim(el, false);
    }
  }

  function checkScrim(el) {
    if (el.closest('.html5-video-player, [class*="video-player"]')) return setScrim(el, false);
    const r = el.getBoundingClientRect();
    if (r.width < 64 || r.height < 24) return setScrim(el, false);
    const cs = getComputedStyle(el);
    const m = /url\((["']?)(.*?)\1\)/.exec(cs.backgroundImage);
    if (!m) return setScrim(el, false);
    const stats = statsFor(m[2]);
    if (stats instanceof Promise) return; // keep the current state until it is known
    const light = stats && stats.color && stats.cover > 0.6 && C.luminance(stats.color) > 0.4;
    // A picture sized to the box (cover, 100%, tiled, or an SVG without its own size)
    // is the backdrop; an icon or a sprite slice is not.
    const covers = stats && (/cover|contain|100%/.test(cs.backgroundSize) || !/no-repeat/.test(cs.backgroundRepeat) ||
      !stats.width || (stats.width >= r.width * 0.6 && stats.height >= r.height * 0.6));
    setScrim(el, !!(light && covers && (textOver(el, el, null) || textBeside(el, r))));
  }

  const containerOf = (el) => el.parentElement || (el.parentNode && el.parentNode.host) || null;

  function hasOverlappingVideo(container, box) {
    for (const v of container.querySelectorAll('video')) {
      const vr = v.getBoundingClientRect();
      if (vr.width >= box.width * 0.5 && vr.height >= box.height * 0.5 &&
        vr.right > box.left && vr.left < box.right && vr.bottom > box.top && vr.top < box.bottom) return true;
    }
    return false;
  }

  // A picture layer is often a few levels away from the copy it sits behind (Sleeknote:
  // form > … > .column-bg, copy under form > ul > li > …). Look in nearby containers,
  // but stop once one is much larger than the picture or hosts a video player.
  function textBeside(el, r) {
    let c = containerOf(el);
    for (let k = 0; c && k < 5; k++, c = containerOf(c)) {
      if (hasOverlappingVideo(c, r)) return false;
      if (textOver(c, el, r)) return true;
      const cr = c.getBoundingClientRect();
      if (cr.width * cr.height > r.width * r.height * 4) return false;
    }
    return false;
  }

  // Some visible text whose nearest painted surface is this picture, not a card or button
  // of its own. Inside the element itself (`box` null), or, for a picture layer behind
  // sibling content (Sleeknote's absolutely positioned, z-index:-1 .column-bg), text in
  // the layer's container that overlaps `box`.
  function textOver(container, el, box) {
    if (!container) return false;
    const walker = doc.createTreeWalker(container, NodeFilter.SHOW_TEXT);
    const range = box && doc.createRange();
    let n = 0;
    for (let t = walker.nextNode(); t && n < (box ? 150 : 40); t = walker.nextNode()) {
      if (!t.data.trim()) continue;
      n++;
      if (box) {
        if (el.contains(t)) continue;
        range.selectNodeContents(t);
        const tr = range.getBoundingClientRect();
        if (!tr.width || tr.right < box.left || tr.left > box.right || tr.bottom < box.top || tr.top > box.bottom) continue;
      }
      let own = false;
      for (let a = t.parentElement; a && a !== container; a = a.parentElement) {
        const s = getComputedStyle(a);
        const bg = C.parse(s.backgroundColor);
        if ((bg && bg.a > 0.5) || s.backgroundImage.includes('url(')) {
          own = true;
          break;
        }
      }
      if (!own && t.parentElement && t.parentElement.getClientRects().length) return true;
    }
    return false;
  }

  function statsFor(url) {
    if (imageStats.has(url)) return imageStats.get(url);
    const pending = loadStats(url).then(
      (s) => imageStats.set(url, s || null),
      () => imageStats.set(url, null),
    ).then(() => requestScrims(50));
    imageStats.set(url, pending);
    if (imageStats.size > 500) imageStats.delete(imageStats.keys().next().value);
    return pending;
  }

  // Same-origin, data: and blob: pictures are drawn here; others go through the worker's
  // anonymous, public-only fetch, which answers with numbers (or SVG text to draw here).
  async function loadStats(url) {
    let u;
    try {
      u = new URL(url);
    } catch {
      return null;
    }
    if (u.protocol === 'data:' || u.protocol === 'blob:' || u.origin === location.origin) return drawStats(u.href);
    if (!/^https?:$/.test(u.protocol)) return null;
    const res = await chrome.runtime.sendMessage({ type: 'image-stats', url: u.href });
    if (!res || !res.ok) return null;
    if (res.stats) return res.stats;
    if (typeof res.svg !== 'string') return null;
    const blob = URL.createObjectURL(new Blob([res.svg], { type: 'image/svg+xml' }));
    try {
      return await drawStats(blob);
    } finally {
      URL.revokeObjectURL(blob);
    }
  }

  function drawStats(src) {
    return new Promise((resolve) => {
      const img = new Image();
      img.onload = () => {
        try {
          const g = new OffscreenCanvas(16, 16).getContext('2d');
          g.drawImage(img, 0, 0, 16, 16);
          resolve(C.sampleStats(g.getImageData(0, 0, 16, 16).data, img.naturalWidth, img.naturalHeight));
        } catch {
          resolve(null);
        }
      };
      img.onerror = () => resolve(null);
      img.src = src;
    });
  }

  function setScrim(el, on) {
    const rec = scrims.get(el);
    if (on && !rec) {
      const id = String(++scrimNext);
      // The element's own (themed) shadow stays under the scrim through OWN_SHADOW, which
      // follows :hover, class changes and palette rebuilds. The shadow it has now only
      // covers sources that are not mirrored (a stylesheet that could not be read).
      const shadow = getComputedStyle(el).boxShadow;
      scrims.set(el, { id, shadow: shadow === 'none' ? '0 0 #0000' : shadow });
      el.setAttribute(SCRIM_ATTR, id);
      queueSheetWrite();
    } else if (!on && rec) {
      scrims.delete(el);
      if (el.getAttribute(SCRIM_ATTR) === rec.id) el.removeAttribute(SCRIM_ATTR);
      queueSheetWrite();
    }
  }

  function clearScrims() {
    for (const el of [...scrims.keys()]) setScrim(el, false);
  }

  function scrimCss() {
    if (!scrims.size) return '';
    const bg = C.parse(mapper.swatch.bg);
    const veil = `rgba(${Math.round(bg.r)}, ${Math.round(bg.g)}, ${Math.round(bg.b)}, ${SCRIM_ALPHA})`;
    // The own shadow can substitute to `none` (box-shadow: var(--shadow, none)), which is
    // invalid inside a list and would void the veil with it.
    const own = (shadow) => `if(style(${X.OWN_SHADOW}: none): 0 0 #0000; else: var(${X.OWN_SHADOW},${shadow}))`;
    let css = '';
    for (const { id, shadow } of scrims.values()) {
      css += `[${SCRIM_ATTR}="${id}"]{box-shadow:inset 0 0 0 100vmax ${veil},${own(shadow)} !important}`;
    }
    return css;
  }

  // ---- base layer --------------------------------------------------------

  // Canvas pixels are out of reach of CSS colors, so the grid goes through one sRGB color
  // matrix: invert + hue-rotate(180deg) (light cells dark, hues kept), then black→bg and
  // white→fg. All three steps are affine, so they fold into out = fg − (fg−bg)·H·in.
  // A light palette needs no inversion (white→bg is already light), and without the
  // inversion a hue rotation would turn blue cells orange, so H is the identity there.
  const HUE_180 = [[-0.574, 1.43, 0.144], [0.426, 0.43, 0.144], [0.426, 1.43, -0.856]];
  const SAME_HUE = [[1, 0, 0], [0, 1, 0], [0, 0, 1]];
  function matrixValues(surface, fgHex, scale = 1) {
    const bg = C.parse(surface);
    const fg = C.parse(fgHex);
    if (!bg || !fg) return null;
    const H = C.toOklab(fg).L > C.toOklab(bg).L ? HUE_180 : SAME_HUE;
    return ['r', 'g', 'b'].map((k, i) => {
      const d = ((fg[k] - bg[k]) / 255) * scale;
      return [...H[i].map((h) => +(-d * h).toFixed(4)), 0, +(fg[k] / 255).toFixed(4)].join(' ');
    }).join(' ') + ' 0 0 0 1 0';
  }

  function placeFilter(id, values) {
    if (!values) return;
    if (!rampEl) {
      // Built node by node: Trusted Types pages (Google Docs) refuse innerHTML strings.
      rampEl = doc.createElementNS(SVG_NS, 'svg');
      rampEl.setAttribute('data-omashade', 'ramp');
      rampEl.setAttribute('aria-hidden', 'true');
      rampEl.setAttribute('style', 'position:absolute;width:0;height:0;overflow:hidden');
    }
    let filter = rampEl.querySelector(`#${id}`);
    if (!filter) {
      filter = doc.createElementNS(SVG_NS, 'filter');
      filter.setAttribute('id', id);
      filter.setAttribute('color-interpolation-filters', 'sRGB');
      filter.appendChild(doc.createElementNS(SVG_NS, 'feColorMatrix')).setAttribute('type', 'matrix');
      rampEl.appendChild(filter);
    }
    filter.querySelector('feColorMatrix').setAttribute('values', values);
    if (!rampEl.isConnected && doc.documentElement) doc.documentElement.appendChild(rampEl);
  }

  function fullscreenVideoCss() {
    // :has() makes every DOM change on the page dearer, so these rules exist only while needed.
    if (!doc.fullscreenElement && !ancestorFullscreen) return '';
    // Fullscreen video players (and embedded player iframes like Crunchyroll's Vilos)
    // paint letterboxing on the fullscreen element, its ::backdrop, wrapper ancestors of
    // <video>, and <video> itself. Keep those surfaces pitch black on every theme while
    // leaving sibling controls/menus and non-video fullscreen untouched.
    const black = `${FULLSCREEN_BG}:#000 !important;background-color:#000 !important;`;
    const fsTargets = [
      'video:fullscreen',
      'iframe:fullscreen',
      ':fullscreen:has(video)',
      `:fullscreen[${FULLSCREEN_IFRAME_ATTR}]`,
    ];
    const ancestors = [
      ':fullscreen :is(:has(video),video)',
      `:fullscreen[${FULLSCREEN_IFRAME_ATTR}] :is(:has(iframe),iframe)`,
      ':host(:fullscreen) :is(:has(video),video)',
      `:root[${FULLSCREEN_ANCESTOR_ATTR}]:has(video)`,
      `:root[${FULLSCREEN_ANCESTOR_ATTR}] :is(:has(video),video)`,
    ];
    return `${fsTargets.join(',')}{${black}}` +
      `${fsTargets.map((sel) => `${sel}::backdrop`).join(',')}{background-color:#000 !important;}` +
      `${ancestors.join(',')}{${black}}`;
  }

  function siteCss() {
    let css = '';
    const s = mapper.swatch;
    if (canvasApp) {
      placeFilter(RAMP_ID, matrixValues(s[canvasApp.surface] || s.bg, s.fg));
      css += `${canvasApp.sel}{filter:url(#${RAMP_ID}) !important;}`;
    }
    if (googleHost && mapper.mode === 'dark') {
      // Slightly compressed slope so #444746 / #5f6368 Material icons land crisp near fg.
      placeFilter(ICON_ID, matrixValues(s.bg, s.fg, 0.78));
      css += `:root{--omashade-icon-filter:url(#${ICON_ID});}`;
    }
    if (googleDocsSuite) {
      // Share button and masked toolbar icons paint their glyph via background-color
      // behind a CSS mask-image; match them to their container's foreground color.
      css += '.apps-share-sprite,.docs-icon-masked-image{background-color:currentColor !important;}';
      if (mapper.mode === 'dark') {
        // Toolbar/menu sprites ship as monochrome grey-medium SVGs in ::before content;
        // tint them to the palette foreground while keeping colored app brand marks intact.
        css += '.docs-icon-img:not(.docs-branding-icon-img):not(.docs-icon-masked-image)' +
          ':not([class*="docs-icon-docs-"]):not([class*="docs-icon-sheets-"])' +
          ':not([class*="docs-icon-slides-"]):not([class*="docs-icon-forms-"])' +
          ':not([class*="docs-icon-drawing-"]):not([class*="docs-icon-drive-"])' +
          `{filter:url(#${ICON_ID}) !important;}`;
      }
      if (googleSlides) css += '#pages svg:not([fill]),.punch-filmstrip-thumbnails svg:not([fill]){fill:#000;}';
    }
    if (googleMaps && mapper.mode === 'dark') {
      // The Google Apps grid button floats over bright unthemed map tiles; give it a subtle backing.
      css += `#gbwa .gb_C{background-color:color-mix(in srgb,${s.bg} 84%,transparent) !important;border-radius:50%;}`;
    }
    if (googleFonts && mapper.mode === 'dark') {
      css += `.star-button{color:${s.button} !important;}`;
    }
    if (googleDevelopers && mapper.mode === 'dark') {
      css += 'img.devsite-site-logo{filter:brightness(1.45) contrast(1.05) !important;}';
    }
    if (gmail) {
      // Gmail has nested scroll containers and its own WebKit scrollbar rules.
      // Mapping a thumb's background as a surface makes it almost as dark as
      // the track. Cover both scrollbar APIs without changing their geometry.
      // Inbox rows need explicit text/surface pairs: Gmail's subdued text and
      // native theme colors can otherwise collapse onto the same palette step.
      const unread = mapper.mode === 'light' ? s.paper : s.button;
      const selBg = C.contrast(C.parse(s.fg), C.parse(s.selection)) >= 4.5 ? s.selection : s.field;
      css += `*{scrollbar-color:${s.thumb} ${s.bg} !important;}` +
        `::-webkit-scrollbar-thumb{background-color:${s.thumb} !important;}` +
        `::-webkit-scrollbar-thumb:hover{background-color:${s.fg} !important;}` +
        `::-webkit-scrollbar-track{background-color:${s.bg} !important;}` +
        `.zA{background-color:${s.bg} !important;color:${s.fg} !important;}` +
        `.zA.zE{background-color:${unread} !important;}` +
        `.zA:hover{background-color:${s.field} !important;}` +
        `.zA.x7{background-color:${selBg} !important;}` +
        `.zA :is(.yW,.y6,.y2,.xW,.zF,.bog,.bqe){color:${s.fg} !important;}` +
        `.a3s{color:${s.fg} !important;}`;
    }
    if (youtube) {
      // Keep the watch-page canvas in the palette even when YouTube supplies its native
      // background on a different wrapper or swaps its color-token stylesheet. The first
      // layer's important declaration wins over important page rules; inline backgrounds
      // are mapped to the same swatch by processInline with the usual restoration tracking.
      // This lives in the screen-only adopted sheet, independently of page style-src CSP.
      // Ambient mode paints blurred video frames on canvases far around the player (over
      // the masthead too); hidden, the surround is the palette background.
      // Fullscreen's top-layer player and its video surfaces must keep letterboxing
      // black with every palette, and player controls over video pixels keep dark scrims
      // and white icons regardless of theme polarity.
      const fullscreen = ':fullscreen,.html5-video-player.ytp-fullscreen';
      const videoSurfaces = '#movie_player,.html5-video-container,video';
      css += `${YOUTUBE_CANVAS}{background-color:var(--omashade-youtube-fullscreen-bg, ${s.bg}) !important;}` +
        `:is(${fullscreen}){--omashade-youtube-fullscreen-bg:#000 !important;background-color:#000 !important;}` +
        `:is(${fullscreen}) :is(${videoSurfaces}){background-color:#000 !important;}` +
        ':fullscreen::backdrop{background-color:#000 !important;}#cinematics{display:none !important;}' +
        '.html5-video-player .ytp-large-play-button-bg{fill:rgba(24,24,24,0.82) !important;}' +
        '.html5-video-player .ytp-large-play-button:is(:hover,:focus-visible) .ytp-large-play-button-bg{fill:#f03 !important;}' +
        '.html5-video-player .ytp-large-play-button path:not(.ytp-large-play-button-bg){fill:#fff !important;}' +
        '.html5-video-player :is(.ytp-chrome-top,.ytp-chrome-bottom){color:#eee !important;fill:#fff !important;}' +
        '.html5-video-player :is(.ytp-chrome-top,.ytp-chrome-bottom) svg{fill:#fff !important;}' +
        '.html5-video-player .ytp-play-progress,.html5-video-player .ytp-scrubber-button{background-color:#f03 !important;}' +
        '.html5-video-player .ytp-gradient-bottom{background-image:linear-gradient(to top,rgba(0,0,0,0.65),transparent) !important;}' +
        '.html5-video-player .ytp-gradient-top{background-image:linear-gradient(to bottom,rgba(0,0,0,0.55),transparent) !important;}';
    }
    return css;
  }

  // First node in the document: declares the lowest cascade layer. Its normal declarations
  // stand in for UA defaults. Screen only.
  // A top-level page without a background shows the browser's white canvas, which the
  // base layer replaces. A frame without one is transparent instead: overlays (Braze
  // in-app messages, chat widgets) draw a translucent scrim in a full-screen iframe, so
  // painting that frame's canvas would hide the page under an opaque slab.
  const topFrame = (() => {
    try {
      return self === top;
    } catch {
      return false;
    }
  })();

  function baseCss() {
    const s = mapper.swatch;
    const canvas = topFrame ? `background-color:${s.bg};` : '';
    // Chrome paints an opaque canvas behind a frame whose root color-scheme differs from
    // its <iframe> element's (Braze sets color-scheme:normal there). Every themed frame
    // document gets this scheme, so the elements embedding them get it too.
    // fill: SVG's initial fill is black and no page rule states it (Boozt's <svg><use>
    // logo), so like `color` it starts from the foreground; fills a page sets still win.
    return `@layer omashade-base{
:root{color-scheme:${mapper.mode} !important;${canvas}color:${s.fg};fill:${s.fg};scrollbar-color:${s.thumb} ${s.bg};accent-color:${s.accent}}
iframe,frame{color-scheme:${mapper.mode} !important}
input:not([type=checkbox],[type=radio],[type=range],[type=color],[type=file],[type=image],[type=button],[type=submit],[type=reset]),textarea,select{background-color:${s.field};color:${s.fg};border-color:${s.border}}
button,input[type=button],input[type=submit],input[type=reset]{background-color:${s.button};color:${s.fg};border-color:${s.border}}
::placeholder{color:${s.muted};opacity:1}
a:link{color:${s.link}}
a:visited{color:${s.visited}}
mark{background-color:${s.mark};color:${s.fg}}
::selection{background-color:${s.selection} !important;color:${s.selectionText} !important}
}`;
  }

  function insertBase() {
    if (!running) return;
    const rootEl = doc.documentElement;
    if (!rootEl) return;
    if (!baseEl) {
      baseEl = doc.createElement('style');
      baseEl.setAttribute('data-omashade', 'base');
      baseEl.media = 'screen';
      baseEl.textContent = baseCss();
    }
    if (baseEl.parentNode !== rootEl || rootEl.firstChild !== baseEl) rootEl.insertBefore(baseEl, rootEl.firstChild);
  }

  // document.open()/write() replaced the whole tree.
  function onNewRoot() {
    insertBase();
    const scope = scopes.get(doc);
    if (scope) scope.observe();
    addListeners();
    onNewBody();
  }

  function onNewBody() {
    watchRootAttrs();
    scheduleDetect();
  }

  // ---- page background detection ----------------------------------------

  // An element's own background under the theme (X.PAGE_BG); null when it has none.
  function sourceBackground(el) {
    const rec = inline.get(el)?.state.get('background-color');
    const c = C.parse(rec ? rec.orig : el.style.backgroundColor || getComputedStyle(el).getPropertyValue(X.PAGE_BG));
    return c && c.a > 0.5 ? c : null;
  }

  // Find full-page surfaces under sample points, ignoring fixed/sticky overlays.
  function pageCandidates() {
    const surfaces = new Set();
    const vw = innerWidth, vh = innerHeight;
    if (vw && vh) {
      for (const [x, y] of [[0.5, 0.5], [0.5, 0.25], [0.5, 0.75]]) {
        let candidates = [];
        for (let el = doc.elementFromPoint(vw * x, vh * y); el && el !== doc.body && el !== doc.documentElement; el = el.parentElement) {
          const cs = getComputedStyle(el);
          if (cs.position === 'fixed' || cs.position === 'sticky' || parseFloat(cs.opacity) < 1) {
            candidates = [];
            continue;
          }
          candidates.push(el);
        }
        for (const el of candidates) {
          const r = el.getBoundingClientRect();
          if (r.width >= vw * 0.9 && r.height >= vh * 0.9) surfaces.add(el);
        }
      }
    }
    return [...surfaces];
  }

  // The innermost opaque full-page surface, then root/body, then the canvas default.
  function pageBackground() {
    for (const el of [...pageCandidates(), doc.documentElement, doc.body]) {
      const c = sourceBackground(el);
      if (c) return c;
    }
    const scheme = doc.documentElement.style.colorScheme ||
      getComputedStyle(doc.documentElement).getPropertyValue(X.PAGE_SCHEME);
    return C.parse(/dark/.test(scheme) && !/light/.test(scheme) ? '#121212' : '#fff');
  }

  function ownSheets() {
    const own = [];
    if (baseEl && baseEl.sheet) own.push(baseEl.sheet);
    for (const scope of scopes.values()) for (const s of scope.root.adoptedStyleSheets) if (isOurs(s)) own.push(s);
    return own;
  }

  function detectSite() {
    if (!running || !doc.body) return;
    if (copying) {
      scheduleDetect();
      return;
    }
    // YouTube exposes its native color mode on <html dark>; its watch page paints the
    // canvas on wrappers that come and go.
    if (youtube) updateSiteBackground(C.parse(doc.documentElement.hasAttribute('dark') ? '#0f0f0f' : '#fff'));
    else updateSiteBackground(pageBackground());
  }

  function updateSiteBackground(col) {
    const L = Math.round(C.toOklab(col).L * 100) / 100;
    if (!siteLMeasured || (L < 0.5) !== (siteL < 0.5) || Math.abs(L - siteL) >= 0.03) {
      siteLMeasured = true;
      if (L !== siteL) {
        siteL = L;
        if (topFrame) chrome.runtime.sendMessage({ type: 'site-lightness', L }).catch(() => {});
        rebuild();
      }
    }
  }

  let detectTimer = 0;
  function scheduleDetect(delay = 200) {
    // Coalesce bursts without postponing detection indefinitely on a busy feed.
    if (detectTimer) return;
    detectTimer = setTimeout(() => {
      detectTimer = 0;
      detectSite();
    }, delay);
  }

  const rootAttrObserver = new MutationObserver(() => scheduleDetect());

  function watchRootAttrs() {
    rootAttrObserver.disconnect();
    if (!doc.documentElement) return;
    // Inline style changes are already tracked by the scope observer, which can tell
    // page writes apart from our mapped writes.
    const opts = { attributes: true, attributeFilter: ['class', 'data-theme', 'data-color-mode', 'theme', 'dark'] };
    rootAttrObserver.observe(doc.documentElement, opts);
    if (doc.body) rootAttrObserver.observe(doc.body, opts);
  }

  // ---- lifecycle ---------------------------------------------------------

  function rebuild() {
    restoreAllInline();
    restoreAllAnon();
    mapper = T.createMapper(palette, { siteL });
    version++;
    ctx = newCtx();
    presRules.clear();
    propRules.clear();
    if (baseEl) baseEl.textContent = baseCss();
    for (const scope of scopes.values()) {
      scope.scan();
      processTree(scope.root);
    }
    queueSheetWrite();
    requestScrims();
  }

  function onReady() {
    if (!running) return;
    insertBase();
    watchRootAttrs();
    // Everything else was seen as it arrived; a parser-made shadow root announces nothing.
    discoverShadows(doc);
    scanAll();
    detectSite();
    requestScrims(0);
  }

  const onCss = () => scheduleScan(true);
  const onEdit = (e) => {
    let edits;
    try {
      edits = JSON.parse(e.detail);
    } catch {}
    if (edits && Array.isArray(edits.sheets) && Array.isArray(edits.rules)) applyEdits(edits);
  };
  const onNav = () => scheduleDetect(300);
  const onVisibility = () => {
    if (doc.visibilityState === 'visible') orphaned();
  };
  const onBeforePrint = () => {
    printing = true;
    restoreAllInline();
    swapAnon(false);
  };
  const onAfterPrint = () => {
    printing = false;
    swapAnon(true);
    for (const scope of scopes.values()) processTree(scope.root);
  };

  function hasFullscreenIframe(fs) {
    if (!fs || fs.nodeType !== 1) return false;
    if (fs.localName === 'iframe') return true;
    const iframes = fs.querySelectorAll('iframe');
    if (!iframes.length) return false;
    const fr = fs.getBoundingClientRect();
    if (!fr.width || !fr.height) return false;
    for (const frame of iframes) {
      const r = frame.getBoundingClientRect();
      if (r.width >= fr.width * 0.5 && r.height >= fr.height * 0.5) return true;
    }
    return false;
  }

  function setFullscreenNotified(active) {
    if (fullscreenNotified === active) return;
    fullscreenNotified = active;
    try {
      chrome.runtime.sendMessage({ type: 'fullscreen-frame', active }).catch(() => {});
    } catch {}
  }

  function syncFullscreen(retry = false) {
    if (fullscreenRaf) {
      cancelAnimationFrame(fullscreenRaf);
      fullscreenRaf = 0;
    }
    const fs = running ? doc.fullscreenElement : null;
    const hasFrame = hasFullscreenIframe(fs);
    const nextEl = hasFrame && fs.localName !== 'iframe' ? fs : null;
    if (fullscreenIframeEl && fullscreenIframeEl !== nextEl) {
      fullscreenIframeEl.removeAttribute(FULLSCREEN_IFRAME_ATTR);
    }
    fullscreenIframeEl = nextEl;
    if (fullscreenIframeEl && !fullscreenIframeEl.hasAttribute(FULLSCREEN_IFRAME_ATTR)) {
      fullscreenIframeEl.setAttribute(FULLSCREEN_IFRAME_ATTR, '');
    }
    setFullscreenNotified(hasFrame);
    if (retry && fs && !hasFrame && fs.querySelector('iframe')) {
      fullscreenRaf = requestAnimationFrame(() => {
        fullscreenRaf = 0;
        syncFullscreen(false);
      });
    }
  }

  function setAncestorFullscreen(on) {
    if (on === ancestorFullscreen) return;
    ancestorFullscreen = on;
    syncAncestorFullscreen();
    queueSheetWrite();
  }

  function syncAncestorFullscreen() {
    const rootEl = doc.documentElement;
    if (!rootEl) return;
    if (running && !topFrame && ancestorFullscreen) {
      if (!rootEl.hasAttribute(FULLSCREEN_ANCESTOR_ATTR)) rootEl.setAttribute(FULLSCREEN_ANCESTOR_ATTR, '');
    } else if (rootEl.hasAttribute(FULLSCREEN_ANCESTOR_ATTR)) {
      rootEl.removeAttribute(FULLSCREEN_ANCESTOR_ATTR);
    }
  }

  // Before the frame is painted: the event runs ahead of style and layout.
  const onFullscreenChange = () => {
    syncFullscreen(true);
    queueSheetWrite();
  };
  const onPageHide = () => setFullscreenNotified(false);

  function addListeners() {
    doc.addEventListener('load', onLoad, true);
    doc.addEventListener('omashade:css', onCss);
    doc.addEventListener('omashade:edit', onEdit);
    doc.addEventListener('omashade:nav', onNav);
    doc.addEventListener('omashade:shadow', onShadowEvent);
    doc.addEventListener('fullscreenchange', onFullscreenChange);
    doc.addEventListener('visibilitychange', onVisibility);
    addEventListener('popstate', onNav);
    addEventListener('pagehide', onPageHide);
    addEventListener('beforeprint', onBeforePrint);
    addEventListener('afterprint', onAfterPrint);
    addEventListener('copy', onCopy, true);
    addEventListener('cut', onCopy, true);
  }

  function removeListeners() {
    doc.removeEventListener('load', onLoad, true);
    doc.removeEventListener('omashade:css', onCss);
    doc.removeEventListener('omashade:edit', onEdit);
    doc.removeEventListener('omashade:nav', onNav);
    doc.removeEventListener('omashade:shadow', onShadowEvent);
    doc.removeEventListener('fullscreenchange', onFullscreenChange);
    doc.removeEventListener('visibilitychange', onVisibility);
    removeEventListener('popstate', onNav);
    removeEventListener('pagehide', onPageHide);
    removeEventListener('beforeprint', onBeforePrint);
    removeEventListener('afterprint', onAfterPrint);
    removeEventListener('copy', onCopy, true);
    removeEventListener('cut', onCopy, true);
  }

  function start() {
    if (running) {
      rebuild();
      return;
    }
    running = true;
    for (const stale of doc.querySelectorAll('style[data-omashade],svg[data-omashade]')) stale.remove();
    mapper = T.createMapper(palette, { siteL });
    version++;
    ctx = newCtx();
    presSheet = newSheet('screen');
    presSheet.replaceSync(presText = MARK);
    propSheet = newSheet();
    propSheet.replaceSync(propText = MARK + X.OWN_PROPERTIES + FULLSCREEN_BG_PROPERTY);
    varsSheet = newSheet('screen');
    varsSheet.replaceSync(MARK);
    insertBase();
    addScope(doc);
    queueSheetWrite();
    addListeners();
    syncFullscreen(false);
    syncAncestorFullscreen();
    if (!topFrame) {
      chrome.runtime.sendMessage({ type: 'get-fullscreen' }).then((on) => {
        if (running) setAncestorFullscreen(!!on);
      }).catch(() => {});
    }
    if (doc.readyState === 'loading') doc.addEventListener('DOMContentLoaded', onReady, { once: true });
    else {
      detectSite();
      requestScrims(0);
    }
    addEventListener('load', () => {
      scheduleDetect(0);
      requestScrims(0);
    }, { once: true });
    watchRootAttrs();
  }

  function stop() {
    if (!running) return;
    running = false;
    siteLMeasured = false;
    clearTimeout(detectTimer);
    detectTimer = 0;
    clearTimeout(tidyTimer);
    tidyTimer = 0;
    rootAttrObserver.disconnect();
    removeListeners();
    syncFullscreen(false);
    syncAncestorFullscreen();
    stopSweep();
    endCopy();
    restoreAllInline();
    restoreAllAnon();
    for (const scope of scopes.values()) scope.destroy();
    scopes.clear();
    remote.clear();
    if (baseEl) baseEl.remove();
    baseEl = null;
    if (rampEl) rampEl.remove();
    rampEl = null;
    presRules.clear();
    propRules.clear();
    clearTimeout(scrimTimer);
    scrimTimer = 0;
    clearScrims();
    imageSelectors.clear();
  }

  // attachShadow or a root's adoptedStyleSheets changed. The innermost scope sees the
  // real host first (bubbling), so the document's retargeted copy is skipped.
  const shadowEvents = new WeakSet();
  function onShadowEvent(e) {
    if (shadowEvents.has(e)) return;
    shadowEvents.add(e);
    const hostEl = e.composedPath()[0];
    if (hostEl === doc) looseHosts = true;
    const root = hostEl.shadowRoot || closedRoot(hostEl);
    if (!root) return;
    const scope = scopes.get(root);
    if (scope) scope.scan(true);
    else addScope(root);
  }

  // `active` carries the Omarchy palette; Dark is fixed, so each site can use either.
  function evaluate() {
    const mode = T.siteModeOf(settings, site);
    const next = mode === 'dark' ? T.normalize(T.DARK) : active && active.palette;
    if (mode === 'normal' || !next) {
      stop();
      return;
    }
    const key = JSON.stringify(next);
    if (!running || key !== activeKey) {
      activeKey = key;
      palette = next;
      start();
    }
  }

  try {
    chrome.runtime.onMessage.addListener((msg) => {
      if (!msg || msg.type !== 'ancestor-fullscreen' || topFrame) return;
      setAncestorFullscreen(!!msg.active);
    });

    chrome.storage.onChanged.addListener((changes, area) => {
      if (area !== 'local') return;
      if (!changes.settings && !changes.active) return;
      if (changes.settings) settings = changes.settings.newValue;
      if (changes.active) active = changes.active.newValue;
      evaluate();
    });

    Promise.all([
      chrome.storage.local.get(['settings', 'active']),
      // The siteL this origin had last, so a dark or off-white site renders once, not twice.
      // A worker that still has to wake up must not hold back the first paint.
      topFrame ? Promise.race([
        chrome.runtime.sendMessage({ type: 'site-lightness' }).catch(() => null),
        new Promise((done) => setTimeout(done, 30)),
      ]) : null,
    ]).then(async ([r, lastL]) => {
      siteL = lastL ?? 1;
      settings = r.settings;
      active = r.active;
      if (!active) {
        try {
          const state = await chrome.runtime.sendMessage({ type: 'get-state' });
          settings = state.settings;
          active = state.active;
        } catch {}
      }
      evaluate();
    });
  } catch {}
})();
