// Pure 2D physics simulation over a `world` object.
// x is across, y runs up the screen (top wall at +ARENA_HALF_H, paddle near -ARENA_HALF_H).
// Both the live game and runTunnelStressTest share this exact code.

import {
  ARENA_HALF_W, ARENA_HALF_H, BALL_RADIUS,
  PADDLE_Y, PADDLE_HALF_W, PADDLE_HALF_H,
  BALL_SPEED, BALL_SPEED_MAX, MAX_BOUNCE, MAX_ANGLE,
  ENGLISH, ENGLISH_MAX, MIN_VY, SUBSTEP_REACH,
  MAX_BALLS, BRICK_W, BRICK_H, BRICK_GAP, BRICK_TOP, BRICK_COLS,
  BARRIER_Y, SLOW, LASER_SPEED, WARP_DUR, WARP_EXIT_CD,
  BRICK_TYPES, BRICK_LEGEND, PULSE, clamp, damp,
} from './config.js';
import { STAGES } from './stages.js';

export function makeWorld(random = Math.random) {
  return {
    halfW: ARENA_HALF_W, halfH: ARENA_HALF_H,
    paddle: { x: 0, prevX: 0, y: PADDLE_Y, hw: PADDLE_HALF_W, hh: PADDLE_HALF_H, vel: 0 },
    balls: [], bricks: [], portals: [], bumpers: [], boss: null, time: 0,
    lasers: Array.from({ length: 48 }, () => ({ alive: false, x: 0, y: 0, vx: 0, vy: LASER_SPEED, dmg: 1, kind: 'L' })),
    orbs: Array.from({ length: 10 }, () => ({ alive: false, x: 0, y: 0, vx: 0, vy: 0 })),
    barrier: 0, pierceT: 0, pierceN: 0, catchT: 0, zapT: 0, zapN: 0, slowT: 0, slowN: 0, timeScale: 1, _zapping: false, _zapId: 0,
    well: null, sinkT: 0, solidLock: false, grip: false, substeps: 0, probe: null,
    random,
    onWarpSplit: null,
    emit() {},
  };
}

export function makeBrick(type, x, y, hw, hh, row = -1, col = -1) {
  const hits = BRICK_TYPES[type].hits;
  return { type, row, col, alive: true, hits, maxHits: hits, flash: 0, x, y, baseX: x, hw, hh, rail: null, orbit: null, shield: null, regenT: 0, mesh: null, _zap: 0, ghost: false, pulse: null, brittle: false };
}

export function syncBossShield(w) {
  if (!w.boss || !w.boss.alive) return;
  w.boss.shield = w.bricks.find(p => p.alive && p.type === 'plate') ?? null;
}

