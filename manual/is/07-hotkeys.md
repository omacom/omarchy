# Flýtilyklar

Þú getur séð öll helstu lyklabindin með `Super + K` (Tmux-bindin með `Super + Alt + K` og Herdr-bindin með `Super + Ctrl + K`).

## Hvernig flýtilyklarnir eru skipulagðir

Sérhver flýtilykill situr á plani, sem breytilyklarnir ákvarða, og hvert plan hefur eitt hlutverk. Það er það sem heldur flýtilyklunum frá því að renna saman og það þýðir að þú getur yfirleitt giskað á hvar eitthvað er.

| Plan | Hvað er þar | Dæmi |
| --- | --- | --- |
| `Super + key` | Kerfið: gluggar, vinnusvæði, framsetningar og kjarnavalmyndir | `Super + Space` Omarchy-valmynd, `Super + W` loka glugga, `Super + F` fullur skjár |
| `Super + Shift + key` | Forrit | `Super + Shift + B` vafri, `Super + Shift + E` tölvupóstur, `Super + Shift + N` ritill |
| `Super + Ctrl + key` | Spjöld og kerfisvalmyndir | `Super + Ctrl + A` hljóð, `Super + Ctrl + N` net, `Super + Ctrl + C` upptökuvalmynd |
| `Super + Ctrl + Alt + key` | Flýtiaðgerðir og tilkynningar | `Super + Ctrl + Alt + T` sýna tíma, `Super + Ctrl + Alt + B` rafhlaða, `Super + Ctrl + Alt + C` skjáskot |

Að bæta `Alt` við flýtilykil gefur þér afbrigði af sama hlutnum, aldrei eitthvað ótengt:

- `Super + Shift + B` opnar vafrann; `Super + Shift + Alt + B` opnar einkaglugga
- `Super + Shift + E` opnar tölvupóst; `Super + Shift + Alt + E` byrjar nýjan
- `Super + F` fer á fullan skjá; `Super + Alt + F` fer á fulla breidd
- `Super + Ctrl + C` opnar upptökuvalmyndina; `Super + Ctrl + Alt + C` sleppir valmyndinni og tekur skjáskot

Þegar þú bætir við flýtilykli:

1. Veldu planið út frá því hvað hann gerir, veldu síðan lykilinn.
2. Ekki færa núverandi flýtilykil til að búa til pláss. Finndu lausan lykil á rétta planinu.
3. Notaðu `Alt` aðeins fyrir afbrigði af flýtilyklinum án hans.

Nokkrir flýtilyklar brjóta þessar reglur af því að það er þægilegt. `Shift` með ör eða `Tab` færir eða snýr við í stað þess að opna forrit og `Print`, miðlunarlyklarnir, `Alt + Tab` og `Ctrl + Alt + Del` virka eins og þeir gera alls staðar annars staðar. Þeir eru undantekningar, ekki mynstur til að fylgja.

Ef sjálfgefin binding hentar þér ekki (segjum að þú viljir `Super + Shift + S` fyrir skjáskot eins og á Windows) skaltu endurbinda hana í `~/.config/hypr/bindings.lua`.

