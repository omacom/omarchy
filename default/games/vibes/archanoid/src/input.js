// Input handling: 1-Euro paddle filter, pointer lock, keyboard, mouse chords, trackpad wheel, and touch.

import {
  ACTIONS, KEY_REPEAT, POINTER_MARGIN, VEL_WINDOW_MS,
  ONE_EURO_MIN_CUTOFF, ONE_EURO_BETA, ONE_EURO_D_CUTOFF, ONE_EURO_SNAP_EPS, ONE_EURO_BYPASS_ALPHA,
  clamp,
} from './config.js';
import { paddleMaxX } from './physics.js';

export function createInput({ env, canvas, camera, world, saved, g, onPause, onUnlockSound }) {
  const { THREE, document } = env;
  const $ = id => document.getElementById(id);
  const paddle = world.paddle;

  // Keys. isHeld() is what is down now. wasPressed() is what went down since it was last asked: once per
  // frame for the screens, and once per simulation step inside update(), so a press is never lost or doubled.
  const _held = new Set(), _pressed = new Set(), _stepPressed = new Set();
  let _inStep = false;
  const isHeld = action => ACTIONS[action].some(code => _held.has(code));
  const wasPressed = action => ACTIONS[action].some(code => (_inStep ? _stepPressed : _pressed).has(code));

  env.addEventListener('keydown', event => {
    if (Object.values(ACTIONS).flat().includes(event.code)) event.preventDefault();
    const moving = ['left', 'right', 'up', 'down'].some(action => ACTIONS[action].includes(event.code));
    if (!event.repeat || (KEY_REPEAT && moving)) { _pressed.add(event.code); _stepPressed.add(event.code); }
    _held.add(event.code);
    onUnlockSound();
  });
  env.addEventListener('keyup', event => _held.delete(event.code));
  env.addEventListener('blur', () => _held.clear());

  // The mouse, for games that want it. pointer.x/y run -1..1 across the window; wasClicked(button) works
  // like wasPressed (0 left, 1 middle, 2 right); pick(objects) is the nearest hit under the pointer, or null.
  const pointer = new THREE.Vector2(), _clicks = new Set(), _stepClicks = new Set(), _raycaster = new THREE.Raycaster();
  const wasClicked = (button = 0) => (_inStep ? _stepClicks : _clicks).has(button);
  const _recordClick = button => { _clicks.add(button); _stepClicks.add(button); };

  canvas.addEventListener('pointermove', event => pointer.set(event.clientX / env.innerWidth * 2 - 1, -(event.clientY / env.innerHeight) * 2 + 1));
  // A mouse's pointerdown fires only when its first button goes down, so mouse buttons are recorded by
  // mousedown (once per button); touch and pen pointers keep the single-pointer path here.
  canvas.addEventListener('pointerdown', event => { if (event.pointerType !== 'mouse') _recordClick(event.button); onUnlockSound(); });
  canvas.addEventListener('contextmenu', event => event.preventDefault());
  document.addEventListener('mousedown', event => { if (event.target.closest('button')) event.preventDefault(); });  // a clicked button must not keep focus for Space

  function pick(objects) {
    _raycaster.setFromCamera(pointer, camera);
    return _raycaster.intersectObjects(objects, true)[0] ?? null;
  }
  function pickPlane(y = 0) {
    _raycaster.setFromCamera(pointer, camera);
    return _raycaster.ray.intersectPlane(new THREE.Plane(new THREE.Vector3(0, 1, 0), -y), new THREE.Vector3());
  }

  // Paddle tracking, 1-Euro filter, and pointer lag measurement.
  let rawMouse = saved.get('pointerLock', true) !== false, inputMode = 'mouse', _rawExiting = false;
  let lastPointerLagFrames = 0, _lagPending = false, _lagFrame = 0;
  const _xHistory = [];                                  // {t, x}: recent paddle positions, for its velocity
  let paddleTargetX = 0, oeX = 0, oeDx = 0, oePrevTarget = 0, oeReady = false, oeLastT = 0;
  let oeLastCutoff = ONE_EURO_MIN_CUTOFF, oeLastLatencyMs = 1000 / (2 * Math.PI * ONE_EURO_MIN_CUTOFF);
  let mouseHeld = false;

  function setPaddleX(x, mode, t = env.performance.now()) {
    if (!Number.isFinite(x)) return;
    paddle.x = clamp(x, -paddleMaxX(world), paddleMaxX(world));
    _xHistory.push({ t, x: paddle.x });
    if (_xHistory.length > 64) _xHistory.shift();
    if (mode) inputMode = mode;
  }

  function oneEuroAlpha(dt, fc) { const r = 2 * Math.PI * fc * dt; return r / (r + 1); }
  function stepPaddleFilter(targetX, dt) {
    const max = paddleMaxX(world);
    targetX = clamp(targetX, -max, max);
    if (!oeReady || dt <= 0) {
      oeX = oePrevTarget = targetX; oeDx = 0; oeReady = true;
      oeLastCutoff = ONE_EURO_MIN_CUTOFF; oeLastLatencyMs = 1000 / (2 * Math.PI * ONE_EURO_MIN_CUTOFF);
      return oeX;
    }
    const dClamped = Math.min(Math.max(dt, 1 / 1000), 1 / 20);
    const rawDx = (targetX - oePrevTarget) / dClamped;
    oePrevTarget = targetX;
    oeDx += oneEuroAlpha(dClamped, ONE_EURO_D_CUTOFF) * (rawDx - oeDx);
    // the instant term opens the filter on a flick's first sample, before oeDx has ramped up
    const speed = Math.max(Math.abs(oeDx), Math.abs(rawDx) * 0.65);
    const fc = ONE_EURO_MIN_CUTOFF + ONE_EURO_BETA * speed;
    const a = oneEuroAlpha(dClamped, fc);
    oeLastCutoff = fc; oeLastLatencyMs = 1000 / (2 * Math.PI * fc);
    if (a >= ONE_EURO_BYPASS_ALPHA || Math.abs(targetX - oeX) < ONE_EURO_SNAP_EPS) oeX = targetX;
    else oeX += a * (targetX - oeX);
    oeX = clamp(oeX, -max, max);
    return oeX;
  }

  // pointer, swipe and touch input: move the target, then filter at once so the event lands this frame
  function aimPaddle(x, mode, t = env.performance.now()) {
    if (!Number.isFinite(x)) return;
    paddleTargetX = clamp(x, -paddleMaxX(world), paddleMaxX(world));
    const dt = Math.max((t - oeLastT) / 1000, 1 / 1000);    // two samples sharing a timestamp are still smoothed
    oeLastT = t;
    setPaddleX(stepPaddleFilter(paddleTargetX, dt), mode, t);
  }
  // keys, autopilot and stage changes place the paddle themselves: the filter adopts that spot
  function holdPaddle() { paddleTargetX = oeX = oePrevTarget = paddle.x; oeDx = 0; oeReady = false; }

  // Paddle speed over the last ~35ms of real input; settles to 0 within that once input stops.
  function measurePaddleVel(now = env.performance.now()) {
    while (_xHistory.length > 1 && _xHistory[1].t <= now - VEL_WINDOW_MS) _xHistory.shift();
    if (!_xHistory.length) return 0;
    return (paddle.x - _xHistory[0].x) / (Math.max(8, now - _xHistory[0].t) / 1000);
  }

  function markLag() { if (!_lagPending) { _lagPending = true; _lagFrame = g.frameNo; } }
  function onFrameDrawn() { if (_lagPending) { lastPointerLagFrames = g.frameNo - _lagFrame - 1; _lagPending = false; } }

  // the canvas fills the window, so its box only changes on resize: read it then, never per pointer event
  let _rect = { left: 0, width: env.innerWidth };
  const cacheRect = () => { const r = canvas.getBoundingClientRect(); _rect = { left: r.left, width: r.width }; };
  env.addEventListener('resize', cacheRect);
  const travelPerPixel = () => (2 * paddleMaxX(world)) / (_rect.width * (1 - 2 * POINTER_MARGIN) || 1);
  function pointerToX(clientX) {
    const r = _rect, span = r.width * (1 - 2 * POINTER_MARGIN) || 1;
    const t = clamp((clientX - r.left - r.width * POINTER_MARGIN) / span, 0, 1);
    return -paddleMaxX(world) + 2 * paddleMaxX(world) * t;
  }
  const locked = () => document.pointerLockElement === canvas;

  env.addEventListener('pointermove', event => {
    if (g.state !== 'playing') return;
    if (locked()) { aimPaddle(paddleTargetX + event.movementX * travelPerPixel(), 'raw', event.timeStamp); markLag(); return; }
    const mode = event.pointerType === 'touch' ? 'touch' : 'mouse', samples = event.getCoalescedEvents?.();
    for (const e of samples?.length ? samples : [event]) aimPaddle(pointerToX(e.clientX), mode, e.timeStamp);   // the last coalesced sample is the event itself
    markLag();
  });

  // Two-finger sideways swipe. Natural scrolling (fingers right -> deltaX < 0) moves the paddle with the fingers.
  env.addEventListener('wheel', event => {
    if (g.state !== 'playing' || event.deltaX === 0) return;    // every fraction counts: paddleTargetX keeps it
    event.preventDefault();
    const unit = event.deltaMode === 1 ? 16 : event.deltaMode === 2 ? env.innerWidth : 1;
    aimPaddle(paddleTargetX - event.deltaX * unit * travelPerPixel() * 1.35, 'trackpad', event.timeStamp);   // trackpads get +35% reach; the mouse stays 1:1
    markLag();
  }, { passive: false });

  // Touch: one finger, followed by its identifier, drags the paddle; a short tap (not a drag) launches.
  let touchId = null, touchLastX = 0, touchTravel = 0, tapLaunch = false, lastDownType = 'mouse';
  const trackedTouch = list => [...list].find(t => t.identifier === touchId);
  canvas.addEventListener('touchstart', event => {
    if (g.state !== 'playing') return;
    event.preventDefault();
    if (touchId !== null && trackedTouch(event.touches)) return;
    const t = event.changedTouches[0];
    touchId = t.identifier; touchLastX = t.clientX; touchTravel = 0;
    aimPaddle(pointerToX(t.clientX), 'touch', event.timeStamp);
    markLag();
  }, { passive: false });
  canvas.addEventListener('touchmove', event => {
    if (g.state !== 'playing') return;
    event.preventDefault();
    const t = trackedTouch(event.changedTouches);
    if (!t) return;
    touchTravel += Math.abs(t.clientX - touchLastX); touchLastX = t.clientX;
    aimPaddle(pointerToX(t.clientX), 'touch', event.timeStamp);
    markLag();
  }, { passive: false });
  for (const type of ['touchend', 'touchcancel']) canvas.addEventListener(type, event => {
    if (!trackedTouch(event.changedTouches)) return;
    if (type === 'touchend' && g.state === 'playing' && touchTravel < 12) tapLaunch = true;
    touchId = null;
  });
  canvas.addEventListener('pointerdown', event => { lastDownType = event.pointerType; }, true);

  // Mouse Lock: a mouse click that starts or plays a round captures the cursor, so it never drifts to a screen edge
  canvas.addEventListener('pointerdown', event => {
    if (!rawMouse || !['playing', 'title', 'over', 'won'].includes(g.state) || locked() || event.pointerType !== 'mouse') return;
    try {
      const p = canvas.requestPointerLock({ unadjustedMovement: true });
      p?.catch?.(() => { try { canvas.requestPointerLock()?.catch?.(() => {}); } catch {} });
    } catch {}
  });

  // Mouse buttons: mousedown/mouseup fire for every button, unlike pointerdown/pointerup which only fire
  // when the first/last button of a chord changes. Each button records its own click edge and held state;
  // mouseup is on window, so a release outside the canvas is never missed.
  const _mouseButtons = new Set();
  function _clearInputEdges() { _clicks.clear(); _stepClicks.clear(); _pressed.clear(); _stepPressed.clear(); tapLaunch = false; if (touchId !== null) touchTravel = 999; }
  function _clearHeldInput() { mouseHeld = false; _mouseButtons.clear(); _held.clear(); _clearInputEdges(); }
  canvas.addEventListener('mousedown', event => {
    if (lastDownType !== 'mouse' || event.sourceCapabilities?.firesTouchEvents) return;  // ignore a touch's compatibility mousedown
    _mouseButtons.add(event.button);
    _recordClick(event.button);
    if (event.button === 0) mouseHeld = true;
  });
  env.addEventListener('mouseup', event => {
    _mouseButtons.delete(event.button);
    if (event.button === 0) mouseHeld = false;
  });

  // right click never opens a menu and middle click never autoscrolls while playing
  env.addEventListener('contextmenu', event => {
    if (g.state === 'playing' || event.target === canvas) event.preventDefault();
    else _clearHeldInput();                                // an opened menu can swallow the matching mouseup
  });
  env.addEventListener('mousedown', event => { if (event.button === 1 && (g.state === 'playing' || event.target === canvas)) event.preventDefault(); });
  env.addEventListener('auxclick', event => { if (event.button === 1) event.preventDefault(); });
  env.addEventListener('blur', () => { _clearHeldInput(); if (g.state === 'playing') onPause(); });
  document.addEventListener('visibilitychange', () => { if (!document.hidden) return; _clearHeldInput(); if (g.state === 'playing') onPause(); });

  document.addEventListener('pointerlockchange', () => {
    if (!locked()) _clearHeldInput();                                   // a lost lock can swallow the matching keyup/mouseup
    if (!locked() && g.state === 'playing' && !_rawExiting) {           // Esc while locked lands here
      onPause();
      _pressed.delete('Escape'); _stepPressed.delete('Escape');         // that Esc must not also resume
    }
    _rawExiting = false;
  });
  document.addEventListener('pointerlockerror', () => {});

  function setRawMouse(on) {
    rawMouse = on;
    saved.set('pointerLock', on);
    $('raw-toggle').textContent = `Mouse Lock (keeps cursor in game): ${on ? 'On' : 'Off'}`;
    if (!on && locked()) { _rawExiting = true; document.exitPointerLock(); }
  }
  for (const type of ['pointerdown', 'mousedown', 'click']) $('raw-toggle').addEventListener(type, event => {
    event.stopPropagation();
    if (type === 'click') setRawMouse(!rawMouse);
  });
  env.addEventListener('keydown', event => { if (event.code === 'KeyG' && !event.repeat) setRawMouse(!rawMouse); });

  function exitPointerLockIfNotPlaying() {
    if (g.state !== 'playing' && locked()) { _rawExiting = true; document.exitPointerLock(); }
  }

  function resetClean() {
    mouseHeld = false;
    oeLastT = 0;
    inputMode = 'mouse';
  }

  return {
    pointer,
    isHeld,
    wasPressed,
    wasClicked,
    pick,
    pickPlane,
    setPaddleX,
    stepPaddleFilter,
    aimPaddle,
    holdPaddle,
    measurePaddleVel,
    cacheRect,
    pointerToX,
    locked,
    setRawMouse,
    exitPointerLockIfNotPlaying,
    onFrameDrawn,
    _clearInputEdges,
    _clearHeldInput,
    clearStepEdges() { _stepPressed.clear(); _stepClicks.clear(); },
    clearFrameEdges() { _pressed.clear(); _clicks.clear(); },
    clearHistory() { _xHistory.length = 0; },
    setInStep(v) { _inStep = !!v; },
    resetClean,
    get pressedSize() { return _pressed.size; },
    get pressedCodes() { return [..._pressed]; },
    get mouseHeld() { return mouseHeld; },
    set mouseHeld(v) { mouseHeld = !!v; },
    get mouseButtons() { return [..._mouseButtons].sort((a, b) => a - b); },
    get heldKeys() { return [..._held]; },
    get rawMouse() { return rawMouse; },
    get inputMode() { return inputMode; },
    get lastPointerLagFrames() { return lastPointerLagFrames; },
    get paddleTargetX() { return paddleTargetX; },
    set paddleTargetX(v) { paddleTargetX = v; },
    get tapLaunch() { return tapLaunch; },
    set tapLaunch(v) { tapLaunch = !!v; },
    get lastDownType() { return lastDownType; },
    get paddleFilter() {
      return Object.freeze({
        minCutoff: ONE_EURO_MIN_CUTOFF, beta: ONE_EURO_BETA, dCutoff: ONE_EURO_D_CUTOFF,
        lastCutoffHz: oeLastCutoff, lastLatencyMs: oeLastLatencyMs, targetX: paddleTargetX, filteredX: paddle.x,
      });
    },
  };
}
