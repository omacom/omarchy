# Vifunguo vya Mkato

Unaweza kuona vifunguo vikuu vyote vya kibodi kwa `Super + K` (vifunguo vya Tmux kwa `Super + Alt + K` na vifunguo vya Herdr kwa `Super + Ctrl + K`).

## Jinsi vifunguo vya mkato vilivyopangwa

Kila kifunguo cha mkato kinakaa kwenye tabaka moja, iliyowekwa na virekebishaji vyake, na kila tabaka ina kazi moja. Hilo ndilo linalozuia vifunguo vya mkato kuchanganyikana, na inamaanisha kwa kawaida unaweza kukisia kitu kinaishi wapi.

| Tabaka | Kinachoishi hapo | Mifano |
| --- | --- | --- |
| `Super + key` | Mfumo: madirisha, nafasi za kazi, mipangilio, na menyu kuu | `Super + Space` menyu ya Omarchy, `Super + W` funga dirisha, `Super + F` skrini kamili |
| `Super + Shift + key` | Programu | `Super + Shift + B` kivinjari, `Super + Shift + E` barua pepe, `Super + Shift + N` kihariri |
| `Super + Ctrl + key` | Paneli na menyu za mfumo | `Super + Ctrl + A` sauti, `Super + Ctrl + N` mtandao, `Super + Ctrl + C` menyu ya kukamata |
| `Super + Ctrl + Alt + key` | Vitendo vya haraka na taarifa | `Super + Ctrl + Alt + T` onyesha wakati, `Super + Ctrl + Alt + B` betri, `Super + Ctrl + Alt + C` picha ya skrini |

Kuongeza `Alt` kwenye kifunguo cha mkato hukupa lahaja ya kitu kilekile, kamwe si kitu kisichohusiana:

- `Super + Shift + B` hufungua kivinjari; `Super + Shift + Alt + B` hufungua dirisha la faragha
- `Super + Shift + E` hufungua barua pepe; `Super + Shift + Alt + E` huanzisha mpya
- `Super + F` huenda skrini kamili; `Super + Alt + F` huenda upana kamili
- `Super + Ctrl + C` hufungua menyu ya kukamata; `Super + Ctrl + Alt + C` huruka menyu na kuchukua picha ya skrini

Unapoongeza kifunguo cha mkato:

1. Chagua tabaka kutokana na kile kinachofanya, kisha chagua kifunguo.
2. Usisogeze kifunguo cha mkato kilichopo ili kupata nafasi. Tafuta kifunguo kilicho wazi kwenye tabaka sahihi.
3. Tumia `Alt` tu kwa lahaja ya kifunguo cha mkato kisicho nayo.

Vifunguo vichache vya mkato huvunja sheria hizi kwa sababu ni rahisi kutumia. `Shift` pamoja na mshale au `Tab` husogeza au hubadilisha mwelekeo badala ya kufungua programu, na `Print`, vifunguo vya media, `Alt + Tab`, na `Ctrl + Alt + Del` hufanya kazi jinsi zinavyofanya kazi kila mahali pengine. Ni vighairi, si mifumo ya kuiga.

Ikiwa chaguo-msingi halikufai (tuseme unataka `Super + Shift + S` kwa picha za skrini kama kwenye Windows), libadilishe katika `~/.config/hypr/bindings.lua`.

## Kuabiri

