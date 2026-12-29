# Keyboard, Mouse, Trackpad

Keyboard layouts and input languages are picked from the Omarchy menu (`Super + Space`), under _Setup > Keyboard_. Everything finer, like key repeat speed, pointer sensitivity, natural scrolling, and trackpad gestures, is set under _Setup > Hardware > Input_, which opens your input settings in your editor. Anything you set there replaces Omarchy's defaults.

## Keyboard layouts

Pick the layouts you type with, such as English and French, under _Setup > Keyboard > Layouts_. The choices are the same ones the installer offered. With more than one, press `Super + I` to cycle through them and `Super + Shift + I` to go back, or use the keyboard indicator that appears on the right of the top bar.

## Tuning keyboard, mouse, and trackpad

Hyprland lets you configure all your inputs in great detail. You can change the keyboard repeat to be supersonically fast or make the trackpad use natural scrolling. Here's an example of what to put under _Setup > Hardware > Input_:

```lua
hl.config({
  input = {
    -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt
    kb_layout = "us,dk",
    kb_options = "omarchy:shift_caps_compose,grp:alts_toggle",

    -- Change speed of keyboard repeat
    repeat_rate = 40,
    repeat_delay = 600,

    -- Increase sensitivity for mouse/trackpad (default: 0)
    sensitivity = 0.35,

    touchpad = {
      -- Use natural (inverse) scrolling
      natural_scroll = true,

      -- Use two-finger clicks for right-click instead of lower-right corner
      clickfinger_behavior = true,

      -- Control the speed of your scrolling
      scroll_factor = 0.3,
    },
  },
})

-- Scroll faster in the terminal
o.window("(Alacritty|kitty|foot)", { scroll_touchpad = 1.5 })
```

