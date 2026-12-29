# Mga Hotkey

Ito ang reference para sa bawat hotkey na naka-set up sa Omarchy. Hindi mo kailangang kabisaduhin ito: ipinapakita ng `Super + K` ang lahat ng pangunahing hotkey sa screen (`Super + Alt + K` para sa mga Tmux at `Super + Ctrl + K` para sa mga Herdr). Kung nagsisimula ka pa lang, basahin muna ang [mga window at workspace](08-navigation.md).

Ang Super ay ang Windows key sa PC keyboard at Command sa Mac.

## Paano nakaayos ang mga hotkey

Bawat hotkey ay nasa isang plane, na itinatakda ng mga modifier nito, at iisang trabaho lang ang bawat plane. Iyon ang dahilan kung bakit hindi nagkakahalo-halo ang mga hotkey, at ibig sabihin nito ay kadalasan mong mahuhulaan kung saan nakalagay ang isang bagay.

| Plane | Ano ang nandoon | Mga Halimbawa |
| --- | --- | --- |
| `Super + key` | Ang system: mga window, workspace, layout, at pangunahing menu | `Super + Space` Omarchy menu, `Super + W` isara ang window, `Super + F` full screen |
| `Super + Shift + key` | Mga App | `Super + Shift + B` browser, `Super + Shift + E` email, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Mga panel at system menu | `Super + Ctrl + A` audio, `Super + Ctrl + N` network, `Super + Ctrl + C` capture menu |
| `Super + Ctrl + Alt + key` | Mga mabilisang aksyon at notice | `Super + Ctrl + Alt + T` ipakita ang oras, `Super + Ctrl + Alt + B` baterya, `Super + Ctrl + Alt + C` screenshot |

Ang pagdaragdag ng `Alt` sa isang hotkey ay nagbibigay sa iyo ng variant ng parehong bagay, hindi kailanman ng ibang bagay na walang kaugnayan:

- `Super + Shift + B` binubuksan ang browser; `Super + Shift + Alt + B` binubuksan ang private window
- `Super + Shift + E` binubuksan ang email; `Super + Shift + Alt + E` nagsisimula ng bago
- `Super + F` nagfu-full screen; `Super + Alt + F` nagfu-full width
- `Super + Ctrl + C` binubuksan ang capture menu; `Super + Ctrl + Alt + C` nilalaktawan ang menu at kumukuha ng screenshot

Kapag nagdaragdag ng hotkey:

1. Piliin ang plane batay sa ginagawa nito, pagkatapos ay piliin ang key.
2. Huwag ilipat ang isang umiiral na hotkey para lang magkaroon ng puwang. Maghanap ng bakanteng key sa tamang plane.
3. Gamitin lang ang `Alt` para sa variant ng hotkey na wala nito.

May ilang hotkey na lumalabag sa mga patakarang ito dahil maginhawa sila. Ang `Shift` na may kasamang arrow o `Tab` ay naglilipat o bumabaligtad sa halip na magbukas ng app, at ang `Print`, ang mga media key, `Alt + Tab`, at `Ctrl + Alt + Del` ay gumagana kung paano sila gumagana sa lahat ng iba pang lugar. Mga exception sila, hindi mga pattern na dapat gayahin.

Kung hindi angkop sa iyo ang isang default (halimbawa, gusto mo ng `Super + Shift + S` para sa mga screenshot tulad sa Windows), i-rebind ito sa ilalim ng _Setup > Keyboard > Keybindings_ sa Omarchy menu.

## Pag-navigate

Tingnan ang [mga window at workspace](08-navigation.md) para sa gabay sa mga ito.

### Mga Menu at tulong

| Hotkey | Gamit |
| --- | --- |
| `Super + Space` | Omarchy menu (mga app at lahat ng iba pa) |
| `Super + Alt + Space` | Grid ng mga app |
| `Super + D` | Magsimula o huminto sa pakikipag-usap kay Omi (sabihin ang "stop" para tapusin) |
| `Super + Escape` | System menu (suspend, restart, atbp.) |
| `Super + Ctrl + L` | I-lock ang computer |
| `Super + K` | Ipakita ang lahat ng hotkey |
| `Super + Alt + K` | Ipakita ang mga tmux hotkey |
| `Super + Ctrl + K` | Ipakita ang mga herdr hotkey |
| `Super + I` | Lumipat ng input language (kapag may higit sa isang layout o input method) |
| `Super + Shift + I` | Bumalik sa nakaraang input language |

