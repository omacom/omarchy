# Flýtilyklar

Þetta er yfirlitið yfir alla flýtilykla sem Omarchy setur upp. Þú þarft ekki að læra það utanbókar: `Super + K` sýnir alla helstu flýtilykla á skjánum (`Super + Alt + K` fyrir Tmux-flýtilyklana og `Super + Ctrl + K` fyrir Herdr-flýtilyklana). Ef þú ert rétt að byrja skaltu fyrst lesa [gluggar og vinnusvæði](08-navigation.md).

Super er Windows-takkinn á PC-lyklaborði og Command á Mac-lyklaborði.

## Hvernig flýtilyklar eru skipulagðir

Sérhver flýtilykill situr á plani, sem breytitakkar hans ákvarða, og hvert plan hefur eitt hlutverk. Það heldur flýtilyklunum aðgreindum og það þýðir að þú getur yfirleitt giskað á hvar eitthvað býr.

| Plan | Það sem býr þar | Dæmi |
| --- | --- | --- |
| `Super + key` | Kerfið: gluggar, vinnusvæði, útlit og kjaravalmyndir | `Super + Space` Omarchy-valmynd, `Super + W` loka glugga, `Super + F` fullur skjár |
| `Super + Shift + key` | Forrit | `Super + Shift + B` vafri, `Super + Shift + E` tölvupóstur, `Super + Shift + N` ritill |
| `Super + Ctrl + key` | Spjöld og kerfisvalmyndir | `Super + Ctrl + A` hljóð, `Super + Ctrl + N` net, `Super + Ctrl + C` upptökuvalmynd |
| `Super + Ctrl + Alt + key` | Flýtivirkni og tilkynningar | `Super + Ctrl + Alt + T` sýna tíma, `Super + Ctrl + Alt + B` rafhlaða, `Super + Ctrl + Alt + C` skjámynd |

Að bæta `Alt` við flýtilykil gefur þér afbrigði af sama hlutnum, aldrei eitthvað óskylt:

- `Super + Shift + B` opnar vafrann; `Super + Shift + Alt + B` opnar einkaglugga
- `Super + Shift + E` opnar tölvupóst; `Super + Shift + Alt + E` byrjar nýjan
- `Super + F` fer á fullan skjá; `Super + Alt + F` fer í fulla breidd
- `Super + Ctrl + C` opnar upptökuvalmyndina; `Super + Ctrl + Alt + C` sleppir valmyndinni og tekur skjámynd

Þegar þú bætir við flýtilykli:

1. Veldu planið út frá því sem hann gerir, veldu síðan takkann.
2. Ekki færa núverandi flýtilykil til að búa til pláss. Finndu lausan takka á rétta planinu.
3. Notaðu `Alt` aðeins fyrir afbrigði af flýtilyklinum án hans.

Nokkrir flýtilyklar brjóta þessar reglur vegna þess að þeir eru þægilegir. `Shift` með ör eða `Tab` færir eða snýr við í stað þess að opna forrit, og `Print`, miðlunartakkarnir, `Alt + Tab` og `Ctrl + Alt + Del` virka eins og þeir gera alls staðar annars staðar. Þeir eru undantekningar, ekki mynstur til að afrita.

Ef sjálfgefin stilling hentar þér ekki (segjum að þú viljir `Super + Shift + S` fyrir skjámyndir eins og í Windows) skaltu endurbinda hana undir _Uppsetning > Lyklaborð > Lyklabindingar_ í Omarchy-valmyndinni.

## Leiðsögn

Sjá [gluggar og vinnusvæði](08-navigation.md) fyrir yfirferð yfir þessa.

### Valmyndir og hjálp

