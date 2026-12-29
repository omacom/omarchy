/* Omarchy chrome and full semantic palette for T3 Code.
   omarchy-theme-set-t3code prepends --omarchy-radius from Hyprland's
   decoration:rounding, so corners follow the theme and `omarchy hyprland corners`.
   Palette tokens map T3 Code's semantic and Tailwind utility colors onto the
   active Omarchy theme so diffs, git status, badges, pills, and stage artwork
   never fall back to un-themed stock Tailwind hues. */

:root, .dark {
  /* The fontconfig alias `omarchy font set` writes. Naming it twice keeps
     Chromium from shrinking a lone `monospace` to its 13px default. Explicit
     user font selections in T3 Code's Typography settings apply inline on
     <html> and still override this default. */
  --font-sans: monospace, monospace;
  --font-mono: monospace, monospace;
  --default-font-family: var(--font-sans);
  --radius: var(--omarchy-radius);
}
html, body { font-family: var(--font-sans) !important; }

/* Semantic tokens and Tailwind palette remapping. Matched at higher specificity
   than T3 Code's `:root:is(.dark, .dark *)` defaults so both light and dark
   Omarchy themes win cleanly. Optional hues fall back to `accent` via
   gradient_start so partial custom palettes still render without unresolved
   placeholders. */
