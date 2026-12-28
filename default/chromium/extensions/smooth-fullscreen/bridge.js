// Between the page and the desktop. A page can say anything here, so only what the desktop
// needs goes on, checked, and a video goes in only for someone who has just pressed something.
(() => {
  if (window !== top) return;
  const ASK = "smooth-fullscreen-page",
    TOLD = "smooth-fullscreen-desk";
  const OPS = ["enter", "leave", "away", "cancel", "track", "ready", "clean"];
  let port = null;
  // Only what has happened: the page is not told what else the desktop says, like the size of the
  // screen, which the browser may hide from it.
  const told = ({ op }) => document.dispatchEvent(new CustomEvent(TOLD, { detail: JSON.stringify({ op }) }));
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
  const number = (value) => typeof value === "number" && Math.abs(value) < 1e5; // nor NaN
  // The message as the desktop knows it, or null.
  function read(text) {
    let from;
    try {
      from = JSON.parse(text);
    } catch {
      return null;
    }
    if (!OPS.includes(from?.op)) return null;
    const message = { op: from.op };
    if (from.op !== "enter" && from.op !== "leave") return message;
    if (from.turn) return { ...message, turn: true };
    const { x, y, width, height } = from.box ?? {};
    if (![x, y, width, height].every(number)) return null;
    return {
      ...message,
      box: { x, y, width, height },
      radius: number(from.radius) ? from.radius : 0,
      inner: [innerWidth, innerHeight],
      dpr: devicePixelRatio,
    };
  }
  document.addEventListener(ASK, (event) => {
    const message = read(event.detail);
    if (!message) return told({ op: "no" });
    if (message.op === "enter" && !message.turn) {
      if (!document.hasFocus() || !navigator.userActivation.isActive) return told({ op: "no" });
      navigator.keyboard?.lock?.(["Escape"]).catch(() => {});
    }
    try {
      connect().postMessage(message);
    } catch {
      told({ op: "no" });
    }
  });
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