| Kifunguo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Super + Space`           | Menyu ya Omarchy (programu na kila kitu kingine)    |
| `Super + Alt + Space` | Gridi ya programu |
| `Super + Escape` | Menyu ya mfumo (sitisha, anzisha upya, n.k.)  |
| `Super + Ctrl + L` | Funga kompyuta |
| `Super + W` or `Super + Q` | Funga dirisha             |
| `Ctrl + Alt + Del` | Funga madirisha yote |
| `Super + K` | Onyesha vifunguo vyote vya mkato |
| `Super + Alt + K` | Onyesha vifunguo vya mkato vya tmux |
| `Super + Ctrl + K` | Onyesha vifunguo vya mkato vya herdr |
| `Super + M` | Punguza dirisha hadi kwenye doki |
| `Super + T`               | Geuza dirisha kati ya vigae/kuelea             |
| `Super + J` | Geuza nafasi ya dirisha (mlalo/wima) |
| `Super + O`               | Geuza dirisha linalochomoza kuwa linaloganda na kuelea |
| `Super + L`               | Zunguka kupitia mipangilio ya dwindle, inayoelea, na inayoviringa |
| `Super + Alt + L`         | Zunguka kupitia mipangilio kinyume chake |
| `Super + F`                 | Nenda skrini kamili              |
| `Super + Alt + F`                 | Nenda upana kamili              |
| `Super + Ctrl + F`                 | Nenda skrini kamili ndani ya dirisha              |
| `Super + 1…9/0`         | Ruka hadi nafasi maalum ya kazi (0 ni 10) kwenye monita iliyolengwa |
| `Super + Tab` | Ruka hadi nafasi inayofuata ya kazi kwenye monita iliyolengwa |
| `Super + Shift + Tab` | Ruka hadi nafasi ya kazi iliyotangulia kwenye monita iliyolengwa |
| `Super + Ctrl + Tab` | Ruka hadi nafasi ya kazi ya awali kwenye monita iliyolengwa |
| `Super + Shift + 1…9/0` | Sogeza dirisha hadi nafasi ya kazi kwenye monita iliyolengwa |
| `Super + Shift + Alt + 1…9/0` | Sogeza dirisha hadi nafasi ya kazi kwenye monita iliyolengwa bila kufuata |
| `Super + S` | Geuza scratchpad kamili |
| `Super + Alt + S` | Sogeza dirisha hadi scratchpad kamili |
| `Super + the key above Tab` (kifunguo cha grave kwenye mipangilio ya Marekani) | Geuza konsoli ya Quake |
| `Super + Shift + the key above Tab` (kifunguo cha grave kwenye mipangilio ya Marekani) | Sogeza dirisha hadi konsoli ya Quake |
| `Super + Shift + Ctrl + Arrows` | Sogeza dirisha hadi monita iliyo upande huo |
| `Super + Shift + Alt + Arrows` | Sogeza nafasi ya kazi hadi monita iliyo upande huo |
| `Super + Arrow`  | Sogeza mwelekeo hadi dirisha lililo upande wa mshale, ukivuka hadi monita iliyo upande huo kwenye ukingo wa skrini |
| `Super + Shift + Arrow`  | Badilishana dirisha na jingine lililo upande wa mshale, ikiwa ni pamoja na lililo kwenye monita iliyo upande huo |
| `Super + Minus` | Panua dirisha kushoto |
| `Super + Equal` | Punguza dirisha kushoto |
| `Super + Shift + Minus` | Punguza dirisha juu |
| `Super + Shift + Equal` | Panua dirisha chini |
| `Super + Alt + Minus/Equal` | Ubadilishaji ukubwa uleule kwa hatua ndogo zaidi |
| `Super + Ctrl + Minus/Equal` | Ubadilishaji ukubwa uleule kwa hatua kubwa zaidi |
| `Super + Alt + Home` | Hifadhi upana wa dirisha |
| `Super + Home` | Rejesha upana wa dirisha uliohifadhiwa |
| `Super + Left Mouse` | Buruta dirisha huku na kule |
| `Super + Right Mouse` | Badilisha ukubwa wa dirisha |
| `Super + Scroll Wheel` | Virinja kupitia nafasi za kazi kwenye monita iliyolengwa |
| `Super + G`               | Geuza uunganishaji wa dirisha katika kikundi      |
| `Super + Alt + G`               | Toa dirisha kutoka kwenye kikundi      |
| `Super + Alt + Tab`               | Zunguka kati ya madirisha katika kikundi      |
| `Super + Alt + Shift + Tab`               | Zunguka kinyume kati ya madirisha katika kikundi      |
| `Super + Alt + Scroll Wheel` | Zunguka kati ya madirisha katika kikundi |
| `Super + Alt + 1/2/3/4/5`               | Ruka hadi dirisha maalum katika kikundi      |
| `Super + Alt + Arrow`  | Sogeza dirisha hadi kwenye kikundi upande wa mshale, ikiwa ni pamoja na lililo kwenye monita iliyo upande huo |
| `Super + Ctrl + Left/Right`  | Sogeza kati ya madirisha ndani ya kikundi cha vigae |
| `Super + Ctrl + Z` | Kuza skrini (rudia kwa ukuzaji zaidi) |
| `Super + Ctrl + Alt + Z` | Ondoa ukuzaji wote kutoka kwenye skrini |
| `Super + /` | Songa mbele kupitia chaguo za ukuzaji wa monita |
| `Super + Alt + /` | Songa nyuma kupitia chaguo za ukuzaji wa monita |
| `Alt + Tab` | Zunguka mbele kupitia madirisha kwenye nafasi ya kazi inayotumika |
| `Alt + Shift + Tab` | Zunguka nyuma kupitia madirisha kwenye nafasi ya kazi inayotumika |
| `Ctrl + Alt + Tab`| Zungusha mwelekeo mbele kupitia monita |
| `Ctrl + Alt + Shift + Tab`| Zungusha mwelekeo nyuma kupitia monita |
| `Super + I` | Badilisha lugha ya ingizo (ukiwa na mpangilio au mbinu ya ingizo zaidi ya moja) |
| `Super + Shift + I` | Badilisha lugha ya ingizo kurudi nyuma |

Kwenye padi ya kugusa, ishara za vidole vitatu na vinne hubadilisha nafasi za kazi, husogeza madirisha, na hufungua menyu na konsoli ya Quake; tazama [kibodi, kipanya, na padi ya kugusa](34-keyboard-mouse-trackpad.md) kwa ishara hizo.

Kubadilisha ukubwa hutumia vifunguo viwili vilivyo kulia mwa 0, chochote kibodi yako inachapisha juu yake: `-` na `=` kwenye kibodi za Marekani, `+` na `´` kwenye za Kidenmaki na Kiswidi, `+` na `\` kwenye za Kinorwe, `ß` na `´` kwenye za Kijerumani, `'` na `¡` kwenye za Kihispania, na `-` na `^` kwenye za Kijapani (JIS). `Super + K` huviordhesha kama kibodi yako inavyovichapisha. Kwenye JIS, `Super + ^` ni `Super + Equal`, huku `Super + Shift + -` (ambayo huandika `=`) ni `Super + Shift + Minus`. Ukuzaji wa monita na meneja wa nywila hutumia `/`; kwenye mipangilio inayoandika `/` tu kwa Shift, kama mipangilio mingi ya Ulaya inavyofanya, hutumia kifunguo kilicho kushoto mwa Shift ya kulia badala yake (`-` kwenye Kidenmaki na Kijerumani).

