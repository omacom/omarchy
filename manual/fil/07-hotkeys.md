# Mga Hotkey

Makikita mo ang lahat ng pangunahing keyboard binding gamit ang `Super + K` (mga binding ng Tmux gamit ang `Super + Alt + K` at mga binding ng Herdr gamit ang `Super + Ctrl + K`).

## Paano nakaayos ang mga hotkey

Nasa isang plane ang bawat hotkey, na itinatakda ng mga modifier nito, at iisa lang ang trabaho ng bawat plane. Iyan ang pumipigil sa mga hotkey na maghalo-halo, at ibig sabihin, kadalasan ay mahuhulaan mo kung saan naroroon ang isang bagay.

| Plane | Ano ang naroroon | Mga Halimbawa |
| --- | --- | --- |
| `Super + key` | Ang sistema: mga window, workspace, layout, at pangunahing menu | `Super + Space` menu ng Omarchy, `Super + W` isara ang window, `Super + F` full screen |
| `Super + Shift + key` | Mga App | `Super + Shift + B` browser, `Super + Shift + E` email, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Mga panel at menu ng sistema | `Super + Ctrl + A` audio, `Super + Ctrl + N` network, `Super + Ctrl + C` menu ng capture |
| `Super + Ctrl + Alt + key` | Mga mabilisang aksyon at abiso | `Super + Ctrl + Alt + T` ipakita ang oras, `Super + Ctrl + Alt + B` baterya, `Super + Ctrl + Alt + C` screenshot |

Ang pagdaragdag ng `Alt` sa isang hotkey ay nagbibigay sa iyo ng variant ng parehong bagay, hindi kailanman ng ibang bagay na walang kaugnayan:

- `Super + Shift + B` ay nagbubukas ng browser; ang `Super + Shift + Alt + B` ay nagbubukas ng pribadong window
- `Super + Shift + E` ay nagbubukas ng email; ang `Super + Shift + Alt + E` ay nagsisimula ng bago
- `Super + F` ay nagfu-full screen; ang `Super + Alt + F` ay nagfu-full width
- `Super + Ctrl + C` ay nagbubukas ng menu ng capture; ang `Super + Ctrl + Alt + C` ay nilalaktawan ang menu at kumukuha ng screenshot

Kapag nagdaragdag ng hotkey:

1. Piliin ang plane batay sa ginagawa nito, pagkatapos ay piliin ang key.
2. Huwag ilipat ang isang umiiral na hotkey para magkaroon ng puwang. Maghanap ng bakanteng key sa tamang plane.
3. Gamitin lang ang `Alt` para sa variant ng hotkey na wala nito.

May ilang hotkey na lumalabag sa mga patakarang ito dahil maginhawa ang mga ito. Ang `Shift` na may arrow o `Tab` ay gumagalaw o bumabaligtad sa halip na magbukas ng app, at gumagana ang `Print`, ang mga media key, `Alt + Tab`, at `Ctrl + Alt + Del` kung paano gumagana ang mga ito sa lahat ng iba pang lugar. Mga exception ang mga ito, hindi mga pattern na dapat gayahin.

Kung hindi angkop sa iyo ang isang default (halimbawa, gusto mo ng `Super + Shift + S` para sa mga screenshot tulad sa Windows), i-rebind ito sa `~/.config/hypr/bindings.lua`.

