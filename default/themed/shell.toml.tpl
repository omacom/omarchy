# Omarchy shell surfaces. Colors derive from colors.toml; sizes and the
# typographic scale come from the keys below. Themes can ship
# themes/<name>/shell.toml to replace this generated file.

[bar]
# Alpha companions (where present) range from 0 (invisible) to 1 (opaque).
background       = "{{ background }}"
background-alpha = 1.0
text             = "{{ foreground }}"
# Modules calling attention to themselves (recording, voxtype, alerts, updates)
active           = "{{ red }}"
# An edge around a solid bar, and lines over its background. Both are off
# unless set, and are written as under [controls] and [popups].
# border             = "bevel(#ffffff #808080)"
# border-width       = "1 0 0"
# background-texture = "stripes(#ffffff #eeeeee 2)"
# Floating / pill bar geometry and shadows (all optional, default = edge-to-edge).
# margin             = "10 14 0 14"
# radius             = 999
# padding-x          = 12
# padding-y          = 4
# shadows            = "-6 -6 18 0 #ffffffe6, 7 9 22 0 #aeb9c98c"
# An edge, fill, radius, and shadows around bar items and the active item.
# item-border                  = "bevel(#ffffff #808080)"
# item-border-width            = 1
# item-background              = "{{ background }}"
# item-background-alpha        = 1.0
# item-radius                  = 999
# item-shadows                 = ""
# active-item-border           = "bevel(#808080 #ffffff)"
# active-item-border-width     = 1
# active-item-background       = "{{ accent }}"
# active-item-background-alpha = 1.0
# active-item-shadows          = ""
# Optional capsule chrome around logical widget groups (workspaces, status pills).
# group-background       = "{{ background }}"
# group-background-alpha = 1.0
# group-border           = "{{ foreground }}"
# group-border-width     = 0
# group-border-alpha     = 0.25
# group-radius           = 999
# group-shadows          = ""
# group-padding-x        = 8
# group-padding-y        = 3
# Carries the bar's color around the desktop, this many pixels wide.
# frame = 48
# Cross-axis size at font base-size 12. size-horizontal is the height of
# top/bottom bars; size-vertical is the width of left/right bars. With
# scale-with-font enabled, these grow/shrink with [font] base-size.
scale-with-font  = true
size-horizontal  = 26
size-vertical    = 28
# A font in the theme's fonts folder that draws the bar's icons.
# icon-file        = "icons.ttf"

[hyprland]
# Shared Hyprland-derived border tokens. Surface sections reference these so
# lock, notifications, popups, and menu-style cards stay aligned with the
# current Hyprland active-border gradient.
active-border            = "{{ shell_gradient hyprland_active_border accent }}"
active-border-foreground = "{{ shell_gradient hyprland_active_border foreground }}"

[controls]
# Shared state tokens for interactive control chrome (buttons, dropdowns,
# tab strips, etc).

# Normal: idle control chrome. Border widths accept one CSS-style scalar/list:
# N, "Y X", "T X B", or "T R B L". Per-side keys like
# normal-border-width-left override the list. Each *-border accepts either a
# solid color or a Hyprland-style gradient, e.g. "rgba(...) rgba(...) 45deg".
# A border can also be a raised edge, "bevel(outer-light inner-light inner-dark
# outer-dark)", or two colors for a single ring; reversed, it is sunken.
normal-color        = "{{ foreground }}"
normal-fill-alpha   = 0.04
normal-border       = "{{ foreground }}"
normal-border-width = 1
normal-border-alpha = 0.4

# Hover-cursor: mouse hover and the panel keyboard cursor.
hover-cursor-color        = "{{ foreground }}"
hover-cursor-fill-alpha   = 0.08
hover-cursor-border       = "{{ foreground }}"
hover-cursor-border-width = 1
hover-cursor-border-alpha = 0.25

# Focus: Qt activeFocus. Mirror the hover-cursor values by default so
# mouse hover, keyboard cursor, and tab focus all read as the same state
# — themes that want focus to stand out override these four lines.
focus-color        = "{{ foreground }}"
focus-fill-alpha   = 0.08
focus-border       = "{{ foreground }}"
focus-border-width = 1
focus-border-alpha = 0.25

# Selected: persistent chosen/current state.
selected-color        = "{{ foreground }}"
selected-fill-alpha   = 0.18
selected-border       = "{{ foreground }}"
selected-border-width = 0
selected-border-alpha = 1.0

# Momentary fills.
pressed-fill-alpha   = 0.22
selection-fill-alpha = 0.35

# Off unless set: a held button's own border, a text field's border, and a fill
# for fields and for buttons in each state (normal, hover-cursor, focus,
# selected, pressed), in place of the ones above. A fill is a color or a
# gradient, as in [menu]. Controls can also override corner radii, multi-layer
# shadows per state, and a shared recessed `well-*` surface role.
# pressed-border       = "bevel(#808080 #ffffff)"
# field-border         = "bevel(#808080 #ffffff)"
# field-focus-border   = "{{ accent }}"
# field-background     = "#ffffff"
# normal-background    = "#ffffff #dddddd 90deg"
# radius               = 10
# field-radius         = 10
# normal-shadows       = ""
# hover-cursor-shadows = ""
# focus-shadows        = ""
# selected-shadows     = ""
# pressed-shadows      = ""
# field-shadows        = ""
# field-focus-shadows  = ""
# well-background      = "{{ background }}"
# well-border          = "{{ foreground }}"
# well-border-width    = 0
# well-radius          = 10
# well-shadows         = ""

