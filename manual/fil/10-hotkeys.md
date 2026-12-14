# Mga Hotkey

Ito ang sanggunian para sa bawat hotkey na itinakda ng Omarchy. Hindi mo kailangang kabisahin ito: ipinapakita ng `Super + K` ang lahat ng pangunahing hotkey sa screen (`Super + Alt + K` para sa mga Tmux at `Super + Ctrl + K` para sa mga Herdr). Kung nagsisimula ka pa lang, basahin muna ang [mga window at workspace](08-navigation.md).

Ang Super ay ang Windows key sa PC keyboard at Command sa Mac keyboard.

## Paano nakaayos ang mga hotkey

Bawat hotkey ay nasa isang plane, na itinatakda ng mga modifier nito, at iisa lang ang trabaho ng bawat plane. Iyon ang dahilan kung bakit hindi naghahalo-halo ang mga hotkey, at ibig sabihin nito ay kadalasan ay mahuhulaan mo kung saan naroon ang isang bagay.

| Plane | Ano ang naroon | Mga halimbawa |
| --- | --- | --- |
| `Super + key` | Ang sistema: mga window, workspace, layout, at pangunahing menu | `Super + Space` menu ng Omarchy, `Super + W` isara ang window, `Super + F` full screen |
| `Super + Shift + key` | Mga app | `Super + Shift + B` browser, `Super + Shift + E` email, `Super + Shift + N` editor |
| `Super + Ctrl + key` | Mga panel at menu ng sistema | `Super + Ctrl + A` audio, `Super + Ctrl + N` network, `Super + Ctrl + C` menu ng capture |
| `Super + Ctrl + Alt + key` | Mga mabilisang aksyon at abiso | `Super + Ctrl + Alt + T` ipakita ang oras, `Super + Ctrl + Alt + B` baterya, `Super + Ctrl + Alt + C` screenshot |

Ang pagdaragdag ng `Alt` sa isang hotkey ay nagbibigay sa iyo ng variant ng parehong bagay, hindi kailanman ng isang bagay na walang kaugnayan:

- `Super + Shift + B` ay nagbubukas ng browser; `Super + Shift + Alt + B` ay nagbubukas ng private window
- `Super + Shift + E` ay nagbubukas ng email; `Super + Shift + Alt + E` ay nagsisimula ng bago
- `Super + F` ay nagfu-full screen; `Super + Alt + F` ay nagfu-full width
- `Super + Ctrl + C` ay nagbubukas ng menu ng capture; `Super + Ctrl + Alt + C` ay nilalaktawan ang menu at kumukuha ng screenshot

Kapag nagdaragdag ng hotkey:

1. Piliin ang plane mula sa ginagawa nito, pagkatapos ay piliin ang key.
2. Huwag ilipat ang isang umiiral na hotkey para magkaroon ng puwang. Maghanap ng bakanteng key sa tamang plane.
3. Gamitin lang ang `Alt` para sa variant ng hotkey na wala nito.

May ilang hotkey na lumalabag sa mga patakarang ito dahil maginhawa ang mga ito. Ang `Shift` na may arrow o `Tab` ay naglilipat o bumabaligtad sa halip na magbukas ng app, at ang `Print`, ang mga media key, `Alt + Tab`, at `Ctrl + Alt + Del` ay gumagana sa paraang ginagawa nila sa lahat ng iba pang lugar. Mga exception ang mga ito, hindi mga pattern na dapat gayahin.

Kung hindi bagay sa iyo ang isang default (halimbawa ay gusto mo ang `Super + Shift + S` para sa mga screenshot tulad sa Windows), i-rebind ito sa ilalim ng _Setup > Keyboard > Keybindings_ sa menu ng Omarchy.

## Pag-navigate

Tingnan ang [mga window at workspace](08-navigation.md) para sa gabay sa mga ito.

### Mga menu at tulong

