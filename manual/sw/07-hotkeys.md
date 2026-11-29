# Vifungo vya Mkato

Unaweza kuona vifungo vyote vikuu vya kibodi kwa `Super + K` (vifungo vya Tmux kwa `Super + Alt + K` na vifungo vya Herdr kwa `Super + Ctrl + K`).

## Jinsi vifungo vya mkato vilivyopangwa

Kila kifungo cha mkato kiko kwenye safu, inayowekwa na virekebishaji vyake, na kila safu ina kazi moja. Hiyo ndiyo inayozuia vifungo vya mkato visichanganyikane, na inamaanisha kwa kawaida unaweza kukisia kitu kiko wapi.

| Safu | Kile kinachokaa hapo | Mifano |
| --- | --- | --- |
| `Super + key` | Mfumo: madirisha, nafasi za kazi, mipangilio, na menyu za msingi | `Super + Space` menyu ya Omarchy, `Super + W` funga dirisha, `Super + F` skrini nzima |
| `Super + Shift + key` | Programu | `Super + Shift + B` kivinjari, `Super + Shift + E` barua pepe, `Super + Shift + N` kihariri |
| `Super + Ctrl + key` | Paneli na menyu za mfumo | `Super + Ctrl + A` sauti, `Super + Ctrl + N` mtandao, `Super + Ctrl + C` menyu ya kunasa |
| `Super + Ctrl + Alt + key` | Vitendo vya haraka na ilani | `Super + Ctrl + Alt + T` onyesha muda, `Super + Ctrl + Alt + B` betri, `Super + Ctrl + Alt + C` picha ya skrini |

Kuongeza `Alt` kwenye kifungo cha mkato hukupa kibadala cha kitu kilekile, kamwe si kitu kisichohusiana:

- `Super + Shift + B` hufungua kivinjari; `Super + Shift + Alt + B` hufungua dirisha la binafsi
- `Super + Shift + E` hufungua barua pepe; `Super + Shift + Alt + E` huanzisha mpya
- `Super + F` huenda skrini nzima; `Super + Alt + F` huenda upana mzima
- `Super + Ctrl + C` hufungua menyu ya kunasa; `Super + Ctrl + Alt + C` huruka menyu na kuchukua picha ya skrini

Wakati wa kuongeza kifungo cha mkato:

1. Chagua safu kutokana na kile kinachofanya, kisha chagua kifungo.
2. Usisogeze kifungo cha mkato kilichopo ili kupata nafasi. Tafuta kifungo kilicho wazi kwenye safu sahihi.
3. Tumia `Alt` tu kwa kibadala cha kifungo cha mkato kisicho nayo.

Vifungo vichache vya mkato huvunja sheria hizi kwa sababu ni rahisi. `Shift` pamoja na mshale au `Tab` husogeza au hubadilisha mwelekeo badala ya kufungua programu, na `Print`, vifungo vya midia, `Alt + Tab`, na `Ctrl + Alt + Del` hufanya kazi kama zinavyofanya kila mahali pengine. Ni tofauti, si mifumo ya kuiga.

Kama chaguo-msingi halikufai (kwa mfano unataka `Super + Shift + S` kwa picha za skrini kama kwenye Windows), libadilishe katika `~/.config/hypr/bindings.lua`.

## Kuabiri