:root,
:root:is(.dark, .dark *),
html[data-theme-id]:not([data-theme-id=""]) {
  --omarchy-fg: {{ foreground }};
  --omarchy-accent: {{ accent }};
  --omarchy-red: {{ gradient_start red accent }};
  --omarchy-orange: {{ gradient_start orange accent }};
  --omarchy-yellow: {{ gradient_start yellow accent }};
  --omarchy-green: {{ gradient_start green accent }};
  --omarchy-cyan: {{ gradient_start cyan accent }};
  --omarchy-blue: {{ gradient_start blue accent }};
  --omarchy-magenta: {{ gradient_start magenta accent }};

  --primary-foreground: var(--app-theme-accent-foreground);
  --message-action-foreground: var(--app-theme-accent-foreground);

  --success: var(--omarchy-green);
  --success-foreground: color-mix(in srgb, var(--omarchy-green) 55%, var(--omarchy-fg));
  --info: var(--omarchy-blue);
  --info-foreground: color-mix(in srgb, var(--omarchy-blue) 55%, var(--omarchy-fg));
  --guest: var(--omarchy-magenta);
  --guest-foreground: color-mix(in srgb, var(--omarchy-magenta) 55%, var(--omarchy-fg));

  --stage-art-top: {{ accent }};
  --stage-art-mid: {{ mix background accent 55% }};
  --stage-art-bottom: {{ mix background accent 25% }};

  /* Context chips (file links, mentions, skills, PRs, threads, docs, citations).
     T3 Code writes hardcoded OKLCH hues inline on <html>, so !important is
     required here. Lightness clamping preserves each theme's hue/chroma while
     maintaining >= 4.5:1 contrast on both canvas and elevated message bubbles. */
  --context-chip-file: light-dark(oklch(from color-mix(in srgb, var(--omarchy-accent) 65%, var(--omarchy-fg)) min(l, .45) c h), oklch(from color-mix(in srgb, var(--omarchy-accent) 65%, var(--omarchy-fg)) max(l, .805) c h)) !important;
  --context-chip-image: light-dark(oklch(from color-mix(in srgb, var(--omarchy-cyan) 65%, var(--omarchy-fg)) min(l, .45) c h), oklch(from color-mix(in srgb, var(--omarchy-cyan) 65%, var(--omarchy-fg)) max(l, .805) c h)) !important;
  --context-chip-video: light-dark(oklch(from color-mix(in srgb, var(--omarchy-orange) 65%, var(--omarchy-fg)) min(l, .45) c h), oklch(from color-mix(in srgb, var(--omarchy-orange) 65%, var(--omarchy-fg)) max(l, .805) c h)) !important;
  --context-chip-mention: light-dark(oklch(from color-mix(in srgb, var(--omarchy-cyan) 65%, var(--omarchy-fg)) min(l, .45) c h), oklch(from color-mix(in srgb, var(--omarchy-cyan) 65%, var(--omarchy-fg)) max(l, .805) c h)) !important;
  --context-chip-terminal: light-dark(oklch(from color-mix(in srgb, var(--omarchy-green) 65%, var(--omarchy-fg)) min(l, .45) c h), oklch(from color-mix(in srgb, var(--omarchy-green) 65%, var(--omarchy-fg)) max(l, .805) c h)) !important;
  --context-chip-element: light-dark(oklch(from color-mix(in srgb, var(--omarchy-yellow) 65%, var(--omarchy-fg)) min(l, .45) c h), oklch(from color-mix(in srgb, var(--omarchy-yellow) 65%, var(--omarchy-fg)) max(l, .805) c h)) !important;
  --context-chip-preview-annotation: light-dark(oklch(from color-mix(in srgb, var(--omarchy-yellow) 65%, var(--omarchy-fg)) min(l, .45) c h), oklch(from color-mix(in srgb, var(--omarchy-yellow) 65%, var(--omarchy-fg)) max(l, .805) c h)) !important;
  --context-chip-review-comment: light-dark(oklch(from color-mix(in srgb, var(--omarchy-magenta) 65%, var(--omarchy-fg)) min(l, .45) c h), oklch(from color-mix(in srgb, var(--omarchy-magenta) 65%, var(--omarchy-fg)) max(l, .805) c h)) !important;
  --context-chip-pull-request: light-dark(oklch(from color-mix(in srgb, var(--omarchy-blue) 65%, var(--omarchy-fg)) min(l, .45) c h), oklch(from color-mix(in srgb, var(--omarchy-blue) 65%, var(--omarchy-fg)) max(l, .805) c h)) !important;
  --context-chip-pr-open: light-dark(oklch(from color-mix(in srgb, var(--omarchy-green) 65%, var(--omarchy-fg)) min(l, .45) c h), oklch(from color-mix(in srgb, var(--omarchy-green) 65%, var(--omarchy-fg)) max(l, .805) c h)) !important;
  --context-chip-pr-draft: light-dark(oklch(from {{ mix background foreground 60% }} min(l, .45) c h), oklch(from {{ mix background foreground 60% }} max(l, .805) c h)) !important;
  --context-chip-pr-merged: light-dark(oklch(from color-mix(in srgb, var(--omarchy-magenta) 65%, var(--omarchy-fg)) min(l, .45) c h), oklch(from color-mix(in srgb, var(--omarchy-magenta) 65%, var(--omarchy-fg)) max(l, .805) c h)) !important;
  --context-chip-pr-closed: light-dark(oklch(from color-mix(in srgb, var(--omarchy-red) 65%, var(--omarchy-fg)) min(l, .45) c h), oklch(from color-mix(in srgb, var(--omarchy-red) 65%, var(--omarchy-fg)) max(l, .805) c h)) !important;
  --context-chip-skill: light-dark(oklch(from color-mix(in srgb, var(--omarchy-magenta) 65%, var(--omarchy-fg)) min(l, .45) c h), oklch(from color-mix(in srgb, var(--omarchy-magenta) 65%, var(--omarchy-fg)) max(l, .805) c h)) !important;
  --context-chip-model: light-dark(oklch(from color-mix(in srgb, var(--omarchy-yellow) 65%, var(--omarchy-fg)) min(l, .45) c h), oklch(from color-mix(in srgb, var(--omarchy-yellow) 65%, var(--omarchy-fg)) max(l, .805) c h)) !important;
  --context-chip-thread: light-dark(oklch(from color-mix(in srgb, var(--omarchy-cyan) 65%, var(--omarchy-fg)) min(l, .45) c h), oklch(from color-mix(in srgb, var(--omarchy-cyan) 65%, var(--omarchy-fg)) max(l, .805) c h)) !important;
  --context-chip-environment: light-dark(oklch(from color-mix(in srgb, var(--omarchy-green) 65%, var(--omarchy-fg)) min(l, .45) c h), oklch(from color-mix(in srgb, var(--omarchy-green) 65%, var(--omarchy-fg)) max(l, .805) c h)) !important;
  --context-chip-citation: light-dark(oklch(from color-mix(in srgb, var(--omarchy-blue) 65%, var(--omarchy-fg)) min(l, .45) c h), oklch(from color-mix(in srgb, var(--omarchy-blue) 65%, var(--omarchy-fg)) max(l, .805) c h)) !important;
  --context-chip-doc-pdf: light-dark(oklch(from color-mix(in srgb, var(--omarchy-red) 65%, var(--omarchy-fg)) min(l, .45) c h), oklch(from color-mix(in srgb, var(--omarchy-red) 65%, var(--omarchy-fg)) max(l, .805) c h)) !important;
  --context-chip-doc-word: light-dark(oklch(from color-mix(in srgb, var(--omarchy-blue) 65%, var(--omarchy-fg)) min(l, .45) c h), oklch(from color-mix(in srgb, var(--omarchy-blue) 65%, var(--omarchy-fg)) max(l, .805) c h)) !important;
  --context-chip-doc-spreadsheet: light-dark(oklch(from color-mix(in srgb, var(--omarchy-green) 65%, var(--omarchy-fg)) min(l, .45) c h), oklch(from color-mix(in srgb, var(--omarchy-green) 65%, var(--omarchy-fg)) max(l, .805) c h)) !important;
  --context-chip-doc-slides: light-dark(oklch(from color-mix(in srgb, var(--omarchy-orange) 65%, var(--omarchy-fg)) min(l, .45) c h), oklch(from color-mix(in srgb, var(--omarchy-orange) 65%, var(--omarchy-fg)) max(l, .805) c h)) !important;
  --context-chip-doc-epub: light-dark(oklch(from color-mix(in srgb, var(--omarchy-magenta) 65%, var(--omarchy-fg)) min(l, .45) c h), oklch(from color-mix(in srgb, var(--omarchy-magenta) 65%, var(--omarchy-fg)) max(l, .805) c h)) !important;
  --context-chip-invalid: light-dark(oklch(from color-mix(in srgb, var(--omarchy-red) 55%, var(--omarchy-fg)) min(l, .45) c h), oklch(from color-mix(in srgb, var(--omarchy-red) 55%, var(--omarchy-fg)) max(l, .805) c h)) !important;

  /* Tailwind palette remapped to the active Omarchy theme.
     300/400 (used for dark-mode text) and 600/700 (used for light-mode text)
     mix toward `foreground` so contrast scales automatically in both modes. */
  --color-red-300: color-mix(in srgb, var(--omarchy-red) 55%, var(--omarchy-fg));
  --color-red-400: color-mix(in srgb, var(--omarchy-red) 70%, var(--omarchy-fg));
  --color-red-500: var(--omarchy-red);
  --color-red-600: color-mix(in srgb, var(--omarchy-red) 75%, var(--omarchy-fg));
  --color-red-700: color-mix(in srgb, var(--omarchy-red) 60%, var(--omarchy-fg));

  --color-rose-300: color-mix(in srgb, var(--omarchy-red) 55%, var(--omarchy-fg));
  --color-rose-400: color-mix(in srgb, var(--omarchy-red) 70%, var(--omarchy-fg));
  --color-rose-500: var(--omarchy-red);
  --color-rose-600: color-mix(in srgb, var(--omarchy-red) 75%, var(--omarchy-fg));
  --color-rose-700: color-mix(in srgb, var(--omarchy-red) 60%, var(--omarchy-fg));

  --color-orange-400: color-mix(in srgb, var(--omarchy-orange) 70%, var(--omarchy-fg));
  --color-orange-500: var(--omarchy-orange);
  --color-orange-600: color-mix(in srgb, var(--omarchy-orange) 70%, var(--omarchy-fg));

  --color-amber-300: color-mix(in srgb, var(--omarchy-yellow) 55%, var(--omarchy-fg));
  --color-amber-400: color-mix(in srgb, var(--omarchy-yellow) 70%, var(--omarchy-fg));
  --color-amber-500: var(--omarchy-yellow);
  --color-amber-600: color-mix(in srgb, var(--omarchy-yellow) 75%, var(--omarchy-fg));
  --color-amber-700: color-mix(in srgb, var(--omarchy-yellow) 60%, var(--omarchy-fg));

  --color-yellow-400: color-mix(in srgb, var(--omarchy-yellow) 70%, var(--omarchy-fg));
  --color-yellow-500: var(--omarchy-yellow);
  --color-yellow-600: color-mix(in srgb, var(--omarchy-yellow) 70%, var(--omarchy-fg));

  --color-emerald-300: color-mix(in srgb, var(--omarchy-green) 55%, var(--omarchy-fg));
  --color-emerald-400: color-mix(in srgb, var(--omarchy-green) 70%, var(--omarchy-fg));
  --color-emerald-500: var(--omarchy-green);
  --color-emerald-600: color-mix(in srgb, var(--omarchy-green) 75%, var(--omarchy-fg));
  --color-emerald-700: color-mix(in srgb, var(--omarchy-green) 60%, var(--omarchy-fg));

  --color-green-400: color-mix(in srgb, var(--omarchy-green) 70%, var(--omarchy-fg));
  --color-green-500: var(--omarchy-green);
  --color-green-600: color-mix(in srgb, var(--omarchy-green) 70%, var(--omarchy-fg));

  --color-lime-400: color-mix(in srgb, var(--omarchy-green) 65%, var(--omarchy-fg));
  --color-lime-500: var(--omarchy-green);
  --color-lime-600: color-mix(in srgb, var(--omarchy-green) 70%, var(--omarchy-fg));

  --color-teal-300: color-mix(in srgb, var(--omarchy-cyan) 55%, var(--omarchy-fg));
  --color-teal-400: color-mix(in srgb, var(--omarchy-cyan) 70%, var(--omarchy-fg));
  --color-teal-500: var(--omarchy-cyan);
  --color-teal-600: color-mix(in srgb, var(--omarchy-cyan) 70%, var(--omarchy-fg));

  --color-cyan-400: color-mix(in srgb, var(--omarchy-cyan) 70%, var(--omarchy-fg));
  --color-cyan-500: var(--omarchy-cyan);
  --color-cyan-600: color-mix(in srgb, var(--omarchy-cyan) 70%, var(--omarchy-fg));

  --color-sky-300: color-mix(in srgb, var(--omarchy-cyan) 55%, var(--omarchy-fg));
  --color-sky-400: color-mix(in srgb, var(--omarchy-blue) 70%, var(--omarchy-fg));
  --color-sky-500: var(--omarchy-blue);
  --color-sky-600: color-mix(in srgb, var(--omarchy-blue) 75%, var(--omarchy-fg));
  --color-sky-700: color-mix(in srgb, var(--omarchy-blue) 60%, var(--omarchy-fg));

  --color-blue-400: color-mix(in srgb, var(--omarchy-blue) 70%, var(--omarchy-fg));
  --color-blue-500: var(--omarchy-blue);
  --color-blue-600: color-mix(in srgb, var(--omarchy-blue) 75%, var(--omarchy-fg));
  --color-blue-700: color-mix(in srgb, var(--omarchy-blue) 60%, var(--omarchy-fg));

  --color-indigo-300: color-mix(in srgb, var(--omarchy-blue) 55%, var(--omarchy-fg));
  --color-indigo-400: color-mix(in srgb, var(--omarchy-blue) 70%, var(--omarchy-fg));
  --color-indigo-500: var(--omarchy-blue);
  --color-indigo-600: color-mix(in srgb, var(--omarchy-blue) 70%, var(--omarchy-fg));

  --color-violet-300: color-mix(in srgb, var(--omarchy-magenta) 55%, var(--omarchy-fg));
  --color-violet-400: color-mix(in srgb, var(--omarchy-magenta) 70%, var(--omarchy-fg));
  --color-violet-500: var(--omarchy-magenta);
  --color-violet-600: color-mix(in srgb, var(--omarchy-magenta) 75%, var(--omarchy-fg));
  --color-violet-700: color-mix(in srgb, var(--omarchy-magenta) 60%, var(--omarchy-fg));

  --color-purple-400: color-mix(in srgb, var(--omarchy-magenta) 70%, var(--omarchy-fg));
  --color-purple-500: var(--omarchy-magenta);
  --color-purple-600: color-mix(in srgb, var(--omarchy-magenta) 70%, var(--omarchy-fg));

  --color-fuchsia-300: color-mix(in srgb, var(--omarchy-magenta) 55%, var(--omarchy-fg));
  --color-fuchsia-400: color-mix(in srgb, var(--omarchy-magenta) 70%, var(--omarchy-fg));
  --color-fuchsia-500: var(--omarchy-magenta);
  --color-fuchsia-600: color-mix(in srgb, var(--omarchy-magenta) 70%, var(--omarchy-fg));

  --color-pink-400: color-mix(in srgb, var(--omarchy-magenta) 70%, var(--omarchy-fg));
  --color-pink-500: var(--omarchy-magenta);
  --color-pink-600: color-mix(in srgb, var(--omarchy-magenta) 70%, var(--omarchy-fg));
}

