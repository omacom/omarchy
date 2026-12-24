# Keyboard, Mouse, at Trackpad

Pinipili ang mga layout ng keyboard at mga wika ng input mula sa menu ng Omarchy (`Super + Space`), sa ilalim ng _Setup > Keyboard_. Ang lahat ng mas detalyado, tulad ng bilis ng pag-uulit ng key, sensitivity ng pointer, natural scrolling, at mga gesture sa trackpad, ay itinatakda sa ilalim ng _Setup > Input_, na nagbubukas ng iyong mga setting ng input sa iyong editor. Papalitan ng anumang itakda mo roon ang mga default ng Omarchy.

## Mga layout ng keyboard

Piliin ang mga layout na ginagamit mo sa pag-type, tulad ng English at French, sa ilalim ng _Setup > Keyboard > Keyboard Inputs_. Ang mga pagpipilian ay pareho sa inialok ng installer. Kapag higit sa isa ang mga ito, pindutin ang `Super + I` upang umikot sa mga ito at ang `Super + Shift + I` upang bumalik, o gamitin ang indicator ng keyboard na lumalabas sa kanan ng top bar.

## Pag-tune ng keyboard, mouse, at trackpad

Hinahayaan ka ng Hyprland na i-configure ang lahat ng iyong input nang napakadetalyado. Maaari mong baguhin ang pag-uulit ng keyboard upang maging napakabilis o ipagamit sa trackpad ang natural scrolling. Narito ang isang halimbawa ng ilalagay sa ilalim ng _Setup > Input_:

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

Ang pinakamataas na row ng keyboard ng laptop ay nagpapadala ng mga media key (volume, brightness, at iba pa) bilang default, at ang pagpindot nang matagal sa `Fn` ay nagbibigay ng F1-F12. Ilo-lock ito ng `Fn + Esc` sa kabaligtarang paraan hanggang pindutin mo itong muli.

Karamihan sa mga keyboard ay sila mismo ang nakakaalala ng lock na iyon. Iniiwan ito ng mga ASUS laptop at mga Apple-style na keyboard sa Linux, na sinisimulan sila sa mga media key sa bawat boot. Upang simulan sila sa F1-F12 sa halip, patakbuhin ang `omarchy device keyboard toprow fnkeys` (at ang `omarchy device keyboard toprow mediakeys` upang bumalik). Sa ilang laptop, magkakabisa ito pagkatapos ng reboot. Pinapanatili ng Apple Silicon Macs ang sarili nilang setting.

## Mga gesture sa trackpad

Mag-swipe sa trackpad upang gumalaw sa desktop:

| Gesture | Aksyon |
| --- | --- |
| Tatlong daliri pakaliwa / pakanan | Nakaraan / susunod na workspace, kabilang ang mga walang laman |
| Tatlong daliri pataas | I-toggle ang AI console |
| Tatlong daliri pababa | Buksan ang menu ng Omarchy |
| Apat na daliri pakaliwa / pakanan | Ilipat ang aktibong window sa nakaraan / susunod na workspace |
| Apat na daliri pababa | I-toggle ang fullscreen |

Upang baguhin ang isa, i-unset ito sa ilalim ng _Setup > Input_ bago idagdag ang sarili mong [gesture sa touchpad](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), dahil hindi tatanggap ang Hyprland ng dalawang gesture sa parehong mga daliri at direksyon:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Upang patayin ang lahat ng gesture ng Omarchy, itakda ang `omarchy_default_gestures = false` malapit sa itaas ng `~/.config/hypr/hyprland.lua`, bago mag-load ang mga default ng Omarchy.

Sa mga Dell XPS laptop na may haptic touchpad, maaari mo ring itakda ang lakas ng click sa low, mid, o high sa ilalim ng _Trigger > Hardware > Touchpad Haptics_.

## Pag-type sa Chinese, Japanese, at Korean

Ang mga wikang ito ay tina-type sa pamamagitan ng input method: nagta-type ka ng mga tunog o stroke sa regular na keyboard, at ginagawang mga character ng input method ang mga ito. Nagse-setup ang Omarchy ng isa para sa iyo at binibigyan ang bawat wika ng parehong mga switching hotkey.

### Pag-setup nito

Sa pag-install, piliin ang Japanese, Korean, Chinese (Simplified, Pinyin), Taiwan (Zhuyin), o Hong Kong (Cangjie) kapag nagtanong ang installer tungkol sa iyong keyboard. Awtomatikong kino-configure ng Omarchy ang keyboard at ang katugmang input method, kabilang ang habang nasa offline na first-boot setup.

| Pagpipilian sa installer | Input method |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | Mozc na may US keyboard layout |
| Korean | Karaniwang two-set Hangul |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, sa karaniwang pagkakaayos nitong Zhuyin |
| Hong Kong (Cangjie) | Cangjie, na may mga anyo ng character ng Hong Kong |