export function loadBricks(w, stage) {
  w.bricks = []; w.portals = []; w.bumpers = []; w.boss = null; w.time = 0;
  w.well = stage.well ? { x: stage.well[0], y: stage.well[1], k: 26 } : null;
  for (const l of w.lasers) l.alive = false;
  for (const o of w.orbs) o.alive = false;
  const grid = new Map();
  const hpMap = stage.hp ?? null;
  stage.rows.forEach((row, r) => [...row].forEach((ch, c) => {
    const type = BRICK_LEGEND[ch];
    if (!type) return;
    const br = makeBrick(type, (c - (BRICK_COLS - 1) / 2) * (BRICK_W + BRICK_GAP), BRICK_TOP - r * (BRICK_H + BRICK_GAP), BRICK_W / 2, BRICK_H / 2, r, c);
    if (hpMap && hpMap[ch] > 0) br.hits = br.maxHits = hpMap[ch];
    if (type === 'phase') br.pulse = { off: (r + c) % 2 };
    w.bricks.push(br);
    grid.set(r * BRICK_COLS + c, br);
  }));
  for (const rail of stage.rails ?? []) {
    const row = w.bricks.filter(b => b.row === rail.row);
    if (!row.length) continue;
    const minX = Math.min(...row.map(b => b.x - b.hw)), maxX = Math.max(...row.map(b => b.x + b.hw));
    // a ball-wide gap always stays open at each wall, so a rail can never pin the ball
    const r = { left: minX - (-w.halfW + 0.95), right: (w.halfW - 0.95) - maxX, speed: rail.speed, phase: rail.phase ?? 0, y: row[0].y };
    for (const b of row) b.rail = r;
  }
  for (const g of w.bricks) {
    if (g.type !== 'generator') continue;
    for (let dr = -1; dr <= 1; dr++) for (let dc = -1; dc <= 1; dc++) {
      const c = g.col + dc;
      if (c < 0 || c >= BRICK_COLS) continue;
      const o = grid.get((g.row + dr) * BRICK_COLS + c);
      if (o && o !== g && o.type !== 'generator' && o.hits !== Infinity) o.shield = g;
    }
  }
  (stage.portals ?? []).forEach(([ax, ay, bx, by], pair) => w.portals.push({ ax, ay, bx, by, r: 0.55, flash: 0, pair }));
  for (const [x, y] of stage.bumpers ?? []) w.bumpers.push({ x, y, r: 0.62, flash: 0 });
  for (const [x, y, hw, off] of stage.gates ?? []) { const g = makeBrick('gate', x, y, hw, 0.1); g.pulse = { off }; w.bricks.push(g); }
  const ring = (cx, cy, rx, ry, n, type, speed, boss = null, hpOverride = 0) => {
    for (let i = 0; i < n; i++) {
      const p = makeBrick(type, 0, 0, boss ? 0.65 : 0.55, boss ? 0.28 : 0.26);
      if (hpOverride > 0) p.hits = p.maxHits = hpOverride;
      p.orbit = { cx, cy, rx, ry, ang: i / n * Math.PI * 2, speed, boss };
      p.x = cx + Math.cos(p.orbit.ang) * rx;
      p.y = cy + Math.sin(p.orbit.ang) * ry;
      w.bricks.push(p);
    }
  };
  if (stage.orbit) {
    const o = stage.orbit;
    const core = makeBrick('explosive', o.cx, o.cy, 0.6, 0.4);
    if (o.coreHp > 0) core.hits = core.maxHits = o.coreHp;
    core.blast = 4.6;                                    // sniping the core blows the whole ring
    w.bricks.push(core);
    ring(o.cx, o.cy, o.rx, o.ry, o.n, o.type, o.speed, null, o.ringHp ?? 0);
  }
  if (stage.boss) {
    const core = makeBrick('boss', 0, 4.2, 1.15, 0.8);
    core.hits = core.maxHits = stage.boss.hp;
    core.fireT = 4; core.fire = stage.boss.fire; core.orbSpeed = stage.boss.orb; core.phase2 = false;
    w.bricks.push(core);
    w.boss = core;
    ring(core.x, core.y, 2.9, 1.95, stage.boss.plates, 'plate', stage.boss.plateSpeed ?? 0.45, core, stage.boss.plateHp ?? 0);
    syncBossShield(w);                                   // orbiting plates shield the core until broken
  }
}

export const bricksLeft = w => w.bricks.reduce((n, b) => n + (b.alive && b.hits !== Infinity && !b.brittle ? 1 : 0), 0);
export const paddleMaxX = w => w.halfW - w.paddle.hw;

export function makeBall(w, speed = BALL_SPEED) {
  return { x: w.paddle.x, y: w.paddle.y + w.paddle.hh + BALL_RADIUS + 0.01, vx: 0, vy: 0, speed, maxSpeed: speed * BALL_SPEED_MAX / BALL_SPEED, docked: true, dockOffset: 0, lost: false, warpCd: 0, warp: null, dryHits: 0 };
}

export function buildTronPath(x0, y0, x1, y1) {
  const minX = -ARENA_HALF_W + 0.45, maxX = ARENA_HALF_W - 0.45, minY = -ARENA_HALF_H + 0.45, maxY = ARENA_HALF_H - 0.45;
  const cx = v => clamp(v, minX, maxX), cy = v => clamp(v, minY, maxY);
  x0 = cx(x0); y0 = cy(y0); x1 = cx(x1); y1 = cy(y1);
  let my = cy((y0 + y1) / 2);
  if (Math.abs(my - y0) < 0.6 && Math.abs(my - y1) < 0.6) my = cy(y0 + (y0 < 0 ? 1.4 : -1.4));
  const raw = [[x0, y0], [x0, my], [x1, my], [x1, y1]], pts = [];
  for (const p of raw) if (!pts.length || Math.hypot(p[0] - pts[pts.length - 1][0], p[1] - pts[pts.length - 1][1]) > 0.25) pts.push(p);
  if (pts.length < 2) pts.push([x1, y1]);
  const out = [pts[0]];
  for (let i = 1; i < pts.length - 1; i++) {
    const prev = pts[i - 1], cur = pts[i], next = pts[i + 1];
    const d1 = Math.hypot(cur[0] - prev[0], cur[1] - prev[1]), d2 = Math.hypot(next[0] - cur[0], next[1] - cur[1]);
    const c = Math.min(0.55, d1 * 0.4, d2 * 0.4);
    if (c < 0.08) { out.push(cur); continue; }
    out.push([cur[0] + (prev[0] - cur[0]) / d1 * c, cur[1] + (prev[1] - cur[1]) / d1 * c]);
    out.push([cur[0] + (next[0] - cur[0]) / d2 * c, cur[1] + (next[1] - cur[1]) / d2 * c]);
  }
  out.push(pts[pts.length - 1]);
  const path = out.map(([x, y]) => ({ x, y })), lens = [0];
  let total = 0;
  for (let i = 1; i < path.length; i++) { total += Math.hypot(path[i].x - path[i - 1].x, path[i].y - path[i - 1].y); lens.push(total); }
  return { points: path, lens, total: Math.max(total, 0.001) };
}