| Flýtilykill | Virkni |
| --- | --- |
| `Super + Space` | Omarchy-valmynd (forrit og allt annað) |
| `Super + Alt + Space` | Forritarist |
| `Super + D` | Byrja eða hætta að tala við Omavoice (segðu "stop" til að ljúka) |
| `Super + Escape` | Kerfisvalmynd (sofna í bið, endurræsa o.s.frv.) |
| `Super + Ctrl + L` | Læsa tölvu |
| `Super + K` | Sýna alla flýtilykla |
| `Super + Alt + K` | Sýna tmux-flýtilykla |
| `Super + Ctrl + K` | Sýna herdr-flýtilykla |
| `Super + I` | Skipta um inntakstungumál (með fleiri en einu útliti eða inntaksaðferð) |
| `Super + Shift + I` | Skipta inntakstungumáli til baka |

### Gluggar og fókus

| Flýtilykill | Virkni |
| --- | --- |
| `Super + W` eða `Super + Q` | Loka glugga |
| `Ctrl + Alt + Del` | Loka öllum gluggum |
| `Super + M` | Lágmarka glugga í bryggjuna |
| `Super + T` | Víxla glugga á milli flísa/svifandi |
| `Super + J` | Víxla stöðu glugga (lárétt/lóðrétt) |
| `Super + O` | Víxla því að gluggi skjótist út í klístraðan og svifandi |
| `Super + F` | Fara á fullan skjá |
| `Super + Alt + F` | Fara í fulla breidd |
| `Super + Ctrl + F` | Fara á fullan skjá innan í glugga |
| `Super + Arrow` | Færa fókus á glugga í átt örvarinnar, fara yfir á skjáinn á þeirri hlið við jaðar skjásins |
| `Super + Shift + Arrow` | Víxla glugga við annan í átt örvarinnar, þar á meðal einn á skjánum á þeirri hlið |
| `Super + Left Mouse` | Draga glugga um |
| `Super + Right Mouse` | Breyta stærð glugga |
| `Alt + Tab` | Fara áfram í gegnum glugga á virka vinnusvæðinu |
| `Alt + Shift + Tab` | Fara afturábak í gegnum glugga á virka vinnusvæðinu |

### Útlit

| Flýtilykill | Virkni |
| --- | --- |
| `Super + L` | Fara í gegnum dwindle-, svifandi- og rúllandi útlitin |
| `Super + Alt + L` | Fara í gegnum útlitin í öfugri röð |

### Vinnusvæði

| Flýtilykill | Virkni |
| --- | --- |
| `Super + 1…9/0` | Hoppa á ákveðið vinnusvæði (0 er 10) á skjánum með fókus |
| `Super + Tab` | Hoppa á næsta vinnusvæði á skjánum með fókus |
| `Super + Shift + Tab` | Hoppa á fyrra vinnusvæði á skjánum með fókus |
| `Super + Ctrl + Tab` | Hoppa á fyrra vinnusvæði á skjánum með fókus |
| `Super + Shift + 1…9/0` | Færa glugga á vinnusvæði á skjánum með fókus |
| `Super + Shift + Alt + 1…9/0` | Færa glugga á vinnusvæði á skjánum með fókus án þess að fylgja á eftir |
| `Super + Scroll Wheel` | Skruna í gegnum vinnusvæði á skjánum með fókus |
| `Super + S` | Víxla fullum skyndivistun |
| `Super + Alt + S` | Færa glugga á fullan skyndivistun |
| `Super + U` | Sýna eða fela vinnusvæði umboðsmanna, þar sem umboðsmenn vinna þar sem þeir eru ekki í veginum |
| `Super + the key above Tab` (grafartakki á bandarískum útlitum) | Víxla Quake-stjórnborði |
| `Super + Shift + the key above Tab` (grafartakki á bandarískum útlitum) | Færa glugga á Quake-stjórnborð |

Á snertiborði skipta þriggja og fjögurra fingra strjúkingar um vinnusvæði, færa glugga og opna valmyndina og Quake-stjórnborðið; sjá [lyklaborð, mús og snertiborð](35-keyboard-mouse-trackpad.md) fyrir bendingarnar.

### Skjáir og aðdráttur

