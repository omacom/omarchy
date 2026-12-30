// Rewrites CSS values and CSSOM rules so every color goes through the mapper.
(function (root) {
  'use strict';
  const C = root.OmashadeColor;

  const ROLES = ['bg', 'text', 'border', 'shadow'];
  const TEXT_PROPS = new Set([
    'color', '-webkit-text-fill-color', '-webkit-text-stroke-color', 'caret-color', 'text-decoration-color',
    'text-emphasis-color', 'fill', 'stroke', 'stop-color', 'flood-color', 'lighting-color', 'accent-color',
  ]);
  // Mirror only the properties we recolor when `all` resets a rule. Re-emitting `all`
  // itself would also reset layout properties supplied by later, unmirrored rules.
  const RESET_PROPS = [
    ...TEXT_PROPS, 'background-color', 'background-image', 'box-shadow', 'text-shadow', 'scrollbar-color',
    'outline-color', 'column-rule-color',
    ...['top', 'right', 'bottom', 'left', 'block-start', 'block-end', 'inline-start', 'inline-end']
      .map((side) => `border-${side}-color`),
  ];
  // Shorthands whose longhands go blank ("pending substitution") when they contain var().
  const VAR_SHORTHANDS = [
    'background', 'border', 'border-top', 'border-right', 'border-bottom', 'border-left', 'border-color',
    'border-block', 'border-inline', 'border-block-start', 'border-block-end', 'border-inline-start',
    'border-inline-end', 'border-block-color', 'border-inline-color', 'outline', 'text-decoration',
    'column-rule', 'text-emphasis', '-webkit-text-stroke',
  ];
  const CHANNEL_FNS = new Set(['rgb', 'rgba', 'hsl', 'hsla']);
  const COLOR_FNS = new Set([...CHANNEL_FNS, 'hwb', 'lab', 'lch', 'oklab', 'oklch', 'color']);
  const KEYWORDS = new Set(['transparent', 'currentcolor', 'inherit', 'initial', 'unset', 'revert', 'revert-layer', 'none']);
  // Every box-shadow is also kept as the element's own shadow for the picture scrim, which
  // paints its veil over it (content.js). Registered non-inherited, so an element never
  // sees an ancestor's. `none` and the other keywords become an empty shadow, which keeps
  // the scrim's shadow list valid; `inherit` takes the parent's, as box-shadow does.
  const OWN_SHADOW = '--omashade-own-shadow';
  // Every background also carries its source color, so the page's own background can be read
  // (content.js detectSite) without switching the theme off. Typed as a color, var() and
  // color-mix() arrive resolved; anything else counts as transparent.
  const PAGE_BG = '--omashade-page-bg';
  const PAGE_SCHEME = '--omashade-page-scheme';
  const OWN_PROPERTIES = `@property ${OWN_SHADOW}{syntax:"*";inherits:false}` +
    `@property ${PAGE_BG}{syntax:"<color>";inherits:false;initial-value:transparent}`;
  // The color in a background shorthand: a literal one, else its only var().
  function backgroundColorOf(value) {
    const tokens = splitTop(value, ' ');
    const vars = tokens.filter((t) => t.startsWith('var('));
    return tokens.find((t) => C.parse(t)) || (vars.length === 1 ? vars[0] : 'transparent');
  }
  function ownShadow(value) {
    const v = value.trim().toLowerCase();
    if (v === 'inherit') return v;
    return KEYWORDS.has(v) ? '0 0 #0000' : value;
  }

  function roleOf(prop) {
    if (prop === 'background-color' || prop === 'background-image' || prop === 'background') return 'bg';
    if (TEXT_PROPS.has(prop)) return 'text';
    if (prop === 'box-shadow' || prop === 'text-shadow') return 'shadow';
    if (prop === 'scrollbar-color') return 'scrollbar';
    if (/^(border|outline|column-rule)/.test(prop) && (prop.endsWith('color') || VAR_SHORTHANDS.includes(prop))) return 'border';
    if (prop === 'text-decoration' || prop === 'text-emphasis' || prop === '-webkit-text-stroke') return 'text';
    return null;
  }

  // The index after a quoted string that starts at `i`.
  function skipString(v, i) {
    const quote = v[i++];
    while (i < v.length && v[i] !== quote) i += v[i] === '\\' ? 2 : 1;
    return i + 1;
  }

  function matchParen(v, open) {
    let depth = 0;
    for (let i = open; i < v.length; i++) {
      const ch = v[i];
      if (ch === '"' || ch === "'") i = skipString(v, i) - 1;
      else if (ch === '(') depth++;
      else if (ch === ')' && --depth === 0) return i;
    }
    return v.length;
  }

  // Splits at a separator outside parentheses and strings; ' ' splits at any whitespace.
  function splitTop(v, sep) {
    const out = [];
    let depth = 0, from = 0;
    for (let i = 0; i < v.length; i++) {
      const ch = v[i];
      if (ch === '"' || ch === "'") i = skipString(v, i) - 1;
      else if (ch === '(') depth++;
      else if (ch === ')') depth--;
      else if (depth === 0 && (ch === sep || (sep === ' ' && /\s/.test(ch)))) {
        out.push(v.slice(from, i));
        from = i + 1;
      }
    }
    out.push(v.slice(from));
    return sep === ' ' ? out.filter(Boolean) : out;
  }

  const typedName = (role, name) => `--omashade-${role}--${name.slice(2)}`;

  function absolutize(inner, base) {
    const raw = inner.trim();
    const q = raw[0] === '"' || raw[0] === "'" ? raw[0] : '';
    const url = q ? raw.slice(1, -1) : raw;
    if (!base || !url || url[0] === '#' || /^(data|blob|https?|chrome-extension):/i.test(url)) return `url(${inner})`;
    try {
      return `url("${new URL(url, base).href.replace(/"/g, '%22')}")`;
    } catch {
      return `url(${inner})`;
    }
  }

  function mapColor(c, role, ctx) {
    return C.format(ctx.mapper.map(c, role));
  }

  // rgb(255 255 255 / var(--tw-bg-opacity)): literal channels, dynamic alpha.
  function legacyWithVarAlpha(fn, inner, role, ctx) {
    let [channels, alpha] = splitTop(inner, '/');
    let parts = channels.trim().split(/[\s,]+/);
    if (alpha === undefined) {
      parts = splitTop(inner, ',').map((p) => p.trim());
      if (parts.length !== 4) return null;
      alpha = parts.pop();
    }
    if (parts.length !== 3 || parts.some((p) => p.includes('('))) return null;
    const c = C.parse(`${fn.replace('a', '')}(${parts.join(' ')})`);
    if (!c) return null;
    const m = ctx.mapper.map(c, role);
    return `rgb(${Math.round(m.r)} ${Math.round(m.g)} ${Math.round(m.b)} / ${transformValue(alpha.trim(), role, ctx)})`;
  }

  // A literal low alpha (< 0.25) on rgb()/hsl() with var() channels, e.g. Material 3 state
  // layers `rgba(var(--gm3-sys-color-on-surface-rgb, 31,31,31), 0.12)`.
  function literalLowAlpha(inner) {
    let parts = splitTop(inner, '/');
    if (parts.length < 2) parts = splitTop(inner, ',');
    const m = parts.length > 1 && /^(\d*\.?\d+)(%?)$/.exec(parts.at(-1).trim());
    const a = m ? parseFloat(m[1]) / (m[2] ? 100 : 1) : 0;
    return a > 0 && a < 0.25;
  }

  function transformFn(name, inner, role, ctx) {
    const fn = name.toLowerCase();
    if (fn === 'url') return absolutize(inner, ctx.base);
    if (fn === 'var') {
      const comma = inner.indexOf(',');
      const varName = (comma < 0 ? inner : inner.slice(0, comma)).trim();
      const fallback = comma < 0 ? undefined : inner.slice(comma + 1);
      if (!varName.startsWith('--') || varName.startsWith('--omashade-')) return `${name}(${inner})`;
      // rgba(var(--on-surface-rgb, 31,31,31), .38): while the variable is undefined, the
      // channel triple in its fallback is the color that renders.
      const triple = ctx.channelFn && fallback !== undefined && parseTriple(fallback.trim(), ctx.channelFn);
      const fb = fallback === undefined ? ''
        : triple ? `,${formatTriple(triple, ctx.mapper.map(triple.color, role))}`
          : `,${transformValue(fallback, role, ctx)}`;
      // The original variable is the fallback: it covers non-color variables (widths in a
      // border shorthand) and variables defined somewhere this extension could not read.
      return `var(${typedName(role, varName)}, var(${varName}${fb}))`;
    }
    let channelFn = null;
    let innerRole = role;
    if (COLOR_FNS.has(fn)) {
      const c = C.parse(`${fn}(${inner})`);
      if (c) return mapColor(c, role, ctx);
      if (inner.includes('var(') && !/\bfrom\b/.test(inner)) {
        if (CHANNEL_FNS.has(fn)) {
          const lit = legacyWithVarAlpha(fn, inner, role, ctx);
          if (lit) return lit;
          channelFn = fn;
          if (role === 'bg' && literalLowAlpha(inner)) innerRole = 'text';
        }
      }
    }
    // Channel context covers var() chains directly inside rgb()/hsl(), nothing deeper.
    const outer = ctx.channelFn;
    ctx.channelFn = channelFn;
    try {
      return `${name}(${transformValue(inner, innerRole, ctx)})`;
    } finally {
      ctx.channelFn = outer;
    }
  }

  const ZERO_LEN = /^[-+]?0*\.?0+([a-z]+)?$/i;
  const LENGTHISH = /^([-+]?[\d.]|calc\(|min\(|max\(|clamp\()/i;

  // "0 0 0 3px blue" (no blur, real spread) is a ring or a border drawn with box-shadow,
  // not a soft shadow, so it maps like a border.
  function shadowItemRole(item) {
    const lengths = splitTop(item, ' ').filter((t) => LENGTHISH.test(t));
    return lengths.length >= 4 && ZERO_LEN.test(lengths[2]) && !ZERO_LEN.test(lengths[3]) ? 'border' : 'shadow';
  }

  function transformValue(v, role, ctx) {
    // url() depends on the sheet's base URL and channel triples on the function around them.
    const cache = ctx.channelFn || v.includes('url(') ? null : (ctx.values[role] ||= new Map());
    let out = cache?.get(v);
    if (out !== undefined) return out;
    if (role === 'shadow') out = splitTop(v, ',').map((item) => rewrite(item, shadowItemRole(item), ctx)).join(',');
    else if (role === 'scrollbar') {
      const parts = splitTop(v, ' ');
      out = parts.length === 2 ? `${rewrite(parts[0], 'border', ctx)} ${rewrite(parts[1], 'bg', ctx)}` : rewrite(v, 'border', ctx);
    } else out = rewrite(v, role, ctx);
    if (cache) {
      if (cache.size > 20000) cache.clear();
      cache.set(v, out);
    }
    return out;
  }

  // A string, a hex color, a word (with its opening parenthesis), a number with its unit,
  // or any other single character.
  const TOKEN = /(["'])(?:\\[^]|(?!\1)[^\\])*\1?|#[\da-f]+(?![\w\u0080-\uffff-])|-{0,2}[a-z_\u0080-\uffff][\w\u0080-\uffff-]*\(?|[\d.][\w.%\u0080-\uffff-]*|[^]/giy;

  function rewrite(v, role, ctx) {
    let out = '';
    for (let i = 0; i < v.length;) {
      TOKEN.lastIndex = i;
      const word = TOKEN.exec(v)[0];
      i += word.length;
      if (word.endsWith('(') && word.length > 1) {
        const end = matchParen(v, i - 1);
        out += transformFn(word.slice(0, -1), v.slice(i, end), role, ctx);
        i = end + 1;
        continue;
      }
      const ch = word[0];
      const c = ch === '#' ? C.hexToRgb(word) : /[a-z]/i.test(ch) ? C.named(word) : null;
      out += c ? mapColor(c, role, ctx) : word;
    }
    return out;
  }

  // "255, 255, 255" (rgb channels) or "222.2 84% 4.9%" (hsl channels) as used by
  // Bootstrap's --bs-*-rgb and shadcn/Tailwind's hsl(var(--background)).
  const TRIPLE_RE = /^(-?[\d.]+)(deg)?(\s*,\s*|\s+)([\d.]+%?)(\s*,\s*|\s+)([\d.]+%?)$/;

  // `fn` is the rgb()/hsl() the triple fills in, when known: hsl(var(--x, 120 100 50)) holds
  // HSL numbers. Without it (a custom property's own value), percentages mark HSL.
  function parseTriple(v, fn) {
    const m = TRIPLE_RE.exec(v);
    if (!m) return null;
    const [, a, deg, sep, b, , c] = m;
    if (fn ? fn.startsWith('hsl') : b.endsWith('%') && c.endsWith('%')) {
      const color = C.parse(`hsl(${a} ${b} ${c})`);
      return color && { kind: 'hsl', color, sep, deg: deg || '' };
    }
    if (b.endsWith('%') || c.endsWith('%') || deg) return null;
    const nums = [a, b, c].map(Number);
    if (nums.some((x) => !(x >= 0 && x <= 255))) return null;
    return { kind: 'rgb', color: { r: nums[0], g: nums[1], b: nums[2], a: 1 }, sep };
  }

  const r1 = (x) => Math.round(x * 10) / 10;

  function formatTriple(t, c) {
    if (t.kind === 'rgb') return [c.r, c.g, c.b].map(Math.round).join(t.sep);
    const hsl = C.rgbToHsl(c);
    return `${r1(hsl.h)}${t.deg}${t.sep}${r1(hsl.s * 100)}%${t.sep}${r1(hsl.l * 100)}%`;
  }

  // [name, value] pairs for --omashade-<role>--name, one per role. Non-colors pass through
  // so redeclarations cannot inherit an ancestor's mapped color.
  function typedVars(name, value, ctx) {
    const raw = value.trim();
    // An empty custom property is a valid redeclaration, not an absent one. Whitespace
    // keeps setProperty() from treating the mapped copy as a request to remove it.
    if (!raw) return ROLES.map((role) => [typedName(role, name), ' ']);
    if (raw.length > 4000) return ROLES.map((role) => [typedName(role, name), `var(${name})`]);
    const triple = parseTriple(raw);
    if (triple) return ROLES.map((role) => [typedName(role, name), formatTriple(triple, ctx.mapper.map(triple.color, role))]);
    // A keyword redeclaration (.ghost { --btn: transparent }) must also shadow the
    // ancestor's typed copies, or the ancestor's mapped color leaks through.
    if (KEYWORDS.has(raw.toLowerCase())) return ROLES.map((role) => [typedName(role, name), raw]);
    const first = transformValue(raw, ROLES[0], ctx);
    // Non-color values must shadow inherited mapped copies too. They also remain useful
    // unchanged when var() supplies a width or opacity in a color-bearing declaration.
    return ROLES.map((role, i) => [typedName(role, name), i === 0 ? first : transformValue(raw, role, ctx)]);
  }

  // The longhands a shorthand resets, as the browser expands them.
  const longhandSets = new Map();
  function longhandsOf(sh) {
    let set = longhandSets.get(sh);
    if (!set) {
      const { style } = document.createElement('i');
      style.setProperty(sh, 'initial');
      longhandSets.set(sh, (set = new Set(style)));
    }
    return set;
  }

  // What a property needs: 'color' (mapped), 'geometry' or '' (nothing, its value is never
  // read). Geometry is the uncolored longhands a re-emitted var() shorthand resets
  // (background-size, border-width ...). Every rule's own values for them are mirrored too,
  // so a shorthand copied after the page's sheets cannot override a later rule's size: among
  // the mirrors they cascade exactly as among their sources.
  const kinds = new Map([['all', 'all'], ['color-scheme', 'scheme']]);
  function kindOf(prop) {
    let kind = kinds.get(prop);
    if (kind === undefined) {
      kind = roleOf(prop) ? 'color' : VAR_SHORTHANDS.some((sh) => longhandsOf(sh).has(prop)) ? 'geometry' : '';
      kinds.set(prop, kind);
    }
    return kind;
  }

  // An element whose mask is an image paints its icon glyph via background-color, so
  // that color acts as foreground ink rather than a background surface. Exclude large
  // masked decorative gradients (like Gemini's full-page radial glow).
  function hasUrlMask(style) {
    const mask = style.getPropertyValue('mask-image') ||
      style.getPropertyValue('-webkit-mask-image') ||
      style.getPropertyValue('mask') || '';
    if (!/\burl\(/.test(mask)) return false;
    const bgImg = style.getPropertyValue('background-image') || style.getPropertyValue('background') || '';
    if (/gradient\(/i.test(bgImg)) return false;
    for (const dim of [style.getPropertyValue('width'), style.getPropertyValue('height')]) {
      if (!dim) continue;
      if (/(%|v[whib]|vmin|vmax)/i.test(dim) || parseFloat(dim) > 64) return false;
    }
    return true;
  }

  // Monochrome Google Material icon sprites/PNGs carry their polarity in the asset name
  // (*_black_20dp.png, *_gm_grey_*.png, *_white_20dp.png, ita_sprite*.png). Flip only
  // when the icon polarity disagrees with the active palette mode and the rule has no
  // left-padding text layout or filter of its own.
  const DARK_ICON_URL = /gstatic\.com\/(?:images\/icons\/material\/[^"')\s]*_(?:black|gm_grey|grey[6-9]00)_|inputtools\/images\/ita_sprite)/i;
  const LIGHT_ICON_URL = /gstatic\.com\/images\/icons\/material\/[^"')\s]*_white_/i;
  function iconFilterFor(val, style, ctx) {
    if (!val || !val.includes('url(') || style.getPropertyValue('filter')) return '';
    const pl = parseFloat(style.getPropertyValue('padding-left') || style.getPropertyValue('padding-inline-start') || '0');
    if (pl >= 16) return '';
    if (ctx.mapper.mode === 'dark' && DARK_ICON_URL.test(val)) return 'filter:var(--omashade-icon-filter,invert(1) brightness(0.92));';
    if (ctx.mapper.mode === 'light' && LIGHT_ICON_URL.test(val)) return 'filter:invert(1);';
    return '';
  }

  // Every color declaration is re-emitted, even unchanged keywords, so the override sheets
  // cascade among themselves exactly like their sources. `all` (keyframes) repeats the
  // uncolored declarations too.
  function renderDecls(style, ctx, all = false, rule = null) {
    let masked;
    let iconFilter = '';
    const end = (s, prop) => (s.getPropertyPriority(prop) ? '!important;' : ';');
    const paint = (prop, v, end) => {
      const surface = prop === 'background-color' || prop === 'background';
      const mapped = transformValue(v, surface && (masked ??= hasUrlMask(style)) ? 'text' : roleOf(prop), ctx);
      let css = `${prop}:${mapped}${end}`;
      if (surface && !all) css += `${PAGE_BG}:${prop === 'background' ? backgroundColorOf(v) : v}${end}`;
      if (prop === 'box-shadow') css += `${OWN_SHADOW}:${ownShadow(mapped)}${end}`;
      if (prop === 'background-image' || prop === 'background') iconFilter ||= iconFilterFor(v, style, ctx);
      return css;
    };
    let out = '';
    const pending = [];
    for (let i = 0, n = style.length; i < n; i++) {
      const prop = style[i];
      if (prop.startsWith('--')) {
        if (prop.startsWith('--omashade-')) continue;
        const v = style.getPropertyValue(prop);
        const e = end(style, prop);
        if (all) out += `${prop}:${v}${e}`;
        for (const [k, tv] of typedVars(prop, v, ctx)) out += `${k}:${tv}${e}`;
        continue;
      }
      const kind = kindOf(prop);
      if (!kind && !all) continue;
      const v = style.getPropertyValue(prop);
      if (!v) {
        pending.push(prop);
        continue;
      }
      const e = end(style, prop);
      if (kind === 'color') {
        out += paint(prop, v, e);
        // Elements under such rules may hold text over a picture the theme cannot recolor.
        if (prop === 'background-image' && rule && v.includes('url(')) ctx.onImageRule?.(rule.selectorText);
      } else if (kind === 'all' && !all) {
        for (const p of [...RESET_PROPS, PAGE_BG]) out += `${p}:${v}${e}`;
        out += `${OWN_SHADOW}:${ownShadow(v)}${e}`;
      } else {
        if (kind === 'scheme') out += `${PAGE_SCHEME}:${v}${e}`;
        if (kind === 'geometry' || all) out += `${prop}:${v}${e}`;
      }
    }
    if (pending.length) {
      // Longhands without a value were set by a var() shorthand. The rule's own longhands
      // (background-size after background) follow it, as in the source.
      const found = [];
      let head = '';
      const take = (from, prefix = '') => {
        for (const sh of VAR_SHORTHANDS) {
          if (found.includes(sh) || !pending.some((lh) => longhandsOf(sh).has(lh))) continue;
          const v = from.getPropertyValue(prefix + sh);
          if (!v.includes('var(')) continue;
          found.push(sh);
          head += paint(sh, v, end(from, prefix + sh));
        }
      };
      take(style);
      // background: var(--x) url(a.png); background-size: 10px -> the CSSOM keeps no text
      // for the shorthand at all, so it is recovered from the sheet's source text.
      if (rule && pending.some((lh) => roleOf(lh) && !found.some((sh) => longhandsOf(sh).has(lh)))) {
        const raw = ctx.rawStyle?.(rule);
        if (raw) take(raw, RAW);
      }
      out = head + out;
    }
    return out + iconFilter;
  }

  // The at-rule a block repeats around its mirrored rules.
  function blockHead(rule) {
    if (rule instanceof CSSMediaRule) return `@media ${rule.media.mediaText}`;
    if (rule instanceof CSSSupportsRule) return `@supports ${rule.conditionText}`;
    if (rule instanceof CSSLayerBlockRule) return `@layer ${rule.name}`;
    const text = rule.cssText; // @container, @scope, @starting-style
    return text.slice(0, text.indexOf('{')).trim();
  }

  // Each source rule renders to at most one top-level rule, so an override sheet can be
  // kept index-aligned with its source and patched rule by rule. Results are kept, except
  // for blocks, whose inner rules can change on their own.
  function renderRule(rule, ctx) {
    const cached = ctx.rules.get(rule);
    if (cached !== undefined) return cached;
    let out = '';
    if (rule instanceof CSSStyleRule) {
      const decls = renderDecls(rule.style, ctx, false, rule);
      const nested = rule.cssRules.length ? renderRules(rule.cssRules, ctx) : '';
      if (decls || nested) out = `${rule.selectorText}{${decls}${nested}}`;
      if (nested) return out;
    } else if (rule instanceof CSSNestedDeclarations) {
      out = renderDecls(rule.style, ctx);
    } else if ((rule instanceof CSSLayerBlockRule && !rule.name) || (rule instanceof CSSImportRule && rule.layerName === '')) {
      // An anonymous layer cannot be re-entered (a copy would become a new, later layer),
      // so the owner rewrites it in place.
      ctx.onAnonLayer(rule);
      return '';
    } else if (rule instanceof CSSImportRule) {
      let inner = rule.styleSheet ? ctx.renderImport(rule.styleSheet, rule.href) : '';
      if (inner && rule.layerName) inner = `@layer ${rule.layerName}{${inner}}`;
      if (inner && rule.supportsText) inner = `@supports (${rule.supportsText}){${inner}}`;
      return inner && `@media ${rule.media.mediaText || 'all'}{${inner}}`;
    } else if (rule instanceof CSSGroupingRule) {
      const inner = renderRules(rule.cssRules, ctx);
      return inner && `${blockHead(rule)}{${inner}}`;
    } else if (rule instanceof CSSKeyframesRule) {
      // Always mirrored, colored or not: a later same-name @keyframes must keep winning.
      for (const kf of rule.cssRules) out += `${kf.keyText}{${renderDecls(kf.style, ctx, true)}}`;
      out = `@keyframes ${CSS.escape(rule.name)}{${out}}`;
    } else if (rule instanceof CSSPropertyRule) {
      ctx.onProperty(rule);
    } else if (rule instanceof CSSNamespaceRule) {
      out = rule.cssText;
    }
    ctx.rules.set(rule, out);
    return out;
  }

  // Typed copies of a registered custom property get the same inheritance and a mapped
  // initial value (inherits:false must not let a parent's copy leak into children).
  function propertyRules(rule, ctx) {
    const syntax = (rule.syntax || '*').trim();
    const universal = syntax === '*' || syntax === '"*"' || syntax === "'*'";
    if (!universal && !syntax.includes('<color>')) return '';
    const init = rule.initialValue;
    let out = '';
    for (const role of ROLES) {
      let value = null;
      if (init !== null && init !== undefined && init !== '') {
        const tv = typedVars(rule.name, init, ctx).find(([k]) => k === typedName(role, rule.name));
        value = tv ? tv[1] : init;
      }
      if (!universal && value === null) continue;
      out += `@property ${typedName(role, rule.name)}{syntax:${universal ? "'*'" : JSON.stringify(syntax)};inherits:${rule.inherits ? 'true' : 'false'};${value !== null ? `initial-value:${value};` : ''}}`;
    }
    return out;
  }

  // Source text whose shorthands are renamed to custom properties, which keep their value
  // as written where the CSSOM would drop it (see renderDecls).
  const RAW = '--omashade-raw-';
  const RAW_SHORTHAND = new RegExp(`([{;]\\s*)(${VAR_SHORTHANDS.join('|')})(?=\\s*:)`, 'gi');
  const rawText = (css) => css.replace(/\/\*[^]*?\*\//g, '')
    .replace(RAW_SHORTHAND, (_, before, prop) => before + RAW + prop.toLowerCase());

  function renderRules(rules, ctx) {
    let out = '';
    for (let i = 0; i < rules.length; i++) out += renderRule(rules[i], ctx);
    return out;
  }

  root.OmashadeTransform = {
    OWN_SHADOW,
    OWN_PROPERTIES,
    PAGE_BG,
    PAGE_SCHEME,
    backgroundColorOf,
    ownShadow,
    ROLES,
    VAR_SHORTHANDS,
    roleOf,
    hasUrlMask,
    transformValue,
    typedName,
    typedVars,
    parseTriple,
    renderDecls,
    renderRule,
    renderRules,
    propertyRules,
    rawText,
  };
})(globalThis);