| Hotkey | Gamit |
| --- | --- |
| `Super + Space` | Menu ng Omarchy (mga app at lahat ng iba pa) |
| `Super + Alt + Space` | Grid ng mga app |
| `Super + D` | Simulan o ihinto ang dialogue ng agent (sabihin ang "stop" para tapusin) |
| `Super + Escape` | Menu ng sistema (suspend, restart, atbp.) |
| `Super + Ctrl + L` | I-lock ang computer |
| `Super + K` | Ipakita ang lahat ng hotkey |
| `Super + Alt + K` | Ipakita ang mga hotkey ng tmux |
| `Super + Ctrl + K` | Ipakita ang mga hotkey ng herdr |
| `Super + I` | Palitan ang wika ng input (kung may higit sa isang layout o paraan ng input) |
| `Super + Shift + I` | Ibalik sa dating wika ng input |

### Mga window at focus

| Hotkey | Gamit |
| --- | --- |
| `Super + W` or `Super + Q` | Isara ang window |
| `Ctrl + Alt + Del` | Isara ang lahat ng window |
| `Super + M` | I-minimize ang window sa dock |
| `Super + T` | I-toggle ang window sa pagitan ng tiling at floating |
| `Super + J` | I-toggle ang posisyon ng window (pahalang at patayo) |
| `Super + O` | I-toggle ang pag-pop ng window sa sticky'n'floating |
| `Super + F` | Mag-full screen |
| `Super + Alt + F` | Mag-full width |
| `Super + Ctrl + F` | Mag-full screen sa loob ng window |
| `Super + Arrow` | Ilipat ang focus sa window sa direksyon ng arrow, tatawid sa monitor sa panig na iyon sa gilid ng screen |
| `Super + Shift + Arrow` | Palitan ang window ng isa pa sa direksyon ng arrow, kasama ang nasa monitor sa panig na iyon |
| `Super + Left Mouse` | I-drag ang window |
| `Super + Right Mouse` | Baguhin ang laki ng window |
| `Alt + Tab` | Umikot pasulong sa mga window sa aktibong workspace |
| `Alt + Shift + Tab` | Umikot pabalik sa mga window sa aktibong workspace |

### Mga layout

| Hotkey | Gamit |
| --- | --- |
| `Super + L` | Umikot sa mga layout na dwindle, floating, at scrolling |
| `Super + Alt + L` | Umikot sa mga layout nang pabalik |

### Mga workspace

| Hotkey | Gamit |
| --- | --- |
| `Super + 1…9/0` | Tumalon sa partikular na workspace (ang 0 ay 10) sa monitor na may focus |
| `Super + Tab` | Tumalon sa susunod na workspace sa monitor na may focus |
| `Super + Shift + Tab` | Tumalon sa nakaraang workspace sa monitor na may focus |
| `Super + Ctrl + Tab` | Tumalon sa dating workspace sa monitor na may focus |
| `Super + Shift + 1…9/0` | Ilipat ang window sa workspace sa monitor na may focus |
| `Super + Shift + Alt + 1…9/0` | Ilipat ang window sa workspace sa monitor na may focus nang hindi sumusunod |
| `Super + Scroll Wheel` | Mag-scroll sa mga workspace sa monitor na may focus |
| `Super + S` | I-toggle ang buong scratchpad |
| `Super + Alt + S` | Ilipat ang window sa buong scratchpad |
| `Super + U` | Ipakita o itago ang workspace ng agent, kung saan nagtatrabaho ang mga agent nang hindi nakahahadlang sa iyo |
| `Super + the key above Tab` (grave on US layouts) | I-toggle ang Quake console |
| `Super + Shift + the key above Tab` (grave on US layouts) | Ilipat ang window sa Quake console |

Sa touchpad, ang mga swipe na may tatlo at apat na daliri ay nagpapalit ng workspace, naglilipat ng mga window, at nagbubukas ng menu at ng Quake console; tingnan ang [keyboard, mouse, at trackpad](35-keyboard-mouse-trackpad.md) para sa mga gesture.

### Mga monitor at zoom

