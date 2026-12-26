// Draws Claude Code sessions in the desktop app in the current Omarchy theme. A
// theme switch renders default/themed/claude-desktop.json.tpl into the theme it
// stages, then moves that theme into place, which is the signal to read it again.

import type { EngineInterface, Register, ThemeColors } from "claude-code";

type Role = "accent" | "danger" | "success" | "warning" | "pro";

type Theme = Record<Role, string> & {
  mode: "light" | "dark";
  background: string;
  foreground: string;
  git: Record<"added" | "removed" | "modified" | "merged" | "closed" | "conflicting" | "draft", string>;
};

type Rgb = [number, number, number];

const rgb = (hex: string): Rgb => [
  parseInt(hex.slice(1, 3), 16) / 255,
  parseInt(hex.slice(3, 5), 16) / 255,
  parseInt(hex.slice(5, 7), 16) / 255,
];

const hex = (color: Rgb) =>
  "#" + color.map((c) => Math.round(Math.min(1, Math.max(0, c)) * 255).toString(16).padStart(2, "0")).join("");

// A theme may write a color as #rrggbb, #rrggbbaa, rgb(rrggbb), rgba(rrggbbaa),
// rgb(r,g,b) or 0xAARRGGBB, and the template passes it on as written: read it
// the way omarchy-theme-set-templates does, without its alpha.
const readColor = (color: string) => {
  const hexed =
    /^#([0-9a-f]{6})(?:[0-9a-f]{2})?$/i.exec(color) ??
    /^rgba?\(([0-9a-f]{6})(?:[0-9a-f]{2})?\)$/i.exec(color) ??
    /^0x[0-9a-f]{2}([0-9a-f]{6})$/i.exec(color);
  if (hexed?.[1]) return `#${hexed[1]}`;
  const decimal = /^rgba?\((\d+),(\d+),(\d+)(?:,[\d.]+)?\)$/i.exec(color);
  if (decimal) return hex(decimal.slice(1, 4).map((c) => Number(c) / 255) as Rgb);
  throw new Error(`can't read the color ${color}`);
};

const mix = (from: string, to: string, amount: number) => {
  const [r, g, b] = rgb(from);
  const [toR, toG, toB] = rgb(to);
  return hex([r + (toR - r) * amount, g + (toG - g) * amount, b + (toB - b) * amount]);
};

const luminance = (color: string) => {
  const linear = (c: number) => (c <= 0.04045 ? c / 12.92 : ((c + 0.055) / 1.055) ** 2.4);
  const [r, g, b] = rgb(color);
  return 0.2126 * linear(r) + 0.7152 * linear(g) + 0.0722 * linear(b);
};

const contrast = (a: string, b: string) => {
  const [x, y] = [luminance(a), luminance(b)];
  return (Math.max(x, y) + 0.05) / (Math.min(x, y) + 0.05);
};

const toHsl = ([r, g, b]: Rgb): Rgb => {
  const max = Math.max(r, g, b);
  const min = Math.min(r, g, b);
  const l = (max + min) / 2;
  const d = max - min;
  if (!d) return [0, 0, l];
  const h = max === r ? ((g - b) / d + 6) % 6 : max === g ? (b - r) / d + 2 : (r - g) / d + 4;
  return [h * 60, d / (1 - Math.abs(2 * l - 1)), l];
};

const fromHsl = ([h, s, l]: Rgb) => {
  const c = (1 - Math.abs(2 * l - 1)) * s;
  const x = c * (1 - Math.abs(((h / 60) % 2) - 1));
  const m = l - c / 2;
  const [r, g, b]: Rgb =
    h < 60 ? [c, x, 0] : h < 120 ? [x, c, 0] : h < 180 ? [0, c, x] : h < 240 ? [0, x, c] : h < 300 ? [x, 0, c] : [c, 0, x];
  return hex([r + m, g + m, b + m]);
};

// The color's own hue and saturation, as light or dark as it takes to reach
// the luminance asked for.
const shade = (color: string, target: number) => {
  const [h, s] = toHsl(rgb(color));
  let low = 0;
  let high = 1;
  for (let i = 0; i < 24; i++) {
    const l = (low + high) / 2;
    if (luminance(fromHsl([h, s, l])) < target) low = l;
    else high = l;
  }
  return fromHsl([h, s, (low + high) / 2]);
};

// The app takes no seed colors, only its design system's inputs: a gray ramp
// and a ramp for each role, from which it works out every surface. These are
// measured from Anthropic's stock palette; re-measure them when it changes.

const GRAY_STEPS = [
  0, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 150, 200, 250, 300, 350, 400, 450, 500, 550, 600, 650, 700, 750,
  800, 810, 820, 830, 840, 850, 860, 870, 880, 890, 900,
];

// Where a gray step sits from the background (0) toward the foreground (1),
// a little past either end; steps between anchors are interpolated.
const GRAY: Record<Theme["mode"], [number, number][]> = {
  dark: [[0, 1.052], [50, 1], [100, 0.952], [400, 0.699], [800, 0.04], [900, 0]],
  light: [[0, -0.037], [20, 0], [100, 0.153], [400, 0.699], [800, 0.951], [900, 1]],
};

const grayAt = (mode: Theme["mode"], step: number) => {
  let previous: [number, number] | undefined;
  for (const anchor of GRAY[mode]) {
    const [s1, t1] = anchor;
    if (step <= s1) {
      if (!previous) return t1;
      const [s0, t0] = previous;
      return t0 + ((t1 - t0) * (step - s0)) / (s1 - s0);
    }
    previous = anchor;
  }
  return 1;
};