export function startWarp(w, b, pt, tx, ty) {
  const fx = b.x, fy = b.y, built = buildTronPath(fx, fy, tx, ty);
  b.warp = { fromX: fx, fromY: fy, toX: tx, toY: ty, outVx: b.vx, outVy: b.vy, pair: pt.pair, t: 0, dur: WARP_DUR, path: built.points, lens: built.lens, total: built.total };
  b.vx = 0; b.vy = 0;
  pt.flash = 1;
  w.emit('warp', { x0: fx, y0: fy, x1: tx, y1: ty, ball: b, pair: pt.pair, path: built.points });
}

export function fairWarpVelocity(b, random = Math.random) {
  const warp = b.warp, speed = b.speed;
  let vx = warp.outVx, vy = warp.outVy;
  const l = Math.hypot(vx, vy) || 1; vx = vx / l * speed; vy = vy / l * speed;
  if (vy < 0) {
    const maxVy = speed * 0.82;
    if (vy < -maxVy) { vy = -maxVy; const sx = vx !== 0 ? Math.sign(vx) : (warp.toX < warp.fromX ? -1 : 1); vx = sx * Math.sqrt(Math.max(0, speed * speed - vy * vy)); }
    if (Math.abs(vx) < speed * 0.38) { const sx = vx !== 0 ? Math.sign(vx) : (warp.toX < warp.fromX ? -1 : 1); vx = sx * speed * 0.38; vy = -Math.sqrt(Math.max(0, speed * speed - vx * vx)); }
  }
  // Deterministic Box-Muller Gaussian angular noise via seeded random() breaks exact portal-to-portal loops.
  const gauss = Math.sqrt(-2 * Math.log(Math.max(1e-7, random()))) * Math.cos(2 * Math.PI * random());
  const dAng = clamp(gauss * 0.06, -0.18, 0.18);
  let cs = Math.cos(dAng), sn = Math.sin(dAng);
  let rvx = vx * cs - vy * sn, rvy = vx * sn + vy * cs;
  if (rvy < -speed * 0.84 || Math.abs(rvy) < speed * MIN_VY) {
    sn = -sn;
    rvx = vx * cs - vy * sn; rvy = vx * sn + vy * cs;
  }
  b.vx = rvx; b.vy = rvy; normalizeBall(b);
}

// One Multi-ball clone of b, turned by `turn` radians and given its own portal cooldown.
export function splitBall(b, turn, cooldown = 0.2) {
  const c = { ...b, warpCd: cooldown, warp: null };
  const cs = Math.cos(turn), sn = Math.sin(turn);
  c.vx = b.vx * cs - b.vy * sn; c.vy = b.vx * sn + b.vy * cs;
  normalizeBall(c);
  return c;
}

export function advanceWarp(w, b, dt) {
  const warp = b.warp; warp.t += dt;
  const prog = clamp(warp.t / warp.dur, 0, 1), d = prog * warp.total, pts = warp.path;
  for (let i = 1; i < pts.length; i++) {
    if (d <= warp.lens[i] || i === pts.length - 1) {
      const seg = (warp.lens[i] - warp.lens[i - 1]) || 1, f = clamp((d - warp.lens[i - 1]) / seg, 0, 1);
      b.x = pts[i - 1].x + (pts[i].x - pts[i - 1].x) * f; b.y = pts[i - 1].y + (pts[i].y - pts[i - 1].y) * f; break;
    }
  }
  if (warp.t >= warp.dur) {
    const toX = warp.toX, toY = warp.toY, pair = warp.pair;
    fairWarpVelocity(b, w.random);
    const l = Math.hypot(b.vx, b.vy) || 1;
    b.x = clamp(toX + b.vx / l * 0.65, -w.halfW + BALL_RADIUS, w.halfW - BALL_RADIUS);
    b.y = clamp(toY + b.vy / l * 0.65, -w.halfH + BALL_RADIUS, w.halfH - BALL_RADIUS);
    // A Multi-ball caught mid-portal held its split: flush it here, where the ball has a live exit
    // position and a fair exit velocity. Clones inherit WARP_EXIT_CD so none re-enters the exit mouth.
    const pending = warp.pendingSplits | 0;
    b.warp = null; b.warpCd = WARP_EXIT_CD;
    for (let i = 0; i < pending && w.balls.length < MAX_BALLS; i++) w.balls.push(splitBall(b, i % 2 ? -0.38 : 0.38, WARP_EXIT_CD));
    if (pending && w.onWarpSplit) w.onWarpSplit(b);
    for (const pt of w.portals) if (pt.pair === pair) pt.flash = 1;
    w.emit('warpExit', { x: toX, y: toY, x1: toX, y1: toY, ball: b, pair });
  }
}

