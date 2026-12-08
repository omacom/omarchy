// Archanoid game loop, power-ups, weapons, synergies, drop director, window.__ARCHANOID__ API, and browser bootstrap.

import {
  PALETTE, BEST_IS, formatScore, savedCount, STEP,
  ARENA_HALF_W, ARENA_HALF_H, BALL_RADIUS,
  PADDLE_Y, PADDLE_HALF_W, PADDLE_HALF_H,
  MAX_BOUNCE, MAX_ANGLE, KEY_SPEED, START_LIVES, MAX_BALLS,
  BARRIER_Y, EXPAND, LASER_SPEED,
  BRICK_TYPES, PW_TYPES, PW_WEIGHT, PW_NAME, WEAPON_CD, RIGHT_CD, MID_CD,
  METEOR_TIME, CHRONO_TIME, SINK_TIME, SYNERGY, SYNERGY_HINT, HAZARDS,
  PITY, MAX_CAPSULES, CAPSULE_FALL, DROP_CD,
  SHRINK, SHRINK_TIME, FRENZY_TIME, FRENZY_KICK, FRENZY_SPEED_MAX,
  COMBO_WINDOW, comboTier,
  FINISH_LOCK, FINISH_OVERDRIVE, FINISH_HARD, DRY_LOCK, DRY_OVERDRIVE,
  clamp, damp, launchParam, createSaved, createPrng,
} from './config.js';
import { STAGES } from './stages.js';
import {
  makeWorld, makeBrick, loadBricks, bricksLeft, paddleMaxX,
  makeBall, buildTronPath, splitBall, normalizeBall, launchBall,
  hitBrick, stepWorld, runTunnelStressTest,
} from './physics.js';
import { createAudio } from './audio.js';
import { createInput } from './input.js';
import { createVfx } from './vfx.js';
import { createRendererCore, createRender } from './render.js';

