# Keyboard, Mouse, Trackpad

Keyboard layouts and input languages are picked from the Omarchy menu (`Super + Space`), under _Setup > Keyboard_. Everything finer, like key repeat speed, pointer sensitivity, natural scrolling, and trackpad gestures, is set under _Setup > Input_, which opens your input settings in your editor. Anything you set there replaces Omarchy's defaults.

## Keyboard layouts

Pick the layouts you type with, such as English and French, under _Setup > Keyboard > Keyboard Inputs_. The choices are the same ones the installer offered. With more than one, press `Super + I` to cycle through them and `Super + Shift + I` to go back, or use the keyboard indicator that appears on the right of the top bar.

## Tuning keyboard, mouse, and trackpad

Hyprland lets you configure all your inputs in great detail. You can change the keyboard repeat to be supersonically fast or make the trackpad use natural scrolling. Here's an example of what to put under _Setup > Input_:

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

### The compose key

CapsLock works as a normal Caps Lock, and `Shift + CapsLock` is the compose key, the key that starts [quick emojis](10-hotkeys.md#quick-emojis) and [other completions](10-hotkeys.md#quick-completions). If you'd rather have the compose key elsewhere, replace `omarchy:shift_caps_compose` in `kb_options`. For example, this moves the compose key to Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### The Hyper key

Turn on _Setup > Keyboard > Hyper Key On_ in the Omarchy menu, or run `omarchy toggle hyperkey`, and Caps Lock becomes the Hyper key. Holding it is the same as holding `Super + Ctrl + Alt + Shift`, a combination Omarchy leaves to you: only `Hyper + C` is taken, for screen recording without audio, so the rest is free for your own hotkeys. Add them under _Setup > Keyboard > Keybindings_, where `HYPER` stands for all four modifiers:

```lua
o.bind("HYPER + B", "Browser", "omarchy-launch-browser")
o.bind("HYPER + O", "Obsidian", o.launch_sole("obsidian", "obsidian"))
```

Tapping Caps Lock on its own sends Escape, and `Shift + CapsLock` stays the compose key. Caps Lock itself is gone while the Hyper key is on, so turn it off under _Setup > Keyboard > Hyper Key Off_ to get it back. If Caps Lock was on when you turned the Hyper key on, one press of the key turns it off. To keep a tap from sending Escape, set `omarchy_hyperkey_escape = false` near the top of `~/.config/hypr/hyprland.lua`.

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

To change one, unset it under _Setup > Input_ before adding your own [touchpad gesture](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), since Hyprland won't take two gestures on the same fingers and direction:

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

After install, add or remove input methods under _Setup > Keyboard > Input Methods_. Like _Keyboard Inputs_, the picker opens inside the Omarchy menu with your current selections checked. Click or press `Enter` to toggle a choice, and each change applies immediately. Deselecting an input method removes it from the cycle without uninstalling it, and the keyboard layout remains available.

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