| Flýtilykill | Virkni |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Færa glugga á skjáinn í þá átt |
| `Super + Shift + Alt + Arrows` | Færa vinnusvæði á skjáinn í þá átt |
| `Ctrl + Alt + Tab`| Fara áfram í gegnum skjái með fókus |
| `Ctrl + Alt + Shift + Tab`| Fara afturábak í gegnum skjái með fókus |
| `Super + /` | Stíga áfram í gegnum kvörðunarmöguleika skjás |
| `Super + Alt + /` | Stíga afturábak í gegnum kvörðunarmöguleika skjás |
| `Super + Ctrl + Z` | Auka aðdrátt á skjá (endurtaktu fyrir meiri aðdrátt) |
| `Super + Ctrl + Alt + Z` | Minnka aðdrátt af skjá alveg |

### Að breyta stærð glugga

| Flýtilykill | Virkni |
| --- | --- |
| `Super + Minus` | Stækka glugga til vinstri |
| `Super + Equal` | Minnka glugga til vinstri |
| `Super + Shift + Minus` | Minnka glugga upp |
| `Super + Shift + Equal` | Stækka glugga niður |
| `Super + Alt + Minus/Equal` | Sama stærðarbreyting í minni skrefum |
| `Super + Ctrl + Minus/Equal` | Sama stærðarbreyting í stærri skrefum |
| `Super + Alt + Home` | Vista breidd glugga |
| `Super + Home` | Endurheimta vistaða breidd glugga |

Stærðarbreyting notar tvo takkana hægra megin við 0, hvað sem lyklaborðið þitt prentar á þá: `-` og `=` á bandarískum lyklaborðum, `+` og `´` á dönskum og sænskum, `+` og `\` á norsku, `ß` og `´` á þýsku, `'` og `¡` á spænsku og `-` og `^` á japönsku (JIS). `Super + K` sýnir þá eins og lyklaborðið þitt prentar þá. Á JIS er `Super + ^` það sama og `Super + Equal`, á meðan `Super + Shift + -` (sem slær inn `=`) er `Super + Shift + Minus`. Kvörðun skjás og lykilorðastjórinn nota `/`; á útlitum sem slá aðeins inn `/` með Shift, eins og flest evrópsk gera, nota þeir í staðinn takkann vinstra megin við hægri Shift (`-` á dönsku og þýsku).

### Gluggahópar

| Flýtilykill | Virkni |
| --- | --- |
| `Super + G` | Víxla hópun glugga |
| `Super + Alt + G` | Færa glugga úr hópun |
| `Super + Alt + Tab` | Fara á milli glugga í hópun |
| `Super + Alt + Shift + Tab` | Fara afturábak á milli glugga í hópun |
| `Super + Alt + Scroll Wheel` | Fara á milli glugga í hópun |
| `Super + Alt + 1/2/3/4/5` | Hoppa á ákveðinn glugga í hópun |
| `Super + Alt + Arrow` | Færa glugga inn í hópun í átt örvarinnar, þar á meðal einn á skjánum á þeirri hlið |
| `Super + Ctrl + Left/Right` | Fara á milli glugga innan í flísahópi |

## Kerfisstýringar

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Hljóðspjald    |
| `Super + Ctrl + B`           | Bluetooth-spjald    |
| `Super + Ctrl + N`           | Wifi-/netspjald    |
| `Super + Ctrl + D`           | Skjáspjald    |
| `Super + Ctrl + P`           | Orkuspjald    |
| `Super + Ctrl + X`           | Umboðsmannaspjald    |
| `Super + Ctrl + Alt + D`           | Dagatalsspjald    |
| `Super + Ctrl + Alt + E`           | Heimsurtímasspjald    |
| `Super + Ctrl + 1-9`           | Víxla spjaldi á stikunni eftir stöðu    |
| `Super + Ctrl + S` | Deilingarvalmynd (í gegnum LocalSend) |
| `Super + Ctrl + C` | Upptökuvalmynd (skjámynd, upptaka, litaval) |
| `Super + Ctrl + O` | Víxlavalmynd |
| `Super + Ctrl + H` | Vélbúnaðarvalmynd |
| `Super + Ctrl + E` | Emoji-val |
| `Super + Ctrl + .` | Umkóða miðla |
| `Super + Shift + Ctrl + A` | Ræsa sjálfgefna umboðsmanninn þinn |
| `Power` key | Kerfisvalmynd |
| `Super + Shift + Copilot` key | Omarchy-valmynd |

