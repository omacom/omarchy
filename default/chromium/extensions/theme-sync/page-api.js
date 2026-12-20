// Main world. Exposes window.omarchy to page scripts.
//
// Each accessor reads the live DOM and keeps no copy of the palette, so this
// script has no first message to miss. It installs the API only while the root
// element has data-omarchy-sharing. If the page removed the attribute, the
// isolated script writes it again and asks the worker for this script again.
//
// The API is read-only. A page can observe the palette, but it cannot set or
// install desktop themes through this extension.

(() => {
  if (document.documentElement?.dataset.omarchySharing !== 'true' || Object.hasOwn(window, 'omarchy')) return;
  const VAR_PREFIX = '--omarchy-';

  function colors() {
    const style = document.documentElement && document.documentElement.style;
    const out = Object.create(null);
    if (!style) return out;

    // Inline custom properties enumerate through the style declaration's index,
    // which is how the main world reads what the isolated world wrote.
    for (let i = 0; i < style.length; i++) {
      const property = style[i];
      if (!property.startsWith(VAR_PREFIX)) continue;
      out[property.slice(VAR_PREFIX.length).replace(/-/g, '_')] =
        style.getPropertyValue(property).trim();
    }
    return out;
  }

  const api = Object.freeze({
    // Custom theme names are private. Retain the getter for compatibility.
    get theme() { return null; },
    get mode() {
      const mode = document.documentElement?.dataset.omarchyMode;
      return ['dark', 'light'].includes(mode) ? mode : null;
    },
    colors,
    color(name) {
      const key = String(name).replace(/-/g, '_');
      const snapshot = colors();
      return Object.hasOwn(snapshot, key) ? snapshot[key] : null;
    },
    onChange(handler) {
      if (typeof handler !== 'function') return () => {};
      const listener = () => handler(Object.freeze(colors()));
      document.addEventListener('omarchythemechange', listener);
      return () => document.removeEventListener('omarchythemechange', listener);
    },
  });
  // Writable, so a site script that sets its own window.omarchy later still works.
  Object.defineProperty(window, 'omarchy', {
    configurable: true,
    enumerable: false,
    writable: true,
    value: api,
  });
  const revoke = () => {
    if (document.documentElement?.dataset.omarchySharing === 'true') return;
    document.removeEventListener('omarchythemechange', revoke);
    if (window.omarchy !== api) return;
    delete window.omarchy;
    // A page listener that is older than this one ran first and still saw the
    // API. Send the event again, now that the API is gone.
    document.dispatchEvent(new Event('omarchythemechange'));
  };
  document.addEventListener('omarchythemechange', revoke);
  // The authorized main-world injection can arrive after the isolated script's
  // first DOM update. Announce API availability as well as palette changes.
  document.dispatchEvent(new Event('omarchythemechange'));
})();
