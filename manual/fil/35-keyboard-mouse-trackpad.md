# Keyboard, Mouse, Trackpad

Pinipili ang mga layout ng keyboard at mga wika ng input mula sa menu ng Omarchy (`Super + Space`), sa ilalim ng _Setup > Keyboard_. Nasa ilalim naman ng _Setup > Hardware > Input_ ang lahat ng mas detalyado, tulad ng bilis ng pag-uulit ng key, sensitivity ng pointer, natural scrolling, at mga gesture sa trackpad, na nagbubukas ng mga setting mo ng input sa editor mo. Papalitan ng anumang ilalagay mo roon ang mga default ng Omarchy.

## Mga layout ng keyboard

Piliin ang mga layout na ginagamit mo sa pag-type, tulad ng English at French, sa ilalim ng _Setup > Keyboard > Layouts_. Pareho ang mga pagpipilian sa mga inalok ng installer. Kung higit sa isa ang napili mo, pindutin ang `Super + I` para umikot sa mga ito at ang `Super + Shift + I` para bumalik, o gamitin ang indicator ng keyboard na lumalabas sa kanan ng top bar.

## Pag-tune ng keyboard, mouse, at trackpad

Hinahayaan ka ng Hyprland na i-configure ang lahat ng input mo nang napakadetalyado. Maaari mong pabilisin nang todo ang pag-uulit ng keyboard o ipagamit ang natural scrolling sa trackpad. Narito ang isang halimbawa ng ilalagay sa ilalim ng _Setup > Hardware > Input_:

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