## Stillingar

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Hámarksbirta skjás |
| `Shift + Brightness Down` | Lágmarksbirta skjás |
| `Alt + Brightness Up/Down` | Nákvæmar 1% birtubreytingar |
| `Alt + Volume Up/Down` | Nákvæmar 1% hljóðstyrksbreytingar |
| `Keyboard Brightness Up/Down` | Baklýsing lyklaborðs bjartari/daufari |
| `Keyboard Backlight` | Fara í gegnum stig baklýsingar lyklaborðs |
| `Ctrl + Brightness Up/Down` | Baklýsing lyklaborðs bjartari/daufari, á lyklaborðum án eigin takka |
| `Mic Mute` | Þagga hljóðnemann |
| `Shift + Mute` | Skipta um hljóðúttak |
| `Touchpad Toggle` | Kveikja eða slökkva á snertiborðinu |
| `Display` key | Fara í gegnum útlit vinnusvæðis |
| `Alt + Play` | Næsta lag |
| `Alt + Shift + Play` | Fyrra lag |

## Að ræsa forrit

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Super + Return`           | Útstöð    |
| `Super + Alt + Return` | Tmux-útstöð |
| `Super + Ctrl + Return` | Herdr (umboðsmannastjóri) |
| `Super + Shift + Return` eða `Super + Shift + B`  | Vafri    |
| `Super + Shift + Alt + B`           | Vafri (einka/huliðs)    |
| `Super + Shift + F`           | Skráarstjóri    |
| `Super + Shift + Alt + F`           | Skráarstjóri í cwd útstöðvarinnar    |
| `Super + Shift + M`           | Tónlist (Spotify)    |
| `Super + Shift + Alt + M`           | Tónlist (cliamp)    |
| `Super + Shift + /`           | Lykilorðastjóri (1password)    |
| `Super + Shift + Q` eða `Calculator` key  | Reiknivél (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, þegar það hefur verið sett upp)    |
| `Super + Shift + T`           | Virkni (btop)    |
| `Super + Shift + N`           | Ritill (Plain, eða sjálfgefni ritillinn sem þú valdir)  |
| `Super + Shift + C`           | Dagatal ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | Tölvupóstur ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Nýr tölvupóstur ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | Gervigreind (ChatGPT)  |
| `Super + Shift + Alt + A`           | Gervigreind (Grok)  |
| `Super + Shift + G`           | Skilaboðaforrit (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Skilaboðaforrit (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Skilaboðaforrit (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Ritun (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (nýr póstar) |
| `Super + Shift + Y`           | YouTube |

Breyttu flýtilyklum eða bættu þeim við undir _Uppsetning > Lyklaborð > Lyklabindingar_.

Í Kínaútgáfunni fara flýtilyklar fyrir þjónustur sem virka ekki á meginlandi Kína til staðbundinna staðgengla þeirra: `Super + Shift + A` opnar DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap og `Super + Shift + X` Weibo. Flýtilyklarnir fyrir Spotify, Signal, HEY, WhatsApp, Google Messages og Google Photos eru skildir eftir óbundnir þar.

## Alhliða klemmuspjald

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Super + A`           | Velja allt í forritum sem styðja `Ctrl + A`    |
| `Super + C`           | Afrita    |
| `Super + X`           | Klippa (ekki í útstöð)    |
| `Super + V`           | Líma    |
| `Super + Ctrl + V`           | Klemmuspjaldsstjóri    |

