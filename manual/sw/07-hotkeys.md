# Mikato ya Kibodi

Unaweza kuona vifunganishi vyote vikuu vya kibodi kwa `Super + K` (vifunganishi vya Tmux kwa `Super + Alt + K` na vifunganishi vya Herdr kwa `Super + Ctrl + K`).

## Jinsi mikato ya kibodi ilivyopangwa

Kila mkato wa kibodi umekaa kwenye safu, inayowekwa na virekebishaji vyake, na kila safu ina kazi moja. Hilo ndilo linalozuia mikato ya kibodi kuchanganyikana, na linamaanisha kwa kawaida unaweza kukisia kitu kiko wapi.

| Safu | Kinachoishi hapo | Mifano |
| --- | --- | --- |
| `Super + key` | Mfumo: madirisha, nafasi za kazi, mipangilio, na menyu kuu | `Super + Space` menyu ya Omarchy, `Super + W` funga dirisha, `Super + F` skrini nzima |
| `Super + Shift + key` | Programu | `Super + Shift + B` kivinjari, `Super + Shift + E` barua pepe, `Super + Shift + N` kihariri |
| `Super + Ctrl + key` | Paneli na menyu za mfumo | `Super + Ctrl + A` sauti, `Super + Ctrl + N` mtandao, `Super + Ctrl + C` menyu ya kunasa |
| `Super + Ctrl + Alt + key` | Vitendo vya haraka na taarifa | `Super + Ctrl + Alt + T` onyesha saa, `Super + Ctrl + Alt + B` betri, `Super + Ctrl + Alt + C` picha ya skrini |

Kuongeza `Alt` kwenye mkato wa kibodi hukupa lahaja ya kitu kilekile, kamwe si kitu kisichohusiana:

- `Super + Shift + B` hufungua kivinjari; `Super + Shift + Alt + B` hufungua dirisha la faragha
- `Super + Shift + E` hufungua barua pepe; `Super + Shift + Alt + E` huanzisha mpya
- `Super + F` huenda skrini nzima; `Super + Alt + F` huenda upana mzima
- `Super + Ctrl + C` hufungua menyu ya kunasa; `Super + Ctrl + Alt + C` huruka menyu na kuchukua picha ya skrini

Wakati wa kuongeza mkato wa kibodi:

1. Chagua safu kutokana na inachofanya, kisha chagua kitufe.
2. Usisogeze mkato uliopo ili kupata nafasi. Tafuta kitufe kisichotumika kwenye safu sahihi.
3. Tumia `Alt` pekee kwa lahaja ya mkato usio nayo.

Baadhi ya mikato ya kibodi huvunja sheria hizi kwa sababu ni rahisi. `Shift` pamoja na mshale au `Tab` husogeza au hubadilisha mwelekeo badala ya kufungua programu, na `Print`, vitufe vya media, `Alt + Tab`, na `Ctrl + Alt + Del` hufanya kazi kama zinavyofanya kwingineko kote. Ni vighairi, si mifumo ya kunakili.

Ikiwa chaguo-msingi halikufai (tuseme unataka `Super + Shift + S` kwa picha za skrini kama kwenye Windows), libadilishe upya katika `~/.config/hypr/bindings.lua`.

## Urambazaji