You can [see all the input options](https://wiki.hypr.land/Configuring/Basics/Variables/#input) on the Hyprland wiki.

### macOS-style mouse acceleration

Omarchy keeps mice on Hyprland's default adaptive acceleration profile, because mice vary widely in device name and DPI. If you want macOS-style pointer acceleration on one mouse, you can opt in with a custom curve scoped to that device under _Setup > Hardware > Input_. Find the mouse's name with `hyprctl devices`, then use it in an `hl.device` block:

```lua
hl.device({
  name = "your-mouse-name",
  -- Opt-in macOS-style pointer acceleration curve (calibrated to 1000 DPI).
  accel_profile = "custom 0.5 0.0000 0.2439 0.5603 0.9768 1.5030 2.1382 2.8755 3.7048 4.6148 5.5943 6.6327 7.7207 8.8500 10.0135 11.2054 12.4204 13.6546 14.9043 16.1666 17.4393 18.7202 20.0078 21.3006 22.5977 23.8980 25.2007 26.5053 27.8113 29.1181 30.4255 31.7331 33.0407 34.3482 35.6552 36.9618 38.2678 39.5732 40.8778 42.1816 43.4845 44.7867 46.0879 47.3883 48.6877 49.9863 51.2839 52.5807 53.8765 55.1715 56.4657 57.7590 59.0514 60.3430 61.6338 62.9239 64.2131 65.5016 66.7894 68.0764 69.3627 70.6484 71.9333 73.2177 74.5013",
})
```

Scoping it to the mouse leaves touchpads and other pointing devices on their own settings. If no device matches the name, Hyprland ignores the block and nothing changes, so this is also harmless on a desktop without a touchpad.

The string is a libinput/Hyprland custom profile: 64 points at a 0.5 counts/ms step, sampled from macOS's pointer acceleration curve on a 1000-DPI Logitech mouse. The resulting gain (output speed divided by input speed) is roughly 0.49x at very slow speeds, 0.75x at 2 counts/ms, 1.15x at 4 counts/ms, 1.48x at 6 counts/ms, 1.99x at 12 counts/ms, and 2.37x at 31.5 counts/ms. Once a custom `accel_profile` is set, `sensitivity` is ignored, so no separate sensitivity value is needed.

The curve is calibrated to 1000 DPI. A mouse with a different DPI reports a different number of counts for the same physical speed, so it will feel faster or slower than intended; you may need to adjust the curve points for your mouse, or remove the `hl.device` block and tune `sensitivity` instead. To revert, remove the `hl.device` block, or set `accel_profile = "adaptive"` and `sensitivity = 0`, which are the defaults.

### The compose key

CapsLock works as a normal Caps Lock, and `Shift + CapsLock` is the compose key, the key that starts [quick emojis](10-hotkeys.md#quick-emojis) and [other completions](10-hotkeys.md#quick-completions). If you'd rather have the compose key elsewhere, replace `omarchy:shift_caps_compose` in `kb_options`. For example, this moves the compose key to Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Using Alt as Super

On some keyboards, it's not convenient to use the Windows or Cmd key as Super. You can swap it with Alt using this change:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Function keys

The top row of a laptop keyboard sends the media keys (volume, brightness and so on) by default, and holding `Fn` gives F1-F12. `Fn + Esc` locks it the other way round until you press it again.

Most keyboards remember that lock themselves. ASUS laptops and Apple-style keyboards leave it to Linux, which starts them on the media keys at every boot. To have them start on F1-F12 instead, run `omarchy device keyboard toprow fnkeys` (and `omarchy device keyboard toprow mediakeys` to go back). On some laptops it takes effect after a reboot. Apple Silicon Macs keep their own setting.

## Trackpad gestures

Swipe on the trackpad to move around the desktop:

| Gesture | Action |
| --- | --- |
| Three fingers left / right | Previous / next workspace, including empty ones |
| Three fingers up | Toggle the AI console |
| Three fingers down | Open the Omarchy menu |
| Four fingers left / right | Move the active window to the previous / next workspace |
| Four fingers down | Toggle fullscreen |

To change one, unset it under _Setup > Hardware > Input_ before adding your own [touchpad gesture](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), since Hyprland won't take two gestures on the same fingers and direction:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

To turn all of Omarchy's gestures off, set `omarchy_default_gestures = false` near the top of `~/.config/hypr/hyprland.lua`, before Omarchy's defaults load.

On Dell XPS laptops with a haptic touchpad, you can also set the click strength to low, mid, or high under _Trigger > Hardware > Touchpad Haptics_.

## Typing in Chinese, Japanese, and Korean

These languages are typed through an input method: you type sounds or strokes on a regular keyboard, and the input method turns them into characters. Omarchy sets one up for you and gives every language the same switching hotkeys.

### Setting it up

At install, select Japanese, Korean, Chinese (Simplified, Pinyin), Taiwan (Zhuyin), or Hong Kong (Cangjie) when the installer asks for your keyboard. Omarchy configures the keyboard and the matching input method automatically, including during offline first-boot setup.

| Installer choice | Input method |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | Mozc with a US keyboard layout |
| Korean | Standard two-set Hangul |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, in its standard Zhuyin arrangement |
| Hong Kong (Cangjie) | Cangjie, with Hong Kong character forms |

After install, add or remove input methods under _Setup > Keyboard > Input Methods_. Like _Layouts_, the picker opens inside the Omarchy menu with your current selections checked. Click or press `Enter` to toggle a choice, and each change applies immediately. Deselecting an input method removes it from the cycle without uninstalling it, and the keyboard layout remains available.

Selecting an input language does not change the desktop language. The other way round, choosing Japanese, Korean, or Chinese under _Setup > Region > Language_ adds its input method when you have none yet.

### Switching while you type

Typing starts in Latin mode.

| Key | What it does |
| --- | --- |
| `Super + I` | Cycles to the next input method or keyboard layout |
| `Super + Shift + I` | Cycles back, so with three configured you can move between two neighbours |
| Tap `Shift` on its own | Steps out of an input method like Pinyin into Latin letters, and back again on the next tap, the way Sogou, Microsoft Pinyin, and macOS work. `Shift` plus a letter still types a capital. |
| 全角/半角 (Japanese keyboards) | Toggles Japanese input |
| 変換 / 無変換 (Japanese keyboards) | Turns Japanese input on / off |
| 한/영 (Korean) | Switches Hangul on and off |
| 한자 (Korean) | Converts to Hanja |

With Korean, 한/영 and 한자 work whether your keyboard has dedicated keys or sends Right Alt and Right Ctrl for them, as many laptops do. So Right Alt and Right Ctrl are not plain modifiers there, and dictation toggles with `Alt + Space` instead.

The keyboard indicator appears on the right of the top bar once you have more than one keyboard layout or input method. Click it to switch input languages; Japanese displays あ for hiragana. If you also have multiple keyboard layouts, right-click the indicator to cycle those.

To pick between Japanese character choices, switch to Japanese, type a word such as `nihongo`, then press `Space` twice. Press `Enter` to accept your choice.

### Good to know

- Hangul, Zhuyin, and Cangjie keys stay in their standard positions even when you type Latin letters with Dvorak, Colemak, or AZERTY. If yours don't, because you added Hangul or Chewing on an older version of Omarchy, deselect and reselect it under _Setup > Keyboard > Input Methods_ to move its keys there. Omarchy leaves an engine you already type with alone.
- `Ctrl + Space` stays available for Tmux and Herdr, and `Shift + CapsLock` stays the compose key.
- `Super + I` works alongside any Fcitx switching keys you already use, and your custom switching keys are preserved. You can override the hotkey under _Setup > Keyboard > Keybindings_.
- Quick, Boshiamy, and Array come in the same package as Cangjie and appear in the _Input Methods_ picker.
- Input methods and the compose key both run on the [Fcitx5](https://fcitx-im.org/) service already running in every session. For alternative engine layouts or keys, install its settings tool with `omarchy pkg add fcitx5-configtool` and launch it from a terminal.

### From the terminal

`omarchy setup keyboard` and `omarchy setup input` open the same pickers as the menu. To add one language directly, use `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing`, or `cangjie5`.
