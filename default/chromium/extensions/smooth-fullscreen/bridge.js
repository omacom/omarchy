// Between the page and the desktop. A player in a frame of another website only knows
// its place in that frame: each frame around it adds its own, up to the page itself.
(() => {
  const ASK = "smooth-fullscreen-page",
    TOLD = "smooth-fullscreen-desk";
  let port = null;
  const told = (message) => document.dispatchEvent(new CustomEvent(TOLD, { detail: JSON.stringify(message) }));
  function connect() {
    if (port) return port;
    port = chrome.runtime.connect();
    port.onMessage.addListener(told);
    port.onDisconnect.addListener(() => {
      port = null;
      told({ op: "no" });
    });
    return port;
  }
  function pass(message) {
    if (window !== top) return parent.postMessage({ [ASK]: message }, "*");
    // Only for someone who is at this page and has just pressed something.
    if (message.op === "enter" && !message.turn && !(document.hasFocus() && navigator.userActivation.isActive))
      return told({ op: "no" });
    if (message.op === "enter") navigator.keyboard?.lock?.(["Escape"]).catch(() => {});
    try {
      connect().postMessage({ ...message, inner: [innerWidth, innerHeight], dpr: devicePixelRatio });
    } catch {
      told({ op: "no" });
    }
  }
  document.addEventListener(ASK, (event) => {
    try {
      connect();
    } catch {}
    pass(JSON.parse(event.detail));
  });
  addEventListener(
    "message",
    (event) => {
      const message = event.data?.[ASK];
      if (!message) return;
      event.stopImmediatePropagation();
      if (message.box) {
        const frames = [],
          look = (node) => {
            for (const one of node.querySelectorAll("*")) {
              if (one.localName === "iframe") frames.push(one);
              if (one.shadowRoot) look(one.shadowRoot);
            }
          };
        look(document);
        const from = frames.find((one) => one.contentWindow === event.source);
        if (!from) return;
        const r = from.getBoundingClientRect();
        message.box.x += r.x + from.clientLeft;
        message.box.y += r.y + from.clientTop;
      }
      pass(message);
    },
    true,
  );
  // Ready before it is needed, but only on pages that play something.
  addEventListener(
    "playing",
    () => {
      try {
        connect().postMessage({ op: "hello" });
      } catch {}
    },
    { capture: true, once: true },
  );
})();