// Keep |vy| >= MIN_VY of the speed (no endless sideways rallies) and the speed exact.
export function normalizeBall(b) {
  const min = b.speed * MIN_VY;
  if (Math.abs(b.vy) < min) {
    b.vy = (b.vy < 0 ? -1 : 1) * min;
    b.vx = (b.vx < 0 ? -1 : 1) * Math.sqrt(b.speed * b.speed - min * min);
  } else {
    const k = b.speed / (Math.hypot(b.vx, b.vy) || 1);
    b.vx *= k; b.vy *= k;
  }
}

export const launchAngle = (w, b) => {
  const p = w.paddle;
  // set only by where the ball sits on the paddle: rock steady while the paddle is still, no time or velocity term
  const a = (b.dockOffset / p.hw) * 0.5;
  return Math.abs(a) < 0.21 ? (a < 0 ? -0.21 : 0.21) : clamp(a, -0.6, 0.6);   // never straight up: a calm 12° lean
};

export function launchBall(w, b) {
  const a = launchAngle(w, b);
  b.docked = false;
  b.vx = Math.sin(a) * b.speed;
  b.vy = Math.cos(a) * b.speed;
}

export function hitBrick(w, br, ball) {
  if (!br.alive) return;
  br.flash = 1;
  if (br.hits === Infinity) { w.emit('brick', { brick: br, ball, destroyed: false }); return; }
  if (br.shield && br.shield.alive) { w.emit('shield', { brick: br, ball }); return; }
  br.hits--;
  if (BRICK_TYPES[br.type].regen) br.regenT = 8;
  if (br.hits > 0) { w.emit('brick', { brick: br, ball, destroyed: false }); return; }
  br.alive = false;
  if (ball) ball.speed = Math.min(ball.speed * 1.012, ball.maxSpeed);
  w.emit('brick', { brick: br, ball, destroyed: true });
  if (br.type === 'generator') {                         // a broken generator overloads everything it shielded
    w.emit('overload', { brick: br });
    for (const o of w.bricks) if (o.alive && o.shield === br) hitBrick(w, o, null);
  }
  if (br.type === 'plate' && w.boss && w.boss.alive) {
    const was = w.boss.shield;
    syncBossShield(w);
    if (was && !w.boss.shield) w.emit('coreExposed', { boss: w.boss });
  }
  if (br.type === 'boss') {
    for (const o of w.orbs) o.alive = false;
    for (const o of w.bricks) if (o.alive && o.type === 'plate') { if (!(o.shield && o.shield.alive)) o.hits = 1; hitBrick(w, o, null); }
  }
  if (BRICK_TYPES[br.type].explode) {
    w.emit('explode', { brick: br });
    const dmg = br.blast ? 4 : 2;
    for (const o of w.bricks) {
      if (!o.alive || o.hits === Infinity || o.type === 'boss') continue;
      const near = o.row >= 0 && br.row >= 0 ? Math.abs(o.row - br.row) <= 1 && Math.abs(o.col - br.col) <= 1 : Math.hypot(o.x - br.x, o.y - br.y) < (br.blast ?? 2.7);
      if (near) for (let k = 0; k < dmg && o.alive; k++) { hitBrick(w, o, ball); if (o.shield && o.shield.alive) break; }
    }
  }
  if (BRICK_TYPES[br.type].prism && br.row >= 0) {        // three piercing sparks: left, right and up, two cells deep
    w.emit('prism', { brick: br });
    for (const o of w.bricks) {
      if (!o.alive || o.row < 0 || o.hits === Infinity) continue;
      const dr = o.row - br.row, dc = o.col - br.col;
      if ((dr === 0 && Math.abs(dc) <= 2) || (dc === 0 && dr < 0 && dr >= -2)) {
        for (let k = 0; k < 2 && o.alive; k++) { hitBrick(w, o, null); if (o.shield && o.shield.alive) break; }
      }
    }
  }
}

// Chain-Zap: a ball's brick hit arcs to the nearest bricks, one hop per stack (+1).
export function zapFrom(w, br) {
  if (w.zapT <= 0 || w._zapping) return;
  w._zapping = true;
  const id = ++w._zapId;
  br._zap = id;
  let src = br;
  for (let hop = 0; hop < 1 + Math.min(3, w.zapN); hop++) {
    let next = null, bestD = 3.4;
    for (const o of w.bricks) {
      if (!o.alive || o._zap === id || o.hits === Infinity) continue;
      const d = Math.hypot(o.x - src.x, o.y - src.y);
      if (d < bestD) { bestD = d; next = o; }
    }
    if (!next) break;
    next._zap = id;
    w.emit('zap', { x0: src.x, y0: src.y, x1: next.x, y1: next.y });
    hitBrick(w, next, null);
    src = next;
  }
  w._zapping = false;
}

