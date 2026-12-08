// Three.js scene, renderer, camera, bloom composer, instanced meshes, procedural textures,
// 3D sculpted pickup models, and DOM HUD / wings / banners / floating callouts.

import {
  PALETTE, formatScore,
  ARENA_HALF_W, ARENA_HALF_H, BALL_RADIUS,
  PADDLE_HALF_W, PADDLE_HALF_H, MAX_BALLS,
  BRICK_W, BRICK_H, BRICK_POOL, BARRIER_Y,
  PW_TYPES, PW_NAME, WEAPON_CD, RIGHT_CD, MID_CD,
  METEOR_TIME, CHRONO_TIME, SINK_TIME, SHRINK_TIME, FRENZY_TIME,
  SYNERGY, COMBO_WINDOW, comboTier,
  clamp, damp, mixColor, cssColor,
} from './config.js';
import { STAGES } from './stages.js';
import { launchAngle } from './physics.js';

// A 5x7 bitmap arcade font. Each glyph: its character, then 7 rows as base-32 digits of 5 bits.
const PIXEL_FONT = Object.fromEntries('Aehhvhhh Buhhuhhu Cehggghe Duhhhhhu Evgguggv Fvgguggg Gehgnhhf Hhhhvhhh Ie44444e J72222ic Khikokih Lggggggv Mhrllhhh Nhhpljhh Oehhhhhe Puhhuggg Qehhhlid Ruhhukih Sfgge11u Tv444444 Uhhhhhhe Vhhhhha4 Whhhllla Xhha4ahh Yhha4444 Zv1248gv 0ehjlphe 14c4444e 2eh1248v 3v2421he 426aiv22 5vgu11he 668guhhe 7v124888 8ehhehhe 9ehhf12c !4444404 -000v000 —000v000 ·0004000 /11248gg ×0ha4ah0 :0400040'.split(' ').map(g => [[...g][0], [...g.slice([...g][0].length)].map(d => parseInt(d, 32))]));

// Draws el's text as crisp pixel blocks; the text itself stays in the element for tests and screen readers.
export function pixelize(el) {
  const raw = el.textContent, text = raw.toUpperCase();
  let d = '', x = 0;
  for (const ch of text) {
    const rows = PIXEL_FONT[ch];
    if (rows) rows.forEach((bits, y) => { for (let b = 0; b < 5; b++) if (bits & (16 >> b)) d += `M${x + b} ${y}h1v1h-1z`; });
    x += 6;
  }
  const w = Math.max(1, x - 1);
  el.innerHTML = `<span class="px-text"></span><svg class="px" aria-hidden="true" viewBox="0 0 ${w} 7" style="width:${(w / 7).toFixed(3)}em" shape-rendering="crispEdges"><path fill="currentColor" d="${d}"/></svg>`;
  el.firstChild.textContent = raw;
}

export function createRendererCore(env) {
  const { THREE, document } = env;

  // Without WebGL nothing can draw, so say so in the window rather than show a title screen that never starts.
  let renderer;
  try {
    renderer = new THREE.WebGLRenderer({ antialias: false, powerPreference: 'high-performance' });   // it renders through the bloom composer's targets, where canvas MSAA never applies
  } catch (error) {
    for (const screen of document.querySelectorAll('.screen, #hud')) screen.remove();
    document.body.insertAdjacentHTML('beforeend', '<div class="screen show"><div><h1>NO 3D</h1><p>This game needs WebGL, and the browser could not start it on this computer.</p><p class="dim"></p></div></div>');
    document.querySelector('.screen .dim').textContent = error.message;
    throw error;
  }

  // HiDPI past 1.5x (1.25x on big screens) costs fill rate the eye can't see
  const pixelRatio = () => Math.min(env.devicePixelRatio, env.innerWidth * env.devicePixelRatio > 2600 ? 1.25 : 1.5);
  renderer.setPixelRatio(pixelRatio());
  renderer.setSize(env.innerWidth, env.innerHeight);
  renderer.outputColorSpace = THREE.SRGBColorSpace;
  renderer.shadowMap.enabled = false;            // a second pass over every caster each frame; bevels and glow carry the depth
  document.body.prepend(renderer.domElement);

  const scene = new THREE.Scene();
  scene.background = new THREE.Color(PALETTE.background);
  scene.fog = new THREE.Fog(PALETTE.background, 30, 70);

  const camera = new THREE.PerspectiveCamera(42, env.innerWidth / env.innerHeight, 0.1, 200);

  // Lit this way, a MeshStandardMaterial shows close to its PALETTE colour.
  scene.add(new THREE.HemisphereLight('#ffffff', PALETTE.background, 0.9));
  const sun = new THREE.DirectionalLight('#ffffff', 1.5);
  sun.position.set(6, 15, 8);
  scene.add(sun);

  // Aim the camera down at a width × depth area around target, tilted from the horizontal, and back it
  // off until all four corners of the area are inside the window with a margin. Call it from resized().
  function fitCamera(width, depth, { tilt = 0.9, target = [0, 0, 0], margin = 0.9 } = {}) {
    const corners = [[-1, -1], [1, -1], [-1, 1], [1, 1]].map(([x, z]) => new THREE.Vector3(target[0] + x * width / 2, target[1], target[2] + z * depth / 2));
    const place = distance => {
      camera.position.set(target[0], target[1] + distance * Math.sin(tilt), target[2] + distance * Math.cos(tilt));
      camera.lookAt(...target);
      camera.updateMatrixWorld();
    };
    const fits = () => corners.every(corner => {
      if (corner.clone().applyMatrix4(camera.matrixWorldInverse).z >= 0) return false;   // behind the camera
      const p = corner.clone().project(camera);
      return Math.abs(p.x) <= margin && Math.abs(p.y) <= margin;
    });
    let near = 0.5, far = 1000;
    for (let i = 0; i < 40; i++) {
      const distance = (near + far) / 2;
      place(distance);
      if (fits()) far = distance; else near = distance;
    }
    place(far);
  }

  let onResize = null;
  env.addEventListener('resize', () => {
    camera.aspect = env.innerWidth / env.innerHeight;
    camera.updateProjectionMatrix();
    renderer.setSize(env.innerWidth, env.innerHeight);
    if (typeof onResize === 'function') onResize();
  });

  return {
    renderer,
    canvas: renderer.domElement,
    scene,
    camera,
    sun,
    fitCamera,
    pixelRatio,
    setOnResize(fn) { onResize = fn; },
  };
}

