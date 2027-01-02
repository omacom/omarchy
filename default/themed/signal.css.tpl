/* Omarchy Theme for Signal Desktop */

:root:root,
.light-theme,
.dark-theme {
  color-scheme: {{ mode }};

  /* Auto-contrast foregrounds (white on dark fills, black on light fills) */
  --omarchy-on-accent: oklch(from {{ accent }} clamp(0, (0.58 - l) * 1000, 1) 0 0);
  --omarchy-on-destructive: oklch(from {{ red }} clamp(0, (0.58 - l) * 1000, 1) 0 0);
  --omarchy-on-affirmative: oklch(from {{ green }} clamp(0, (0.58 - l) * 1000, 1) 0 0);

  /* Surfaces */
  --axo-color-surface-primary: {{ background }};
  --axo-color-surface-secondary: color-mix(in srgb, {{ background }} 94%, {{ foreground }});
  --axo-color-surface-tertiary: color-mix(in srgb, {{ background }} 88%, {{ foreground }});
  --axo-color-surface-quaternary: color-mix(in srgb, {{ background }} 80%, {{ foreground }});
  --axo-color-surface-card: {{ lighter_background }};

  /* Materials (dialogs, overlays, popovers) */
  --axo-color-material-primary: color-mix(in srgb, {{ background }} 94%, transparent);
  --axo-color-material-secondary: color-mix(in srgb, {{ dark_background }} 94%, transparent);
  --axo-color-material-tertiary: color-mix(in srgb, {{ background }} 86%, {{ foreground }});
  --axo-color-material-tertiary-pressed: color-mix(in srgb, {{ background }} 80%, {{ foreground }});
  --axo-color-material-quaternary: color-mix(in srgb, {{ background }} 82%, {{ foreground }});
  --axo-color-material-quaternary-pressed: color-mix(in srgb, {{ background }} 76%, {{ foreground }});
  --axo-color-material-dialog: {{ lighter_background }};
  --axo-color-material-dim-primary: color-mix(in srgb, {{ darker_background }} 92%, #000000);
  --axo-color-material-dim-secondary: {{ darker_background }};

  /* Message bubbles */
  --axo-color-surface-message-incoming: color-mix(in srgb, {{ background }} 86%, {{ foreground }});
  --axo-color-surface-message-outgoing: {{ accent }};

  /* Text / Labels */
  --axo-color-label-primary: {{ foreground }};
  --axo-color-label-secondary: color-mix(in srgb, {{ foreground }} 72%, transparent);
  --axo-color-label-placeholder: color-mix(in srgb, {{ foreground }} 52%, transparent);
  --axo-color-label-disabled: color-mix(in srgb, {{ foreground }} 36%, transparent);

  /* Keep global oncolor labels white for dark media overlays, tooltips, and custom chat colors */
  --axo-color-label-primary-oncolor: #ffffff;
  --axo-color-label-secondary-oncolor: rgb(255 255 255 / 0.84);
  --axo-color-label-placeholder-oncolor: rgb(255 255 255 / 0.62);
  --axo-color-label-disabled-oncolor: rgb(255 255 255 / 0.45);

  --axo-color-label-primary-inverted: {{ background }};
  --axo-color-label-secondary-inverted: color-mix(in srgb, {{ background }} 72%, transparent);
  --axo-color-label-placeholder-inverted: color-mix(in srgb, {{ background }} 52%, transparent);
  --axo-color-label-disabled-inverted: color-mix(in srgb, {{ background }} 36%, transparent);

  --axo-color-label-accent: {{ accent }};
  --axo-color-label-accent-disabled: color-mix(in srgb, {{ accent }} 40%, transparent);
  --axo-color-label-affirmative: {{ green }};
  --axo-color-label-affirmative-disabled: color-mix(in srgb, {{ green }} 40%, transparent);
  --axo-color-label-warning: {{ yellow }};
  --axo-color-label-warning-disabled: color-mix(in srgb, {{ yellow }} 40%, transparent);
  --axo-color-label-destructive: {{ red }};
  --axo-color-label-destructive-disabled: color-mix(in srgb, {{ red }} 40%, transparent);

  /* Brand & Fills */
  --axo-color-brand-primary: {{ accent }};
  --axo-color-fill-accent: {{ accent }};
  --axo-color-fill-accent-pressed: color-mix(in srgb, {{ accent }} 85%, {{ foreground }});
  --axo-color-fill-accent-bright: color-mix(in srgb, {{ accent }} 85%, {{ foreground }});
  --axo-color-fill-accent-bright-pressed: {{ accent }};
  --axo-color-fill-accent-tint: color-mix(in srgb, {{ accent }} 16%, transparent);
  --axo-color-fill-accent-tint-pressed: color-mix(in srgb, {{ accent }} 24%, transparent);
  --axo-color-fill-control: {{ lighter_background }};
  --axo-color-fill-control-pressed: color-mix(in srgb, {{ background }} 86%, {{ foreground }});
  --axo-color-fill-primary: color-mix(in srgb, {{ foreground }} 8%, transparent);
  --axo-color-fill-primary-pressed: color-mix(in srgb, {{ foreground }} 14%, transparent);
  --axo-color-fill-secondary: color-mix(in srgb, {{ foreground }} 14%, transparent);
  --axo-color-fill-secondary-pressed: color-mix(in srgb, {{ foreground }} 20%, transparent);
  --axo-color-fill-tertiary: color-mix(in srgb, {{ foreground }} 20%, transparent);
  --axo-color-fill-tertiary-pressed: color-mix(in srgb, {{ foreground }} 28%, transparent);
  --axo-color-fill-inverted: {{ foreground }};
  --axo-color-fill-inverted-pressed: color-mix(in srgb, {{ foreground }} 85%, {{ background }});
  --axo-color-fill-affirmative: {{ green }};
  --axo-color-fill-affirmative-pressed: color-mix(in srgb, {{ green }} 85%, {{ foreground }});
  --axo-color-fill-affirmative-tint: color-mix(in srgb, {{ green }} 16%, transparent);
  --axo-color-fill-affirmative-tint-pressed: color-mix(in srgb, {{ green }} 24%, transparent);
  --axo-color-fill-destructive: {{ red }};
  --axo-color-fill-destructive-pressed: color-mix(in srgb, {{ red }} 85%, {{ foreground }});
  --axo-color-fill-destructive-tint: color-mix(in srgb, {{ red }} 16%, transparent);
  --axo-color-fill-destructive-tint-pressed: color-mix(in srgb, {{ red }} 24%, transparent);

  /* Borders */
  --axo-color-border-primary: color-mix(in srgb, {{ foreground }} 10%, transparent);
  --axo-color-border-secondary: color-mix(in srgb, {{ foreground }} 18%, transparent);
  --axo-color-border-tertiary: color-mix(in srgb, {{ foreground }} 45%, transparent);
  --axo-color-border-selected: {{ accent }};
  --axo-color-border-focused-outer: {{ accent }};
  --axo-color-border-focused-inner: {{ background }};

  /* Legacy Signal tokens */
  --axo-color-legacy-conversation-header-bg: var(--axo-color-surface-primary);
  --axo-color-legacy-signal-conversation-bg: var(--axo-color-surface-primary);
  --axo-color-legacy-signal-chat-message-bg: var(--axo-color-surface-message-incoming);
  --axo-color-legacy-official-chat-badge-bg: var(--axo-color-fill-accent-tint);
  --axo-color-legacy-official-chat-badge-text: var(--axo-color-label-accent);
}

/* Default outgoing bubbles: override Signal's hardcoded ultramarine gradient (legacy class & Signal 8.36+ inline custom property) */
:root body .module-message__container--outgoing-ultramarine,
:root body .module-message__container--outgoing[style*="--module-message__container-bg"][style*="#0552f0" i] {
  background: var(--axo-color-surface-message-outgoing);
  background-image: none;
}

/* Guarantee WCAG contrast on accent-filled controls & default outgoing bubbles */
:root body .module-message__container--outgoing:not([class*="--outgoing-"]):not([style*="--module-message__container-bg"]),
:root body .module-message__container--outgoing-ultramarine,
:root body .module-message__container--outgoing[style*="--module-message__container-bg"][style*="#0552f0" i],
:root body .module-Button--primary,
:root body .axo-button-strong-primary,
:root body .bg-accent,
:root body .module-conversation-list__item--contact-or-conversation__unread-indicator,
:root body .CallsList__ToggleFilterByMissed--pressed {
  --axo-color-label-primary-oncolor: var(--omarchy-on-accent);
  --axo-color-label-secondary-oncolor: color-mix(in srgb, var(--omarchy-on-accent) 78%, transparent);
  --axo-color-label-placeholder-oncolor: color-mix(in srgb, var(--omarchy-on-accent) 58%, transparent);
  --axo-color-label-disabled-oncolor: color-mix(in srgb, var(--omarchy-on-accent) 46%, transparent);
  --axo-color-fill-onmessage-outgoing-primary: color-mix(in srgb, var(--omarchy-on-accent) 16%, transparent);
  --axo-color-fill-onmessage-outgoing-primary-pressed: color-mix(in srgb, var(--omarchy-on-accent) 24%, transparent);
  --axo-color-fill-onmessage-outgoing-secondary: color-mix(in srgb, var(--omarchy-on-accent) 48%, transparent);
  color: var(--omarchy-on-accent);
}

:root body .module-Button--destructive,
:root body .NavTabs__ItemUnreadBadge {
  --axo-color-label-primary-oncolor: var(--omarchy-on-destructive);
  --axo-color-label-secondary-oncolor: color-mix(in srgb, var(--omarchy-on-destructive) 78%, transparent);
  --axo-color-label-disabled-oncolor: color-mix(in srgb, var(--omarchy-on-destructive) 46%, transparent);
  color: var(--omarchy-on-destructive);
}

:root body .module-Button--calling {
  --axo-color-label-primary-oncolor: var(--omarchy-on-affirmative);
  --axo-color-label-secondary-oncolor: color-mix(in srgb, var(--omarchy-on-affirmative) 78%, transparent);
  --axo-color-label-disabled-oncolor: color-mix(in srgb, var(--omarchy-on-affirmative) 46%, transparent);
  color: var(--omarchy-on-affirmative);
}

:root body .module-message__container--outgoing:not([class*="--outgoing-"]):not([style*="--module-message__container-bg"]) .module-message__text,
:root body .module-message__container--outgoing:not([class*="--outgoing-"]):not([style*="--module-message__container-bg"]) .module-message__text a,
:root body .module-message__container--outgoing-ultramarine .module-message__text,
:root body .module-message__container--outgoing-ultramarine .module-message__text a,
:root body .module-message__container--outgoing[style*="--module-message__container-bg"][style*="#0552f0" i] .module-message__text,
:root body .module-message__container--outgoing[style*="--module-message__container-bg"][style*="#0552f0" i] .module-message__text a {
  color: var(--omarchy-on-accent);
}

/* Incoming message text & links */
:root body .module-message__text--incoming,
:root body .module-message__text--incoming a {
  color: var(--axo-color-label-primary);
}

/* Default ultramarine reply quotes (legacy classes & Signal 8.36+ inline custom properties) */
:root body .module-quote--outgoing-ultramarine,
:root body .module-quote--outgoing.module-quote--color-gradient[style*="#0552f0" i] {
  background: color-mix(in srgb, var(--omarchy-on-accent) 14%, transparent);
  background-image: none;
  color: var(--omarchy-on-accent);
}

:root body .module-quote--outgoing-ultramarine .module-quote__primary,
:root body .module-quote--outgoing-ultramarine .module-quote__reference-warning,
:root body .module-quote--outgoing-ultramarine.module-quote__reference-warning,
:root body .module-quote--outgoing.module-quote--color-gradient[style*="#0552f0" i] .module-quote__primary,
:root body .module-quote--outgoing.module-quote--color-gradient[style*="#0552f0" i] .module-quote__reference-warning {
  border-inline-start-color: var(--omarchy-on-accent);
}

:root body .module-quote--outgoing-ultramarine :is(.module-quote__primary__author, .module-quote__primary__text, .module-quote__primary__text a, .module-quote__primary__type-label, .module-quote__generic-file__text, .module-quote__reference-warning, .module-quote__reference-warning__text),
:root body .module-quote--outgoing.module-quote--color-gradient[style*="#0552f0" i] :is(.module-quote__primary__author, .module-quote__primary__text, .module-quote__primary__text a, .module-quote__primary__type-label, .module-quote__generic-file__text, .module-quote__reference-warning, .module-quote__reference-warning__text) {
  color: var(--omarchy-on-accent);
}

:root body .module-quote--outgoing-ultramarine .module-quote__reference-warning__icon,
:root body .module-quote--outgoing.module-quote--color-gradient[style*="#0552f0" i] .module-quote__reference-warning__icon {
  background-color: var(--omarchy-on-accent);
}

:root body .module-quote--incoming-ultramarine,
:root body .module-quote--compose-ultramarine,
:root body .module-quote--incoming.module-quote--color-gradient[style*="#0552f0" i],
:root body .module-quote--compose.module-quote--color-gradient[style*="#0552f0" i] {
  background: var(--axo-color-fill-accent-tint);
  background-image: none;
  color: var(--axo-color-label-primary);
}

:root body .module-quote--compose-ultramarine .module-quote__primary,
:root body .module-quote--incoming-ultramarine .module-quote__primary,
:root body .module-quote--compose.module-quote--color-gradient[style*="#0552f0" i] .module-quote__primary,
:root body .module-quote--incoming.module-quote--color-gradient[style*="#0552f0" i] .module-quote__primary,
:root body .module-quote--compose.module-quote--color-gradient[style*="#0552f0" i] .module-quote__reference-warning,
:root body .module-quote--incoming.module-quote--color-gradient[style*="#0552f0" i] .module-quote__reference-warning {
  border-inline-start-color: {{ accent }};
}

:root body .module-quote--incoming-ultramarine :is(.module-quote__primary__author, .module-quote__primary__text, .module-quote__primary__text a, .module-quote__primary__type-label, .module-quote__generic-file__text, .module-quote__reference-warning, .module-quote__reference-warning__text),
:root body .module-quote--compose-ultramarine :is(.module-quote__primary__author, .module-quote__primary__text, .module-quote__primary__text a, .module-quote__primary__type-label, .module-quote__generic-file__text, .module-quote__reference-warning, .module-quote__reference-warning__text),
:root body .module-quote--incoming.module-quote--color-gradient[style*="#0552f0" i] :is(.module-quote__primary__author, .module-quote__primary__text, .module-quote__primary__text a, .module-quote__primary__type-label, .module-quote__generic-file__text, .module-quote__reference-warning, .module-quote__reference-warning__text),
:root body .module-quote--compose.module-quote--color-gradient[style*="#0552f0" i] :is(.module-quote__primary__author, .module-quote__primary__text, .module-quote__primary__text a, .module-quote__primary__type-label, .module-quote__generic-file__text, .module-quote__reference-warning, .module-quote__reference-warning__text) {
  color: var(--axo-color-label-primary);
}

:root body .module-quote--incoming-ultramarine .module-quote__reference-warning__icon,
:root body .module-quote--compose-ultramarine .module-quote__reference-warning__icon,
:root body .module-quote--incoming.module-quote--color-gradient[style*="#0552f0" i] .module-quote__reference-warning__icon,
:root body .module-quote--compose.module-quote--color-gradient[style*="#0552f0" i] .module-quote__reference-warning__icon {
  background-color: var(--axo-color-label-primary);
}

/* Link previews */
:root body .module-message__link-preview__content,
:root body div.CompositionInput__link-preview {
  background-color: var(--axo-color-surface-tertiary);
}

:root body .module-message__link-preview__title,
:root body .module-message__link-preview__description {
  color: var(--axo-color-label-primary);
}

:root body .module-message__link-preview__footer {
  color: var(--axo-color-label-secondary);
}

/* Legacy manifest.css surfaces & hardcoded #2c6bed accents */
:root body .Inbox .__conversation,
:root body .dark-overlay {
  background-color: var(--axo-color-surface-primary);
}

/* Linking and import screens: fixed light/dark pairs that follow Signal's own mode, not color-scheme */
:root body .module-InstallScreenQrCodeNotScannedStep,
:root body .module-InstallScreenLinkInProgressStep,
:root body .module-InstallScreenErrorStep {
  background: var(--axo-color-surface-primary);
  color: var(--axo-color-label-primary);
}

:root body .module-InstallScreenLinkInProgressStep h2,
:root body .InstallScreenBackupImportStep__progressbar-hint,
:root body .InstallScreenBackupImportStep__description,
:root body .InstallScreenBackupImportStep__security--description {
  color: var(--axo-color-label-secondary);
}

:root body .InstallScreenBackupImportStep__security--icon::after {
  background-color: var(--axo-color-label-secondary);
}

:root body .ContextMenu__popper {
  background-color: var(--axo-color-material-dialog);
  color: var(--axo-color-label-primary);
}

:root body .module-ConversationHeader__header__info__subtitle {
  color: var(--axo-color-label-secondary);
}

:root body .module-message__reactions__reaction {
  background: var(--axo-color-surface-tertiary);
  border-color: var(--axo-color-surface-primary);
}

:root body .module-message__reactions__reaction--is-me {
  background: color-mix(in srgb, {{ accent }} 24%, {{ background }});
}

:root body .module-message__reactions__reaction__count {
  color: var(--axo-color-label-secondary);
}

:root body .module-message__reactions__reaction__count--is-me {
  color: var(--axo-color-label-accent);
}

:root body .module-composition-input__input[data-focus-visible="true"],
:root body .CompositionTextArea__input__input[data-focus-visible="true"] {
  border-color: var(--axo-color-border-selected);
}

:root body .CircleCheckbox__checkbox input[type="checkbox"]:checked:not([disabled])::before,
:root body .CircleCheckbox__checkbox--small input[type="checkbox"]:checked::before,
:root body .CircleCheckbox__checkbox input[type="radio"]:checked::after,
:root body .CircleCheckbox__checkbox--small input[type="radio"]:checked::after,
:root body .CallsList__ToggleFilterByMissed--pressed {
  background: var(--axo-color-fill-accent);
  border-color: var(--axo-color-fill-accent);
}

:root body .CircleCheckbox__checkbox input[type="radio"]:checked::before,
:root body .CircleCheckbox__checkbox--small input[type="radio"]:checked::before {
  border-color: var(--axo-color-fill-accent);
}

::selection {
  background-color: {{ accent }};
  color: var(--omarchy-on-accent);
}

:root body .module-message__container--outgoing:not([class*="--outgoing-"]):not([style*="--module-message__container-bg"]) ::selection,
:root body .module-message__container--outgoing-ultramarine ::selection,
:root body .module-message__container--outgoing[style*="--module-message__container-bg"][style*="#0552f0" i] ::selection {
  background-color: var(--omarchy-on-accent);
  color: {{ accent }};
}