/* One radius for every framed surface, as the shell draws them. */
[data-slot="composer-host"],
[data-slot="menu-popup"],
[data-slot="popover-popup"],
[data-slot="dialog-popup"],
[data-slot="tooltip-popup"],
[data-slot="button"],
[data-slot="input"],
[data-slot="select-trigger"],
[data-thread-item],
[data-thread-details-card],
[data-user-message-bubble],
.chat-markdown-codeblock {
  border-radius: var(--omarchy-radius) !important;
}

/* Menus and dialogs: flat, lifted slightly off the canvas with a crisp frame. */
[data-slot="menu-popup"],
[data-slot="popover-popup"],
[data-slot="dialog-popup"] {
  background: {{ mix background foreground 6% }} !important;
  border: 1px solid {{ mix background foreground 28% }} !important;
  box-shadow: none !important;
}
[data-slot="tooltip-popup"] {
  background: {{ mix background foreground 6% }} !important;
  color: {{ foreground }} !important;
  border: 1px solid {{ mix background foreground 28% }} !important;
  box-shadow: none !important;
}

/* Controls: subtle border at rest, theme accent while focused. */
[data-slot="input"],
[data-slot="select-trigger"] {
  border-color: {{ mix background foreground 28% }} !important;
  box-shadow: none !important;
}
[data-slot="input"]:focus-within,
[data-slot="select-trigger"]:focus-visible {
  border-color: {{ accent }} !important;
}