## Vidhibiti vya mfumo

| Kifunguo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Paneli ya sauti    |
| `Super + Ctrl + B`           | Paneli ya Bluetooth    |
| `Super + Ctrl + N`           | Paneli ya Wi-Fi/mtandao    |
| `Super + Ctrl + D`           | Paneli ya onyesho    |
| `Super + Ctrl + P`           | Paneli ya nishati    |
| `Super + Ctrl + X`           | Paneli ya Agents    |
| `Super + Ctrl + Alt + D`           | Paneli ya kalenda    |
| `Super + Ctrl + Alt + E`           | Paneli ya saa za dunia    |
| `Super + Ctrl + 1-9`           | Geuza paneli ya upau kulingana na nafasi    |
| `Super + Ctrl + S` | Menyu ya kushiriki (kupitia LocalSend) |
| `Super + Ctrl + C` | Vidhibiti vya kukamata (picha ya skrini/-kurekodi/kichaguzi) |
| `Super + Ctrl + O` | Geuza menyu |
| `Super + Ctrl + H` | Menyu ya maunzi |
| `Super + Ctrl + E` | Kichaguzi cha emoji |
| `Super + Ctrl + .` | Badilisha umbizo la media |
| `Super + Shift + Ctrl + A` | Anzisha agent wako chaguo-msingi |
| `Power` key | Menyu ya mfumo |
| `Super + Shift + Copilot` key | Menyu ya Omarchy |

