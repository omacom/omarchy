// Core configuration, constants, dark-arcade palette, PRNG, storage, and math helpers.

export const NAME = 'archanoid';

// PALETTE is the game's one dark arcade look, never the desktop's theme:
// take every colour in the game from PALETTE.
export const PALETTE = Object.freeze({
  mode: 'dark',
  background: '#1a1b26', foreground: '#a9b1d6', accent: '#7aa2f7', muted: '#414868',
  red: '#f7768e', green: '#9ece6a', yellow: '#e0af68', blue: '#7aa2f7', magenta: '#ad8ee6', cyan: '#449dab', orange: '#eb927b',
});

export const BEST_IS = 'higher';                 // 'lower' for times and move counts: then only a won round can set it
export const formatScore = value => Math.floor(value).toLocaleString();
export const KEY_REPEAT = false;                 // true: a held move key repeats, for cursors on boards and cards
export const STEP = 1 / 120;

// Saved high score can hold junk; sanitize it before it reaches the HUD.
export const savedCount = (v, dflt = 0) => (Number.isFinite(v) && v >= 0 ? Math.min(Math.floor(v), Number.MAX_SAFE_INTEGER) : dflt);

export const clamp = (v, min, max) => Math.max(min, Math.min(max, v));
export const lerp = (x, y, t) => (1 - t) * x + t * y;
export const damp = (x, y, lambda, dt) => lerp(x, y, 1 - Math.exp(-lambda * dt));

export function mixColor(THREE, a, b, t) {
  return new THREE.Color(a).lerp(new THREE.Color(b), t);
}

export function cssColor(THREE, c) {
  return '#' + new THREE.Color(c).getHexString();
}

// #seed=1 replays the same round. A #palette= theme is ignored: there is one dark arcade design.
export function launchParam(name, hash = (typeof location !== 'undefined' ? location.hash : '')) {
  return new URLSearchParams(hash.slice(1)).get(name);
}

// Saved data. Storage can fail or hold junk; the game must still run.
export function createSaved(storage) {
  return {
    get(key, fallback) { try { const v = JSON.parse(storage.getItem(`omarchy-game:${NAME}:${key}`)); return v ?? fallback; } catch { return fallback; } },
    set(key, value) { try { storage.setItem(`omarchy-game:${NAME}:${key}`, JSON.stringify(value)); } catch {} },
    remove(key) { try { storage.removeItem(`omarchy-game:${NAME}:${key}`); } catch {} },
  };
}

// Seeded Mulberry32 PRNG, so #seed=1 plays the same round on every run.
export function createPrng(initialSeed) {
  let _seed = Number(initialSeed) >>> 0;
  function random() {
    _seed = (_seed + 0x6d2b79f5) >>> 0;
    let t = Math.imul(_seed ^ (_seed >>> 15), _seed | 1);
    t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  }
  return {
    random,
    getSeed: () => _seed,
    setSeed: s => { _seed = Number(s) >>> 0; },
  };
}

export const makeRr = (rand = Math.random) => (a = 1) => (rand() * 2 - 1) * a;

// Keyboard action bindings.
export const ACTIONS = {
  left: ['ArrowLeft', 'KeyA'], right: ['ArrowRight', 'KeyD'], up: ['ArrowUp', 'KeyW'], down: ['ArrowDown', 'KeyS'],
  action: ['Space', 'Enter', 'KeyZ'], strike: ['KeyX'], arena: ['KeyC'], pause: ['Escape', 'KeyP'], leave: ['KeyQ'], mute: ['KeyM'], help: ['Slash', 'KeyH'],
};

// Arena, ball, paddle, and brick dimensions & physics tuning.
export const ARENA_HALF_W = 8, ARENA_HALF_H = 10.5, BALL_RADIUS = 0.3;
export const PADDLE_Y = -9, PADDLE_HALF_W = 1.3, PADDLE_HALF_H = 0.28;
export const BALL_SPEED = 12.2, BALL_SPEED_MAX = 15.4;        // rally tension climbs gently to this ceiling, never past it
export const MAX_BOUNCE = 62 * Math.PI / 180;                  // strike offset ±1 -> ±62° from straight up
export const MAX_ANGLE = 74 * Math.PI / 180;                   // after English, never flatter than this
export const ENGLISH = 0.12, ENGLISH_MAX = 0.3, MIN_VY = 0.25;  // spin per unit of paddle speed; caps as share of ball speed
export const SUBSTEP_REACH = BALL_RADIUS * 0.35;               // the ball never moves further than this per substep
export const POINTER_MARGIN = 0.09;                            // middle 82% of the canvas spans the whole paddle travel
export const KEY_SPEED = 20, VEL_WINDOW_MS = 35, START_LIVES = 3, MAX_BALLS = 3;
export const BRICK_W = 1.4, BRICK_H = 0.5, BRICK_GAP = 0.12, BRICK_TOP = ARENA_HALF_H - 2.2, BRICK_COLS = 10, BRICK_POOL = 120;
export const BARRIER_Y = PADDLE_Y - 1.05;
export const EXPAND = [1, 1.38, 1.72, 2.05];                   // paddle width per Expand tier
export const SLOW = [1, 0.52, 0.52, 0.52];                      // ball time scale per Chrono stack
export const LASER_SPEED = 26;
export const WARP_DUR = 0.20, WARP_EXIT_CD = 0.65;

