/* Omarchy chrome for T3 Code. omarchy-theme-set-t3code prepends
   --omarchy-radius from Hyprland's decoration:rounding, so corners follow the
   theme and `omarchy hyprland corners`, and theme.css for its colors. */

:root, .dark {
  /* The fontconfig alias `omarchy font set` writes. Naming it twice keeps
     Chromium from shrinking a lone `monospace` to its 13px default. */
  --font-sans: monospace, monospace;
  --font-mono: monospace, monospace;
  --default-font-family: var(--font-sans);
  --radius: var(--omarchy-radius);
}
html, body { font-family: var(--font-sans) !important; }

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

/* Menus and dialogs: flat, framed in the foreground. */
[data-slot="menu-popup"],
[data-slot="popover-popup"],
[data-slot="dialog-popup"] {
  background: var(--omarchy-background) !important;
  border: 2px solid var(--omarchy-foreground) !important;
  box-shadow: none !important;
}
[data-slot="tooltip-popup"] {
  background: var(--omarchy-surface-4) !important;
  color: var(--omarchy-foreground) !important;
  border: 1px solid var(--omarchy-surface-40) !important;
  box-shadow: none !important;
}

/* Controls: the shell's normal border, the accent while focused. */
[data-slot="input"],
[data-slot="select-trigger"] {
  border-color: var(--omarchy-surface-40) !important;
  box-shadow: none !important;
}
[data-slot="input"]:focus-within,
[data-slot="select-trigger"]:focus-visible {
  border-color: var(--omarchy-accent) !important;
}

/* Attached banners draw their own frame with the composer card. */
[data-slot="composer-host"]:not(:has([data-composer-banner-surface="attached"])) {
  background: var(--omarchy-background) !important;
  border: 1px solid var(--omarchy-surface-40) !important;
  box-shadow: none !important;
}
[data-slot="composer-host"]:not(:has([data-composer-banner-surface="attached"])):focus-within {
  border-color: var(--omarchy-accent) !important;
  box-shadow: inset 0 0 0 1px var(--omarchy-accent) !important;
}

/* Segmented groups: separate framed buttons, as the shell's button group. */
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
  background: var(--omarchy-surface-4) !important;
  color: var(--omarchy-foreground) !important;
  border: 1px solid var(--omarchy-surface-40) !important;
  border-radius: var(--omarchy-radius) !important;
  box-shadow: none !important;
}
[data-slot="toggle-group"][data-variant="segmented"] [data-slot="toggle"]::before {
  box-shadow: none !important;
}
[data-slot="toggle-group"][data-variant="segmented"] [data-slot="toggle"]:hover:not([data-pressed]) {
  background: var(--omarchy-surface-8) !important;
  border-color: var(--omarchy-surface-25) !important;
}
[data-slot="toggle-group"][data-variant="segmented"] [data-slot="toggle"][data-pressed] {
  background: var(--omarchy-surface-18) !important;
  border-color: var(--omarchy-surface-18) !important;
  font-weight: 700;
}

[data-user-message-bubble] {
  border: 1px solid var(--omarchy-surface-25) !important;
}
.chat-markdown-codeblock,
[data-thread-details-card] {
  border: 1px solid var(--omarchy-surface-12) !important;
  box-shadow: none !important;
}

::-webkit-scrollbar { width: 8px; height: 8px; }
::-webkit-scrollbar-track { background: transparent; }
::-webkit-scrollbar-thumb { background: var(--omarchy-muted); border-radius: var(--omarchy-radius); }
::-webkit-scrollbar-thumb:hover { background: var(--omarchy-dark-foreground); }
[data-slot="scroll-area-thumb"] { background: var(--omarchy-muted) !important; }

::selection { background: var(--omarchy-selection); color: var(--omarchy-bright-foreground); }