| Mkato | Kazi |
| ----------------------- | --------------------- |
| `Super + Space` | Menyu ya Omarchy (programu na kila kitu kingine) |
| `Super + Alt + Space` | Gridi ya programu |
| `Super + Escape` | Menyu ya mfumo (kusimamisha, kuwasha upya, n.k.) |
| `Super + Ctrl + L` | Funga kompyuta |
| `Super + W` or `Super + Q` | Funga dirisha |
| `Ctrl + Alt + Del` | Funga madirisha yote |
| `Super + K` | Onyesha mikato yote ya kibodi |
| `Super + Alt + K` | Onyesha mikato ya kibodi ya tmux |
| `Super + Ctrl + K` | Onyesha mikato ya kibodi ya herdr |
| `Super + M` | Punguza dirisha hadi kwenye doki |
| `Super + T` | Geuza dirisha kati ya hali ya vigae/kuelea |
| `Super + J` | Geuza nafasi ya dirisha (mlalo/wima) |
| `Super + O` | Geuza uwekaji wa dirisha kuwa wa kunata na kuelea |
| `Super + L` | Zunguka kupitia mipangilio ya dwindle, floating, na scrolling |
| `Super + Alt + L` | Zunguka kupitia mipangilio kinyume chake |
| `Super + F` | Nenda skrini nzima |
| `Super + Alt + F` | Nenda upana mzima |
| `Super + Ctrl + F` | Nenda skrini nzima ndani ya dirisha |
| `Super + 1…9/0` | Ruka hadi nafasi maalum ya kazi (0 ni 10) kwenye kifuatiliaji kilicholengwa |
| `Super + Tab` | Ruka hadi nafasi inayofuata ya kazi kwenye kifuatiliaji kilicholengwa |
| `Super + Shift + Tab` | Ruka hadi nafasi iliyotangulia ya kazi kwenye kifuatiliaji kilicholengwa |
| `Super + Ctrl + Tab` | Ruka hadi nafasi ya awali ya kazi kwenye kifuatiliaji kilicholengwa |
| `Super + Shift + 1…9/0` | Sogeza dirisha hadi nafasi ya kazi kwenye kifuatiliaji kilicholengwa |
| `Super + Shift + Alt + 1…9/0` | Sogeza dirisha hadi nafasi ya kazi kwenye kifuatiliaji kilicholengwa bila kulifuata |
| `Super + S` | Geuza scratchpad nzima |
| `Super + Alt + S` | Sogeza dirisha hadi scratchpad nzima |
| `Super + the key above Tab` (grave on US layouts) | Geuza konsoli ya Quake |
| `Super + Shift + the key above Tab` (grave on US layouts) | Sogeza dirisha hadi konsoli ya Quake |
| `Super + Shift + Ctrl + Arrows` | Sogeza dirisha hadi kifuatiliaji kilicho upande huo |
| `Super + Shift + Alt + Arrows` | Sogeza nafasi ya kazi hadi kifuatiliaji kilicho upande huo |
| `Super + Arrow` | Sogeza lengo hadi dirisha lililo upande wa mshale, ukivuka hadi kifuatiliaji kilicho upande huo kwenye ukingo wa skrini |
| `Super + Shift + Arrow` | Badilishana dirisha na jingine lililo upande wa mshale, ikijumuisha lililo kwenye kifuatiliaji kilicho upande huo |
| `Super + Minus` | Panua dirisha kushoto |
| `Super + Equal` | Punguza dirisha kushoto |
| `Super + Shift + Minus` | Punguza dirisha juu |
| `Super + Shift + Equal` | Panua dirisha chini |
| `Super + Alt + Minus/Equal` | Ubadilishaji ukubwa uleule kwa hatua ndogo zaidi |
| `Super + Ctrl + Minus/Equal` | Ubadilishaji ukubwa uleule kwa hatua kubwa zaidi |
| `Super + Alt + Home` | Hifadhi upana wa dirisha |
| `Super + Home` | Rejesha upana wa dirisha uliohifadhiwa |
| `Super + Left Mouse` | Kokota dirisha huku na kule |
| `Super + Right Mouse` | Badilisha ukubwa wa dirisha |
| `Super + Scroll Wheel` | Tembeza kupitia nafasi za kazi kwenye kifuatiliaji kilicholengwa |
| `Super + G` | Geuza upangaji wa madirisha katika vikundi |
| `Super + Alt + G` | Ondoa dirisha kwenye kikundi |
| `Super + Alt + Tab` | Zunguka kati ya madirisha yaliyo kwenye kikundi |
| `Super + Alt + Shift + Tab` | Zunguka nyuma kati ya madirisha yaliyo kwenye kikundi |
| `Super + Alt + Scroll Wheel` | Zunguka kati ya madirisha yaliyo kwenye kikundi |
| `Super + Alt + 1/2/3/4/5` | Ruka hadi dirisha maalum lililo kwenye kikundi |
| `Super + Alt + Arrow` | Sogeza dirisha liingie kwenye kikundi upande wa mshale, ikijumuisha lililo kwenye kifuatiliaji kilicho upande huo |
| `Super + Ctrl + Left/Right` | Sogeza kati ya madirisha ndani ya kikundi cha vigae |
| `Super + Ctrl + Z` | Kuza kwenye skrini (rudia kwa ukuzaji zaidi) |
| `Super + Ctrl + Alt + Z` | Punguza kabisa kutoka kwenye skrini |
| `Super + /` | Piga hatua mbele kupitia chaguo za upimaji wa kifuatiliaji |
| `Super + Alt + /` | Piga hatua nyuma kupitia chaguo za upimaji wa kifuatiliaji |
| `Alt + Tab` | Zunguka mbele kupitia madirisha kwenye nafasi amilifu ya kazi |
| `Alt + Shift + Tab` | Zunguka nyuma kupitia madirisha kwenye nafasi amilifu ya kazi |
| `Ctrl + Alt + Tab` | Zunguka lengo mbele kupitia vifuatiliaji |
| `Ctrl + Alt + Shift + Tab` | Zunguka lengo nyuma kupitia vifuatiliaji |
| `Super + I` | Badilisha lugha ya ingizo (ukiwa na zaidi ya mpangilio mmoja au mbinu moja ya ingizo) |
| `Super + Shift + I` | Badilisha lugha ya ingizo urudi |