### Mga Window at focus

| Hotkey | Gamit |
| --- | --- |
| `Super + W` or `Super + Q` | Isara ang window |
| `Ctrl + Alt + Del` | Isara ang lahat ng window |
| `Super + M` | I-minimize ang window sa dock |
| `Super + T` | I-toggle ang window sa pagitan ng tiling/floating |
| `Super + J` | I-toggle ang posisyon ng window (horizontal/vertical) |
| `Super + O` | I-toggle ang pag-pop ng window sa sticky'n'floating |
| `Super + F` | Mag-full screen |
| `Super + Alt + F` | Mag-full width |
| `Super + Ctrl + F` | Mag-full screen sa loob ng window |
| `Super + Arrow` | Ilipat ang focus sa window sa direksyon ng arrow, tatawid sa monitor sa panig na iyon sa gilid ng screen |
| `Super + Shift + Arrow` | Pagpalitin ang window sa isa pa sa direksyon ng arrow, kasama ang nasa monitor sa panig na iyon |
| `Super + Left Mouse` | I-drag ang window |
| `Super + Right Mouse` | I-resize ang window |
| `Alt + Tab` | Mag-cycle pasulong sa mga window sa aktibong workspace |
| `Alt + Shift + Tab` | Mag-cycle paatras sa mga window sa aktibong workspace |

### Mga Layout

| Hotkey | Gamit |
| --- | --- |
| `Super + L` | Mag-cycle sa dwindle, floating, at scrolling na mga layout |
| `Super + Alt + L` | Mag-cycle sa mga layout nang pabaligtad |

### Mga Workspace

| Hotkey | Gamit |
| --- | --- |
| `Super + 1…9/0` | Tumalon sa partikular na workspace (ang 0 ay 10) sa monitor na may focus |
| `Super + Tab` | Tumalon sa susunod na workspace sa monitor na may focus |
| `Super + Shift + Tab` | Tumalon sa nakaraang workspace sa monitor na may focus |
| `Super + Ctrl + Tab` | Tumalon sa dating workspace sa monitor na may focus |
| `Super + Shift + 1…9/0` | Ilipat ang window sa workspace sa monitor na may focus |
| `Super + Shift + Alt + 1…9/0` | Ilipat ang window sa workspace sa monitor na may focus nang hindi sumusunod |
| `Super + Scroll Wheel` | Mag-scroll sa mga workspace sa monitor na may focus |
| `Super + S` | I-toggle ang full scratchpad |
| `Super + Alt + S` | Ilipat ang window sa full scratchpad |
| `Super + U` | Ipakita o itago ang agent workspace, kung saan nagtatrabaho ang mga agent nang hindi nakahaharang sa iyo |
| `Super + the key above Tab` (grave sa mga US layout) | I-toggle ang Quake console |
| `Super + Shift + the key above Tab` (grave sa mga US layout) | Ilipat ang window sa Quake console |

Sa touchpad, ang mga swipe gamit ang tatlo at apat na daliri ay nagpapalit ng workspace, naglilipat ng mga window, at nagbubukas ng menu at ng Quake console; tingnan ang [keyboard, mouse, at trackpad](35-keyboard-mouse-trackpad.md) para sa mga gesture.

### Mga Monitor at zoom

| Hotkey | Gamit |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Ilipat ang window sa monitor sa direksyong iyon |
| `Super + Shift + Alt + Arrows` | Ilipat ang workspace sa monitor sa direksyong iyon |
| `Ctrl + Alt + Tab`| Mag-cycle ng focus pasulong sa mga monitor |
| `Ctrl + Alt + Shift + Tab`| Mag-cycle ng focus paatras sa mga monitor |
| `Super + /` | Humakbang pasulong sa mga opsyon sa monitor scaling |
| `Super + Alt + /` | Humakbang paatras sa mga opsyon sa monitor scaling |
| `Super + Ctrl + Z` | Mag-zoom in sa screen (ulitin para sa mas maraming zoom) |
| `Super + Ctrl + Alt + Z` | Mag-zoom out nang buo mula sa screen |

### Pag-resize ng mga window