type Ramp = { fill: number; steps: Record<number, number> };

// The luminance of each step of a role's ramp, and the step its buttons fill with.
const ROLES: Record<Role, Ramp> = {
  accent: { fill: 450, steps: { 50: 0.874, 100: 0.748, 250: 0.456, 300: 0.377, 400: 0.248, 450: 0.198, 600: 0.096, 700: 0.047, 800: 0.017, 850: 0.009 } },
  danger: { fill: 450, steps: { 100: 0.723, 250: 0.41, 300: 0.329, 400: 0.224, 450: 0.186, 600: 0.092, 700: 0.046, 800: 0.017 } },
  success: { fill: 450, steps: { 100: 0.764, 250: 0.489, 400: 0.288, 450: 0.251, 600: 0.104, 700: 0.053, 800: 0.018 } },
  warning: { fill: 200, steps: { 100: 0.738, 200: 0.534, 250: 0.469, 300: 0.408, 600: 0.094, 700: 0.044, 800: 0.016 } },
  pro: { fill: 450, steps: { 100: 0.757, 250: 0.458, 300: 0.374, 400: 0.23, 450: 0.175, 600: 0.079, 700: 0.039, 800: 0.014 } },
};

const inputs = (theme: Theme, foreground: string) => {
  const colors: Record<string, `#${string}`> = {};
  const set = (token: string, color: string) => (colors[token] = color as `#${string}`);
  const gray = (step: number) => mix(theme.background, foreground, grayAt(theme.mode, step));

  for (const step of GRAY_STEPS) set(`gray-${step}`, gray(step));

  for (const role of Object.keys(ROLES) as Role[]) {
    const { fill, steps } = ROLES[role];
    for (const [step, target] of Object.entries(steps)) {
      const color = shade(theme[role], target);
      set(`role-${role}-${step}`, color);
      if (Number(step) === fill) {
        const on = contrast(color, "#000000") >= contrast(color, "#ffffff") ? "#000000" : "#ffffff";
        set(`role-${role}-fill`, color);
        // Hover moves away from the label on it, so the label keeps its contrast.
        set(`role-${role}-fill-hover`, shade(theme[role], on === "#000000" ? target * 1.25 : target * 0.8));
        set(`role-${role}-on`, on);
      }
    }
  }

  set("role-tooltip-bg", theme.mode === "dark" ? theme.background : foreground);
  set("role-tooltip-fg", theme.mode === "dark" ? gray(0) : theme.background);
  for (const [state, color] of Object.entries(theme.git)) set(`text-git-${state}`, color);
  set("fill-git-added", theme.git.added);
  set("fill-git-modified", theme.git.modified);

  return colors;
};

// The app keeps its own look for a palette with any text under 3:1, and the
// first to fall short is the text on a comment, which the app draws on its
// warning fill at 45% over a raised surface. A theme whose text is too close
// to that has its text moved toward white, or black in a light theme, just far
// enough. This follows the app's own formula, so it changes when that does.
const colorsFor = (rendered: string): ThemeColors => {
  const theme = JSON.parse(rendered, (key, value) => (key !== "mode" && typeof value === "string" ? readColor(value) : value)) as Theme;
  const raised = mix(theme.background, theme.foreground, grayAt(theme.mode, theme.mode === "dark" ? 800 : 0));
  const comment = mix(raised, inputs(theme, theme.foreground)["role-warning-fill"] ?? theme.warning, 0.45);
  const away = theme.mode === "dark" ? "#ffffff" : "#000000";

  let foreground = theme.foreground;
  for (let t = 0.01; t <= 1 && contrast(foreground, comment) < 3.1; t += 0.01) foreground = mix(theme.foreground, away, t);

  return { v: 1, label: "Omarchy", inputs: { [theme.mode]: inputs(theme, foreground) } };
};

// The desktop app and the phone draw a look; the terminal and editors don't.
const inApp = (surface: string) => surface === "desktop" || surface === "mobile";

let isFollowing = false;

// Sets the look, and from the first time an app draws the session, watches for
// theme switches, so a session drawn only in a terminal starts nothing.
async function follow($: EngineInterface) {
  const current = `${await $.env.get("HOME")}/.local/state/omarchy/current`;
  const apply = async () => {
    try {
      await $.theme.set({ colors: colorsFor(await $.fs.read(`${current}/theme/claude-desktop.json`)) });
    } catch (error) {
      $.ui.log(`omarchy-theme: ${String(error)}`, { to: "debug" });
    }
  };

  if (!isFollowing) {
    isFollowing = true;
    void (async () => {
      try {
        const switches = $.process.spawn({ argv: ["inotifywait", "-mq", "-e", "moved_to", "--format", "%f", current] });
        let pending = "";
        for await (const { text } of switches) {
          const lines = (pending + text).split("\n");
          pending = lines.pop() ?? "";
          if (lines.includes("theme")) await apply();
        }
      } catch (error) {
        $.ui.log(`omarchy-theme: ${String(error)}`, { to: "debug" });
      } finally {
        isFollowing = false;
      }
    })();
  }

  await apply();
}

export const register: Register = (on) => {
  on("session.start", async ($, e, next) => {
    if ((await $.session.surfaces()).some(inApp)) await follow($);
    return next(e);
  });

  on("session.attach", async ($, e, next) => {
    if (inApp(e.surface)) await follow($);
    return next(e);
  });
};
