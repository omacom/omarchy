-- https://wiki.hypr.land/Configuring/Basics/Variables/#input

local keyboard = require("default.hypr.keyboard")

-- Layouts that can't type Latin letters. Keep in sync with the list in
-- etc/mkinitcpio.conf.d/omarchy_hooks.conf.
local non_latin_layouts =
  " af am ara bd bg by et ge gr il in iq ir kg kh kz la lk mk mm mn mv np rs ru sy th tj ua "
-- us variants that can't type Latin letters either: Russian phonetic and Cherokee.
local non_latin_us_variants = " chr rus "

local vconsole = keyboard.selected()

local function is_non_latin(layout, variant)
  local v = variant or ""
  if layout == "rs" and v:match("^latin") and not v:match("^latinunicode") then
    return false
  end
  return non_latin_layouts:find(" " .. (layout or "") .. " ", 1, true) ~= nil
end

local kb_layout = vconsole.XKBLAYOUT or "us"
local kb_variant = vconsole.XKBVARIANT or ""
-- Caps Lock is Caps Lock, and Shift + Caps Lock is the compose key. Stock XKB
-- has no such option, so Omarchy defines it in /etc/xkb.
local kb_options = "omarchy:shift_caps_compose"

local needs_default_toggle = false

-- Hyprland resolves keybindings against the first entry in kb_layout, not the
-- layout that's currently active, so Omarchy's Latin-keysym bindings (SUPER + W
-- and friends) only fire when a Latin layout leads. Installing with a non-Latin
-- one would otherwise leave the desktop unusable.
if is_non_latin(kb_layout:match("^[^,]*"), kb_variant:match("^[^,]*")) then
  -- Variants pair with layouts by position. A list that already names us (as in
  -- "ru,us") moves that entry and its variant to the front rather than gaining a
  -- second us, which would make the toggle cycle through a duplicate.
  local layouts, variants = {}, {}
  for layout in (kb_layout .. ","):gmatch("([^,]*),") do
    layouts[#layouts + 1] = layout
  end
  for variant in (kb_variant .. ","):gmatch("([^,]*),") do
    variants[#variants + 1] = variant
  end

  local us_variant = ""
  for i, layout in ipairs(layouts) do
    if layout == "us" and not non_latin_us_variants:find(" " .. (variants[i] or "") .. " ", 1, true) then
      us_variant = variants[i] or ""
      table.remove(layouts, i)
      if variants[i] then table.remove(variants, i) end
      break
    end
  end

  table.insert(layouts, 1, "us")
  table.insert(variants, 1, us_variant)
  kb_layout = table.concat(layouts, ",")
  kb_variant = table.concat(variants, ",")
  needs_default_toggle = true
end

local layouts = {}
for layout in (kb_layout .. ","):gmatch("([^,]*),") do
  layouts[#layouts + 1] = layout
end

-- Apply a modifier layout-switching option only when more than one layout is
-- configured, so single-layout setups never alter AltGr or Caps Lock.
if #layouts > 1 then
  local switch_mode = keyboard.switch_shortcut()
  if switch_mode == "default" then
    -- Saved selections already include their Latin-leading layout. Keep the
    -- installer's layout-switching shortcut when a non-Latin or multi-layout
    -- Serbian selection remains.
    if not needs_default_toggle then
      for _, layout in ipairs(layouts) do
        if non_latin_layouts:find(" " .. layout .. " ", 1, true) then
          needs_default_toggle = true
          break
        end
      end
    end
    if needs_default_toggle then
      kb_options = kb_options .. ",grp:alts_toggle"
    end
  elseif switch_mode == "alt-shift" then
    kb_options = kb_options .. ",grp:alt_shift_toggle"
  elseif switch_mode == "ctrl-shift" then
    kb_options = kb_options .. ",grp:ctrl_shift_toggle"
  elseif switch_mode == "both-alts" then
    kb_options = kb_options .. ",grp:alts_toggle"
  elseif switch_mode == "both-alts-altgr" then
    kb_options = kb_options .. ",grp:alt_altgr_toggle"
  elseif switch_mode == "caps" then
    -- Drop omarchy:shift_caps_compose so <CAPS> has no conflicting XKB rule.
    kb_options = "grp:caps_toggle"
  end
end

hl.config({
  input = {
    kb_layout = kb_layout,
    kb_variant = kb_variant,
    kb_model = "",
    kb_options = kb_options,
    kb_rules = "",
    follow_mouse = 1,
    sensitivity = 0,

    repeat_rate = 40,
    repeat_delay = 250,
    numlock_by_default = true,

    touchpad = {
      natural_scroll = false,
      clickfinger_behavior = true,
      scroll_factor = 0.4,
    },
  },

  misc = {
    key_press_enables_dpms = true,
    mouse_move_enables_dpms = true,
  },
})

-- Scroll nicely in the terminal. TUIs launched under their own app-id
-- (org.omarchy.agent in the console, org.omarchy.btop, TUI.float, ...) no longer
-- carry the terminal's class, but their initial title is still the terminal's
-- name, so they are matched by that to scroll at the same rate.
local function terminal_scroll(class, title, factor)
  o.window(class, { scroll_touchpad = factor })
  o.window({ class = "(org\\.omarchy\\..*|TUI\\..*)", initial_title = title }, { scroll_touchpad = factor })
end

terminal_scroll("(Alacritty|kitty)", "(Alacritty|kitty)", 1.5)
-- foot only applies its scrollback multiplier to wheel clicks, not precise touchpad scrolling.
terminal_scroll("foot", "foot", 1.5)
terminal_scroll("com.mitchellh.ghostty", "Ghostty", 0.2)