export function createRender({ env, core, world, vfx, input, capsules, missiles, g, rand = Math.random, multiplier }) {
  const { THREE, document } = env;
  const { renderer, canvas, scene, camera, fitCamera, pixelRatio } = core;
  const $ = id => document.getElementById(id);
  const paddle = world.paddle;
  const FX = vfx.FX;
  const rr = vfx.rr;
  const mix = (a, b, t) => mixColor(THREE, a, b, t);
  const css = c => cssColor(THREE, c);
  const _dummy = new THREE.Object3D(), _c = new THREE.Color();

  let composer = null;
  let paddleMesh, brickMeshes = [], brickBuckets = {}, brickColors, _brickLayout = null;
  let ballInst, haloInst, aimInst, laserInst, orbInst;
  let floorMat, wingMeshes = [], turretMeshes = [], podMeshes = [], coreStrip, barrierMeshes = [];
  let portalMeshes = [], bumperMeshes = [], railMeshes = [], bossGroup, bossCore, bossRings = [], bossTwin, brickTex = {};
  let pickupModels = [], missileInst, pelletInst, wellMesh;
  const pills = {};

  function canvasTex(w, h, paint) {
    const c = document.createElement('canvas');
    c.width = w; c.height = h;
    paint(c.getContext('2d'), w, h);
    const t = new THREE.CanvasTexture(c);
    t.colorSpace = THREE.SRGBColorSpace;
    t.anisotropy = 4;
    return t;
  }

  // grayscale brick face: crisp dark outline, bevel highlight, inset panel; tinted by the material colour
  function brickFace(ctx, w, h, extra) {
    ctx.fillStyle = '#d8d8d8'; ctx.fillRect(0, 0, w, h);
    ctx.fillStyle = '#ffffff'; ctx.fillRect(4, 4, w - 8, 8);
    ctx.fillStyle = '#9a9a9a'; ctx.fillRect(4, h - 12, w - 8, 8);
    ctx.fillStyle = '#ebebeb'; ctx.fillRect(12, 14, w - 24, h - 28);
    ctx.strokeStyle = '#1a1a1a'; ctx.lineWidth = 5; ctx.strokeRect(2.5, 2.5, w - 5, h - 5);
    extra?.(ctx, w, h);
  }

  function brickColor(br) {
    if (br.type === 'standard') return brickColors.row[br.row % brickColors.row.length];
    return brickColors[br.type];
  }

  // Pools of identical small things (balls, halos, aim dots, lasers, orbs) are one InstancedMesh each, refilled every frame.
  function instPool(geo, mat, n) {
    const m = new THREE.InstancedMesh(geo, mat, n);
    m.instanceMatrix.setUsage(THREE.DynamicDrawUsage); m.count = 0; m.frustumCulled = false; scene.add(m); return m;
  }
  // re-upload a refilled pool only if it holds something now or did last frame
  function uploadPool(...pools) { for (const m of pools) { if (m.count || m._had) m.instanceMatrix.needsUpdate = true; m._had = m.count; } }
  function putInst(m, x, y, z, s = 1) {
    _dummy.position.set(x, y, z); _dummy.rotation.set(0, 0, 0); _dummy.scale.setScalar(s); _dummy.updateMatrix();
    m.setMatrixAt(m.count++, _dummy.matrix);
    _dummy.position.set(0, 0, 0); _dummy.rotation.set(0, 0, 0); _dummy.scale.setScalar(1);
  }

  // ---- pickups: sculpted, animated models that show what they do. Every geometry and material is made once here;
  // each of the 4 capsule slots owns one model per type, and animating them allocates nothing. ----
  function buildPickups() {
    const P = PALETTE, PI = Math.PI;
    const G = {
      box: new THREE.BoxGeometry(1, 1, 1), ball: new THREE.SphereGeometry(0.5, 14, 10), cone: new THREE.ConeGeometry(0.5, 1, 10), ring: new THREE.TorusGeometry(0.5, 0.06, 8, 28),
      arc: new THREE.TorusGeometry(0.5, 0.1, 8, 20, PI), octa: new THREE.OctahedronGeometry(0.5, 0), cyl: new THREE.CylinderGeometry(0.5, 0.5, 1, 12), pill: new THREE.CapsuleGeometry(0.5, 1.6, 4, 12).rotateZ(PI / 2),
    };
    const zig = new THREE.Shape();
    [[0.12, 0.6], [-0.32, -0.06], [-0.04, -0.06], [-0.16, -0.6], [0.32, 0.1], [0.04, 0.1]].forEach(([x, y], i) => i ? zig.lineTo(x, y) : zig.moveTo(x, y));
    G.bolt = new THREE.ExtrudeGeometry(zig, { depth: 0.16, bevelEnabled: false }).translate(0, 0, -0.08);
    const mats = new Map();
    const M = (c, glow = 1) => {
      const key = css(c) + glow;
      if (!mats.has(key)) mats.set(key, new THREE.MeshStandardMaterial({ color: c, emissive: c, emissiveIntensity: 0.95 * glow, roughness: 0.3, metalness: 0.3, flatShading: true }));
      return mats.get(key);
    };
    const white = mix(P.foreground, P.cyan, 0.15), steel = mix(P.muted, P.foreground, 0.5), dark = mix(P.background, P.red, 0.22), crimson = mix(P.red, P.background, 0.2);
    const gold = mix(P.yellow, P.orange, 0.35), teal = mix(P.green, P.cyan, 0.5), ice = mix(P.blue, P.foreground, 0.45);
    const part = (grp, geo, mat, x = 0, y = 0, sx = 1, sy = sx, sz = sx, rz = 0) => { const m = new THREE.Mesh(geo, mat); m.position.set(x, y, 0); m.scale.set(sx, sy, sz); m.rotation.z = rz; grp.add(m); return m; };
    // the shared look of danger: a dark core, a ring of crimson spikes that spins, a red warning ring that pulses
    const hazard = grp => {
      part(grp, G.ball, M(dark, 0.25), 0, 0, 0.56);
      const spikes = new THREE.Group(); grp.add(spikes);
      for (let i = 0; i < 6; i++) { const a = i / 6 * PI * 2; part(spikes, G.cone, M(crimson, 1.3), Math.cos(a) * 0.42, Math.sin(a) * 0.42, 0.16, 0.34, 0.16, a - PI / 2); }
      const ring = part(grp, G.ring, M(P.red, 1.6), 0, 0, 1.25);
      return t => { spikes.rotation.z = t * 3; ring.scale.setScalar(1.15 + 0.2 * Math.sin(t * 9)); };
    };
    const MAKE = {
      E(grp) {            // a double-ended arrow that stretches outward
        part(grp, G.box, M(P.cyan), 0, 0, 0.56, 0.16, 0.16);
        part(grp, G.cone, M(white), -0.44, 0, 0.34, 0.34, 0.34, PI / 2); part(grp, G.cone, M(white), 0.44, 0, 0.34, 0.34, 0.34, -PI / 2);
        return t => { grp.scale.x = 1 + 0.32 * (0.5 + 0.5 * Math.sin(t * 6)); };
      },
      L(grp) {            // a twin-barrel blaster with glowing tips
        part(grp, G.box, M(steel, 0.3), 0, -0.3, 0.62, 0.2, 0.24);
        const tips = [-0.17, 0.17].map(x => { part(grp, G.cyl, M(steel, 0.3), x, 0.05, 0.15, 0.6, 0.15); return part(grp, G.ball, M(P.red, 1.8), x, 0.4, 0.22); });
        return t => { tips[0].scale.setScalar(0.2 + 0.08 * Math.sin(t * 12)); tips[1].scale.setScalar(0.2 + 0.08 * Math.cos(t * 12)); };
      },
      H(grp) {            // a finned rocket spinning on its axis
        part(grp, G.cyl, M(P.orange), 0, 0, 0.22, 0.58, 0.22); part(grp, G.cone, M(white), 0, 0.45, 0.22, 0.32, 0.22);
        part(grp, G.box, M(P.red), 0, -0.26, 0.56, 0.2, 0.05); part(grp, G.box, M(P.red), 0, -0.26, 0.05, 0.2, 0.56);
        const flame = part(grp, G.cone, M(P.yellow, 1.8), 0, -0.48, 0.16, 0.3, 0.16, PI);
        grp.rotation.z = -0.5;
        return t => { grp.rotation.y = t * 5; flame.scale.y = 0.24 + 0.14 * Math.sin(t * 30); };
      },
      K(grp) {            // a three-prong starburst blaster
        part(grp, G.ball, M(steel, 0.3), 0, -0.3, 0.3);
        const prongs = [-0.65, 0, 0.65].map(a => part(grp, G.cone, M(P.yellow, 1.5), Math.sin(a) * 0.3, -0.3 + Math.cos(a) * 0.3, 0.2, 0.56, 0.2, -a));
        return t => { prongs.forEach((m, i) => { m.scale.y = 0.5 + 0.16 * Math.sin(t * 9 + i * 2); }); };
      },
      M(grp) {            // three orbs circling each other
        const orbs = [P.cyan, white, P.cyan].map(c => part(grp, G.ball, M(c, 1.4), 0, 0, 0.3));
        return t => { orbs.forEach((m, i) => { const a = t * 4 + i * PI * 2 / 3; m.position.set(Math.cos(a) * 0.3, Math.sin(a) * 0.3, Math.sin(a * 2) * 0.12); }); };
      },
      N(grp) {            // a spiked star core with an expanding ring
        const a = part(grp, G.octa, M(P.orange, 1.6), 0, 0, 0.62), b = part(grp, G.octa, M(P.yellow, 1.6), 0, 0, 0.62, 0.62, 0.62, PI / 4);
        const ring = part(grp, G.ring, M(P.red, 1.5), 0, 0, 1);
        return t => { const k = 1 + 0.16 * Math.sin(t * 10); a.scale.setScalar(0.62 * k); b.scale.setScalar(0.62 / k); a.rotation.y = t * 2; ring.scale.setScalar(0.5 + ((t * 1.3) % 1) * 0.95); };
      },
      W(grp) {            // a toothed saw ring
        part(grp, G.ring, M(P.orange, 1.5), 0, 0, 0.72); part(grp, G.ball, M(P.yellow, 1.6), 0, 0, 0.2);
        for (let i = 0; i < 8; i++) { const a = i / 8 * PI * 2; part(grp, G.cone, M(mix(P.orange, P.red, 0.5), 1.4), Math.cos(a) * 0.44, Math.sin(a) * 0.44, 0.15, 0.3, 0.15, a - PI / 2 - 0.7); }
        return t => { grp.rotation.z = -t * 9; };
      },
      B(grp) {            // a dense orb inside tilted gravity rings
        part(grp, G.ball, M(P.magenta, 1.2), 0, 0, 0.46);
        const r1 = part(grp, G.ring, M(white, 1.2), 0, 0, 0.95), r2 = part(grp, G.ring, M(P.magenta, 1.6), 0, 0, 0.72);
        return t => { r1.rotation.set(1.1, t * 3, 0); r2.rotation.set(t * 4, 0.6, 0); };
      },
      Z(grp) {            // a crackling bolt
        const bolt = part(grp, G.bolt, M(mix(P.cyan, P.foreground, 0.5), 1.9));
        return t => { bolt.rotation.z = Math.sin(t * 23) * 0.22; bolt.scale.setScalar(Math.sin(t * 37) > 0.3 ? 1.18 : 1); };
      },
      S(grp) {            // an hourglass inside clockwork rings
        part(grp, G.cone, M(ice, 1.3), 0, 0.2, 0.4, 0.4, 0.4, PI); part(grp, G.cone, M(ice, 1.3), 0, -0.2, 0.4, 0.4, 0.4);
        const r1 = part(grp, G.ring, M(white, 1.2), 0, 0, 1.05), r2 = part(grp, G.ring, M(P.blue, 1.4), 0, 0, 0.85);
        return t => { r1.rotation.z = t * 2; r1.rotation.x = 0.5; r2.rotation.y = t * 3; };
      },
      A(grp) {            // a curved shield arc
        const a = part(grp, G.arc, M(P.green, 1.5), 0, -0.2, 1.05), b = part(grp, G.arc, M(white, 1), 0, -0.2, 0.62);
        return t => { const k = 1 + 0.13 * Math.sin(t * 6); a.scale.setScalar(1.05 * k); b.scale.setScalar(0.62 / k); };
      },
      C(grp) {            // a magnetic clamp closing on a ball
        part(grp, G.arc, M(teal, 1.3), 0, 0, 0.8, 0.8, 0.8, PI);
        part(grp, G.box, M(P.red, 1.2), -0.4, 0.14, 0.2, 0.26, 0.2); part(grp, G.box, M(white, 1.2), 0.4, 0.14, 0.2, 0.26, 0.2);
        const ball = part(grp, G.ball, M(white, 1.3), 0, 0.3, 0.2);
        return t => { ball.position.y = 0.42 - 0.3 * Math.abs(Math.sin(t * 4)); grp.scale.x = 1 - 0.1 * Math.abs(Math.sin(t * 4)); };
      },
      '+'(grp) {          // a mini paddle with a spare ball bouncing on it
        part(grp, G.pill, M(P.accent, 1.1), 0, -0.24, 0.27, 0.2, 0.2); part(grp, G.box, M(P.cyan, 1.6), 0, -0.14, 0.4, 0.05, 0.1);
        const ball = part(grp, G.ball, M(P.green, 1.7), 0, 0.2, 0.3);
        return t => { ball.position.y = 0.1 + 0.32 * Math.abs(Math.sin(t * 5)); };
      },
      D(grp) {            // danger: spikes crushing inward
        const base = hazard(grp);
        const jaws = [-1, 1].map(s => part(grp, G.cone, M(P.yellow, 1.5), s * 0.6, 0, 0.3, 0.42, 0.3, s * PI / 2));
        return t => { base(t); const k = 0.62 - 0.24 * Math.abs(Math.sin(t * 6)); jaws[0].position.x = -k; jaws[1].position.x = k; };
      },
      G(grp) {            // danger: a flashing glitch diamond
        const base = hazard(grp);
        const d = part(grp, G.octa, M(P.red, 1.9), 0, 0, 0.42, 0.7, 0.42);
        return t => { base(t); d.scale.set(Math.sin(t * 31) > 0 ? 0.42 : 0.3, 0.7, 0.42); d.position.x = Math.sin(t * 47) > 0.6 ? 0.08 : 0; };
      },
      V(grp) {            // danger: a dark vortex dragging downward
        const base = hazard(grp);
        const halo = part(grp, G.ring, M(P.magenta, 1.4), 0, 0, 0.8), arrow = part(grp, G.cone, M(P.red, 1.7), 0, -0.6, 0.26, 0.3, 0.26, PI);
        return t => { base(t); halo.scale.setScalar(1 - ((t * 1.5) % 1) * 0.6); arrow.position.y = -0.5 - 0.16 * ((t * 2) % 1); };
      },
      F(grp) {            // risk and reward: a golden double diamond
        const a = part(grp, G.octa, M(gold, 1.7), -0.2, 0, 0.36, 0.6, 0.36), b = part(grp, G.octa, M(P.yellow, 1.7), 0.2, 0, 0.36, 0.6, 0.36);
        part(grp, G.ring, M(gold, 1.2), 0, 0, 1.15);
        return t => { a.rotation.y = t * 5; b.rotation.y = -t * 5; grp.rotation.z = Math.sin(t * 3) * 0.3; };
      },
    };
    for (let slot = 0; slot < capsules.length; slot++) {
      const set = {};
      for (const type of PW_TYPES) {
        const root = new THREE.Group(), body = new THREE.Group();
        body.rotation.x = -1.05;                           // the model's face tilts up toward the camera
        body.scale.setScalar(1.15);
        root.add(body);
        const grp = new THREE.Group(); body.add(grp);
        root.userData.anim = MAKE[type](grp);
        root.updateMatrixWorld(true);
        set[type] = root;
      }
      pickupModels.push(set);
    }
  }

  // Floating arcade callouts: a fixed pool of 12, placed by projecting the world point to the screen.
  const POPS = 12, _pops = [], _pv = new THREE.Vector3();
  let _popCursor = 0;

  function popup(x, y, text, color = FX.paddle, big = false) {
    const p = _pops[_popCursor]; _popCursor = (_popCursor + 1) % POPS;
    if (!p) return;
    _pv.set(x, 0.6, -y).project(camera);
    p.x = (_pv.x * 0.5 + 0.5) * env.innerWidth; p.y = (0.5 - _pv.y * 0.5) * env.innerHeight;
    const lineH = (big ? 40 : 24) * (env.innerWidth < 600 ? 0.8 : 1);
    for (let tries = 0; tries < 8; tries++) {             // stagger: never stack on a popup still on screen
      const hit = _pops.find(o => o !== p && !o.el.hidden && o.t < o.life * 0.85 && Math.abs(o.x - p.x) < (big || o.el.classList.contains('big') ? 260 : 90) && Math.abs(o.y - 70 * o.t / o.life - p.y) < lineH);
      if (!hit) break;
      p.y = hit.y - 70 * hit.t / hit.life - lineH;
    }
    p.t = 0; p.life = big ? 1.3 : 0.9;
    if (p.text !== text) { p.text = text; p.el.textContent = text; }
    const c = css(color);
    if (p.color !== c) { p.color = c; p.el.style.setProperty('--pc', c); }
    p.el.classList.toggle('big', big);
    p.el.hidden = false;
  }

  // A bold floating callout over the lower arena, and a flash-and-pop on the HUD element that just changed.
  function callout(text, color, y = -4.6) { popup(0, y, text, color, true); }
  function attract(id, color) {
    const el = typeof id === 'string' ? $(id) : id;
    if (!el?.animate) return;
    const c = css(color);
    el.animate([
      { transform: 'scale(1)', boxShadow: `0 0 0 0 ${c}00`, backgroundColor: `${c}00` },
      { transform: 'scale(1.12)', boxShadow: `0 0 26px 6px ${c}`, backgroundColor: `${c}77`, offset: 0.22 },
      { transform: 'scale(1)', boxShadow: `0 0 0 0 ${c}00`, backgroundColor: `${c}00` },
    ], { duration: 750, easing: 'ease-out' });
  }

  function drawPopups(dt) {
    for (const p of _pops) {
      if (p.el.hidden) continue;
      p.t += dt;
      if (p.t >= p.life || g.state !== 'playing') { p.el.hidden = true; continue; }
      const k = p.t / p.life, s = 1 + 0.35 * Math.max(0, 1 - k * 6);
      p.el.style.transform = `translate(${p.x.toFixed(1)}px, ${(p.y - 70 * k).toFixed(1)}px) translate(-50%, -50%) scale(${s.toFixed(3)})`;
      p.el.style.opacity = (k < 0.7 ? 1 : 1 - (k - 0.7) / 0.3).toFixed(3);
    }
  }

  function build() {
    const W = ARENA_HALF_W, H = ARENA_HALF_H;
    const rowColors = [PALETTE.red, PALETTE.orange, PALETTE.yellow, PALETTE.green, PALETTE.cyan, PALETTE.blue, PALETTE.magenta, PALETTE.accent];
    vfx.initColors();

    const outer = new THREE.Mesh(new THREE.PlaneGeometry(200, 200), new THREE.MeshBasicMaterial({ color: PALETTE.background }));
    outer.rotation.x = -Math.PI / 2;
    outer.position.y = -0.02;
    scene.add(outer);
    // procedural grid floor with an Arch chevron inlay
    const floorTex = canvasTex(512, 704, (ctx, w, h) => {
      ctx.fillStyle = css(mix(PALETTE.background, PALETTE.muted, 0.25)); ctx.fillRect(0, 0, w, h);
      ctx.strokeStyle = css(mix(PALETTE.background, PALETTE.muted, 0.55)); ctx.lineWidth = 1.5;
      for (let x = 0; x <= w; x += w / 16) { ctx.beginPath(); ctx.moveTo(x, 0); ctx.lineTo(x, h); ctx.stroke(); }
      for (let y = 0; y <= h; y += w / 16) { ctx.beginPath(); ctx.moveTo(0, y); ctx.lineTo(w, y); ctx.stroke(); }
      ctx.strokeStyle = css(mix(PALETTE.background, PALETTE.accent, 0.14)); ctx.lineWidth = 14; ctx.lineJoin = 'miter';
      for (const off of [0, 60]) { ctx.beginPath(); ctx.moveTo(w * 0.22, h * 0.62 + off); ctx.lineTo(w / 2, h * 0.4 + off); ctx.lineTo(w * 0.78, h * 0.62 + off); ctx.stroke(); }
    });
    floorMat = new THREE.MeshBasicMaterial({ map: floorTex });
    const floor = new THREE.Mesh(new THREE.PlaneGeometry(W * 2, H * 2 + 2), floorMat);
    floor.rotation.x = -Math.PI / 2;
    floor.position.z = -1;
    scene.add(floor);

    // beveled architectural frame
    const wallMat = new THREE.MeshStandardMaterial({ color: mix(PALETTE.muted, PALETTE.foreground, 0.25), roughness: 0.35, metalness: 0.35 });
    const capMat = new THREE.MeshStandardMaterial({ color: mix(PALETTE.muted, PALETTE.foreground, 0.45), roughness: 0.3, metalness: 0.4 });
    const rimMat = new THREE.MeshStandardMaterial({ color: PALETTE.accent, emissive: PALETTE.accent, emissiveIntensity: 0.9 });
    // the frame is three instanced draws: wall bodies, caps and ribs, glowing rims
    const box = new THREE.BoxGeometry(1, 1, 1), boxes = (mat, list) => {
      const m = new THREE.InstancedMesh(box, mat, list.length);
      list.forEach(([x, y, z, sx, sy, sz], i) => { _dummy.position.set(x, y, z); _dummy.rotation.set(0, 0, 0); _dummy.scale.set(sx, sy, sz); _dummy.updateMatrix(); m.setMatrixAt(i, _dummy.matrix); });
      _dummy.position.set(0, 0, 0); _dummy.rotation.set(0, 0, 0); _dummy.scale.set(1, 1, 1);
      m.matrixAutoUpdate = false; scene.add(m); return m;
    };
    const walls = [[0, 0.35, -(H + 0.25), W * 2 + 1, 0.7, 0.5]], caps = [[0, 0.77, -(H + 0.3), W * 2 + 1.4, 0.14, 0.7]], rims = [];
    for (const s of [-1, 1]) {
      walls.push([s * (W + 0.25), 0.35, -0.25, 0.5, 0.7, H * 2 + 2.5]);
      caps.push([s * (W + 0.3), 0.77, -0.25, 0.7, 0.14, H * 2 + 2.7]);
      rims.push([s * W, 0.86, -0.25, 0.08, 0.06, H * 2 + 2.5]);
      for (let z = -H; z <= H; z += 3) caps.push([s * (W + 0.28), 0.3, z, 0.62, 0.5, 0.16]);
    }
    boxes(wallMat, walls); boxes(capMat, caps); boxes(rimMat, rims);

    // sculpted Vaus paddle: capsule hull, glowing core strip, thruster pods, wings and turrets
    const paddleMat = new THREE.MeshStandardMaterial({ color: mix(PALETTE.accent, PALETTE.foreground, 0.1), emissive: PALETTE.accent, emissiveIntensity: 0.35, roughness: 0.25, metalness: 0.35 });
    paddleMesh = new THREE.Mesh(new THREE.CapsuleGeometry(PADDLE_HALF_H, 2 * (PADDLE_HALF_W - PADDLE_HALF_H), 6, 20), paddleMat);
    paddleMesh.rotation.z = Math.PI / 2;
    paddleMesh.castShadow = true;
    const paddleGroup = new THREE.Group();
    paddleGroup.add(paddleMesh);
    paddleMesh.position.y = PADDLE_HALF_H;
    coreStrip = new THREE.Mesh(new THREE.BoxGeometry(2 * PADDLE_HALF_W - 0.7, 0.08, 0.2), new THREE.MeshStandardMaterial({ color: PALETTE.cyan, emissive: PALETTE.cyan, emissiveIntensity: 1.6 }));
    coreStrip.position.set(0, PADDLE_HALF_H * 2 + 0.01, 0);
    paddleGroup.add(coreStrip);
    scene.add(paddleGroup);
    paddleMesh.userData.group = paddleGroup;
    const rig = new THREE.Group();                         // unscaled parts that ride at the paddle's ends
    scene.add(rig);
    paddleMesh.userData.rig = rig;
    const podMat = new THREE.MeshStandardMaterial({ color: mix(PALETTE.muted, PALETTE.foreground, 0.4), metalness: 0.6, roughness: 0.3, emissive: PALETTE.orange, emissiveIntensity: 0.25 });
    const podGeo = new THREE.CylinderGeometry(0.14, 0.18, 0.4, 10).rotateX(Math.PI / 2);
    for (const s of [-1, 1]) { const m = new THREE.Mesh(podGeo, podMat); m.userData.side = s; m.castShadow = true; rig.add(m); podMeshes.push(m); }
    const wingMat = new THREE.MeshStandardMaterial({ color: PALETTE.blue, emissive: PALETTE.blue, emissiveIntensity: 0.8, metalness: 0.3, roughness: 0.3 });
    const wingGeo = new THREE.BoxGeometry(0.16, 0.22, 0.46);
    for (let i = 0; i < 3; i++) for (const s of [-1, 1]) { const m = new THREE.Mesh(wingGeo, wingMat); m.userData = { side: s, i }; m.visible = false; rig.add(m); wingMeshes.push(m); }
    const turretMat = new THREE.MeshStandardMaterial({ color: mix(PALETTE.muted, PALETTE.foreground, 0.5), metalness: 0.7, roughness: 0.25, emissive: PALETTE.red, emissiveIntensity: 0.6 });
    const turretGeo = new THREE.CylinderGeometry(0.06, 0.1, 0.55, 8).rotateX(Math.PI / 2);
    for (const k of [-0.78, 0.78, 0]) { const m = new THREE.Mesh(turretGeo, turretMat); m.userData.k = k; m.visible = false; rig.add(m); turretMeshes.push(m); }
    const aimMat = new THREE.MeshBasicMaterial({ color: FX.pw.C, transparent: true, opacity: 0.85 });
    const aimGeo = new THREE.SphereGeometry(0.07, 8, 6);
    aimInst = instPool(aimGeo, aimMat, 10);

    // balls and their pierce/zap aura
    const ballGeo = new THREE.SphereGeometry(BALL_RADIUS, 20, 14);
    const ballMat = new THREE.MeshStandardMaterial({ color: PALETTE.foreground, emissive: PALETTE.cyan, emissiveIntensity: 0.8, roughness: 0.2 });
    const haloMat = new THREE.MeshBasicMaterial({ color: FX.pierce, transparent: true, opacity: 0.45, depthWrite: false, blending: THREE.AdditiveBlending });
    const haloGeo = new THREE.SphereGeometry(BALL_RADIUS * 1.7, 16, 12);
    ballInst = instPool(ballGeo, ballMat, MAX_BALLS);
    haloInst = instPool(haloGeo, haloMat, MAX_BALLS);

    brickColors = {
      row: rowColors.map(c => new THREE.Color(c)),
      armored: mix(PALETTE.foreground, PALETTE.muted, 0.35), heavy: mix(PALETTE.foreground, PALETTE.muted, 0.55),
      gold: new THREE.Color(PALETTE.yellow), explosive: new THREE.Color(PALETTE.red),
      generator: new THREE.Color(PALETTE.blue), regen: new THREE.Color(PALETTE.green),
      plate: mix(PALETTE.foreground, PALETTE.magenta, 0.45), boss: new THREE.Color(PALETTE.red),
      prism: mix(PALETTE.cyan, PALETTE.foreground, 0.45), phase: new THREE.Color(PALETTE.magenta), gate: new THREE.Color(PALETTE.red),
    };
    // brick faces, crack stages and the ornate chamfered gold, drawn once
    brickTex.standard = canvasTex(128, 48, (ctx, w, h) => brickFace(ctx, w, h));
    const crack = n => (ctx, w, h) => {
      ctx.fillStyle = '#b4b4b4'; for (const x of [10, w - 14]) for (const y of [10, h - 14]) ctx.fillRect(x, y, 4, 4);   // rivets
      ctx.strokeStyle = '#111111'; ctx.lineWidth = 2.5;
      const lines = [[[30, 4], [44, 20], [38, 30], [52, 44]], [[90, 4], [82, 18], [96, 28], [88, 44]], [[60, 24], [74, 20], [80, 30]], [[14, 24], [26, 30], [20, 40]]];
      for (const l of lines.slice(0, n * 2)) { ctx.beginPath(); ctx.moveTo(...l[0]); for (const p of l.slice(1)) ctx.lineTo(...p); ctx.stroke(); }
    };
    brickTex.armor = [0, 1, 2].map(n => canvasTex(128, 48, (ctx, w, h) => brickFace(ctx, w, h, crack(n))));
    brickTex.gold = canvasTex(128, 48, (ctx, w, h) => {
      const grd = ctx.createLinearGradient(0, 0, 0, h);
      grd.addColorStop(0, '#ffffff'); grd.addColorStop(0.45, '#cfcfcf'); grd.addColorStop(0.55, '#8c8c8c'); grd.addColorStop(1, '#e6e6e6');
      ctx.fillStyle = grd; ctx.fillRect(0, 0, w, h);
      ctx.fillStyle = '#5a5a5a'; ctx.beginPath(); ctx.moveTo(0, 0); ctx.lineTo(10, 0); ctx.lineTo(0, 10); ctx.fill(); ctx.beginPath(); ctx.moveTo(w, h); ctx.lineTo(w - 10, h); ctx.lineTo(w, h - 10); ctx.fill();
      ctx.strokeStyle = '#3c3c3c'; ctx.lineWidth = 2; ctx.strokeRect(8, 8, w - 16, h - 16);
      ctx.fillStyle = '#ffffff'; ctx.strokeStyle = '#3c3c3c';
      for (const x of [w / 2 - 34, w / 2, w / 2 + 34]) { ctx.beginPath(); ctx.moveTo(x, 14); ctx.lineTo(x + 9, h / 2); ctx.lineTo(x, h - 14); ctx.lineTo(x - 9, h / 2); ctx.closePath(); ctx.fill(); ctx.stroke(); }
      ctx.strokeStyle = '#141414'; ctx.lineWidth = 4; ctx.strokeRect(2, 2, w - 4, h - 4);
    });
    brickTex.explosive = canvasTex(128, 48, (ctx, w, h) => brickFace(ctx, w, h, c2 => {
      c2.save(); c2.beginPath(); c2.rect(12, 14, w - 24, h - 28); c2.clip(); c2.fillStyle = '#2a2a2a';
      for (let x = -20; x < w; x += 18) { c2.beginPath(); c2.moveTo(x, h); c2.lineTo(x + 9, h); c2.lineTo(x + 29, 0); c2.lineTo(x + 20, 0); c2.fill(); }
      c2.restore();
    }));
    brickTex.generator = canvasTex(128, 48, (ctx, w, h) => brickFace(ctx, w, h, c2 => {
      c2.strokeStyle = '#ffffff'; c2.lineWidth = 3; for (const r of [6, 12, 18]) { c2.beginPath(); c2.arc(w / 2, h / 2, r, 0, Math.PI * 2); c2.stroke(); }
      c2.fillStyle = '#ffffff'; c2.beginPath(); c2.arc(w / 2, h / 2, 4, 0, Math.PI * 2); c2.fill();
    }));
    brickTex.regen = canvasTex(128, 48, (ctx, w, h) => brickFace(ctx, w, h, c2 => {
      c2.strokeStyle = '#3a3a3a'; c2.lineWidth = 2;
      for (let x = 18; x < w - 12; x += 16) for (let y = 18; y < h - 14; y += 12) { c2.beginPath(); for (let k = 0; k < 6; k++) { const a = k * Math.PI / 3; c2.lineTo(x + Math.cos(a) * 5, y + Math.sin(a) * 5); } c2.closePath(); c2.stroke(); }
    }));
    brickTex.prism = canvasTex(128, 48, (ctx, w, h) => brickFace(ctx, w, h, c2 => {
      c2.fillStyle = '#ffffff'; c2.strokeStyle = '#2a2a2a'; c2.lineWidth = 3;
      c2.beginPath(); c2.moveTo(w / 2, 9); c2.lineTo(w / 2 + 20, h - 10); c2.lineTo(w / 2 - 20, h - 10); c2.closePath(); c2.fill(); c2.stroke();
      for (const [x0, x1] of [[w / 2 - 24, 14], [w / 2 + 24, w - 14]]) { c2.beginPath(); c2.moveTo(x0, h / 2); c2.lineTo(x1, h / 2); c2.stroke(); }
    }));

    // bricks: one InstancedMesh per face texture; per-instance colour, and a per-instance glow that scales the emissive
    const brickGeo = new THREE.BoxGeometry(BRICK_W, 0.5, BRICK_H);
    const buckets = { standard: brickTex.standard, armor0: brickTex.armor[0], armor1: brickTex.armor[1], armor2: brickTex.armor[2], gold: brickTex.gold, explosive: brickTex.explosive, generator: brickTex.generator, regen: brickTex.regen, prism: brickTex.prism, ghost: brickTex.standard };
    for (const [key, tex] of Object.entries(buckets)) {
      const armor = key.startsWith('armor');
      const mat = new THREE.MeshStandardMaterial({ map: tex, emissiveMap: tex, emissive: '#ffffff', metalness: key === 'gold' ? 0.45 : armor ? 0.5 : 0.1, roughness: key === 'gold' ? 0.22 : 0.45 });
      if (key === 'ghost') { mat.transparent = true; mat.opacity = 0.22; mat.depthWrite = false; }   // a phased-out tile or an open gate
      mat.onBeforeCompile = sh => {
        sh.vertexShader = sh.vertexShader.replace('void main() {', 'attribute float aGlow; varying float vGlow;\nvoid main() { vGlow = aGlow;');
        sh.fragmentShader = sh.fragmentShader.replace('void main() {', 'varying float vGlow;\nvoid main() {')
          .replace('#include <emissivemap_fragment>', '#include <emissivemap_fragment>\n  totalEmissiveRadiance *= vColor * vGlow;');
      };
      const m = new THREE.InstancedMesh(brickGeo, mat, BRICK_POOL);
      m.instanceMatrix.setUsage(THREE.DynamicDrawUsage);
      m.setColorAt(0, _c.set(PALETTE.foreground));
      m.instanceColor.setUsage(THREE.DynamicDrawUsage);
      m.geometry = brickGeo.clone();
      m.geometry.setAttribute('aGlow', new THREE.InstancedBufferAttribute(new Float32Array(BRICK_POOL), 1).setUsage(THREE.DynamicDrawUsage));
      m.count = 0; m.frustumCulled = false;
      scene.add(m);
      brickMeshes.push(m);
      brickBuckets[key] = m;
    }

    // the Monolith: faceted core, twin orbiting rings and buttress pillars
    bossGroup = new THREE.Group();
    bossCore = new THREE.Mesh(new THREE.IcosahedronGeometry(0.85, 1), new THREE.MeshStandardMaterial({ color: PALETTE.red, emissive: PALETTE.red, emissiveIntensity: 1.2, flatShading: true, metalness: 0.4, roughness: 0.3 }));
    bossCore.position.y = 0.9;
    bossGroup.add(bossCore);
    const ringMat = new THREE.MeshStandardMaterial({ color: mix(PALETTE.muted, PALETTE.foreground, 0.5), metalness: 0.7, roughness: 0.25, emissive: PALETTE.magenta, emissiveIntensity: 0.4 });
    for (const r of [1.25, 1.5]) { const m = new THREE.Mesh(new THREE.TorusGeometry(r, 0.07, 8, 48), ringMat); m.position.y = 0.9; bossGroup.add(m); bossRings.push(m); }
    const plinth = new THREE.Mesh(new THREE.CylinderGeometry(1.25, 1.45, 0.3, 8), ringMat);
    plinth.position.y = 0.15;
    bossGroup.add(plinth);
    // the Sentinel (mid-boss): two glowing cores bridged by an armored chassis, unmistakably not the Monolith
    bossTwin = new THREE.Group();
    const chassis = new THREE.Mesh(new THREE.BoxGeometry(2.6, 0.32, 0.7), ringMat);
    chassis.position.y = 0.55; bossTwin.add(chassis);
    for (const s of [-1, 1]) {
      const coreMesh = new THREE.Mesh(new THREE.OctahedronGeometry(0.55, 0), bossCore.material);
      coreMesh.position.set(s * 1.25, 1, 0); coreMesh.userData.s = s; bossTwin.add(coreMesh); bossTwin.userData[s] = coreMesh;
      const collar = new THREE.Mesh(new THREE.TorusGeometry(0.72, 0.08, 6, 6), ringMat);
      collar.position.set(s * 1.25, 1, 0); collar.rotation.x = Math.PI / 2; bossTwin.add(collar);
      const strut = new THREE.Mesh(new THREE.CylinderGeometry(0.12, 0.2, 0.9, 6), ringMat);
      strut.position.set(s * 1.25, 0.45, 0); bossTwin.add(strut);
    }
    const spine = new THREE.Mesh(new THREE.CylinderGeometry(0.1, 0.1, 2.5, 6).rotateZ(Math.PI / 2), bossCore.material);
    spine.position.y = 1; bossTwin.add(spine);
    bossTwin.visible = false; bossGroup.add(bossTwin);
    bossGroup.visible = false;
    scene.add(bossGroup);
    const orbGeo = new THREE.SphereGeometry(0.24, 14, 10), orbMat = new THREE.MeshStandardMaterial({ color: PALETTE.red, emissive: PALETTE.red, emissiveIntensity: 1.5 });
    orbInst = instPool(orbGeo, orbMat, world.orbs.length);

    // portals, bumpers, rail tracks
    const portalGeo = new THREE.TorusGeometry(0.55, 0.09, 10, 36).rotateX(Math.PI / 2), discGeo = new THREE.CircleGeometry(0.46, 3).rotateX(-Math.PI / 2);   // a spinning chevron
    for (let i = 0; i < 4; i++) {
      const col = i >> 1 ? '#ff3df0' : '#00f5ff';   // meshes 0,1 are pair 0 (cyan A and B); 2,3 are pair 1 (magenta A and B)
      const grp = new THREE.Group();
      grp.add(new THREE.Mesh(portalGeo, new THREE.MeshStandardMaterial({ color: col, emissive: col, emissiveIntensity: 1.2 })));
      const disc = new THREE.Mesh(discGeo, new THREE.MeshBasicMaterial({ color: col, transparent: true, opacity: 0.45, blending: THREE.AdditiveBlending, depthWrite: false }));
      disc.position.y = 0.02; grp.add(disc); grp.userData.disc = disc;
      grp.visible = false; scene.add(grp); portalMeshes.push(grp);
    }
    const bumpGeo = new THREE.CylinderGeometry(0.62, 0.72, 0.55, 8), bumpCapGeo = new THREE.CylinderGeometry(0.4, 0.5, 0.12, 8);
    for (let i = 0; i < 4; i++) {
      const grp = new THREE.Group();
      const body = new THREE.Mesh(bumpGeo, new THREE.MeshStandardMaterial({ color: mix(PALETTE.magenta, PALETTE.muted, 0.2), metalness: 0.5, roughness: 0.3, emissive: PALETTE.magenta, emissiveIntensity: 0.4 }));
      body.position.y = 0.27; body.castShadow = true; grp.add(body);
      const cap = new THREE.Mesh(bumpCapGeo, new THREE.MeshStandardMaterial({ color: PALETTE.foreground, emissive: PALETTE.magenta, emissiveIntensity: 1 }));
      cap.position.y = 0.6; grp.add(cap); grp.userData.cap = cap;
      grp.visible = false; scene.add(grp); bumperMeshes.push(grp);
    }
    const railMat = new THREE.MeshStandardMaterial({ color: PALETTE.cyan, emissive: PALETTE.cyan, emissiveIntensity: 0.9, transparent: true, opacity: 0.8 });
    for (let i = 0; i < 4; i++) { const m = new THREE.Mesh(new THREE.BoxGeometry(1, 0.04, 0.06), railMat); m.visible = false; scene.add(m); railMeshes.push(m); }

    // lasers, barrier
    const laserGeo = new THREE.BoxGeometry(0.09, 0.09, 0.7), laserMat = new THREE.MeshStandardMaterial({ color: PALETTE.red, emissive: PALETTE.red, emissiveIntensity: 2 });
    laserInst = instPool(laserGeo, laserMat, world.lasers.length);
    const barGeo = new THREE.BoxGeometry(W * 2, 0.07, 0.08);
    for (let i = 0; i < 3; i++) {
      const m = new THREE.Mesh(barGeo, new THREE.MeshStandardMaterial({ color: PALETTE.green, emissive: PALETTE.green, emissiveIntensity: 1.4, transparent: true, opacity: 0.9 }));
      m.position.set(0, 0.12 + i * 0.1, -BARRIER_Y + i * 0.14); m.visible = false; scene.add(m); barrierMeshes.push(m);
    }

    buildPickups();
    missileInst = instPool(new THREE.ConeGeometry(0.15, 0.62, 8).rotateX(-Math.PI / 2), new THREE.MeshStandardMaterial({ color: PALETTE.orange, emissive: PALETTE.orange, emissiveIntensity: 1.6 }), missiles.length);
    pelletInst = instPool(new THREE.OctahedronGeometry(0.17, 0), new THREE.MeshStandardMaterial({ color: PALETTE.yellow, emissive: PALETTE.yellow, emissiveIntensity: 1.8, flatShading: true }), world.lasers.length);
    wellMesh = new THREE.Group();
    const wellMat = new THREE.MeshStandardMaterial({ color: PALETTE.magenta, emissive: PALETTE.magenta, emissiveIntensity: 1.3, transparent: true, opacity: 0.85 });
    for (const r of [0.5, 1.1, 1.8]) wellMesh.add(new THREE.Mesh(new THREE.TorusGeometry(r, 0.05, 6, 40, Math.PI * 1.5).rotateX(Math.PI / 2), wellMat));
    wellMesh.visible = false; scene.add(wellMesh);

    vfx.buildPools();

    composer = new THREE.EffectComposer(renderer);
    composer.addPass(new THREE.RenderPass(scene, camera));
    // bloom is a blur: computed at a third of the canvas resolution it looks the same at a ninth of the fill cost
    const bloom = new THREE.UnrealBloomPass(new THREE.Vector2(env.innerWidth / 3, env.innerHeight / 3), 0.75, 0.45, 0.62);
    const bloomSize = bloom.setSize.bind(bloom);
    bloom.setSize = (w, h) => bloomSize(Math.max(1, Math.round(w / 3)), Math.max(1, Math.round(h / 3)));
    composer.addPass(bloom);
    composer.addPass(new THREE.OutputPass());

    // HUD stack cards: one per lasting effect and one badge per live synergy; a symbol and a colour, never a letter to memorize
    const svg = (d, fill = false) => `<svg viewBox="0 0 14 14" width="14" height="14" fill="${fill ? 'currentColor' : 'none'}" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="${d}"/></svg>`;
    const PILLS = { E: [svg('M1.5 7h11M4.5 4L1.5 7l3 3M9.5 4l3 3-3 3'), 'EXPAND'], C: [svg('M3 2.5v4.5a4 4 0 0 0 8 0V2.5'), 'CATCH'],
      W: [svg('M7 1v12M1 7h12M2.8 2.8l8.4 8.4M11.2 2.8l-8.4 8.4'), 'METEOR'], S: [svg('M7 1v12M1.8 4l10.4 6M1.8 10l10.4-6M5.5 1.8L7 3.3l1.5-1.5M5.5 12.2L7 10.7l1.5 1.5'), 'CHRONO'],
      A: [svg('M1.5 8.5h11v3h-11z', true), 'BARRIER'], V: [svg('M2 3.5h10L7 11z', true), 'SINK'], D: [svg('M3 3l8 8M11 3l-8 8'), 'SHRINK'],
      F: [svg('M1.5 5a2.3 2.3 0 1 1 4.2 1.3L1.5 11h4.8M8.5 6.5l4 4.5M12.5 6.5l-4 4.5'), 'FRENZY'] };
    SYNERGY.forEach((name, i) => { PILLS['y' + i] = [svg('M7 1.2l1.8 3.8 4.1.5-3 2.8.8 4.1L7 10.4l-3.7 2 .8-4.1-3-2.8 4.1-.5z', true), name]; });
    for (const [t, [glyph, name]] of Object.entries(PILLS)) {
      const el = document.createElement('span');
      el.className = t[0] === 'y' ? 'pill syn' : 'pill';
      el.style.setProperty('--pc', css(t[0] === 'y' ? FX.pw.F : FX.pw[t]));
      el.innerHTML = `<b>${glyph}</b><i>${name}</i><em></em><u><s></s></u>`;
      el.hidden = true;
      $('powers').append(el);
      pills[t] = { el, label: el.querySelector('em'), bar: el.querySelector('s'), text: '' };
    }
    input.setRawMouse(input.rawMouse);
    for (const h of document.querySelectorAll('.screen h1:not(#over-title)')) pixelize(h);
    for (let i = 0; i < POPS; i++) {
      const el = document.createElement('div');
      el.className = 'pop'; el.hidden = true;
      $('pops').append(el);
      _pops.push({ el, x: 0, y: 0, t: 0, life: 1, text: '', color: '' });
    }
  }

  // Wings sit just outside the arena walls, at paddle eye level; narrow screens dock them above and below.
  function placeWings() {
    const H = ARENA_HALF_H, W = ARENA_HALF_W;
    _pv.set(-(W + 0.7), 0.8, H * 0.15).project(camera); const lx = (_pv.x * 0.5 + 0.5) * env.innerWidth, wy = (0.5 - _pv.y * 0.5) * env.innerHeight;
    _pv.set(W + 0.7, 0.8, H * 0.15).project(camera); const rx = (_pv.x * 0.5 + 0.5) * env.innerWidth;
    const narrow = env.innerWidth < 880 || lx < 236 + 20 + 12;
    document.body.classList.toggle('narrow', narrow);
    const L = $('wing-l'), R = $('actions');
    if (narrow) {
      _pv.set(0, 0.8, -(H + 0.6)).project(camera); const top = (0.5 - _pv.y * 0.5) * env.innerHeight;
      _pv.set(0, 0, H + 0.8).project(camera); const bottom = (0.5 - _pv.y * 0.5) * env.innerHeight;
      L.style.top = '6px'; L.style.right = ''; L.style.maxHeight = `${Math.max(60, top - 12)}px`;
      R.style.top = `${Math.round(bottom + 6)}px`; R.style.left = '';
    } else {
      L.style.maxHeight = '';
      L.style.left = ''; L.style.right = `${Math.round(env.innerWidth - lx + 20)}px`;
      L.style.top = `${Math.round(clamp(wy - 230, 70, env.innerHeight - 520))}px`;
      R.style.left = `${Math.round(rx + 20)}px`; R.style.right = '';
      R.style.top = `${Math.round(clamp(wy - 70, 70, env.innerHeight - 260))}px`;
    }
    L.classList.add('placed'); R.classList.add('placed');
  }

  function resized() {
    input.cacheRect();
    if (renderer.getPixelRatio() !== pixelRatio()) { renderer.setPixelRatio(pixelRatio()); composer?.setPixelRatio(pixelRatio()); }
    fitCamera(ARENA_HALF_W * 2 + 1.6, ARENA_HALF_H * 2 + 1.4, { tilt: 1.26, target: [0, 0, -0.2], margin: 0.97 });
    vfx.pUniforms.uScale.value = env.innerHeight * renderer.getPixelRatio() / (2 * Math.tan(camera.fov * Math.PI / 360));
    vfx.pUniforms.uMaxSize.value = clamp(32 * renderer.getPixelRatio(), 34, 44);
    composer?.setSize(env.innerWidth, env.innerHeight);
    placeWings();
  }

  function syncStageScene(index) {
    _brickLayout = null;
    if (world.boss) world.boss.mesh = bossGroup;
    bossGroup.visible = !!world.boss;
    portalMeshes.forEach((grp, i) => {
      const pt = world.portals[i >> 1];
      grp.visible = !!pt;
      if (pt) grp.position.set(i % 2 ? pt.bx : pt.ax, 0.05, -(i % 2 ? pt.by : pt.ay));
    });
    bumperMeshes.forEach((grp, i) => { const bp = world.bumpers[i]; grp.visible = !!bp; if (bp) grp.position.set(bp.x, 0, -bp.y); });
    const rails = [...new Set(world.bricks.filter(b => b.rail).map(b => b.rail))];
    railMeshes.forEach((m, i) => {
      const r = rails[i];
      m.visible = !!r;
      if (r) { m.scale.x = ARENA_HALF_W * 2 - 1.2; m.position.set(0, 0.03, -(r.y - BRICK_H / 2 - 0.08)); }
    });
    $('banner').classList.remove('syn');
    wellMesh.visible = !!world.well;
    if (world.well) wellMesh.position.set(world.well.x, 0.06, -world.well.y);
    if (world.boss) bossGroup.scale.setScalar(world.boss.maxHits < 30 ? 0.8 : 1);
    $('banner').innerHTML = `<small>STAGE ${index + 1} / ${STAGES.length}</small><b></b><span></span>`;
    $('banner').querySelector('b').textContent = STAGES[index].name;
    $('banner').querySelector('span').textContent = STAGES[index].sub;
  }

  function showSynergyBanner(name, hint) {
    const el = $('banner');
    el.innerHTML = '<small>SYNERGY!</small><b></b><span></span>';
    el.querySelector('b').textContent = name;
    el.querySelector('span').textContent = hint;
    el.classList.add('syn');
  }

  // Bricks are packed into their texture's InstancedMesh; a buffer is re-uploaded only when a value in it changed.
  function brickKey(br) {
    if (br.ghost) return 'ghost';
    if (br.brittle) return 'armor2';                       // gold cracked by the endgame lock-on
    if (br.type === 'armored' || br.type === 'heavy' || br.type === 'plate') return 'armor' + (br.hits >= br.maxHits ? 0 : Math.min(2, 1 + Math.floor((br.maxHits - br.hits - 1) * 2 / Math.max(1, br.maxHits - 1))));
    return brickBuckets[br.type] ? br.type : 'standard';
  }
  function drawBricks(dt, t) {
    let dirty = world.bricks !== _brickLayout;
    for (const br of world.bricks) { const k = br.type !== 'boss' && br.alive ? brickKey(br) : ''; if (br._key !== k) { br._key = k; dirty = true; } }
    if (dirty) {                                           // a brick broke, cracked or a stage loaded: re-pack
      _brickLayout = world.bricks;
      for (const m of brickMeshes) m.count = 0;
      for (const br of world.bricks) {
        if (br.type === 'boss' || !br.alive) continue;
        const m = brickBuckets[br._key];
        br.mesh = m; br._i = m.count++; br._m = br._g = NaN;
        m.setColorAt(br._i, brickColor(br));
      }
      for (const m of brickMeshes) { m.instanceColor.needsUpdate = true; m._dm = m._dg = true; }
    }
    for (const br of world.bricks) {
      if (br.type === 'boss' || !br.alive) continue;
      br.flash = Math.max(0, br.flash - dt * 4);
      const m = br.mesh;
      let glow = br.type === 'gate' ? 1 : br.type === 'prism' ? 0.45 : br.type === 'gold' || br.type === 'phase' ? 0.3 : br.type === 'explosive' || br.type === 'generator' ? 0.35 : 0.1;
      if (br.type === 'prism') glow += 0.2 * Math.sin(t * 6 + br.col);
      if (br.peak) glow += 0.6;
      if (br.type === 'generator') glow += 0.25 * Math.sin(t * 5);
      if (br.regenT > 0) glow += 0.35 + 0.35 * Math.sin(t * (4 + (8 - br.regenT) * 2));
      if (br.shield && br.shield.alive) glow += 0.12;
      glow = Math.round((glow + br.flash * 0.9) * 200) / 200;
      if (glow !== br._g) { br._g = glow; m.geometry.attributes.aGlow.array[br._i] = glow; m._dg = true; }
      const f = Math.round(br.flash * 100) / 100, sig = br.x * 7919 + br.y * 104729 + f + br.hw * 13 + br.hh * 17;
      if (sig !== br._m) {
        br._m = sig;
        _dummy.position.set(br.x, 0.25, -br.y);
        _dummy.rotation.set(0, 0, 0);
        _dummy.scale.set(br.hw * 2 / BRICK_W * (1 + f * 0.08), 1 + f * 0.3, br.hh * 2 / BRICK_H * (1 + f * 0.08));
        _dummy.updateMatrix(); m.setMatrixAt(br._i, _dummy.matrix); m._dm = true;
      }
    }
    _dummy.position.set(0, 0, 0); _dummy.rotation.set(0, 0, 0); _dummy.scale.set(1, 1, 1);
    for (const m of brickMeshes) {
      if (m._dm) { m.instanceMatrix.needsUpdate = true; m._dm = false; }
      if (m._dg) { m.geometry.attributes.aGlow.needsUpdate = true; m._dg = false; }
    }
  }

  // The DOM is touched only when a shown value changes.
  const _ui = {};
  function setUI(id, kind, value) {
    const key = id + kind;
    if (_ui[key] === value) return;
    _ui[key] = value;
    if (kind === 'text') $(id).textContent = value; else if (kind === 'hidden') $(id).hidden = value; else $(id).classList.toggle(kind, value);
  }

  // Live button key: each row lights only while its button does something right now.
  const _act = {};
  function setAct(id, on, hot, text, bar, color) {
    const a = _act[id] ??= { el: $(id), span: $(id).querySelector('span'), bar: $(id).querySelector('s') };
    if (a.on !== on) { a.on = on; a.el.classList.toggle('on', on); }
    if (a.hot !== hot) { a.hot = hot; a.el.classList.toggle('hot', hot); }
    if (a.text !== text) { a.text = text; a.span.textContent = text; }
    if (a.f !== bar) { a.f = bar; a.bar.style.transform = `scaleX(${bar})`; }
    if (color && a.color !== color) { a.color = color; a.el.style.setProperty('--pc', css(color)); }
  }
  // One row per mouse button. A row is dim and blank until its slot holds something the button can do right now.
  function drawActions(dt) {
    g.lmbFlash = Math.max(0, g.lmbFlash - dt); g.rightFlash = Math.max(0, g.rightFlash - dt); g.midFlash = Math.max(0, g.midFlash - dt);
    const docked = world.balls.some(b => b.docked), q = v => Math.round(clamp(v, 0, 1) * 10000) / 10000;
    const slot = (id, pow, cd, max, flash, tier = 0) => {
      if (!pow) { setAct(id, false, false, '—', 0, FX.paddle); return; }
      const name = tier ? `${PW_NAME[pow]} ×${tier}` : PW_NAME[pow];
      if (flash > 0) setAct(id, true, true, `${name}!`, q(1 - cd / max), FX.pw[pow]);
      else if (cd > 0) setAct(id, false, false, `${name} ${Math.ceil(cd)}s`, q(1 - cd / max), FX.pw[pow]);
      else setAct(id, true, false, name, 1, FX.pw[pow]);
    };
    if (docked) setAct('act-l', true, false, 'LAUNCH', 1, FX.paddle);
    else slot('act-l', g.weapon, Math.max(0, g.weaponCd), WEAPON_CD[g.weapon]?.[g.weaponTier] ?? 1, g.lmbFlash, g.weaponTier);
    slot('act-m', g.midPow, g.midCd, MID_CD[g.midPow], g.midFlash);
    slot('act-r', g.rightPow, g.rightCd, RIGHT_CD[g.rightPow], g.rightFlash);
  }

  const _stack = {};
  function drawPills() {
    const w = world;
    const stack = _stack;
    const put = (k, on, label, frac) => { const e = stack[k] ??= [false, '', 1]; e[0] = on; e[1] = label; e[2] = frac; };
    put('E', g.expandTier, g.expandTier >= 3 ? 'TITAN' : `×${g.expandTier}`, 1); put('A', w.barrier, '●'.repeat(w.barrier), 1);
    put('W', w.pierceT > 0, `${Math.ceil(w.pierceT)}s`, w.pierceT / METEOR_TIME); put('C', w.catchT > 0, `${Math.ceil(w.catchT)}s`, w.catchT / 40);
    put('S', w.slowT > 0, `${Math.ceil(w.slowT)}s`, w.slowT / CHRONO_TIME); put('V', w.sinkT > 0, `${Math.ceil(w.sinkT)}s`, w.sinkT / SINK_TIME);
    put('D', g.shrinkT > 0, `${Math.ceil(g.shrinkT)}s`, g.shrinkT / SHRINK_TIME); put('F', g.frenzyT > 0, `${Math.ceil(g.frenzyT)}s`, g.frenzyT / FRENZY_TIME);
    for (let i = 0; i < SYNERGY.length; i++) put('y' + i, g.synMask & (1 << i), '', 1);
    for (const [k, [on, label, frac]] of Object.entries(stack)) {
      const p = pills[k];
      if (p.el.hidden === !!on) p.el.hidden = !on;
      if (!on) continue;
      if (p.text !== label) { p.text = label; p.label.textContent = label; }
      const pct = Math.round(Math.min(1, frac) * 50) * 2;   // 2% steps: smooth bars, few DOM writes
      if (p.pct !== pct) { p.pct = pct; p.bar.style.transform = `scaleX(${pct / 100})`; }
    }
    const any = Object.values(stack).some(v => v[0]);
    if (_ui.noStack !== any) { _ui.noStack = any; $('no-stack').hidden = any; }
  }

  // One hidden frame with every pickup model, projectile and brick face on screen, so their shaders compile at load
  // and the first missile, pellet or capsule of a run never hitches.
  let _warm = false, _cursor = null;
  function warmUp() {
    _warm = true;
    const pools = [missileInst, pelletInst, laserInst, orbInst, haloInst, aimInst, ...brickMeshes], counts = pools.map(m => m.count), well = wellMesh.visible, boss = bossGroup.visible;
    const models = pickupModels.flatMap(set => Object.values(set));
    for (const m of pools) m.count = Math.max(1, m.count);
    for (const m of models) scene.add(m);
    wellMesh.visible = bossGroup.visible = true;
    if (composer) composer.render(); else renderer.render(scene, camera);
    for (const m of models) scene.remove(m);
    pools.forEach((m, i) => { m.count = counts[i]; });
    wellMesh.visible = well; bossGroup.visible = boss;
  }

  function draw(dt) {
    if (!_warm) warmUp();
    g.frameNo++;
    g.substepsPerFrame = g.stepSubsteps;
    g.stepSubsteps = 0;
    const t = env.performance.now() / 1000, playing = g.state === 'playing', laserTier = g.weapon === 'L' ? g.weaponTier : 0;

    // the paddle is drawn exactly where physics has it (the filtered input); only the bank eases
    const grp = paddleMesh.userData.group, rig = paddleMesh.userData.rig;
    grp.position.set(paddle.x, 0, -paddle.y);
    grp.scale.x = paddle.hw / PADDLE_HALF_W;
    if (playing) grp.rotation.z = damp(grp.rotation.z, clamp(-input.measurePaddleVel() * 0.004, -0.25, 0.25), 14, dt);
    input.onFrameDrawn();
    g.recoil = Math.max(0, g.recoil - dt);
    rig.position.set(paddle.x, 0, -paddle.y);
    rig.rotation.z = grp.rotation.z;
    paddleMesh.material.emissiveIntensity = 0.35 + g.recoil * 3;
    for (const m of podMeshes) m.position.set(m.userData.side * (paddle.hw - 0.2), 0.2, 0.32);
    for (const m of wingMeshes) { m.visible = m.userData.i < g.expandTier; m.position.set(m.userData.side * (paddle.hw + 0.05 - m.userData.i * 0.22), 0.3, 0.05); }
    turretMeshes.forEach((m, i) => { m.visible = laserTier > 0 && (i < 2 || laserTier >= 2); m.position.set(m.userData.k * paddle.hw, 0.62, -0.1); m.scale.z = laserTier >= 3 ? 1.35 : 1; });
    if (playing) {
      const speed = Math.abs(paddle.vel);
      for (const m of podMeshes) {
        if (rand() < 0.6 + speed * 0.02) vfx.emitP(paddle.x + m.userData.side * (paddle.hw - 0.2) + rr(0.05), 0.2, -paddle.y + 0.55, rr(0.4) - paddle.vel * 0.04, rr(0.3), 2 + rand() * 2, FX.thrust, 0.18, 0.28, 0, 3);
      }
      if (speed > 25 && rand() < 0.6) vfx.emitP(paddle.x - Math.sign(paddle.vel) * paddle.hw, 0.3, -paddle.y, -paddle.vel * 0.15 + rr(1), rand() * 3, rr(1), FX.paddle, 0.16, 0.35, -6);
      if (speed > 18) {                                  // kinetic slipstream: wind wisps peel off both wings, afterburners flare
        const n = Math.min(6, Math.floor(speed / 12)), dir = -Math.sign(paddle.vel);
        for (let k = 0; k < n; k++) {
          const side = k % 2 ? 1 : -1, wx = paddle.x + side * paddle.hw, ph = g.gameTime * 18 + k;
          vfx.emitP(wx + rr(0.1), 0.35 + Math.sin(ph) * 0.15, -paddle.y + Math.cos(ph) * 0.2, dir * speed * 0.12 + rr(0.5), rr(0.4), 0.8 + rr(0.6), k % 3 ? FX.wind : FX.core, 0.14, 0.3, 0, 3);
        }
        for (const m of podMeshes) vfx.emitP(paddle.x + m.userData.side * (paddle.hw - 0.2), 0.2, -paddle.y + 0.6, dir * speed * 0.06, rr(0.3), 4 + rand() * 3, rand() < 0.4 ? FX.core : FX.flame, 0.3 + speed * 0.004, 0.22, 0, 3);
      }
    }

    // Catch Grip: an energy clamp along the paddle top while Button 2 is held with Catch active
    const gripping = playing && world.catchT > 0 && world.balls.some(b => b.docked);
    coreStrip.material.emissive.set(gripping ? FX.pw.C : PALETTE.cyan);
    coreStrip.material.emissiveIntensity = 1.6 * (gripping ? 1.6 + 0.4 * Math.sin(t * 20) : 1);
    if (gripping) for (let k = 0; k < 3; k++) vfx.emitP(paddle.x + rr(paddle.hw * 0.9), 0.5, -paddle.y, rr(0.3), 0.8 + rand(), rr(0.2), FX.pw.C, 0.16, 0.25, 0, 2);

    // balls, comet trails, auras, chrono rings
    const meteor = world.pierceT > 0, fever = comboTier(g.combo) >= 8;
    ballInst.count = haloInst.count = 0;
    world.balls.forEach((b, i) => {
      if (i >= MAX_BALLS) return;
      if (b.warp) return; // hidden into the Tron light-cycle head during transit
      const hot = b.charged || b.slamT > 0;
      putInst(ballInst, b.x, BALL_RADIUS * (meteor ? 1.5 : 1), -b.y, meteor ? 1.7 : 1);   // a Meteor Sawblade is a giant ball
      if (meteor || hot) putInst(haloInst, b.x, BALL_RADIUS, -b.y, (meteor ? 1.6 : 1) + 0.12 * Math.sin(t * 18 + i));
      if (playing && !b.docked) {
        const tier = comboTier(g.combo), plasma = tier >= 3 && !fever;
        const count = 2 + Math.min(3, Math.floor(g.combo / 6)) + (meteor ? 3 : 0) + (fever ? 3 : 0) + (plasma ? 1 : 0);
        for (let k = 0; k < count; k++) {
          const col = meteor ? (k % 3 === 0 ? FX.core : k % 2 ? FX.pierce : FX.flame) : fever ? (k % 3 ? FX.rainbow[(g.frameNo + k) % FX.rainbow.length] : k % 2 ? FX.core : FX.flame) : hot ? FX.pw.B : world.slowT > 0 ? (k % 2 ? FX.ice : FX.pw.S) : world.sinkT > 0 ? FX.lost : plasma ? (k % 2 ? FX.plasma : FX.hot) : FX.trail;
          vfx.emitP(b.x + rr(meteor ? 0.3 : 0.08), BALL_RADIUS + rr(0.08), -b.y + rr(meteor ? 0.3 : 0.08), -b.vx * 0.05 + rr(fever || meteor ? 1.2 : 0.3), rr(0.3) + (meteor ? 1 : 0), b.vy * 0.05 + rr(fever || meteor ? 1.2 : 0.3), col, (meteor ? 0.5 : 0.34) + Math.min(g.combo, 30) * 0.005, meteor ? 0.5 : 0.32, 0, 2);
        }
        if (meteor && g.frameNo % 5 === 0) vfx.ringAt(b.x, b.y, 0.4, 0.95, 0.35, FX.pierce, 0.25);
        if (meteor) for (let k = 0; k < 3; k++) {       // a blazing rotating corona shedding rising flame
          const a = t * 14 + k * 2.09, r = 0.45;
          vfx.emitP(b.x + Math.cos(a) * r, BALL_RADIUS * 1.5 + 0.1, -b.y + Math.sin(a) * r, -Math.sin(a) * 3, 1.5 + rand() * 2, Math.cos(a) * 3, k ? FX.flame : FX.core, 0.38, 0.35, 4, 2.5);
        }
        if (fever && rand() < 0.5) vfx.emitP(b.x, BALL_RADIUS, -b.y, rr(1.5), 2 + rand() * 2, rr(1.5), FX.ember, 0.14, 0.8, 2, 1);
        if (hot && g.frameNo % 5 === 0) vfx.ringAt(b.x, b.y, 0.35, 0.8, 0.2, FX.pw.B, 0.3);
        if (world.slowT > 0 && g.frameNo % 6 === 0) vfx.ringAt(b.x, b.y, 0.3, 0.9, 0.3, FX.pw.S, 0.35);
      }
    });
    uploadPool(ballInst, haloInst);
    // catch aim: dotted line along the launch direction, a pure function of where the ball sits (no time term)
    const docked = world.balls.find(b => b.docked);
    aimInst.count = 0;
    if (docked && playing) {
      const a = launchAngle(world, docked);
      for (let i = 0; i < 10; i++) { const d = 0.7 + i * 0.55; putInst(aimInst, docked.x + Math.sin(a) * d, BALL_RADIUS, -(docked.y + Math.cos(a) * d), 1 - i * 0.06); }
    }
    uploadPool(aimInst);

    for (const br of world.bricks) {
      if (br.type !== 'boss' || !br.alive) continue;
      br.flash = Math.max(0, br.flash - dt * 4);
      bossGroup.position.set(br.x, 0, -br.y);
      const hp = br.hits / br.maxHits, charging = br.fireT < 1;
      bossCore.rotation.y += dt * (0.6 + (1 - hp) * 2);
      bossCore.rotation.x += dt * 0.3;
      bossCore.scale.setScalar(1 + br.flash * 0.15 + (charging ? 0.1 * Math.sin(t * 30) : 0));
      bossCore.material.emissiveIntensity = 1 + br.flash * 1.5 + (charging ? 1 : 0);
      bossRings[0].rotation.x = t * 0.7; bossRings[1].rotation.y = t * 0.9; bossRings[1].rotation.x = 1.2;
      const twin = STAGES[g.stageIndex].name.includes('SENTINEL');
      bossTwin.visible = twin; bossCore.visible = !twin; for (const r of bossRings) r.visible = !twin;
      if (twin) for (const s of [-1, 1]) { const c = bossTwin.userData[s]; c.rotation.y = s * t * 1.6; c.rotation.x = t * 0.5; c.scale.setScalar(bossCore.scale.x); c.position.y = 1 + 0.08 * Math.sin(t * 3 + s); }
      if (charging && playing) for (let k = 0; k < 3; k++) { const a = rand() * 6.28; vfx.emitP(br.x + Math.cos(a) * 2, 0.9, -br.y + Math.sin(a) * 2, -Math.cos(a) * 4, 0, -Math.sin(a) * 4, FX.orb, 0.22, 0.45, 0, 0.5); }
    }
    bossGroup.visible = !!world.boss && world.boss.alive !== false;
    drawBricks(dt, t);

    portalMeshes.forEach((grp2, i) => { if (grp2.visible) { grp2.rotation.y = t * (i % 2 ? -2 : 2); grp2.userData.disc.rotation.y = -t * 4; grp2.scale.setScalar(1 + 0.06 * Math.sin(t * 5 + i) + (world.portals[i >> 1]?.flash ?? 0) * 0.4); } });
    for (const pt of world.portals) pt.flash = Math.max(0, pt.flash - dt * 3);
    bumperMeshes.forEach((grp2, i) => { const bp = world.bumpers[i]; if (!bp) return; bp.flash = Math.max(0, bp.flash - dt * 4); grp2.scale.set(1 + bp.flash * 0.25, 1 - bp.flash * 0.2, 1 + bp.flash * 0.25); grp2.userData.cap.rotation.y = t; });

    for (const c of capsules) {
      const m = c.model;
      if (!m) continue;
      if (!c.alive) { scene.remove(m); c.model = null; continue; }
      m.position.set(c.x, 0.6 + 0.08 * Math.sin(t * 4 + c.spin), -c.y);
      m.userData.anim(t + c.spin);
      if (playing && rand() < 0.5) vfx.emitP(c.x + rr(0.4), 0.5, -c.y + rr(0.3), rr(0.6), 0.6 + rand(), rr(0.6), FX.pw[c.type], 0.14, 0.4, 0, 1);
    }
    laserInst.count = orbInst.count = pelletInst.count = missileInst.count = 0;
    for (const l of world.lasers) {
      if (!l.alive) continue;
      if (l.kind === 'K') { putInst(pelletInst, l.x, 0.45, -l.y); if (playing) vfx.emitP(l.x, 0.45, -l.y, rr(0.3), rr(0.3), rr(0.3), FX.pw.K, 0.18, 0.2, 0, 1); continue; }
      putInst(laserInst, l.x, 0.45, -l.y);
      if (playing) vfx.emitP(l.x, 0.45, -l.y + 0.35, rr(0.2), rr(0.2), 0.5, FX.laser, 0.16, 0.16, 0, 1);
    }
    for (const m of missiles) {
      if (!m.alive) continue;
      _dummy.position.set(m.x, 0.5, -m.y); _dummy.rotation.set(0, Math.atan2(-m.vx, m.vy), 0); _dummy.scale.setScalar(m.fin ? 1.5 : 1.1); _dummy.updateMatrix();
      missileInst.setMatrixAt(missileInst.count++, _dummy.matrix);
      if (playing) { vfx.emitP(m.x, 0.5, -m.y, -m.vx * 0.1 + rr(0.5), rr(0.4), m.vy * 0.1 + rr(0.5), m.fin ? FX.pw.F : FX.pw.H, 0.26, 0.3, 0, 2); vfx.emitP(m.x, 0.5, -m.y, rr(0.3), 0.4, rr(0.3), FX.dust, 0.3, 0.5, 0, 1); }
    }
    _dummy.position.set(0, 0, 0); _dummy.rotation.set(0, 0, 0); _dummy.scale.setScalar(1);
    uploadPool(pelletInst, missileInst);
    if (wellMesh.visible) wellMesh.children.forEach((m, i) => { m.rotation.y = t * (2.4 - i * 0.7) * (i % 2 ? -1 : 1); });
    for (const o of world.orbs) {
      if (!o.alive) continue;
      putInst(orbInst, o.x, 0.45, -o.y, 1 + 0.2 * Math.sin(t * 14));
      if (playing && rand() < 0.7) vfx.emitP(o.x, 0.45, -o.y, rr(0.4), rr(0.4), -o.vy * 0.1, FX.orb, 0.22, 0.3, 0, 1);
    }
    uploadPool(laserInst, orbInst);
    barrierMeshes.forEach((m, i) => { m.visible = i < world.barrier; m.material.opacity = 0.6 + 0.3 * Math.sin(t * 6 + i); });

    vfx.drawEffects(dt);
    vfx.drawWarpTracks(dt, t, playing);

    input.exitPointerLockIfNotPlaying();
    const cursor = g.state === 'playing' ? 'none' : '';
    if (cursor !== _cursor) { _cursor = cursor; document.body.style.cursor = cursor; canvas.style.cursor = cursor; }

    if (!world.balls.some(b => b.docked)) g.bannerHold = false;
    if (!g.bannerHold) g.bannerT = Math.max(0, g.bannerT - (playing ? dt : 0));
    setUI('banner', 'show', g.bannerT > 0 && playing);
    setUI('stage', 'text', `${g.stageIndex + 1}/${STAGES.length} · ${STAGES[g.stageIndex].name}`);
    setUI('lives', 'text', String(Math.max(0, g.lives)));
    setUI('pips', 'text', '●'.repeat(clamp(g.lives, 0, 8)));
    const mult = multiplier();
    const tier = comboTier(g.combo);
    setUI('mode', 'text', tier >= 8 ? `×${mult} FEVER!` : `×${mult}`);
    setUI('mode', 'hot', g.frenzyT > 0);
    setUI('combo', 'text', `${g.combo} HIT`);
    setUI('combo-meter', 't2', tier >= 2 && tier < 4); setUI('combo-meter', 't3', tier >= 4 && tier < 8); setUI('combo-meter', 'fever', tier >= 8);
    const cf = g.combo > 0 ? Math.round(clamp(g.comboT / COMBO_WINDOW, 0, 1) * 40) / 40 : 0;
    if (_ui.comboF !== cf) { _ui.comboF = cf; (_ui.comboBar ??= $('combo-meter').querySelector('s')).style.transform = `scaleX(${cf})`; }
    if (g.score > (_ui.scoreSeen ?? 0) && t - (_ui.scoreAt ?? 0) > 0.3) { _ui.scoreAt = t; attract('score', FX.strike); }   // the score pops when it climbs
    _ui.scoreSeen = g.score;
    const boss = world.boss && world.boss.alive !== false ? world.boss : null;
    setUI('bosshp', 'hidden', !boss);
    if (boss) { const f = Math.round(boss.hits / boss.maxHits * 50) / 50; if (_ui.bossF !== f) { _ui.bossF = f; $('bosshp').querySelector('s').style.transform = `scaleX(${f})`; } }
    drawPills();
    drawActions(dt);
    drawPopups(dt);
    vfx.drawCamera(dt);
  }

  function renderFrame(dt) {
    setUI('score', 'text', formatScore(g.score));
    g.shake = Math.max(0, g.shake - dt);
    const shakeX = (rand() - 0.5) * g.shake, shakeY = (rand() - 0.5) * g.shake;
    camera.position.x += shakeX;
    camera.position.y += shakeY;
    if (composer) composer.render(); else renderer.render(scene, camera);
    camera.position.x -= shakeX;
    camera.position.y -= shakeY;
  }

  function show(next) {
    g.state = next;
    if (next !== 'playing') input._clearHeldInput();             // no held key or mouse button survives a screen change
    for (const id of ['title', 'paused', 'over', 'help']) $(id).classList.toggle('show', id === next || (id === 'over' && next === 'won'));
  }

  function showEndRound(won, { title, detail }, isBest) {
    if (isBest) $('best').textContent = formatScore(g.best);
    $('over-title').textContent = title ?? (won ? 'YOU WIN' : 'GAME OVER');
    pixelize($('over-title'));
    $('over-detail').textContent = detail ?? `Score ${formatScore(g.score)}`;
    $('over-best').textContent = isBest ? 'New best!' : '';
    show(won ? 'won' : 'over');
  }

  function getBrickMatrices() {
    const out = [];
    for (const br of world.bricks) {
      if (br.type === 'boss' || !br.alive || !br.mesh) continue;
      const o = br._i * 16;
      out.push({ type: br.type, i: br._i, x: br.x, y: br.y, m: Array.from(br.mesh.instanceMatrix.array.slice(o, o + 16)) });
    }
    return out;
  }

  return {
    build,
    resized,
    syncStageScene,
    showSynergyBanner,
    draw,
    renderFrame,
    show,
    showEndRound,
    setUI,
    popup,
    callout,
    attract,
    brickColor,
    css,
    getPillEl: k => pills[k]?.el ?? null,
    getPickupModel: (slot, type) => pickupModels[slot][type],
    addToScene: m => scene.add(m),
    removeFromScene: m => scene.remove(m),
    getBrickMatrices,
    getPopups: () => _pops.filter(p => !p.el.hidden).map(p => p.text),
    getRenderedPaddleX: () => paddleMesh.userData.group.position.x,
  };
}