// Does the segment (x0,y0)->(x1,y1) pass through the open box centred at (cx,cy)? (probe only)
export function segmentHitsBox(x0, y0, x1, y1, cx, cy, hw, hh) {
  if (Math.max(x0, x1) <= cx - hw || Math.min(x0, x1) >= cx + hw || Math.max(y0, y1) <= cy - hh || Math.min(y0, y1) >= cy + hh) return false;
  let t0 = 0, t1 = 1;
  const dx = x1 - x0, dy = y1 - y0;
  if (Math.abs(dx) > 1e-12) {
    let a = (cx - hw - x0) / dx, b = (cx + hw - x0) / dx;
    if (a > b) [a, b] = [b, a];
    t0 = Math.max(t0, a); t1 = Math.min(t1, b);
  }
  if (Math.abs(dy) > 1e-12) {
    let a = (cy - hh - y0) / dy, b = (cy + hh - y0) / dy;
    if (a > b) [a, b] = [b, a];
    t0 = Math.max(t0, a); t1 = Math.min(t1, b);
  }
  return t0 < t1;
}

export function substep(w, b, h, px) {
  if (b.warp) return;
  const R = BALL_RADIUS, p = w.paddle, probe = w.probe;
  const ox = b.x, oy = b.y;
  if (w.well) {                                          // gravity well: bends the path, never changes the speed
    const dx = w.well.x - b.x, dy = w.well.y - b.y, d2 = dx * dx + dy * dy;
    if (d2 < 30) { const k = w.well.k * h / Math.max(1.4, d2); b.vx += dx * k; b.vy += dy * k; normalizeBall(b); }
  }
  if (w.sinkT > 0) { b.vy -= 5 * h; normalizeBall(b); }
  b.x += b.vx * h;
  b.y += b.vy * h;

  if (probe) {
    for (const br of w.bricks) if (br.alive && segmentHitsBox(ox, oy, b.x, b.y, br.x, br.y, br.hw - 1e-6, br.hh - 1e-6)) probe.tunnels++;
    if (b.vy < 0 && segmentHitsBox(ox, oy, b.x, b.y, px, p.y, p.hw - 1e-6, p.hh - 1e-6)) probe.tunnels++;
  }

  // walls: reflect the overshoot back in
  const minX = -w.halfW + R, maxX = w.halfW - R, maxY = w.halfH - R;
  if (b.x < minX) { b.x = Math.min(maxX, 2 * minX - b.x); b.vx = Math.abs(b.vx); normalizeBall(b); w.emit('wall', { ball: b, side: -1 }); }
  else if (b.x > maxX) { b.x = Math.max(minX, 2 * maxX - b.x); b.vx = -Math.abs(b.vx); normalizeBall(b); w.emit('wall', { ball: b, side: 1 }); }
  if (b.y > maxY) { b.y = 2 * maxY - b.y; b.vy = -Math.abs(b.vy); normalizeBall(b); w.emit('wall', { ball: b, side: 0 }); }

  // bricks: closest point on each box; push out of every overlap, then reflect once off the summed normal
  const pierce = w.pierceT > 0;
  let nx = 0, ny = 0, hit = false;
  for (const br of w.bricks) {
    if (!br.alive || br.ghost) continue;
    const dx = b.x - br.x, dy = b.y - br.y;
    if (Math.abs(dx) >= br.hw + R || Math.abs(dy) >= br.hh + R) continue;
    let ex = dx - clamp(dx, -br.hw, br.hw), ey = dy - clamp(dy, -br.hh, br.hh), push;
    const d = Math.hypot(ex, ey);
    if (d >= R) continue;
    if (pierce && br.hits !== Infinity && br.type !== 'boss' && !(br.shield && br.shield.alive)) {
      // Meteor Sawblade: saws straight through breakable bricks (2 dmg), no bounce
      hitBrick(w, br, b);
      if (br.alive) hitBrick(w, br, b);
      w.emit('saw', { x: br.x, y: br.y, r: 0.8 });
      continue;
    }
    if (d > 1e-9) { ex /= d; ey /= d; push = R - d; }
    else {                                               // centre inside the box: leave by the shallowest axis
      const penX = br.hw + R - Math.abs(dx), penY = br.hh + R - Math.abs(dy);
      if (penX < penY) { ex = dx < 0 ? -1 : 1; ey = 0; push = penX; } else { ex = 0; ey = dy < 0 ? -1 : 1; push = penY; }
    }
    b.x += ex * push; b.y += ey * push;
    nx += ex; ny += ey; hit = true;
    hitBrick(w, br, b);
    if (b.charged) { const n = b.charged; b.charged = 0; w.emit('strikeHit', { brick: br }); for (let i = 0; i < n && br.alive && br.hits !== Infinity && !(br.shield && br.shield.alive); i++) hitBrick(w, br, null); }
  }
  if (hit) {
    b.dryHits = 0;
    const l = Math.hypot(nx, ny);
    if (l > 1e-9) {
      nx /= l; ny /= l;
      const vn = b.vx * nx + b.vy * ny;
      if (vn < 0) { b.vx -= 2 * vn * nx; b.vy -= 2 * vn * ny; }
    }
    normalizeBall(b);
    // a brick beside a wall can push the ball into it: the walls always win
    if (b.x < minX) { b.x = minX; b.vx = Math.abs(b.vx); }
    else if (b.x > maxX) { b.x = maxX; b.vx = -Math.abs(b.vx); }
    if (b.y > maxY) { b.y = maxY; b.vy = -Math.abs(b.vy); }
  }

  // pinball repulsor bumpers
  for (const bp of w.bumpers) {
    const dx = b.x - bp.x, dy = b.y - bp.y, d = Math.hypot(dx, dy), min = bp.r + R;
    if (d >= min || d < 1e-9) continue;
    const ux = dx / d, uy = dy / d;
    b.x = bp.x + ux * (min + 1e-4); b.y = bp.y + uy * (min + 1e-4);
    const vn = b.vx * ux + b.vy * uy;
    if (vn < 0) { b.vx -= 2 * vn * ux; b.vy -= 2 * vn * uy; }
    b.dryHits = (b.dryHits || 0) + 1;
    if (b.dryHits >= 6) {                                // break periodic bumper-portal orbits
      const a = Math.atan2(b.vx, b.vy) + (b.dryHits % 2 ? 0.18 : -0.18);
      b.vx = Math.sin(a) * b.speed; b.vy = Math.cos(a) * b.speed;
      b.dryHits = 0;
    }
    normalizeBall(b);
    b.x = clamp(b.x, minX, maxX); b.y = Math.min(b.y, maxY);
    bp.flash = 1;
    w.emit('bumper', { bumper: bp, ball: b });
  }

  // warp portals: enter one mouth, enter a 0.20s Tron transit to the other (see advanceWarp)
  if (b.warpCd > 0) b.warpCd -= h;
  else for (const pt of w.portals) {
    let tx = null, ty = 0;
    if (Math.hypot(b.x - pt.ax, b.y - pt.ay) < pt.r) { tx = pt.bx; ty = pt.by; }
    else if (Math.hypot(b.x - pt.bx, b.y - pt.by) < pt.r) { tx = pt.ax; ty = pt.ay; }
    if (tx === null) continue;
    startWarp(w, b, pt, tx, ty);
    break;
  }

  // paddle: a capsule along x at the paddle's position for this substep (swept between steps)
  if (b.vy < 0) {
    const seg = p.hw - p.hh, rel = b.x - px;
    const ex = rel - clamp(rel, -seg, seg), ey = b.y - p.y, d = Math.hypot(ex, ey);
    if (d < R + p.hh) {
      // the top, and either end cap while falling, always save the ball upward; only the flat underside knocks it aside
      if (b.y >= p.y - p.hh * 0.5 || ex !== 0 || ey >= -0.15 * d) {
        const offset = clamp(rel / p.hw, -1, 1);
        const english = clamp(p.vel * ENGLISH, -ENGLISH_MAX * b.speed, ENGLISH_MAX * b.speed);
        let a = Math.atan2(Math.sin(offset * MAX_BOUNCE) * b.speed + english, Math.cos(offset * MAX_BOUNCE) * b.speed);
        a = clamp(a, -MAX_ANGLE, MAX_ANGLE);
        b.vx = Math.sin(a) * b.speed;
        b.vy = Math.cos(a) * b.speed;
        normalizeBall(b);
        b.y = p.y + Math.sqrt(Math.max(0, (R + p.hh) ** 2 - ex * ex)) + 1e-4;
        b.dryHits = 0;
        w.emit('paddle', { ball: b, offset });
        if (w.catchT > 0) { b.docked = true; b.dockOffset = clamp(rel, -p.hw, p.hw); w.emit('catch', { ball: b }); }
      } else {                                           // clipped the end below its middle: knocked aside
        const n = ex !== 0 ? Math.sign(ex) : Math.sign(rel) || 1;
        b.x = px + n * (seg + Math.sqrt(Math.max(0, (R + p.hh) ** 2 - ey * ey)) + 1e-4);
        b.vx = n * Math.abs(b.vx);
      }
      // a save beside a wall must never push the ball out of the arena
      if (b.x < minX) { b.x = minX; b.vx = Math.abs(b.vx); }
      else if (b.x > maxX) { b.x = maxX; b.vx = -Math.abs(b.vx); }
    }
  }

  // energy barrier across the drain
  if (w.barrier > 0 && b.vy < 0 && b.y - R < BARRIER_Y) {
    b.y = 2 * (BARRIER_Y + R) - b.y; b.vy = Math.abs(b.vy); normalizeBall(b);
    w.barrier--;
    w.emit('barrier', { ball: b });
  }

  if (probe && (b.x < minX - 1e-6 || b.x > maxX + 1e-6 || b.y > maxY + 1e-6)) probe.wallEscapes++;
  if (b.y < -w.halfH - 1.5) b.lost = true;
}

