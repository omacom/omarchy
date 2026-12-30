// Main-world hook. CSS-in-JS libraries (emotion, styled-components, JSS) change styles
// through the CSSOM, which no MutationObserver sees; this tells the isolated content
// script what changed. Events carry only indices, never page objects.
(() => {
  'use strict';
  const MARK = Symbol.for('omashade.hooked');
  if (CSSStyleSheet.prototype[MARK]) return;
  Object.defineProperty(CSSStyleSheet.prototype, MARK, { value: true });

  const indexOf = Array.prototype.indexOf;
  const later = (fn) => {
    let queued = false;
    return () => {
      if (queued) return;
      queued = true;
      queueMicrotask(() => {
        queued = false;
        fn();
      });
    };
  };

  const notify = later(() => document.dispatchEvent(new Event('omashade:css')));
  const notifyNav = later(() => document.dispatchEvent(new Event('omashade:nav')));

  // Rule changes, reported at the end of the task as {sheets: [[k, s, appended]], rules:
  // [[k, s, i]], all}: sheets whose rule list changed (`appended`: only at the end), rules
  // edited in place, and `all` when an edited rule's sheet is in neither document list
  // (an @import, a shadow root). k is 'd' for document.styleSheets or 'a' for adopted ones,
  // s the sheet's index there, i the top-level rule's.
  const listed = new Map(); // sheet → only appended to
  const editedRules = new Set();
  const flush = later(() => {
    const detail = { sheets: [], rules: [], all: false };
    let unplaced = false;
    for (const [sheet, appended] of listed) {
      const at = locate(sheet);
      if (at) detail.sheets.push([...at, appended]);
      else unplaced = true;
    }
    for (const rule of editedRules) {
      const at = locate(rule.parentStyleSheet);
      if (at) detail.rules.push([...at, indexOf.call(rule.parentStyleSheet.cssRules, rule)]);
      // A sheet switched out of the page since then has nothing to update.
      else if (rule.parentStyleSheet) detail.all = true;
    }
    listed.clear();
    editedRules.clear();
    if (unplaced) notify();
    if (!detail.all && !detail.sheets.length && !detail.rules.length) return;
    document.dispatchEvent(new CustomEvent('omashade:edit', { detail: JSON.stringify(detail) }));
  });

  const located = new WeakMap();
  function locate(sheet) {
    if (!sheet) return null;
    const last = located.get(sheet);
    if (last && (last[0] === 'd' ? document.styleSheets : document.adoptedStyleSheets)[last[1]] === sheet) return last;
    let at = ['d', indexOf.call(document.styleSheets, sheet)];
    if (at[1] < 0) at = ['a', document.adoptedStyleSheets.indexOf(sheet)];
    if (at[1] < 0) return null;
    located.set(sheet, at);
    return at;
  }

  function edited(rule) {
    let top = rule;
    while (top && top.parentRule) top = top.parentRule;
    if (!top || !top.parentStyleSheet) return;
    editedRules.add(top);
    flush();
  }

  function listChange(sheet, appended) {
    listed.set(sheet, appended && listed.get(sheet) !== false);
    flush();
  }

  const wrap = (proto, name, after) => {
    const orig = proto && proto[name];
    if (typeof orig !== 'function') return;
    Object.defineProperty(proto, name, {
      configurable: true,
      writable: true,
      value: {
        [name](...args) {
          const result = orig.apply(this, args);
          after(this, result, args);
          return result;
        },
      }[name],
    });
  };
  const wrapSetter = (proto, name, after) => {
    const desc = proto && Object.getOwnPropertyDescriptor(proto, name);
    if (!desc || !desc.set) return;
    Object.defineProperty(proto, name, {
      configurable: true,
      enumerable: desc.enumerable,
      get: desc.get,
      set(value) {
        desc.set.call(this, value);
        after(this);
      },
    });
  };

  wrap(CSSStyleSheet.prototype, 'insertRule', (sheet, index) => listChange(sheet, index === sheet.cssRules.length - 1));
  wrap(CSSStyleSheet.prototype, 'deleteRule', (sheet) => listChange(sheet, false));
  for (const name of ['addRule', 'removeRule', 'replaceSync']) wrap(CSSStyleSheet.prototype, name, notify);
  wrap(CSSStyleSheet.prototype, 'replace', (_, promise) => promise.then(notify, () => {}));

  // Switching a sheet off or changing media through the CSSOM touches no attribute.
  wrapSetter(StyleSheet.prototype, 'disabled', notify);
  wrapSetter(window.HTMLStyleElement && HTMLStyleElement.prototype, 'disabled', notify);
  // A media list does not know its owner, so the page's reads record it: a rule whose
  // conditions changed is re-rendered, while a sheet's media needs only a rescan.
  const mediaOwners = new WeakMap();
  const mediaChanged = (owner) => (window.CSSRule && owner instanceof CSSRule ? edited(owner) : notify());
  for (const proto of [StyleSheet.prototype, window.CSSMediaRule && CSSMediaRule.prototype, window.CSSImportRule && CSSImportRule.prototype]) {
    const desc = proto && Object.getOwnPropertyDescriptor(proto, 'media');
    if (!desc || !desc.get) continue;
    Object.defineProperty(proto, 'media', {
      configurable: true,
      enumerable: desc.enumerable,
      get() {
        const list = desc.get.call(this);
        if (list) mediaOwners.set(list, this);
        return list;
      },
      // `rule.media = '…'` forwards to mediaText.
      set: desc.set && function (value) {
        desc.set.call(this, value);
        mediaChanged(this);
      },
    });
  }
  const listChanged = (list) => mediaChanged(mediaOwners.get(list));
  wrapSetter(window.MediaList && MediaList.prototype, 'mediaText', listChanged);
  for (const name of ['appendMedium', 'deleteMedium']) wrap(window.MediaList && MediaList.prototype, name, listChanged);

  // In-place edits of existing rules (inline element styles have no parentRule and are
  // left alone; the isolated script sees those through attribute mutations).
  const decl = CSSStyleDeclaration.prototype;
  const { setProperty, getPropertyValue } = decl;
  const parentRule = Object.getOwnPropertyDescriptor(decl, 'parentRule').get;
  const ruleEdit = (style) => {
    const rule = parentRule.call(style);
    if (rule) edited(rule);
  };
  // Watching declarations costs milliseconds to set up and slows every inline style write,
  // and most pages never touch a rule's style: it starts when one is first read.
  let watching = false;
  function watchDeclarations() {
    if (watching) return;
    watching = true;
    wrap(decl, 'setProperty', ruleEdit);
    wrap(decl, 'removeProperty', ruleEdit);
    wrapSetter(decl, 'cssText', ruleEdit);

    // Named setters (rule.style.color = …): Chrome serves them from a named-property
    // handler that only runs when the prototype chain has no such property, so accessors
    // defined here take over with the same semantics (setProperty without priority).
    const SIDES = ['', '-top', '-right', '-bottom', '-left', '-block', '-inline', '-block-start', '-block-end', '-inline-start', '-inline-end'];
    const COLOR_PROPS = [
      'all', 'color', 'background', 'background-color', 'background-image', 'box-shadow', 'text-shadow', 'caret-color',
      'accent-color', 'fill', 'stroke', 'stop-color', 'flood-color', 'lighting-color', 'scrollbar-color',
      'text-decoration', 'text-decoration-color', 'text-emphasis', 'text-emphasis-color', '-webkit-text-fill-color',
      '-webkit-text-stroke', '-webkit-text-stroke-color', 'outline', 'outline-color', 'column-rule', 'column-rule-color',
      ...SIDES.flatMap((side) => [`border${side}`, `border${side}-color`]),
    ];
    // A mirrored var() shorthand also carries the geometry it resets (background-size,
    // border widths), so the longhands of these shorthands report as well.
    const watchedProps = new Set(COLOR_PROPS);
    for (const prop of COLOR_PROPS) {
      if (prop === 'all') continue;
      const probe = document.createElementNS('http://www.w3.org/1999/xhtml', 'div').style;
      setProperty.call(probe, prop, 'initial');
      for (let i = 0; i < probe.length; i++) watchedProps.add(probe[i]);
    }
    for (const prop of watchedProps) {
      if (!CSS.supports(prop, 'inherit')) continue;
      const camel = prop.replace(/^-webkit-/, 'webkit-').replace(/-([a-z])/g, (_, c) => c.toUpperCase());
      const names = [prop, camel];
      if (prop.startsWith('-webkit-')) names.push(`W${camel.slice(1)}`);
      for (const name of new Set(names)) {
        if (name in decl) continue;
        Object.defineProperty(decl, name, {
          configurable: true,
          get() {
            return getPropertyValue.call(this, prop);
          },
          set(value) {
            setProperty.call(this, prop, value);
            const rule = parentRule.call(this);
            if (rule) edited(rule);
          },
        });
      }
    }
  }
  for (const Rule of [window.CSSStyleRule, window.CSSKeyframeRule, window.CSSNestedDeclarations]) {
    const desc = Rule && Object.getOwnPropertyDescriptor(Rule.prototype, 'style');
    if (!desc) continue;
    Object.defineProperty(Rule.prototype, 'style', {
      configurable: true,
      enumerable: desc.enumerable,
      get() {
        watchDeclarations();
        return desc.get.call(this);
      },
      // `rule.style = '…'` forwards to cssText.
      set(value) {
        desc.set.call(this, value);
        edited(this);
      },
    });
  }

  wrapSetter(window.CSSStyleRule && CSSStyleRule.prototype, 'selectorText', edited);
  for (const name of ['insertRule', 'deleteRule']) wrap(window.CSSGroupingRule && CSSGroupingRule.prototype, name, edited);
  for (const name of ['appendRule', 'deleteRule']) wrap(window.CSSKeyframesRule && CSSKeyframesRule.prototype, name, edited);

  // Open and closed roots alike: the event goes to the host, which the page already
  // has; the root itself is never exposed (the isolated side reaches it via chrome.dom).
  // A host outside the document cannot be heard from; the document says that there is one.
  const announceShadow = (host) => {
    queueMicrotask(() => (host.isConnected ? host : document)
      .dispatchEvent(new Event('omashade:shadow', { bubbles: true, composed: true })));
  };
  wrap(Element.prototype, 'attachShadow', announceShadow);
  // Markup parsed by these can bring its own roots, which nothing announces one by one.
  const announceMarkup = () => document.dispatchEvent(new Event('omashade:shadow'));
  for (const target of [Element.prototype, window.ShadowRoot && ShadowRoot.prototype]) wrap(target, 'setHTMLUnsafe', announceMarkup);
  wrap(Document, 'parseHTMLUnsafe', announceMarkup);

  // adoptedStyleSheets is an observable array: push() and splice() change it without
  // going through the setter. Each list the page reads gets array methods of its own
  // that report the change as the setter does.
  const LIST_EDITS = ['push', 'pop', 'shift', 'unshift', 'splice', 'fill', 'copyWithin', 'reverse', 'sort'];
  const watchedLists = new WeakSet();
  function watchList(list, report, owner) {
    if (!list || watchedLists.has(list)) return;
    watchedLists.add(list);
    for (const name of LIST_EDITS) {
      const edit = Array.prototype[name];
      try {
        Object.defineProperty(list, name, {
          configurable: true,
          writable: true,
          value: {
            [name](...args) {
              const result = edit.apply(this, args);
              report(owner);
              return result;
            },
          }[name],
        });
      } catch {}
    }
  }
  const watchAdopted = (proto, report) => {
    const desc = proto && Object.getOwnPropertyDescriptor(proto, 'adoptedStyleSheets');
    if (!desc || !desc.get || !desc.set) return;
    Object.defineProperty(proto, 'adoptedStyleSheets', {
      configurable: true,
      enumerable: desc.enumerable,
      get() {
        const list = desc.get.call(this);
        watchList(list, report, this);
        return list;
      },
      set(value) {
        desc.set.call(this, value);
        report(this);
      },
    });
  };
  watchAdopted(Document.prototype, notify);
  watchAdopted(window.ShadowRoot && ShadowRoot.prototype, (root) => announceShadow(root.host));

  // SPA navigations can swap the page background without touching <html>/<body>.
  wrap(History.prototype, 'pushState', notifyNav);
  wrap(History.prototype, 'replaceState', notifyNav);
})();