## Leiðsögn

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Super + Space` | Omarchy-valmynd (forrit og allt annað) |
| `Super + Alt + Space` | Forritarist |
| `Super + Escape` | Kerfisvalmynd (sofna, endurræsa o.s.frv.) |
| `Super + Ctrl + L` | Læsa tölvu |
| `Super + W` eða `Super + Q` | Loka glugga |
| `Ctrl + Alt + Del` | Loka öllum gluggum |
| `Super + K` | Sýna alla flýtilykla |
| `Super + Alt + K` | Sýna tmux-flýtilykla |
| `Super + Ctrl + K` | Sýna herdr-flýtilykla |
| `Super + M` | Minnka glugga niður í bryggjuna |
| `Super + T` | Víxla glugga á milli flísalagningar/fljótandi |
| `Super + J` | Víxla stöðu glugga (lárétt/lóðrétt) |
| `Super + O` | Víxla því að gluggi spretti upp í klístraðan og fljótandi |
| `Super + L` | Fara í gegnum dwindle-, fljótandi og skrunframsetningarnar |
| `Super + Alt + L` | Fara í gegnum framsetningarnar í öfugri röð |
| `Super + F` | Fara á fullan skjá |
| `Super + Alt + F` | Fara á fulla breidd |
| `Super + Ctrl + F` | Fara á fullan skjá inni í glugga |
| `Super + 1…9/0` | Hoppa á tiltekið vinnusvæði (0 er 10) á skjánum sem er í fókus |
| `Super + Tab` | Hoppa á næsta vinnusvæði á skjánum sem er í fókus |
| `Super + Shift + Tab` | Hoppa á fyrra vinnusvæði á skjánum sem er í fókus |
| `Super + Ctrl + Tab` | Hoppa á vinnusvæðið sem var á undan á skjánum sem er í fókus |
| `Super + Shift + 1…9/0` | Færa glugga á vinnusvæði á skjánum sem er í fókus |
| `Super + Shift + Alt + 1…9/0` | Færa glugga á vinnusvæði á skjánum sem er í fókus án þess að fylgja eftir |
| `Super + S` | Víxla fullu kladdasvæði |
| `Super + Alt + S` | Færa glugga á fullt kladdasvæði |
| `Super + the key above Tab` (grave á bandarískum lyklaborðsuppsetningum) | Víxla Quake-stjórnborði |
| `Super + Shift + the key above Tab` (grave á bandarískum lyklaborðsuppsetningum) | Færa glugga í Quake-stjórnborð |
| `Super + Shift + Ctrl + Arrows` | Færa glugga á skjáinn í þá átt |
| `Super + Shift + Alt + Arrows` | Færa vinnusvæði á skjáinn í þá átt |
| `Super + Arrow` | Færa fókus á glugga í átt örvarinnar, yfir á skjáinn þeim megin við jaðar skjásins |
| `Super + Shift + Arrow` | Skipta glugga við annan í átt örvarinnar, þar með talinn þann sem er á skjánum þeim megin |
| `Super + Minus` | Stækka glugga til vinstri |
| `Super + Equal` | Minnka glugga til vinstri |
| `Super + Shift + Minus` | Minnka glugga upp |
| `Super + Shift + Equal` | Stækka glugga niður |
| `Super + Alt + Minus/Equal` | Sama stærðarbreyting í minni skrefum |
| `Super + Ctrl + Minus/Equal` | Sama stærðarbreyting í stærri skrefum |
| `Super + Alt + Home` | Vista breidd glugga |
| `Super + Home` | Endurheimta vistaða breidd glugga |
| `Super + Left Mouse` | Draga glugga um |
| `Super + Right Mouse` | Breyta stærð glugga |
| `Super + Scroll Wheel` | Skruna í gegnum vinnusvæði á skjánum sem er í fókus |
| `Super + G` | Víxla hópun glugga |
| `Super + Alt + G` | Færa glugga úr hópun |
| `Super + Alt + Tab` | Fara í gegnum glugga í hópun |
| `Super + Alt + Shift + Tab` | Fara aftur á bak í gegnum glugga í hópun |
| `Super + Alt + Scroll Wheel` | Fara í gegnum glugga í hópun |
| `Super + Alt + 1/2/3/4/5` | Hoppa á tiltekinn glugga í hópun |
| `Super + Alt + Arrow` | Færa glugga inn í hópun í átt örvarinnar, þar með talinn þann sem er á skjánum þeim megin |
| `Super + Ctrl + Left/Right` | Fara á milli glugga inni í flísahópi |
| `Super + Ctrl + Z` | Aðdráttur á skjá (endurtaka fyrir meiri aðdrátt) |
| `Super + Ctrl + Alt + Z` | Fullur frádráttur frá skjá |
| `Super + /` | Þrepa áfram í gegnum valkosti fyrir kvarðun skjás |
| `Super + Alt + /` | Þrepa aftur á bak í gegnum valkosti fyrir kvarðun skjás |
| `Alt + Tab` | Fara áfram í gegnum glugga á virka vinnusvæðinu |
| `Alt + Shift + Tab` | Fara aftur á bak í gegnum glugga á virka vinnusvæðinu |
| `Ctrl + Alt + Tab` | Færa fókus áfram í gegnum skjái |
| `Ctrl + Alt + Shift + Tab` | Færa fókus aftur á bak í gegnum skjái |
| `Super + I` | Skipta um inntakstungumál (með fleiri en einni uppsetningu eða inntaksaðferð) |
| `Super + Shift + I` | Skipta um inntakstungumál til baka |

Á snertiborði skipta þriggja og fjögurra fingra strjúkingar um vinnusvæði, færa glugga og opna valmyndina og Quake-stjórnborðið; sjá [lyklaborð, mús og snertiborð](34-keyboard-mouse-trackpad.md) fyrir bendingarnar.

Stærðarbreyting notar tvo lyklana hægra megin við 0, hvað sem lyklaborðið þitt prentar á þá: `-` og `=` á bandarískum lyklaborðum, `+` og `´` á dönskum og sænskum, `+` og `\` á norskum, `ß` og `´` á þýskum, `'` og `¡` á spænskum og `-` og `^` á japönskum (JIS). `Super + K` sýnir þá eins og lyklaborðið þitt prentar þá. Á JIS er `Super + ^` það sama og `Super + Equal`, en `Super + Shift + -` (sem skrifar `=`) er `Super + Shift + Minus`. Kvarðun skjás og lykilorðastjórinn nota `/`; á uppsetningum sem skrifa `/` aðeins með Shift, eins og flestar evrópskar gera, nota þau lykilinn vinstra megin við hægri Shift í staðinn (`-` á dönsku og þýsku).