/* Attached banners draw their own frame with the composer card. */
[data-slot="composer-host"]:not(:has([data-composer-banner-surface="attached"])) {
  background: {{ mix background foreground 4% }} !important;
  border: 1px solid {{ mix background foreground 25% }} !important;
  box-shadow: none !important;
}
[data-slot="composer-host"]:not(:has([data-composer-banner-surface="attached"])):focus-within {
  border-color: {{ accent }} !important;
  box-shadow: inset 0 0 0 1px {{ accent }} !important;
}

/* Segmented groups: separate framed buttons, accent-tinted when selected. */
[data-slot="toggle-group"][data-variant="segmented"] {
  background: transparent !important;
  border: 0 !important;
  box-shadow: none !important;
  padding: 0 !important;
  gap: 6px !important;
}
[data-slot="toggle-group"][data-variant="segmented"] [data-slot="separator"] {
  display: none !important;
}
[data-slot="toggle-group"][data-variant="segmented"] [data-slot="toggle"] {
  background: {{ mix background foreground 4% }} !important;
  color: {{ foreground }} !important;
  border: 1px solid {{ mix background foreground 25% }} !important;
  border-radius: var(--omarchy-radius) !important;
  box-shadow: none !important;
}
[data-slot="toggle-group"][data-variant="segmented"] [data-slot="toggle"]::before {
  box-shadow: none !important;
}
[data-slot="toggle-group"][data-variant="segmented"] [data-slot="toggle"]:hover:not([data-pressed]) {
  background: {{ mix background accent 12% }} !important;
  border-color: {{ mix background accent 35% }} !important;
}
[data-slot="toggle-group"][data-variant="segmented"] [data-slot="toggle"][data-pressed] {
  background: {{ mix background accent 24% }} !important;
  border-color: {{ accent }} !important;
  font-weight: 700;
}