# [slider]
# Optional tactile styling for PanelSlider tracks and knobs (off unless set).
# track-height      = 8
# track-radius      = 999
# track-background  = "{{ background }}"
# track-border      = "{{ foreground }}"
# track-border-width = 0
# track-shadows     = ""
# fill-color        = "{{ accent }}"
# knob-size         = 18
# knob-color        = "{{ foreground }}"
# knob-border       = "{{ foreground }}"
# knob-border-width = 0
# knob-shadows      = ""

# [switch]
# Optional tactile styling for ToggleSwitch tracks and knobs (off unless set).
# track-height        = 22
# track-width         = 40
# track-radius        = 999
# track-background    = "{{ background }}"
# on-track-background = "{{ accent }}"
# track-border        = "{{ foreground }}"
# track-border-width  = 0
# track-shadows       = ""
# knob-color          = "{{ foreground }}"
# on-knob-color       = "{{ background }}"
# knob-border         = "{{ foreground }}"
# knob-border-width   = 0
# knob-shadows        = ""

[spacing]
# `scale` multiplies shared margins, gaps, padding, controls, and panel
# dimensions; components keep their proportions. With scale-with-font
# enabled, those dimensions grow/shrink with [font] base-size too. Per-token
# overrides (in px) below pin individual values without affecting the rest
# of the scale. Uncomment any to tune a specific surface.
scale = 1.0
scale-with-font = true
# xxs                       = 2
# xs                        = 3
# sm                        = 4
# md                        = 6
# lg                        = 8
# xl                        = 10
# xxl                       = 12
# xxxl                      = 14
# huge                      = 18
# control-gap               = 8
# control-padding-x         = 10
# control-padding-y         = 6
# input-padding-y           = 7
# control-height            = 28
# popup-row-height          = 28
# row-gap                   = 8
# row-padding-x             = 12
# label-gap                 = 4
# panel-gap                 = 14
# panel-padding             = 18
# popup-padding             = 14
# dropdown-width            = 240
# searchable-dropdown-width = 260
# number-field-width        = 120
# searchable-popup-min-height = 220

[font]
# base-size is the rem root for the type scale. Every Style.font.<token>
# derives from it (e.g. body = base, subtitle ≈ base * 1.083,
# heading ≈ base * 1.333). The shell only floors this at 1px; increase it
# as much as you want.
base-size = 12
# The shell's own lettering, from a font in the theme's fonts folder. Without a
# file, one that is installed.
# family = "Chicago"
# file   = "Chicago.ttf"
# Per-token overrides, in px. Uncomment any to pin a specific size without
# affecting the rest of the scale. Useful for stylistic emphasis (a
# minimalist theme that wants a bigger heading without scaling everything).
# caption       = 10
# body-small    = 11
# body          = 12
# subtitle      = 13
# title         = 14
# heading       = 16
# display       = 24
# display-large = 28
# icon-small    = 11
# icon          = 14
# icon-large    = 18

[popups]
# Shared by every bar flyout (dropdowns, OSD, popup cards).
# background also accepts a gradient on panels, popup cards and menus, as in
# [menu]; dropdown lists use its first color.
# Optional outer or inset shadows (off by default). The single-shadow keys
# below work in [popups], [menu], [notifications], [tooltip], [polkit], and
# [lock]. Multi-layer `shadows` (up to 4 comma-separated layers of
# "[inset] x y blur [spread] color") also works on [bar], [dock], and controls.
# Sizes are logical pixels, independent of the font/spacing scale.
# Alpha: 0..1; blur: 0..128; spread: -64..64; offsets: -128..128.
# shadows         = "0 6 24 0 #00000059"
# shadow-color    = "#000000"
# shadow-alpha    = 0.35
# shadow-blur     = 24
# shadow-spread   = 0
# shadow-offset-x = 0
# shadow-offset-y = 6
# Border accepts either a solid color or a Hyprland-style gradient. Border
# widths accept one CSS-style scalar/list: N, "Y X", "T X B", or "T R B L";
# individual border-width-top/right/bottom/left keys override the list.
background       = "{{ background }}"
background-alpha = 1.0
text             = "{{ foreground }}"
border           = "hyprland.active-border"
border-alpha     = 1.0
# border-width     = 2
# Lines over the background, "stripes(color color [px])", in hex. [bar], [menu],
# [notifications] and [polkit] take them too.
# background-texture = "stripes(#ffffff #eeeeee 2)"

[dock]
# The shelf behind a glassy dock, its icons, and an icon for the apps button.
# Off unless set.
# background-texture = "stripes(#ffffff #eeeeee 2)"
# background-alpha   = 0.75
# border             = "#8a8a8a"
# border-width       = 1
# icon-size          = 56
# apps-icon          = "apps"

