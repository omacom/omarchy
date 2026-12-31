# Mga Hotkey

Ito ang reference para sa bawat hotkey na ise-set up ng Omarchy. Hindi mo kailangang kabisaduhin ito: Ipinapakita ng `Super + K` ang lahat ng pangunahing hotkey sa screen (`Super + Alt + K` para sa mga Tmux at `Super + Ctrl + K` para sa mga Herdr). Kung nagsisimula ka pa lang, basahin muna ang [mga window at workspace](08-navigation.md).

Ang Super ay ang Windows key sa PC keyboard at Command sa Mac keyboard.

## Paano nakaayos ang mga hotkey

Nasa isang plane ang bawat hotkey, na itinatakda ng mga modifier nito, at may iisang trabaho ang bawat plane. Iyan ang pumipigil sa mga hotkey na maghalo-halo, at ibig sabihin nito ay kadalasan mong mahuhulaan kung saan nakalagay ang isang bagay.

| Plane | Ano ang nandoon | Mga Halimbawa |
| --- | --- | --- |
| `Super + key` | Ang system: mga window, workspace, layout, at pangunahing menu | `Super + Space` Omarchy menu, `Super + W` isara ang window, `Super + F` full screen |
| `Super + Shift + key` | Mga App | `Super + Shift + B` browser, `Super + Shift + E` email, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Mga panel at system menu | `Super + Ctrl + A` audio, `Super + Ctrl + N` network, `Super + Ctrl + C` capture menu |
| `Super + Ctrl + Alt + key` | Mga quick action at notice | `Super + Ctrl + Alt + T` ipakita ang oras, `Super + Ctrl + Alt + B` baterya, `Super + Ctrl + Alt + C` screenshot |

Ang pagdaragdag ng `Alt` sa isang hotkey ay magbibigay sa iyo ng variant ng parehong bagay, hindi kailanman ng ibang bagay na walang kaugnayan:

- Binubuksan ng `Super + Shift + B` ang browser; binubuksan ng `Super + Shift + Alt + B` ang private window
- Binubuksan ng `Super + Shift + E` ang email; nagsisimula ng bago ang `Super + Shift + Alt + E`
- Magiging full screen ang `Super + F`; magiging full width ang `Super + Alt + F`
- Binubuksan ng `Super + Ctrl + C` ang capture menu; nilalaktawan ng `Super + Ctrl + Alt + C` ang menu at kumukuha ng screenshot

Kapag nagdaragdag ng hotkey:

1. Piliin ang plane mula sa ginagawa nito, pagkatapos ay piliin ang key.
2. Huwag ilipat ang umiiral na hotkey para magkaroon ng puwang. Maghanap ng bakanteng key sa tamang plane.
3. Gamitin lang ang `Alt` para sa variant ng hotkey na wala nito.

May ilang hotkey na lumalabag sa mga patakarang ito dahil maginhawa ang mga ito. Ang `Shift` na may arrow o `Tab` ay naglilipat o bumabaligtad sa halip na magbukas ng app, at ang `Print`, ang mga media key, `Alt + Tab`, at `Ctrl + Alt + Del` ay gumagana kung paano sila gumagana sa lahat ng iba pang lugar. Mga exception ang mga ito, hindi mga pattern na gagayahin.

Kung hindi angkop sa iyo ang isang default (sabihin nating gusto mo ang `Super + Shift + S` para sa mga screenshot gaya sa Windows), i-rebind ito sa ilalim ng _Setup > Keyboard > Keybindings_ sa Omarchy menu.

## Pag-navigate

Tingnan ang [mga window at workspace](08-navigation.md) para sa gabay tungkol dito.

### Mga menu at tulong

| Hotkey | Function |
| --- | --- |
| `Super + Space` | Omarchy menu (mga app at lahat ng iba pa) |
| `Super + Alt + Space` | Grid ng mga app |
| `Super + D` | Magsimula o tumigil sa pakikipag-usap kay Omi (sabihin ang "stop" para tapusin) |
| `Super + Escape` | System menu (suspend, restart, atbp.) |
| `Super + Ctrl + L` | I-lock ang computer |
| `Super + K` | Ipakita ang lahat ng hotkey |
| `Super + Alt + K` | Ipakita ang mga tmux hotkey |
| `Super + Ctrl + K` | Ipakita ang mga herdr hotkey |
| `Super + I` | Lumipat ng input language (kung may mahigit sa isang layout o input method) |
| `Super + Shift + I` | Bumalik sa dating input language |