// Rails glide, plates orbit, damaged vault bricks repair; all slow enough to move < a substep's reach per step.
export function moveBricks(w, dt) {
  w.time += dt;
  for (const br of w.bricks) {
    if (!br.alive) continue;
    if (br.rail) { const r = br.rail; br.x = br.baseX - r.left + (r.left + r.right) * (0.5 + 0.5 * Math.sin(w.time * r.speed + r.phase)); }
    else if (br.orbit) { const o = br.orbit; o.ang += o.speed * (o.boss && o.boss.phase2 ? 1.7 : 1) * dt; br.x = o.cx + Math.cos(o.ang) * o.rx; br.y = o.cy + Math.sin(o.ang) * o.ry; }
    if (br.pulse) {
      const gate = br.type === 'gate', f = (w.time / (gate ? PULSE * 2 : PULSE) + br.pulse.off * 0.5) % 1;
      let ghost = gate ? f > 0.38 : !w.solidLock && f > 0.72;   // tiles are solid 72% of each beat; gates stand open 62% of theirs
      br.peak = !gate && f > 0.2 && f < 0.5;                   // the tile's bright charged peak: breaking it now pays a bonus
      if (gate && br.ghost && !ghost) for (const b of w.balls) if (Math.abs(b.x - br.x) < br.hw + BALL_RADIUS && Math.abs(b.y - br.y) < br.hh + BALL_RADIUS) ghost = true;   // a gate never closes on a ball
      br.ghost = ghost;
    }
    if (br.regenT > 0) {
      br.regenT -= dt;
      if (br.regenT <= 0 && br.hits < br.maxHits) { br.hits++; if (br.hits < br.maxHits) br.regenT = 8; w.emit('regen', { brick: br }); }
    }
  }
}