| Hotkey | Gamit |
| --- | --- |
| `Super + Minus` | Palawakin ang window pakaliwa |
| `Super + Equal` | Paliitin ang window pakaliwa |
| `Super + Shift + Minus` | Paliitin ang window pataas |
| `Super + Shift + Equal` | Palawakin ang window pababa |
| `Super + Alt + Minus/Equal` | Parehong pag-resize sa mas maliliit na hakbang |
| `Super + Ctrl + Minus/Equal` | Parehong pag-resize sa mas malalaking hakbang |
| `Super + Alt + Home` | I-save ang lapad ng window |
| `Super + Home` | Ibalik ang na-save na lapad ng window |

Ginagamit ng pag-resize ang dalawang key sa kanan ng 0, anuman ang nakalimbag sa mga ito sa iyong keyboard: `-` at `=` sa mga US keyboard, `+` at `´` sa Danish at Swedish, `+` at `\` sa Norwegian, `ß` at `´` sa German, `'` at `¡` sa Spanish, at `-` at `^` sa Japanese (JIS). Inililista sila ng `Super + K` kung paano sila nakalimbag sa iyong keyboard. Sa JIS, ang `Super + ^` ay `Super + Equal`, habang ang `Super + Shift + -` (na nagta-type ng `=`) ay `Super + Shift + Minus`. Ginagamit ng monitor scaling at ng password manager ang `/`; sa mga layout na nagta-type lang ng `/` gamit ang Shift, tulad ng karamihan sa mga European, ginagamit nila ang key sa kaliwa ng kanang Shift sa halip (`-` sa Danish at German).

### Mga grupo ng window

| Hotkey | Gamit |
| --- | --- |
| `Super + G` | I-toggle ang paggrupo ng window |
| `Super + Alt + G` | Ilipat ang window palabas ng grupo |
| `Super + Alt + Tab` | Mag-cycle sa pagitan ng mga window sa grupo |
| `Super + Alt + Shift + Tab` | Mag-cycle paatras sa pagitan ng mga window sa grupo |
| `Super + Alt + Scroll Wheel` | Mag-cycle sa pagitan ng mga window sa grupo |
| `Super + Alt + 1/2/3/4/5` | Tumalon sa partikular na window sa grupo |
| `Super + Alt + Arrow` | Ilipat ang window papasok sa grupo sa direksyon ng arrow, kasama ang nasa monitor sa panig na iyon |
| `Super + Ctrl + Left/Right` | Lumipat sa pagitan ng mga window sa loob ng isang tiling group |

## Mga kontrol ng system

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Panel ng audio    |
| `Super + Ctrl + B`           | Panel ng Bluetooth    |
| `Super + Ctrl + N`           | Panel ng Wifi/network    |
| `Super + Ctrl + D`           | Panel ng display    |
| `Super + Ctrl + P`           | Panel ng power    |
| `Super + Ctrl + X`           | Panel ng mga agent    |
| `Super + Ctrl + Alt + D`           | Panel ng calendar    |
| `Super + Ctrl + Alt + E`           | Panel ng world clock    |
| `Super + Ctrl + 1-9`           | I-toggle ang bar panel ayon sa posisyon    |
| `Super + Ctrl + S` | Share menu (sa pamamagitan ng LocalSend) |
| `Super + Ctrl + C` | Capture menu (screenshot, recording, color picker) |
| `Super + Ctrl + O` | I-toggle ang menu |
| `Super + Ctrl + H` | Hardware menu |
| `Super + Ctrl + E` | Emoji picker |
| `Super + Ctrl + .` | I-transcode ang media |
| `Super + Shift + Ctrl + A` | Simulan ang iyong default na agent |
| `Power` key | System menu |
| `Super + Shift + Copilot` key | Omarchy menu |

## Mga Pagsasaayos

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Pinakamataas na liwanag ng screen |
| `Shift + Brightness Down` | Pinakamababang liwanag ng screen |
| `Alt + Brightness Up/Down` | Mga tumpak na 1% na pagbabago sa liwanag |
| `Alt + Volume Up/Down` | Mga tumpak na 1% na pagbabago sa volume |
| `Keyboard Brightness Up/Down` | Mas maliwanag/mas madilim na keyboard backlight |
| `Keyboard Backlight` | Mag-cycle sa mga antas ng keyboard backlight |
| `Ctrl + Brightness Up/Down` | Mas maliwanag/mas madilim na keyboard backlight, sa mga keyboard na walang sariling key para dito |
| `Mic Mute` | I-mute ang microphone |
| `Shift + Mute` | Lumipat ng audio output |
| `Touchpad Toggle` | I-on o i-off ang touchpad |
| `Display` key | Mag-cycle sa workspace layout |
| `Alt + Play` | Susunod na track |
| `Alt + Shift + Play` | Nakaraang track |