### Mga window at focus

| Hotkey | Function |
| --- | --- |
| `Super + W` o `Super + Q` | Isara ang window |
| `Ctrl + Alt + Del` | Isara ang lahat ng window |
| `Super + M` | I-minimize ang window sa dock |
| `Super + T` | I-toggle ang window sa pagitan ng tiling/floating |
| `Super + J` | I-toggle ang posisyon ng window (horizontal/vertical) |
| `Super + O` | I-toggle ang pag-pop ng window papunta sa sticky'n'floating |
| `Super + F` | Mag-full screen |
| `Super + Alt + F` | Mag-full width |
| `Super + Ctrl + F` | Mag-full screen sa loob ng window |
| `Super + Arrow` | Ilipat ang focus sa window sa direksyon ng arrow, tumatawid sa monitor sa gilid na iyon sa dulo ng screen |
| `Super + Shift + Arrow` | Ipagpalit ang window sa isa pa sa direksyon ng arrow, kasama ang nasa monitor sa gilid na iyon |
| `Super + Left Mouse` | I-drag ang window |
| `Super + Right Mouse` | I-resize ang window |
| `Alt + Tab` | Umikot pasulong sa mga window sa aktibong workspace |
| `Alt + Shift + Tab` | Umikot paatras sa mga window sa aktibong workspace |

### Mga Layout

| Hotkey | Function |
| --- | --- |
| `Super + L` | Umikot sa mga layout na dwindle, floating, at scrolling |
| `Super + Alt + L` | Umikot sa mga layout sa kabaligtarang direksyon |

### Mga Workspace

| Hotkey | Function |
| --- | --- |
| `Super + 1…9/0` | Tumalon sa partikular na workspace (ang 0 ay 10) sa nakatutok na monitor |
| `Super + Tab` | Tumalon sa susunod na workspace sa nakatutok na monitor |
| `Super + Shift + Tab` | Tumalon sa nakaraang workspace sa nakatutok na monitor |
| `Super + Ctrl + Tab` | Tumalon sa dating workspace sa nakatutok na monitor |
| `Super + Shift + 1…9/0` | Ilipat ang window sa workspace sa nakatutok na monitor |
| `Super + Shift + Alt + 1…9/0` | Ilipat ang window sa workspace sa nakatutok na monitor nang hindi sumusunod dito |
| `Super + Scroll Wheel` | Mag-scroll sa mga workspace sa nakatutok na monitor |
| `Super + S` | I-toggle ang full scratchpad |
| `Super + Alt + S` | Ilipat ang window sa full scratchpad |
| `Super + U` | Ipakita o itago ang agent workspace, kung saan nagtatrabaho ang mga agent nang hindi nakakaabala sa iyo |
| `Super + the key above Tab` (grave sa mga US layout) | I-toggle ang Quake console |
| `Super + Shift + the key above Tab` (grave sa mga US layout) | Ilipat ang window sa Quake console |

Sa touchpad, ang mga swipe na may tatlo at apat na daliri ay nagpapalit ng mga workspace, naglilipat ng mga window, at nagbubukas ng menu at ng Quake console; tingnan ang [keyboard, mouse, at trackpad](35-keyboard-mouse-trackpad.md) para sa mga gesture.

### Mga monitor at zoom

| Hotkey | Function |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Ilipat ang window sa monitor sa direksyong iyon |
| `Super + Shift + Alt + Arrows` | Ilipat ang workspace sa monitor sa direksyong iyon |
| `Ctrl + Alt + Tab`| Umikot ng focus pasulong sa mga monitor |
| `Ctrl + Alt + Shift + Tab`| Umikot ng focus paatras sa mga monitor |
| `Super + /` | Humakbang pasulong sa mga opsyon sa pag-scale ng monitor |
| `Super + Alt + /` | Humakbang paatras sa mga opsyon sa pag-scale ng monitor |
| `Super + Ctrl + Z` | Mag-zoom in sa screen (ulitin para sa mas malaking zoom) |
| `Super + Ctrl + Alt + Z` | Mag-zoom out nang buo mula sa screen |

