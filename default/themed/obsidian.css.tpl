/* Omarchy Theme for Obsidian */

.theme-dark, .theme-light {
  /* Core colors */
  --background-primary: var(--omarchy-background);
  --background-primary-alt: var(--omarchy-background);
  --background-secondary: var(--omarchy-background);
  --background-secondary-alt: var(--omarchy-background);
  --text-normal: var(--omarchy-foreground);

  /* Selection colors */
  --text-selection: var(--omarchy-selection-background);

  /* Border color */
  --background-modifier-border: var(--omarchy-muted);

  /* Semantic heading colors */
  --text-title-h1: var(--omarchy-red);
  --text-title-h2: var(--omarchy-green);
  --text-title-h3: var(--omarchy-yellow);
  --text-title-h4: var(--omarchy-blue);
  --text-title-h5: var(--omarchy-magenta);
  --text-title-h6: var(--omarchy-magenta);

  /* Links and accents */
  --text-link: var(--omarchy-blue);
  --text-accent: var(--omarchy-accent);
  --text-accent-hover: var(--omarchy-accent);
  --interactive-accent: var(--omarchy-accent);
  --interactive-accent-hover: var(--omarchy-accent);

  /* Muted text */
  --text-muted: color-mix(in srgb, var(--omarchy-foreground) 70%, transparent);
  --text-faint: color-mix(in srgb, var(--omarchy-foreground) 55%, transparent);

  /* Code */
  --code-normal: var(--omarchy-cyan);

  /* Errors and success */
  --text-error: var(--omarchy-red);
  --text-error-hover: var(--omarchy-red);
  --text-success: var(--omarchy-green);

  /* Tags */
  --tag-color: var(--omarchy-cyan);
  --tag-background: var(--omarchy-muted);

  /* Graph */
  --graph-line: var(--omarchy-muted);
  --graph-node: var(--omarchy-accent);
  --graph-node-focused: var(--omarchy-blue);
  --graph-node-tag: var(--omarchy-cyan);
  --graph-node-attachment: var(--omarchy-green);
}

/* Headers */
.cm-header-1, .markdown-rendered h1 { color: var(--text-title-h1); }
.cm-header-2, .markdown-rendered h2 { color: var(--text-title-h2); }
.cm-header-3, .markdown-rendered h3 { color: var(--text-title-h3); }
.cm-header-4, .markdown-rendered h4 { color: var(--text-title-h4); }
.cm-header-5, .markdown-rendered h5 { color: var(--text-title-h5); }
.cm-header-6, .markdown-rendered h6 { color: var(--text-title-h6); }

/* Code blocks */
.markdown-rendered code {
  color: var(--omarchy-cyan);
}

/* Syntax highlighting */
.cm-s-obsidian span.cm-keyword { color: var(--omarchy-red); }
.cm-s-obsidian span.cm-string { color: var(--omarchy-green); }
.cm-s-obsidian span.cm-number { color: var(--omarchy-yellow); }
.cm-s-obsidian span.cm-comment { color: var(--omarchy-muted); }
.cm-s-obsidian span.cm-operator { color: var(--omarchy-blue); }
.cm-s-obsidian span.cm-def { color: var(--omarchy-blue); }

/* Links */
.markdown-rendered a {
  color: var(--text-link);
}

/* Blockquotes */
.markdown-rendered blockquote {
  border-left-color: var(--omarchy-accent);
}

/* Active elements */
.workspace-leaf.mod-active .workspace-leaf-header-title {
  color: var(--interactive-accent);
}

.nav-file-title.is-active {
  color: var(--interactive-accent);
}

/* Search results */
.search-result-file-title {
  color: var(--interactive-accent);
}