## Pagbubukas ng mga app

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Tmux terminal |
| `Super + Ctrl + Return` | Herdr (agent manager) |
| `Super + Shift + Return` or `Super + Shift + B`  | Browser    |
| `Super + Shift + Alt + B`           | Browser (private/incognito)    |
| `Super + Shift + F`           | File manager    |
| `Super + Shift + Alt + F`           | File manager sa cwd ng terminal    |
| `Super + Shift + M`           | Music (Spotify)    |
| `Super + Shift + Alt + M`           | Music (cliamp)    |
| `Super + Shift + /`           | Password manager (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Calculator (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, kapag na-install na)    |
| `Super + Shift + T`           | Activity (btop)    |
| `Super + Shift + N`           | Editor (Plain, o ang napili mong default)  |
| `Super + Shift + C`           | Calendar ([HEY](https://hey.com/))  |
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
| `Super + Shift + W`           | Writing (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (bagong post) |
| `Super + Shift + Y`           | YouTube |

Baguhin o magdagdag ng mga hotkey sa ilalim ng _Setup > Keyboard > Keybindings_.

Sa China edition, ang mga hotkey para sa mga serbisyong hindi gumagana sa mainland China ay napupunta sa mga lokal na katumbas nila: binubuksan ng `Super + Shift + A` ang DeepSeek, ng `Super + Shift + Alt + A` ang Qwen, ng `Super + Shift + Y` ang Bilibili, ng `Super + Shift + S` ang Amap, at ng `Super + Shift + X` ang Weibo. Ang mga hotkey ng Spotify, Signal, HEY, WhatsApp, Google Messages, at Google Photos ay iniwang hindi naka-bind doon.

## Universal clipboard

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Super + A`           | Piliin ang lahat sa mga app na sumusuporta sa `Ctrl + A`    |
| `Super + C`           | Kopyahin    |
| `Super + X`           | I-cut (hindi sa terminal)    |
| `Super + V`           | I-paste    |
| `Super + Ctrl + V`           | Clipboard manager    |

Gumagana ang mga ito kahit saan, kasama ang terminal. Tingnan ang [clipboard](11-unified-clipboard-history.md).

## Capture

| Hotkey              | Gamit                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Screenshot                      |
| `Super + Ctrl + Alt + C`            | Screenshot (parehong shot, para sa mga keyboard na walang Print Screen key) |
| `Super + Ctrl + C` | Capture menu |
| `Alt + Print Screen`            | Screenrecord                     |
| `Super + Shift + Ctrl + Alt + C` | Screenrecord na walang audio, nilalaktawan ang menu (pindutin ulit para huminto) |
| `Super + Print Screen` | Color picker |
| `Super + Ctrl + Print Screen` | Pag-extract ng text papunta sa clipboard |
| `Super + Alt + [` | Paliitin ang webcam overlay habang nagre-record |
| `Super + Alt + ]` | Palakihin ang webcam overlay habang nagre-record |
| `Alt + Shift + L` | Kopyahin ang kasalukuyang URL mula sa webapp o browser |
| `Alt + Shift + D` | I-download ang video sa kasalukuyang page papunta sa `~/Videos` |
| `Alt + Space` | Simulan/ihinto ang dictation (nangangailangan ng _Setup > Defaults > Dictation_) |
| `Right Alt` | Hawakan para mag-dictate (nangangailangan ng _Setup > Defaults > Dictation_) |

Sa mga screenrecording, tatanungin ka muna ng hotkey kung aling audio ang gusto mo, pagkatapos ay magsisimula ang recording. Pindutin ito ulit para huminto. Tingnan ang [mga screenshot at recording](14-screenshots-recording.md) para sa mga detalye.

Maa-access din ang lahat ng opsyon sa capture sa ilalim ng _Trigger > Capture_ sa Omarchy menu (`Super + Space`).

## Mga Notification

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Super + ,` | Kumilos sa pinakabagong notification: buksan ito o pindutin ang iisa nitong button, pumili mula sa mga pagpipilian nito, o i-dismiss ito kapag wala itong anuman  |
| `Super + Shift + ,` | I-dismiss ang lahat ng notification |
| `Super + Ctrl + ,` | Kontrolin ang mga notification gamit ang keyboard  |
| `Super + Alt + ,` | I-dismiss ang pinakabagong notification  |
| `Super + Shift + Alt + ,` | Buksan ang history ng notification  |
| `Super + Ctrl + Alt + ,` | I-toggle ang pagtahimik ng mga notification  |

## Estilo

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Pumili ng bagong theme (ang `Super + Ctrl + Shift + Space` din) |
| `Super + Ctrl + W` | Pumili ng background ng theme (ang `Super + Ctrl + Space` din) |
| `Super + Backspace` | I-toggle ang transparency sa isang window |
| `Super + Ctrl + Backspace` | I-toggle ang square aspect ng iisang window |

Magdagdag ng sarili mong mga background image gamit ang _Appearance > Background > Install_ sa Omarchy menu.

Maa-access din ang lahat ng opsyon sa estilo sa ilalim ng _Appearance_ sa Omarchy menu (`Super + Space`).

## Mga Toggle

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | I-toggle ang pag-lock kapag idle |
| `Super + Ctrl + Delete` | I-toggle ang laptop display on/off |
| `Super + Ctrl + Alt + Delete` | I-toggle ang pag-mirror ng laptop display |
| `Super + Shift + Space` | I-toggle ang top bar  |
| `Shift + Play` | Lumipat sa susunod na media source |
| `Super + Shift + Backspace` | I-toggle ang mga gap ng window |
| `Super + Ctrl + Alt + F` | I-toggle ang full screen desktop (top bar + mga gap ng window) |

## Mga Paalala

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Magtakda ng paalala  |
| `Super + Ctrl + Alt + R` | Tingnan ang lahat ng paalala  |
| `Super + Ctrl + Shift + R` | I-clear ang lahat ng paalala  |

## Mga Notice

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Ipakita ang oras bilang notification  |
| `Super + Ctrl + Alt + B` | Ipakita ang baterya bilang notification  |
| `Super + Ctrl + Alt + W` | I-toggle ang weather bilang notification  |

## Tmux

Karamihan sa mga Tmux hotkey ay nagsisimula sa prefix key: pindutin ito, bitawan, pagkatapos ay pindutin ang susunod na key. Ang prefix ay `Ctrl + Space` (gumagana din ang `Ctrl + B`). Maaari mong baguhin ang mga hotkey na ito sa `~/.config/tmux/tmux.conf`. Tingnan ang [terminal](25-terminal.md#tmux) para sa kung ano ang Tmux.

### Mga Pane

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Prefix + v` | Hatiin ang pane sa tabi (vertical) |
| `Prefix + h` | Hatiin ang pane sa ibaba (horizontal) |
| `Prefix + x` | I-kill ang pane |
| `Prefix + z` | I-toggle ang pane zoom (fullscreen) |
| `Alt + Return` | Hatiin ang pane sa ibaba (walang prefix) |
| `Alt + Shift + Return` | Hatiin ang pane sa tabi (walang prefix) |
| `Alt + Escape` | I-kill ang pane (walang prefix) |
| `Ctrl + Alt + Arrows` | Lumipat sa pagitan ng mga pane |
| `Ctrl + Alt + Shift + Arrows` | I-resize ang mga pane |

### Mga Window

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Prefix + c` | Bagong window |
| `Prefix + k` | I-kill ang window |
| `Prefix + r` | Palitan ang pangalan ng window |
| `Alt + 1-9` | Pumunta sa partikular na window |
| `Alt + Arrow Left/Right` | Lumipat sa pagitan ng mga window |
| `Alt + Shift + Arrow Left/Right` | Ilipat ang window pakaliwa/pakanan |

### Mga Session

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Prefix + C` | Bagong session |
| `Prefix + K` | I-kill ang session |
| `Prefix + R` | Palitan ang pangalan ng session |
| `Prefix + N` | Susunod na session |
| `Prefix + P` | Nakaraang session |
| `Alt + Arrow Up/Down` | Lumipat sa pagitan ng mga session |
| `Prefix + s` | Ilista ang mga session |
| `Prefix + d` | Mag-detach mula sa session |

### Copy mode (vi-style)

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Prefix + [` | Pumasok sa copy mode |
| `v` | Simulan ang pagpili (sa copy mode) |
| `y` | Kopyahin ang napili (sa copy mode) |

### Pangkalahatan

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Prefix + q` | I-reload ang config |
| `Prefix + ?` | Ipakita ang mga Tmux hotkey |
| `Prefix + :` | Command prompt |

### Mga function ng Tmux layout

Dapat patakbuhin ang mga function na ito sa loob ng isang Tmux session. Tingnan ang [Mga function ng Tmux layout](25-terminal.md#tmux-layout-functions) para makita kung ano ang hitsura ng bawat isa.

| Command | Gamit |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Gumawa ng dev layout na may editor, AI, at terminal |
| `tdlm <ai> [<second_ai>]` | Gumawa ng dev layout bawat subdirectory |
| `tds` | Gumawa ng dev square na may editor, diff watcher, terminal, at opencode |
| `tsl <count> <command>` | Gumawa ng multi-pane swarm layout |

## Ghostty Terminal

Ang Ghostty ay isa sa mga [terminal](25-terminal.md) na maaari mong i-install gamit ang _Install > Terminal_ sa Omarchy menu.

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Bagong split sa ibaba |
| `Ctrl + Shift + O` | Bagong split sa tabi |
| `Ctrl + Alt + Arrows` | Lumipat sa pagitan ng mga split |
| `Super + Ctrl + Shift + Arrows` | I-resize ang split ng 10 linya |
| `Super + Ctrl + Shift + Alt + Arrows` | I-resize ang split ng 100 linya |
| `Ctrl + Shift + T` | Bagong tab  |
| `Ctrl + Shift + Arrows` | Lumipat sa pagitan ng mga tab |
| `Alt + Numbers` | Pumunta sa partikular na tab |
| `Shift + Pg Up/Down` | I-scroll ang history |
| `Ctrl + Left mouse` | Buksan ang link sa browser |

## File Manager

| Hotkey              | Gamit                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Pumunta sa path                     |
| `Space`               | I-preview ang file (mag-navigate gamit ang mga arrow) |
| `Alt + Up`       | Umakyat sa parent folder        |

## Neovim (w/ lazyvim)

### Pag-navigate

| Hotkey                   | Gamit                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Ipakita ang mga opsyon ng command            |
| `Space Space`              | Buksan ang file sa pamamagitan ng fuzzy search      |
| `Space E`                  | I-toggle ang sidebar                  |
| `Space G G`                | Ipakita ang mga git control               |
| `Space S G`                | Hanapin ang nilalaman ng file             |
| `Ctrl + W W`               | Tumalon sa pagitan ng sidebar at editor |
| `Ctrl + Left/right arrow`  | Baguhin ang laki ng sidebar          |
| `Shift + H`                      | Pumunta sa kaliwang file tab             |
| `Shift + L`                      | Pumunta sa kanang file tab            |
| `Space B D`                | Isara ang file tab                  |

### Habang nasa sidebar

| Hotkey                   | Gamit                        |
| ------------------------ | ------------------------------- |
| `A`                        | Magdagdag ng bagong file sa parent dir      |
| `Shift + A`                | Magdagdag ng bagong subdir sa parent dir    |
| `D`                        | Burahin ang naka-highlight na file/dir     |
| `M`                        | Ilipat ang naka-highlight na file/dir       |
| `R`                        | Palitan ang pangalan ng naka-highlight na file/dir     |
| `?`                        | Ipakita ang tulong para sa lahat ng command      |

[Tingnan ang lahat ng Neovim hotkey na naka-configure ng LazyVim](https://www.lazyvim.org/keymaps).

## Mga Mabilisang Emoji

Maaari mong gamitin ang `Super + Ctrl + E` para ipakita ang kumpletong emoji picker na direktang nagta-type ng napili mo sa app na ginagamit mo, o maaari mong gamitin ang mga quick access na opsyong ito. Pindutin ang `Shift + CapsLock`, bitawan, pagkatapos ay i-type ang dalawang key na kasunod.

| Hotkey       | EM | Palatandaan       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | ngiti      |
| `Shift + CapsLock M C` | 😂 | iyak        |
| `Shift + CapsLock M L` | 😍 | pag-ibig       |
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
| `Shift + CapsLock Space N` | Ang iyong pangalan (tulad ng inilagay sa setup)  |
| `Shift + CapsLock Space E` | Ang iyong email (tulad ng inilagay sa setup)  |

Maaari kang magdagdag ng sarili mo pang iba sa pamamagitan ng pag-edit sa `~/.XCompose`, pagkatapos ay patakbuhin ang `omarchy restart xcompose` sa terminal para ma-pick up ang mga pagbabago.
