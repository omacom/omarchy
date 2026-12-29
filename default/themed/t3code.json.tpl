{
  "name": "Omarchy",
  "appearance": "{{ mode }}",
  "canvas": "{{ background }}",
  "accent": "{{ accent }}",
  "colors": {
    "chrome": "{{ dark_background }}",
    "toolbar": "{{ background }}",
    "toolbarForeground": "{{ foreground }}",
    "toolbarBorder": "{{ mix background foreground 12% }}",
    "toolbarControl": "{{ mix background foreground 4% }}",
    "toolbarControlForeground": "{{ foreground }}",
    "toolbarControlHover": "{{ mix background accent 16% }}",

    "text": "{{ foreground }}",
    "border": "{{ mix background foreground 12% }}",
    "input": "{{ mix background foreground 35% }}",
    "focus": "{{ accent }}",

    "surface": "{{ background }}",
    "surfaceRaised": "{{ mix background foreground 4% }}",
    "surfaceOverlay": "{{ mix background foreground 6% }}",
    "secondary": "{{ mix background foreground 8% }}",
    "secondaryForeground": "{{ foreground }}",
    "muted": "{{ mix background foreground 6% }}",

    "accent": "{{ accent }}",
    "accentSurface": "{{ mix background accent 16% }}",
    "accentSurfaceForeground": "{{ foreground }}",

    "messageSurface": "{{ mix background foreground 8% }}",
    "messageForeground": "{{ foreground }}",
    "messageAction": "{{ accent }}",
    "messageActionHover": "{{ mix accent foreground 15% }}",

    "sidebar": "{{ dark_background }}",
    "sidebarForeground": "{{ foreground }}",
    "sidebarBorder": "{{ mix background foreground 12% }}",
    "sidebarControlSurface": "{{ background }}",
    "sidebarRowHover": "{{ mix dark_background foreground 8% }}",
    "sidebarRowActive": "{{ mix dark_background accent 16% }}",
    "sidebarRowSelected": "{{ mix dark_background accent 24% }}",

    "error": "{{ red }}",
    "errorForeground": "{{ mix red foreground 62% }}",
    "errorSurface": "{{ mix background red 12% }}",
    "warning": "{{ yellow }}",
    "warningForeground": "{{ mix yellow foreground 75% }}",
    "warningSurface": "{{ mix background yellow 12% }}",
    "update": "{{ accent }}",
    "updateForeground": "{{ mix accent foreground 66% }}",
    "updateSurface": "{{ mix background accent 12% }}",

    "searchMatchBackground": "{{ mix background yellow 22% }}",
    "searchMatchForeground": "{{ foreground }}",
    "searchMatchActiveBackground": "{{ selection_background }}",
    "searchMatchActiveForeground": "{{ selection_foreground }}",

    "codeBackground": "{{ dark_background }}",
    "codeForeground": "{{ foreground }}",

    "terminalBackground": "{{ dark_background }}",
    "terminalForeground": "{{ foreground }}",
    "terminalCursor": "{{ bright_foreground }}",
    "terminalSelection": "{{ selection }}",
    "terminalScrollbar": "{{ muted }}",
    "terminalScrollbarHover": "{{ dark_foreground }}"
  }
}
