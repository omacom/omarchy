-- The Hyper key (omarchy-toggle-hyperkey). Caps Lock held is Super + Ctrl + Alt +
-- Shift at once, a plane left free for your own hotkeys (o.bind("HYPER + T", ...)).
-- Tapped on its own, it's Escape. Shift + Caps Lock stays the compose key.
--
-- Toggles load after ~/.config/hypr/input.lua, so the option joins whatever
-- kb_options are set there, and coming last, it wins over any other option that
-- remaps Caps Lock.
local kb_options = hl.get_config("input.kb_options") or ""

if not ("," .. kb_options .. ","):find(",omarchy:caps_hyper,", 1, true) then
  hl.config({
    input = {
      kb_options = kb_options == "" and "omarchy:caps_hyper" or kb_options .. ",omarchy:caps_hyper",
    },
  })
end

-- XKB has no tap, so the tap is timed here: Caps Lock pressed with nothing else
-- held, let go within tap_ms, with no other key pressed in between. Set
-- omarchy_hyperkey_escape = false near the top of ~/.config/hypr/hyprland.lua to
-- have a tap do nothing.
if _G.omarchy_hyperkey_escape ~= false then
  local caps_lock = 66 -- XKB keycodes are evdev codes plus 8
  local tap_ms = 300
  -- A key whose release was never seen, say across a VT switch, stops counting
  -- as held after this long, so it can't keep every tap from being one.
  local stale_ms = 10000

  local held = {}
  local caps_down_at = nil
  -- When Caps Lock last went down ([1]) and up ([0]). An input method such as
  -- fcitx5 hands the keys it doesn't use back through a virtual keyboard of its
  -- own, with the same time, and that copy is not a second tap.
  local caps_seen = {}

  local function anything_held(now)
    for keycode, since in pairs(held) do
      local age = now - since
      if age >= 0 and age < stale_ms then
        return true
      end
      held[keycode] = nil
    end
    return false
  end

  -- A Caps Lock that was on when the Hyper key came on stays on until the key is
  -- pressed once more (see caps_hyper in /etc/xkb/symbols/omarchy). That press
  -- turns Caps Lock off, so it is not a tap.
  local function caps_lock_on()
    for _, device in ipairs(hl.get_devices()) do
      if device.caps_lock then
        return true
      end
    end
    return false
  end

  -- Escape goes down and up at once, while Hyprland is still handling the Caps
  -- Lock release. send_key_state leaves the window thinking no modifier is on at
  -- all, not even Num Lock, and on the wrong layout. The modifiers Hyprland sends
  -- right after, for the release, set that straight; an up sent any later would
  -- undo it until the next modifier key. Like the clipboard shortcuts in
  -- bindings/clipboard.lua, it reaches focused layer-shell surfaces such as
  -- Omarchy's menu.
  local function send_escape()
    hl.dispatch(hl.dsp.send_key_state({ mods = "", key = "Escape", state = "down" }))
    hl.dispatch(hl.dsp.send_key_state({ mods = "", key = "Escape", state = "up" }))
  end

  hl.on("input.keyboard.key", function(keycode, time_ms, state)
    if keycode == caps_lock then
      -- State 2 is a repeat, which changes nothing.
      if state > 1 or caps_seen[state] == time_ms then
        return
      end
      caps_seen[state] = time_ms

      if state == 1 then
        caps_down_at = not anything_held(time_ms) and not caps_lock_on() and time_ms or nil
      else
        local tapped = caps_down_at and time_ms - caps_down_at < tap_ms
        caps_down_at = nil
        if tapped then
          send_escape()
        end
      end
    elseif state == 1 then
      caps_down_at = nil
      held[keycode] = time_ms
    elseif state == 0 then
      held[keycode] = nil
    end
  end)
end