## Kerfisstýringar

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Super + Ctrl + A` | Hljóðspjald |
| `Super + Ctrl + B` | Bluetooth-spjald |
| `Super + Ctrl + N` | Wifi/netspjald |
| `Super + Ctrl + D` | Skjáspjald |
| `Super + Ctrl + P` | Aflspjald |
| `Super + Ctrl + X` | Agents-spjald |
| `Super + Ctrl + Alt + D` | Dagatalsspjald |
| `Super + Ctrl + Alt + E` | Heimsklukkuspjald |
| `Super + Ctrl + 1-9` | Víxla spjaldi á stikunni eftir stöðu |
| `Super + Ctrl + S` | Deilingarvalmynd (í gegnum LocalSend) |
| `Super + Ctrl + C` | Upptökustýringar (skjáskot/-upptaka/veljari) |
| `Super + Ctrl + O` | Víxla valmynd |
| `Super + Ctrl + H` | Vélbúnaðarvalmynd |
| `Super + Ctrl + E` | Emoji-veljari |
| `Super + Ctrl + .` | Umkóða miðla |
| `Super + Shift + Ctrl + A` | Ræsa sjálfgefna umboðsmanninn þinn |
| `Power` lykill | Kerfisvalmynd |
| `Super + Shift + Copilot` lykill | Omarchy-valmynd |

## Stillingar

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Hámarks birtustig skjás |
| `Shift + Brightness Down` | Lágmarks birtustig skjás |
| `Alt + Brightness Up/Down` | Nákvæmar 1% breytingar á birtustigi |
| `Alt + Volume Up/Down` | Nákvæmar 1% breytingar á hljóðstyrk |
| `Keyboard Brightness Up/Down` | Baklýsing lyklaborðs bjartari/deyfðari |
| `Keyboard Backlight` | Fara í gegnum stig baklýsingar lyklaborðs |
| `Ctrl + Brightness Up/Down` | Baklýsing lyklaborðs bjartari/deyfðari, á lyklaborðum án eigin lykla |
| `Mic Mute` | Þagga hljóðnemann |
| `Shift + Mute` | Skipta um hljóðúttak |
| `Touchpad Toggle` | Kveikja eða slökkva á snertiborðinu |
| `Display` lykill | Fara í gegnum framsetningu vinnusvæðis |
| `Alt + Play` | Næsta lag |
| `Alt + Shift + Play` | Fyrra lag |

## Að ræsa forrit

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Super + Return` | Skel |
| `Super + Alt + Return` | Tmux-skel |
| `Super + Ctrl + Return` | Herdr (umboðsmannastjóri) |
| `Super + Shift + Return` eða `Super + Shift + B` | Vafri |
| `Super + Shift + Alt + B` | Vafri (einka/huliðs) |
| `Super + Shift + F` | Skráastjóri |
| `Super + Shift + Alt + F` | Skráastjóri í cwd skeljarinnar |
| `Super + Shift + M` | Tónlist (Spotify) |
| `Super + Shift + Alt + M` | Tónlist (cliamp) |
| `Super + Shift + /` | Lykilorðastjóri (1password) |
| `Super + Shift + Q` eða `Calculator` lykill | Reiknivél (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker, þegar það hefur verið sett upp) |
| `Super + Shift + T` | Virkni (btop) |
| `Super + Shift + N` | Ritill (Plain, eða sá sjálfgefni sem þú hefur valið) |
| `Super + Shift + C` | Dagatal ([HEY](https://hey.com/)) |
| `Super + Shift + E` | Tölvupóstur ([HEY](https://hey.com/)) |
| `Super + Shift + Alt + E` | Nýr tölvupóstur ([HEY](https://hey.com/)) |
| `Super + Shift + A` | AI (ChatGPT) |
| `Super + Shift + Alt + A` | AI (Grok) |
| `Super + Shift + G` | Skilaboð (Signal) |
| `Super + Shift + P` | Google Photos |
| `Super + Shift + S` | Google Maps |
| `Super + Shift + Alt + G` | Skilaboð (WhatsApp) |
| `Super + Shift + Ctrl + G` | Skilaboð (Google) |
| `Super + Shift + O` | Obsidian |
| `Super + Shift + W` | Ritun (Omawrite) |
| `Super + Shift + X` | X |
| `Super + Shift + Alt + X` | X (ný færsla) |
| `Super + Shift + Y` | YouTube |

Breyttu/bættu við bindingum í `~/.config/hypr/bindings.lua`.

Í kínversku útgáfunni fara flýtilyklarnir fyrir þjónustur sem virka ekki á meginlandi Kína til staðgengla þeirra á staðnum: `Super + Shift + A` opnar DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap og `Super + Shift + X` Weibo. Flýtilyklarnir fyrir Spotify, Signal, HEY, WhatsApp, Google Messages og Google Photos eru skildir eftir óbundnir þar.

## Altækt klemmuspjald

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Super + A` | Velja allt í forritum sem styðja `Ctrl + A` |
| `Super + C` | Afrita |
| `Super + X` | Klippa (ekki í skel) |
| `Super + V` | Líma |
| `Super + Ctrl + V` | Klemmuspjaldsstjóri |

Venjulega á Linux þarftu `Ctrl + Shift + C/V` til að afrita og líma í skelinni og `Ctrl + C/V` til að gera það alls staðar annars staðar. Þessir samræmdu klemmuspjaldsflýtilyklar Omarchy virka alls staðar.

## Upptaka

| Flýtilykill | Virkni |
| ------------------- | ------------------------------ |
| `Print Screen` | Skjáskot |
| `Super + Ctrl + Alt + C` | Skjáskot (sama mynd, fyrir lyklaborð án Print Screen-lykils) |
| `Super + Ctrl + C` | Upptökuvalmynd |
| `Alt + Print Screen` | Skjáupptaka |
| `Super + Shift + Ctrl + Alt + C` | Skjáupptaka án hljóðs, sleppir valmyndinni (ýttu aftur til að stöðva) |
| `Super + Print Screen` | Litaveljari |
| `Super + Ctrl + Print Screen` | Textaútdráttur á klemmuspjald |
| `Super + Alt + [` | Gera yfirlögn vefmyndavélar minni meðan á upptöku stendur |
| `Super + Alt + ]` | Gera yfirlögn vefmyndavélar stærri meðan á upptöku stendur |
| `Alt + Shift + L` | Afrita núverandi URL úr vefforriti eða vafra |
| `Alt + Shift + D` | Sækja myndbandið á núverandi síðu í `~/Videos` |
| `Alt + Space` | Byrja/stöðva innlestur (krefst _Setup > Defaults > Dictation_) |
| `Right Alt` | Haltu inni til að lesa inn (krefst _Setup > Defaults > Dictation_) |

Með skjáupptökum spyr flýtilykillinn fyrst hvaða hljóð þú vilt, byrjar síðan upptökuna. Ýttu á hann aftur til að stöðva. Sjá [skjáskot og upptaka](12-screenshots-recording.md) fyrir nánari upplýsingar.

Öll upptökuval eru einnig aðgengileg undir _Trigger > Capture_ í Omarchy-valmyndinni (`Super + Space`).

## Tilkynningar

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Super + ,` | Bregðast við nýjustu tilkynningu: opna hana eða ýta á eina hnappinn hennar, velja úr valkostum hennar eða hafna henni þegar hún hefur enga |
| `Super + Shift + ,` | Hafna öllum tilkynningum |
| `Super + Ctrl + ,` | Stjórna tilkynningum með lyklaborðinu |
| `Super + Alt + ,` | Hafna nýjustu tilkynningu |
| `Super + Shift + Alt + ,` | Opna tilkynningasögu |
| `Super + Ctrl + Alt + ,` | Víxla þöggun tilkynninga |

## Stíll

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Velja nýtt þema (einnig `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Velja bakgrunn þema (einnig `Super + Ctrl + Space`) |
| `Super + Backspace` | Víxla gegnsæi á glugga |
| `Super + Ctrl + Backspace` | Víxla ferkantaðri hlutfallsstærð fyrir einn glugga |

Auka bakgrunnsmyndir eru í `~/.config/omarchy/backgrounds/<theme name>`. Einnig aðgengilegt í gegnum _Install > Style > Background_ í Omarchy-valmyndinni.

Allir stílvalkostir eru einnig aðgengilegir undir _Appearance_ í Omarchy-valmyndinni (`Super + Space`).

## Víxlar

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Víxla læsingu þegar tölvan er aðgerðalaus |
| `Super + Ctrl + Delete` | Víxla því að kveikt eða slökkt sé á skjá fartölvu |
| `Super + Ctrl + Alt + Delete` | Víxla speglun á skjá fartölvu |
| `Super + Shift + Space` | Víxla efstu stikunni |
| `Shift + Mute` | Skipta yfir í næsta hljóðúttak |
| `Shift + Play` | Skipta yfir í næsta miðlunargjafa |
| `Super + Shift + Backspace` | Víxla bilum á milli glugga |
| `Super + Ctrl + Alt + F` | Víxla fullskjás skjáborði (efsta stika + bil á milli glugga) |

## Áminningar

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Stilla áminningu |
| `Super + Ctrl + Alt + R` | Sjá allar áminningar |
| `Super + Ctrl + Shift + R` | Hreinsa allar áminningar |

## Ábendingar

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Sýna tímann sem tilkynningu |
| `Super + Ctrl + Alt + B` | Sýna rafhlöðu sem tilkynningu |
| `Super + Ctrl + Alt + W` | Víxla veðri sem tilkynningu |

## Tmux

Forskeytislykillinn er `Ctrl + Space` (`Ctrl + B` virkar líka). Þú getur breytt þessum bindingum í `~/.config/tmux/tmux.conf`.

### Rúður

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Prefix + v` | Skipta rúðu við hliðina (lóðrétt) |
| `Prefix + h` | Skipta rúðu fyrir neðan (lárétt) |
| `Prefix + x` | Drepa rúðu |
| `Prefix + z` | Víxla aðdrætti rúðu (fullur skjár) |
| `Alt + Enter` | Skipta rúðu fyrir neðan (án forskeytis) |
| `Alt + Shift + Enter` | Skipta rúðu við hliðina (án forskeytis) |
| `Alt + Escape` | Drepa rúðu (án forskeytis) |
| `Ctrl + Alt + Arrows` | Fara á milli rúða |
| `Ctrl + Alt + Shift + Arrows` | Breyta stærð rúða |

### Gluggar

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Prefix + c` | Nýr gluggi |
| `Prefix + k` | Drepa glugga |
| `Prefix + r` | Endurnefna glugga |
| `Alt + 1-9` | Fara á tiltekinn glugga |
| `Alt + Arrow Left/Right` | Fara á milli glugga |
| `Alt + Shift + Arrow Left/Right` | Færa glugga til vinstri/hægri |

### Lotur

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Prefix + C` | Ný lota |
| `Prefix + K` | Drepa lotu |
| `Prefix + R` | Endurnefna lotu |
| `Prefix + N` | Næsta lota |
| `Prefix + P` | Fyrri lota |
| `Alt + Arrow Up/Down` | Fara á milli lota |
| `Prefix + s` | Lista lotur |
| `Prefix + d` | Aftengjast lotu |

### Afritunarhamur (vi-stíll)

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Prefix + [` | Fara í afritunarham |
| `v` | Byrja val (í afritunarham) |
| `y` | Afrita val (í afritunarham) |

### Almennt

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Prefix + q` | Endurhlaða stillingum |
| `Prefix + ?` | Sýna Tmux-lyklabindin |
| `Prefix + :` | Skipanalína |

### Tmux-framsetningarföll

Þessi föll verður að keyra inni í Tmux-lotu.

| Skipun | Virkni |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Búa til þróunarframsetningu með ritli, AI og skel |
| `tdlm <ai> [<second_ai>]` | Búa til þróunarframsetningu fyrir hverja undirskrá |
| `tds` | Búa til þróunarferning með ritli, mismunavaktara, skel og opencode |
| `tsl <count> <command>` | Búa til sveimframsetningu með mörgum rúðum |

## Ghostty-skelin

Ghostty-skelin er sett upp með _Install > Terminal_ í gegnum Omarchy-valmyndina.

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Ný skipting fyrir neðan |
| `Ctrl + Shift + O` | Ný skipting við hliðina |
| `Ctrl + Alt + Arrows` | Fara á milli skiptinga |
| `Super + Ctrl + Shift + Arrows` | Breyta stærð skiptingar um 10 línur |
| `Super + Ctrl + Shift + Alt + Arrows` | Breyta stærð skiptingar um 100 línur |
| `Ctrl + Shift + T` | Nýr flipi |
| `Ctrl + Shift + Arrows` | Fara á milli flipa |
| `Alt + Numbers` | Fara á tiltekinn flipa |
| `Shift + Pg Up/Down` | Skruna í gegnum söguna |
| `Ctrl + Left mouse` | Opna tengil í vafra |

## Skráastjóri

| Flýtilykill | Virkni |
| ------------------- | ------------------------------ |
| `Ctrl + L` | Fara á slóð |
| `Space` | Forskoða skrá (örvar fletta) |
| `Alt + Up` | Fara upp í yfirmöppu |

## Neovim (w/ lazyvim)

### Leiðsögn

| Flýtilykill | Virkni |
| ------------------------ | ------------------------------- |
| `Space` | Sýna skipanavalkosti |
| `Space Space` | Opna skrá með óskýrri leit |
| `Space E` | Víxla hliðarstiku |
| `Space G G` | Sýna git-stýringar |
| `Space S G` | Leita í innihaldi skráa |
| `Ctrl + W W` | Hoppa á milli hliðarstiku og ritils |
| `Ctrl + Left/right arrow` | Breyta stærð hliðarstiku |
| `Shift + H` | Fara á skráarflipa til vinstri |
| `Shift + L` | Fara á skráarflipa til hægri |
| `Space B D` | Loka skráarflipa |

### Í hliðarstikunni

| Flýtilykill | Virkni |
| ------------------------ | ------------------------------- |
| `A` | Bæta við nýrri skrá í yfirskrá |
| `Shift + A` | Bæta við nýrri undirskrá í yfirskrá |
| `D` | Eyða auðkenndri skrá/skráarmöppu |
| `M` | Færa auðkennda skrá/skráarmöppu |
| `R` | Endurnefna auðkennda skrá/skráarmöppu |
| `?` | Sýna hjálp fyrir allar skipanir |

[Sjáðu alla Neovim-flýtilykla sem LazyVim stillir](https://www.lazyvim.org/keymaps).

## Flýtibroskallar

Þú getur notað `Super + Ctrl + E` til að sýna heildstæðan emoji-veljara sem skrifar valið þitt beint inn í forritið sem þú ert í, eða þú getur notað þessa flýtivalkosti.

| Flýtilykill | EM | Vísbending |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | bros |
| `Shift + CapsLock M C` | 😂 | grátur |
| `Shift + CapsLock M L` | 😍 | ást |
| `Shift + CapsLock M V` | ✌️ | sigur |
| `Shift + CapsLock M H` | ❤️ | hjarta |
| `Shift + CapsLock M Y` | 👍 | já |
| `Shift + CapsLock M N` | 👎 | nei |
| `Shift + CapsLock M F` | 🖕 | fokk |
| `Shift + CapsLock M W` | 🤞 | ósk |
| `Shift + CapsLock M R` | 🤘 | rokk |
| `Shift + CapsLock M K` | 😘 | koss |
| `Shift + CapsLock M E` | 🙄 | augnagot |
| `Shift + CapsLock M I` | 😉 | blikk |
| `Shift + CapsLock M P` | 🙏 | bænir |
| `Shift + CapsLock M D` | 🤤 | slef |
| `Shift + CapsLock M M` | 💰 | peningar |
| `Shift + CapsLock M X` | 🎉 | fögnuður |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | skál |
| `Shift + CapsLock M O` |👌 | í lagi |
| `Shift + CapsLock M G` |👋 | kveðja |
| `Shift + CapsLock M A` |💪 | handleggur |
| `Shift + CapsLock M B` |🤯 | höfuð sprengir |

## Flýtifyllingar

| Flýtilykill | Fylling |
| ------------ | ---------- |
| `Shift + CapsLock Space Space` | — (langt strik) |
| `Shift + CapsLock Space N` | Nafnið þitt (eins og það var slegið inn við uppsetningu) |
| `Shift + CapsLock Space E` | Netfangið þitt (eins og það var slegið inn við uppsetningu) |

Þú getur bætt við fleiri af þínum eigin með því að breyta `~/.XCompose`, keyra síðan `omarchy restart xcompose` í skelinni til að breytingarnar taki gildi.