Kwenye padi ya mguso, kufuta kwa vidole vitatu na vinne hubadilisha nafasi za kazi, husogeza madirisha, na hufungua menyu na konsoli ya Quake; angalia [kibodi, kipanya, na padi ya mguso](34-keyboard-mouse-trackpad.md) kwa ishara hizo.

Ubadilishaji ukubwa hutumia vitufe viwili vilivyo kulia mwa 0, vyovyote kibodi yako inavyochapisha juu yake: `-` na `=` kwenye kibodi za US, `+` na `´` kwenye za Kideni na Kiswidi, `+` na `\` kwenye za Kinorwe, `ß` na `´` kwenye za Kijerumani, `'` na `¡` kwenye za Kihispania, na `-` na `^` kwenye za Kijapani (JIS). `Super + K` huvi orodhesha jinsi kibodi yako inavyovichapisha. Kwenye JIS, `Super + ^` ni `Super + Equal`, ilhali `Super + Shift + -` (inayoandika `=`) ni `Super + Shift + Minus`. Upimaji wa kifuatiliaji na kidhibiti cha nenosiri hutumia `/`; kwenye mipangilio inayoandika `/` pekee kwa Shift, kama nyingi za Ulaya zinavyofanya, hutumia kitufe kilicho kushoto mwa Shift ya kulia badala yake (`-` kwenye Kideni na Kijerumani).

## Vidhibiti vya mfumo

| Mkato | Kazi |
| ----------------------- | --------------------- |
| `Super + Ctrl + A` | Paneli ya sauti |
| `Super + Ctrl + B` | Paneli ya Bluetooth |
| `Super + Ctrl + N` | Paneli ya Wifi/mtandao |
| `Super + Ctrl + D` | Paneli ya onyesho |
| `Super + Ctrl + P` | Paneli ya nishati |
| `Super + Ctrl + X` | Paneli ya mawakala |
| `Super + Ctrl + Alt + D` | Paneli ya kalenda |
| `Super + Ctrl + Alt + E` | Paneli ya saa ya dunia |
| `Super + Ctrl + 1-9` | Geuza paneli ya upau kulingana na nafasi |
| `Super + Ctrl + S` | Menyu ya kushiriki (kupitia LocalSend) |
| `Super + Ctrl + C` | Vidhibiti vya kunasa (picha ya skrini/kurekodi/kichagua) |
| `Super + Ctrl + O` | Geuza menyu |
| `Super + Ctrl + H` | Menyu ya vifaa |
| `Super + Ctrl + E` | Kichagua emoji |
| `Super + Ctrl + .` | Badilisha msimbo wa media |
| `Super + Shift + Ctrl + A` | Anzisha wakala wako chaguo-msingi |
| `Power` key | Menyu ya mfumo |
| `Super + Shift + Copilot` key | Menyu ya Omarchy |

## Marekebisho