## Pag-navigate

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Super + Space`           | Menu ng Omarchy (mga app at lahat ng iba pa)    |
| `Super + Alt + Space` | Grid ng mga app |
| `Super + Escape` | Menu ng sistema (suspend, restart, atbp.)  |
| `Super + Ctrl + L` | I-lock ang computer |
| `Super + W` or `Super + Q` | Isara ang window             |
| `Ctrl + Alt + Del` | Isara ang lahat ng window |
| `Super + K` | Ipakita ang lahat ng hotkey |
| `Super + Alt + K` | Ipakita ang mga hotkey ng tmux |
| `Super + Ctrl + K` | Ipakita ang mga hotkey ng herdr |
| `Super + M` | I-minimize ang window sa dock |
| `Super + T`               | I-toggle ang window sa pagitan ng tiling/floating             |
| `Super + J` | I-toggle ang posisyon ng window (pahalang/patayo) |
| `Super + O`               | I-toggle ang pag-pop ng window sa sticky'n'floating |
| `Super + L`               | Mag-cycle sa mga layout na dwindle, floating, at scrolling |
| `Super + Alt + L`         | Mag-cycle sa mga layout sa kabaligtarang direksyon |
| `Super + F`                 | Mag-full screen              |
| `Super + Alt + F`                 | Mag-full width              |
| `Super + Ctrl + F`                 | Mag-full screen sa loob ng window              |
| `Super + 1…9/0`         | Tumalon sa partikular na workspace (ang 0 ay 10) sa nakatuong monitor |
| `Super + Tab` | Tumalon sa susunod na workspace sa nakatuong monitor |
| `Super + Shift + Tab` | Tumalon sa nakaraang workspace sa nakatuong monitor |
| `Super + Ctrl + Tab` | Tumalon sa dating workspace sa nakatuong monitor |
| `Super + Shift + 1…9/0` | Ilipat ang window sa workspace sa nakatuong monitor |
| `Super + Shift + Alt + 1…9/0` | Ilipat ang window sa workspace sa nakatuong monitor nang hindi sumusunod |
| `Super + S` | I-toggle ang buong scratchpad |
| `Super + Alt + S` | Ilipat ang window sa buong scratchpad |
| `Super + the key above Tab` (grave sa mga layout ng US) | I-toggle ang Quake console |
| `Super + Shift + the key above Tab` (grave sa mga layout ng US) | Ilipat ang window sa Quake console |
| `Super + Shift + Ctrl + Arrows` | Ilipat ang window sa monitor sa direksyong iyon |
| `Super + Shift + Alt + Arrows` | Ilipat ang workspace sa monitor sa direksyong iyon |
| `Super + Arrow`  | Ilipat ang focus sa window sa direksyon ng arrow, tumatawid sa monitor sa panig na iyon sa gilid ng screen |
| `Super + Shift + Arrow`  | Ipalit ang window sa isa pa sa direksyon ng arrow, kasama ang nasa monitor sa panig na iyon |
| `Super + Minus` | Palawakin ang window pakaliwa |
| `Super + Equal` | Paliitin ang window pakaliwa |
| `Super + Shift + Minus` | Paliitin ang window pataas |
| `Super + Shift + Equal` | Palawakin ang window pababa |
| `Super + Alt + Minus/Equal` | Parehong pag-resize sa mas maliliit na hakbang |
| `Super + Ctrl + Minus/Equal` | Parehong pag-resize sa mas malalaking hakbang |
| `Super + Alt + Home` | I-save ang lapad ng window |
| `Super + Home` | Ibalik ang na-save na lapad ng window |
| `Super + Left Mouse` | I-drag ang window sa paligid |
| `Super + Right Mouse` | I-resize ang window |
| `Super + Scroll Wheel` | Mag-scroll sa mga workspace sa nakatuong monitor |
| `Super + G`               | I-toggle ang paggrupo ng window      |
| `Super + Alt + G`               | Ilabas ang window sa paggrupo      |
| `Super + Alt + Tab`               | Mag-cycle sa mga window sa paggrupo      |
| `Super + Alt + Shift + Tab`               | Mag-cycle pabalik sa mga window sa paggrupo      |
| `Super + Alt + Scroll Wheel` | Mag-cycle sa mga window sa paggrupo |
| `Super + Alt + 1/2/3/4/5`               | Tumalon sa partikular na window sa paggrupo      |
| `Super + Alt + Arrow`  | Ilipat ang window sa paggrupo sa direksyon ng arrow, kasama ang nasa monitor sa panig na iyon |
| `Super + Ctrl + Left/Right`  | Gumalaw sa pagitan ng mga window sa loob ng tiling group |
| `Super + Ctrl + Z` | Mag-zoom in sa screen (ulitin para sa mas maraming zoom) |
| `Super + Ctrl + Alt + Z` | Mag-zoom out nang buo mula sa screen |
| `Super + /` | Humakbang pasulong sa mga opsyon sa pag-scale ng monitor |
| `Super + Alt + /` | Humakbang pabalik sa mga opsyon sa pag-scale ng monitor |
| `Alt + Tab` | Mag-cycle pasulong sa mga window sa aktibong workspace |
| `Alt + Shift + Tab` | Mag-cycle pabalik sa mga window sa aktibong workspace |
| `Ctrl + Alt + Tab`| Mag-cycle ng focus pasulong sa mga monitor |
| `Ctrl + Alt + Shift + Tab`| Mag-cycle ng focus pabalik sa mga monitor |
| `Super + I` | Palitan ang wika ng input (kapag may higit sa isang layout o paraan ng input) |
| `Super + Shift + I` | Ibalik ang wika ng input |

Sa touchpad, ang mga swipe gamit ang tatlo at apat na daliri ay nagpapalit ng workspace, naglilipat ng mga window, at nagbubukas ng menu at ng Quake console; tingnan ang [keyboard, mouse, at trackpad](34-keyboard-mouse-trackpad.md) para sa mga gesture.

Ginagamit ng pag-resize ang dalawang key sa kanan ng 0, anuman ang nakalimbag sa mga ito sa iyong keyboard: `-` at `=` sa mga keyboard ng US, `+` at `´` sa Danish at Swedish, `+` at `\` sa Norwegian, `ß` at `´` sa German, `'` at `¡` sa Spanish, at `-` at `^` sa Japanese (JIS). Inililista ng `Super + K` ang mga ito kung paano inililimbag ng iyong keyboard. Sa JIS, ang `Super + ^` ay `Super + Equal`, habang ang `Super + Shift + -` (na nagta-type ng `=`) ay `Super + Shift + Minus`. Ginagamit ng pag-scale ng monitor at ng password manager ang `/`; sa mga layout na nagta-type lang ng `/` gamit ang Shift, tulad ng karamihan sa mga European, ginagamit nila sa halip ang key sa kaliwa ng kanang Shift (`-` sa Danish at German).