| Hotkey | Gamit |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Ilipat ang window sa monitor sa direksyong iyon |
| `Super + Shift + Alt + Arrows` | Ilipat ang workspace sa monitor sa direksyong iyon |
| `Ctrl + Alt + Tab`| Umikot pasulong ang focus sa mga monitor |
| `Ctrl + Alt + Shift + Tab`| Umikot pabalik ang focus sa mga monitor |
| `Super + /` | Sumulong nang hakbang-hakbang sa mga opsyon sa pag-scale ng monitor |
| `Super + Alt + /` | Bumalik nang hakbang-hakbang sa mga opsyon sa pag-scale ng monitor |
| `Super + Ctrl + Z` | Mag-zoom in sa screen (ulitin para sa mas maraming zoom) |
| `Super + Ctrl + Alt + Z` | Mag-zoom out nang buo mula sa screen |

### Pagbabago ng laki ng mga window

| Hotkey | Gamit |
| --- | --- |
| `Super + Minus` | Palawakin ang window pakaliwa |
| `Super + Equal` | Paliitin ang window pakaliwa |
| `Super + Shift + Minus` | Paliitin ang window pataas |
| `Super + Shift + Equal` | Palawakin ang window pababa |
| `Super + Alt + Minus/Equal` | Parehong pagbabago ng laki sa mas maliliit na hakbang |
| `Super + Ctrl + Minus/Equal` | Parehong pagbabago ng laki sa mas malalaking hakbang |
| `Super + Alt + Home` | I-save ang lapad ng window |
| `Super + Home` | Ibalik ang na-save na lapad ng window |

Ang pagbabago ng laki ay gumagamit ng dalawang key sa kanan ng 0, anuman ang nakalimbag sa mga ito ng iyong keyboard: `-` at `=` sa mga keyboard sa US, `+` at `´` sa Danes at Suweko, `+` at `\` sa Norwego, `ß` at `´` sa Aleman, `'` at `¡` sa Espanyol, at `-` at `^` sa Hapon (JIS). Inililista sila ng `Super + K` ayon sa nakalimbag sa iyong keyboard. Sa JIS, ang `Super + ^` ay `Super + Equal`, habang ang `Super + Shift + -` (na nagta-type ng `=`) ay `Super + Shift + Minus`. Ginagamit ng pag-scale ng monitor at ng password manager ang `/`; sa mga layout na nagta-type lang ng `/` gamit ang Shift, tulad ng karamihan sa mga Europeo, ginagamit nila sa halip ang key sa kaliwa ng kanang Shift (`-` sa Danes at Aleman).

### Mga grupo ng window

| Hotkey | Gamit |
| --- | --- |
| `Super + G` | I-toggle ang pagpapangkat ng window |
| `Super + Alt + G` | Ilabas ang window sa pagpapangkat |
| `Super + Alt + Tab` | Umikot sa mga window sa pagpapangkat |
| `Super + Alt + Shift + Tab` | Umikot pabalik sa mga window sa pagpapangkat |
| `Super + Alt + Scroll Wheel` | Umikot sa mga window sa pagpapangkat |
| `Super + Alt + 1/2/3/4/5` | Tumalon sa partikular na window sa pagpapangkat |
| `Super + Alt + Arrow` | Ilipat ang window sa pagpapangkat sa direksyon ng arrow, kasama ang nasa monitor sa panig na iyon |
| `Super + Ctrl + Left/Right` | Lumipat sa pagitan ng mga window sa loob ng isang tiling group |

## Mga kontrol ng sistema

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Panel ng audio    |
| `Super + Ctrl + B`           | Panel ng Bluetooth    |
| `Super + Ctrl + N`           | Panel ng Wifi at network    |
| `Super + Ctrl + D`           | Panel ng display    |
| `Super + Ctrl + P`           | Panel ng power    |
| `Super + Ctrl + X`           | Panel ng mga agent    |
| `Super + Ctrl + Alt + D`           | Panel ng kalendaryo    |
| `Super + Ctrl + Alt + E`           | Panel ng orasan ng mundo    |
| `Super + Ctrl + 1-9`           | I-toggle ang panel ng bar ayon sa posisyon    |
| `Super + Ctrl + S` | Menu ng pagbabahagi (sa pamamagitan ng LocalSend) |
| `Super + Ctrl + C` | Menu ng capture (screenshot, recording, color picker) |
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
| `Alt + Brightness Up/Down` | Mga tumpak na 1% na pagbabago sa liwanag |
| `Alt + Volume Up/Down` | Mga tumpak na 1% na pagbabago sa volume |
| `Keyboard Brightness Up/Down` | Mas maliwanag at mas madilim na backlight ng keyboard |
| `Keyboard Backlight` | Umikot sa mga antas ng backlight ng keyboard |
| `Ctrl + Brightness Up/Down` | Mas maliwanag at mas madilim na backlight ng keyboard, sa mga keyboard na walang sariling mga key |
| `Mic Mute` | I-mute ang mikropono |
| `Shift + Mute` | Palitan ang audio output |
| `Touchpad Toggle` | I-on o i-off ang touchpad |
| `Display` key | Umikot sa layout ng workspace |
| `Alt + Play` | Susunod na track |
| `Alt + Shift + Play` | Nakaraang track |