Þessir virka alls staðar, þar á meðal í útstöðinni. Sjá [klemmuspjald](11-unified-clipboard-history.md).

## Upptaka

| Flýtilykill              | Virkni                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Skjámynd                      |
| `Super + Ctrl + Alt + C`            | Skjámynd (sama mynd, fyrir lyklaborð án Print Screen-takka) |
| `Super + Ctrl + C` | Upptökuvalmynd |
| `Alt + Print Screen`            | Skjáupptaka                     |
| `Super + Shift + Ctrl + Alt + C` | Skjáupptaka án hljóðs, sleppir valmyndinni (ýttu aftur til að stöðva) |
| `Super + Print Screen` | Litaval |
| `Super + Ctrl + Print Screen` | Textaútdráttur á klemmuspjald |
| `Super + Alt + [` | Gera yfirlögn vefmyndavélar minni meðan á upptöku stendur |
| `Super + Alt + ]` | Gera yfirlögn vefmyndavélar stærri meðan á upptöku stendur |
| `Alt + Shift + L` | Afrita núverandi URL úr vefforriti eða vafra |
| `Alt + Shift + D` | Sækja myndbandið á núverandi síðu í `~/Videos` |
| `Alt + Space` | Byrja/stöðva innlestur (krefst _Uppsetning > Sjálfgefið > Innlestur_) |
| `Right Alt` | Haltu inni til að lesa inn (krefst _Uppsetning > Sjálfgefið > Innlestur_) |

Með skjáupptökum spyr flýtilykillinn fyrst hvaða hljóð þú vilt, byrjar síðan upptöku. Ýttu á hann aftur til að stöðva. Sjá [skjámyndir og upptaka](14-screenshots-recording.md) fyrir nánari upplýsingar.

Allir upptökumöguleikar eru líka aðgengilegir undir _Kveikja > Upptaka_ í Omarchy-valmyndinni (`Super + Space`).

## Tilkynningar

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Super + ,` | Bregðast við nýjustu tilkynningu: opna hana eða ýta á eina hnappinn hennar, velja úr valkostum hennar eða vísa henni frá þegar hún hefur enga  |
| `Super + Shift + ,` | Vísa öllum tilkynningum frá |
| `Super + Ctrl + ,` | Stýra tilkynningum með lyklaborðinu  |
| `Super + Alt + ,` | Vísa nýjustu tilkynningu frá  |
| `Super + Shift + Alt + ,` | Opna tilkynningasögu  |
| `Super + Ctrl + Alt + ,` | Víxla þöggun tilkynninga  |

## Stíll

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Velja nýtt þema (einnig `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Velja bakgrunn þema (einnig `Super + Ctrl + Space`) |
| `Super + Backspace` | Víxla gagnsæi á glugga |
| `Super + Ctrl + Backspace` | Víxla ferningslaga hlutfalli fyrir einn glugga |

Bættu við þínum eigin bakgrunnsmyndum með _Útlit > Bakgrunnur > Setja upp_ í Omarchy-valmyndinni.

Allir stílmöguleikar eru líka aðgengilegir undir _Útlit_ í Omarchy-valmyndinni (`Super + Space`).

## Víxlar

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Víxla læsingu í aðgerðaleysi |
| `Super + Ctrl + Delete` | Víxla skjá fartölvu kveikt/slökkt |
| `Super + Ctrl + Alt + Delete` | Víxla speglun á skjá fartölvu |
| `Super + Shift + Space` | Víxla efstu stikunni  |
| `Shift + Play` | Skipta yfir í næsta miðlunargjafa |
| `Super + Shift + Backspace` | Víxla bilum á milli glugga |
| `Super + Ctrl + Alt + F` | Víxla fullum skjá skjáborðs (efsta stika + bil á milli glugga) |

## Áminningar

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Stilla áminningu  |
| `Super + Ctrl + Alt + R` | Sjá allar áminningar  |
| `Super + Ctrl + Shift + R` | Hreinsa allar áminningar  |

