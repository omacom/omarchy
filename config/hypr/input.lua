-- Keep only your personal input overrides here. Each block below turns one
-- thing on: uncomment the whole block to use it. Settings you change replace
-- Omarchy's defaults; the kb_options blocks add to Omarchy's options instead,
-- so you can use several of them together.
-- See https://wiki.hypr.land/Configuring/Basics/Variables/#input

-- Keyboard ------------------------------------------------------------------

-- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt.
-- (Setup > Keyboard > Keyboard Inputs picks layouts for Super + I without this.)
-- hl.config({ input = {
--   kb_layout = "us,dk,eu",
--   kb_options = hl.get_config("input.kb_options") .. ",grp:alts_toggle",
-- } })

-- Use a specific keyboard variant (e.g. intl for international keyboards).
-- hl.config({ input = { kb_variant = "intl" } })

-- Change the speed of keyboard repeat.
-- hl.config({ input = { repeat_rate = 40, repeat_delay = 250 } })

-- Start with Num Lock off.
-- hl.config({ input = { numlock_by_default = false } })

-- Make Caps Lock switch the input method (like Pinyin, Mozc or Hangul) on and
-- off, instead of locking capitals. Shift + Caps Lock stays the compose key.
-- hl.config({ input = {
--   kb_options = (hl.get_config("input.kb_options"):gsub("omarchy:shift_caps_compose", "omarchy:caps_input_method")),
-- } })

-- Move the compose key from Shift + Caps Lock to Right Alt.
-- hl.config({ input = {
--   kb_options = (hl.get_config("input.kb_options"):gsub("omarchy:shift_caps_compose", "compose:ralt")),
-- } })

-- Swap Alt and Super, for keyboards where Super is awkward to reach.
-- hl.config({ input = { kb_options = hl.get_config("input.kb_options") .. ",altwin:swap_alt_win" } })

-- Mouse ---------------------------------------------------------------------

-- Increase sensitivity for mouse and touchpad (default: 0).
-- hl.config({ input = { sensitivity = 0.35 } })

-- Turn off mouse acceleration (default: adaptive).
-- hl.config({ input = { accel_profile = "flat" } })

-- Touchpad ------------------------------------------------------------------

-- Use natural (inverse) scrolling.
-- hl.config({ input = { touchpad = { natural_scroll = true } } })

-- Control the speed of your scrolling (default: 0.4).
-- hl.config({ input = { touchpad = { scroll_factor = 0.6 } } })

-- Right-click by pressing the lower-right corner instead of with two fingers.
-- hl.config({ input = { touchpad = { clickfinger_behavior = false } } })

-- Keep the touchpad working while you type.
-- hl.config({ input = { touchpad = { disable_while_typing = false } } })

-- Left-click-and-drag with three fingers. Turn off Omarchy's three-finger
-- gestures with omarchy_default_gestures = false in hyprland.lua first.
-- hl.config({ input = { touchpad = { drag_3fg = 1 } } })

-- Make taps only click: a tap followed by a touch-and-move no longer starts a
-- drag or a text selection.
-- hl.config({ input = { touchpad = { tap_and_drag = false } } })

-- Ignore the touchpad's three-finger tap. It is a middle click, which pastes
-- the last selected text in most apps. Limited to the touchpad, so a mouse's
-- middle button keeps working. Find your touchpad's name with: hyprctl devices
-- hl.bind("mouse:274", function() end, {
--   device = { inclusive = true, list = { "your-touchpad-name" } },
-- })

-- Set touchpad scroll speeds per app.
-- o.window("(Alacritty|kitty)", { scroll_touchpad = 1.5 })
-- o.window("foot", { scroll_touchpad = 2.0 })
-- o.window("com.mitchellh.ghostty", { scroll_touchpad = 0.2 })

-- Make a three-finger swipe move focus instead of switching workspaces
-- (helpful on the scrolling layout). Omarchy's gesture is unset first, since
-- Hyprland rejects a second gesture on the same fingers and direction.
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/
-- hl.gesture({ fingers = 3, direction = "left", action = "unset" })
-- hl.gesture({ fingers = 3, direction = "right", action = "unset" })
-- hl.gesture({ fingers = 3, direction = "left", action = function() hl.dispatch(hl.dsp.focus({ direction = "l" })) end })
-- hl.gesture({ fingers = 3, direction = "right", action = function() hl.dispatch(hl.dsp.focus({ direction = "r" })) end })