Maaari mong [tingnan ang lahat ng opsyon sa input](https://wiki.hypr.land/Configuring/Basics/Variables/#input) sa wiki ng Hyprland.

### Ang compose key

Gumagana ang CapsLock bilang normal na Caps Lock, at ang `Shift + CapsLock` ang compose key, ang key na nagsisimula ng [mabilisang emoji](10-hotkeys.md#quick-emojis) at [iba pang completion](10-hotkeys.md#quick-completions). Kung mas gusto mong nasa ibang lugar ang compose key, palitan ang `omarchy:shift_caps_compose` sa `kb_options`. Halimbawa, inililipat nito ang compose key sa Right Alt:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Paggamit ng Alt bilang Super

Sa ilang keyboard, hindi maginhawang gamitin ang Windows o Cmd key bilang Super. Maaari mo itong ipagpalit sa Alt gamit ang pagbabagong ito:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Mga function key

Ipinapadala ng pinakamataas na row ng keyboard ng laptop ang mga media key (volume, brightness, at iba pa) bilang default, at ang pagpindot nang matagal sa `Fn` ang nagbibigay ng F1-F12. Ni-la-lock ng `Fn + Esc` ang kabaligtaran nito hanggang pindutin mo ito ulit.

Karamihan ng mga keyboard ay sila mismo ang nakakaalala ng lock na iyon. Iniiwan ito ng mga ASUS laptop at Apple-style na keyboard sa Linux, na sinisimulan sila sa mga media key sa bawat boot. Para simulan sila sa F1-F12 sa halip, patakbuhin ang `omarchy device keyboard toprow fnkeys` (at ang `omarchy device keyboard toprow mediakeys` para bumalik). Sa ilang laptop, magkakabisa ito pagkatapos mag-reboot. Pinapanatili ng mga Apple Silicon Mac ang sarili nilang setting.

## Mga gesture sa trackpad

Mag-swipe sa trackpad para gumalaw sa desktop:

| Gesture | Aksyon |
| --- | --- |
| Tatlong daliri pakaliwa / pakanan | Nakaraan / susunod na workspace, kasama ang mga walang laman |
| Tatlong daliri pataas | I-toggle ang AI console |
| Tatlong daliri pababa | Buksan ang menu ng Omarchy |
| Apat na daliri pakaliwa / pakanan | Ilipat ang aktibong window sa nakaraan / susunod na workspace |
| Apat na daliri pababa | I-toggle ang fullscreen |

Para baguhin ang isa, i-unset muna ito sa ilalim ng _Setup > Hardware > Input_ bago idagdag ang sarili mong [gesture sa touchpad](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), dahil hindi tatanggap ang Hyprland ng dalawang gesture sa parehong mga daliri at direksyon:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Para i-off ang lahat ng gesture ng Omarchy, itakda ang `omarchy_default_gestures = false` malapit sa itaas ng `~/.config/hypr/hyprland.lua`, bago mag-load ang mga default ng Omarchy.

Sa mga Dell XPS laptop na may haptic touchpad, maaari mo ring itakda ang lakas ng click sa low, mid, o high sa ilalim ng _Trigger > Hardware > Touchpad Haptics_.

## Pag-type sa Chinese, Japanese, at Korean

Tinatype ang mga wikang ito sa pamamagitan ng isang input method: nagta-type ka ng mga tunog o stroke sa isang regular na keyboard, at ginagawa itong mga character ng input method. Nagse-setup ang Omarchy ng isa para sa iyo at binibigyan ang bawat wika ng parehong mga hotkey sa pagpapalit.

### Pag-set up nito

Sa pag-install, piliin ang Japanese, Korean, Chinese (Simplified, Pinyin), Taiwan (Zhuyin), o Hong Kong (Cangjie) kapag tinanong ng installer ang keyboard mo. Awtomatikong kino-configure ng Omarchy ang keyboard at ang katugmang input method, kasama na sa panahon ng offline na first-boot setup.

| Pinili sa installer | Input method |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | Mozc na may US keyboard layout |
| Korean | Karaniwang two-set na Hangul |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, sa karaniwang ayos nitong Zhuyin |
| Hong Kong (Cangjie) | Cangjie, na may mga anyo ng character ng Hong Kong |

Pagkatapos mag-install, magdagdag o mag-alis ng mga input method sa ilalim ng _Setup > Keyboard > Input Methods_. Tulad ng _Layouts_, bumubukas ang picker sa loob ng menu ng Omarchy na naka-check ang kasalukuyan mong mga pinili. I-click o pindutin ang `Enter` para i-toggle ang isang pagpipilian, at agad na magkakabisa ang bawat pagbabago. Inaalis ng pag-deselect ng isang input method ito mula sa cycle nang hindi ito ina-uninstall, at mananatiling available ang layout ng keyboard.

Hindi binabago ng pagpili ng isang wika ng input ang wika ng desktop. Sa kabaligtaran naman, ang pagpili ng Japanese, Korean, o Chinese sa ilalim ng _Setup > Region > Language_ ay nagdaragdag ng input method nito kapag wala ka pa nito.

### Pagpapalit habang nagta-type ka

Nagsisimula ang pag-type sa Latin mode.

| Key | Ano ang ginagawa nito |
| --- | --- |
| `Super + I` | Umiikot sa susunod na input method o layout ng keyboard |
| `Super + Shift + I` | Umiikot pabalik, kaya sa tatlong na-configure ay maaari kang gumalaw sa pagitan ng dalawang magkatabi |
| I-tap ang `Shift` nang mag-isa | Lumalabas mula sa isang input method tulad ng Pinyin papunta sa mga letrang Latin, at bumabalik sa susunod na tap, gaya ng paggana ng Sogou, Microsoft Pinyin, at macOS. Ang `Shift` kasama ng isang letra ay nagta-type pa rin ng malaking letra. |
| 全角/半角 (mga Japanese keyboard) | Nagto-toggle ng Japanese input |
| 変換 / 無変換 (mga Japanese keyboard) | Nag-o-on / nag-o-off ng Japanese input |
| 한/영 (Korean) | Nag-o-on at nag-o-off ng Hangul |
| 한자 (Korean) | Nagko-convert sa Hanja |

Sa Korean, gumagana ang 한/영 at 한자 kahit may mga dedicated key ang keyboard mo o Right Alt at Right Ctrl ang ipinapadala nito para sa mga iyon, gaya ng maraming laptop. Kaya hindi plain modifier doon ang Right Alt at Right Ctrl, at sa halip ay nagto-toggle ang dictation gamit ang `Alt + Space`.

Lumalabas ang indicator ng keyboard sa kanan ng top bar kapag mayroon ka nang higit sa isang layout ng keyboard o input method. I-click ito para magpalit ng mga wika ng input; ipinapakita ng Japanese ang あ para sa hiragana. Kung marami ka ring layout ng keyboard, i-right-click ang indicator para umikot sa mga iyon.

Para pumili sa pagitan ng mga pagpipilian ng Japanese character, lumipat sa Japanese, mag-type ng salitang tulad ng `nihongo`, pagkatapos ay pindutin ang `Space` nang dalawang beses. Pindutin ang `Enter` para tanggapin ang pinili mo.

### Mahalagang malaman

- Nananatili ang mga key ng Hangul, Zhuyin, at Cangjie sa kanilang karaniwang mga posisyon kahit nagta-type ka ng mga letrang Latin gamit ang Dvorak, Colemak, o AZERTY. Kung hindi ganoon ang sa iyo, dahil nagdagdag ka ng Hangul o Chewing sa isang mas lumang bersyon ng Omarchy, i-deselect at piliin itong muli sa ilalim ng _Setup > Keyboard > Input Methods_ para ilipat ang mga key nito roon. Hindi ginagalaw ng Omarchy ang isang engine na ginagamit mo na sa pag-type.
- Mananatiling available ang `Ctrl + Space` para sa Tmux at Herdr, at mananatiling compose key ang `Shift + CapsLock`.
- Gumagana ang `Super + I` kasabay ng anumang Fcitx switching key na ginagamit mo na, at napapanatili ang mga custom switching key mo. Maaari mong i-override ang hotkey sa ilalim ng _Setup > Keyboard > Keybindings_.
- Kasama ang Quick, Boshiamy, at Array sa parehong package ng Cangjie at lumalabas sa picker ng _Input Methods_.
- Parehong tumatakbo ang mga input method at ang compose key sa serbisyong [Fcitx5](https://fcitx-im.org/) na tumatakbo na sa bawat session. Para sa mga alternatibong layout o key ng engine, i-install ang settings tool nito gamit ang `omarchy pkg add fcitx5-configtool` at ilunsad ito mula sa isang terminal.

### Mula sa terminal

Binubuksan ng `omarchy setup keyboard` at `omarchy setup input` ang parehong mga picker tulad ng sa menu. Para direktang magdagdag ng isang wika, gamitin ang `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing`, o `cangjie5`.
