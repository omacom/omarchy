-- Volume, brightness, keyboard backlight, and touchpad controls.

-- omarchy-hw-match's DMI rule in Lua: reading two small sysfs files costs
-- nothing at config load, while asking the helper would start a process on
-- every reload.
local function dmi_matches(pattern)
  local files = { "/sys/class/dmi/id/product_name", "/sys/class/dmi/id/product_family" }

  for _, file in ipairs(files) do
    local handle = io.open(file, "r")

    if handle then
      local line = handle:read("*l") or ""
      handle:close()

      if line:lower():find(pattern, 1, true) then
        return true
      end
    end
  end

  return false
end

-- The touchpad key on the Acer Aspire AL15-71P only reports XF86TouchpadOff,
-- never On or Toggle, so the default "disable" binding would leave the touchpad
-- off with no way back from the keyboard: every press disables it again. Treat
-- that key as a toggle on this model. Other AL15 variants are not covered until
-- one is confirmed to behave the same way.
local touchpad_off_is_toggle = dmi_matches("aspire al15-71p")

o.bind("XF86AudioRaiseVolume", "Volume up", { audio = "raise" }, { locked = true, repeating = true })
o.bind("XF86AudioLowerVolume", "Volume down", { audio = "lower" }, { locked = true, repeating = true })
o.bind("XF86AudioMute", "Mute", { audio = "mute-toggle" }, { locked = true })
o.bind("XF86AudioMicMute", "Mute microphone", "omarchy-audio-input-mute", { locked = true })
o.bind("XF86WebCam", "Sync camera privacy", "omarchy-camera-privacy", { locked = true, non_consuming = true })
o.bind("XF86CameraAccessToggle", "Sync camera privacy", "omarchy-camera-privacy", { locked = true, non_consuming = true })
o.bind("XF86MonBrightnessUp", "Brightness up", { brightness = "raise" }, { locked = true, repeating = true })
o.bind("XF86MonBrightnessDown", "Brightness down", { brightness = "lower" }, { locked = true, repeating = true })
o.bind("SHIFT + XF86MonBrightnessUp", "Brightness maximum", "omarchy-brightness-display 100%", { locked = true, repeating = true })
o.bind("SHIFT + XF86MonBrightnessDown", "Brightness minimum", "omarchy-brightness-display 1%", { locked = true, repeating = true })
o.bind("XF86KbdBrightnessUp", "Keyboard brightness up", "omarchy-brightness-keyboard up", { locked = true, repeating = true })
o.bind("XF86KbdBrightnessDown", "Keyboard brightness down", "omarchy-brightness-keyboard down", { locked = true, repeating = true })
-- MacBooks have no keyboard-backlight keys. Ctrl and the display brightness
-- keys drive the keyboard backlight instead. The labels stay the short ones:
-- the keybindings menu elides a row past 78 characters.
o.bind("CTRL + XF86MonBrightnessDown", "Keyboard brightness down", "omarchy-brightness-keyboard down", { locked = true, repeating = true })
o.bind("CTRL + XF86MonBrightnessUp", "Keyboard brightness up", "omarchy-brightness-keyboard up", { locked = true, repeating = true })
o.bind("XF86KbdLightOnOff", "Keyboard backlight cycle", "omarchy-brightness-keyboard cycle", { locked = true })
o.bind("XF86PerformanceMode", "Cycle power profile", "omarchy-powerprofiles-cycle", { locked = true })
o.bind("XF86TouchpadToggle", "Toggle touchpad", "omarchy-device-touchpad", { locked = true })
-- Some Samsung Galaxy Books send the touchpad key with Ctrl+Meta held.
o.bind("CTRL + SUPER + XF86TouchpadToggle", "Toggle touchpad", "omarchy-device-touchpad", { locked = true })
o.bind("XF86TouchpadOn", "Enable touchpad", "omarchy-device-touchpad on", { locked = true })
if touchpad_off_is_toggle then
  o.bind("XF86TouchpadOff", "Toggle touchpad", "omarchy-device-touchpad toggle", { locked = true })
else
  o.bind("XF86TouchpadOff", "Disable touchpad", "omarchy-device-touchpad off", { locked = true })
end

-- Precise volume and brightness controls.
o.bind("ALT + XF86AudioRaiseVolume", "Volume up precise", "omarchy-audio-output-volume +1", { locked = true, repeating = true })
o.bind("ALT + XF86AudioLowerVolume", "Volume down precise", "omarchy-audio-output-volume -1", { locked = true, repeating = true })
o.bind("ALT + XF86MonBrightnessUp", "Brightness up precise", "omarchy-brightness-display +1%", { locked = true, repeating = true })
o.bind("ALT + XF86MonBrightnessDown", "Brightness down precise", "omarchy-brightness-display 1%-", { locked = true, repeating = true })

-- Media controls.
o.bind("XF86AudioNext", "Next track", { ipc = "media.next" }, { locked = true })
o.bind("ALT + XF86AudioPlay", "Next track", { ipc = "media.next" }, { locked = true })
o.bind("XF86AudioPause", "Pause", { ipc = "media.playPause" }, { locked = true })
o.bind("XF86AudioPlay", "Play", { ipc = "media.playPause" }, { locked = true })
o.bind("XF86AudioPrev", "Previous track", { ipc = "media.previous" }, { locked = true })
o.bind("ALT + SHIFT + XF86AudioPlay", "Previous track", { ipc = "media.previous" }, { locked = true })
o.bind("XF86Eject", "Eject media", "eject", { locked = true })

o.bind("SHIFT + XF86AudioMute", "Switch audio output", "omarchy-audio-output-switch", { locked = true })
o.bind("SHIFT + XF86AudioPause", "Switch media source", "omarchy-audio-source-switch", { locked = true })
o.bind("SHIFT + XF86AudioPlay", "Switch media source", "omarchy-audio-source-switch", { locked = true })
