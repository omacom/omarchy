// Three.js VFX pools: particles, shards, rings, lightning bolts, shield tethers, ambient dust,
// fire plumes, frost crystals, tornados, flash cores, floor decals, Tron warp tracks, and camera kinetics.

import {
  PALETTE, ARENA_HALF_W, ARENA_HALF_H, BARRIER_Y,
  comboTier, clamp, damp, mixColor, makeRr,
} from './config.js';

export function createVfx({ env, scene, camera, renderer, world, audio, g, rand = Math.random, multiplier, onCallout, hooks }) {
  const { THREE, document } = env;
  const paddle = world.paddle;
  const rr = makeRr(rand);
  const mix = (a, b, t) => mixColor(THREE, a, b, t);

  // ---- particles, shards, rings, lightning: everything pooled, nothing allocated per frame ----
  const PMAX = 4200;
  const pPos = new Float32Array(PMAX * 3), pCol = new Float32Array(PMAX * 3), pSize = new Float32Array(PMAX), pAlpha = new Float32Array(PMAX);
  const pVel = new Float32Array(PMAX * 3), pLife = new Float32Array(PMAX), pMax = new Float32Array(PMAX), pS0 = new Float32Array(PMAX), pGrav = new Float32Array(PMAX), pDrag = new Float32Array(PMAX);
  let pCursor = 0, pActive = 0, pGeo, shardMesh, ringMesh, boltLines, tetherLines, dustGeo;
  const pUniforms = { uScale: { value: 400 }, uMaxSize: { value: 40 } };   // uMaxSize bounds overdraw, in drawing-buffer pixels
  const SHARDS = 520, RINGS = 96, BOLTS = 72, BOLT_SEGS = 7, TETHERS = 64, DUST = 320;
  const shard = { pos: new Float32Array(SHARDS * 3), vel: new Float32Array(SHARDS * 3), rot: new Float32Array(SHARDS * 3), spin: new Float32Array(SHARDS * 3), life: new Float32Array(SHARDS), max: new Float32Array(SHARDS), size: new Float32Array(SHARDS) };
  const ring = { x: new Float32Array(RINGS), y: new Float32Array(RINGS), z: new Float32Array(RINGS), r0: new Float32Array(RINGS), r1: new Float32Array(RINGS), life: new Float32Array(RINGS), max: new Float32Array(RINGS), col: Array.from({ length: RINGS }, () => new THREE.Color()) };
  const bolt = { col: Array.from({ length: BOLTS }, () => new THREE.Color()), x0: new Float32Array(BOLTS), y0: new Float32Array(BOLTS), x1: new Float32Array(BOLTS), y1: new Float32Array(BOLTS), life: new Float32Array(BOLTS), max: new Float32Array(BOLTS), h: new Float32Array(BOLTS) };
  let shardCursor = 0, ringCursor = 0, boltCursor = 0, shardActive = 0, ringActive = 0, _shardsNew = false, _ringsNew = false;
  const _dummy = new THREE.Object3D(), _c = new THREE.Color(), _black = new THREE.Color(0, 0, 0);
  const FX = {};                                          // named effect colours, all from PALETTE

  function initColors() {
    const rowColors = [PALETTE.red, PALETTE.orange, PALETTE.yellow, PALETTE.green, PALETTE.cyan, PALETTE.blue, PALETTE.magenta, PALETTE.accent];
    FX.rainbow = rowColors.map(c => new THREE.Color(c));
    const fx = c => new THREE.Color(c);
    Object.assign(FX, {
      paddle: fx(PALETTE.accent), wall: fx(PALETTE.cyan), gold: fx(PALETTE.yellow), explode: fx(PALETTE.orange), hot: fx(PALETTE.yellow),
      pierce: fx(PALETTE.orange), zap: fx(PALETTE.yellow), bumper: fx(PALETTE.magenta), portal: fx(PALETTE.cyan), shield: fx(PALETTE.blue),
      regen: fx(PALETTE.green), laser: fx(PALETTE.red), orb: fx(PALETTE.red), lost: fx(PALETTE.red), trail: fx(PALETTE.cyan), chrono: fx(PALETTE.magenta),
      thrust: fx(PALETTE.orange), strike: fx(PALETTE.yellow), magnet: fx(PALETTE.green), dust: mix(PALETTE.muted, PALETTE.foreground, 0.4),
    });
    const gold = mix(PALETTE.yellow, PALETTE.orange, 0.35);
    FX.pw = { E: fx(PALETTE.cyan), L: fx(PALETTE.red), H: fx(PALETTE.orange), K: fx(PALETTE.yellow), M: fx(mix(PALETTE.cyan, PALETTE.foreground, 0.4)), N: fx(PALETTE.orange), W: fx(mix(PALETTE.orange, PALETTE.red, 0.4)),
      B: fx(PALETTE.magenta), Z: fx(mix(PALETTE.cyan, PALETTE.foreground, 0.5)), S: fx(mix(PALETTE.blue, PALETTE.foreground, 0.35)), A: fx(PALETTE.green), C: fx(mix(PALETTE.green, PALETTE.cyan, 0.5)), '+': fx(PALETTE.green),
      D: fx(PALETTE.red), G: fx(PALETTE.red), V: fx(mix(PALETTE.red, PALETTE.magenta, 0.4)), F: fx(gold) };
    FX.portalPair = [fx('#00f5ff'), fx('#ff3df0')];   // pair 0 cyan, pair 1 magenta: both mouths and the Tron track share one colour
    // elemental colours burn white-hot through bloom
    Object.assign(FX, {
      core: mix(PALETTE.yellow, PALETTE.foreground, 0.55),
      flame: mix(PALETTE.orange, PALETTE.yellow, 0.5),
      ember: mix(PALETTE.orange, PALETTE.red, 0.3),
      ice: mix(PALETTE.cyan, PALETTE.foreground, 0.45),
      scorch: mix(PALETTE.orange, PALETTE.red, 0.5),
      plasma: fx(mix(PALETTE.magenta, PALETTE.orange, 0.45)), wind: mix(PALETTE.cyan, PALETTE.foreground, 0.6),
    });
  }

  // live particles are kept packed in [0, pActive): only that slice is simulated, uploaded and drawn
  function emitP(x, y, z, vx, vy, vz, color, size, life, grav = 0, drag = 1.5) {
    let i;
    if (pActive < PMAX) i = pActive++;
    else { i = pCursor; pCursor = (pCursor + 1) % PMAX; }      // full: recycle the oldest-ish slot
    pPos[i * 3] = x; pPos[i * 3 + 1] = y; pPos[i * 3 + 2] = z;
    pVel[i * 3] = vx; pVel[i * 3 + 1] = vy; pVel[i * 3 + 2] = vz;
    pCol[i * 3] = color.r; pCol[i * 3 + 1] = color.g; pCol[i * 3 + 2] = color.b;
    pS0[i] = size; pLife[i] = life; pMax[i] = life; pGrav[i] = grav; pDrag[i] = drag;
  }

  // a burst at physics (x, y) and height h
  function burst(x, y, h, count, color, speed = 6, life = 0.6, size = 0.22, up = 3, grav = -9) {
    for (let i = 0; i < count; i++) {
      const a = rand() * Math.PI * 2, s = speed * (0.35 + rand() * 0.65);
      emitP(x, h, -y, Math.cos(a) * s, up * rand(), Math.sin(a) * s, color, size * (0.6 + rand() * 0.8), life * (0.6 + rand() * 0.6), grav);
    }
  }
  function shards(x, y, count, color, speed = 5) {
    for (let i = 0; i < count; i++) {
      const k = shardCursor; shardCursor = (shardCursor + 1) % SHARDS;
      const a = rand() * Math.PI * 2, s = speed * (0.3 + rand() * 0.7);
      shard.pos.set([x + rr(0.5), 0.3 + rand() * 0.2, -y + rr(0.2)], k * 3);
      shard.vel.set([Math.cos(a) * s, 2 + rand() * 5, Math.sin(a) * s], k * 3);
      shard.rot.set([rr(3), rr(3), rr(3)], k * 3);
      shard.spin.set([rr(14), rr(14), rr(14)], k * 3);
      shard.max[k] = shard.life[k] = 0.7 + rand() * 0.6;
      shard.size[k] = 0.7 + rand() * 0.9;
      shardMesh.setColorAt(k, color);
    }
    shardMesh.instanceColor.needsUpdate = true;
    _shardsNew = true;
  }
  function ringAt(x, y, h, r0, r1, color, life = 0.45) {
    const k = ringCursor; ringCursor = (ringCursor + 1) % RINGS;
    ring.x[k] = x; ring.y[k] = h; ring.z[k] = -y; ring.r0[k] = r0; ring.r1[k] = r1; ring.max[k] = ring.life[k] = life;
    ring.col[k].copy(color);
    _ringsNew = true;
  }
  function boltAt(x0, y0, x1, y1, color = FX.zap, life = 0.22) {
    const k = boltCursor; boltCursor = (boltCursor + 1) % BOLTS;
    bolt.col[k].copy(color);
    bolt.x0[k] = x0; bolt.y0[k] = y0; bolt.x1[k] = x1; bolt.y1[k] = y1; bolt.life[k] = bolt.max[k] = life; bolt.h[k] = 0.4 + rand() * 0.9;
  }
  function fireworks(n = 6) {
    for (let f = 0; f < n; f++) {
      const x = rr(ARENA_HALF_W * 0.8), y = rr(4) + 2, col = FX.rainbow[f % FX.rainbow.length];
      for (let i = 0; i < 46; i++) {
        const a = rand() * Math.PI * 2, e = rand() * Math.PI - Math.PI / 2, s = 5 + rand() * 3;
        emitP(x, 3 + f * 0.3, -y, Math.cos(a) * Math.cos(e) * s, Math.sin(e) * s + 3, Math.sin(a) * Math.cos(e) * s, col, 0.3, 1.2 + rand() * 0.6, -7, 0.8);
      }
      ringAt(x, y, 3, 0.2, 4, col, 0.7);
    }
  }

  // ---- elemental layer: fire plumes, frost crystals, tornados, flash cores, floor flashes, camera kinetics.
  // Every pool is sized here and its meshes made once in buildElements(); spawning only writes into slots. ----
  const FIRES = 24, FROST = 56, TWISTERS = 6, TW_RINGS = 10, FLASHES = 10, DECALS = 6;
  const plume = { x: new Float32Array(FIRES), y: new Float32Array(FIRES), k: new Float32Array(FIRES), life: new Float32Array(FIRES), max: new Float32Array(FIRES) };
  const frost = { pos: new Float32Array(FROST * 3), rot: new Float32Array(FROST * 3), spin: new Float32Array(FROST * 3), ph: new Float32Array(FROST), size: new Float32Array(FROST) };
  const twist = { x: new Float32Array(TWISTERS), y: new Float32Array(TWISTERS), s: new Float32Array(TWISTERS), life: new Float32Array(TWISTERS), max: new Float32Array(TWISTERS), col: Array.from({ length: TWISTERS }, () => new THREE.Color()) };
  const flash = { x: new Float32Array(FLASHES), y: new Float32Array(FLASHES), r: new Float32Array(FLASHES), life: new Float32Array(FLASHES), max: new Float32Array(FLASHES), col: Array.from({ length: FLASHES }, () => new THREE.Color()) };
  // Floor flashes are textured quads, not lights: a PointLight makes every PBR pixel in the arena pay for it.
  const decals = [], decalLife = new Float32Array(DECALS), decalSize = new Float32Array(DECALS), decalPow = new Float32Array(DECALS), DECAL_TIME = 0.24;
  // smoothed frame time; when it runs long and the cloud is already thick, ambient spawns thin by 30%
  let frameAvg = 1 / 120, spawnKeep = 1;
  let plumeCursor = 0, twistCursor = 0, flashCursor = 0, decalCursor = 0, frostAmt = 0, frostMesh, twistMesh, flashMesh;
  const cam = { kx: 0, ky: 0, vx: 0, vy: 0, roll: 0, vroll: 0, fov: 0, vfov: 0, ax: 0, ay: 0, ar: 0, af: 0 };
  const vfxStats = { fire: 0, ice: 0, tornado: 0, lightning: 0, flash: 0, lights: 0, shake: 0, kick: 0, fovPunch: 0, roll: 0, drawCalls: 0, warpTracks: 0, triggers: { fire: 0, ice: 0, tornado: 0, lightning: 0, flash: 0, kick: 0, portalTrack: 0 } };
  const WARP_TRACKS = 8, WARP_FADE = 0.45, WARP_MAX_PTS = 8;
  const warpTracks = [];
  let warpTrackCursor = 0;

  function clearWarpTracks() {
    for (const tr of warpTracks) {
      tr.active = false; tr.fading = false; tr.ball = null;
      if (tr.outer) { tr.outer.visible = tr.core.visible = tr.head.visible = tr.headGlow.visible = tr.ring.visible = false; }
    }
    vfxStats.warpTracks = 0;
  }
  function spawnWarpTrack(ball, path, pair, x0, y0, x1, y1) {
    if (!warpTracks.length || !path?.length) return;
    const tr = warpTracks[warpTrackCursor]; warpTrackCursor = (warpTrackCursor + 1) % WARP_TRACKS;
    tr.ball = ball; tr.pair = pair; tr.fromX = x0; tr.fromY = y0; tr.toX = x1; tr.toY = y1; tr.prog = 0; tr.active = true; tr.fading = false; tr.fade = 0;
    tr.count = Math.min(path.length, WARP_MAX_PTS);
    let total = 0; tr.lens[0] = 0;
    for (let i = 0; i < tr.count; i++) { tr.px[i] = path[i].x; tr.py[i] = path[i].y; if (i) { total += Math.hypot(tr.px[i] - tr.px[i - 1], tr.py[i] - tr.py[i - 1]); tr.lens[i] = total; } }
    tr.total = Math.max(total, 0.001);
    const col = FX.portalPair[(pair ?? 0) % 2]; tr.color.copy(col);
    tr.outer.material.color.copy(col); tr.headGlow.material.color.copy(col); tr.ring.material.color.copy(col);
    vfxStats.triggers.portalTrack++;
  }
  function warpHeadAt(tr, prog, out) {
    const d = clamp(prog, 0, 1) * tr.total;
    for (let i = 1; i < tr.count; i++) if (d <= tr.lens[i] || i === tr.count - 1) { const seg = (tr.lens[i] - tr.lens[i - 1]) || 1, f = clamp((d - tr.lens[i - 1]) / seg, 0, 1); out.x = tr.px[i - 1] + (tr.px[i] - tr.px[i - 1]) * f; out.y = tr.py[i - 1] + (tr.py[i] - tr.py[i - 1]) * f; return out; }
    out.x = tr.px[tr.count - 1]; out.y = tr.py[tr.count - 1]; return out;
  }
  const _warpHead = { x: 0, y: 0 };
  function writeRibbon(tr, mesh, width, prog) {
    // effective points: whole path up to prog, plus the head point; written into preallocated draw arrays
    let n = 0;
    for (let i = 0; i < tr.count; i++) { if (tr.lens[i] / tr.total <= prog + 1e-6) { tr.dx[n] = tr.px[i]; tr.dy[n] = tr.py[i]; n++; } else break; }
    warpHeadAt(tr, prog, _warpHead);
    if (!n || Math.hypot(_warpHead.x - tr.dx[n - 1], _warpHead.y - tr.dy[n - 1]) > 1e-4) { tr.dx[n] = _warpHead.x; tr.dy[n] = _warpHead.y; n++; }
    if (n < 2) { mesh.visible = false; return 0; }
    const pos = mesh.geometry.attributes.position, hw = width / 2;
    for (let i = 0; i < n; i++) {
      const px0 = tr.dx[Math.max(0, i - 1)], py0 = tr.dy[Math.max(0, i - 1)], px1 = tr.dx[Math.min(n - 1, i + 1)], py1 = tr.dy[Math.min(n - 1, i + 1)];
      let vx = px1 - px0, vy = py1 - py0; const l = Math.hypot(vx, vy) || 1; vx /= l; vy /= l;
      const nx = -vy, ny = vx;
      pos.setXYZ(i * 2, tr.dx[i] + nx * hw, 0.35, -(tr.dy[i] + ny * hw));
      pos.setXYZ(i * 2 + 1, tr.dx[i] - nx * hw, 0.35, -(tr.dy[i] - ny * hw));
    }
    mesh.geometry.setDrawRange(0, (n - 1) * 6);
    pos.needsUpdate = true; mesh.visible = true;
    return n;
  }
  function buildWarpTracks() {
    const idx = [];
    for (let i = 0; i < WARP_MAX_PTS - 1; i++) { const a = i * 2; idx.push(a, a + 1, a + 2, a + 1, a + 3, a + 2); }
    const headGeo = new THREE.SphereGeometry(0.18, 12, 8), glowGeo = new THREE.SphereGeometry(0.36, 12, 8), ringGeo = new THREE.RingGeometry(0.52, 0.68, 40).rotateX(-Math.PI / 2);
    for (let s = 0; s < WARP_TRACKS; s++) {
      const mkRibbon = col => {
        const gGeo = new THREE.BufferGeometry();
        gGeo.setAttribute('position', new THREE.BufferAttribute(new Float32Array(WARP_MAX_PTS * 2 * 3), 3).setUsage(THREE.DynamicDrawUsage));
        gGeo.setIndex(idx); gGeo.setDrawRange(0, 0);
        const m = new THREE.Mesh(gGeo, new THREE.MeshBasicMaterial({ color: col, transparent: true, opacity: 0.85, blending: THREE.AdditiveBlending, depthWrite: false, side: THREE.DoubleSide }));
        m.frustumCulled = false; m.visible = false; scene.add(m); return m;
      };
      const outer = mkRibbon(0x00f5ff), core = mkRibbon(0xffffff);
      const head = new THREE.Mesh(headGeo, new THREE.MeshBasicMaterial({ color: 0xffffff, transparent: true, opacity: 0.95, blending: THREE.AdditiveBlending, depthWrite: false }));
      const headGlow = new THREE.Mesh(glowGeo, new THREE.MeshBasicMaterial({ color: 0x00f5ff, transparent: true, opacity: 0.55, blending: THREE.AdditiveBlending, depthWrite: false }));
      const ringM = new THREE.Mesh(ringGeo, new THREE.MeshBasicMaterial({ color: 0x00f5ff, transparent: true, opacity: 0.8, blending: THREE.AdditiveBlending, depthWrite: false, side: THREE.DoubleSide }));
      for (const m of [head, headGlow, ringM]) { m.frustumCulled = false; m.visible = false; scene.add(m); }
      warpTracks.push({ active: false, fading: false, fade: 0, prog: 0, pair: 0, ball: null, fromX: 0, fromY: 0, toX: 0, toY: 0, count: 0, total: 1, px: new Float32Array(WARP_MAX_PTS), py: new Float32Array(WARP_MAX_PTS), lens: new Float32Array(WARP_MAX_PTS), dx: new Float32Array(WARP_MAX_PTS), dy: new Float32Array(WARP_MAX_PTS), color: new THREE.Color(0x00f5ff), outer, core, head, headGlow, ring: ringM });
    }
  }
  function drawWarpTracks(dt, t, playing) {
    let visible = 0;
    for (const tr of warpTracks) {
      if (!tr.active && !tr.fading) { if (tr.outer.visible) { tr.outer.visible = tr.core.visible = tr.head.visible = tr.headGlow.visible = tr.ring.visible = false; } continue; }
      if (tr.active && tr.ball && !tr.ball.warp) { tr.active = false; tr.fading = true; tr.fade = WARP_FADE; tr.prog = 1; }
      let fadeF = 1;
      if (tr.fading) { if (playing) tr.fade -= dt; fadeF = clamp(tr.fade / WARP_FADE, 0, 1); if (tr.fade <= 0) { tr.fading = false; tr.ball = null; tr.outer.visible = tr.core.visible = tr.head.visible = tr.headGlow.visible = tr.ring.visible = false; continue; } }
      else if (tr.ball?.warp) tr.prog = clamp(tr.ball.warp.t / tr.ball.warp.dur, 0, 1);
      visible++;
      tr.outer.material.opacity = 0.78 * fadeF; tr.core.material.opacity = 0.95 * fadeF;
      writeRibbon(tr, tr.outer, 0.26, tr.prog); writeRibbon(tr, tr.core, 0.07, tr.prog);
      tr.outer.visible = tr.core.visible = fadeF > 0;
      warpHeadAt(tr, tr.prog, _warpHead);
      const showHead = !tr.fading && fadeF > 0;
      tr.head.visible = tr.headGlow.visible = showHead;
      if (showHead) {
        tr.head.position.set(_warpHead.x, 0.35, -_warpHead.y); tr.headGlow.position.copy(tr.head.position);
        const s = 1 + 0.25 * Math.sin(t * 24); tr.head.scale.setScalar(s); tr.headGlow.scale.setScalar(s);
        if (playing && rand() < 0.7) emitP(_warpHead.x, 0.35, -_warpHead.y, rr(1.5), 1 + rand() * 2, rr(1.5), tr.color, 0.2, 0.3, 0, 2);
      }
      tr.ring.visible = true;
      tr.ring.position.set(tr.toX, 0.36, -tr.toY);
      const tighten = tr.fading ? 1 : 1.55 - 0.55 * tr.prog;
      tr.ring.scale.setScalar(tighten * (1 + 0.07 * Math.sin(t * 18)));
      tr.ring.material.opacity = (tr.fading ? 0.5 : 0.55 + 0.45 * tr.prog) * fadeF;
    }
    vfxStats.warpTracks = visible;
  }

  function plumeAt(x, y, k = 1, life = 0.9) {
    const i = plumeCursor; plumeCursor = (plumeCursor + 1) % FIRES;
    plume.x[i] = x; plume.y[i] = y; plume.k[i] = k; plume.max[i] = plume.life[i] = life;
    vfxStats.triggers.fire++;
    for (let n = 0; n < 26 * k; n++) emitP(x + rr(0.3 * k), 0.25, -y + rr(0.3 * k), rr(3) * k, 1 + rand() * 5, rr(3) * k, FX.core, 0.6 * k, 0.32, 3, 3);
    ringAt(x, y, 0.05, 0.3, 2.4 * k, FX.scorch, 0.9);
  }
  function twisterAt(x, y, s, life, color) {
    const i = twistCursor; twistCursor = (twistCursor + 1) % TWISTERS;
    twist.x[i] = x; twist.y[i] = y; twist.s[i] = s; twist.max[i] = twist.life[i] = life; twist.col[i].copy(color);
    vfxStats.triggers.tornado++;
  }
  function flashAt(x, y, r, color, power = 1) {
    const i = flashCursor; flashCursor = (flashCursor + 1) % FLASHES;
    flash.x[i] = x; flash.y[i] = y; flash.r[i] = r; flash.max[i] = flash.life[i] = 0.14; flash.col[i].copy(color);
    vfxStats.triggers.flash++;
    floorFlashAt(x, y, color, power);
  }
  function floorFlashAt(x, y, color, power = 1) {
    const i = decalCursor; decalCursor = (decalCursor + 1) % DECALS;
    const m = decals[i];
    if (!m) return;
    m.material.color.copy(color); m.position.set(x, 0.045, -y);
    decalSize[i] = clamp(4 + 4.5 * power, 5, 10); decalPow[i] = Math.min(1, 0.4 + 0.6 * power); decalLife[i] = DECAL_TIME;
  }
  function flashTexture() {
    const c = document.createElement('canvas'); c.width = c.height = 128;
    const ctx = c.getContext('2d'), grad = ctx.createRadialGradient(64, 64, 0, 64, 64, 64);
    for (const [at, a] of [[0, 1], [0.18, 0.85], [0.45, 0.4], [0.75, 0.12], [1, 0]]) grad.addColorStop(at, `rgba(255,255,255,${a})`);
    ctx.fillStyle = grad; ctx.fillRect(0, 0, 128, 128);
    const tex = new THREE.CanvasTexture(c); tex.colorSpace = THREE.SRGBColorSpace;
    return tex;
  }
  // a camera punch: kicked away from where the blast happened, a roll, and the lens pulled in
  function kick(x, y, amt, fov = 0) {
    const dx = camera.position.x - x, dz = camera.position.z + y, l = Math.hypot(dx, dz) || 1;
    cam.vx += dx / l * amt * 7; cam.vy += amt * 5;
    cam.vroll += (rand() < 0.5 ? -1 : 1) * amt * 0.35 + (x > 0 ? -1 : 1) * amt * 0.2;
    cam.vfov += fov * 30;
    g.shake = Math.max(g.shake, amt * 0.9);
    vfxStats.triggers.kick++;
  }
  function frostStorm() {
    vfxStats.triggers.ice++;
    for (let i = 0; i < FROST; i++) {
      frost.pos.set([rr(ARENA_HALF_W), 0.6 + rand() * 3.4, rr(ARENA_HALF_H)], i * 3);
      frost.rot.set([rr(3), rr(3), rr(3)], i * 3);
      frost.spin.set([rr(3), rr(5), rr(3)], i * 3);
      frost.ph[i] = rand() * 6.28; frost.size[i] = 0.6 + rand() * 1.1;
    }
  }
  // forked 3D lightning: the main stroke, then 2-3 shorter flickering forks off its body
  function lightning(x0, y0, x1, y1, color, forks = 3) {
    boltAt(x0, y0, x1, y1, color); boltAt(x0, y0, x1, y1, FX.core);
    vfxStats.triggers.lightning++;
    for (let f = 0; f < forks; f++) {
      const t = 0.3 + rand() * 0.5, mx = x0 + (x1 - x0) * t, my = y0 + (y1 - y0) * t;
      boltAt(mx, my, mx + rr(2.2), my + rr(2.2), color, 0.12 + rand() * 0.1);
    }
    burst(x1, y1, 0.5, 14, color, 7, 0.3, 0.18, 6, -14);
    ringAt(x1, y1, 0.45, 0.2, 1.4, color, 0.28); ringAt(x1, y1, 0.3, 0.2, 2.2, FX.core, 0.22);
  }

  function buildElements() {
    const blend = THREE.AdditiveBlending;
    frostMesh = new THREE.InstancedMesh(new THREE.OctahedronGeometry(0.16, 0).scale(0.6, 1.8, 0.6), new THREE.MeshStandardMaterial({ color: FX.pw.S, emissive: FX.pw.S, emissiveIntensity: 1.1, flatShading: true, metalness: 0.6, roughness: 0.15, transparent: true, opacity: 0.92 }), FROST);
    twistMesh = new THREE.InstancedMesh(new THREE.TorusGeometry(1, 0.035, 5, 28, Math.PI * 1.35).rotateX(Math.PI / 2), new THREE.MeshBasicMaterial({ transparent: true, depthWrite: false, opacity: 0.85, blending: blend, side: THREE.DoubleSide }), TWISTERS * TW_RINGS);
    flashMesh = new THREE.InstancedMesh(new THREE.IcosahedronGeometry(1, 2), new THREE.MeshBasicMaterial({ transparent: true, depthWrite: false, opacity: 0.9, blending: blend }), FLASHES);
    _dummy.position.set(0, 0, 0); _dummy.rotation.set(0, 0, 0); _dummy.scale.setScalar(0); _dummy.updateMatrix();
    for (const m of [frostMesh, twistMesh, flashMesh]) {
      m.instanceMatrix.setUsage(THREE.DynamicDrawUsage); m.frustumCulled = false; m.count = 0;
      for (let i = 0; i < m.instanceMatrix.count; i++) { m.setMatrixAt(i, _dummy.matrix); m.setColorAt(i, _c.set(PALETTE.foreground)); }
      scene.add(m);
    }
    renderer.info.autoReset = false;                     // counted over every pass of a frame, read by vfxStats
    const flashTex = flashTexture(), quad = new THREE.PlaneGeometry(1, 1).rotateX(-Math.PI / 2);
    for (let i = 0; i < DECALS; i++) {
      const m = new THREE.Mesh(quad, new THREE.MeshBasicMaterial({ map: flashTex, transparent: true, depthWrite: false, blending: blend }));
      m.visible = false; scene.add(m); decals.push(m);
    }
  }

  function buildPools() {
    const W = ARENA_HALF_W, H = ARENA_HALF_H;
    // particle pool: one Points cloud, per-particle colour, size and fade
    pGeo = new THREE.BufferGeometry();
    pGeo.setAttribute('position', new THREE.BufferAttribute(pPos, 3).setUsage(THREE.DynamicDrawUsage));
    pGeo.setAttribute('pcolor', new THREE.BufferAttribute(pCol, 3).setUsage(THREE.DynamicDrawUsage));
    pGeo.setAttribute('psize', new THREE.BufferAttribute(pSize, 1).setUsage(THREE.DynamicDrawUsage));
    pGeo.setAttribute('palpha', new THREE.BufferAttribute(pAlpha, 1).setUsage(THREE.DynamicDrawUsage));
    const pMat = new THREE.ShaderMaterial({
      uniforms: pUniforms, transparent: true, depthWrite: false,
      blending: THREE.AdditiveBlending,
      vertexShader: `attribute vec3 pcolor; attribute float psize; attribute float palpha; uniform float uScale; uniform float uMaxSize; varying vec3 vC; varying float vA;
        void main() { vC = pcolor; vA = palpha; vec4 mv = modelViewMatrix * vec4(position, 1.0); gl_PointSize = min(psize * uScale / -mv.z, uMaxSize); gl_Position = projectionMatrix * mv; }`,
      fragmentShader: `varying vec3 vC; varying float vA;
        void main() { float d = length(gl_PointCoord - 0.5); if (d > 0.5) discard;
          float r = 1.0 - d * 2.0, core = pow(r, 5.0);
          float a = pow(r, 1.4) * 0.85 + core * 0.4;
          vec3 col = vC * (1.25 + core * 2.6);
          gl_FragColor = vec4(col, min(1.0, a * vA));
          #include <colorspace_fragment>
        }`,
    });
    const points = new THREE.Points(pGeo, pMat);
    points.frustumCulled = false;
    scene.add(points);

    // ambient dust drifting above and around the arena
    dustGeo = new THREE.BufferGeometry();
    const dPos = new Float32Array(DUST * 3), dCol = new Float32Array(DUST * 3), dSize = new Float32Array(DUST), dAlpha = new Float32Array(DUST);
    for (let i = 0; i < DUST; i++) {
      dPos.set([rr(W + 3), 0.3 + rand() * 4, rr(H + 2)], i * 3);
      dCol.set([FX.dust.r, FX.dust.g, FX.dust.b], i * 3);
      dSize[i] = 0.06 + rand() * 0.1; dAlpha[i] = 0.35 + rand() * 0.4;
    }
    dustGeo.setAttribute('position', new THREE.BufferAttribute(dPos, 3).setUsage(THREE.DynamicDrawUsage));
    dustGeo.setAttribute('pcolor', new THREE.BufferAttribute(dCol, 3));
    dustGeo.setAttribute('psize', new THREE.BufferAttribute(dSize, 1));
    dustGeo.setAttribute('palpha', new THREE.BufferAttribute(dAlpha, 1));
    const dust = new THREE.Points(dustGeo, pMat);
    dust.frustumCulled = false;
    scene.add(dust);

    shardMesh = new THREE.InstancedMesh(new THREE.OctahedronGeometry(0.12, 0), new THREE.MeshStandardMaterial({ flatShading: true, roughness: 0.35, metalness: 0.3, emissive: '#ffffff', emissiveIntensity: 0.08 }), SHARDS);
    shardMesh.instanceMatrix.setUsage(THREE.DynamicDrawUsage);
    _dummy.position.set(0, 0, 0); _dummy.rotation.set(0, 0, 0); _dummy.scale.setScalar(0); _dummy.updateMatrix();
    for (let i = 0; i < SHARDS; i++) { shardMesh.setMatrixAt(i, _dummy.matrix); shardMesh.setColorAt(i, _c.set(PALETTE.foreground)); }
    shardMesh.castShadow = false;
    shardMesh.frustumCulled = false;
    scene.add(shardMesh);

    ringMesh = new THREE.InstancedMesh(new THREE.RingGeometry(0.86, 1, 48).rotateX(-Math.PI / 2), new THREE.MeshBasicMaterial({ transparent: true, depthWrite: false, side: THREE.DoubleSide, blending: THREE.AdditiveBlending }), RINGS);
    ringMesh.instanceMatrix.setUsage(THREE.DynamicDrawUsage);
    for (let i = 0; i < RINGS; i++) { ringMesh.setMatrixAt(i, _dummy.matrix); ringMesh.setColorAt(i, _c.set(PALETTE.foreground)); }
    ringMesh.frustumCulled = false;
    scene.add(ringMesh);

    const lineMat = new THREE.LineBasicMaterial({ vertexColors: true, transparent: true, depthWrite: false, blending: THREE.AdditiveBlending });
    const mkLines = segs => {
      const gGeo = new THREE.BufferGeometry();
      gGeo.setAttribute('position', new THREE.BufferAttribute(new Float32Array(segs * 6), 3).setUsage(THREE.DynamicDrawUsage));
      gGeo.setAttribute('color', new THREE.BufferAttribute(new Float32Array(segs * 6), 3).setUsage(THREE.DynamicDrawUsage));
      gGeo.setDrawRange(0, 0);
      const l = new THREE.LineSegments(gGeo, lineMat);
      l.frustumCulled = false;
      scene.add(l);
      return l;
    };
    boltLines = mkLines(BOLTS * BOLT_SEGS);
    buildElements();
    buildWarpTracks();
    tetherLines = mkLines(TETHERS);
  }

  function drawElements(dt, t) {
    const playing = g.state === 'playing';
    frameAvg += (dt - frameAvg) * 0.08;
    spawnKeep = frameAvg > 0.015 && pActive > 1200 ? 0.7 : 1;
    // fire plumes: white-hot core, flame tongues licking upward, embers spiralling off the top
    let fires = 0;
    for (let i = 0; i < FIRES; i++) {
      if (plume.life[i] <= 0) continue;
      plume.life[i] -= dt; fires++;
      const f = plume.life[i] / plume.max[i], k = plume.k[i], x = plume.x[i], z = -plume.y[i], n = Math.ceil(4 * k * f);
      for (let q = 0; q < n; q++) {
        if (rand() > spawnKeep) continue;
        const a = rand() * 6.28, r = rand() * 0.55 * k;
        emitP(x + Math.cos(a) * r, 0.15, z + Math.sin(a) * r, -Math.cos(a) * 0.6, 2.5 + rand() * 3 * k, -Math.sin(a) * 0.6, q % 3 === 0 ? FX.core : q % 3 === 1 ? FX.flame : FX.explode, (0.55 + rand() * 0.4) * k, 0.45 + rand() * 0.3, 5, 2.2);
      }
      if (rand() < 0.8 * spawnKeep) emitP(x + rr(0.5 * k), 0.8 + rand(), z + rr(0.5 * k), rr(2), 3 + rand() * 3, rr(2), FX.ember, 0.14, 1 + rand() * 0.6, 1.5, 0.8);
    }
    // frost crystals tumble and glitter while time is frozen
    const frozen = playing && world.slowT > 0;
    frostAmt = damp(frostAmt, frozen ? 1 : 0, frozen ? 6 : 3, dt);
    frostMesh.count = frozen || frostAmt > 0.02 ? FROST : 0;   // on screen for the whole freeze, then fading out
    if (frostMesh.count) {
      for (let i = 0; i < FROST; i++) {
        const j = i * 3, s = frost.size[i] * frostAmt * (0.85 + 0.25 * Math.sin(t * 7 + frost.ph[i]));
        for (let a = 0; a < 3; a++) frost.rot[j + a] += frost.spin[j + a] * dt;
        _dummy.position.set(frost.pos[j] + Math.sin(t * 0.7 + frost.ph[i]) * 0.3, frost.pos[j + 1] + Math.sin(t * 1.3 + frost.ph[i]) * 0.25, frost.pos[j + 2]);
        _dummy.rotation.set(frost.rot[j], frost.rot[j + 1], frost.rot[j + 2]);
        _dummy.scale.setScalar(s); _dummy.updateMatrix();
        frostMesh.setMatrixAt(i, _dummy.matrix);
      }
      frostMesh.instanceMatrix.needsUpdate = true;
      if (frozen && rand() < 0.5) { const i = (rand() * FROST) | 0; emitP(frost.pos[i * 3], frost.pos[i * 3 + 1], frost.pos[i * 3 + 2], rr(0.3), -0.4, rr(0.3), FX.ice, 0.22, 0.5, -1, 1); }
    }
    // tornados: stacked counter-rotating arcs, narrow at the tip and wide at the crown, sucking debris up a spiral
    let tw = 0, ti = 0;
    if (world.well) {                                    // the Gravity Vortex is a standing tornado
      twist.x[0] = world.well.x; twist.y[0] = world.well.y; twist.s[0] = 1; twist.max[0] = 1; twist.life[0] = Math.max(twist.life[0], 0.5); twist.col[0].copy(FX.pw.B);
    }
    for (let i = 0; i < TWISTERS; i++) {
      if (twist.life[i] <= 0) continue;
      if (!(world.well && i === 0)) twist.life[i] -= dt;
      tw++;
      const f = Math.min(1, twist.life[i] / twist.max[i] * 3, (twist.max[i] - twist.life[i]) * 8 + 0.2), s = twist.s[i] * f;
      for (let r = 0; r < TW_RINGS; r++) {
        const h = r / (TW_RINGS - 1), rad = (0.18 + 1.5 * h * h) * s, wob = 0.25 * h * s;
        _dummy.position.set(twist.x[i] + Math.sin(t * 3 + h * 4) * wob, 0.1 + h * 3.2 * s, -twist.y[i] + Math.cos(t * 2.6 + h * 4) * wob);
        _dummy.rotation.set(Math.sin(t * 2 + r) * 0.12, t * (r % 2 ? -7 : 9) + r, 0);
        _dummy.scale.set(rad, 1, rad); _dummy.updateMatrix();
        twistMesh.setMatrixAt(ti, _dummy.matrix);
        twistMesh.setColorAt(ti, _c.copy(twist.col[i]).lerp(r % 3 === 0 ? FX.core : twist.col[i], 0.5).multiplyScalar(0.5 + 0.5 * h));
        ti++;
      }
      if (playing || i === 0) for (let q = 0; q < 2; q++) {
        if (rand() > spawnKeep) continue;
        const h = rand(), a = rand() * 6.28, rad = (0.2 + 1.4 * h * h) * s;
        emitP(twist.x[i] + Math.cos(a) * rad, 0.1 + h * 3.2 * s, -twist.y[i] + Math.sin(a) * rad, -Math.sin(a) * 5 * s, 2.5, Math.cos(a) * 5 * s, q ? twist.col[i] : FX.core, 0.2, 0.4, 2, 1);
      }
    }
    twistMesh.count = ti;
    if (ti) { twistMesh.instanceMatrix.needsUpdate = true; twistMesh.instanceColor.needsUpdate = true; }
    // flash cores: a blinding sphere that swells and dies in a blink
    let fl = 0;
    for (let i = 0; i < FLASHES; i++) {
      if (flash.life[i] <= 0) continue;
      flash.life[i] -= dt;
      if (flash.life[i] <= 0) continue;
      const f = flash.life[i] / flash.max[i];
      _dummy.position.set(flash.x[i], 0.6, -flash.y[i]); _dummy.rotation.set(0, 0, 0);
      _dummy.scale.setScalar(flash.r[i] * (1.15 - f * 0.85)); _dummy.updateMatrix();
      flashMesh.setMatrixAt(fl, _dummy.matrix);
      flashMesh.setColorAt(fl, _c.copy(FX.core).lerp(flash.col[i], 1 - f).lerp(_black, (1 - f) * 0.7));
      fl++;
    }
    flashMesh.count = fl;
    if (fl) { flashMesh.instanceMatrix.needsUpdate = true; flashMesh.instanceColor.needsUpdate = true; }
    // floor flashes: a pool of colour that slaps onto the floor, spreads and falls away
    let lit = 0;
    for (let i = 0; i < DECALS; i++) {
      const m = decals[i];
      if (decalLife[i] > 0) decalLife[i] -= dt;
      m.visible = decalLife[i] > 0;
      if (!m.visible) continue;
      lit++;
      const f = decalLife[i] / DECAL_TIME, w = decalSize[i] * (1.15 - 0.45 * f * f);
      m.scale.set(w, 1, w);
      m.material.opacity = decalPow[i] * f * (0.85 + 0.15 * Math.cos(f * 18));
    }
    Object.assign(vfxStats, { fire: fires, ice: frostMesh.count, tornado: tw, flash: fl, lights: lit });
  }

  function drawEffects(dt) {
    // particles
    for (let i = 0; i < pActive; i++) {
      pLife[i] -= dt;
      if (pLife[i] <= 0) {                       // swap the last live particle into this slot
        const l = --pActive;
        if (i !== l) {
          for (const a of [pPos, pVel, pCol]) { a[i * 3] = a[l * 3]; a[i * 3 + 1] = a[l * 3 + 1]; a[i * 3 + 2] = a[l * 3 + 2]; }
          pLife[i] = pLife[l]; pMax[i] = pMax[l]; pS0[i] = pS0[l]; pGrav[i] = pGrav[l]; pDrag[i] = pDrag[l];
        }
        pLife[l] = 0; i--; continue;
      }
      const k = Math.exp(-pDrag[i] * dt), j = i * 3;
      pVel[j] *= k; pVel[j + 1] = pVel[j + 1] * k + pGrav[i] * dt; pVel[j + 2] *= k;
      pPos[j] += pVel[j] * dt; pPos[j + 1] += pVel[j + 1] * dt; pPos[j + 2] += pVel[j + 2] * dt;
      if (pPos[j + 1] < 0.02) { pPos[j + 1] = 0.02; pVel[j + 1] *= -0.4; }
      const f = Math.max(0, pLife[i] / pMax[i]);
      pAlpha[i] = f;
      pSize[i] = pS0[i] * (0.35 + 0.65 * f);
    }
    if (pCursor >= pActive) pCursor = 0;
    pGeo.setDrawRange(0, pActive);
    if (pActive) for (const name of ['position', 'pcolor', 'psize', 'palpha']) {
      const a = pGeo.attributes[name];
      a.clearUpdateRanges(); a.addUpdateRange(0, pActive * a.itemSize); a.needsUpdate = true;
    }

    // shards: skipped entirely while none fly
    const shardsWere = shardActive;
    shardActive = 0;
    if (shardsWere || _shardsNew) {
      _shardsNew = false;
      for (let i = 0; i < SHARDS; i++) {
        if (shard.life[i] <= 0) continue;
        shard.life[i] -= dt;
        const j = i * 3;
        if (shard.life[i] <= 0) { _dummy.position.set(0, 0, 0); _dummy.rotation.set(0, 0, 0); _dummy.scale.setScalar(0); _dummy.updateMatrix(); shardMesh.setMatrixAt(i, _dummy.matrix); continue; }
        shardActive++;
        shard.vel[j + 1] -= 14 * dt;
        for (let a = 0; a < 3; a++) { shard.pos[j + a] += shard.vel[j + a] * dt; shard.rot[j + a] += shard.spin[j + a] * dt; }
        if (shard.pos[j + 1] < 0.06) { shard.pos[j + 1] = 0.06; shard.vel[j + 1] *= -0.35; shard.vel[j] *= 0.7; shard.vel[j + 2] *= 0.7; }
        const f = Math.min(1, shard.life[i] / shard.max[i] * 2.5);
        _dummy.position.set(shard.pos[j], shard.pos[j + 1], shard.pos[j + 2]);
        _dummy.rotation.set(shard.rot[j], shard.rot[j + 1], shard.rot[j + 2]);
        _dummy.scale.set(shard.size[i] * f * 1.4, shard.size[i] * f * 0.6, shard.size[i] * f);
        _dummy.updateMatrix();
        shardMesh.setMatrixAt(i, _dummy.matrix);
      }
      shardMesh.instanceMatrix.needsUpdate = true;
    }

    // rings: grow and fade (to black when added, toward the floor when blended)
    const ringsWere = ringActive;
    ringActive = 0;
    if (ringsWere || _ringsNew) {
      _ringsNew = false;
      for (let i = 0; i < RINGS; i++) {
        if (ring.life[i] <= 0) continue;
        ring.life[i] -= dt;
        if (ring.life[i] <= 0) { _dummy.position.set(0, 0, 0); _dummy.rotation.set(0, 0, 0); _dummy.scale.setScalar(0); _dummy.updateMatrix(); ringMesh.setMatrixAt(i, _dummy.matrix); continue; }
        ringActive++;
        const f = ring.life[i] / ring.max[i], r = ring.r1[i] + (ring.r0[i] - ring.r1[i]) * f * f;
        _dummy.position.set(ring.x[i], ring.y[i], ring.z[i]);
        _dummy.rotation.set(0, 0, 0);
        _dummy.scale.set(r, 1, r);
        _dummy.updateMatrix();
        ringMesh.setMatrixAt(i, _dummy.matrix);
        ringMesh.setColorAt(i, _c.copy(ring.col[i]).lerp(_black, 1 - f));
      }
      ringMesh.instanceMatrix.needsUpdate = true;
      ringMesh.instanceColor.needsUpdate = true;
    }

    // lightning bolts: re-jagged every frame
    const bp = boltLines.geometry.attributes.position, bc = boltLines.geometry.attributes.color;
    let seg = 0;
    for (let i = 0; i < BOLTS; i++) {
      if (bolt.life[i] <= 0) continue;
      bolt.life[i] -= dt;
      const f = Math.max(0, bolt.life[i] / bolt.max[i]), flick = rand() < 0.2 ? 0.35 : 1;
      _c.copy(bolt.col[i]).lerp(_black, 1 - f * flick);
      let px = bolt.x0[i], py = bolt.y0[i], ph = 0.55;
      for (let s = 1; s <= BOLT_SEGS; s++) {
        const t = s / BOLT_SEGS, jit = s === BOLT_SEGS ? 0 : 0.4;
        const nx = bolt.x0[i] + (bolt.x1[i] - bolt.x0[i]) * t + rr(jit), ny = bolt.y0[i] + (bolt.y1[i] - bolt.y0[i]) * t + rr(jit);
        const nh = s === BOLT_SEGS ? 0.55 : 0.55 + Math.sin(t * Math.PI) * bolt.h[i] + rr(0.25);
        bp.setXYZ(seg * 2, px, ph, -py); bp.setXYZ(seg * 2 + 1, nx, nh, -ny); ph = nh;
        bc.setXYZ(seg * 2, _c.r, _c.g, _c.b); bc.setXYZ(seg * 2 + 1, _c.r, _c.g, _c.b);
        seg++; px = nx; py = ny;
      }
    }
    boltLines.geometry.setDrawRange(0, seg * 2);
    if (seg) bp.needsUpdate = bc.needsUpdate = true;

    // shield tethers from each live generator to the bricks it guards, and from orbiting plates to a shielded boss
    const tp = tetherLines.geometry.attributes.position, tc = tetherLines.geometry.attributes.color;
    let tn = 0;
    _c.copy(FX.shield).multiplyScalar(0.6 + 0.4 * Math.sin(g.gameTime * 6));
    for (const br of world.bricks) {
      if (tn >= TETHERS || !br.alive) continue;
      if (br.type === 'plate' && world.boss && world.boss.alive) {
        tp.setXYZ(tn * 2, br.x, 0.52, -br.y); tp.setXYZ(tn * 2 + 1, world.boss.x, 0.75, -world.boss.y);
        tc.setXYZ(tn * 2, _c.r, _c.g, _c.b); tc.setXYZ(tn * 2 + 1, _c.r, _c.g, _c.b);
        tn++;
        continue;
      }
      if (!br.shield || !br.shield.alive || br.type === 'boss') continue;
      tp.setXYZ(tn * 2, br.shield.x, 0.52, -br.shield.y); tp.setXYZ(tn * 2 + 1, br.x, 0.52, -br.y);
      tc.setXYZ(tn * 2, _c.r, _c.g, _c.b); tc.setXYZ(tn * 2 + 1, _c.r, _c.g, _c.b);
      tn++;
    }
    tetherLines.geometry.setDrawRange(0, tn * 2);
    if (tn) tp.needsUpdate = tc.needsUpdate = true;

    drawElements(dt, env.performance.now() / 1000);
    // ambient dust drifts slowly
    const dp = dustGeo.attributes.position;
    for (let i = 0; i < DUST; i++) {
      let y = dp.getY(i) + dt * 0.15, x = dp.getX(i) + Math.sin(g.gameTime * 0.3 + i) * dt * 0.1;
      if (y > 4.5) y = 0.3;
      dp.setXY(i, x, y);
    }
    dp.needsUpdate = true;
  }

  // camera kinetics, run in draw before the frame's own tremor: damped springs for kick, roll and lens punch
  function drawCamera(dt) {
    camera.position.x -= cam.ax; camera.position.y -= cam.ay; camera.rotation.z -= cam.ar;
    const spring = (p, v, k, c) => -k * p - c * v;
    const steps = Math.max(1, Math.ceil(dt / (1 / 240))), h = dt / steps;
    for (let s = 0; s < steps; s++) {
      cam.vx += spring(cam.kx, cam.vx, 260, 16) * h; cam.kx += cam.vx * h;
      cam.vy += spring(cam.ky, cam.vy, 260, 16) * h; cam.ky += cam.vy * h;
      cam.vroll += spring(cam.roll, cam.vroll, 200, 14) * h; cam.roll += cam.vroll * h;
      cam.vfov += spring(cam.fov, cam.vfov, 180, 15) * h; cam.fov += cam.vfov * h;
    }
    const tremor = g.shake * g.shake;                        // multi-axis tremor on top of the frame's jitter
    cam.ax = clamp(cam.kx, -1.2, 1.2) + Math.sin(g.gameTime * 71) * tremor * 0.25;
    cam.ay = clamp(cam.ky, -1, 1) + Math.sin(g.gameTime * 53 + 1) * tremor * 0.2;
    cam.ar = clamp(cam.roll, -0.06, 0.06) + Math.sin(g.gameTime * 37) * tremor * 0.025;
    camera.position.x += cam.ax; camera.position.y += cam.ay; camera.rotation.z += cam.ar;
    const fov = 42 - clamp(cam.fov, -1, 3.5);
    vfxStats.drawCalls = renderer.info.render.calls; renderer.info.reset();
    if (Math.abs(fov - camera.fov) > 1e-3) { camera.fov = fov; camera.updateProjectionMatrix(); }
    Object.assign(vfxStats, { shake: +g.shake.toFixed(3), kick: +Math.hypot(cam.kx, cam.ky).toFixed(3), fovPunch: +(42 - fov).toFixed(3), roll: +cam.ar.toFixed(4) });
  }

  // extra elemental dressing on world events (gameplay already handled in onWorldEvent)
  function elementalEvent(type, data) {
    if (type === 'brick') {
      const b = data.brick;
      if (world.slowT > 0) { burst(b.x, b.y, 0.45, 12, FX.ice, 6, 0.4, 0.2, 5); shards(b.x, b.y, 4, FX.pw.S, 5); }
      if (b.type === 'boss') { plumeAt(b.x + rr(0.6), b.y + rr(0.4), 0.7, 0.5); flashAt(b.x, b.y, 1.4, FX.orb, 0.8); kick(b.x, b.y, 0.2, 0.8); }
      if (data.destroyed && comboTier(g.combo) >= 8) plumeAt(b.x, b.y, 0.5, 0.45);
    } else if (type === 'explode') {
      const b = data.brick;
      flashAt(b.x, b.y, 1.6, FX.explode, 1); plumeAt(b.x, b.y, 1, 0.8);
      ringAt(b.x, b.y, 0.1, 0.4, 4.6, FX.flame, 0.6);
      kick(b.x, b.y, 0.35, 1.5); g.hitStop = Math.max(g.hitStop, 0.04);
    } else if (type === 'warp') {
      const pc = FX.portalPair[(data.pair ?? 0) % 2];
      spawnWarpTrack(data.ball, data.path, data.pair, data.x0, data.y0, data.x1, data.y1);
      twisterAt(data.x0, data.y0, 0.45, 0.5, pc); floorFlashAt(data.x0, data.y0, pc, 0.6);
    } else if (type === 'warpExit') {
      const pc = FX.portalPair[(data.pair ?? 0) % 2];
      flashAt(data.x, data.y, 0.9, pc, 0.8); floorFlashAt(data.x, data.y, pc, 0.7);
    } else if (type === 'phase2') {
      flashAt(data.boss.x, data.boss.y, 3, FX.orb, 1.3); kick(data.boss.x, data.boss.y, 0.6, 3); twisterAt(data.boss.x, data.boss.y, 1.2, 1.4, FX.orb);
    } else if (type === 'zap') {
      if (rand() < 0.5) boltAt(data.x0, data.y0, data.x1 + rr(1), data.y1 + rr(1), FX.core, 0.1);
    }
  }

  // Named effect triggers. Each entry is the whole look and sound of one power event; a later pass can replace or
  // extend any of them, and hooks.vfx sees every one of them plus every world event.
  const VFX = {
    pickup({ type }) {
      const col = FX.pw[type];
      ringAt(paddle.x, paddle.y, 0.3, 0.3, 3 + paddle.hw, col, 0.5);
      for (let i = 0; i < 30; i++) emitP(paddle.x + rr(paddle.hw), 0.35, -paddle.y + rr(0.2), rr(1), 2 + rand() * 4, rr(1), col, 0.22, 0.6, -4);
    },
    nova({ x, y, k }) {
      ringAt(x, y, 0.35, 0.3, 3.4 * k, FX.pw.N, 0.55); ringAt(x, y, 0.6, 0.2, 2.2 * k, FX.hot, 0.35);
      shards(x, y, 32, FX.pw.N, 9);
      burst(x, y, 0.5, 46, FX.pw.N, 11, 0.7, 0.32, 6); burst(x, y, 0.5, 20, FX.hot, 6, 0.5, 0.36, 3);
      audio.noise(0.4, 0.3, 600); audio.sound(60, 0.45, 'sine', 28, 0.4);
      flashAt(x, y, 2.6 * k, FX.core, 1.4); plumeAt(x, y, 1.5 * k, 1.1); plumeAt(x + 1.2, y + 0.6, 0.8, 0.8); plumeAt(x - 1.2, y - 0.4, 0.8, 0.8);
      ringAt(x, y, 0.08, 0.4, 5.5 * k, FX.flame, 0.75); ringAt(x, y, 0.2, 0.3, 7 * k, FX.scorch, 1);
      kick(x, y, 0.75, 3.5); g.hitStop = Math.max(g.hitStop, 0.06);
    },
    meteor({ balls }) {
      for (const b of balls) { ringAt(b.x, b.y, 0.4, 0.3, 2.8, FX.pw.W, 0.5); burst(b.x, b.y, 0.4, 30, FX.pw.W, 8, 0.5, 0.3, 4); plumeAt(b.x, b.y, 0.9, 0.7); flashAt(b.x, b.y, 1.2, FX.flame, 0.8); }
      audio.sound(110, 0.5, 'sawtooth', 660, 0.12); audio.noise(0.3, 0.2, 1800); kick(balls[0]?.x ?? 0, balls[0]?.y ?? 0, 0.45, 2.2);
    },
    slam({ ball, target }) {
      ringAt(ball.x, ball.y, 0.4, 2.4, 0.3, FX.pw.B, 0.4);
      boltAt(ball.x, ball.y, target.x, target.y, FX.pw.B);
      burst(ball.x, ball.y, 0.4, 22, FX.pw.B, 7, 0.45, 0.26);
      audio.sound(880, 0.25, 'sine', 110, 0.14); twisterAt(ball.x, ball.y, 0.9, 1.3, FX.pw.B); floorFlashAt(ball.x, ball.y, FX.pw.B, 0.8); kick(ball.x, ball.y, 0.3, 1.5);
    },
    sink() {
      const y = -ARENA_HALF_H + 1.2;
      twisterAt(0, y, 1.3, 1.6, FX.pw.V); ringAt(0, y, 0.1, 5, 0.3, FX.pw.V, 0.8); floorFlashAt(0, y, FX.pw.V, 0.8); kick(0, y, 0.25, 1);
    },
    storm({ x, y, hits }) {
      for (const o of hits) {
        lightning(x, y, o.x, o.y, FX.pw.Z, 2 + (rand() < 0.5 ? 1 : 0)); boltAt(x + rr(0.3), y, o.x, o.y, FX.pw.Z, 0.3);
        burst(o.x, o.y, 0.45, 14, FX.pw.Z, 6, 0.35, 0.22); ringAt(o.x, o.y, 0.4, 0.2, 1.3, FX.pw.Z, 0.3);
      }
      burst(x, y, 0.5, 24, FX.pw.Z, 6, 0.4, 0.24, 5); flashAt(x, y, 1.2, FX.pw.Z, 1);
      if (hits[0]) floorFlashAt(hits[0].x, hits[0].y, FX.pw.Z, 1.2);
      audio.noise(0.25, 0.25, 5000); audio.sound(2600, 0.3, 'sawtooth', 200, 0.1); kick(x, y, 0.5, 2.5); g.hitStop = Math.max(g.hitStop, 0.03);
    },
    chrono() {
      ringAt(paddle.x, paddle.y, 0.3, 0.5, 18, FX.pw.S, 0.9); ringAt(0, 0, 0.3, 14, 0.5, FX.pw.S, 0.7);
      ringAt(paddle.x, paddle.y, 0.06, 0.5, 22, FX.ice, 1.2); ringAt(paddle.x, paddle.y, 0.5, 0.3, 16, FX.core, 0.8);
      for (let i = 0; i < 120; i++) { const a = rand() * 6.28, s = 8 + rand() * 10; emitP(paddle.x, 0.3, -paddle.y, Math.cos(a) * s, rand() * 2, Math.sin(a) * s, i % 3 ? FX.ice : FX.pw.S, 0.3, 0.9, -2, 1.2); }
      shards(paddle.x, paddle.y, 40, FX.pw.S, 10); frostStorm(); flashAt(paddle.x, paddle.y, 2, FX.ice, 1); kick(paddle.x, paddle.y, 0.35, 2);
      audio.sound(880, 0.7, 'sine', 110, 0.12);
    },
    shieldUp() {
      for (let i = 0; i < 60; i++) emitP(rr(ARENA_HALF_W), 0.2, -BARRIER_Y, rr(1), 2 + rand() * 4, rr(0.5), FX.pw.A, 0.26, 0.7, -5);
      ringAt(paddle.x, BARRIER_Y, 0.2, 0.5, 12, FX.pw.A, 0.6);
      audio.sound(220, 0.3, 'triangle', 660, 0.14);
    },
    missileHit({ x, y, fin }) {
      burst(x, y, 0.5, 22, FX.pw.H, 7, 0.45, 0.26, 4); ringAt(x, y, 0.45, 0.2, 1.6, FX.pw.H, 0.35);
      plumeAt(x, y, fin ? 0.8 : 0.45, 0.4); if (fin) flashAt(x, y, 1, FX.flame, 0.6);
      audio.noise(0.14, 0.16, 900); audio.sound(140, 0.16, 'sawtooth', 60, 0.1);
    },
    synergy() { audio.chord(659); env.setTimeout(() => audio.chord(988), 140); ringAt(paddle.x, paddle.y, 0.4, 0.4, 9, FX.pw.F, 0.8); burst(paddle.x, paddle.y, 0.5, 50, FX.pw.F, 9, 0.8, 0.3, 7); twisterAt(paddle.x, paddle.y + 1, 1, 1.2, FX.pw.F); flashAt(paddle.x, paddle.y, 1.8, FX.pw.F, 1); kick(paddle.x, paddle.y, 0.5, 3); },
    fever() { audio.chord(784); env.setTimeout(() => audio.chord(1047), 120); fireworks(3); for (let i = 0; i < 4; i++) plumeAt(rr(ARENA_HALF_W * 0.8), rr(ARENA_HALF_H * 0.5), 0.9, 1); kick(0, -ARENA_HALF_H, 0.4, 2.5); },
    finisher({ phase }) { audio.sound(220, phase === 2 ? 0.7 : 0.3, 'sawtooth', phase === 2 ? 1760 : 660, 0.12); },
    coreBreach({ brick }) {
      const bonus = 1000 * multiplier(); g.score += bonus;
      onCallout(`CORE BREACH! +${bonus}`, FX.pw.F, 1);
      ringAt(brick.x, brick.y, 0.4, 0.5, 6, FX.explode, 0.8); ringAt(brick.x, brick.y, 0.7, 0.3, 4.4, FX.hot, 0.6);
      burst(brick.x, brick.y, 0.5, 120, FX.explode, 13, 0.9, 0.32, 7); fireworks(4);
      flashAt(brick.x, brick.y, 3, FX.core, 1.5); plumeAt(brick.x, brick.y, 1.6, 1.2);
      kick(brick.x, brick.y, 0.9, 3.5); g.hitStop = Math.max(g.hitStop, 0.075); audio.noise(0.7, 0.3, 500);
    },
    bossDown({ brick } = {}) {
      g.hitStop = 0.12; audio.noise(0.9, 0.3, 400); audio.chord(196, 'sawtooth'); fireworks(8);
      const x = brick?.x ?? 0, y = brick?.y ?? 4;
      flashAt(x, y, 4, FX.core, 1.6); for (let i = 0; i < 3; i++) plumeAt(x + rr(1.5), y + rr(1), 1.4, 1.4);
      shards(x, y, 60, FX.orb, 11); twisterAt(x, y, 1.6, 2.2, FX.pw.F); ringAt(x, y, 0.1, 0.5, 12, FX.flame, 1.1);
      kick(x, y, 1, 3.5); g.shake = Math.max(g.shake, 0.8);
    },
    stageClear() {
      audio.chord(523); env.setTimeout(() => audio.chord(784), 160); fireworks(7);
      twisterAt(0, 0, 1.5, 2, FX.pw.F); ringAt(0, 0, 0.1, 0.5, 16, FX.pw.F, 1.2); ringAt(0, 0, 0.3, 0.5, 11, FX.core, 0.9);
      floorFlashAt(0, 0, FX.pw.F, 1.2); kick(0, -ARENA_HALF_H, 0.4, 2.5);
    },
  };

  function vfx(name, data = {}) { VFX[name]?.(data); hooks.vfx(name, data); }

  function getVfxStats() {
    vfxStats.lightning = bolt.life.reduce((n, l) => n + (l > 0), 0);
    vfxStats.drawCalls = renderer.info.render.calls;
    vfxStats.particles = pActive;
    return JSON.parse(JSON.stringify(vfxStats));
  }

  function getActiveParticles() {
    return { points: pActive, shards: shardActive, dust: DUST, total: pActive + shardActive + DUST, capacity: PMAX + SHARDS + DUST };
  }

  function resetClean() {
    pCursor = 0;
    pActive = 0;
  }

  return {
    FX,
    VFX,
    vfx,
    pUniforms,
    rr,
    initColors,
    buildPools,
    emitP,
    burst,
    shards,
    ringAt,
    boltAt,
    fireworks,
    plumeAt,
    twisterAt,
    flashAt,
    floorFlashAt,
    frostStorm,
    lightning,
    kick,
    clearWarpTracks,
    spawnWarpTrack,
    drawWarpTracks,
    drawEffects,
    drawCamera,
    elementalEvent,
    getVfxStats,
    getActiveParticles,
    resetClean,
  };
}