// 1-Euro filter on pointer input: the cutoff rises with speed, so slow aim is steadied and flicks are not held back.
export const ONE_EURO_MIN_CUTOFF = 35, ONE_EURO_BETA = 4.0, ONE_EURO_D_CUTOFF = 1.0, ONE_EURO_SNAP_EPS = 0.001, ONE_EURO_BYPASS_ALPHA = 0.96;

// Brick kinds. hits: Infinity never breaks and doesn't count toward a clear. drop: capsule chance.
export const BRICK_TYPES = {
  standard: { hits: 1, points: 50, drop: 0.08 },
  armored: { hits: 2, points: 120, drop: 0.09 },
  heavy: { hits: 3, points: 180, drop: 0.10 },
  gold: { hits: Infinity, points: 0, drop: 0 },
  explosive: { hits: 1, points: 80, drop: 0.10, explode: true },
  generator: { hits: 2, points: 250, drop: 0.10 },
  regen: { hits: 3, points: 220, drop: 0.10, regen: true },
  prism: { hits: 1, points: 120, drop: 0.10, prism: true },   // bursts 3 piercing sparks: left, right and up
  phase: { hits: 1, points: 100, drop: 0.10 },                // solid, then a ghost the ball passes through
  gate: { hits: Infinity, points: 0, drop: 0 },               // a laser bar that opens and closes on a beat
  plate: { hits: 3, points: 150, drop: 0.10 },
  boss: { hits: 36, points: 5000, drop: 0 },
};
export const BRICK_LEGEND = { s: 'standard', a: 'armored', A: 'heavy', g: 'gold', x: 'explosive', c: 'generator', r: 'regen', p: 'prism', h: 'phase' };
export const PULSE = 3.5;                                      // phase tiles and laser gates flip on this beat

// Pickups. Weapons (L H K) fill Left Click, ball superpowers (N W B) Right Click, arena superpowers (Z S A)
// Middle Click; E M C + act at once. D G V F are the danger and risk pills, about 27% of drops.
export const PW_TYPES = ['E', 'L', 'H', 'K', 'M', 'N', 'W', 'B', 'Z', 'S', 'A', 'C', '+', 'D', 'G', 'V', 'F'];
export const PW_WEIGHT = { E: 8, L: 7, H: 6, K: 6, M: 6, N: 6, W: 6, B: 6, Z: 6, S: 5, A: 6, C: 5, '+': 2, D: 8, G: 7, V: 7, F: 7 };
export const PW_NAME = { E: 'EXPAND', L: 'TWIN LASER', H: 'HOMING MISSILES', K: 'SCATTER CANNON', M: 'MULTI-BALL', N: 'NOVA DETONATE', W: 'METEOR SAWBLADE', B: 'GRAVITY SLAM', Z: 'LIGHTNING STORM', S: 'CHRONO FREEZE', A: 'SHIELD BARRIER', C: 'CATCH', '+': 'EXTRA LIFE', D: 'SHRINK', G: 'EMP GLITCH', V: 'GRAVITY SINK', F: 'FRENZY 2×' };
export const WEAPON_CD = { L: [0, 1.45, 1.25, 1.05], H: [0, 1.40, 1.90, 2.30], K: [0, 2.9, 2.5, 2.1] };   // seconds between shots, per tier
export const RIGHT_CD = { N: 12, W: 15, B: 10 }, MID_CD = { Z: 13, S: 15, A: 13 };
export const METEOR_TIME = 2.2, CHRONO_TIME = 4.5, SINK_TIME = 7;
export const SYNERGY = ['ARC CANNON', 'INFERNO BARRAGE', 'CLUSTER NOVA', 'HOMING SHARDS', 'FORTRESS SURGE'];
export const SYNERGY_HINT = ['Laser hits arc lightning to the bricks beside them', 'Every missile explodes in a 3×3 blast', 'Every ball detonates at once, wider, with a bonus', 'Scatter shards bend toward nearby bricks', 'A barrier bounce supercharges the ball'];
export const HAZARDS = new Set(['D', 'G', 'V', 'F']);
export const PITY = 18;                                        // after this many kills without a drop, the next one drops
export const MAX_CAPSULES = 2, CAPSULE_FALL = 3.8, DROP_CD = 4.0;  // at most 2 falling, 4.0s between drops; they fall straight down, never toward the paddle
export const SHRINK = 0.68, SHRINK_TIME = 10, FRENZY_TIME = 14, FRENZY_KICK = 1.18, FRENZY_SPEED_MAX = 17.2;
export const COMBO_WINDOW = 3.2;                               // seconds a streak survives without a brick hit
export const comboTier = n => n >= 24 ? 8 : n >= 16 ? 6 : n >= 10 ? 4 : n >= 6 ? 3 : n >= 3 ? 2 : 1;
export const FINISH_LOCK = 8.5, FINISH_OVERDRIVE = 15, FINISH_HARD = 32;   // endgame: lock-on, then auto missiles
export const DRY_LOCK = 22, DRY_OVERDRIVE = 34;                // at any brick count: this long without a single brick breaking does the same