## Tilkynningar

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Sýna tíma sem tilkynningu  |
| `Super + Ctrl + Alt + B` | Sýna rafhlöðu sem tilkynningu  |
| `Super + Ctrl + Alt + W` | Víxla veðri sem tilkynningu  |

## Tmux

Flestir Tmux-flýtilyklar byrja á forskeytistakkanum: ýttu á hann, slepptu og ýttu síðan á næsta takka. Forskeytið er `Ctrl + Space` (`Ctrl + B` virkar líka). Þú getur breytt þessum flýtilyklum í `~/.config/tmux/tmux.conf`. Sjá [útstöð](25-terminal.md#tmux) fyrir hvað Tmux er.

### Spjöld

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Prefix + v` | Skipta spjaldi við hliðina (lóðrétt) |
| `Prefix + h` | Skipta spjaldi fyrir neðan (lárétt) |
| `Prefix + x` | Drepa spjald |
| `Prefix + z` | Víxla aðdrætti spjalds (fullur skjár) |
| `Alt + Return` | Skipta spjaldi fyrir neðan (ekkert forskeyti) |
| `Alt + Shift + Return` | Skipta spjaldi við hliðina (ekkert forskeyti) |
| `Alt + Escape` | Drepa spjald (ekkert forskeyti) |
| `Ctrl + Alt + Arrows` | Fara á milli spjalda |
| `Ctrl + Alt + Shift + Arrows` | Breyta stærð spjalda |

### Gluggar

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nýr gluggi |
| `Prefix + k` | Drepa glugga |
| `Prefix + r` | Endurnefna glugga |
| `Alt + 1-9` | Fara á ákveðinn glugga |
| `Alt + Arrow Left/Right` | Fara á milli glugga |
| `Alt + Shift + Arrow Left/Right` | Færa glugga til vinstri/hægri |

### Lotur

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Prefix + C` | Ný lota |
| `Prefix + K` | Drepa lotu |
| `Prefix + R` | Endurnefna lotu |
| `Prefix + N` | Næsta lota |
| `Prefix + P` | Fyrri lota |
| `Alt + Arrow Up/Down` | Fara á milli lota |
| `Prefix + s` | Lista lotur |
| `Prefix + d` | Aftengjast lotu |

### Afritunarhamur (í vi-stíl)

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Prefix + [` | Fara í afritunarham |
| `v` | Byrja val (í afritunarham) |
| `y` | Afrita val (í afritunarham) |

### Almennt

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Prefix + q` | Endurhlaða stillingum |
| `Prefix + ?` | Sýna Tmux-flýtilykla |
| `Prefix + :` | Skipanahvetning |

### Tmux-útlitsföll

Þessi föll verður að keyra inni í Tmux-lotu. Sjá [Tmux-útlitsföll](25-terminal.md#tmux-layout-functions) fyrir hvernig hvert þeirra lítur út.

| Skipun | Virkni |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Búa til þróunarútlit með ritli, gervigreind og útstöð |
| `tdlm <ai> [<second_ai>]` | Búa til þróunarútlit á hverja undirmöppu |
| `tds` | Búa til þróunarferning með ritli, mismunavaktara, útstöð og opencode |
| `tsl <count> <command>` | Búa til útlit með mörgum spjöldum sem sveimur |

## Ghostty-útstöð

Ghostty er ein af [útstöðvunum](25-terminal.md) sem þú getur sett upp með _Setja upp > Útstöð_ í Omarchy-valmyndinni.

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Ný skipting fyrir neðan |
| `Ctrl + Shift + O` | Ný skipting við hliðina |
| `Ctrl + Alt + Arrows` | Fara á milli skiptinga |
| `Super + Ctrl + Shift + Arrows` | Breyta stærð skiptingar um 10 línur |
| `Super + Ctrl + Shift + Alt + Arrows` | Breyta stærð skiptingar um 100 línur |
| `Ctrl + Shift + T` | Nýr flipi  |
| `Ctrl + Shift + Arrows` | Fara á milli flipa |
| `Alt + Numbers` | Fara á ákveðinn flipa |
| `Shift + Pg Up/Down` | Skruna söguna |
| `Ctrl + Left mouse` | Opna tengil í vafra |

## Skráarstjóri

| Flýtilykill              | Virkni                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Fara á slóð                     |
| `Space`               | Forskoða skrá (örvar fletta) |
| `Alt + Up`       | Fara upp í yfirmöppu        |

## Neovim (með lazyvim)

### Leiðsögn

| Flýtilykill                   | Virkni                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Sýna skipanavalkosti            |
| `Space Space`              | Opna skrá með óskýrri leit      |
| `Space E`                  | Víxla hliðarstiku                  |
| `Space G G`                | Sýna git-stýringar               |
| `Space S G`                | Leita í innihaldi skráar             |
| `Ctrl + W W`               | Hoppa á milli hliðarstiku og ritils |
| `Ctrl + Left/right arrow`  | Breyta stærð hliðarstiku          |
| `Shift + H`                      | Fara á vinstri skráarflipa             |
| `Shift + L`                      | Fara á hægri skráarflipa            |
| `Space B D`                | Loka skráarflipa                  |

### Meðan í hliðarstiku

| Flýtilykill                   | Virkni                        |
| ------------------------ | ------------------------------- |
| `A`                        | Bæta við nýrri skrá í yfirmöppu      |
| `Shift + A`                | Bæta við nýrri undirmöppu í yfirmöppu    |
| `D`                        | Eyða auðkenndri skrá/möppu     |
| `M`                        | Færa auðkennda skrá/möppu       |
| `R`                        | Endurnefna auðkennda skrá/möppu     |
| `?`                        | Sýna hjálp fyrir allar skipanir      |

[Sjá alla Neovim-flýtilyklana sem LazyVim stillir](https://www.lazyvim.org/keymaps).

## Flýti-emoji

Þú getur notað `Super + Ctrl + E` til að sýna fullkomið emoji-val sem slær valið þitt beint inn í forritið sem þú ert í, eða þú getur notað þessa flýtiaðgangsmöguleika. Ýttu á `Shift + CapsLock`, slepptu og sláðu síðan inn tvo takkana sem fylgja.

| Flýtilykill       | EM | Vísbending       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | bros      |
| `Shift + CapsLock M C` | 😂 | grátur        |
| `Shift + CapsLock M L` | 😍 | ást       |
| `Shift + CapsLock M V` | ✌️ | sigur    |
| `Shift + CapsLock M H` | ❤️ | hjarta      |
| `Shift + CapsLock M Y` | 👍 | já        |
| `Shift + CapsLock M N` | 👎 | nei         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | ósk       |
| `Shift + CapsLock M R` | 🤘 | rokk       |
| `Shift + CapsLock M K` | 😘 | koss       |
| `Shift + CapsLock M E` | 🙄 | augnaráll    |
| `Shift + CapsLock M I` | 😉 | blikk       |
| `Shift + CapsLock M P` | 🙏 | biðja |
| `Shift + CapsLock M D` | 🤤 | slefa      |
| `Shift + CapsLock M M` | 💰 | peningar      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | skál      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | kveðja |
| `Shift + CapsLock M A` |💪 | handleggur |
| `Shift + CapsLock M B` |🤯 | sprenging |

## Flýtiútfyllingar

| Flýtilykill       | Útfylling       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Nafnið þitt (eins og það var slegið inn við uppsetningu)  |
| `Shift + CapsLock Space E` | Netfangið þitt (eins og það var slegið inn við uppsetningu)  |

Þú getur bætt við fleiri af þínum eigin með því að breyta `~/.XCompose` og keyra síðan `omarchy restart xcompose` í útstöðinni til að breytingarnar verði teknar upp.