export function stepWorld(w, dt) {
  const p = w.paddle;
  for (const k of ['pierceT', 'catchT', 'zapT', 'slowT', 'sinkT']) w[k] = Math.max(0, w[k] - dt);
  if (w.slowT <= 0) w.slowN = 0;
  w.timeScale = damp(w.timeScale, SLOW[Math.min(3, w.slowN)], 6, dt);
  moveBricks(w, dt);
  const bdt = dt * w.timeScale;
  for (const b of w.balls) {
    if (b.docked) {
      b.x = clamp(p.x + b.dockOffset, -w.halfW + BALL_RADIUS, w.halfW - BALL_RADIUS);
      b.y = p.y + p.hh + BALL_RADIUS + 0.01;
      continue;
    }
    if (b.warp) { advanceWarp(w, b, bdt); continue; }
    // a little headroom for speed-ups mid-step
    const n = Math.min(500, Math.max(1, Math.ceil(Math.max(b.speed * 1.1 * bdt, Math.abs(p.x - p.prevX)) / SUBSTEP_REACH)));   // paddle sweep counts too
    w.substeps += n;
    for (let k = 0; k < n && !b.lost && !b.docked && !b.warp; k++) substep(w, b, bdt / n, p.prevX + (p.x - p.prevX) * (k + 1) / n);
  }
  p.prevX = p.x;

  for (const l of w.lasers) {
    if (!l.alive) continue;
    l.x += l.vx * dt; l.y += l.vy * dt;
    if (l.y > w.halfH || l.y < -w.halfH || Math.abs(l.x) > w.halfW) { l.alive = false; w.emit('laserHit', { x: l.x, y: l.y, kind: l.kind }); continue; }
    for (const br of w.bricks) {
      if (br.alive && !br.ghost && Math.abs(l.x - br.x) < br.hw + 0.05 && Math.abs(l.y - br.y) < br.hh + 0.18) {
        l.alive = false; hitBrick(w, br, null);
        if (l.dmg > 1 && br.alive && br.hits !== Infinity && !(br.shield && br.shield.alive)) hitBrick(w, br, null);
        w.emit('laserHit', { x: l.x, y: l.y, kind: l.kind, brick: br }); break;
      }
    }
    if (l.alive) for (const o of w.orbs) if (o.alive && Math.abs(l.x - o.x) < 0.4 && Math.abs(l.y - o.y) < 0.4) { o.alive = l.alive = false; w.emit('orbPop', { x: o.x, y: o.y }); break; }
  }

  const boss = w.boss;
  if (boss && boss.alive && w.balls.some(b => !b.docked)) {
    syncBossShield(w);
    boss.fireT -= dt;
    if (!boss.phase2 && boss.hits <= boss.maxHits / 2) {
      boss.phase2 = true;
      for (const pl of w.bricks) if (pl.type === 'plate') { pl.alive = true; pl.hits = 1; pl.flash = 1; }
      syncBossShield(w);
      w.emit('phase2', { boss });
    }
    if (boss.fireT <= 0) {
      boss.fireT = boss.fire * (boss.phase2 ? 0.6 : 1);
      const o = w.orbs.find(o => !o.alive);
      if (o) {
        const dx = p.x - boss.x, dy = p.y - boss.y, l = Math.hypot(dx, dy) || 1;
        Object.assign(o, { alive: true, x: boss.x, y: boss.y - boss.hh, vx: dx / l * boss.orbSpeed, vy: dy / l * boss.orbSpeed });
        w.emit('orb', { orb: o });
      }
    }
  }
  for (const o of w.orbs) {
    if (!o.alive) continue;
    o.x += o.vx * dt; o.y += o.vy * dt;
    if (Math.abs(o.x - p.x) < p.hw + 0.22 && Math.abs(o.y - p.y) < p.hh + 0.22) { o.alive = false; w.emit('graze', { x: o.x, y: o.y }); }
    else if (o.y < -w.halfH - 1) o.alive = false;
  }

  for (const b of w.balls) if (b.lost) w.emit('lost', { ball: b });
  w.balls = w.balls.filter(b => !b.lost);
}