## Paglulunsad ng mga app

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Terminal ng Tmux |
| `Super + Ctrl + Return` | Herdr (tagapamahala ng agent) |
| `Super + Shift + Return` or `Super + Shift + B`  | Browser    |
| `Super + Shift + Alt + B`           | Browser (private/incognito)    |
| `Super + Shift + F`           | Tagapamahala ng file    |
| `Super + Shift + Alt + F`           | Tagapamahala ng file sa cwd ng terminal    |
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

Sa edisyong China, ang mga hotkey para sa mga serbisyong hindi gumagana sa mainland China ay napupunta sa mga lokal na kapalit nila: binubuksan ng `Super + Shift + A` ang DeepSeek, ng `Super + Shift + Alt + A` ang Qwen, ng `Super + Shift + Y` ang Bilibili, ng `Super + Shift + S` ang Amap, at ng `Super + Shift + X` ang Weibo. Ang mga hotkey ng Spotify, Signal, HEY, WhatsApp, Google Messages, at Google Photos ay iniwang walang binding doon.

## Pangkalahatang clipboard

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Super + A`           | Piliin lahat sa mga app na sumusuporta sa `Ctrl + A`    |
| `Super + C`           | Kopyahin    |
| `Super + X`           | I-cut (hindi sa terminal)    |
| `Super + V`           | I-paste    |
| `Super + Ctrl + V`           | Tagapamahala ng clipboard    |

Gumagana ang mga ito kahit saan, kasama ang terminal. Tingnan ang [clipboard](11-unified-clipboard-history.md).

## Pag-capture

| Hotkey              | Gamit                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Screenshot                      |
| `Super + Ctrl + Alt + C`            | Screenshot (ang parehong kuha, para sa mga keyboard na walang Print Screen key) |
| `Super + Ctrl + C` | Menu ng capture |
| `Alt + Print Screen`            | Screenrecord                     |
| `Super + Shift + Ctrl + Alt + C` | Screenrecord na walang audio, nilalaktawan ang menu (pindutin ulit para ihinto) |
| `Super + Print Screen` | Tagapili ng kulay |
| `Super + Ctrl + Print Screen` | Pagkuha ng teksto papunta sa clipboard |
| `Super + Alt + [` | Paliitin ang overlay ng webcam habang nagre-record |
| `Super + Alt + ]` | Palakihin ang overlay ng webcam habang nagre-record |
| `Alt + Shift + L` | Kopyahin ang kasalukuyang URL mula sa webapp o browser |
| `Alt + Shift + D` | I-download ang video sa kasalukuyang page papunta sa `~/Videos` |
| `Alt + Space` | Simulan at ihinto ang pagdidikta (nangangailangan ng _Setup > Defaults > Dictation_) |
| `Right Alt` | Hawakan para magdikta (nangangailangan ng _Setup > Defaults > Dictation_) |

Sa mga screenrecording, itatanong muna ng hotkey kung aling audio ang gusto mo, pagkatapos ay sisimulan ang recording. Pindutin ito ulit para ihinto. Tingnan ang [mga screenshot at recording](14-screenshots-recording.md) para sa mga detalye.

Maa-access din ang lahat ng opsyon sa capture sa ilalim ng _Trigger > Capture_ sa menu ng Omarchy (`Super + Space`).

## Mga notification

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Super + ,` | Kumilos sa pinakabagong notification: buksan ito o pindutin ang iisang button nito, pumili mula sa mga pagpipilian nito, o i-dismiss ito kapag wala ito ng anuman  |
| `Super + Shift + ,` | I-dismiss ang lahat ng notification |
| `Super + Ctrl + ,` | Kontrolin ang mga notification gamit ang keyboard  |
| `Super + Alt + ,` | I-dismiss ang pinakabagong notification  |
| `Super + Shift + Alt + ,` | Buksan ang kasaysayan ng notification  |
| `Super + Ctrl + Alt + ,` | I-toggle ang pagtahimik ng mga notification  |