### Pag-resize ng mga window

| Hotkey | Function |
| --- | --- |
| `Super + Minus` | Palakihin ang window pakaliwa |
| `Super + Equal` | Paliitin ang window pakaliwa |
| `Super + Shift + Minus` | Paliitin ang window pataas |
| `Super + Shift + Equal` | Palakihin ang window pababa |
| `Super + Alt + Minus/Equal` | Parehong pag-resize sa mas maliliit na hakbang |
| `Super + Ctrl + Minus/Equal` | Parehong pag-resize sa mas malalaking hakbang |
| `Super + Alt + Home` | I-save ang lapad ng window |
| `Super + Home` | Ibalik ang na-save na lapad ng window |

Ginagamit ng pag-resize ang dalawang key sa kanan ng 0, anuman ang nakalimbag sa mga ito sa iyong keyboard: `-` at `=` sa mga US keyboard, `+` at `´` sa Danish at Swedish, `+` at `\` sa Norwegian, `ß` at `´` sa German, `'` at `¡` sa Spanish, at `-` at `^` sa Japanese (JIS). Inililista ng `Super + K` ang mga ito kung paano inilimbag ng iyong keyboard. Sa JIS, ang `Super + ^` ay `Super + Equal`, habang ang `Super + Shift + -` (na nagta-type ng `=`) ay `Super + Shift + Minus`. Ginagamit ng pag-scale ng monitor at ng password manager ang `/`; sa mga layout na nagta-type lang ng `/` gamit ang Shift, gaya ng karamihan sa mga European, ginagamit nila ang key sa kaliwa ng kanang Shift sa halip (`-` sa Danish at German).

### Mga grupo ng window

| Hotkey | Function |
| --- | --- |
| `Super + G` | I-toggle ang pag-group ng window |
| `Super + Alt + G` | Ilabas ang window sa grouping |
| `Super + Alt + Tab` | Umikot sa mga window sa grouping |
| `Super + Alt + Shift + Tab` | Umikot paatras sa mga window sa grouping |
| `Super + Alt + Scroll Wheel` | Umikot sa mga window sa grouping |
| `Super + Alt + 1/2/3/4/5` | Tumalon sa partikular na window sa grouping |
| `Super + Alt + Arrow` | Ilipat ang window papunta sa grouping sa direksyon ng arrow, kasama ang nasa monitor sa gilid na iyon |
| `Super + Ctrl + Left/Right` | Lumipat sa pagitan ng mga window sa loob ng tiling group |

## Mga system control

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Audio panel    |
| `Super + Ctrl + B`           | Bluetooth panel    |
| `Super + Ctrl + N`           | Wi-Fi/network panel    |
| `Super + Ctrl + D`           | Display panel    |
| `Super + Ctrl + P`           | Power panel    |
| `Super + Ctrl + X`           | Agents panel    |
| `Super + Ctrl + Alt + D`           | Calendar panel    |
| `Super + Ctrl + Alt + E`           | World clock panel    |
| `Super + Ctrl + 1-9`           | I-toggle ang bar panel ayon sa posisyon    |
| `Super + Ctrl + S` | Share menu (sa pamamagitan ng LocalSend) |
| `Super + Ctrl + C` | Capture menu (screenshot, recording, color picker) |
| `Super + Ctrl + O` | Toggle menu |
| `Super + Ctrl + H` | Hardware menu |
| `Super + Ctrl + E` | Emoji picker |
| `Super + Ctrl + .` | I-transcode ang media |
| `Super + Shift + Ctrl + A` | Simulan ang iyong default agent |
| `Power` key | System menu |
| `Copilot` key | Magsimula o tumigil sa pakikipag-usap kay Omi |