// Off-screen, deterministic check of the physics at speedMult × normal ball speed. A tunnel is the ball's
// centre path entering a live brick or the paddle; a wall escape is the ball ending a substep past a wall.
export function runTunnelStressTest(steps = 100000, speedMult = 10) {
  let seed = 1;
  const rnd = () => {
    seed = (seed + 0x6d2b79f5) >>> 0;
    let t = Math.imul(seed ^ (seed >>> 15), seed | 1);
    t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
  const w = makeWorld(rnd), p = w.paddle, dt = 1 / 120;
  w.probe = { tunnels: 0, wallEscapes: 0 };
  loadBricks(w, STAGES[0]);
  let aim = 0, ballsLost = 0, brickHits = 0, paddleHits = 0, maxSubsteps = 0;
  w.emit = type => {
    if (type === 'paddle') { paddleHits++; aim = (rnd() * 2 - 1) * 0.9 * p.hw; }
    if (type === 'brick') brickHits++;
  };
  const serve = () => {
    const b = makeBall(w, BALL_SPEED * speedMult);
    b.dockOffset = (rnd() * 2 - 1) * 0.8 * p.hw;
    b.x = clamp(p.x + b.dockOffset, -w.halfW + BALL_RADIUS, w.halfW - BALL_RADIUS);
    w.balls = [b];
    launchBall(w, b);
  };
  serve();
  for (let i = 0; i < steps; i++) {
    const b = w.balls[0];
    if (b && b.vy < 0 && b.y > p.y + 2) {           // an imperfect player: heads for where the ball will land
      const t = (b.y - (p.y + p.hh + BALL_RADIUS)) / -b.vy, span = 2 * (w.halfW - BALL_RADIUS);
      let x = b.x + w.halfW - BALL_RADIUS + b.vx * t;
      x = ((x % (2 * span)) + 2 * span) % (2 * span);
      x = (x > span ? 2 * span - x : x) - (w.halfW - BALL_RADIUS);
      const target = clamp(x - aim, -paddleMaxX(w), paddleMaxX(w));
      p.x += clamp(target - p.x, -250 * dt, 250 * dt);
    }
    p.vel = (p.x - p.prevX) / dt;
    const before = w.substeps;
    stepWorld(w, dt);
    maxSubsteps = Math.max(maxSubsteps, w.substeps - before);
    if (!w.balls.length) { ballsLost++; serve(); }
    // a fresh wall of bricks, once the ball is well clear of where they appear
    if (bricksLeft(w) === 0 && w.balls[0] && w.balls[0].y < BRICK_TOP - STAGES[0].rows.length * (BRICK_H + BRICK_GAP) - 2) loadBricks(w, STAGES[0]);
  }
  return { steps, speedMult, tunnels: w.probe.tunnels, wallEscapes: w.probe.wallEscapes, brickHits, paddleHits, ballsLost, maxSubstepsPerStep: maxSubsteps, totalSubsteps: w.substeps };
}
