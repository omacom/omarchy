/* The theme's palette as CSS variables. Obsidian and T3 Code get this file
   ahead of their own CSS, and any other app styled with CSS can import
   ~/.local/state/omarchy/current/theme/theme.css. The surface steps are the
   foreground over the background, as the shell's controls draw them. */

:root {
  --omarchy-background: {{ background }};
  --omarchy-foreground: {{ foreground }};
  --omarchy-bright-foreground: {{ bright_foreground }};
  --omarchy-dark-foreground: {{ dark_foreground }};
  --omarchy-muted: {{ muted }};
  --omarchy-accent: {{ accent }};
  --omarchy-selection: {{ selection }};
  --omarchy-selection-background: {{ selection_background }};

  --omarchy-surface-4: {{ mix background foreground 4% }};
  --omarchy-surface-8: {{ mix background foreground 8% }};
  --omarchy-surface-12: {{ mix background foreground 12% }};
  --omarchy-surface-18: {{ mix background foreground 18% }};
  --omarchy-surface-25: {{ mix background foreground 25% }};
  --omarchy-surface-40: {{ mix background foreground 40% }};

  --omarchy-red: {{ red }};
  --omarchy-green: {{ green }};
  --omarchy-yellow: {{ yellow }};
  --omarchy-blue: {{ blue }};
  --omarchy-magenta: {{ magenta }};
  --omarchy-cyan: {{ cyan }};
}