| Mkato | Kazi |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Mwangaza wa juu kabisa wa skrini |
| `Shift + Brightness Down` | Mwangaza wa chini kabisa wa skrini |
| `Alt + Brightness Up/Down` | Mabadiliko sahihi ya mwangaza ya 1% |
| `Alt + Volume Up/Down` | Mabadiliko sahihi ya sauti ya 1% |
| `Keyboard Brightness Up/Down` | Mwangaza wa nyuma wa kibodi kung'aa zaidi/kufifia zaidi |
| `Keyboard Backlight` | Zunguka viwango vya mwangaza wa nyuma wa kibodi |
| `Ctrl + Brightness Up/Down` | Mwangaza wa nyuma wa kibodi kung'aa zaidi/kufifia zaidi, kwenye kibodi zisizo na vitufe vyake |
| `Mic Mute` | Nyamazisha maikrofoni |
| `Shift + Mute` | Badilisha utoaji wa sauti |
| `Touchpad Toggle` | Washa au zima padi ya mguso |
| `Display` key | Zunguka mpangilio wa nafasi ya kazi |
| `Alt + Play` | Wimbo unaofuata |
| `Alt + Shift + Play` | Wimbo uliotangulia |

## Kufungua programu

| Mkato | Kazi |
| ----------------------- | --------------------- |
| `Super + Return` | Terminali |
| `Super + Alt + Return` | Terminali ya Tmux |
| `Super + Ctrl + Return` | Herdr (kidhibiti cha mawakala) |
| `Super + Shift + Return` or `Super + Shift + B` | Kivinjari |
| `Super + Shift + Alt + B` | Kivinjari (ya faragha/incognito) |
| `Super + Shift + F` | Kidhibiti cha faili |
| `Super + Shift + Alt + F` | Kidhibiti cha faili katika cwd ya terminali |
| `Super + Shift + M` | Muziki (Spotify) |
| `Super + Shift + Alt + M` | Muziki (cliamp) |
| `Super + Shift + /` | Kidhibiti cha nenosiri (1password) |
| `Super + Shift + Q` or `Calculator` key | Kikokotoo (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker, ikishasakinishwa) |
| `Super + Shift + T` | Shughuli (btop) |
| `Super + Shift + N` | Kihariri (Plain, au chaguo-msingi ulilochagua) |
| `Super + Shift + C` | Kalenda ([HEY](https://hey.com/)) |
| `Super + Shift + E` | Barua pepe ([HEY](https://hey.com/)) |
| `Super + Shift + Alt + E` | Barua pepe mpya ([HEY](https://hey.com/)) |
| `Super + Shift + A` | AI (ChatGPT) |
| `Super + Shift + Alt + A` | AI (Grok) |
| `Super + Shift + G` | Programu ya ujumbe (Signal) |
| `Super + Shift + P` | Google Photos |
| `Super + Shift + S` | Google Maps |
| `Super + Shift + Alt + G` | Programu ya ujumbe (WhatsApp) |
| `Super + Shift + Ctrl + G` | Programu ya ujumbe (Google) |
| `Super + Shift + O` | Obsidian |
| `Super + Shift + W` | Kuandika (Omawrite) |
| `Super + Shift + X` | X |
| `Super + Shift + Alt + X` | X (chapisho jipya) |
| `Super + Shift + Y` | YouTube |

Badilisha/ongeza vifunganishi katika `~/.config/hypr/bindings.lua`.

Kwenye toleo la China, mikato ya kibodi ya huduma zisizofanya kazi China bara huenda kwa mbadala wake wa ndani: `Super + Shift + A` hufungua DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap, na `Super + Shift + X` Weibo. Mikato ya kibodi ya Spotify, Signal, HEY, WhatsApp, Google Messages, na Google Photos imeachwa bila kufungwa huko.

## Ubao wa kunakili wa jumla

| Mkato | Kazi |
| ----------------------- | --------------------- |
| `Super + A` | Chagua vyote katika programu zinazotumia `Ctrl + A` |
| `Super + C` | Nakili |
| `Super + X` | Kata (si katika terminali) |
| `Super + V` | Bandika |
| `Super + Ctrl + V` | Kidhibiti cha ubao wa kunakili |

Kwa kawaida kwenye Linux, unahitaji `Ctrl + Shift + C/V` ili kunakili na kubandika katika terminali na `Ctrl + C/V` ili kufanya hivyo kwingineko kote. Mikato hii ya Omarchy iliyounganishwa ya ubao wa kunakili hufanya kazi kila mahali.

## Kunasa

| Mkato | Kazi |
| ------------------- | ------------------------------ |
| `Print Screen` | Picha ya skrini |
| `Super + Ctrl + Alt + C` | Picha ya skrini (picha ileile, kwa kibodi zisizo na kitufe cha Print Screen) |
| `Super + Ctrl + C` | Menyu ya kunasa |
| `Alt + Print Screen` | Rekodi skrini |
| `Super + Shift + Ctrl + Alt + C` | Rekodi skrini bila sauti, ukiruka menyu (bonyeza tena ili kuacha) |
| `Super + Print Screen` | Kichagua rangi |
| `Super + Ctrl + Print Screen` | Utoaji wa maandishi hadi ubao wa kunakili |
| `Super + Alt + [` | Fanya ufunika wa webcam kuwa mdogo zaidi wakati wa kurekodi |
| `Super + Alt + ]` | Fanya ufunika wa webcam kuwa mkubwa zaidi wakati wa kurekodi |
| `Alt + Shift + L` | Nakili URL ya sasa kutoka webapp au kivinjari |
| `Alt + Shift + D` | Pakua video iliyo kwenye ukurasa wa sasa hadi `~/Videos` |
| `Alt + Space` | Anza/acha kuamlisha (inahitaji _Setup > Defaults > Dictation_) |
| `Right Alt` | Shikilia ili kuamlisha (inahitaji _Setup > Defaults > Dictation_) |

Ukiwa na rekodi za skrini, mkato wa kibodi kwanza huuliza sauti unayotaka, kisha huanza kurekodi. Bonyeza tena ili kuacha. Angalia [picha za skrini na kurekodi](12-screenshots-recording.md) kwa maelezo.

Chaguo zote za kunasa zinapatikana pia chini ya _Trigger > Capture_ katika menyu ya Omarchy (`Super + Space`).

## Arifa

| Mkato | Kazi |
| ----------------------- | --------------------- |
| `Super + ,` | Tenda kwenye arifa ya hivi karibuni zaidi: ifungue au bonyeza kitufe chake pekee, chagua kutoka chaguo zake, au iondoe ikiwa haina lolote |
| `Super + Shift + ,` | Ondoa arifa zote |
| `Super + Ctrl + ,` | Dhibiti arifa kwa kibodi |
| `Super + Alt + ,` | Ondoa arifa ya hivi karibuni zaidi |
| `Super + Shift + Alt + ,` | Fungua historia ya arifa |
| `Super + Ctrl + Alt + ,` | Geuza kunyamazisha arifa |

## Mtindo

| Mkato | Kazi |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Chagua mandhari mapya (pia `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Chagua mandharinyuma ya mandhari (pia `Super + Ctrl + Space`) |
| `Super + Backspace` | Geuza uwazi kwenye dirisha |
| `Super + Ctrl + Backspace` | Geuza uwiano wa mraba wa dirisha moja |

Picha za ziada za mandharinyuma ziko katika `~/.config/omarchy/backgrounds/<theme name>`. Zinapatikana pia kupitia _Install > Style > Background_ katika menyu ya Omarchy.

Chaguo zote za mtindo zinapatikana pia chini ya _Appearance_ katika menyu ya Omarchy (`Super + Space`).

## Vigeuzo

| Mkato | Kazi |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Geuza kufunga wakati wa kutofanya kazi |
| `Super + Ctrl + Delete` | Geuza onyesho la laptop kuwasha/kuzima |
| `Super + Ctrl + Alt + Delete` | Geuza uakisi wa onyesho la laptop |
| `Super + Shift + Space` | Geuza upau wa juu |
| `Shift + Mute` | Badilisha hadi utoaji unaofuata wa sauti |
| `Shift + Play` | Badilisha hadi chanzo kinachofuata cha media |
| `Super + Shift + Backspace` | Geuza mapengo ya madirisha |
| `Super + Ctrl + Alt + F` | Geuza eneo-kazi la skrini nzima (upau wa juu + mapengo ya madirisha) |

## Vikumbusho

| Mkato | Kazi |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Weka kikumbusho |
| `Super + Ctrl + Alt + R` | Ona vikumbusho vyote |
| `Super + Ctrl + Shift + R` | Futa vikumbusho vyote |

## Taarifa

| Mkato | Kazi |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Onyesha saa kama arifa |
| `Super + Ctrl + Alt + B` | Onyesha betri kama arifa |
| `Super + Ctrl + Alt + W` | Geuza hali ya hewa kama arifa |

## Tmux

Kitufe cha kiambishi awali ni `Ctrl + Space` (`Ctrl + B` pia hufanya kazi). Unaweza kubadilisha vifunganishi hivi katika `~/.config/tmux/tmux.conf`.

### Paneli

| Mkato | Kazi |
| ----------------------- | --------------------- |
| `Prefix + v` | Gawa paneli kando (wima) |
| `Prefix + h` | Gawa paneli chini (mlalo) |
| `Prefix + x` | Ua paneli |
| `Prefix + z` | Geuza ukuzaji wa paneli (skrini nzima) |
| `Alt + Enter` | Gawa paneli chini (bila kiambishi awali) |
| `Alt + Shift + Enter` | Gawa paneli kando (bila kiambishi awali) |
| `Alt + Escape` | Ua paneli (bila kiambishi awali) |
| `Ctrl + Alt + Arrows` | Sogeza kati ya paneli |
| `Ctrl + Alt + Shift + Arrows` | Badilisha ukubwa wa paneli |

### Madirisha

| Mkato | Kazi |
| ----------------------- | --------------------- |
| `Prefix + c` | Dirisha jipya |
| `Prefix + k` | Ua dirisha |
| `Prefix + r` | Badilisha jina la dirisha |
| `Alt + 1-9` | Nenda hadi dirisha maalum |
| `Alt + Arrow Left/Right` | Sogeza kati ya madirisha |
| `Alt + Shift + Arrow Left/Right` | Sogeza dirisha kushoto/kulia |

### Vipindi

| Mkato | Kazi |
| ----------------------- | --------------------- |
| `Prefix + C` | Kipindi kipya |
| `Prefix + K` | Ua kipindi |
| `Prefix + R` | Badilisha jina la kipindi |
| `Prefix + N` | Kipindi kinachofuata |
| `Prefix + P` | Kipindi kilichotangulia |
| `Alt + Arrow Up/Down` | Sogeza kati ya vipindi |
| `Prefix + s` | Orodhesha vipindi |
| `Prefix + d` | Jitenge kutoka kipindi |

### Hali ya kunakili (mtindo wa vi)

| Mkato | Kazi |
| ----------------------- | --------------------- |
| `Prefix + [` | Ingia hali ya kunakili |
| `v` | Anza uteuzi (katika hali ya kunakili) |
| `y` | Nakili uteuzi (katika hali ya kunakili) |

### Kwa ujumla

| Mkato | Kazi |
| ----------------------- | --------------------- |
| `Prefix + q` | Pakia upya usanidi |
| `Prefix + ?` | Onyesha vifunganishi vya vitufe vya Tmux |
| `Prefix + :` | Kidokezo cha amri |

### Vitendakazi vya mpangilio wa Tmux

Vitendakazi hivi lazima viendeshwe ndani ya kipindi cha Tmux.

| Amri | Kitendakazi |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Unda mpangilio wa uendelezaji wenye kihariri, AI, na terminali |
| `tdlm <ai> [<second_ai>]` | Unda mpangilio wa uendelezaji kwa kila saraka ndogo |
| `tds` | Unda mraba wa uendelezaji wenye kihariri, kifuatiliaji cha diff, terminali, na opencode |
| `tsl <count> <command>` | Unda mpangilio wa kundi wa paneli nyingi |

## Terminali ya Ghostty

Terminali ya Ghostty husakinishwa kwa kutumia _Install > Terminal_ kupitia menyu ya Omarchy.

| Mkato | Kazi |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Mgawanyo mpya chini |
| `Ctrl + Shift + O` | Mgawanyo mpya kando |
| `Ctrl + Alt + Arrows` | Sogeza kati ya migawanyo |
| `Super + Ctrl + Shift + Arrows` | Badilisha ukubwa wa mgawanyo kwa mistari 10 |
| `Super + Ctrl + Shift + Alt + Arrows` | Badilisha ukubwa wa mgawanyo kwa mistari 100 |
| `Ctrl + Shift + T` | Kichupo kipya |
| `Ctrl + Shift + Arrows` | Sogeza kati ya vichupo |
| `Alt + Numbers` | Nenda hadi kichupo maalum |
| `Shift + Pg Up/Down` | Tembeza historia |
| `Ctrl + Left mouse` | Fungua kiungo katika kivinjari |

## Kidhibiti cha Faili

| Mkato | Kazi |
| ------------------- | ------------------------------ |
| `Ctrl + L` | Nenda hadi njia |
| `Space` | Hakiki faili (mishale hupita) |
| `Alt + Up` | Nenda juu hadi folda mzazi |

## Neovim (na lazyvim)

### Urambazaji

| Mkato | Kazi |
| ------------------------ | ------------------------------- |
| `Space` | Onyesha chaguo za amri |
| `Space Space` | Fungua faili kupitia utafutaji wa kukaribia |
| `Space E` | Geuza upau wa kando |
| `Space G G` | Onyesha vidhibiti vya git |
| `Space S G` | Tafuta maudhui ya faili |
| `Ctrl + W W` | Ruka kati ya upau wa kando na kihariri |
| `Ctrl + Left/right arrow` | Badilisha ukubwa wa upau wa kando |
| `Shift + H` | Nenda hadi kichupo cha faili cha kushoto |
| `Shift + L` | Nenda hadi kichupo cha faili cha kulia |
| `Space B D` | Funga kichupo cha faili |

### Ukiwa katika upau wa kando

| Mkato | Kazi |
| ------------------------ | ------------------------------- |
| `A` | Ongeza faili mpya katika saraka mzazi |
| `Shift + A` | Ongeza saraka ndogo mpya katika saraka mzazi |
| `D` | Futa faili/saraka iliyoangaziwa |
| `M` | Sogeza faili/saraka iliyoangaziwa |
| `R` | Badilisha jina la faili/saraka iliyoangaziwa |
| `?` | Onyesha usaidizi kwa amri zote |

[Angalia mikato yote ya kibodi ya Neovim iliyosanidiwa na LazyVim](https://www.lazyvim.org/keymaps).

## Emoji za Haraka

Unaweza kutumia `Super + Ctrl + E` kuonyesha kichagua emoji kamili kinachoandika chaguo lako moja kwa moja katika programu uliyomo, au unaweza kutumia chaguo hizi za ufikiaji wa haraka.

| Mkato | EM | Kidokezo |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | tabasamu |
| `Shift + CapsLock M C` | 😂 | lia |
| `Shift + CapsLock M L` | 😍 | penda |
| `Shift + CapsLock M V` | ✌️ | ushindi |
| `Shift + CapsLock M H` | ❤️ | moyo |
| `Shift + CapsLock M Y` | 👍 | ndiyo |
| `Shift + CapsLock M N` | 👎 | hapana |
| `Shift + CapsLock M F` | 🖕 | fuck |
| `Shift + CapsLock M W` | 🤞 | tamani |
| `Shift + CapsLock M R` | 🤘 | rock |
| `Shift + CapsLock M K` | 😘 | busu |
| `Shift + CapsLock M E` | 🙄 | zungusha macho |
| `Shift + CapsLock M I` | 😉 | konyeza |
| `Shift + CapsLock M P` | 🙏 | omba |
| `Shift + CapsLock M D` | 🤤 | dondosha mate |
| `Shift + CapsLock M M` | 💰 | pesa |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | toast |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | salamu |
| `Shift + CapsLock M A` |💪 | mkono |
| `Shift + CapsLock M B` |🤯 | kupuliza |

## Ukamilishaji wa Haraka

| Mkato | Ukamilishaji |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash) |
| `Shift + CapsLock Space N` | Jina lako (kama lilivyoingizwa wakati wa usanidi) |
| `Shift + CapsLock Space E` | Barua pepe yako (kama ilivyoingizwa wakati wa usanidi) |

Unaweza kuongeza zaidi yako mwenyewe kwa kuhariri `~/.XCompose`, kisha kuendesha `omarchy restart xcompose` katika terminali ili mabadiliko yashikwe.