## Estilo

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Pumili ng bagong theme (din `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Pumili ng background ng theme (din `Super + Ctrl + Space`) |
| `Super + Backspace` | I-toggle ang transparency sa isang window |
| `Super + Ctrl + Backspace` | I-toggle ang parisukat na aspect ng iisang window |

Magdagdag ng sarili mong mga larawan sa background gamit ang _Install > Style > Background_ sa menu ng Omarchy.

Maa-access din ang lahat ng opsyon sa estilo sa ilalim ng _Appearance_ sa menu ng Omarchy (`Super + Space`).

## Mga toggle

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | I-toggle ang pag-lock kapag idle |
| `Super + Ctrl + Delete` | I-toggle ang on at off ng display ng laptop |
| `Super + Ctrl + Alt + Delete` | I-toggle ang pag-mirror ng display ng laptop |
| `Super + Shift + Space` | I-toggle ang bar sa itaas  |
| `Shift + Play` | Lumipat sa susunod na pinagmulan ng media |
| `Super + Shift + Backspace` | I-toggle ang mga puwang ng window |
| `Super + Ctrl + Alt + F` | I-toggle ang full screen na desktop (bar sa itaas + mga puwang ng window) |

## Mga paalala

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Magtakda ng paalala  |
| `Super + Ctrl + Alt + R` | Tingnan ang lahat ng paalala  |
| `Super + Ctrl + Shift + R` | I-clear ang lahat ng paalala  |

## Mga abiso

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Ipakita ang oras bilang notification  |
| `Super + Ctrl + Alt + B` | Ipakita ang baterya bilang notification  |
| `Super + Ctrl + Alt + W` | I-toggle ang panahon bilang notification  |

## Tmux

Karamihan sa mga hotkey ng Tmux ay nagsisimula sa prefix key: pindutin ito, bitawan, pagkatapos ay pindutin ang susunod na key. Ang prefix ay `Ctrl + Space` (gumagana rin ang `Ctrl + B`). Maaari mong baguhin ang mga hotkey na ito sa `~/.config/tmux/tmux.conf`. Tingnan ang [terminal](25-terminal.md#tmux) para malaman kung ano ang Tmux.

### Mga pane

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Prefix + v` | Hatiin ang pane sa tabi (patayo) |
| `Prefix + h` | Hatiin ang pane sa ibaba (pahalang) |
| `Prefix + x` | Patayin ang pane |
| `Prefix + z` | I-toggle ang zoom ng pane (fullscreen) |
| `Alt + Return` | Hatiin ang pane sa ibaba (walang prefix) |
| `Alt + Shift + Return` | Hatiin ang pane sa tabi (walang prefix) |
| `Alt + Escape` | Patayin ang pane (walang prefix) |
| `Ctrl + Alt + Arrows` | Lumipat sa pagitan ng mga pane |
| `Ctrl + Alt + Shift + Arrows` | Baguhin ang laki ng mga pane |

### Mga window

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Prefix + c` | Bagong window |
| `Prefix + k` | Patayin ang window |
| `Prefix + r` | Palitan ang pangalan ng window |
| `Alt + 1-9` | Pumunta sa partikular na window |
| `Alt + Arrow Left/Right` | Lumipat sa pagitan ng mga window |
| `Alt + Shift + Arrow Left/Right` | Ilipat ang window pakaliwa at pakanan |

### Mga session

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Prefix + C` | Bagong session |
| `Prefix + K` | Patayin ang session |
| `Prefix + R` | Palitan ang pangalan ng session |
| `Prefix + N` | Susunod na session |
| `Prefix + P` | Nakaraang session |
| `Alt + Arrow Up/Down` | Lumipat sa pagitan ng mga session |
| `Prefix + s` | Ilista ang mga session |
| `Prefix + d` | Kumalas mula sa session |

### Copy mode (istilong vi)

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Prefix + [` | Pumasok sa copy mode |
| `v` | Simulan ang pagpili (sa copy mode) |
| `y` | Kopyahin ang pinili (sa copy mode) |

### Pangkalahatan

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Prefix + q` | I-reload ang config |
| `Prefix + ?` | Ipakita ang mga hotkey ng Tmux |
| `Prefix + :` | Command prompt |

### Mga function ng layout ng Tmux

Dapat patakbuhin ang mga function na ito sa loob ng isang session ng Tmux. Tingnan ang [mga function ng layout ng Tmux](25-terminal.md#tmux-layout-functions) para makita kung ano ang hitsura ng bawat isa.

| Command | Gamit |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Gumawa ng dev layout na may editor, AI, at terminal |
| `tdlm <ai> [<second_ai>]` | Gumawa ng dev layout bawat subdirectory |
| `tds` | Gumawa ng dev square na may editor, diff watcher, terminal, at opencode |
| `tsl <count> <command>` | Gumawa ng multi-pane swarm layout |

## Terminal ng Ghostty

Ang Ghostty ay isa sa mga [terminal](25-terminal.md) na maaari mong i-install gamit ang _Install > Terminal_ sa menu ng Omarchy.

| Hotkey                  | Gamit              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Bagong split sa ibaba |
| `Ctrl + Shift + O` | Bagong split sa tabi |
| `Ctrl + Alt + Arrows` | Lumipat sa pagitan ng mga split |
| `Super + Ctrl + Shift + Arrows` | Baguhin ang laki ng split nang 10 linya |
| `Super + Ctrl + Shift + Alt + Arrows` | Baguhin ang laki ng split nang 100 linya |
| `Ctrl + Shift + T` | Bagong tab  |
| `Ctrl + Shift + Arrows` | Lumipat sa pagitan ng mga tab |
| `Alt + Numbers` | Pumunta sa partikular na tab |
| `Shift + Pg Up/Down` | I-scroll ang kasaysayan |
| `Ctrl + Left mouse` | Buksan ang link sa browser |

## Tagapamahala ng File

| Hotkey              | Gamit                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Pumunta sa path                     |
| `Space`               | I-preview ang file (gumagamit ng mga arrow para mag-navigate) |
| `Alt + Up`       | Umakyat sa parent folder        |

## Neovim (w/ lazyvim)

### Pag-navigate

| Hotkey                   | Gamit                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Ipakita ang mga opsyon sa command            |
| `Space Space`              | Buksan ang file sa pamamagitan ng fuzzy search      |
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
| `D`                        | Burahin ang naka-highlight na file o dir     |
| `M`                        | Ilipat ang naka-highlight na file o dir       |
| `R`                        | Palitan ang pangalan ng naka-highlight na file o dir     |
| `?`                        | Ipakita ang tulong para sa lahat ng command      |

[Tingnan ang lahat ng hotkey ng Neovim na in-configure ng LazyVim](https://www.lazyvim.org/keymaps).

## Mga Mabilisang Emoji

Maaari mong gamitin ang `Super + Ctrl + E` para ipakita ang isang kumpletong tagapili ng emoji na direktang nagta-type ng pinili mo sa app na ginagamit mo, o maaari mong gamitin ang mga opsyong ito para sa mabilisang access. Pindutin ang `Shift + CapsLock`, bitawan, pagkatapos ay i-type ang dalawang key na sumusunod.

| Hotkey       | EM | Pahiwatig       |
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
| `Shift + CapsLock M B` |🤯 | sumasabog |

## Mga Mabilisang Completion

| Hotkey       | Completion       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Ang iyong pangalan (ayon sa inilagay sa setup)  |
| `Shift + CapsLock Space E` | Ang iyong email (ayon sa inilagay sa setup)  |

Maaari kang magdagdag pa ng sarili mo sa pamamagitan ng pag-edit sa `~/.XCompose`, pagkatapos ay patakbuhin ang `omarchy restart xcompose` sa terminal para ma-pick up ang mga pagbabago.