## Mga kontrol ng sistema

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Panel ng audio    |
| `Super + Ctrl + B`           | Panel ng Bluetooth    |
| `Super + Ctrl + N`           | Panel ng Wifi/network    |
| `Super + Ctrl + D`           | Panel ng display    |
| `Super + Ctrl + P`           | Panel ng power    |
| `Super + Ctrl + X`           | Panel ng mga agent    |
| `Super + Ctrl + Alt + D`           | Panel ng kalendaryo    |
| `Super + Ctrl + Alt + E`           | Panel ng orasan ng mundo    |
| `Super + Ctrl + 1-9`           | I-toggle ang panel ng bar ayon sa posisyon    |
| `Super + Ctrl + S` | Menu ng pagbabahagi (sa pamamagitan ng LocalSend) |
| `Super + Ctrl + C` | Mga kontrol sa capture (screenshot/-recording/picker) |
| `Super + Ctrl + O` | I-toggle ang menu |
| `Super + Ctrl + H` | Menu ng hardware |
| `Super + Ctrl + E` | Tagapili ng emoji |
| `Super + Ctrl + .` | I-transcode ang media |
| `Super + Shift + Ctrl + A` | Simulan ang iyong default na agent |
| `Power` key | Menu ng sistema |
| `Super + Shift + Copilot` key | Menu ng Omarchy |

## Mga pagsasaayos

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Pinakamataas na liwanag ng screen |
| `Shift + Brightness Down` | Pinakamababang liwanag ng screen |
| `Alt + Brightness Up/Down` | Tumpak na 1% na pagbabago sa liwanag |
| `Alt + Volume Up/Down` | Tumpak na 1% na pagbabago sa volume |
| `Keyboard Brightness Up/Down` | Mas maliwanag/mas madilim na backlight ng keyboard |
| `Keyboard Backlight` | Mag-cycle sa mga antas ng backlight ng keyboard |
| `Ctrl + Brightness Up/Down` | Mas maliwanag/mas madilim na backlight ng keyboard, sa mga keyboard na walang sariling key |
| `Mic Mute` | I-mute ang mikropono |
| `Shift + Mute` | Palitan ang audio output |
| `Touchpad Toggle` | I-on o i-off ang touchpad |
| `Display` key | Mag-cycle sa layout ng workspace |
| `Alt + Play` | Susunod na track |
| `Alt + Shift + Play` | Nakaraang track |