[data-user-message-bubble] {
  border: 1px solid {{ mix background foreground 18% }} !important;
}
.chat-markdown-codeblock,
[data-thread-details-card] {
  border: 1px solid {{ mix background foreground 12% }} !important;
  box-shadow: none !important;
}

::-webkit-scrollbar { width: 8px; height: 8px; }
::-webkit-scrollbar-track { background: transparent; }
::-webkit-scrollbar-thumb { background: {{ muted }}; border-radius: var(--omarchy-radius); }
::-webkit-scrollbar-thumb:hover { background: {{ dark_foreground }}; }
[data-slot="scroll-area-thumb"] { background: {{ muted }} !important; }

::selection { background: {{ selection_background }}; color: {{ selection_foreground }}; }

/* Default red/green diff scheme only; leave T3 Code's blue/orange accessibility
   setting free to take over when active. --diffs-*-override and --trees-*
   already inherit from var(--diff-addition) / var(--diff-deletion). */
html[data-theme-id]:not([data-theme-id=""]):not([data-diff-color-scheme="blue-orange"]) {
  --diff-addition: var(--omarchy-green);
  --diff-addition-foreground: color-mix(in srgb, var(--omarchy-green) 55%, var(--omarchy-fg));
  --diff-deletion: var(--omarchy-red);
  --diff-deletion-foreground: color-mix(in srgb, var(--omarchy-red) 55%, var(--omarchy-fg));
  --diff-added-icon: color-mix(in srgb, var(--omarchy-green) 65%, var(--omarchy-fg));
  --diff-modified-icon: color-mix(in srgb, var(--omarchy-blue) 65%, var(--omarchy-fg));
}