| Kifungo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Super + Space`           | Menyu ya Omarchy (programu na kila kitu kingine)    |
| `Super + Alt + Space` | Gridi ya programu |
| `Super + Escape` | Menyu ya mfumo (sitisha, anzisha upya, n.k.)  |
| `Super + Ctrl + L` | Funga kompyuta |
| `Super + W` or `Super + Q` | Funga dirisha             |
| `Ctrl + Alt + Del` | Funga madirisha yote |
| `Super + K` | Onyesha vifungo vyote vya mkato |
| `Super + Alt + K` | Onyesha vifungo vya mkato vya tmux |
| `Super + Ctrl + K` | Onyesha vifungo vya mkato vya herdr |
| `Super + M` | Punguza dirisha hadi kwenye doki |
| `Super + T`               | Geuza dirisha kati ya hali ya vigae/kuelea             |
| `Super + J` | Geuza nafasi ya dirisha (mlalo/wima) |
| `Super + O`               | Geuza dirisha kuwa linalonata na kuelea |
| `Super + L`               | Pitia kwa mzunguko mipangilio ya dwindle, ya kuelea, na ya kusogeza |
| `Super + Alt + L`         | Pitia kwa mzunguko mipangilio hiyo kinyume chake |
| `Super + P`               | Geuza mtindo wa dirisha bandia (asili dhidi ya kunyoosha) |
| `Super + F`                 | Nenda skrini nzima              |
| `Super + Alt + F`                 | Nenda upana mzima              |
| `Super + Ctrl + F`                 | Nenda skrini nzima ndani ya dirisha              |
| `Super + 1…9/0`         | Ruka hadi nafasi maalum ya kazi (0 ni 10) kwenye kifuatilia kilicholengwa |
| `Super + Tab` | Ruka hadi nafasi ya kazi inayofuata kwenye kifuatilia kilicholengwa |
| `Super + Shift + Tab` | Ruka hadi nafasi ya kazi iliyotangulia kwenye kifuatilia kilicholengwa |
| `Super + Ctrl + Tab` | Ruka hadi nafasi ya kazi ya awali kwenye kifuatilia kilicholengwa |
| `Super + Shift + 1…9/0` | Sogeza dirisha hadi nafasi ya kazi kwenye kifuatilia kilicholengwa |
| `Super + Shift + Alt + 1…9/0` | Sogeza dirisha hadi nafasi ya kazi kwenye kifuatilia kilicholengwa bila kufuata |
| `Super + S` | Geuza scratchpad nzima |
| `Super + Alt + S` | Sogeza dirisha hadi scratchpad nzima |
| `Super + the key above Tab` (grave kwenye mipangilio ya Marekani) | Geuza koni ya Quake |
| `Super + Shift + the key above Tab` (grave kwenye mipangilio ya Marekani) | Sogeza dirisha hadi koni ya Quake |
| `Super + Shift + Ctrl + Arrows` | Sogeza dirisha hadi kifuatilia kilicho katika mwelekeo huo |
| `Super + Shift + Alt + Arrows` | Sogeza nafasi ya kazi hadi kifuatilia kilicho katika mwelekeo huo |
| `Super + Arrow`  | Sogeza lengo hadi dirisha katika mwelekeo wa mshale, ukivuka hadi kifuatilia kilicho upande huo kwenye ukingo wa skrini |
| `Super + Shift + Arrow`  | Badilishana dirisha na jingine katika mwelekeo wa mshale, ikiwa ni pamoja na lililo kwenye kifuatilia kilicho upande huo |
| `Super + Minus` | Panua dirisha kushoto |
| `Super + Equal` | Punguza dirisha kushoto |
| `Super + Shift + Minus` | Punguza dirisha juu |
| `Super + Shift + Equal` | Panua dirisha chini |
| `Super + Alt + Minus/Equal` | Kubadilisha ukubwa kule kule kwa hatua ndogo zaidi |
| `Super + Ctrl + Minus/Equal` | Kubadilisha ukubwa kule kule kwa hatua kubwa zaidi |
| `Super + Alt + Home` | Hifadhi upana wa dirisha |
| `Super + Home` | Rejesha upana wa dirisha uliohifadhiwa |
| `Super + Left Mouse` | Buruta dirisha huku na huko |
| `Super + Right Mouse` | Badilisha ukubwa wa dirisha |
| `Super + Scroll Wheel` | Sogeza kupitia nafasi za kazi kwenye kifuatilia kilicholengwa |
| `Super + G`               | Geuza kupanga madirisha katika kikundi      |
| `Super + Alt + G`               | Toa dirisha kutoka kwenye kikundi      |
| `Super + Alt + Tab`               | Pitia kwa mzunguko madirisha katika kikundi      |
| `Super + Alt + Shift + Tab`               | Pitia kwa mzunguko kinyume madirisha katika kikundi      |
| `Super + Alt + Scroll Wheel` | Pitia kwa mzunguko madirisha katika kikundi |
| `Super + Alt + 1/2/3/4/5`               | Ruka hadi dirisha maalum katika kikundi      |
| `Super + Alt + Arrow`  | Sogeza dirisha kuingia kwenye kikundi katika mwelekeo wa mshale, ikiwa ni pamoja na lililo kwenye kifuatilia kilicho upande huo |
| `Super + Ctrl + Left/Right`  | Sogeza kati ya madirisha ndani ya kikundi cha vigae |
| `Super + Ctrl + Z` | Kuza skrini (rudio kwa ukuzaji zaidi) |
| `Super + Ctrl + Alt + Z` | Ondoa ukuzaji wote kutoka skrini |
| `Super + /` | Songa mbele kupitia chaguo za ukubwa wa kifuatilia |
| `Super + Alt + /` | Songa nyuma kupitia chaguo za ukubwa wa kifuatilia |
| `Alt + Tab` | Pitia kwa mzunguko mbele kupitia madirisha kwenye nafasi ya kazi inayotumika |
| `Alt + Shift + Tab` | Pitia kwa mzunguko nyuma kupitia madirisha kwenye nafasi ya kazi inayotumika |
| `Ctrl + Alt + Tab`| Pitia kwa mzunguko lengo mbele kupitia vifuatilia |
| `Ctrl + Alt + Shift + Tab`| Pitia kwa mzunguko lengo nyuma kupitia vifuatilia |
| `Super + I` | Badilisha lugha ya ingizo (ukiwa na mpangilio au mbinu ya ingizo zaidi ya moja) |
| `Super + Shift + I` | Badilisha lugha ya ingizo kurudi nyuma |

Kwenye pedi ya kugusa, mi telezo ya vidole vitatu na vinne hubadilisha nafasi za kazi, husogeza madirisha, na kufungua menyu na koni ya Quake; tazama [kibodi, kipanya, na pedi ya kugusa](34-keyboard-mouse-trackpad.md) kwa ishara hizo.

Kubadilisha ukubwa hutumia vifungo viwili vilivyo kulia mwa 0, chochote kibodi yako inachapisha juu yake: `-` na `=` kwenye kibodi za Marekani, `+` na `´` kwenye za Kidenmaki na Kiswidi, `+` na `\` kwenye za Kinorwe, `ß` na `´` kwenye za Kijerumani, `'` na `¡` kwenye za Kihispania, na `-` na `^` kwenye za Kijapani (JIS). `Super + K` huvi orodhesha kama kibodi yako inavyovichapisha. Kwenye JIS, `Super + ^` ni `Super + Equal`, ilhali `Super + Shift + -` (ambayo huandika `=`) ni `Super + Shift + Minus`. Ukubwa wa kifuatilia na kidhibiti cha manenosiri hutumia `/`; kwenye mipangilio inayoandika `/` tu kwa Shift, kama nyingi za Ulaya zinavyofanya, hutumia kifungo kilicho kushoto mwa Shift ya kulia badala yake (`-` kwenye Kidenmaki na Kijerumani).