[tooltip]
# Hover tooltips across the bar, panels, and buttons. background-alpha of
# 0.97 mirrors the legacy hard-coded tooltip opacity.
background       = "{{ background }}"
background-alpha = 0.97
text             = "{{ foreground }}"
border           = "hyprland.active-border-foreground"
border-alpha     = 1.0

[notifications]
background       = "{{ background }}"
background-alpha = 1.0
text             = "{{ foreground }}"
# Conventionally matches the Hyprland active-window border. Border accepts
# either a solid color or the full active-border gradient.
border           = "hyprland.active-border"
border-alpha     = 1.0
# border-width     = 2
countdown        = "{{ accent }}"
# background-texture    = "stripes(#ffffff #eeeeee 2)"
# icon-well-background  = "{{ background }}"
# icon-well-border      = "{{ foreground }}"
# icon-well-border-width = 0
# icon-well-radius      = 10
# icon-well-shadows     = ""

[launcher]
# Same six tokens as [menu], applied to the launcher overlay. Alpha
# companions go from 0 (invisible) to 1 (opaque). scrim is the full-screen
# dim layer behind the card; background is the card itself. Defaults
# mirror [menu] with the card at 0.95 to preserve the legacy translucency.
background                = "{{ background }}"
background-alpha          = 0.95
text                      = "{{ foreground }}"
border                    = "hyprland.active-border-foreground"
border-alpha              = 1.0
scrim                     = "{{ background }}"
scrim-alpha               = 0.5
selected-background       = "{{ foreground }}"
selected-background-alpha = 0.08
selected-text             = "{{ accent }}"
selected-border           = "hyprland.active-border-foreground"
selected-border-alpha     = 0.25

[menu]
# Cards, rows, and selected-row treatment. Alpha companions (where present)
# go from 0 (invisible) to 1 (opaque). scrim is the full-screen dim layer
# behind the card. The app grid, clipboard, emojis, and reminders inherit these tokens.
# background and selected-background accept either a solid color or a
# space-separated 2–10 stop gradient followed by an optional angle, using the
# same syntax as shell borders: "#111111 #333333 45deg".
background                = "{{ background }}"
background-alpha          = 1.0
text                      = "{{ foreground }}"
border                    = "hyprland.active-border-foreground"
border-alpha              = 1.0
scrim                     = "{{ background }}"
scrim-alpha               = 0.5
selected-background       = "{{ foreground }}"
selected-background-alpha = 0.08
selected-text             = "{{ accent }}"
selected-border           = "hyprland.active-border-foreground"
selected-border-alpha     = 0.25
# background-texture      = "stripes(#ffffff #eeeeee 2)"
# item-radius             = 10
# selected-shadows        = ""
# search-background       = "{{ background }}"
# search-border           = "{{ foreground }}"
# search-border-width     = 0
# search-radius           = 10
# search-shadows          = ""
# icon-well-background    = "{{ background }}"
# icon-well-border        = "{{ foreground }}"
# icon-well-border-width  = 0
# icon-well-radius        = 10
# icon-well-shadows       = ""

[polkit]
# Polkit authentication prompt (sudo/password dialogs). scrim is the
# darkening layer behind the card; background is the card itself.
# text-error tints the lock icon, password text, and placeholder when
# authentication fails. border-alpha applies to both border and
# border-error (the two states are mutually exclusive in time).
background       = "{{ background }}"
background-alpha = 1.0
text             = "{{ foreground }}"
text-error       = "{{ red }}"
border           = "hyprland.active-border"
border-error     = "{{ red }}"
border-alpha     = 1.0
scrim            = "{{ background }}"
scrim-alpha      = 0.5
# accent is the lock-icon glyph color + text-selection tint.
accent           = "{{ accent }}"
# background-texture = "stripes(#ffffff #eeeeee 2)"

[lock]
# Lock screen password input. background/background-alpha control the
# centered input field card; border/border-active/border-error cycle
# through idle, typing/authenticating, and wrong-password states.
# border-alpha applies to all three border states (they are mutually
# exclusive in time).
background       = "{{ background }}"
background-alpha = 0.8
text             = "{{ foreground }}"
placeholder      = "{{ mix foreground background 34% }}"
text-error       = "{{ red }}"
border           = "hyprland.active-border"
border-active    = "hyprland.active-border"
border-error     = "{{ red }}"
border-alpha     = 1.0
# selection is the text-selection tint inside the input field.
selection        = "{{ accent }}"
selection-alpha  = 0.45

[image-picker]
# Carousel-style picker shown directly over the desktop, with no card
# surface or backdrop wash. Per-slice dim overlays and text outlines
# track the foundational background color directly.
# unselected-border-alpha softens carousel slices that aren't selected.
text                    = "{{ foreground }}"
selected-border         = "{{ accent }}"
selected-border-alpha   = 1.0
unselected-border       = "{{ foreground }}"
unselected-border-alpha = 0.28