## Mga pagsasaayos

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Pinakamataas na liwanag ng screen |
| `Shift + Brightness Down` | Pinakamababang liwanag ng screen |
| `Alt + Brightness Up/Down` | Tumpak na 1% na pagbabago sa liwanag |
| `Alt + Volume Up/Down` | Tumpak na 1% na pagbabago sa volume |
| `Keyboard Brightness Up/Down` | Mas maliwanag/mas madilim na backlight ng keyboard |
| `Keyboard Backlight` | Umikot sa mga antas ng backlight ng keyboard |
| `Ctrl + Brightness Up/Down` | Mas maliwanag/mas madilim na backlight ng keyboard, sa mga keyboard na walang sariling key |
| `Mic Mute` | I-mute ang microphone |
| `Shift + Mute` | Lumipat ng audio output |
| `Touchpad Toggle` | I-on o i-off ang touchpad |
| `Display` key | Umikot sa workspace layout |
| `Alt + Play` | Susunod na track |
| `Alt + Shift + Play` | Nakaraang track |

## Paglulunsad ng mga app

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Tmux terminal |
| `Super + Ctrl + Return` | Herdr (agent manager) |
| `Super + Shift + Return` o `Super + Shift + B`  | Browser    |
| `Super + Shift + Alt + B`           | Browser (private/incognito)    |
| `Super + Shift + F`           | File manager    |
| `Super + Shift + Alt + F`           | File manager sa cwd ng terminal    |
| `Super + Shift + M`           | Music (Spotify)    |
| `Super + Shift + Alt + M`           | Music (cliamp)    |
| `Super + Shift + /`           | Password manager (1password)    |
| `Super + Shift + Q` o `Calculator` key  | Calculator (Omacalc)    |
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

Sa China edition, ang mga hotkey para sa mga serbisyong hindi gumagana sa mainland China ay pumupunta sa mga lokal na katumbas ng mga ito: Binubuksan ng `Super + Shift + A` ang DeepSeek, ng `Super + Shift + Alt + A` ang Qwen, ng `Super + Shift + Y` ang Bilibili, ng `Super + Shift + S` ang Amap, at ng `Super + Shift + X` ang Weibo. Ang mga hotkey ng Spotify, Signal, HEY, WhatsApp, Google Messages, at Google Photos ay iniwang hindi naka-bind doon.

## Universal clipboard

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + A`           | Piliin ang lahat sa mga app na sumusuporta sa `Ctrl + A`    |
| `Super + C`           | Kopyahin    |
| `Super + X`           | I-cut (hindi sa terminal)    |
| `Super + V`           | I-paste    |
| `Super + Ctrl + V`           | Clipboard manager    |

Gumagana ang mga ito kahit saan, kasama na sa terminal. Tingnan ang [clipboard](11-unified-clipboard-history.md).

## Capture

| Hotkey              | Function                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Screenshot                      |
| `Super + Ctrl + Alt + C`            | Screenshot (parehong kuha, para sa mga keyboard na walang Print Screen key) |
| `Super + Ctrl + C` | Capture menu |
| `Alt + Print Screen`            | Screenrecord                     |
| `Super + Shift + Ctrl + Alt + C` | Screenrecord na walang audio, nilalaktawan ang menu (pindutin ulit para huminto) |
| `Super + Print Screen` | Color picker |
| `Super + Ctrl + Print Screen` | Pagkuha ng text papunta sa clipboard |
| `Super + Alt + [` | Paliitin ang webcam overlay habang nagre-record |
| `Super + Alt + ]` | Palakihin ang webcam overlay habang nagre-record |
| `Alt + Shift + L` | Kopyahin ang kasalukuyang URL mula sa webapp o browser |
| `Alt + Shift + D` | I-download ang video sa kasalukuyang page papunta sa `~/Videos` |
| `Alt + Space` | Magsimula/tumigil sa dictation (nangangailangan ng _Setup > Dictation > Engine_) |
| `Right Alt` | Hawakan para mag-dictate (nangangailangan ng _Setup > Dictation > Engine_) |

Sa mga screenrecording, itatanong muna ng hotkey kung aling audio ang gusto mo, pagkatapos ay sisimulan ang recording. Pindutin ito ulit para huminto. Tingnan ang [mga screenshot at recording](14-screenshots-recording.md) para sa mga detalye.

Maa-access din ang lahat ng opsyon sa capture sa ilalim ng _Trigger > Capture_ sa Omarchy menu (`Super + Space`).

## Mga Notification

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + ,` | Kumilos sa pinakabagong notification: buksan ito o pindutin ang nag-iisa nitong button, pumili mula sa mga opsyon nito, o i-dismiss ito kapag wala ito  |
| `Super + Shift + ,` | I-dismiss ang lahat ng notification |
| `Super + Ctrl + ,` | Kontrolin ang mga notification gamit ang keyboard  |
| `Super + Alt + ,` | I-dismiss ang pinakabagong notification  |
| `Super + Shift + Alt + ,` | Buksan ang history ng notification  |
| `Super + Ctrl + Alt + ,` | I-toggle ang pagsasatahimik ng mga notification  |