## Vidhibiti vya mfumo

| Kifungo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Paneli ya sauti    |
| `Super + Ctrl + B`           | Paneli ya Bluetooth    |
| `Super + Ctrl + N`           | Paneli ya Wi-Fi/mtandao    |
| `Super + Ctrl + D`           | Paneli ya skrini    |
| `Super + Ctrl + P`           | Paneli ya nishati    |
| `Super + Ctrl + X`           | Paneli ya mawakala    |
| `Super + Ctrl + Alt + D`           | Paneli ya kalenda    |
| `Super + Ctrl + Alt + E`           | Paneli ya saa ya dunia    |
| `Super + Ctrl + 1-9`           | Geuza paneli ya upau kulingana na nafasi    |
| `Super + Ctrl + S` | Menyu ya kushiriki (kupitia LocalSend) |
| `Super + Ctrl + C` | Vidhibiti vya kunasa (picha ya skrini/kurekodi/kichaguzi) |
| `Super + Ctrl + O` | Geuza menyu |
| `Super + Ctrl + H` | Menyu ya vifaa |
| `Super + Ctrl + E` | Kichagua emoji |
| `Super + Ctrl + .` | Badilisha umbizo la midia |
| `Super + Shift + Ctrl + A` | Anzisha wakala wako chaguo-msingi |
| `Power` key | Menyu ya mfumo |
| `Super + Shift + Copilot` key | Menyu ya Omarchy |