Pagkatapos ng pag-install, magdagdag o mag-alis ng mga input method sa ilalim ng _Setup > Keyboard > Input Methods_. Tulad ng _Keyboard Inputs_, nagbubukas ang picker sa loob ng menu ng Omarchy na naka-check ang iyong kasalukuyang mga pinili. I-click o pindutin ang `Enter` upang i-toggle ang isang pagpipilian, at agad na magkakabisa ang bawat pagbabago. Ang pag-deselect ng input method ay nag-aalis nito sa cycle nang hindi ito ina-uninstall, at mananatiling available ang layout ng keyboard.

Ang pagpili ng wikang pang-input ay hindi nagbabago ng wika ng desktop. Sa kabaligtaran, ang pagpili ng Japanese, Korean, o Chinese sa ilalim ng _Setup > Region > Language_ ay nagdaragdag ng input method nito kapag wala ka pa nito.

### Pagpapalit habang nagta-type ka

Nagsisimula ang pag-type sa Latin mode.

| Key | Ano ang ginagawa nito |
| --- | --- |
| `Super + I` | Umiikot sa susunod na input method o layout ng keyboard |
| `Super + Shift + I` | Umiikot pabalik, kaya sa tatlong na-configure ay maaari kang gumalaw sa pagitan ng dalawang magkatabi |
| I-tap ang `Shift` nang mag-isa | Lumalabas mula sa input method tulad ng Pinyin patungo sa mga Latin na letra, at bumabalik muli sa susunod na tap, gaya ng paggana ng Sogou, Microsoft Pinyin, at macOS. Ang `Shift` kasama ng isang letra ay nagta-type pa rin ng malaking letra. |
| 全角/半角 (mga Japanese keyboard) | Ino-toggle ang Japanese input |
| 変換 / 無変換 (mga Japanese keyboard) | Ino-on / ino-off ang Japanese input |
| 한/영 (Korean) | Ino-on at ino-off ang Hangul |
| 한자 (Korean) | Kino-convert sa Hanja |

Sa Korean, gumagana ang 한/영 at 한자 kahit may dedicated key ang iyong keyboard o nagpapadala ito ng Right Alt at Right Ctrl para sa mga ito, gaya ng ginagawa ng maraming laptop. Kaya hindi plain modifier ang Right Alt at Right Ctrl doon, at ino-toggle sa halip ang dictation gamit ang `Alt + Space`.

Lumalabas ang indicator ng keyboard sa kanan ng top bar kapag mayroon ka nang higit sa isang layout ng keyboard o input method. I-click ito upang magpalit ng mga wikang pang-input; ipinapakita ng Japanese ang あ para sa hiragana. Kung marami ka ring layout ng keyboard, i-right-click ang indicator upang umikot sa mga iyon.

Upang pumili sa pagitan ng mga pagpipilian ng Japanese character, lumipat sa Japanese, mag-type ng salitang tulad ng `nihongo`, pagkatapos ay pindutin ang `Space` nang dalawang beses. Pindutin ang `Enter` upang tanggapin ang iyong pinili.

### Mabuting malaman

- Ang mga key ng Hangul, Zhuyin, at Cangjie ay nananatili sa kanilang karaniwang posisyon kahit nagta-type ka ng mga Latin na letra gamit ang Dvorak, Colemak, o AZERTY. Kung hindi ganoon ang sa iyo, dahil nagdagdag ka ng Hangul o Chewing sa mas lumang bersyon ng Omarchy, i-deselect at muling piliin ito sa ilalim ng _Setup > Keyboard > Input Methods_ upang ilipat ang mga key nito roon. Hindi ginagalaw ng Omarchy ang engine na ginagamit mo na sa pag-type.
- Nananatiling available ang `Ctrl + Space` para sa Tmux at Herdr, at nananatiling compose key ang `Shift + CapsLock`.
- Gumagana ang `Super + I` kasama ng anumang Fcitx switching key na ginagamit mo na, at napapanatili ang iyong custom na mga switching key. Maaari mong i-override ang hotkey sa ilalim ng _Setup > Keyboard > Keybindings_.
- Ang Quick, Boshiamy, at Array ay nasa parehong package ng Cangjie at lumalabas sa picker ng _Input Methods_.
- Parehong tumatakbo ang mga input method at ang compose key sa serbisyong [Fcitx5](https://fcitx-im.org/) na tumatakbo na sa bawat session. Para sa mga alternatibong layout o key ng engine, i-install ang settings tool nito gamit ang `omarchy pkg add fcitx5-configtool` at ilunsad ito mula sa terminal.

### Mula sa terminal

Ang `omarchy setup keyboard` at `omarchy setup input` ay nagbubukas ng parehong mga picker tulad ng menu. Upang direktang magdagdag ng isang wika, gamitin ang `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing`, o `cangjie5`.