export function createGame(env) {
  const { THREE, document, localStorage, location, history } = env;
  const rand = env.rand ?? Math.random;
  const $ = id => document.getElementById(id);

  for (const [key, value] of Object.entries(PALETTE)) document.documentElement.style.setProperty(`--${key}`, value);

  const saved = createSaved(localStorage);
  const FIXED_SEED = launchParam('seed', location.hash) !== null;
  if (!FIXED_SEED) saved.remove('state');                 // classic arcade mode: never keep legacy run-continue state
  const prng = createPrng(Number(launchParam('seed', location.hash) ?? Date.now()) >>> 0);
  const random = prng.random;

  const core = createRendererCore(env);
  const audio = createAudio({ AudioContext: env.AudioContext, saved, rand });
  const world = makeWorld(random);
  const paddle = world.paddle;

  // Kept for later work: the game calls these.
  const hooks = {
    brickDestroyed(brick, ball) {},
    paddleHit(ball) {},
    ballLost(ball) {},
    stageStart(index) {},
    // every effect trigger passes through here by name: world events (paddle, wall, brick, explode, prism, saw, warp, bumper,
    // barrier, shield, regen, laserHit, orb, graze, strikeHit, phase2, lost) and power events (pickup, nova, meteor, slam,
    // storm, chrono, shieldUp, missileHit, synergy, fever, finisher, phasePeak, coreBreach, bossDown, stageClear), plus world event overload
    vfx(name, data) {},
  };

  // Shared mutable game state bag (monomorphic shape for V8).
  const g = {
    state: 'title',
    score: 0,
    best: savedCount(saved.get('best', null), null),
    shake: 0,
    helpFrom: 'title',
    stageIndex: 0,
    lives: START_LIVES,
    combo: 0,
    dockTimer: 0,
    launchLockT: 0,
    bannerHold: false,
    keyVel: 0,
    frameNo: 0,
    stepSubsteps: 0,
    substepsPerFrame: 0,
    expandTier: 0,
    sinceDrop: 0,
    stageDrops: 0,
    shrinkT: 0,
    frenzyT: 0,
    hitStop: 0,
    bannerT: 0,
    recoil: 0,
    gameTime: 0,
    dropCd: 0,
    // the three button slots: all empty on a fresh run, filled only by what the player catches
    weapon: null,
    weaponTier: 0,
    weaponCd: 0,
    rightPow: null,
    rightCd: 0,
    midPow: null,
    midCd: 0,
    synMask: 0,
    comboT: 0,
    sinceKill: 0,
    stalledT: 0,
    endgameT: 0,
    finisherPhase: 0,
    finisherCd: 0,
    reticleT: 0,
    rightFlash: 0,
    midFlash: 0,
    lmbFlash: 0,
    strikeFlash: 0,
    auto: false,
    stall: false,
    apAim: 0,
  };

  const capsules = Array.from({ length: 4 }, (_, slot) => ({ alive: false, x: 0, y: 0, type: 'E', slot, model: null, spin: 0 }));
  const missiles = Array.from({ length: 12 }, () => ({ alive: false, x: 0, y: 0, vx: 0, vy: 0, life: 0, fin: false }));
  const multiplier = () => comboTier(g.combo) * (g.frenzyT > 0 ? 2 : 1);   // up to ×8 FEVER, ×16 in a Frenzy

  let render = null;
  const input = createInput({
    env,
    canvas: core.canvas,
    camera: core.camera,
    world,
    saved,
    g,
    onPause: () => render.show('paused'),
    onUnlockSound: () => audio.unlock(),
  });
  const vfx = createVfx({
    env,
    scene: core.scene,
    camera: core.camera,
    renderer: core.renderer,
    world,
    audio,
    g,
    rand,
    multiplier,
    onCallout: (text, color, y) => render.callout(text, color, y),
    hooks,
  });
  render = createRender({ env, core, world, vfx, input, capsules, missiles, g, rand, multiplier });
  core.setOnResize(() => render.resized());

  const FX = vfx.FX;
  const rr = vfx.rr;

  // ---- power-ups & drop director ------------------------------------------------
  function spawnCapsule(x, y, type) {
    const c = capsules.find(c => !c.alive);
    if (!c) return;
    if (c.model) render.removeFromScene(c.model);
    Object.assign(c, { alive: true, x, y, type, spin: rand() * 6, model: render.getPickupModel(c.slot, type) });
    render.addToScene(c.model);                          // a model is in the scene only while its capsule falls
    vfx.ringAt(x, y, 0.4, 0.1, 1.2, FX.pw[type], 0.4);
  }

  function pickType(noHazard = false, dropNum = 99) {
    const weight = t => {
      if (t === '+' && g.lives >= 6) return 0;
      if (noHazard && HAZARDS.has(t)) return 0;
      if (!g.weapon && dropNum <= 1) return WEAPON_CD[t] ? PW_WEIGHT[t] : 0;   // early stage drop: ensure player gets a weapon
      if (dropNum === 1) return (RIGHT_CD[t] || MID_CD[t] || t === 'E') ? PW_WEIGHT[t] : 0;   // second drop: superpower or expand
      if (t === 'M' && (world.balls.length >= 2 || dropNum < 3)) return 0;   // multi-ball arrives mid-stage and never stacks past active multi-ball
      let w = PW_WEIGHT[t];
      if (g.weapon && WEAPON_CD[t]) w *= 0.5;
      else if (g.rightPow && RIGHT_CD[t]) w *= 0.5;
      else if (g.midPow && MID_CD[t]) w *= 0.5;
      return w;
    };
    let total = 0;
    for (const t of PW_TYPES) total += weight(t);
    let r = random() * total;
    for (const t of PW_TYPES) if ((r -= weight(t)) < 0) return t;
    return 'E';
  }

  // a brick's drop roll; the first two capsules of each stage build a reliable weapon + superpower arc
  function rollDrop(brick, ignoreCd = false) {
    const chance = BRICK_TYPES[brick.type].drop;
    if (!(chance > 0)) return null;
    g.sinceDrop++;
    if (!ignoreCd && g.dropCd > 0) return null;          // a chain of kills never floods the screen
    if (capsules.filter(c => c.alive).length >= MAX_CAPSULES) return null;
    if (random() >= chance && g.sinceDrop < PITY) return null;
    g.sinceDrop = 0; g.dropCd = DROP_CD;
    const type = pickType(g.stageDrops === 0, g.stageDrops);
    g.stageDrops++;
    return type;
  }

  function bumpCombo(n = 1) {
    const before = comboTier(g.combo);
    g.combo += n; g.comboT = COMBO_WINDOW;
    const after = comboTier(g.combo);
    if (after <= before) return;
    const col = after >= 8 ? FX.pw.F : FX.strike;
    render.attract('combo-meter', col);
    render.callout(after >= 8 ? 'FEVER ×8!' : `COMBO ×${after}!`, col, -2.4);
    if (after >= 8) vfx.vfx('fever');
  }

  // the nearest brick that counts toward the clear (ghosted phase tiles only when asked)
  function nearestBrick(x, y, any = false, skip = null) {
    let best = null, bd = Infinity;
    for (const o of world.bricks) {
      if (!o.alive || o.hits === Infinity || o.brittle || o === skip || (!any && o.ghost)) continue;
      const d = (o.x - x) ** 2 + (o.y - y) ** 2;
      if (d < bd) { bd = d; best = o; }
    }
    return best;
  }

  // a 3×3-brick blast: deals 2 damage to breakable bricks in reach (and 2 to an unshielded boss)
  function blast(x, y, k = 1, ball = null) {
    for (const o of world.bricks) {
      if (!o.alive || o.hits === Infinity || Math.abs(o.x - x) > 1.6 * k + o.hw || Math.abs(o.y - y) > 0.8 * k + o.hh) continue;
      hitBrick(world, o, ball);
      if (o.alive && !(o.shield && o.shield.alive)) hitBrick(world, o, ball);
    }
    vfx.vfx('nova', { x, y, k });
  }

  function applyPowerup(type) {
    if (type === 'P') type = 'W';                          // the old Pierce is now the Meteor Sawblade
    const w = world, col = FX.pw[type];
    let label = `${PW_NAME[type]}!`;
    if (type === 'E') { g.expandTier = Math.min(3, g.expandTier + 1); label = g.expandTier >= 3 ? 'TITAN PADDLE!' : `EXPAND ×${g.expandTier}!`; }
    else if (WEAPON_CD[type]) {
      if (g.weapon === type) g.weaponTier = Math.min(3, g.weaponTier + 1); else { g.weapon = type; g.weaponTier = 1; }
      g.weaponCd = 0; label = '';
      render.attract('act-l', col); render.callout(`LEFT CLICK: ${PW_NAME[type]} ×${g.weaponTier}!`, col);
    }
    else if (RIGHT_CD[type]) { g.rightPow = type; g.rightCd = 0; label = ''; render.attract('act-r', col); render.callout(`RIGHT CLICK: ${PW_NAME[type]}!`, col); }
    else if (MID_CD[type]) { g.midPow = type; g.midCd = 0; label = ''; render.attract('act-m', col); render.callout(`MIDDLE CLICK: ${PW_NAME[type]}!`, col); }
    else if (type === 'M') {
      if (w.balls.every(b => b.docked)) launchDocked();
      const sources = w.balls.filter(b => !b.docked && !b.warp);
      if (!sources.length) {
        // Every flying ball is mid-portal: hold both clones on each warping ball until it exits.
        // Its in-transit point has no usable position or velocity, but its exit does (see advanceWarp).
        for (const b of w.balls) if (b.warp) b.warp.pendingSplits = (b.warp.pendingSplits || 0) + 2;
      }
      for (const b of sources) {
        for (const turn of [0.38, -0.38]) {
          if (w.balls.length >= MAX_BALLS) break;
          w.balls.push(splitBall(b, turn));
        }
        vfx.ringAt(b.x, b.y, 0.4, 0.2, 2, col, 0.4); vfx.burst(b.x, b.y, 0.4, 24, col, 7, 0.4, 0.26);
      }
    }
    else if (type === 'C') w.catchT = Math.min(40, w.catchT + 15);
    else if (type === 'D') {
      // hazard: lose an Expand tier, or narrow the base paddle for a while
      if (g.expandTier > 0) g.expandTier--; else g.shrinkT = Math.min(20, g.shrinkT + SHRINK_TIME);
      g.recoil = 0.3; g.shake = Math.max(g.shake, 0.25);
      audio.sound(220, 0.18, 'square', 110, 0.12); env.setTimeout(() => audio.sound(165, 0.25, 'square', 82, 0.12), 120);
      label = 'SHRINK!';
    }
    else if (type === 'G') {
      // hazard: strips one weapon tier, else one Expand tier, else just jolts the paddle
      if (g.weapon) { if (--g.weaponTier <= 0) g.weapon = null; render.attract('act-l', col); label = 'EMP! WEAPON GLITCHED'; }
      else if (g.expandTier > 0) { g.expandTier--; label = 'EMP! PADDLE GLITCHED'; }
      else label = 'EMP JOLT!';
      g.recoil = 0.45; g.shake = Math.max(g.shake, 0.3);
      audio.noise(0.25, 0.2, 4000); audio.sound(1200, 0.3, 'square', 60, 0.1);
    }
    else if (type === 'V') {
      w.sinkT = Math.min(14, w.sinkT + SINK_TIME);
      audio.sound(160, 0.5, 'sine', 50, 0.2); g.shake = Math.max(g.shake, 0.2); vfx.vfx('sink');
      label = 'GRAVITY SINK!';
    }
    else if (type === 'F') {
      g.frenzyT = Math.min(28, g.frenzyT + FRENZY_TIME);
      for (const b of w.balls) { b.speed = Math.min(b.speed * FRENZY_KICK, FRENZY_SPEED_MAX); if (!b.docked && !b.warp) normalizeBall(b); }
    }
    else if (type === '+') {
      g.lives++;
      vfx.fireworks(3);
      for (let i = 0; i < 90; i++) vfx.emitP(paddle.x + rr(0.4), 0.4, -paddle.y, rr(2.5), 7 + rand() * 5, rr(1.5), FX.rainbow[i % FX.rainbow.length], 0.28, 1.4, -9, 0.5);
    }
    vfx.vfx('pickup', { type });
    const pillEl = render.getPillEl(type);
    if (pillEl) render.attract(pillEl, col);
    if (!HAZARDS.has(type) || type === 'F') audio.chord(523 * (1 + PW_TYPES.indexOf(type) * 0.04));
    if (label) render.popup(paddle.x, paddle.y + 1, label, col, HAZARDS.has(type));
  }

  // Right click / X: the caught ball superpower, instant whenever a ball is flying, then a short recharge.
  function fireRight() {
    if (!g.rightPow || g.rightCd > 0) return false;
    const flying = world.balls.filter(b => !b.docked);
    if (!flying.length) return false;
    // A ball in portal transit is mid-Tron-track: its velocity is replaced by fairWarpVelocity() at the exit,
    // so an aimed shot on it would be silently discarded. The Meteor Sawblade is the exception: it is a global
    // 5.5s buff (>> 0.20s WARP_DUR), so a warping ball surfaces in time to use all of it.
    const targets = g.rightPow === 'W' ? flying : flying.filter(b => !b.warp);
    if (!targets.length) return false;                     // every flying ball is warping: nothing to act on
    if (g.rightPow === 'B' && !targets.some(b => nearestBrick(b.x, b.y))) return false;   // no brick left to slam
    const col = FX.pw[g.rightPow];
    g.rightCd = RIGHT_CD[g.rightPow]; g.rightFlash = 0.5; g.recoil = 0.3; render.attract('act-r', col);
    if (g.rightPow === 'N') {
      const cluster = targets.length >= 2;                 // CLUSTER NOVA: wider blasts and a bonus per free ball
      for (const b of targets) blast(b.x, b.y, cluster ? 1.45 : 1, b);
      if (cluster) { const bonus = 200 * targets.length * multiplier(); g.score += bonus; render.callout(`CLUSTER NOVA! +${bonus}`, FX.pw.F); }
      else render.callout('NOVA DETONATE!', col);
    } else if (g.rightPow === 'W') {
      world.pierceT = METEOR_TIME;
      vfx.vfx('meteor', { balls: flying }); render.callout('METEOR SAWBLADE!', col);
    } else {
      for (const b of targets) {
        const t = nearestBrick(b.x, b.y);
        if (!t) continue;
        const dx = t.x - b.x, dy = t.y - b.y, l = Math.hypot(dx, dy) || 1;
        b.vx = dx / l * b.speed; b.vy = dy / l * b.speed; normalizeBall(b);
        b.charged = 2; b.slamT = 1.5;
        vfx.vfx('slam', { ball: b, target: t });
      }
      render.callout('GRAVITY SLAM!', col);
    }
    return true;
  }

  // Middle click / C: the caught arena superpower.
  function fireMid() {
    if (!g.midPow || g.midCd > 0) return false;
    const col = FX.pw[g.midPow];
    if (g.midPow === 'Z') {
      const d = o => Math.hypot(o.x - paddle.x, o.y - paddle.y);
      const hits = world.bricks.filter(o => o.alive && o.hits !== Infinity && !o.brittle && !o.ghost).sort((a, b) => d(a) - d(b)).slice(0, 6);
      if (!hits.length) return false;                      // no live target: a storm would be a guaranteed no-op
      g.midCd = MID_CD[g.midPow]; g.midFlash = 0.5; render.attract('act-m', col);
      vfx.vfx('storm', { x: paddle.x, y: paddle.y + 0.5, hits });
      for (const o of hits) hitBrick(world, o, null);
      render.callout('LIGHTNING STORM!', col);
    } else if (g.midPow === 'S') {
      g.midCd = MID_CD[g.midPow]; g.midFlash = 0.5; render.attract('act-m', col);
      world.slowT = CHRONO_TIME; world.slowN = 1;
      vfx.vfx('chrono'); render.callout('CHRONO FREEZE!', col);
    } else {
      if (world.barrier >= 3) return false;                // already at the 3-charge cap: nothing would be gained
      g.midCd = MID_CD[g.midPow]; g.midFlash = 0.5; render.attract('act-m', col);
      world.barrier = Math.min(3, world.barrier + 1);
      vfx.vfx('shieldUp'); render.callout('SHIELD BARRIER!', col);
    }
    return true;
  }

  // Left click / Z: the caught weapon.
  function fireLasers() {
    const tier = g.weapon === 'L' ? g.weaponTier : 1;
    const xs = tier >= 2 ? [-0.78, 0, 0.78] : [-0.78, 0.78];
    let shot = 0;
    for (const k of xs) {
      const l = world.lasers.find(l => !l.alive);
      if (!l) break;
      Object.assign(l, { alive: true, x: paddle.x + k * paddle.hw, y: paddle.y + 0.3, vx: 0, vy: LASER_SPEED, dmg: 1, kind: 'L' });
      vfx.burst(l.x, l.y, 0.45, 5, FX.laser, 2.5, 0.18, 0.22, 2, 0);
      shot++;
    }
    if (shot) audio.sound(tier >= 3 ? 1400 : 1100, 0.06, 'sawtooth', 380, 0.05);
    return shot;
  }

  function spawnMissile(x, y, lean, fin) {
    let m = missiles.find(m => !m.alive);
    if (!m && fin) m = missiles.find(m => !m.fin);          // finisher missiles always get a slot
    if (!m) return false;
    const sx = clamp(x, -ARENA_HALF_W + 0.5, ARENA_HALF_W - 0.5);
    Object.assign(m, { alive: true, x: sx, y, vx: Math.sin(lean) * 13, vy: Math.cos(lean) * 13, life: 5, fin });
    vfx.burst(sx, y, 0.45, 8, FX.pw.H, 3, 0.25, 0.22, 2, 0);
    return true;
  }

  // Returns true only when at least one projectile actually left the ship: pre-allocated pools can be full.
  function fireWeapon() {
    if (g.weapon === 'L') return fireLasers() > 0;
    if (g.weapon === 'H') {
      let shot = 0;
      for (let i = 0; i < g.weaponTier; i++) { const k = i - (g.weaponTier - 1) / 2; if (!spawnMissile(paddle.x + k * 0.7, paddle.y + 0.4, k * 0.5, false)) break; shot++; }
      if (!shot) return false;
      audio.sound(180, 0.25, 'sawtooth', 520, 0.08); audio.noise(0.12, 0.08, 1200); g.recoil = 0.15;
    } else {
      const n = 4 + g.weaponTier;                            // 5, 6, 7 shards (tier 1 keeps exact 5-way fan)
      let shot = 0;
      for (let i = 0; i < n; i++) {
        const l = world.lasers.find(l => !l.alive);
        if (!l) break;
        const a = (i / (n - 1) - 0.5) * 1.1;
        Object.assign(l, { alive: true, x: paddle.x, y: paddle.y + 0.35, vx: Math.sin(a) * 22, vy: Math.cos(a) * 22, dmg: 1, kind: 'K' });
        shot++;
      }
      if (!shot) return false;                             // pool full: no shards, so no recoil, no cooldown
      vfx.burst(paddle.x, paddle.y + 0.3, 0.45, 12, FX.pw.K, 5, 0.25, 0.24, 2, 0);
      audio.sound(700, 0.07, 'square', 160, 0.07); audio.noise(0.06, 0.1, 3000); g.recoil = 0.2;
    }
    return true;
  }

  // One trigger pull: fire, and only then start the recharge. A pooled shot that could not spawn costs nothing.
  function tryFireWeapon() {
    if (!g.weapon || g.weaponCd > 0) return false;
    if (!fireWeapon()) return false;
    g.weaponCd = WEAPON_CD[g.weapon][g.weaponTier];
    g.lmbFlash = 0.12;
    return true;
  }

  function missileHit(m, t) {
    m.alive = false;
    if (m.fin) { t.shield = null; if (t.type !== 'boss') t.hits = 1; }        // a finisher always lands
    hitBrick(world, t, null);
    vfx.vfx('missileHit', { x: t.x, y: t.y, fin: m.fin });
    if (!m.fin && (g.synMask & 2)) blast(t.x, t.y, 0.75);                     // INFERNO BARRAGE
  }

  function stepMissiles(dt) {
    for (const m of missiles) {
      if (!m.alive) continue;
      m.life -= dt;
      const t = nearestBrick(m.x, m.y, m.fin);
      if (t) {
        const dx = t.x - m.x, dy = t.y - m.y, l = Math.hypot(dx, dy) || 1, acc = (60 + 240 / Math.max(l, 0.5)) * dt;
        m.vx += dx / l * acc; m.vy += dy / l * acc;
        const k = (m.fin ? 15 : 13) / (Math.hypot(m.vx, m.vy) || 1);
        m.vx *= k; m.vy *= k;
        if ((Math.abs(dx) < t.hw + 0.2 && Math.abs(dy) < t.hh + 0.2) || (m.fin && m.life <= 0)) { missileHit(m, t); continue; }
      }
      m.x += m.vx * dt; m.y += m.vy * dt;
      if (m.fin) {
        // Finisher overdrive missiles bounce off arena walls so corner bricks never evade them
        if (Math.abs(m.x) > ARENA_HALF_W - 0.2) { m.x = Math.sign(m.x) * (ARENA_HALF_W - 0.2); m.vx = -m.vx * 0.5; }
        if (Math.abs(m.y) > ARENA_HALF_H - 0.2) { m.y = Math.sign(m.y) * (ARENA_HALF_H - 0.2); m.vy = -m.vy * 0.5; }
      } else if (m.life <= 0 || Math.abs(m.x) > ARENA_HALF_W || Math.abs(m.y) > ARENA_HALF_H) { m.alive = false; vfx.vfx('missileHit', { x: m.x, y: m.y, fin: m.fin }); }
    }
  }

  // HOMING SHARDS: scatter pellets bend toward the nearest brick
  function steerShards(dt) {
    if (!(g.synMask & 8)) return;
    for (const l of world.lasers) {
      if (!l.alive || l.kind !== 'K') continue;
      const t = nearestBrick(l.x, l.y);
      if (!t) continue;
      const dx = t.x - l.x, dy = t.y - l.y, d = Math.hypot(dx, dy) || 1;
      if (d > 5) continue;
      l.vx += dx / d * 70 * dt; l.vy += dy / d * 70 * dt;
      const k = 22 / (Math.hypot(l.vx, l.vy) || 1);
      l.vx *= k; l.vy *= k;
    }
  }

  // Cross-power synergies, as bits in SYNERGY order.
  function calcSyn() {
    // A ball in a 0.20s portal transit is still flying: it must count here, or the bit toggles off and
    // back on across one warp and re-announces CLUSTER NOVA on every exit. Aimed shots stay warp-free.
    return (g.weapon === 'L' && g.midPow === 'Z' ? 1 : 0) | (g.weapon === 'H' && (g.rightPow === 'N' || g.rightPow === 'W') ? 2 : 0) | (g.rightPow === 'N' && world.balls.filter(b => !b.docked).length >= 2 ? 4 : 0)
      | (g.weapon === 'K' && g.rightPow === 'B' ? 8 : 0) | (g.expandTier >= 2 && g.midPow === 'A' ? 16 : 0);
  }
  function checkSyn() {
    const m = calcSyn(), fresh = m & ~g.synMask;
    g.synMask = m;
    if (!fresh) return;
    SYNERGY.forEach((name, i) => {
      if (!(fresh & (1 << i))) return;
      render.showSynergyBanner(name, SYNERGY_HINT[i]);
      g.bannerT = 1.9; g.bannerHold = false;
      render.callout(`SYNERGY: ${name}!`, FX.pw.F, -6.2);
      const pillEl = render.getPillEl('y' + i);
      if (pillEl) render.attract(pillEl, FX.pw.F);
      vfx.vfx('synergy', { name });
    });
  }

  // Endgame rubber-banding: with 3 or fewer bricks left and no boss, a stall locks on, then finishes the level.
  function finisher(dt) {
    const left = bricksLeft(world), flying = world.balls.some(b => !b.docked), few = left <= 3;
    world.solidLock = few;                                 // phase tiles stay solid for the cleanup
    if (flying) g.sinceKill += dt;
    const end = left > 0 && !(world.boss && world.boss.alive) && (few || g.sinceKill >= DRY_LOCK);
    if (!end) { g.stalledT = g.endgameT = 0; g.finisherPhase = 0; return; }
    if (flying) { g.stalledT += dt; g.endgameT += dt; }
    const phase = Math.max(g.finisherPhase, g.sinceKill >= DRY_OVERDRIVE || (few && (g.stalledT >= FINISH_OVERDRIVE || g.endgameT >= FINISH_HARD)) ? 2 : g.sinceKill >= DRY_LOCK || g.stalledT >= FINISH_LOCK ? 1 : 0);
    if (phase > g.finisherPhase) {
      if (g.finisherPhase < 1) for (const o of world.bricks) if (o.alive && o.type === 'gold') { o.hits = o.maxHits = 1; o.brittle = true; o.flash = 1; }   // gold cracks: one hit breaks it
      render.callout(phase === 2 ? 'FINISHER OVERDRIVE!' : 'LOCK-ON!', FX.pw.F, -2.4);
      vfx.vfx('finisher', { phase });
      g.finisherPhase = phase; g.finisherCd = 0;
    }
    if (g.stall && g.finisherPhase < 2) for (const o of world.bricks) if (o.alive && o.hits !== Infinity && !o.brittle) o.ghost = true;   // test helper: the ball cannot finish it
    if (g.finisherPhase >= 1 && (g.reticleT -= dt) <= 0) {
      g.reticleT = 0.45;
      for (const o of world.bricks) if (o.alive && o.hits !== Infinity && !o.brittle) vfx.ringAt(o.x, o.y, 0.6, 1.5, 0.5, FX.lost, 0.42);
    }
    if (g.finisherPhase === 2 && (g.finisherCd -= dt) <= 0) {
      g.finisherCd = 2.5;
      spawnMissile(paddle.x - 0.5, paddle.y + 0.4, -0.5, true); spawnMissile(paddle.x + 0.5, paddle.y + 0.4, 0.5, true);
      audio.sound(260, 0.3, 'sawtooth', 780, 0.1);
    }
  }

  // finisher magnetism: paddle and wall bounces lean toward the nearest brick left
  function magnet(b) {
    if (g.finisherPhase < 1 || b.docked || b.warp) return;   // never bend a ball whose exit direction is already stored
    const t = nearestBrick(b.x, b.y, true);
    if (!t) return;
    const dx = t.x - b.x, dy = t.y - b.y, l = Math.hypot(dx, dy) || 1, k = 0.3;
    b.vx = b.vx * (1 - k) + dx / l * b.speed * k; b.vy = b.vy * (1 - k) + dy / l * b.speed * k;
    normalizeBall(b);
  }

  // ---- world events: sound, effects, drops ----------------------------------------
  function onWorldEvent(type, data) {
    hooks.vfx(type, data);
    vfx.elementalEvent(type, data);
    if (type === 'paddle') {
      g.apAim = rr(0.85); magnet(data.ball);
      audio.sound(196 + Math.abs(data.offset) * 120, 0.09, 'triangle', 294, 0.2);
      audio.noise(0.03, 0.06, 1500);
      const b = data.ball;
      for (let i = 0; i < 14; i++) vfx.emitP(b.x + rr(0.2), 0.3, -b.y + 0.1, rr(2.5) + paddle.vel * 0.05, 2 + rand() * 4, -rand() * 3, FX.paddle, 0.2, 0.4, -8);
      vfx.ringAt(b.x, b.y, 0.3, 0.2, 1.2, FX.paddle, 0.3);
      hooks.paddleHit(b);
    } else if (type === 'wall') {
      audio.sound(1500, 0.025, 'sine', 1300, 0.05);
      const b = data.ball;
      magnet(b);
      vfx.ringAt(b.x + data.side * BALL_RADIUS, b.y + (data.side ? 0 : BALL_RADIUS), 0.3, 0.1, 0.9, FX.wall, 0.3);
      vfx.burst(b.x, b.y, 0.3, 6, FX.wall, 3, 0.3, 0.16, 1.5);
    } else if (type === 'brick') {
      const { brick, destroyed } = data;
      const col = render.brickColor(brick);
      if (brick.hits !== Infinity && !brick.brittle) { bumpCombo(); g.stalledT = 0; }
      if (destroyed) {
        if (!brick.brittle) g.sinceKill = 0;
        if (brick.type === 'phase' && brick.peak) {         // broken at its charged peak
          const bonus = 150 * multiplier(); g.score += bonus; bumpCombo(2);
          render.popup(brick.x, brick.y + 0.7, `PEAK! +${bonus}`, FX.pw.F, true);
          vfx.burst(brick.x, brick.y, 0.5, 30, FX.pw.F, 9, 0.5, 0.26, 5); vfx.ringAt(brick.x, brick.y, 0.4, 0.2, 2.2, FX.pw.F, 0.4);
          vfx.vfx('phasePeak', { brick });
        }
        g.score += BRICK_TYPES[brick.type].points * multiplier();
        audio.note(Math.min(g.combo, 19), 0.08, 'square', 0.07);
        vfx.shards(brick.x, brick.y, brick.type === 'boss' ? 60 : 18 + Math.floor(rand() * 6), col, brick.type === 'boss' ? 9 : 5);
        vfx.burst(brick.x, brick.y, 0.4, brick.type === 'boss' ? 160 : 14, col, brick.type === 'boss' ? 12 : 6, 0.6, 0.24);
        vfx.ringAt(brick.x, brick.y, 0.3, 0.3, brick.type === 'boss' ? 9 : 1.6, col, 0.45);
        if (brick.type === 'boss') vfx.vfx('bossDown', { brick });
        // drops: the brick's own chance, and a pity drop after PITY dry kills
        const drop = rollDrop(brick);
        if (drop) spawnCapsule(brick.x, brick.y, drop);
        const pts = BRICK_TYPES[brick.type].points * multiplier();
        render.popup(brick.x, brick.y, `+${pts}`, col, brick.type === 'boss');
        hooks.brickDestroyed(brick, data.ball);
      } else if (brick.hits === Infinity) {
        audio.sound(1760, 0.08, 'sine', 1660, 0.07);
        vfx.burst(brick.x, brick.y, 0.4, 8, FX.gold, 4, 0.35, 0.18);
      } else {
        // metallic clang for armor, a deep knock for the boss
        if (brick.type === 'boss') {
          audio.noise(0.12, 0.18, 900); audio.sound(110, 0.2, 'sawtooth', 70, 0.12); g.shake = Math.max(g.shake, 0.18);
          if ((brick.maxHits - brick.hits) % 10 === 0 && g.dropCd <= 0 && capsules.filter(c => c.alive).length < MAX_CAPSULES) {
            g.dropCd = DROP_CD;
            const d = pickType(true, !g.weapon ? 0 : g.stageDrops);
            g.stageDrops++;
            spawnCapsule(brick.x, brick.y - brick.hh, d);
          }
        }
        else { audio.noise(0.06, 0.12, 3500); audio.sound(880, 0.05, 'square', 660, 0.05); audio.sound(2637, 0.12, 'sine', 2490, 0.03); }
        vfx.burst(brick.x, brick.y, 0.4, 10, col, 4, 0.35, 0.18);
        vfx.ringAt(brick.x, brick.y, 0.3, 0.2, 1, col, 0.3);
      }
    } else if (type === 'shield') {
      const gen = data.brick.shield;
      audio.sound(660, 0.1, 'sine', 990, 0.07);
      vfx.ringAt(data.brick.x, data.brick.y, 0.35, 0.4, 1.4, FX.shield, 0.35);
      vfx.burst(data.brick.x, data.brick.y, 0.45, 10, FX.shield, 4, 0.3, 0.2);
      vfx.boltAt(gen.x, gen.y, data.brick.x, data.brick.y);
    } else if (type === 'explode') {
      audio.noise(0.35, 0.25, 700);
      audio.sound(90, 0.35, 'sawtooth', 40, 0.12);
      g.shake = Math.max(g.shake, 0.35);
      g.hitStop = Math.max(g.hitStop, 0.035);
      const b = data.brick;
      vfx.ringAt(b.x, b.y, 0.3, 0.3, 3.4, FX.explode, 0.5);
      vfx.ringAt(b.x, b.y, 0.5, 0.2, 2.2, FX.hot, 0.35);
      vfx.burst(b.x, b.y, 0.4, 60, FX.explode, 10, 0.7, 0.3, 5);
      vfx.burst(b.x, b.y, 0.4, 24, FX.hot, 5, 0.5, 0.35, 2);
      vfx.shards(b.x, b.y, 12, FX.explode, 8);
      if (b.blast) vfx.vfx('coreBreach', { brick: b });
    } else if (type === 'overload') {
      const gen = data.brick;
      for (const o of world.bricks) if (o.shield === gen) vfx.boltAt(gen.x, gen.y, o.x, o.y, FX.shield);
      vfx.ringAt(gen.x, gen.y, 0.4, 0.3, 3.4, FX.shield, 0.5); vfx.burst(gen.x, gen.y, 0.5, 40, FX.shield, 9, 0.6, 0.28, 5);
      render.popup(gen.x, gen.y + 0.8, 'OVERLOAD!', FX.shield, true); audio.noise(0.25, 0.2, 3000); audio.sound(990, 0.3, 'sawtooth', 110, 0.1);
    } else if (type === 'prism') {
      const b = data.brick, c = render.brickColor(b);
      for (const [dx, dy] of [[-3.2, 0], [3.2, 0], [0, 1.5]]) vfx.boltAt(b.x, b.y, b.x + dx, b.y + dy, c);
      vfx.ringAt(b.x, b.y, 0.4, 0.2, 2.4, c, 0.4); vfx.burst(b.x, b.y, 0.45, 26, c, 9, 0.45, 0.24);
      audio.sound(1320, 0.18, 'triangle', 2640, 0.08);
    } else if (type === 'phase2') {
      render.callout('PHASE 2! SHIELDS RESTORED!', FX.orb, -1); g.shake = Math.max(g.shake, 0.5);
      vfx.ringAt(data.boss.x, data.boss.y, 0.6, 0.5, 8, FX.orb, 0.7); audio.sound(110, 0.6, 'sawtooth', 440, 0.14);
      spawnCapsule(data.boss.x, data.boss.y - data.boss.hh, pickType(true, g.stageDrops));   // Phase 2 shakes loose a bonus supply pickup
    } else if (type === 'coreExposed') {
      render.callout('CORE EXPOSED!', FX.shield, -1); g.shake = Math.max(g.shake, 0.35);
      vfx.ringAt(data.boss.x, data.boss.y, 0.5, 0.4, 6, FX.shield, 0.6); audio.sound(880, 0.35, 'sawtooth', 220, 0.12);
    } else if (type === 'saw') {
      vfx.ringAt(data.x, data.y, 0.35, 0.3, data.r + 0.6, FX.pierce, 0.35);
      vfx.burst(data.x, data.y, 0.4, 12, FX.pierce, 5, 0.35, 0.22);
    } else if (type === 'zap') {
      vfx.boltAt(data.x0, data.y0, data.x1, data.y1);
      audio.sound(2400, 0.05, 'sawtooth', 600, 0.04);
      vfx.burst(data.x1, data.y1, 0.4, 6, FX.zap, 4, 0.25, 0.18);
    } else if (type === 'bumper') {
      bumpCombo();
      g.score += 25 * multiplier();
      audio.sound(330 + Math.min(g.combo, 12) * 40, 0.12, 'triangle', 880, 0.12);
      const bp = data.bumper;
      vfx.ringAt(bp.x, bp.y, 0.35, bp.r, bp.r + 1.6, FX.bumper, 0.35);
      vfx.burst(data.ball.x, data.ball.y, 0.35, 20, FX.bumper, 6, 0.4, 0.22);
    } else if (type === 'warp') {
      audio.sound(220, 0.18, 'sine', 1200, 0.08);
      const pc = FX.portalPair[(data.pair ?? 0) % 2];
      bumpCombo(); g.score += 50 * multiplier();             // threading a portal keeps the streak alive
      vfx.ringAt(data.x0, data.y0, 0.35, 0.2, 2.2, pc, 0.45); vfx.burst(data.x0, data.y0, 0.35, 18, pc, 5, 0.45, 0.22);
    } else if (type === 'warpExit') {
      audio.sound(660, 0.2, 'sine', 1320, 0.12);
      const pc = FX.portalPair[(data.pair ?? 0) % 2];
      vfx.ringAt(data.x, data.y, 0.35, 0.2, 2.4, pc, 0.5); vfx.burst(data.x, data.y, 0.35, 22, pc, 6, 0.5, 0.22); vfx.ringAt(data.x, data.y, 0.5, 0.15, 1.4, FX.core ?? pc, 0.3);
    } else if (type === 'catch') {
      audio.sound(520, 0.06, 'sine', 780, 0.08);
      vfx.ringAt(data.ball.x, data.ball.y, 0.3, 0.1, 0.9, FX.pw.C, 0.3);
    } else if (type === 'barrier') {
      audio.sound(180, 0.3, 'square', 720, 0.12);
      audio.noise(0.15, 0.12, 2500);
      g.shake = Math.max(g.shake, 0.2);
      const b = data.ball;
      for (let i = 0; i < 44; i++) vfx.emitP(b.x + rr(0.6), 0.25, -BARRIER_Y, rr(5), 1 + rand() * 6, -rand() * 4, FX.pw.A, 0.26, 0.6, -8);
      vfx.ringAt(b.x, BARRIER_Y, 0.2, 0.3, 3, FX.pw.A, 0.45);
      if (g.synMask & 16) { b.charged = (b.charged || 0) + 1; b.slamT = 3; bumpCombo(2); render.callout('FORTRESS SURGE!', FX.pw.F, -6.2); }
    } else if (type === 'regen') {
      audio.sound(440, 0.15, 'sine', 660, 0.05);
      vfx.ringAt(data.brick.x, data.brick.y, 0.35, 1.4, 0.2, FX.regen, 0.4);
    } else if (type === 'laserHit') {
      vfx.burst(data.x, data.y, 0.45, 8, data.kind === 'K' ? FX.pw.K : FX.laser, 4, 0.25, 0.18);
      if (data.brick && data.kind === 'L' && (g.synMask & 1)) {   // ARC CANNON: the hit arcs to 1–2 neighbours
        let from = data.brick;
        for (let n = 0; n < 2; n++) {
          const o = nearestBrick(from.x, from.y, false, from);
          if (!o || o === data.brick || Math.hypot(o.x - from.x, o.y - from.y) > 2.8) break;
          vfx.boltAt(from.x, from.y, o.x, o.y, FX.pw.Z); vfx.burst(o.x, o.y, 0.4, 8, FX.pw.Z, 4, 0.25, 0.18);
          hitBrick(world, o, null);
          from = o;
        }
        audio.sound(2400, 0.05, 'sawtooth', 600, 0.04);
      }
    } else if (type === 'orb') {
      audio.sound(140, 0.4, 'sawtooth', 260, 0.08);
    } else if (type === 'orbPop') {
      vfx.burst(data.x, data.y, 0.6, 18, FX.orb, 5, 0.4, 0.24);
      vfx.ringAt(data.x, data.y, 0.6, 0.2, 1.2, FX.orb, 0.3);
      g.score += 100;
    } else if (type === 'graze') {
      // never instant death: strip one barrier charge, else one expand tier, else a small score knock
      if (world.barrier > 0) world.barrier--;
      else if (g.expandTier > 0) g.expandTier--;
      else g.score = Math.max(0, g.score - 250);
      g.recoil = 0.3;
      g.shake = Math.max(g.shake, 0.3);
      audio.noise(0.2, 0.2, 1200);
      audio.sound(300, 0.2, 'square', 90, 0.1);
      vfx.burst(data.x, data.y, 0.4, 36, FX.orb, 7, 0.45, 0.24, 4);
    } else if (type === 'strikeHit') {
      g.score += 150 * multiplier();
      render.popup(data.brick.x, data.brick.y + 0.6, `+${150 * multiplier()}`, FX.strike, true);
      vfx.ringAt(data.brick.x, data.brick.y, 0.4, 0.3, 2.4, FX.strike, 0.4);
      vfx.burst(data.brick.x, data.brick.y, 0.4, 26, FX.strike, 8, 0.5, 0.26, 4);
      audio.noise(0.12, 0.16, 1800);
    } else if (type === 'lost') {
      vfx.burst(data.ball.x, -ARENA_HALF_H, 0.3, 20, FX.lost, 4, 0.5, 0.22, 4);
      hooks.ballLost(data.ball);
    }
  }
  world.emit = onWorldEvent;
  world.onWarpSplit = b => {
    vfx.ringAt(b.x, b.y, 0.4, 0.2, 2, FX.pw.M, 0.4);
    vfx.burst(b.x, b.y, 0.4, 24, FX.pw.M, 7, 0.4, 0.26);
  };

  // ---- stages, rounds, update -------------------------------------------------------
  function serveBall() {
    vfx.clearWarpTracks();
    input._clearInputEdges();
    world.balls = [makeBall(world)];
    g.dockTimer = 0;
    g.combo = 0;
  }

  function launchDocked() {
    g.bannerHold = false;
    for (const b of world.balls) if (b.docked) launchBall(world, b);
  }

  function loadStage(index) {
    g.stageIndex = index; g.dropCd = 0;
    vfx.clearWarpTracks();
    for (const b of world.balls) b.warp = null;
    loadBricks(world, STAGES[index]);
    for (const c of capsules) c.alive = false;
    for (const m of missiles) m.alive = false;
    g.stageDrops = 0; g.stalledT = g.endgameT = g.sinceKill = 0; g.finisherPhase = 0; world.sinkT = 0;
    render.syncStageScene(index);
    input.holdPaddle();
    serveBall();
    g.launchLockT = 0;
    g.bannerT = 1.1; g.bannerHold = true;
    hooks.stageStart(index);
  }

  function clearStagePowers() {
    g.expandTier = 0; g.weapon = null; g.weaponTier = 0; g.rightPow = null; g.midPow = null;
    g.weaponCd = g.rightCd = g.midCd = 0;
    Object.assign(world, { barrier: 0, pierceT: 0, pierceN: 0, catchT: 0, zapT: 0, zapN: 0, slowT: 0, slowN: 0, sinkT: 0, timeScale: 1 });
    g.sinceDrop = 0; g.shrinkT = 0; g.frenzyT = 0; g.synMask = 0;
    paddle.hw = PADDLE_HALF_W;
    paddle.x = paddle.prevX = clamp(paddle.x, -paddleMaxX(world), paddleMaxX(world));
  }

  function reset() {
    g.score = 0;
    g.lives = START_LIVES;
    g.comboT = 0; g.keyVel = 0; g.hitStop = 0;
    clearStagePowers();
    input.setPaddleX(0, null);
    input.holdPaddle();
    paddle.prevX = paddle.x;
    paddle.vel = 0;
    input.clearHistory();
    loadStage(0);
  }

  function endRound(won, { title, detail } = {}) {
    if (g.state !== 'playing') return;
    // A first round that scored nothing sets no best worth cheering.
    const isBest = BEST_IS === 'lower' ? won && (g.best === null || g.score < g.best) : g.score > (g.best ?? 0);
    if (isBest) { g.best = g.score; saved.set('best', g.best); }
    render.showEndRound(won, { title, detail }, isBest);
  }

  function stageClear() {
    g.score += g.lives * 500;
    vfx.vfx('stageClear', { stage: g.stageIndex });
    if (g.stageIndex + 1 < STAGES.length) { clearStagePowers(); loadStage(g.stageIndex + 1); g.launchLockT = 0.25; }
    else endRound(true, { title: 'MONOLITH SHATTERED', detail: `Score ${formatScore(g.score)} with ${g.lives} ${g.lives === 1 ? 'ball' : 'balls'} to spare` });
  }

  function startRound() {
    reset();
    input.clearStepEdges();               // the key that started the round is not its first move
    render.show('playing');
    audio.sound(440, 0.12, 'square', 880);
  }

  function update(dt) {
    g.gameTime += dt;
    const move = (input.isHeld('right') ? 1 : 0) - (input.isHeld('left') ? 1 : 0);
    g.keyVel = damp(g.keyVel, move * KEY_SPEED, 18, dt);
    if (move !== 0 || Math.abs(g.keyVel) > 0.05) {
      input.setPaddleX(paddle.x + g.keyVel * dt, move !== 0 ? 'keys' : null);
      input.holdPaddle();
      if (move === 0 && Math.abs(g.keyVel) < 0.3) g.keyVel = 0;
    }
    if (input.inputMode !== 'keys' && Math.abs(input.paddleTargetX - paddle.x) > 0) {   // settle what is left between input events
      input.paddleTargetX = clamp(input.paddleTargetX, -paddleMaxX(world), paddleMaxX(world));
      input.setPaddleX(input.stepPaddleFilter(input.paddleTargetX, dt), null);
    }
    paddle.vel = input.measurePaddleVel();
    g.shrinkT = Math.max(0, g.shrinkT - dt);
    if (g.frenzyT > 0 && (g.frenzyT -= dt) <= 0) {            // frenzy over: balls drop back under the rally ceiling
      g.frenzyT = 0;
      for (const b of world.balls) if (b.speed > b.maxSpeed) { b.speed = b.maxSpeed; if (!b.docked && !b.warp) normalizeBall(b); }
    }
    const targetHw = PADDLE_HALF_W * EXPAND[g.expandTier] * (g.shrinkT > 0 ? SHRINK : 1);
    if (paddle.hw !== targetHw) {
      paddle.hw = Math.abs(paddle.hw - targetHw) < 0.003 ? targetHw : damp(paddle.hw, targetHw, 9, dt);
      paddle.x = paddle.prevX = clamp(paddle.x, -paddleMaxX(world), paddleMaxX(world));
    }

    if (g.launchLockT > 0) g.launchLockT = Math.max(0, g.launchLockT - dt);
    const docked = world.balls.some(b => b.docked);
    if (docked) {
      g.dockTimer += dt;
      if (g.launchLockT <= 0 && (input.wasPressed('action') || (input.wasClicked(0) && input.lastDownType !== 'touch') || input.tapLaunch)) { launchDocked(); g.dockTimer = 0; input.tapLaunch = false; audio.sound(330, 0.08, 'square', 660, 0.1); }
      else if (g.launchLockT > 0) input.tapLaunch = false;
    } else if (g.weapon) {
      g.weaponCd = Math.max(0, g.weaponCd - dt);
      if (g.weaponCd <= 0 && (input.isHeld('action') || input.mouseHeld || g.auto)) tryFireWeapon();
    }

    if (!docked) input.tapLaunch = false;
    g.rightCd = Math.max(0, g.rightCd - dt); g.midCd = Math.max(0, g.midCd - dt); g.dropCd = Math.max(0, g.dropCd - dt);
    if (input.wasClicked(2) || input.wasPressed('strike')) fireRight();
    if (input.wasClicked(1) || input.wasPressed('arena')) fireMid();
    checkSyn();
    if (g.combo > 0 && !docked && (g.comboT -= dt) <= 0) g.combo = 0;   // the streak decays; it holds while a ball is docked
    if (g.hitStop > 0) { g.hitStop -= dt; return; }                     // a beat of impact; the paddle still follows the input

    const before = world.substeps;
    stepWorld(world, dt);
    g.stepSubsteps += world.substeps - before;
    stepMissiles(dt); steerShards(dt);
    for (const b of world.balls) if (b.slamT > 0) b.slamT -= dt;
    finisher(dt);

    for (const c of capsules) {
      if (!c.alive) continue;
      c.y -= CAPSULE_FALL * dt;                            // straight down: the player goes to it, or dodges it
      if (Math.abs(c.x - paddle.x) < paddle.hw + 0.4 && Math.abs(c.y - paddle.y) < paddle.hh + 0.3) { c.alive = false; applyPowerup(c.type); }
      else if (c.y < -ARENA_HALF_H - 1) c.alive = false;
    }

    if (!world.balls.length) {
      g.lives--;
      g.shake = 0.5;
      audio.sound(392, 0.5, 'sawtooth', 70, 0.14);
      audio.noise(0.4, 0.15, 500);
      // a lost ball softens the stack rather than wiping it
      g.expandTier = Math.max(0, g.expandTier - 1);
      if (g.weapon && --g.weaponTier <= 0) g.weapon = null;
      Object.assign(world, { pierceT: 0, catchT: 0, zapT: 0, slowT: 0, sinkT: 0 });
      g.frenzyT = 0;
      if (g.lives <= 0) return endRound(false, { detail: `Score ${formatScore(g.score)} · Stage ${g.stageIndex + 1} ${STAGES[g.stageIndex].name}` });
      serveBall();
      g.launchLockT = 0.25;
    }
    if (bricksLeft(world) === 0) stageClear();
  }

  // Read-only handle for tests and later work.
  env.window.__ARCHANOID__ = Object.freeze({
    get screen() { return g.state; },
    get score() { return g.score; },
    get lives() { return g.lives; },
    get stage() { return g.stageIndex + 1; },
    get paddleX() { return paddle.x; },
    get paddleVelX() { return paddle.vel; },
    get renderedPaddleX() { return render.getRenderedPaddleX(); },
    get paddleFilter() { return input.paddleFilter; },
    get paddleHalfW() { return paddle.hw; },
    get arenaHalfW() { return ARENA_HALF_W; },
    get arenaHalfH() { return ARENA_HALF_H; },
    get balls() { return world.balls.map(({ x, y, vx, vy, docked, speed, warp, warpCd, charged, slamT }) => ({ x, y, vx, vy, docked, speed, warping: !!warp, warpProgress: warp ? clamp(warp.t / warp.dur, 0, 1) : 0, warpCd, charged: charged ?? 0, slamT: slamT ?? 0, warpOut: warp ? { vx: warp.outVx, vy: warp.outVy } : null })); },
    get bricksRemaining() { return bricksLeft(world); },
    get rawMouse() { return input.rawMouse; },
    get mouseHeld() { return input.mouseHeld; },
    get mouseButtons() { return input.mouseButtons; },
    get heldKeys() { return input.heldKeys; },
    get inputMode() { return input.inputMode; },
    get lastPointerLagFrames() { return input.lastPointerLagFrames; },
    get substepsPerFrame() { return g.substepsPerFrame; },
    get stageCount() { return STAGES.length; },
    get slots() {
      const docked = world.balls.some(b => b.docked);
      return {
        left: { name: docked ? 'LAUNCH' : g.weapon ? PW_NAME[g.weapon] : null, type: g.weapon, tier: g.weaponTier, cooldown: Math.max(0, g.weaponCd), ready: docked || (!!g.weapon && g.weaponCd <= 0) },
        middle: { name: g.midPow ? PW_NAME[g.midPow] : null, type: g.midPow, tier: g.midPow ? 1 : 0, cooldown: g.midCd, ready: !!g.midPow && g.midCd <= 0 },
        right: { name: g.rightPow ? PW_NAME[g.rightPow] : null, type: g.rightPow, tier: g.rightPow ? 1 : 0, cooldown: g.rightCd, ready: !!g.rightPow && g.rightCd <= 0 },
      };
    },
    get synergies() { const m = calcSyn(); return SYNERGY.filter((_, i) => m & (1 << i)); },
    get combo() { return { count: g.combo, multiplier: comboTier(g.combo), timer: Math.max(0, g.comboT), maxTimer: COMBO_WINDOW, fever: comboTier(g.combo) >= 8 }; },
    get finisherPhase() { return g.finisherPhase; },
    get stalledT() { return g.stalledT; },
    get missiles() { return missiles.filter(m => m.alive).map(({ x, y, fin }) => ({ x, y, finisher: fin })); },
    get bricks() { return world.bricks.filter(b => b.alive).map(({ type, x, y, hits, ghost, brittle }) => ({ type, x, y, hits, ghost, brittle })); },
    get brickMatrices() { return render.getBrickMatrices(); },
    fireRightPower() { return fireRight(); },
    fireMiddlePower() { return fireMid(); },
    keepBricks(n = 1) { let k = 0; for (const o of world.bricks) if (o.alive && o.hits !== Infinity && !o.brittle && o.type !== 'boss' && ++k > n) o.alive = false; return bricksLeft(world); },
    autopilot(n, maxSeconds = 240, opts = {}) {
      if (g.state !== 'playing') return { error: 'start a round first' };
      if (!opts.keep) loadStage(clamp(Math.floor(n) - 1, 0, STAGES.length - 1));
      if (opts.keepBricks) this.keepBricks(opts.keepBricks);
      const start = g.stageIndex;
      let t = 0, maxPhase = 0, lost = 0, lockAt = null, overdriveAt = null, brittle = 0;
      g.auto = !opts.noPowers; g.stall = !!opts.stall;
      while (t < maxSeconds && g.stageIndex === start && g.state === 'playing') {
        let tb = null;
        for (const b of world.balls) if (!b.docked && b.vy < 0 && (!tb || b.y < tb.y)) tb = b;
        if (tb) {
          const T = (tb.y - (paddle.y + paddle.hh + BALL_RADIUS)) / -tb.vy, span = 2 * (ARENA_HALF_W - BALL_RADIUS);
          let x = tb.x + ARENA_HALF_W - BALL_RADIUS + tb.vx * T;
          x = ((x % (2 * span)) + 2 * span) % (2 * span);
          x = (x > span ? 2 * span - x : x) - (ARENA_HALF_W - BALL_RADIUS);
          input.setPaddleX(paddle.x + clamp(x - g.apAim * paddle.hw - paddle.x, -70 * STEP, 70 * STEP), null);
          input.holdPaddle();
        }
        if (world.balls.some(b => b.docked)) launchDocked();
        if (g.auto) { fireRight(); fireMid(); }
        const l0 = g.lives;
        update(STEP);
        if (g.lives < l0) lost++;
        g.lives = Math.max(g.lives, 3);
        t += STEP;
        if (g.finisherPhase >= 1 && lockAt === null) { lockAt = +g.stalledT.toFixed(2); brittle = world.bricks.filter(b => b.alive && b.brittle).length; }
        if (g.finisherPhase >= 2 && overdriveAt === null) overdriveAt = +g.stalledT.toFixed(2);
        maxPhase = Math.max(maxPhase, g.finisherPhase);
      }
      g.auto = g.stall = false;
      return { stage: start + 1, name: STAGES[start].name, cleared: g.stageIndex !== start || g.state === 'won', seconds: +t.toFixed(1), ballsLost: lost, maxFinisherPhase: maxPhase, lockAt, overdriveAt, brittleGold: brittle, bricksRemaining: bricksLeft(world) };
    },
    get stageName() { return STAGES[g.stageIndex].name; },
    get stageSub() { return STAGES[g.stageIndex].sub; },
    stepSim(seconds = 1) {
      const n = Math.max(1, Math.round(seconds / STEP));
      for (let i = 0; i < n && g.state === 'playing'; i++) {
        input.setInStep(true); update(STEP); input.setInStep(false);
        input.clearStepEdges();
      }
      return { stage: g.stageIndex + 1, docked: world.balls.some(b => b.docked), balls: world.balls.length, launchLockT: g.launchLockT };
    },
    hooks,
    VFX: vfx.VFX,
    get activePowerups() {
      const w = world;
      return { E: g.expandTier, L: g.weapon === 'L' ? g.weaponTier : 0, H: g.weapon === 'H' ? g.weaponTier : 0, K: g.weapon === 'K' ? g.weaponTier : 0, weapon: g.weapon, right: g.rightPow, middle: g.midPow, A: w.barrier,
        W: w.pierceT > 0 ? { seconds: w.pierceT } : null, C: w.catchT > 0 ? { seconds: w.catchT } : null, S: w.slowT > 0 ? { seconds: w.slowT, timeScale: w.timeScale } : null,
        V: w.sinkT > 0 ? { seconds: w.sinkT } : null, D: g.shrinkT > 0 ? { seconds: g.shrinkT } : null, F: g.frenzyT > 0 ? { seconds: g.frenzyT, multiplier: 2 } : null };
    },
    get vfxStats() { return vfx.getVfxStats(); },
    get activeParticles() { return vfx.getActiveParticles(); },
    get capsules() { return capsules.filter(c => c.alive).map(({ x, y, type }) => ({ x, y, type })); },
    get catchGrip() { return world.catchT > 0; },
    get multiplier() { return multiplier(); },
    get dropTable() { return { rates: Object.fromEntries(Object.entries(BRICK_TYPES).map(([k, v]) => [k, v.drop])), pity: PITY, maxCapsules: MAX_CAPSULES, dropCooldown: DROP_CD, hazards: [...HAZARDS] }; },
    simulateDrops(n = 500, type = 'standard', spacing = null, seed = 7) {
      const keep = [g.sinceDrop, g.stageDrops, prng.getSeed(), g.dropCd], counts = {};
      let drops = 0, minGap = Infinity, lastT = -Infinity;
      g.dropCd = 0; prng.setSeed(seed);                             // a fixed seed: the same n always measures the same
      for (let i = 0; i < n; i++) {
        if (spacing !== null) g.dropCd = Math.max(0, g.dropCd - spacing);
        const d = rollDrop({ type }, spacing === null);
        if (d) { drops++; counts[d] = (counts[d] ?? 0) + 1; const t = i * (spacing ?? 0); minGap = Math.min(minGap, t - lastT); lastT = t; }
      }
      [g.sinceDrop, g.stageDrops, , g.dropCd] = keep;
      prng.setSeed(keep[2]);
      return { n, type, drops, rate: drops / n, counts, spacing, minGapSeconds: spacing === null ? null : minGap, cooldown: DROP_CD };
    },
    get popups() { return render.getPopups(); },
    get lasers() { return world.lasers.filter(l => l.alive).map(({ x, y }) => ({ x, y })); },
    get portals() { return world.portals.map(({ ax, ay, bx, by, r, pair }) => ({ ax, ay, bx, by, r, pair, color: render.css(FX.portalPair[pair % 2]) })); },
    get bumpers() { return world.bumpers.map(({ x, y, r }) => ({ x, y, r })); },
    get boss() { const b = world.boss; return b ? { alive: b.alive, hits: b.hits, maxHits: b.maxHits, plates: world.bricks.filter(p => p.type === 'plate' && p.alive).length, orbs: world.orbs.filter(o => o.alive).length } : null; },
    jumpToStage(n) { loadStage(clamp(Math.floor(n) - 1, 0, STAGES.length - 1)); return STAGES[g.stageIndex].name; },
    spawnTestPowerup(type) { if (type !== 'P' && !PW_TYPES.includes(type)) return false; applyPowerup(type); return true; },
    fireTestLaser() { if (g.weapon !== 'L') { g.weapon = 'L'; g.weaponTier = 1; } fireLasers(); return world.lasers.filter(l => l.alive).length; },
    fireTestWeapon() { if (!g.weapon) return 0; fireWeapon(); return world.lasers.filter(l => l.alive).length + missiles.filter(m => m.alive).length; },
    fireTestWeaponCycle() { return tryFireWeapon(); },
    shieldedBlastProbe() {
      const w = { bricks: [], orbs: [], emit() {} };
      const gen = makeBrick('generator', 8, 0, 0.55, 0.26);
      const guard = makeBrick('armored', 0, 0, 0.55, 0.26); guard.shield = gen;
      const boom = makeBrick('explosive', 1.2, 0, 0.55, 0.26);
      w.bricks.push(gen, guard, boom);
      const before = guard.hits;
      hitBrick(w, boom, null);
      return { before, after: guard.hits, exploded: !boom.alive };
    },
    dockBallsExcept(keepFlying = 0) {
      let kept = 0;
      for (const b of world.balls) {
        if (b.docked) continue;
        if (b.warp) continue;                            // never dock a ball mid-Tron-track: its warp would outlive the dock
        if (kept < keepFlying) { kept++; continue; }
        b.docked = true; b.vx = b.vy = 0; b.dockOffset = 0;
      }
      return world.balls.filter(b => !b.docked).length;
    },
    placeTestBall(x, y, vx, vy, i = 0) {
      if (!world.balls.length) world.balls = [makeBall(world)];
      const b = world.balls[i] ?? world.balls[0];
      b.docked = false; b.warp = null; b.warpCd = 0; b.lost = false;
      b.x = clamp(x, -ARENA_HALF_W + BALL_RADIUS, ARENA_HALF_W - BALL_RADIUS); b.y = clamp(y, -ARENA_HALF_H + BALL_RADIUS, ARENA_HALF_H - BALL_RADIUS);
      const l = Math.hypot(vx, vy) || 1; b.vx = vx / l * b.speed; b.vy = vy / l * b.speed; normalizeBall(b);
      return { x: b.x, y: b.y, vx: b.vx, vy: b.vy };
    },
    tronPath(x0, y0, x1, y1) { const p = buildTronPath(x0, y0, x1, y1); return p.points.map(({ x, y }) => ({ x, y })); },
    pointerToPaddleX: clientX => input.pointerToX(clientX),
    runTunnelStressTest,
  });

  // ---- frame loop & bootstrap ----------------------------------------------------
  $('best').textContent = g.best === null ? '—' : formatScore(g.best);
  for (const line of document.querySelectorAll('.leave')) line.hidden = history.length <= 1;

  const _clock = new THREE.Clock();
  let _accumulator = 0;

  function frame() {
    const dt = Math.min(_clock.getDelta(), 0.1);       // a hidden window must not leap ahead

    if (input.wasPressed('mute')) audio.toggleMute();
    if (g.state === 'help') {
      if (input.pressedSize) render.show(g.helpFrom);
    } else if (input.wasPressed('help') && g.state !== 'playing') {
      g.helpFrom = g.state;
      render.show('help');
    } else if ((g.state === 'title' || g.state === 'over' || g.state === 'won') && input.wasPressed('pause') && history.length > 1) {
      history.back();                                      // back to Game Vibes, which opened the game
    } else if (g.state === 'title' || g.state === 'over' || g.state === 'won') {
      if (input.wasPressed('action') || input.wasClicked(0)) startRound();
    } else if (g.state === 'paused') {
      if (input.wasPressed('pause')) render.show('playing');
      else if (input.wasPressed('leave') && history.length > 1) history.back();   // back to Game Vibes, mid-round
    } else if (input.wasPressed('pause')) {
      render.show('paused');
    } else {
      _accumulator += dt;
      for (let steps = 0; _accumulator >= STEP && steps < 12 && g.state === 'playing'; steps++) {
        input.setInStep(true);
        update(STEP);
        input.setInStep(false);
        input.clearStepEdges();
        _accumulator -= STEP;
      }
    }
    if (g.state !== 'playing') { _accumulator = 0; input.clearStepEdges(); }
    input.clearFrameEdges();

    render.draw(dt, _accumulator / STEP);
    render.renderFrame(dt);
  }

  render.build();
  render.resized();
  reset();
  core.renderer.setAnimationLoop(frame);

  return {
    STEP,
    STAGES,
    ARENA_HALF_W,
    ARENA_HALF_H,
    BALL_RADIUS,
    PADDLE_Y,
    PADDLE_HALF_W,
    PADDLE_HALF_H,
    MAX_BOUNCE,
    MAX_ANGLE,
    BARRIER_Y,
    CAPSULE_FALL,
    HAZARDS,
    WEAPON_CD,
    RIGHT_CD,
    MID_CD,
    world,
    paddle,
    capsules,
    missiles,
    update,
    loadStage,
    startRound,
    reset,
    serveBall,
    launchDocked,
    setPaddleX: input.setPaddleX,
    holdPaddle: input.holdPaddle,
    paddleMaxX,
    fireRight,
    fireMid,
    tryFireWeapon,
    bricksLeft,
    nearestBrick,
    get state() { return g.state; },
    get stageIndex() { return g.stageIndex; },
    get lives() { return g.lives; },
    get score() { return g.score; },
    get combo() { return g.combo; },
    get weapon() { return g.weapon; },
    get weaponTier() { return g.weaponTier; },
    get weaponCd() { return g.weaponCd; },
    get rightPow() { return g.rightPow; },
    get rightCd() { return g.rightCd; },
    get midPow() { return g.midPow; },
    get midCd() { return g.midCd; },
    get expandTier() { return g.expandTier; },
    get shrinkT() { return g.shrinkT; },
    get frenzyT() { return g.frenzyT; },
    get synMask() { return g.synMask; },
    get finisherPhase() { return g.finisherPhase; },
    get stalledT() { return g.stalledT; },
    get sinceKill() { return g.sinceKill; },
    get gameTime() { return g.gameTime; },
    setMouseHeld(v) { input.mouseHeld = !!v; },
    resetClean(seed) {
      prng.setSeed(seed);
      g.gameTime = 0;
      g.recoil = 0; g.bannerT = 0; g.rightFlash = 0; g.midFlash = 0; g.lmbFlash = 0; g.strikeFlash = 0;
      g.combo = 0; g.dockTimer = 0; g.stageDrops = 0; g.dropCd = 0;
      g.finisherCd = 0; g.reticleT = 0; g.apAim = 0;
      input.resetClean();
      vfx.resetClean();
      world._zapping = false; world._zapId = 0; world.substeps = 0; world.solidLock = false; world.grip = false;
    },
    api: env.window.__ARCHANOID__,
  };
}

// Browser entry point: auto-boot when loaded via <script type="module" src="./src/main.js">.
if (typeof window !== 'undefined' && typeof document !== 'undefined' && typeof THREE !== 'undefined') {
  createGame({
    window,
    document,
    THREE,
    localStorage: window.localStorage,
    location: window.location,
    history: window.history,
    get innerWidth() { return window.innerWidth; },
    get innerHeight() { return window.innerHeight; },
    get devicePixelRatio() { return window.devicePixelRatio; },
    performance: window.performance,
    AudioContext: globalThis.AudioContext ?? globalThis.webkitAudioContext,
    addEventListener: window.addEventListener.bind(window),
    removeEventListener: window.removeEventListener.bind(window),
    setTimeout: globalThis.setTimeout.bind(globalThis),
    clearTimeout: globalThis.clearTimeout.bind(globalThis),
    requestAnimationFrame: globalThis.requestAnimationFrame.bind(globalThis),
    rand: Math.random,
  });
}