/* Code block syntax remapping: T3 Code's environment-published theme loader
   does not forward `syntax`, so Markdown code blocks fall back to Pierre's
   fixed dark/light palettes (purple functions, neon orange variables, pink
   keywords). Remap those exact token colors onto the active Omarchy palette
   with OKLCH lightness clamping so both light and dark themes stay >= 4.5:1.
   Match both hex (static Shiki HTML) and rgb() (streaming React spans). */
/* Comments */
.chat-markdown-codeblock span[style*="#737373" i],
.chat-markdown-codeblock span[style*="rgb(115, 115, 115)"],
.chat-markdown-codeblock span[style*="#5c5c5c" i],
.chat-markdown-codeblock span[style*="rgb(92, 92, 92)"],
.chat-markdown-codeblock span[style*="#8a8a8a" i],
.chat-markdown-codeblock span[style*="rgb(138, 138, 138)"] {
  color: light-dark(oklch(from {{ mix dark_background foreground 55% }} min(l, .48) c h), oklch(from {{ mix dark_background foreground 55% }} max(l, .70) c h)) !important;
}
/* Punctuation & subtle operators */
.chat-markdown-codeblock span[style*="#636363" i],
.chat-markdown-codeblock span[style*="rgb(99, 99, 99)"],
.chat-markdown-codeblock span[style*="#4b4b4b" i],
.chat-markdown-codeblock span[style*="rgb(75, 75, 75)"] {
  color: light-dark(oklch(from {{ mix dark_background foreground 65% }} min(l, .48) c h), oklch(from {{ mix dark_background foreground 65% }} max(l, .70) c h)) !important;
}
/* Parameters */
.chat-markdown-codeblock span[style*="#a3a3a3" i],
.chat-markdown-codeblock span[style*="rgb(163, 163, 163)"] {
  color: light-dark(oklch(from {{ mix dark_background foreground 80% }} min(l, .48) c h), oklch(from {{ mix dark_background foreground 80% }} max(l, .70) c h)) !important;
}
/* Plain text, variables & shell arguments */
.chat-markdown-codeblock span[style*="#fafafa" i],
.chat-markdown-codeblock span[style*="rgb(250, 250, 250)"],
.chat-markdown-codeblock span[style*="#0a0a0a" i],
.chat-markdown-codeblock span[style*="rgb(10, 10, 10)"],
.chat-markdown-codeblock span[style*="#ffa359" i],
.chat-markdown-codeblock span[style*="rgb(255, 163, 89)"],
.chat-markdown-codeblock span[style*="#d47628" i],
.chat-markdown-codeblock span[style*="rgb(212, 118, 40)"],
.chat-markdown-codeblock span[style*="#8f4e17" i],
.chat-markdown-codeblock span[style*="rgb(143, 78, 23)"] {
  color: {{ foreground }} !important;
}
/* Functions & commands */
.chat-markdown-codeblock span[style*="#9d6afb" i],
.chat-markdown-codeblock span[style*="rgb(157, 106, 251)"],
.chat-markdown-codeblock span[style*="#693acf" i],
.chat-markdown-codeblock span[style*="rgb(105, 58, 207)"] {
  color: light-dark(oklch(from color-mix(in srgb, var(--omarchy-blue) 80%, var(--omarchy-fg)) min(l, .48) c h), oklch(from color-mix(in srgb, var(--omarchy-blue) 80%, var(--omarchy-fg)) max(l, .70) c h)) !important;
}
/* Decorators & CSS properties */
.chat-markdown-codeblock span[style*="#69b1ff" i],
.chat-markdown-codeblock span[style*="rgb(105, 177, 255)"],
.chat-markdown-codeblock span[style*="#009fff" i],
.chat-markdown-codeblock span[style*="rgb(0, 159, 255)"],
.chat-markdown-codeblock span[style*="#00609f" i],
.chat-markdown-codeblock span[style*="rgb(0, 96, 159)"],
.chat-markdown-codeblock span[style*="#1a85d4" i],
.chat-markdown-codeblock span[style*="rgb(26, 133, 212)"],
.chat-markdown-codeblock span[style*="#0d4c7d" i],
.chat-markdown-codeblock span[style*="rgb(13, 76, 125)"] {
  color: light-dark(oklch(from color-mix(in srgb, var(--omarchy-accent) 75%, var(--omarchy-fg)) min(l, .48) c h), oklch(from color-mix(in srgb, var(--omarchy-accent) 75%, var(--omarchy-fg)) max(l, .70) c h)) !important;
}
/* Types & classes */
.chat-markdown-codeblock span[style*="#d568ea" i],
.chat-markdown-codeblock span[style*="rgb(213, 104, 234)"],
.chat-markdown-codeblock span[style*="#a631be" i],
.chat-markdown-codeblock span[style*="rgb(166, 49, 190)"],
.chat-markdown-codeblock span[style*="#912ba7" i],
.chat-markdown-codeblock span[style*="rgb(145, 43, 167)"] {
  color: light-dark(oklch(from color-mix(in srgb, var(--omarchy-yellow) 80%, var(--omarchy-fg)) min(l, .48) c h), oklch(from color-mix(in srgb, var(--omarchy-yellow) 80%, var(--omarchy-fg)) max(l, .70) c h)) !important;
}
/* Keywords & tags */
.chat-markdown-codeblock span[style*="#ff678d" i],
.chat-markdown-codeblock span[style*="rgb(255, 103, 141)"],
.chat-markdown-codeblock span[style*="#d32a61" i],
.chat-markdown-codeblock span[style*="rgb(211, 42, 97)"],
.chat-markdown-codeblock span[style*="#b12251" i],
.chat-markdown-codeblock span[style*="rgb(177, 34, 81)"],
.chat-markdown-codeblock span[style*="#ff855e" i],
.chat-markdown-codeblock span[style*="rgb(255, 133, 94)"],
.chat-markdown-codeblock span[style*="#d5512f" i],
.chat-markdown-codeblock span[style*="rgb(213, 81, 47)"],
.chat-markdown-codeblock span[style*="#a43d23" i],
.chat-markdown-codeblock span[style*="rgb(164, 61, 35)"] {
  color: light-dark(oklch(from color-mix(in srgb, var(--omarchy-red) 80%, var(--omarchy-fg)) min(l, .48) c h), oklch(from color-mix(in srgb, var(--omarchy-red) 80%, var(--omarchy-fg)) max(l, .70) c h)) !important;
}
/* Constants & namespaces */
.chat-markdown-codeblock span[style*="#ffab16" i],
.chat-markdown-codeblock span[style*="rgb(255, 171, 22)"],
.chat-markdown-codeblock span[style*="#d5901c" i],
.chat-markdown-codeblock span[style*="rgb(213, 144, 28)"],
.chat-markdown-codeblock span[style*="#7e540e" i],
.chat-markdown-codeblock span[style*="rgb(126, 84, 14)"],
.chat-markdown-codeblock span[style*="#ffd452" i],
.chat-markdown-codeblock span[style*="rgb(255, 212, 82)"],
.chat-markdown-codeblock span[style*="#d5a910" i],
.chat-markdown-codeblock span[style*="rgb(213, 169, 16)"],
.chat-markdown-codeblock span[style*="#735b02" i],
.chat-markdown-codeblock span[style*="rgb(115, 91, 2)"] {
  color: light-dark(oklch(from color-mix(in srgb, var(--omarchy-yellow) 75%, var(--omarchy-fg)) min(l, .48) c h), oklch(from color-mix(in srgb, var(--omarchy-yellow) 75%, var(--omarchy-fg)) max(l, .70) c h)) !important;
}
/* Strings & attributes */
.chat-markdown-codeblock span[style*="#5ecc71" i],
.chat-markdown-codeblock span[style*="rgb(94, 204, 113)"],
.chat-markdown-codeblock span[style*="#199f43" i],
.chat-markdown-codeblock span[style*="rgb(25, 159, 67)"],
.chat-markdown-codeblock span[style*="#106a2b" i],
.chat-markdown-codeblock span[style*="rgb(16, 106, 43)"],
.chat-markdown-codeblock span[style*="#60d199" i],
.chat-markdown-codeblock span[style*="rgb(96, 209, 153)"],
.chat-markdown-codeblock span[style*="#18a46c" i],
.chat-markdown-codeblock span[style*="rgb(24, 164, 108)"],
.chat-markdown-codeblock span[style*="#0e6944" i],
.chat-markdown-codeblock span[style*="rgb(14, 105, 68)"] {
  color: light-dark(oklch(from color-mix(in srgb, var(--omarchy-green) 80%, var(--omarchy-fg)) min(l, .48) c h), oklch(from color-mix(in srgb, var(--omarchy-green) 80%, var(--omarchy-fg)) max(l, .70) c h)) !important;
}
/* Numbers, booleans, regex, escapes & operators */
.chat-markdown-codeblock span[style*="#61d5c0" i],
.chat-markdown-codeblock span[style*="rgb(97, 213, 192)"],
.chat-markdown-codeblock span[style*="#16a994" i],
.chat-markdown-codeblock span[style*="rgb(22, 169, 148)"],
.chat-markdown-codeblock span[style*="#0b685b" i],
.chat-markdown-codeblock span[style*="rgb(11, 104, 91)"],
.chat-markdown-codeblock span[style*="#64d1db" i],
.chat-markdown-codeblock span[style*="rgb(100, 209, 219)"],
.chat-markdown-codeblock span[style*="#17a5af" i],
.chat-markdown-codeblock span[style*="rgb(23, 165, 175)"],
.chat-markdown-codeblock span[style*="#0d6971" i],
.chat-markdown-codeblock span[style*="rgb(13, 105, 113)"],
.chat-markdown-codeblock span[style*="#08c0ef" i],
.chat-markdown-codeblock span[style*="rgb(8, 192, 239)"],
.chat-markdown-codeblock span[style*="#006781" i],
.chat-markdown-codeblock span[style*="rgb(0, 103, 129)"],
.chat-markdown-codeblock span[style*="#68cdf2" i],
.chat-markdown-codeblock span[style*="rgb(104, 205, 242)"],
.chat-markdown-codeblock span[style*="#1ca1c7" i],
.chat-markdown-codeblock span[style*="rgb(28, 161, 199)"],
.chat-markdown-codeblock span[style*="#0b5267" i],
.chat-markdown-codeblock span[style*="rgb(11, 82, 103)"] {
  color: light-dark(oklch(from color-mix(in srgb, var(--omarchy-cyan) 80%, var(--omarchy-fg)) min(l, .48) c h), oklch(from color-mix(in srgb, var(--omarchy-cyan) 80%, var(--omarchy-fg)) max(l, .70) c h)) !important;
}
