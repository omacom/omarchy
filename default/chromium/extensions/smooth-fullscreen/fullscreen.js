// A video goes in and out of fullscreen in one even movement, and plays on all the way.
//
// Three things would stop it: the website, which lays itself out again for the new size
// (YouTube needs about 0.1 s for that), the browser's window, which changes in one jump, and
// the video's place in the page, which changes with both. So:
//  - the video is lifted out of the page, into the browser's top layer, where only the
//    stylesheet below decides its place: home in the window, or all of the screen;
//  - the website hears of the switch a moment later (`holding`);
//  - the desktop (the smooth-fullscreen plugin of the shell) films the window, finds the
//    video in it by a small marker, and draws the movement above everything.
// Without the desktop's part, fullscreen works as it always did.
(() => {
  "use strict";
  const FADE = 50; // ms in which the player's buttons go
  const BACK = 140; // and come back
  const LAG = 45; // ms the desktop's film is behind
  const REST = 300; // ms from the start in which the website is left alone, so that it does its work under a video that has nearly landed
  const ASK = "smooth-fullscreen-page",
    TOLD = "smooth-fullscreen-desk";
  const request = Element.prototype.requestFullscreen,
    exit = Document.prototype.exitFullscreen;
  const measure = Element.prototype.getBoundingClientRect,
    sized = (node) => measure.call(node);
  const raf = window.requestAnimationFrame.bind(window),
    sleep = (ms) => new Promise((done) => setTimeout(done, ms));
  // The next one, or a moment later if the browser draws none of a page that is covered.
  const frame = () =>
    new Promise((done) => {
      raf(done);
      setTimeout(done, 100);
    });
  const frames = async (n) => {
    while (n--) await frame();
  };
  const tell = (message) => document.dispatchEvent(new CustomEvent(ASK, { detail: JSON.stringify(message) }));
  const note = (what) => window.__log?.push([Date.now(), what]); // only a test has it
  const calm = () => matchMedia("(prefers-reduced-motion: reduce)").matches;

  const waits = new Map(); // what the desktop is to say next
  let desk = false; // the desktop is with us
  let astray = false; // the window came back in another place: no use in waiting
  let off = false; // switched off since this page was opened
  const hear = (op, ms) =>
    new Promise((done) => {
      waits.set(op, done);
      setTimeout(done, ms, false);
    });
  document.addEventListener(TOLD, (event) => {
    const { op } = JSON.parse(event.detail);
    if (op === "no") {
      desk = false;
      for (const done of waits.values()) done(false);
    } else if (op === "off") off = true;
    else if (op === "moved") astray = true;
    else waits.get(op)?.(true);
  });
  // The page fills the screen: by its shape, as a zoomed page is smaller in its own pixels than the screen is.
  const screenShape = () => screen.width / screen.height;
  const allOfScreen = () => outerHeight >= screen.height - 2;
  const fills = () =>
    allOfScreen() && innerHeight >= home.least && Math.abs(innerWidth / innerHeight / screenShape() - 1) < 0.01;

  // ---- What the website may not hear yet.
  const element = Object.getOwnPropertyDescriptor(Document.prototype, "fullscreenElement").get,
    full = () => element.call(document);
  let holding = false,
    believed; // the fullscreen element it still believes in meanwhile
  const late = new Map(); // what it is told afterwards
  const missed = new Map(); // and what it has to measure again
  for (const name of ["fullscreenElement", "webkitFullscreenElement", "webkitCurrentFullScreenElement"])
    Object.defineProperty(Document.prototype, name, {
      configurable: true,
      enumerable: true,
      get() {
        return this === document && holding ? believed : element.call(this);
      },
    });
  Object.defineProperty(Document.prototype, "webkitIsFullScreen", {
    configurable: true,
    enumerable: true,
    get() {
      return !!this.fullscreenElement;
    },
  });
  const keepBack = (key, target, make) => (event) => {
    if (!holding || !event.isTrusted) return;
    event.stopImmediatePropagation();
    late.set(key, () => target.dispatchEvent(make(event)));
  };
  addEventListener(
    "resize",
    keepBack("window", window, () => new Event("resize")),
    true,
  );
  if (window.visualViewport)
    visualViewport.addEventListener(
      "resize",
      keepBack("viewport", visualViewport, () => new Event("resize")),
      true,
    );
  for (const type of ["fullscreenchange", "webkitfullscreenchange"])
    addEventListener(
      type,
      (event) => {
        if (event.isTrusted && type === "fullscreenchange") {
          note("FS" + !!full());
          if (up) raise(); // what goes to fullscreen comes above it
          if (running && asked !== null && !!full() !== asked) {
            want = asked = !!full();
            tell({ op: "cancel" });
          } // not our doing: a new window took its place
          else if (!full() && !running) home = null; // out by the browser itself
        }
        if (!holding || !event.isTrusted) return;
        event.stopImmediatePropagation();
        const at = event.target;
        late.set(type, () => at.dispatchEvent(new Event(type, { bubbles: true, composed: true })));
      },
      true,
    );
  const Watcher = window.ResizeObserver;
  window.ResizeObserver = class ResizeObserver extends Watcher {
    #how = new WeakMap();
    constructor(call) {
      super((entries, me) => {
        if (!holding) return call.call(me, entries, me);
        if (!missed.has(me)) missed.set(me, new Set());
        for (const one of entries) missed.get(me).add(one.target);
      });
    }
    observe(node, how) {
      this.#how.set(node, how);
      return super.observe(node, how);
    }
    unobserve(node) {
      missed.get(this)?.delete(node);
      return super.unobserve(node);
    }
    disconnect() {
      missed.delete(this);
      return super.disconnect();
    }
    static again(me, node) {
      if (!node.isConnected) return;
      Watcher.prototype.unobserve.call(me, node);
      Watcher.prototype.observe.call(me, node, me.#how.get(node));
    }
  };
  const again = window.ResizeObserver.again;
  delete window.ResizeObserver.again;
  // Only while the website listens: a list with a listener is kept by the browser for good.
  const List = MediaQueryList.prototype,
    heard = new WeakMap(),
    add = EventTarget.prototype.addEventListener,
    remove = EventTarget.prototype.removeEventListener;
  const wrapped = (list, call) => {
    if (!heard.has(list)) heard.set(list, new Map());
    const mine = heard.get(list);
    if (!mine.has(call))
      mine.set(call, function (event) {
        const pass = (one) => (typeof call === "function" ? call.call(list, one) : call.handleEvent(one));
        if (!holding || !event.isTrusted) return pass(event);
        late.set(mine.get(call), () => {
          if (mine.has(call)) pass(new MediaQueryListEvent("change", { matches: list.matches, media: list.media }));
        });
      });
    return mine.get(call);
  };
  List.addEventListener = function addEventListener(type, call, how) {
    return add.call(this, type, type === "change" && call ? wrapped(this, call) : call, how);
  };
  List.removeEventListener = function removeEventListener(type, call, how) {
    const mine = type === "change" && heard.get(this),
      one = mine && mine.get(call);
    if (one) mine.delete(call);
    return remove.call(this, type, one || call, how);
  };
  List.addListener = function addListener(call) {
    if (call) this.addEventListener("change", call);
  };
  List.removeListener = function removeListener(call) {
    if (call) this.removeEventListener("change", call);
  };
  const hold = () => {
    believed = full();
    holding = true;
  };
  // One after the other, as the browser itself does it, with room for the website's promises between.
  async function letGo() {
    if (!holding) return;
    holding = false;
    believed = undefined;
    const all = [
      ...late.values(),
      ...[...missed].map(([me, nodes]) => () => {
        for (const node of nodes) again(me, node);
      }),
    ];
    late.clear();
    missed.clear();
    for (const one of all) {
      try {
        one();
      } catch (error) {
        console.error(error);
      }
      await null;
    }
    note("told " + all.length);
  }

  // ---- The video, above its page.
  const sheet = new CSSStyleSheet(),
    mark = document.createElement("div");
  mark.setAttribute("popover", "manual");
  let up = null; // the video, while it is lifted
  function lift(video, to) {
    const r = home.rect,
      b = home.box,
      // fullscreen, as large as fits
      w = `min(100vw, 100vh * ${b.width / b.height})`,
      h = `min(100vh, 100vw * ${b.height / b.width})`;
    sheet.replaceSync(`
      [data-sf-up] { position: fixed !important; inset: auto !important; left: ${r.x}px !important; top: ${r.y}px !important; width: ${r.width}px !important; height: ${r.height}px !important;
        margin: 0 !important; border: 0 !important; padding: 0 !important; max-width: none !important; max-height: none !important; min-width: 0 !important; min-height: 0 !important;
        transform: none !important; translate: none !important; scale: none !important; object-fit: contain !important; display: block !important; opacity: 1 !important; visibility: visible !important;
        background: #000 !important; overflow: clip !important; transition: none !important; border-radius: 0 !important; pointer-events: none !important }
      [data-sf-mark] { position: fixed !important; inset: auto !important; margin: 0 !important; border: 0 !important; padding: 0 !important; width: 12px !important; height: 4px !important;
        left: ${b.x}px !important; top: ${b.y}px !important; overflow: clip; display: block; background: linear-gradient(90deg, #0f0 4px, #00f 4px, #00f 8px, #f00 8px) !important; pointer-events: none !important }
      @media (min-aspect-ratio: ${(screenShape() * 0.99).toFixed(4)}) and (max-aspect-ratio: ${(screenShape() * 1.01).toFixed(4)}) and (min-height: ${home.least}px) {
        :root, body { scrollbar-width: none !important }
        [data-sf-up=full] { left: 0 !important; top: 0 !important; width: 100vw !important; height: 100vh !important }
        [data-sf-mark=full] { left: calc((100vw - ${w}) / 2) !important; top: calc((100vh - ${h}) / 2) !important } }`);
    if (!document.adoptedStyleSheets.includes(sheet))
      document.adoptedStyleSheets = [...document.adoptedStyleSheets, sheet];
    up = video;
    video.setAttribute("popover", "manual");
    document.body.append(mark);
    aim(to);
  }
  function aim(to) {
    up.setAttribute("data-sf-up", to);
    mark.setAttribute("data-sf-mark", to);
    raise();
  }
  function raise() {
    for (const one of [up, mark])
      try {
        if (one.matches(":popover-open")) one.hidePopover();
        one.showPopover();
      } catch (error) {
        note("raise " + error.message);
      }
  }
  function drop() {
    if (!up) return;
    const video = up;
    up = null;
    try {
      video.hidePopover();
    } catch {} // the marker stays until the cover goes: by it the desktop knows which picture is next
    video.removeAttribute("popover");
    video.removeAttribute("data-sf-up");
    note("dropped");
  }
  function wipe() {
    try {
      mark.hidePopover();
    } catch {}
    mark.remove();
    document.adoptedStyleSheets = document.adoptedStyleSheets.filter((one) => one !== sheet);
  }

  // Twitch makes its player as large as the window at the press, before there is a fullscreen
  // and before the desktop has covered it. It stays where it is until the video is lifted.
  const pin = new CSSStyleSheet();
  function still(video) {
    const box = video.closest(".persistent-player");
    if (!box) return;
    const r = sized(box),
      z = getComputedStyle(box).zIndex;
    pin.replaceSync(
      `.persistent-player { position: fixed !important; inset: auto !important; left: ${r.x}px !important; top: ${r.y}px !important; width: ${r.width}px !important; height: ${r.height}px !important; max-height: none !important; z-index: ${z} !important; transform: none !important; transition: none !important }`,
    );
    document.adoptedStyleSheets = [...document.adoptedStyleSheets, pin];
  }
  const loose = () => {
    if (document.adoptedStyleSheets.includes(pin))
      document.adoptedStyleSheets = document.adoptedStyleSheets.filter((one) => one !== pin);
  };

  // ---- Where things are.
  // The picture itself, without the bars beside it.
  function picture(video) {
    const r = sized(video),
      shape = video.videoWidth / video.videoHeight || r.width / r.height,
      width = Math.min(r.width, r.height * shape),
      height = width / shape;
    return { x: r.x + (r.width - width) / 2, y: r.y + (r.height - height) / 2, width, height };
  }
  // The desktop films the window: it can't show what is scrolled out of it.
  const inSight = (r) => r.x > -2 && r.y > -2 && r.x + r.width < innerWidth + 2 && r.y + r.height < innerHeight + 2;
  function videoIn(root) {
    let best = null,
      most = 100 * 100;
    for (const one of root instanceof HTMLVideoElement ? [root] : root.querySelectorAll("video")) {
      const r = sized(one),
        size = r.width * r.height;
      if (size > most) {
        most = size;
        best = one;
      }
    }
    return best;
  }
  // The part of the page that is the player: a website may take the whole page into fullscreen.
  function partOf(player, video) {
    const most = sized(video).height * 1.15;
    let part = video;
    for (let at = video; at; at = at.parentElement) {
      if (sized(at).height > most) break;
      part = at;
      if (at === player) break;
    }
    return part;
  }
  function corner(video) {
    // the radius, wherever the site has put it
    for (let at = video, n = 0; at && n < 6; at = at.parentElement, n++) {
      const r = parseFloat(getComputedStyle(at).borderTopLeftRadius);
      if (r) return Math.min(r, 40);
    }
    return 0;
  }
  const shape = (video) => video.videoWidth / video.videoHeight || 0; // 0: not known yet
  const siteOf = (video) => video.closest(".html5-video-player") || video.parentElement;
  const boxOf = (video) => (shape(video) ? picture(video) : sized(siteOf(video))); // not loaded yet: YouTube keeps it outside the player
  // Can it be lifted? Not one that is a popover already, nor inside a web component, where the stylesheet does not reach.
  // And on Twitch not while the channel is off: a banner is shown over an empty video.
  const fits = (player, video) =>
    video &&
    (shape(video) || !video.closest(".persistent-player")) &&
    video !== player &&
    video.getRootNode() === document &&
    !video.hasAttribute("popover") &&
    "showPopover" in video;

  // ---- The player's buttons are out of sight while the video moves.
  const veiled = [];
  let veiling = 0;
  function veil(video) {
    const mine = ++veiling,
      hide = (node) => {
        const now = getComputedStyle(node).opacity;
        for (const own of node.getAnimations())
          if (own instanceof CSSTransition && own.transitionProperty === "opacity") own.finish();
        veiled.push(node.animate([{ opacity: now }, { opacity: 0 }], { duration: FADE, fill: "both" }));
      };
    // Only in what was the player at home: in fullscreen YouTube has it in another part of the page, beside the one it returns to.
    for (let at = video; home.chain.has(at.parentElement); at = at.parentElement)
      for (const other of at.parentElement.children) if (other !== at) hide(other);
    // The label of the button just pressed is often in another part of the page.
    for (const other of document.querySelectorAll('[role="tooltip"]')) if (!home.part.contains(other)) hide(other);
    setTimeout(() => {
      if (mine === veiling) unveil();
    }, 8000); // never for good
  }
  function unveil() {
    veiling++;
    for (const one of veiled.splice(0)) {
      const node = one.effect.target;
      one.cancel();
      node?.animate([{ opacity: 0, offset: 0 }], { duration: BACK, easing: "ease-out" });
    }
  }
  // The website's own movements around the player (YouTube slides its top bar away) end now, out of sight.
  const atOnce = () => {
    for (const one of document.getAnimations())
      if (one instanceof CSSTransition && one.playState === "running" && !home.part.contains(one.effect.target))
        one.finish();
  };

  // The browser has drawn the page at its new size.
  async function arrived(inside) {
    const stop = performance.now() + 1500;
    while (performance.now() < stop && !astray) {
      await frame();
      if (
        !!full() === inside &&
        (inside ? fills() : innerWidth === home.inner[0] && innerHeight === home.inner[1])
      )
        break;
    }
    if (!astray) await frames(2);
    note("arrived");
  }
  // The website is done when its own place for the video is where it was at home, or fills the
  // screen, and stays there. Some end up elsewhere: then when nothing has changed for a while.
  async function settled(video, inside) {
    const stop = performance.now() + 2500,
      near = (a, b) => Math.abs(a - b) < 1.5;
    let last = "",
      same = 0;
    while (performance.now() < stop && want === inside && !astray) {
      await frame();
      atOnce();
      const r = sized(home.site),
        s = video.style,
        now = [r.x, r.y, r.width, r.height, s.width, s.height, s.left, s.top].join();
      same = now === last ? same + 1 : 0;
      last = now;
      if (!!full() !== inside) continue;
      const there = inside
        ? r.width > innerWidth - 3 || r.height > innerHeight - 3
        : near(r.x, home.at.x) &&
          near(r.y, home.at.y) &&
          near(r.width, home.at.width) &&
          near(r.height, home.at.height) &&
          s.width === home.style[0] &&
          s.height === home.style[1];
      if (same >= (there ? 2 : 20)) break;
    }
    note("settled");
  }

  // ---- In and out.
  let home = null; // where the video was before it went in
  let running = null,
    want = false,
    pressed = 0;
  let open = false; // a turn midway is still possible
  let ending = false,
    next = null; // it is only being cleared away; what was asked for since
  let unaware = false; // the website has not heard yet
  let asked = null; // what the browser was last asked for
  // The keyboard went elsewhere: to a menu, or to another window. The desktop knows which.
  addEventListener(
    "blur",
    (event) => {
      if (event.target === window && running && desk) {
        note("blur");
        tell({ op: "away" });
      }
    },
    true,
  );
  const gone = () => {
    if (running && desk) {
      note("hidden");
      tell({ op: "cancel" });
    }
  };
  addEventListener("pagehide", gone, true);
  document.addEventListener(
    "visibilitychange",
    () => {
      if (document.hidden) gone();
    },
    true,
  );
  function go(inside, player, how) {
    const now = performance.now(),
      since = now - pressed;
    pressed = now;
    if (running && ending) {
      // too late to turn: straight after
      if (want === inside) return running;
      return (next ||= running
        .catch(() => {})
        .then(() => {
          next = null;
          return !!full() === inside ? undefined : go(inside, player, how);
        }));
    }
    if (running) {
      // It asks for the same thing again, as it does not know yet: a press to turn back. Not when it asks twice for one press.
      if (unaware && want === inside && since > 120) inside = !inside;
      if (want !== inside) {
        want = inside;
        if (open && desk) tell({ op: inside ? "enter" : "leave", turn: true });
      }
      return running;
    }
    want = inside;
    return (running = work(player, how).finally(() => {
      running = null;
      open = unaware = ending = false;
      asked = null;
    }));
  }
  const plainly = (player, how) => ((asked = want) ? request.call(player, how) : exit.call(document));
  async function work(player, how) {
    const video = want ? videoIn(player) : home?.video;
    if (off || calm() || !(want ? fits(player, video) && inSight(boxOf(video)) : video?.isConnected)) {
      home = null;
      return plainly(player, how);
    }
    if (want) {
      const site = siteOf(video);
      home = {
        player,
        video,
        site,
        at: sized(site),
        style: [video.style.width, video.style.height],
        part: partOf(player, video),
        rect: sized(shape(video) ? video : site),
        box: boxOf(video),
        inner: [innerWidth, innerHeight],
        least: innerHeight + (allOfScreen() ? 0 : 1), // what it is higher than in fullscreen
        dpr: devicePixelRatio,
        shape: shape(video),
        chain: new Set(),
      };
      for (let at = video.parentElement; at && home.part.contains(at); at = at.parentElement) home.chain.add(at);
    } else if (
      home.dpr !== devicePixelRatio ||
      (home.shape && shape(video) && Math.abs(shape(video) / home.shape - 1) > 0.01)
    ) {
      home = null;
      return plainly(player, how);
    } // on another screen since, or another video of another shape
    const began = performance.now();
    note("ask");
    desk = unaware = true;
    astray = false;
    const first = want,
      covered = hear("covered", 400);
    tell({ op: want ? "enter" : "leave", box: home.box, radius: corner(video) });
    veil(video);
    if (want) still(video);
    if (!(await covered)) {
      unveil();
      loose();
      if (desk) tell({ op: "cancel" });
      unaware = false;
      if (!want) home = null;
      return plainly(player, how);
    }
    let refused = null;
    try {
      if (want !== first) tell({ op: want ? "enter" : "leave", turn: true });
      open = true;
      await sleep(Math.max(0, FADE - (performance.now() - began)));
      lift(video, want ? "full" : "home");
      loose();
      note("lifted");
      await frames(2);
      await sleep(LAG);
      hold();
      tell({ op: "track" });
      await sleep(8);
      for (;;) {
        while (!!full() !== want) {
          const to = want;
          if (up.getAttribute("data-sf-up") !== (to ? "full" : "home")) {
            aim(to ? "full" : "home");
            await frames(2);
            await sleep(LAG);
            if (want !== to) continue;
          }
          note("request " + to);
          try {
            await plainly(player, how);
          } catch (error) {
            refused = error;
            want = !!full();
            if (desk) tell({ op: want ? "enter" : "leave", turn: true });
            break;
          }
          await arrived(to);
        }
        if (!astray) await sleep(Math.max(0, REST - (performance.now() - began)));
        if (!!full() !== want) continue;
        const to = want;
        await letGo();
        unaware = false;
        await settled(video, to);
        if (want === to) break;
        hold();
        unaware = true;
      }
      open = false;
      ending = true;
      if (desk && !astray) {
        const locked = hear("locked", 1500);
        tell({ op: "ready" });
        await locked;
      }
    } finally {
      // whatever has happened, the page is its own again
      open = false;
      ending = true;
      await letGo();
      atOnce();
      drop();
      loose();
      await frames(2);
      wipe();
      await frames(1);
      unveil();
      if (desk) tell({ op: "clean" });
      if (!full()) home = null;
      note("end");
    }
    if (refused) throw refused;
  }

  const define = (on, names, value) => {
    for (const name of names)
      if (name in on) Object.defineProperty(on, name, { value, configurable: true, writable: true, enumerable: true });
  };
  function enter(player, how) {
    return !running && full() ? request.call(player, how) : go(true, running ? home?.player || player : player, how);
  }
  function leave(doc) {
    return doc === document && (running || (home && full())) ? go(false, home?.player) : exit.call(doc);
  }
  define(Element.prototype, ["requestFullscreen"], function requestFullscreen(options) {
    return enter(this, options);
  });
  define(Element.prototype, ["webkitRequestFullscreen", "webkitRequestFullScreen"], function webkitRequestFullscreen() {
    enter(this).catch(() => {});
  });
  define(Document.prototype, ["exitFullscreen"], function exitFullscreen() {
    return leave(this);
  });
  define(Document.prototype, ["webkitExitFullscreen", "webkitCancelFullScreen"], function webkitExitFullscreen() {
    leave(this).catch(() => {});
  });

  // Escape comes to the page (see bridge.js), or the browser would be out before the
  // desktop knows. A website that asked for the key itself, such as a game, keeps it.
  const keyboard = window.Keyboard?.prototype,
    lock = keyboard?.lock;
  let ownLock = false;
  if (lock)
    keyboard.lock = function (...keys) {
      ownLock = true;
      return lock.apply(this, keys);
    };
  addEventListener(
    "keydown",
    (event) => {
      if (event.key !== "Escape" || !event.isTrusted || ownLock || !full()) return;
      event.stopImmediatePropagation();
      event.preventDefault();
      leave(document).catch(() => {});
    },
    true,
  );
})();