## Marekebisho

| Kifunguo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Mwangaza wa juu kabisa wa skrini |
| `Shift + Brightness Down` | Mwangaza wa chini kabisa wa skrini |
| `Alt + Brightness Up/Down` | Mabadiliko sahihi ya mwangaza ya 1% |
| `Alt + Volume Up/Down` | Mabadiliko sahihi ya sauti ya 1% |
| `Keyboard Brightness Up/Down` | Mwanga wa nyuma wa kibodi uwe mkali zaidi/mdogo zaidi |
| `Keyboard Backlight` | Zunguka viwango vya mwanga wa nyuma wa kibodi |
| `Ctrl + Brightness Up/Down` | Mwanga wa nyuma wa kibodi uwe mkali zaidi/mdogo zaidi, kwenye kibodi zisizo na vifunguo vyao wenyewe |
| `Mic Mute` | Nyamazisha maikrofoni |
| `Shift + Mute` | Badilisha pato la sauti |
| `Touchpad Toggle` | Washa au zima padi ya kugusa |
| `Display` key | Zunguka mpangilio wa nafasi ya kazi |
| `Alt + Play` | Wimbo unaofuata |
| `Alt + Shift + Play` | Wimbo uliotangulia |

## Kufungua programu

| Kifunguo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Terminal ya Tmux |
| `Super + Ctrl + Return` | Herdr (meneja wa agent) |
| `Super + Shift + Return` or `Super + Shift + B`  | Kivinjari    |
| `Super + Shift + Alt + B`           | Kivinjari (faragha/incognito)    |
| `Super + Shift + F`           | Meneja wa faili    |
| `Super + Shift + Alt + F`           | Meneja wa faili katika cwd ya terminal    |
| `Super + Shift + M`           | Muziki (Spotify)    |
| `Super + Shift + Alt + M`           | Muziki (cliamp)    |
| `Super + Shift + /`           | Meneja wa nywila (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Kikokotoo (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, baada ya kusakinishwa)    |
| `Super + Shift + T`           | Shughuli (btop)    |
| `Super + Shift + N`           | Kihariri (Plain, au chaguo-msingi ulilochagua)  |
| `Super + Shift + C`           | Kalenda ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | Barua pepe ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Barua pepe mpya ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Ujumbe (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Ujumbe (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Ujumbe (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Kuandika (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (chapisho jipya) |
| `Super + Shift + Y`           | YouTube |

Badilisha/ongeza vifunguo katika `~/.config/hypr/bindings.lua`.

## Ubao wa kunakilia wa jumla

| Kifunguo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Super + A`           | Chagua vyote katika programu zinazotumia `Ctrl + A`    |
| `Super + C`           | Nakili    |
| `Super + X`           | Kata (si katika terminal)    |
| `Super + V`           | Bandika    |
| `Super + Ctrl + V`           | Meneja wa ubao wa kunakilia    |

Kwa kawaida kwenye Linux, unahitaji `Ctrl + Shift + C/V` kunakili-na-kubandika katika terminal na `Ctrl + C/V` kufanya hivyo kila mahali pengine. Vifunguo hivi vya mkato vya ubao wa kunakilia vilivyounganishwa vya Omarchy hufanya kazi kila mahali.

## Kukamata

| Kifunguo cha Mkato              | Kazi                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Picha ya skrini                      |
| `Super + Ctrl + Alt + C`            | Picha ya skrini (picha ileile, kwa kibodi zisizo na kifunguo cha Print Screen) |
| `Super + Ctrl + C` | Menyu ya kukamata |
| `Alt + Print Screen`            | Rekodi ya skrini                     |
| `Super + Shift + Ctrl + Alt + C` | Rekodi ya skrini bila sauti, ukiruka menyu (bonyeza tena kusitisha) |
| `Super + Print Screen` | Kichaguzi cha rangi |
| `Super + Ctrl + Print Screen` | Kutoa maandishi hadi kwenye ubao wa kunakilia |
| `Super + Alt + [` | Fanya wekeleo la kamera ya wavuti kuwa dogo zaidi wakati wa kurekodi |
| `Super + Alt + ]` | Fanya wekeleo la kamera ya wavuti kuwa kubwa zaidi wakati wa kurekodi |
| `Alt + Shift + L` | Nakili URL ya sasa kutoka kwenye programu ya wavuti au kivinjari |
| `Alt + Shift + D` | Pakua video iliyo kwenye ukurasa wa sasa hadi `~/Videos` |
| `Alt + Space` | Anzisha/sitisha uandikaji kwa sauti (inahitaji _Setup > Defaults > Dictation_) |
| `Right Alt` | Shikilia ili kuandika kwa sauti (inahitaji _Setup > Defaults > Dictation_) |

Ukirekodi skrini, kifunguo cha mkato kwanza huuliza sauti unayotaka, kisha huanza kurekodi. Bonyeza tena kusitisha. Tazama [picha za skrini na kurekodi](12-screenshots-recording.md) kwa maelezo.

Chaguo zote za kukamata pia zinapatikana chini ya _Trigger > Capture_ katika menyu ya Omarchy (`Super + Space`).

## Arifa

| Kifunguo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Super + ,` | Tenda kwenye arifa ya hivi karibuni zaidi: ifungue au bonyeza kitufe chake pekee, chagua kutoka kwenye chaguo zake, au iondoe isipokuwa na chochote  |
| `Super + Shift + ,` | Ondoa arifa zote |
| `Super + Ctrl + ,` | Dhibiti arifa kwa kibodi  |
| `Super + Alt + ,` | Ondoa arifa ya hivi karibuni zaidi  |
| `Super + Shift + Alt + ,` | Fungua historia ya arifa  |
| `Super + Ctrl + Alt + ,` | Geuza kunyamazisha arifa  |

## Mtindo

| Kifunguo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Chagua mandhari mpya (pia `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Chagua mandharinyuma ya mandhari (pia `Super + Ctrl + Space`) |
| `Super + Backspace` | Geuza uwazi kwenye dirisha |
| `Super + Ctrl + Backspace` | Geuza uwiano wa mraba wa dirisha moja |

Picha za ziada za mandharinyuma ziko katika `~/.config/omarchy/backgrounds/<theme name>`. Pia zinapatikana kupitia _Install > Style > Background_ katika menyu ya Omarchy.

Chaguo zote za mtindo pia zinapatikana chini ya _Appearance_ katika menyu ya Omarchy (`Super + Space`).

## Vigeuzo

| Kifunguo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Geuza kufunga wakati wa kutofanya kazi |
| `Super + Ctrl + Delete` | Geuza onyesho la laptop kuwasha/kuzima |
| `Super + Ctrl + Alt + Delete` | Geuza uakisi wa onyesho la laptop |
| `Super + Shift + Space` | Geuza upau wa juu  |
| `Shift + Mute` | Badilisha hadi pato linalofuata la sauti |
| `Shift + Play` | Badilisha hadi chanzo kinachofuata cha media |
| `Super + Shift + Backspace` | Geuza mapengo ya madirisha |
| `Super + Ctrl + Alt + F` | Geuza eneo-kazi la skrini kamili (upau wa juu + mapengo ya madirisha) |

## Vikumbusho

| Kifunguo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Weka kikumbusho  |
| `Super + Ctrl + Alt + R` | Tazama vikumbusho vyote  |
| `Super + Ctrl + Shift + R` | Futa vikumbusho vyote  |

## Taarifa

| Kifunguo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Onyesha wakati kama arifa  |
| `Super + Ctrl + Alt + B` | Onyesha betri kama arifa  |
| `Super + Ctrl + Alt + W` | Geuza hali ya hewa kama arifa  |

## Tmux

Kifunguo cha kiambishi awali ni `Ctrl + Space` (`Ctrl + B` pia hufanya kazi). Unaweza kubadilisha vifunguo hivi katika `~/.config/tmux/tmux.conf`.

### Pane

| Kifunguo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Prefix + v` | Gawanya pane kando (wima) |
| `Prefix + h` | Gawanya pane chini (mlalo) |
| `Prefix + x` | Ua pane |
| `Prefix + z` | Geuza ukuzaji wa pane (skrini kamili) |
| `Alt + Enter` | Gawanya pane chini (bila kiambishi awali) |
| `Alt + Shift + Enter` | Gawanya pane kando (bila kiambishi awali) |
| `Alt + Escape` | Ua pane (bila kiambishi awali) |
| `Ctrl + Alt + Arrows` | Sogeza kati ya pane |
| `Ctrl + Alt + Shift + Arrows` | Badilisha ukubwa wa pane |

### Madirisha

| Kifunguo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Prefix + c` | Dirisha jipya |
| `Prefix + k` | Ua dirisha |
| `Prefix + r` | Badilisha jina la dirisha |
| `Alt + 1-9` | Nenda kwenye dirisha maalum |
| `Alt + Arrow Left/Right` | Sogeza kati ya madirisha |
| `Alt + Shift + Arrow Left/Right` | Sogeza dirisha kushoto/kulia |

### Vipindi

| Kifunguo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Prefix + C` | Kipindi kipya |
| `Prefix + K` | Ua kipindi |
| `Prefix + R` | Badilisha jina la kipindi |
| `Prefix + N` | Kipindi kinachofuata |
| `Prefix + P` | Kipindi kilichotangulia |
| `Alt + Arrow Up/Down` | Sogeza kati ya vipindi |
| `Prefix + s` | Orodhesha vipindi |
| `Prefix + d` | Jitenge na kipindi |

### Hali ya kunakili (vi-style)

| Kifunguo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Prefix + [` | Ingia hali ya kunakili |
| `v` | Anza uteuzi (katika hali ya kunakili) |
| `y` | Nakili uteuzi (katika hali ya kunakili) |

### Kwa ujumla

| Kifunguo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Prefix + q` | Pakia upya usanidi |
| `Prefix + ?` | Onyesha vifunguo vya Tmux |
| `Prefix + :` | Kidokezo cha amri |

### Vitendakazi vya mpangilio wa Tmux

Vitendakazi hivi lazima viendeshwe ndani ya kipindi cha Tmux.

| Amri | Kazi |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Unda mpangilio wa msanidi na kihariri, AI, na terminal |
| `tdlm <ai> [<second_ai>]` | Unda mpangilio wa msanidi kwa kila saraka ndogo |
| `tsl <count> <command>` | Unda mpangilio wa swarm wenye pane nyingi |

## Ghostty Terminal

Terminal ya Ghostty husakinishwa kwa kutumia _Install > Terminal_ kupitia menyu ya Omarchy.

| Kifunguo cha Mkato                  | Kazi              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Mgawanyiko mpya chini |
| `Ctrl + Shift + O` | Mgawanyiko mpya kando |
| `Ctrl + Alt + Arrows` | Sogeza kati ya migawanyiko |
| `Super + Ctrl + Shift + Arrows` | Badilisha ukubwa wa mgawanyiko kwa mistari 10 |
| `Super + Ctrl + Shift + Alt + Arrows` | Badilisha ukubwa wa mgawanyiko kwa mistari 100 |
| `Ctrl + Shift + T` | Kichupo kipya  |
| `Ctrl + Shift + Arrows` | Sogeza kati ya vichupo |
| `Alt + Numbers` | Nenda kwenye kichupo maalum |
| `Shift + Pg Up/Down` | Virinja historia |
| `Ctrl + Left mouse` | Fungua kiungo katika kivinjari |

## Meneja wa Faili

| Kifunguo cha Mkato              | Kazi                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Nenda kwenye njia                     |
| `Space`               | Hakiki faili (mishale hupita) |
| `Alt + Up`       | Nenda juu hadi folda mzazi        |

## Neovim (na lazyvim)

### Kuabiri

| Kifunguo cha Mkato                   | Kazi                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Onyesha chaguo za amri            |
| `Space Space`              | Fungua faili kupitia utafutaji wa fuzzy      |
| `Space E`                  | Geuza upau wa kando                  |
| `Space G G`                | Onyesha vidhibiti vya git               |
| `Space S G`                | Tafuta maudhui ya faili             |
| `Ctrl + W W`               | Ruka kati ya upau wa kando na kihariri |
| `Ctrl + Left/right arrow`  | Badilisha ukubwa wa upau wa kando          |
| `Shift + H`                      | Nenda kwenye kichupo cha faili cha kushoto             |
| `Shift + L`                      | Nenda kwenye kichupo cha faili cha kulia            |
| `Space B D`                | Funga kichupo cha faili                  |

### Ukiwa kwenye upau wa kando

| Kifunguo cha Mkato                   | Kazi                        |
| ------------------------ | ------------------------------- |
| `A`                        | Ongeza faili mpya katika saraka mzazi      |
| `Shift + A`                | Ongeza saraka ndogo mpya katika saraka mzazi    |
| `D`                        | Futa faili/saraka iliyoangaziwa     |
| `M`                        | Sogeza faili/saraka iliyoangaziwa       |
| `R`                        | Badilisha jina la faili/saraka iliyoangaziwa     |
| `?`                        | Onyesha usaidizi kwa amri zote      |

[Tazama vifunguo vyote vya mkato vya Neovim vilivyosanidiwa na LazyVim](https://www.lazyvim.org/keymaps).

## Emoji za Haraka

Unaweza kutumia `Super + Ctrl + E` kuonyesha kichaguzi kamili cha emoji ambacho kitaweka uteuzi kwenye ubao wa kunakilia au unaweza kutumia chaguo hizi za ufikiaji wa haraka.

| Kifunguo cha Mkato       | EM | Kidokezo       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | tabasamu      |
| `Shift + CapsLock M C` | 😂 | kulia        |
| `Shift + CapsLock M L` | 😍 | upendo       |
| `Shift + CapsLock M V` | ✌️ | ushindi    |
| `Shift + CapsLock M H` | ❤️ | moyo      |
| `Shift + CapsLock M Y` | 👍 | ndiyo        |
| `Shift + CapsLock M N` | 👎 | hapana         |
| `Shift + CapsLock M F` | 🖕 | tusi       |
| `Shift + CapsLock M W` | 🤞 | matumaini       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | busu       |
| `Shift + CapsLock M E` | 🙄 | kuzungusha macho    |
| `Shift + CapsLock M I` | 😉 | kukonyeza       |
| `Shift + CapsLock M P` | 🙏 | kuomba |
| `Shift + CapsLock M D` | 🤤 | kudondosha mate      |
| `Shift + CapsLock M M` | 💰 | pesa      |
| `Shift + CapsLock M X` | 🎉 | sherehe |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | toast      |
| `Shift + CapsLock M O` |👌 | sawa |
| `Shift + CapsLock M G` |👋 | salamu |
| `Shift + CapsLock M A` |💪 | mkono |
| `Shift + CapsLock M B` |🤯 | kulipuka akili |

## Ukamilishaji wa Haraka

| Kifunguo cha Mkato       | Ukamilishaji       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (dash ndefu)   |
| `Shift + CapsLock Space N` | Jina lako (kama lilivyoingizwa wakati wa usanidi)  |
| `Shift + CapsLock Space E` | Barua pepe yako (kama ilivyoingizwa wakati wa usanidi)  |

Unaweza kuongeza zaidi yako mwenyewe kwa kuhariri `~/.XCompose`, kisha kuendesha `omarchy restart xcompose` katika terminal ili mabadiliko yakubaliwe.