## Style

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Pumili ng bagong theme (din ang `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Pumili ng theme background (din ang `Super + Ctrl + Space`) |
| `Super + Backspace` | I-toggle ang transparency sa isang window |
| `Super + Ctrl + Backspace` | I-toggle ang square aspect para sa iisang window |

Magdagdag ng sarili mong mga background image gamit ang _Appearance > Background > Install_ sa Omarchy menu.

Maa-access din ang lahat ng opsyon sa style sa ilalim ng _Appearance_ sa Omarchy menu (`Super + Space`).

## Mga Toggle

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | I-toggle ang pag-lock kapag idle |
| `Super + Ctrl + Delete` | I-toggle ang laptop display na naka-on/off |
| `Super + Ctrl + Alt + Delete` | I-toggle ang pag-mirror ng laptop display |
| `Super + Shift + Space` | I-toggle ang top bar  |
| `Shift + Play` | Lumipat sa susunod na media source |
| `Super + Shift + Backspace` | I-toggle ang mga gap ng window |
| `Super + Ctrl + Alt + F` | I-toggle ang full screen desktop (top bar + mga gap ng window) |

## Mga Reminder

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Magtakda ng reminder  |
| `Super + Ctrl + Alt + R` | Tingnan ang lahat ng reminder  |
| `Super + Ctrl + Shift + R` | I-clear ang lahat ng reminder  |

## Mga Notice

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Ipakita ang oras bilang notification  |
| `Super + Ctrl + Alt + B` | Ipakita ang baterya bilang notification  |
| `Super + Ctrl + Alt + W` | I-toggle ang panahon bilang notification  |

## Tmux

Karamihan sa mga Tmux hotkey ay nagsisimula sa prefix key: pindutin ito, bitawan, pagkatapos ay pindutin ang susunod na key. Ang prefix ay `Ctrl + Space` (gumagana rin ang `Ctrl + B`). Maaari mong baguhin ang mga hotkey na ito sa `~/.config/tmux/tmux.conf`. Tingnan ang [terminal](25-terminal.md#tmux) para malaman kung ano ang Tmux.

### Mga Pane

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Prefix + v` | Hatiin ang pane sa gilid (vertical) |
| `Prefix + h` | Hatiin ang pane sa ibaba (horizontal) |
| `Prefix + x` | Patayin ang pane |
| `Prefix + z` | I-toggle ang pane zoom (fullscreen) |
| `Alt + Return` | Hatiin ang pane sa ibaba (walang prefix) |
| `Alt + Shift + Return` | Hatiin ang pane sa gilid (walang prefix) |
| `Alt + Escape` | Patayin ang pane (walang prefix) |
| `Ctrl + Alt + Arrows` | Lumipat sa pagitan ng mga pane |
| `Ctrl + Alt + Shift + Arrows` | I-resize ang mga pane |

### Mga Window

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Prefix + c` | Bagong window |
| `Prefix + k` | Patayin ang window |
| `Prefix + r` | Palitan ang pangalan ng window |
| `Alt + 1-9` | Pumunta sa partikular na window |
| `Alt + Arrow Left/Right` | Lumipat sa pagitan ng mga window |
| `Alt + Shift + Arrow Left/Right` | Ilipat ang window pakaliwa/pakanan |

### Mga Session

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Prefix + C` | Bagong session |
| `Prefix + K` | Patayin ang session |
| `Prefix + R` | Palitan ang pangalan ng session |
| `Prefix + N` | Susunod na session |
| `Prefix + P` | Nakaraang session |
| `Alt + Arrow Up/Down` | Lumipat sa pagitan ng mga session |
| `Prefix + s` | Ilista ang mga session |
| `Prefix + d` | Kumalas sa session |

### Copy mode (vi-style)

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Prefix + [` | Pumasok sa copy mode |
| `v` | Simulan ang pagpili (sa copy mode) |
| `y` | Kopyahin ang pinili (sa copy mode) |

### Pangkalahatan

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Prefix + q` | I-reload ang config |
| `Prefix + ?` | Ipakita ang mga Tmux hotkey |
| `Prefix + :` | Command prompt |

### Mga function ng Tmux layout

Dapat patakbuhin ang mga function na ito sa loob ng Tmux session. Tingnan ang [Mga function ng Tmux layout](25-terminal.md#tmux-layout-functions) para makita kung ano ang hitsura ng bawat isa.

| Command | Function |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Gumawa ng dev layout na may editor, AI, at terminal |
| `tdlm <ai> [<second_ai>]` | Gumawa ng dev layout sa bawat subdirectory |
| `tds` | Gumawa ng dev square na may editor, diff watcher, terminal, at opencode |
| `tsl <count> <command>` | Gumawa ng multi-pane swarm layout |

## Ghostty Terminal

Ang Ghostty ay isa sa mga [terminal](25-terminal.md) na maaari mong i-install gamit ang _Install > Terminal_ sa Omarchy menu.

| Hotkey                  | Function              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Bagong split sa ibaba |
| `Ctrl + Shift + O` | Bagong split sa gilid |
| `Ctrl + Alt + Arrows` | Lumipat sa pagitan ng mga split |
| `Super + Ctrl + Shift + Arrows` | I-resize ang split ng 10 linya |
| `Super + Ctrl + Shift + Alt + Arrows` | I-resize ang split ng 100 linya |
| `Ctrl + Shift + T` | Bagong tab  |
| `Ctrl + Shift + Arrows` | Lumipat sa pagitan ng mga tab |
| `Alt + Numbers` | Pumunta sa partikular na tab |
| `Shift + Pg Up/Down` | I-scroll ang history |
| `Ctrl + Left mouse` | Buksan ang link sa browser |

## File Manager

| Hotkey              | Function                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Pumunta sa path                     |
| `Space`               | I-preview ang file (nagna-navigate ang mga arrow) |
| `Alt + Up`       | Umakyat sa parent folder        |

## Neovim (kasama ang lazyvim)

### Pag-navigate

| Hotkey                   | Function                        |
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

| Hotkey                   | Function                        |
| ------------------------ | ------------------------------- |
| `A`                        | Magdagdag ng bagong file sa parent dir      |
| `Shift + A`                | Magdagdag ng bagong subdir sa parent dir    |
| `D`                        | I-delete ang naka-highlight na file/dir     |
| `M`                        | Ilipat ang naka-highlight na file/dir       |
| `R`                        | Palitan ang pangalan ng naka-highlight na file/dir     |
| `?`                        | Ipakita ang tulong para sa lahat ng command      |

[Tingnan ang lahat ng Neovim hotkey na ikinonfigura ng LazyVim](https://www.lazyvim.org/keymaps).

## Mga Quick Emoji

Maaari mong gamitin ang `Super + Ctrl + E` para ipakita ang kumpletong emoji picker na nagta-type ng pinili mo nang diretso sa app na ginagamit mo, o maaari mong gamitin ang mga quick access na opsyong ito. Pindutin ang `Shift + CapsLock`, bitawan, pagkatapos ay i-type ang dalawang key na sumusunod.

| Hotkey       | EM | Clue       |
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
| `Shift + CapsLock M B` |🤯 | pasabog |

## Mga Quick Completion

| Hotkey       | Completion       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Ang pangalan mo (gaya ng inilagay sa setup)  |
| `Shift + CapsLock Space E` | Ang email mo (gaya ng inilagay sa setup)  |

Maaari kang magdagdag pa ng sarili mo sa pamamagitan ng pag-edit sa `~/.XCompose`, pagkatapos ay pagpapatakbo ng `omarchy restart xcompose` sa terminal para ma-pick up ang mga pagbabago.