## Marekebisho

| Kifungo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Mwangaza wa juu zaidi wa skrini |
| `Shift + Brightness Down` | Mwangaza wa chini zaidi wa skrini |
| `Alt + Brightness Up/Down` | Mabadiliko sahihi ya mwangaza ya 1% |
| `Alt + Volume Up/Down` | Mabadiliko sahihi ya sauti ya 1% |
| `Keyboard Brightness Up/Down` | Mwangaza wa nyuma wa kibodi mkali zaidi/mdogo zaidi |
| `Keyboard Backlight` | Zunguka viwango vya mwangaza wa nyuma wa kibodi |
| `Ctrl + Brightness Up/Down` | Mwangaza wa nyuma wa kibodi mkali zaidi/mdogo zaidi, kwenye kibodi zisizo na vifungo vyao wenyewe |
| `Mic Mute` | Nyamazisha kipaza sauti |
| `Shift + Mute` | Badilisha towe la sauti |
| `Touchpad Toggle` | Washa au zima pedi ya kugusa |
| `Display` key | Zunguka mpangilio wa nafasi ya kazi |
| `Alt + Play` | Wimbo unaofuata |
| `Alt + Shift + Play` | Wimbo uliotangulia |

## Kufungua programu

| Kifungo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminali    |
| `Super + Alt + Return` | Terminali ya Tmux |
| `Super + Ctrl + Return` | Herdr (kidhibiti cha mawakala) |
| `Super + Shift + Return` or `Super + Shift + B`  | Kivinjari    |
| `Super + Shift + Alt + B`           | Kivinjari (binafsi/incognito)    |
| `Super + Shift + F`           | Kidhibiti cha faili    |
| `Super + Shift + Alt + F`           | Kidhibiti cha faili katika cwd ya terminali    |
| `Super + Shift + M`           | Muziki (Spotify)    |
| `Super + Shift + Alt + M`           | Muziki (cliamp)    |
| `Super + Shift + /`           | Kidhibiti cha manenosiri (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Kikokotoo (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, baada ya kusakinisha)    |
| `Super + Shift + T`           | Shughuli (btop)    |
| `Super + Shift + N`           | Kihariri (Plain, au chaguo-msingi ulilochagua)  |
| `Super + Shift + C`           | Kalenda ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | Barua pepe ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Barua pepe mpya ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Programu ya ujumbe (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Programu ya ujumbe (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Programu ya ujumbe (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Kuandika (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (chapisho jipya) |
| `Super + Shift + Y`           | YouTube |

Badilisha/ongeza vifungo katika `~/.config/hypr/bindings.lua`.

## Ubao wa kunakili wa kila mahali

| Kifungo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Super + A`           | Chagua vyote katika programu zinazotumia `Ctrl + A`    |
| `Super + C`           | Nakili    |
| `Super + X`           | Kata (si katika terminali)    |
| `Super + V`           | Bandika    |
| `Super + Ctrl + V`           | Kidhibiti cha ubao wa kunakili    |

Kwa kawaida kwenye Linux, unahitaji `Ctrl + Shift + C/V` kunakili na kubandika katika terminali na `Ctrl + C/V` kufanya hivyo kila mahali pengine. Vifungo hivi vya mkato vya ubao wa kunakili vilivyounganishwa vya Omarchy hufanya kazi kila mahali.

## Kunasa

| Kifungo cha Mkato              | Kazi                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Picha ya skrini                      |
| `Super + Ctrl + Alt + C`            | Picha ya skrini (picha ileile, kwa kibodi zisizo na kifungo cha Print Screen) |
| `Super + Ctrl + C` | Menyu ya kunasa |
| `Alt + Print Screen`            | Rekodi skrini                     |
| `Super + Shift + Ctrl + Alt + C` | Rekodi skrini bila sauti, ukiruka menyu (gonga tena kusimamisha) |
| `Super + Print Screen` | Kichagua rangi |
| `Super + Ctrl + Print Screen` | Kutoa maandishi hadi ubao wa kunakili |
| `Super + Alt + [` | Fanya ufunikaji wa kamera ya wavuti kuwa mdogo zaidi wakati wa kurekodi |
| `Super + Alt + ]` | Fanya ufunikaji wa kamera ya wavuti kuwa mkubwa zaidi wakati wa kurekodi |
| `Alt + Shift + L` | Nakili URL ya sasa kutoka programu ya wavuti au kivinjari |
| `Alt + Shift + D` | Pakua video iliyo kwenye ukurasa wa sasa hadi `~/Videos` |
| `Alt + Space` | Anza/simamisha kuamuru kwa sauti (inahitaji _Setup > Defaults > Dictation_) |
| `Right Alt` | Shikilia kuamuru kwa sauti (inahitaji _Setup > Defaults > Dictation_) |

Ukiwa na rekodi za skrini, kifungo cha mkato kwanza huuliza sauti unayotaka, kisha huanza kurekodi. Gonga tena kusimamisha. Tazama [picha za skrini na kurekodi](12-screenshots-recording.md) kwa maelezo.

Chaguo zote za kunasa zinapatikana pia chini ya _Trigger > Capture_ katika menyu ya Omarchy (`Super + Space`).

## Arifa

| Kifungo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Super + ,` | Fanya kitendo kwenye arifa ya hivi punde zaidi: ifungue au bonyeza kitufe chake pekee, chagua kutoka chaguo zake, au iondoe ikiwa haina chochote  |
| `Super + Shift + ,` | Ondoa arifa zote |
| `Super + Ctrl + ,` | Dhibiti arifa kwa kibodi  |
| `Super + Alt + ,` | Ondoa arifa ya hivi punde zaidi  |
| `Super + Shift + Alt + ,` | Fungua historia ya arifa  |
| `Super + Ctrl + Alt + ,` | Geuza kunyamazisha arifa  |

## Mtindo

| Kifungo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Chagua mandhari mapya (pia `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Chagua mandharinyuma ya mandhari (pia `Super + Ctrl + Space`) |
| `Super + Backspace` | Geuza uwazi kwenye dirisha |
| `Super + Ctrl + Backspace` | Geuza uwiano wa mraba wa dirisha moja |

Picha za ziada za mandharinyuma ziko katika `~/.config/omarchy/backgrounds/<theme name>`. Zinapatikana pia kupitia _Install > Style > Background_ katika menyu ya Omarchy.

Chaguo zote za mtindo zinapatikana pia chini ya _Appearance_ katika menyu ya Omarchy (`Super + Space`).

## Vigeuzo

| Kifungo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Geuza kufunga wakati wa kutofanya kazi |
| `Super + Ctrl + Delete` | Geuza skrini ya laptopu kuwasha/kuzima |
| `Super + Ctrl + Alt + Delete` | Geuza kuakisi skrini ya laptopu |
| `Super + Shift + Space` | Geuza upau wa juu  |
| `Shift + Mute` | Badilisha hadi towe la sauti linalofuata |
| `Shift + Play` | Badilisha hadi chanzo cha midia kinachofuata |
| `Super + Shift + Backspace` | Geuza mapengo ya madirisha |
| `Super + Ctrl + Alt + F` | Geuza eneo-kazi la skrini nzima (upau wa juu + mapengo ya madirisha) |

## Vikumbusho

| Kifungo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Weka kikumbusho  |
| `Super + Ctrl + Alt + R` | Tazama vikumbusho vyote  |
| `Super + Ctrl + Shift + R` | Futa vikumbusho vyote  |

## Ilani

| Kifungo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Onyesha muda kama arifa  |
| `Super + Ctrl + Alt + B` | Onyesha betri kama arifa  |
| `Super + Ctrl + Alt + W` | Geuza hali ya hewa kama arifa  |

## Tmux

Kifungo cha kiambishi awali ni `Ctrl + Space` (`Ctrl + B` pia hufanya kazi). Unaweza kubadilisha vifungo hivi katika `~/.config/tmux/tmux.conf`.

### Paneli

| Kifungo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Prefix + v` | Gawanya paneli kando (wima) |
| `Prefix + h` | Gawanya paneli chini (mlalo) |
| `Prefix + x` | Ua paneli |
| `Prefix + z` | Geuza ukuzaji wa paneli (skrini nzima) |
| `Alt + Enter` | Gawanya paneli chini (bila kiambishi awali) |
| `Alt + Shift + Enter` | Gawanya paneli kando (bila kiambishi awali) |
| `Alt + Escape` | Ua paneli (bila kiambishi awali) |
| `Ctrl + Alt + Arrows` | Sogeza kati ya paneli |
| `Ctrl + Alt + Shift + Arrows` | Badilisha ukubwa wa paneli |

### Madirisha

| Kifungo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Prefix + c` | Dirisha jipya |
| `Prefix + k` | Ua dirisha |
| `Prefix + r` | Badilisha jina la dirisha |
| `Alt + 1-9` | Nenda hadi dirisha maalum |
| `Alt + Arrow Left/Right` | Sogeza kati ya madirisha |
| `Alt + Shift + Arrow Left/Right` | Sogeza dirisha kushoto/kulia |

### Vipindi

| Kifungo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Prefix + C` | Kipindi kipya |
| `Prefix + K` | Ua kipindi |
| `Prefix + R` | Badilisha jina la kipindi |
| `Prefix + N` | Kipindi kinachofuata |
| `Prefix + P` | Kipindi kilichotangulia |
| `Alt + Arrow Up/Down` | Sogeza kati ya vipindi |
| `Prefix + s` | Orodhesha vipindi |
| `Prefix + d` | Jitenge na kipindi |

### Hali ya kunakili (mtindo wa vi)

| Kifungo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Prefix + [` | Ingia hali ya kunakili |
| `v` | Anza uteuzi (katika hali ya kunakili) |
| `y` | Nakili uteuzi (katika hali ya kunakili) |

### Jumla

| Kifungo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Prefix + q` | Pakia upya usanidi |
| `Prefix + ?` | Onyesha vifungo vya Tmux |
| `Prefix + :` | Kidokezo cha amri |

### Vitendakazi vya mpangilio wa Tmux

Vitendakazi hivi lazima viendeshwe ndani ya kipindi cha Tmux.

| Amri | Kazi |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Unda mpangilio wa msanidi na kihariri, AI, na terminali |
| `tdlm <ai> [<second_ai>]` | Unda mpangilio wa msanidi kwa kila saraka ndogo |
| `tsl <count> <command>` | Unda mpangilio wa makundi wa paneli nyingi |

## Ghostty Terminal

Terminali ya Ghostty husakinishwa kwa kutumia _Install > Terminal_ kupitia menyu ya Omarchy.

| Kifungo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Mgawanyiko mpya chini |
| `Ctrl + Shift + O` | Mgawanyiko mpya kando |
| `Ctrl + Alt + Arrows` | Sogeza kati ya migawanyiko |
| `Super + Ctrl + Shift + Arrows` | Badilisha ukubwa wa mgawanyiko kwa mistari 10 |
| `Super + Ctrl + Shift + Alt + Arrows` | Badilisha ukubwa wa mgawanyiko kwa mistari 100 |
| `Ctrl + Shift + T` | Kichupo kipya  |
| `Ctrl + Shift + Arrows` | Sogeza kati ya vichupo |
| `Alt + Numbers` | Nenda hadi kichupo maalum |
| `Shift + Pg Up/Down` | Sogeza historia |
| `Ctrl + Left mouse` | Fungua kiungo katika kivinjari |

## Kidhibiti cha Faili

| Kifungo cha Mkato              | Kazi                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Nenda kwenye njia                     |
| `Space`               | Hakiki faili (mishale hupitia) |
| `Alt + Up`       | Nenda juu hadi folda kuu        |

## Neovim (w/ lazyvim)

### Kuabiri

| Kifungo cha Mkato                   | Kazi                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Onyesha chaguo za amri            |
| `Space Space`              | Fungua faili kupitia utafutaji usio mkali      |
| `Space E`                  | Geuza upau wa kando                  |
| `Space G G`                | Onyesha vidhibiti vya git               |
| `Space S G`                | Tafuta maudhui ya faili             |
| `Ctrl + W W`               | Ruka kati ya upau wa kando na kihariri |
| `Ctrl + Left/right arrow`  | Badilisha ukubwa wa upau wa kando          |
| `Shift + H`                      | Nenda kwenye kichupo cha faili cha kushoto             |
| `Shift + L`                      | Nenda kwenye kichupo cha faili cha kulia            |
| `Space B D`                | Funga kichupo cha faili                  |

### Ukiwa kwenye upau wa kando

| Kifungo cha Mkato                   | Kazi                        |
| ------------------------ | ------------------------------- |
| `A`                        | Ongeza faili mpya katika saraka kuu      |
| `Shift + A`                | Ongeza saraka ndogo mpya katika saraka kuu    |
| `D`                        | Futa faili/saraka iliyoangaziwa     |
| `M`                        | Sogeza faili/saraka iliyoangaziwa       |
| `R`                        | Badilisha jina la faili/saraka iliyoangaziwa     |
| `?`                        | Onyesha msaada kwa amri zote      |

[Tazama vifungo vyote vya mkato vya Neovim vilivyosanidiwa na LazyVim](https://www.lazyvim.org/keymaps).

## Emoji za Haraka

Unaweza kutumia `Super + Ctrl + E` kuonyesha kichagua emoji kamili kitakachoweka uteuzi kwenye ubao wa kunakili au unaweza kutumia chaguo hizi za ufikiaji wa haraka.

| Kifungo cha Mkato       | EM | Kidokezo       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | tabasamu      |
| `Shift + CapsLock M C` | 😂 | kilio        |
| `Shift + CapsLock M L` | 😍 | upendo       |
| `Shift + CapsLock M V` | ✌️ | ushindi    |
| `Shift + CapsLock M H` | ❤️ | moyo      |
| `Shift + CapsLock M Y` | 👍 | ndiyo        |
| `Shift + CapsLock M N` | 👎 | hapana         |
| `Shift + CapsLock M F` | 🖕 | tusi       |
| `Shift + CapsLock M W` | 🤞 | tumaini       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | busu       |
| `Shift + CapsLock M E` | 🙄 | zungusha macho    |
| `Shift + CapsLock M I` | 😉 | konyeza       |
| `Shift + CapsLock M P` | 🙏 | omba |
| `Shift + CapsLock M D` | 🤤 | mate      |
| `Shift + CapsLock M M` | 💰 | pesa      |
| `Shift + CapsLock M X` | 🎉 | sherehe |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | toast      |
| `Shift + CapsLock M O` |👌 | sawa |
| `Shift + CapsLock M G` |👋 | salamu |
| `Shift + CapsLock M A` |💪 | mkono |
| `Shift + CapsLock M B` |🤯 | kulipuka |

## Ukamilishaji wa Haraka

| Kifungo cha Mkato       | Ukamilishaji       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Jina lako (kama lilivyoingizwa wakati wa usanidi)  |
| `Shift + CapsLock Space E` | Barua pepe yako (kama ilivyoingizwa wakati wa usanidi)  |

Unaweza kuongeza zaidi yako mwenyewe kwa kuhariri `~/.XCompose`, kisha endesha `omarchy restart xcompose` katika terminali ili mabadiliko yachukuliwe.