## Paglulunsad ng mga app

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Terminal ng Tmux |
| `Super + Ctrl + Return` | Herdr (tagapamahala ng agent) |
| `Super + Shift + Return` or `Super + Shift + B`  | Browser    |
| `Super + Shift + Alt + B`           | Browser (pribado/incognito)    |
| `Super + Shift + F`           | Tagapamahala ng file    |
| `Super + Shift + Alt + F`           | Tagapamahala ng file sa cwd ng terminal    |
| `Super + Shift + M`           | Musika (Spotify)    |
| `Super + Shift + Alt + M`           | Musika (cliamp)    |
| `Super + Shift + /`           | Tagapamahala ng password (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Calculator (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, kapag na-install na)    |
| `Super + Shift + T`           | Aktibidad (btop)    |
| `Super + Shift + N`           | Editor (Plain, o ang napili mong default)  |
| `Super + Shift + C`           | Kalendaryo ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | Email ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Bagong email ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Messenger (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Messenger (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Messenger (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Pagsusulat (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (bagong post) |
| `Super + Shift + Y`           | YouTube |

Baguhin/magdagdag ng mga binding sa `~/.config/hypr/bindings.lua`.

## Pangkalahatang clipboard

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Super + A`           | Piliin lahat sa mga app na sumusuporta sa `Ctrl + A`    |
| `Super + C`           | Kopyahin    |
| `Super + X`           | I-cut (hindi sa terminal)    |
| `Super + V`           | I-paste    |
| `Super + Ctrl + V`           | Tagapamahala ng clipboard    |

Karaniwan sa Linux, kailangan mo ng `Ctrl + Shift + C/V` para mag-copy'n'paste sa terminal at `Ctrl + C/V` para gawin ito sa lahat ng iba pang lugar. Gumagana ang mga pinag-isang clipboard hotkey ng Omarchy na ito sa lahat ng lugar.

## Capture

| Hotkey              | Gamit                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Screenshot                      |
| `Super + Ctrl + Alt + C`            | Screenshot (parehong kuha, para sa mga keyboard na walang Print Screen key) |
| `Super + Ctrl + C` | Menu ng capture |
| `Alt + Print Screen`            | Screenrecord                     |
| `Super + Shift + Ctrl + Alt + C` | Screenrecord na walang audio, nilalaktawan ang menu (pindutin ulit para huminto) |
| `Super + Print Screen` | Tagapili ng kulay |
| `Super + Ctrl + Print Screen` | Pagkuha ng teksto papunta sa clipboard |
| `Super + Alt + [` | Paliitin ang overlay ng webcam habang nagre-record |
| `Super + Alt + ]` | Palakihin ang overlay ng webcam habang nagre-record |
| `Alt + Shift + L` | Kopyahin ang kasalukuyang URL mula sa webapp o browser |
| `Alt + Shift + D` | I-download ang video sa kasalukuyang pahina papunta sa `~/Videos` |
| `Alt + Space` | Simulan/itigil ang dictation (nangangailangan ng _Setup > Defaults > Dictation_) |
| `Right Alt` | Hawakan para mag-dictate (nangangailangan ng _Setup > Defaults > Dictation_) |

Sa mga screenrecording, tatanungin ka muna ng hotkey kung aling audio ang gusto mo, pagkatapos ay magsisimula ang pag-record. Pindutin ito ulit para huminto. Tingnan ang [mga screenshot at pag-record](12-screenshots-recording.md) para sa mga detalye.

Maa-access din ang lahat ng opsyon sa capture sa ilalim ng _Trigger > Capture_ sa menu ng Omarchy (`Super + Space`).

## Mga Notification

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Super + ,` | Kumilos sa pinakabagong notification: buksan ito o pindutin ang nag-iisa nitong button, pumili mula sa mga pagpipilian nito, o i-dismiss ito kapag wala ito ng anuman  |
| `Super + Shift + ,` | I-dismiss ang lahat ng notification |
| `Super + Ctrl + ,` | Kontrolin ang mga notification gamit ang keyboard  |
| `Super + Alt + ,` | I-dismiss ang pinakabagong notification  |
| `Super + Shift + Alt + ,` | Buksan ang kasaysayan ng notification  |
| `Super + Ctrl + Alt + ,` | I-toggle ang pagtahimik ng mga notification  |

## Estilo

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Pumili ng bagong tema (din ang `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Pumili ng background ng tema (din ang `Super + Ctrl + Space`) |
| `Super + Backspace` | I-toggle ang transparency sa isang window |
| `Super + Ctrl + Backspace` | I-toggle ang square aspect ng iisang window |

Nasa `~/.config/omarchy/backgrounds/<theme name>` ang mga karagdagang larawan ng background. Maa-access din sa pamamagitan ng _Install > Style > Background_ sa menu ng Omarchy.

Maa-access din ang lahat ng opsyon sa estilo sa ilalim ng _Appearance_ sa menu ng Omarchy (`Super + Space`).

## Mga Toggle

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | I-toggle ang pag-lock kapag idle |
| `Super + Ctrl + Delete` | I-toggle ang display ng laptop on/off |
| `Super + Ctrl + Alt + Delete` | I-toggle ang pag-mirror ng display ng laptop |
| `Super + Shift + Space` | I-toggle ang top bar  |
| `Shift + Mute` | Lumipat sa susunod na audio output |
| `Shift + Play` | Lumipat sa susunod na pinagmulan ng media |
| `Super + Shift + Backspace` | I-toggle ang mga puwang ng window |
| `Super + Ctrl + Alt + F` | I-toggle ang full screen desktop (top bar + mga puwang ng window) |

## Mga Paalala

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Magtakda ng paalala  |
| `Super + Ctrl + Alt + R` | Tingnan ang lahat ng paalala  |
| `Super + Ctrl + Shift + R` | I-clear ang lahat ng paalala  |

## Mga Abiso

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Ipakita ang oras bilang notification  |
| `Super + Ctrl + Alt + B` | Ipakita ang baterya bilang notification  |
| `Super + Ctrl + Alt + W` | I-toggle ang panahon bilang notification  |

## Tmux

Ang prefix key ay `Ctrl + Space` (gumagana din ang `Ctrl + B`). Maaari mong baguhin ang mga binding na ito sa `~/.config/tmux/tmux.conf`.

### Mga Pane

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Prefix + v` | Hatiin ang pane sa tabi (patayo) |
| `Prefix + h` | Hatiin ang pane sa ibaba (pahalang) |
| `Prefix + x` | I-kill ang pane |
| `Prefix + z` | I-toggle ang zoom ng pane (fullscreen) |
| `Alt + Enter` | Hatiin ang pane sa ibaba (walang prefix) |
| `Alt + Shift + Enter` | Hatiin ang pane sa tabi (walang prefix) |
| `Alt + Escape` | I-kill ang pane (walang prefix) |
| `Ctrl + Alt + Arrows` | Gumalaw sa pagitan ng mga pane |
| `Ctrl + Alt + Shift + Arrows` | I-resize ang mga pane |

### Mga Window

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Prefix + c` | Bagong window |
| `Prefix + k` | I-kill ang window |
| `Prefix + r` | Palitan ang pangalan ng window |
| `Alt + 1-9` | Pumunta sa partikular na window |
| `Alt + Arrow Left/Right` | Gumalaw sa pagitan ng mga window |
| `Alt + Shift + Arrow Left/Right` | Ilipat ang window pakaliwa/pakanan |

### Mga Session

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Prefix + C` | Bagong session |
| `Prefix + K` | I-kill ang session |
| `Prefix + R` | Palitan ang pangalan ng session |
| `Prefix + N` | Susunod na session |
| `Prefix + P` | Nakaraang session |
| `Alt + Arrow Up/Down` | Gumalaw sa pagitan ng mga session |
| `Prefix + s` | Ilista ang mga session |
| `Prefix + d` | Mag-detach mula sa session |

### Copy mode (vi-style)

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Prefix + [` | Pumasok sa copy mode |
| `v` | Simulan ang pagpili (sa copy mode) |
| `y` | Kopyahin ang pinili (sa copy mode) |

### Pangkalahatan

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Prefix + q` | I-reload ang config |
| `Prefix + ?` | Ipakita ang mga keybinding ng Tmux |
| `Prefix + :` | Command prompt |

### Mga function ng layout ng Tmux

Dapat patakbuhin ang mga function na ito sa loob ng session ng Tmux.

| Command | Gamit |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Gumawa ng dev layout na may editor, AI, at terminal |
| `tdlm <ai> [<second_ai>]` | Gumawa ng dev layout bawat subdirectory |
| `tsl <count> <command>` | Gumawa ng multi-pane swarm layout |

## Ghostty Terminal

Ini-install ang Ghostty terminal gamit ang _Install > Terminal_ sa pamamagitan ng menu ng Omarchy.

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Bagong split sa ibaba |
| `Ctrl + Shift + O` | Bagong split sa tabi |
| `Ctrl + Alt + Arrows` | Gumalaw sa pagitan ng mga split |
| `Super + Ctrl + Shift + Arrows` | I-resize ang split ng 10 linya |
| `Super + Ctrl + Shift + Alt + Arrows` | I-resize ang split ng 100 linya |
| `Ctrl + Shift + T` | Bagong tab  |
| `Ctrl + Shift + Arrows` | Gumalaw sa pagitan ng mga tab |
| `Alt + Numbers` | Pumunta sa partikular na tab |
| `Shift + Pg Up/Down` | I-scroll ang kasaysayan |
| `Ctrl + Left mouse` | Buksan ang link sa browser |

## Tagapamahala ng File

| Hotkey              | Gamit                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Pumunta sa path                     |
| `Space`               | I-preview ang file (gumagalaw ang mga arrow) |
| `Alt + Up`       | Umakyat sa parent folder        |

## Neovim (w/ lazyvim)

### Pag-navigate

| Hotkey                   | Gamit                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Ipakita ang mga opsyon ng command            |
| `Space Space`              | Magbukas ng file sa pamamagitan ng fuzzy search      |
| `Space E`                  | I-toggle ang sidebar                  |
| `Space G G`                | Ipakita ang mga kontrol ng git               |
| `Space S G`                | Hanapin ang nilalaman ng file             |
| `Ctrl + W W`               | Tumalon sa pagitan ng sidebar at editor |
| `Ctrl + Left/right arrow`  | Baguhin ang laki ng sidebar          |
| `Shift + H`                      | Pumunta sa kaliwang tab ng file             |
| `Shift + L`                      | Pumunta sa kanang tab ng file            |
| `Space B D`                | Isara ang tab ng file                  |

### Habang nasa sidebar

| Hotkey                   | Gamit                        |
| ------------------------ | ------------------------------- |
| `A`                        | Magdagdag ng bagong file sa parent dir      |
| `Shift + A`                | Magdagdag ng bagong subdir sa parent dir    |
| `D`                        | Burahin ang naka-highlight na file/dir     |
| `M`                        | Ilipat ang naka-highlight na file/dir       |
| `R`                        | Palitan ang pangalan ng naka-highlight na file/dir     |
| `?`                        | Ipakita ang tulong para sa lahat ng command      |

[Tingnan ang lahat ng hotkey ng Neovim na ikinonpigura ng LazyVim](https://www.lazyvim.org/keymaps).

## Mga Mabilisang Emoji

Maaari mong gamitin ang `Super + Ctrl + E` para ipakita ang kumpletong emoji picker na maglalagay ng pinili sa clipboard o maaari mong gamitin ang mga opsyon sa mabilisang access na ito.

| Hotkey       | EM | Pahiwatig       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | ngiti      |
| `Shift + CapsLock M C` | 😂 | iyak        |
| `Shift + CapsLock M L` | 😍 | pagmamahal       |
| `Shift + CapsLock M V` | ✌️ | tagumpay    |
| `Shift + CapsLock M H` | ❤️ | puso      |
| `Shift + CapsLock M Y` | 👍 | oo        |
| `Shift + CapsLock M N` | 👎 | hindi         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | hiling       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | halik       |
| `Shift + CapsLock M E` | 🙄 | eyeroll    |
| `Shift + CapsLock M I` | 😉 | kindat       |
| `Shift + CapsLock M P` | 🙏 | dasal |
| `Shift + CapsLock M D` | 🤤 | laway      |
| `Shift + CapsLock M M` | 💰 | pera      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | toast      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | pagbati |
| `Shift + CapsLock M A` |💪 | braso |
| `Shift + CapsLock M B` |🤯 | blowing |

## Mga Mabilisang Completion

| Hotkey       | Completion       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Ang iyong pangalan (tulad ng ipinasok sa setup)  |
| `Shift + CapsLock Space E` | Ang iyong email (tulad ng ipinasok sa setup)  |

Maaari kang magdagdag ng sarili mo pa sa pamamagitan ng pag-edit sa `~/.XCompose`, pagkatapos ay pagpapatakbo ng `omarchy restart xcompose` sa terminal para makuha ang mga pagbabago.
