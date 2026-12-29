# Flýtilyklar

Þetta er yfirlit yfir alla flýtilykla sem Omarchy setur upp. Þú þarft ekki að læra þá utanbókar: `Super + K` sýnir alla helstu flýtilyklana á skjánum (`Super + Alt + K` fyrir Tmux-lyklana og `Super + Ctrl + K` fyrir Herdr-lyklana). Ef þú ert rétt að byrja skaltu fyrst lesa [gluggar og vinnusvæði](08-navigation.md).

Super er Windows-lykillinn á PC-lyklaborði og Command á Mac-lyklaborði.

## Hvernig flýtilyklar eru skipulagðir

Hver flýtilykill er á plani, ákveðið af breytilyklum hans, og hvert plan hefur eitt hlutverk. Það heldur flýtilyklunum frá því að renna saman, og það þýðir að þú getur yfirleitt giskað á hvar eitthvað er.

| Plan | Hvað er þar | Dæmi |
| --- | --- | --- |
| `Super + key` | Kerfið: gluggar, vinnusvæði, útlit og kjaravalmyndir | `Super + Space` Omarchy-valmynd, `Super + W` loka glugga, `Super + F` fullur skjár |
| `Super + Shift + key` | Forrit | `Super + Shift + B` vafri, `Super + Shift + E` tölvupóstur, `Super + Shift + N` ritill |
| `Super + Ctrl + key` | Spjöld og kerfisvalmyndir | `Super + Ctrl + A` hljóð, `Super + Ctrl + N` net, `Super + Ctrl + C` upptökuvalmynd |
| `Super + Ctrl + Alt + key` | Flýtivirkni og tilkynningar | `Super + Ctrl + Alt + T` sýna klukku, `Super + Ctrl + Alt + B` rafhlaða, `Super + Ctrl + Alt + C` skjámynd |

Að bæta `Alt` við flýtilykil gefur þér afbrigði af sama hlut, aldrei eitthvað óskylt:

- `Super + Shift + B` opnar vafrann; `Super + Shift + Alt + B` opnar einkaglugga
- `Super + Shift + E` opnar tölvupóst; `Super + Shift + Alt + E` byrjar nýjan
- `Super + F` fer á fullan skjá; `Super + Alt + F` fer í fulla breidd
- `Super + Ctrl + C` opnar upptökuvalmyndina; `Super + Ctrl + Alt + C` sleppir valmyndinni og tekur skjámynd

Þegar þú bætir við flýtilykli:

1. Veldu planið út frá því hvað það gerir, veldu síðan lykilinn.
2. Ekki færa núverandi flýtilykil til að búa til pláss. Finndu lausan lykil á rétta planinu.
3. Notaðu `Alt` aðeins fyrir afbrigði af flýtilyklinum án þess.

Nokkrir flýtilyklar brjóta þessar reglur vegna þess að það er þægilegt. `Shift` með ör eða `Tab` færir eða snýr við í stað þess að opna forrit, og `Print`, miðlunarlyklarnir, `Alt + Tab` og `Ctrl + Alt + Del` virka eins og þeir gera alls staðar annars staðar. Þeir eru undantekningar, ekki mynstur til að fylgja.

Ef sjálfgefin stilling hentar þér ekki (segjum að þú viljir `Super + Shift + S` fyrir skjámyndir eins og í Windows), skaltu endurbinda hana undir _Setup > Keyboard > Keybindings_ í Omarchy-valmyndinni.

## Leiðsögn

Sjá [gluggar og vinnusvæði](08-navigation.md) fyrir yfirferð yfir þessa.

### Valmyndir og hjálp

| Flýtilykill | Virkni |
| --- | --- |
| `Super + Space` | Omarchy-valmynd (forrit og allt annað) |
| `Super + Alt + Space` | Forritayfirlit |
| `Super + D` | Byrja eða hætta að tala við Omi (segðu „stop“ til að ljúka) |
| `Super + Escape` | Kerfisvalmynd (sofna, endurræsa o.s.frv.) |
| `Super + Ctrl + L` | Læsa tölvu |
| `Super + K` | Sýna alla flýtilykla |
| `Super + Alt + K` | Sýna tmux-flýtilykla |
| `Super + Ctrl + K` | Sýna herdr-flýtilykla |
| `Super + I` | Skipta um inntakstungumál (þegar fleiri en eitt útlit eða inntaksaðferð er til staðar) |
| `Super + Shift + I` | Skipta aftur um inntakstungumál |

### Gluggar og fókus

| Flýtilykill | Virkni |
| --- | --- |
| `Super + W` or `Super + Q` | Loka glugga |
| `Ctrl + Alt + Del` | Loka öllum gluggum |
| `Super + M` | Lágmarka glugga í dokkinn |
| `Super + T` | Skipta glugga á milli flísa/fljótandi |
| `Super + J` | Skipta um stöðu glugga (lárétt/lóðrétt) |
| `Super + O` | Skipta glugga yfir í klístraðan og fljótandi ham |
| `Super + F` | Fara á fullan skjá |
| `Super + Alt + F` | Fara í fulla breidd |
| `Super + Ctrl + F` | Fara á fullan skjá inni í glugga |
| `Super + Arrow` | Færa fókus á glugga í átt örvarinnar og fara yfir á skjáinn þeim megin við jaðar skjásins |
| `Super + Shift + Arrow` | Skipta glugga við annan í átt örvarinnar, þar með talinn glugga á skjánum þeim megin |
| `Super + Left Mouse` | Draga glugga um |
| `Super + Right Mouse` | Breyta stærð glugga |
| `Alt + Tab` | Fara áfram í gegnum glugga á virka vinnusvæðinu |
| `Alt + Shift + Tab` | Fara aftur á bak í gegnum glugga á virka vinnusvæðinu |

### Útlit

| Flýtilykill | Virkni |
| --- | --- |
| `Super + L` | Fara í gegnum útlitin dwindle, floating og scrolling |
| `Super + Alt + L` | Fara í gegnum útlitin í öfugri röð |

### Vinnusvæði

| Flýtilykill | Virkni |
| --- | --- |
| `Super + 1…9/0` | Hoppa á tiltekið vinnusvæði (0 er 10) á skjánum sem er í fókus |
| `Super + Tab` | Hoppa á næsta vinnusvæði á skjánum sem er í fókus |
| `Super + Shift + Tab` | Hoppa á fyrra vinnusvæði á skjánum sem er í fókus |
| `Super + Ctrl + Tab` | Hoppa á fyrra vinnusvæði á skjánum sem er í fókus |
| `Super + Shift + 1…9/0` | Færa glugga á vinnusvæði á skjánum sem er í fókus |
| `Super + Shift + Alt + 1…9/0` | Færa glugga á vinnusvæði á skjánum sem er í fókus án þess að fylgja eftir |
| `Super + Scroll Wheel` | Skruna í gegnum vinnusvæði á skjánum sem er í fókus |
| `Super + S` | Kveikja/slökkva á fullu kladdasvæði |
| `Super + Alt + S` | Færa glugga á fullt kladdasvæði |
| `Super + U` | Sýna eða fela vinnusvæði umboðsmanna, þar sem umboðsmenn vinna án þess að vera fyrir þér |
| `Super + the key above Tab` (grave on US layouts) | Kveikja/slökkva á Quake-stjórnborði |
| `Super + Shift + the key above Tab` (grave on US layouts) | Færa glugga á Quake-stjórnborð |

Á snertifleti skipta þriggja og fjögurra fingra strjúkingar um vinnusvæði, færa glugga og opna valmyndina og Quake-stjórnborðið; sjá [lyklaborð, mús og snertiflötur](35-keyboard-mouse-trackpad.md) fyrir látbragðið.

### Skjáir og aðdráttur

| Flýtilykill | Virkni |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Færa glugga á skjáinn í þá átt |
| `Super + Shift + Alt + Arrows` | Færa vinnusvæði á skjáinn í þá átt |
| `Ctrl + Alt + Tab`| Fara áfram með fókus í gegnum skjái |
| `Ctrl + Alt + Shift + Tab`| Fara aftur á bak með fókus í gegnum skjái |
| `Super + /` | Fara áfram í gegnum kvörðunarmöguleika skjás |
| `Super + Alt + /` | Fara aftur á bak í gegnum kvörðunarmöguleika skjás |
| `Super + Ctrl + Z` | Auka aðdrátt á skjá (endurtaka fyrir meiri aðdrátt) |
| `Super + Ctrl + Alt + Z` | Draga aðdrátt alveg út af skjá |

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

Stærðarbreyting notar tvo lyklana hægra megin við 0, hvað sem lyklaborðið þitt prentar á þá: `-` og `=` á bandarískum lyklaborðum, `+` og `´` á dönskum og sænskum, `+` og `\` á norskum, `ß` og `´` á þýskum, `'` og `¡` á spænskum og `-` og `^` á japönskum (JIS). `Super + K` listar þá eins og lyklaborðið þitt prentar þá. Á JIS er `Super + ^` sama og `Super + Equal`, en `Super + Shift + -` (sem skrifar `=`) er `Super + Shift + Minus`. Kvörðun skjás og lykilorðastjórinn nota `/`; á útlitum sem skrifa `/` aðeins með Shift, eins og flest evrópsk gera, nota þau lykilinn vinstra megin við hægri Shift í staðinn (`-` á dönsku og þýsku).

### Gluggahópar

| Flýtilykill | Virkni |
| --- | --- |
| `Super + G` | Kveikja/slökkva á gluggahópun |
| `Super + Alt + G` | Færa glugga út úr hópun |
| `Super + Alt + Tab` | Fara á milli glugga í hópun |
| `Super + Alt + Shift + Tab` | Fara aftur á bak á milli glugga í hópun |
| `Super + Alt + Scroll Wheel` | Fara á milli glugga í hópun |
| `Super + Alt + 1/2/3/4/5` | Hoppa á tiltekinn glugga í hópun |
| `Super + Alt + Arrow` | Færa glugga inn í hópun í átt örvarinnar, þar með talinn glugga á skjánum þeim megin |
| `Super + Ctrl + Left/Right` | Fara á milli glugga inni í flísahópi |

## Kerfisstýringar

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Hljóðspjald    |
| `Super + Ctrl + B`           | Bluetooth-spjald    |
| `Super + Ctrl + N`           | Wifi/netspjald    |
| `Super + Ctrl + D`           | Skjáspjald    |
| `Super + Ctrl + P`           | Orkuspjald    |
| `Super + Ctrl + X`           | Umboðsmannaspjald    |
| `Super + Ctrl + Alt + D`           | Dagatalsspjald    |
| `Super + Ctrl + Alt + E`           | Heimsklukkuspjald    |
| `Super + Ctrl + 1-9`           | Kveikja/slökkva á stikaspjaldi eftir stöðu    |
| `Super + Ctrl + S` | Deilivalmynd (í gegnum LocalSend) |
| `Super + Ctrl + C` | Upptökuvalmynd (skjámynd, upptaka, litaveljari) |
| `Super + Ctrl + O` | Skiptivalmynd |
| `Super + Ctrl + H` | Vélbúnaðarvalmynd |
| `Super + Ctrl + E` | Emoji-veljari |
| `Super + Ctrl + .` | Umbreyta miðlum |
| `Super + Shift + Ctrl + A` | Ræsa sjálfgefna umboðsmanninn þinn |
| `Power` lykill | Kerfisvalmynd |
| `Super + Shift + Copilot` lykill | Omarchy-valmynd |

## Stillingar

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Hámarksbirta skjás |
| `Shift + Brightness Down` | Lágmarksbirta skjás |
| `Alt + Brightness Up/Down` | Nákvæmar 1% birtubreytingar |
| `Alt + Volume Up/Down` | Nákvæmar 1% hljóðstyrksbreytingar |
| `Keyboard Brightness Up/Down` | Baklýsing lyklaborðs bjartari/daufari |
| `Keyboard Backlight` | Fara í gegnum stig baklýsingar lyklaborðs |
| `Ctrl + Brightness Up/Down` | Baklýsing lyklaborðs bjartari/daufari, á lyklaborðum án eigin lykla |
| `Mic Mute` | Þagga hljóðnemann |
| `Shift + Mute` | Skipta um hljóðúttak |
| `Touchpad Toggle` | Kveikja eða slökkva á snertifletinum |
| `Display` lykill | Fara í gegnum útlit vinnusvæðis |
| `Alt + Play` | Næsta lag |
| `Alt + Shift + Play` | Fyrra lag |

## Að ræsa forrit

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Super + Return`           | Útstöð    |
| `Super + Alt + Return` | Tmux-útstöð |
| `Super + Ctrl + Return` | Herdr (umboðsmannastjóri) |
| `Super + Shift + Return` or `Super + Shift + B`  | Vafri    |
| `Super + Shift + Alt + B`           | Vafri (einka/incognito)    |
| `Super + Shift + F`           | Skráarstjóri    |
| `Super + Shift + Alt + F`           | Skráarstjóri í cwd útstöðvarinnar    |
| `Super + Shift + M`           | Tónlist (Spotify)    |
| `Super + Shift + Alt + M`           | Tónlist (cliamp)    |
| `Super + Shift + /`           | Lykilorðastjóri (1password)    |
| `Super + Shift + Q` or `Calculator` lykill  | Reiknivél (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, þegar það er sett upp)    |
| `Super + Shift + T`           | Virkni (btop)    |
| `Super + Shift + N`           | Ritill (Plain, eða sjálfgefni ritillinn sem þú valdir)  |
| `Super + Shift + C`           | Dagatal ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | Tölvupóstur ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Nýr tölvupóstur ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Skilaboð (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Skilaboð (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Skilaboð (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Ritun (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (ný færsla) |
| `Super + Shift + Y`           | YouTube |

Breyttu eða bættu við flýtilyklum undir _Setup > Keyboard > Keybindings_.

Í Kína-útgáfunni fara flýtilyklarnir fyrir þjónustur sem virka ekki á meginlandi Kína til staðbundinna staðgengla þeirra: `Super + Shift + A` opnar DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap og `Super + Shift + X` Weibo. Flýtilyklarnir fyrir Spotify, Signal, HEY, WhatsApp, Google Messages og Google Photos eru skildir eftir óbundnir þar.

## Alhliða klippiborð

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Super + A`           | Velja allt í forritum sem styðja `Ctrl + A`    |
| `Super + C`           | Afrita    |
| `Super + X`           | Klippa (ekki í útstöð)    |
| `Super + V`           | Líma    |
| `Super + Ctrl + V`           | Klippiborðsstjóri    |

Þetta virkar alls staðar, líka í útstöðinni. Sjá [klippiborð](11-unified-clipboard-history.md).

## Upptaka

| Flýtilykill              | Virkni                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Skjámynd                      |
| `Super + Ctrl + Alt + C`            | Skjámynd (sama mynd, fyrir lyklaborð án Print Screen-lykils) |
| `Super + Ctrl + C` | Upptökuvalmynd |
| `Alt + Print Screen`            | Skjáupptaka                     |
| `Super + Shift + Ctrl + Alt + C` | Skjáupptaka án hljóðs, sleppir valmyndinni (ýttu aftur til að stöðva) |
| `Super + Print Screen` | Litaveljari |
| `Super + Ctrl + Print Screen` | Textaútdráttur á klippiborð |
| `Super + Alt + [` | Minnka yfirlag vefmyndavélar meðan á upptöku stendur |
| `Super + Alt + ]` | Stækka yfirlag vefmyndavélar meðan á upptöku stendur |
| `Alt + Shift + L` | Afrita núverandi URL úr vefforriti eða vafra |
| `Alt + Shift + D` | Sækja myndbandið á núverandi síðu í `~/Videos` |
| `Alt + Space` | Byrja/stöðva innlestur (krefst _Setup > Defaults > Dictation_) |
| `Right Alt` | Halda inni til að lesa inn (krefst _Setup > Defaults > Dictation_) |

Með skjáupptökum spyr flýtilykillinn fyrst hvaða hljóð þú vilt, byrjar síðan upptökuna. Ýttu á hann aftur til að stöðva. Sjá [skjámyndir og upptaka](14-screenshots-recording.md) fyrir nánari upplýsingar.

Allir upptökumöguleikar eru líka aðgengilegir undir _Trigger > Capture_ í Omarchy-valmyndinni (`Super + Space`).

## Tilkynningar

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Super + ,` | Bregðast við nýjustu tilkynningu: opna hana eða ýta á eina hnappinn hennar, velja úr valkostum hennar eða loka henni þegar hún hefur enga  |
| `Super + Shift + ,` | Loka öllum tilkynningum |
| `Super + Ctrl + ,` | Stjórna tilkynningum með lyklaborðinu  |
| `Super + Alt + ,` | Loka nýjustu tilkynningu  |
| `Super + Shift + Alt + ,` | Opna tilkynningasögu  |
| `Super + Ctrl + Alt + ,` | Kveikja/slökkva á þöggun tilkynninga  |

## Stíll

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Velja nýtt þema (líka `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Velja bakgrunn þema (líka `Super + Ctrl + Space`) |
| `Super + Backspace` | Kveikja/slökkva á gegnsæi glugga |
| `Super + Ctrl + Backspace` | Kveikja/slökkva á ferköntuðu hlutfalli fyrir einn glugga |

Bættu við þínum eigin bakgrunnsmyndum með _Appearance > Background > Install_ í Omarchy-valmyndinni.

Allir stílmöguleikar eru líka aðgengilegir undir _Appearance_ í Omarchy-valmyndinni (`Super + Space`).

## Skiptar

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Kveikja/slökkva á læsingu í aðgerðaleysi |
| `Super + Ctrl + Delete` | Kveikja/slökkva á skjá fartölvu |
| `Super + Ctrl + Alt + Delete` | Kveikja/slökkva á speglun skjás fartölvu |
| `Super + Shift + Space` | Kveikja/slökkva á efstu stikunni  |
| `Shift + Play` | Skipta yfir í næsta miðlagjafa |
| `Super + Shift + Backspace` | Kveikja/slökkva á bilum milli glugga |
| `Super + Ctrl + Alt + F` | Kveikja/slökkva á fullskjásborði (efsta stika + bil milli glugga) |

## Áminningar

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Stilla áminningu  |
| `Super + Ctrl + Alt + R` | Sjá allar áminningar  |
| `Super + Ctrl + Shift + R` | Hreinsa allar áminningar  |

## Stuttar tilkynningar

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Sýna klukkuna sem tilkynningu  |
| `Super + Ctrl + Alt + B` | Sýna rafhlöðu sem tilkynningu  |
| `Super + Ctrl + Alt + W` | Kveikja/slökkva á veðri sem tilkynningu  |

## Tmux

Flestir Tmux-flýtilyklar byrja á forskeytislyklinum: ýttu á hann, slepptu og ýttu síðan á næsta lykil. Forskeytið er `Ctrl + Space` (`Ctrl + B` virkar líka). Þú getur breytt þessum flýtilyklum í `~/.config/tmux/tmux.conf`. Sjá [útstöð](25-terminal.md#tmux) fyrir hvað Tmux er.

### Rúður

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Prefix + v` | Skipta rúðu við hliðina (lóðrétt) |
| `Prefix + h` | Skipta rúðu fyrir neðan (lárétt) |
| `Prefix + x` | Drepa rúðu |
| `Prefix + z` | Kveikja/slökkva á aðdrætti rúðu (fullur skjár) |
| `Alt + Return` | Skipta rúðu fyrir neðan (án forskeytis) |
| `Alt + Shift + Return` | Skipta rúðu við hliðina (án forskeytis) |
| `Alt + Escape` | Drepa rúðu (án forskeytis) |
| `Ctrl + Alt + Arrows` | Fara á milli rúða |
| `Ctrl + Alt + Shift + Arrows` | Breyta stærð rúða |

### Gluggar

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nýr gluggi |
| `Prefix + k` | Drepa glugga |
| `Prefix + r` | Endurnefna glugga |
| `Alt + 1-9` | Fara á tiltekinn glugga |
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

### Afritunarhamur (vi-stíll)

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
| `Prefix + :` | Skipanalína |

### Tmux-útlitsföll

Þessi föll verður að keyra inni í Tmux-lotu. Sjá [Tmux-útlitsföll](25-terminal.md#tmux-layout-functions) fyrir hvernig hvert þeirra lítur út.

| Skipun | Virkni |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Búa til þróunarútlit með ritli, AI og útstöð |
| `tdlm <ai> [<second_ai>]` | Búa til þróunarútlit fyrir hverja undirmöppu |
| `tds` | Búa til þróunarferning með ritli, diff-vaktara, útstöð og opencode |
| `tsl <count> <command>` | Búa til fjölrúðu sveimútlit |

## Ghostty-útstöð

Ghostty er ein af [útstöðvunum](25-terminal.md) sem þú getur sett upp með _Install > Terminal_ í Omarchy-valmyndinni.

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Ný skipting fyrir neðan |
| `Ctrl + Shift + O` | Ný skipting við hliðina |
| `Ctrl + Alt + Arrows` | Fara á milli skiptinga |
| `Super + Ctrl + Shift + Arrows` | Breyta stærð skiptingar um 10 línur |
| `Super + Ctrl + Shift + Alt + Arrows` | Breyta stærð skiptingar um 100 línur |
| `Ctrl + Shift + T` | Nýr flipi  |
| `Ctrl + Shift + Arrows` | Fara á milli flipa |
| `Alt + Numbers` | Fara á tiltekinn flipa |
| `Shift + Pg Up/Down` | Skruna í gegnum söguna |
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
| `Space`                    | Sýna skipunarmöguleika            |
| `Space Space`              | Opna skrá með loðinni leit      |
| `Space E`                  | Kveikja/slökkva á hliðarstiku                  |
| `Space G G`                | Sýna git-stýringar               |
| `Space S G`                | Leita í innihaldi skráa             |
| `Ctrl + W W`               | Hoppa á milli hliðarstiku og ritils |
| `Ctrl + Left/right arrow`  | Breyta stærð hliðarstiku          |
| `Shift + H`                      | Fara á skráarflipa til vinstri             |
| `Shift + L`                      | Fara á skráarflipa til hægri            |
| `Space B D`                | Loka skráarflipa                  |

### Í hliðarstikunni

| Flýtilykill                   | Virkni                        |
| ------------------------ | ------------------------------- |
| `A`                        | Bæta við nýrri skrá í yfirmöppu      |
| `Shift + A`                | Bæta við nýrri undirmöppu í yfirmöppu    |
| `D`                        | Eyða auðkenndri skrá/möppu     |
| `M`                        | Færa auðkennda skrá/möppu       |
| `R`                        | Endurnefna auðkennda skrá/möppu     |
| `?`                        | Sýna hjálp fyrir allar skipanir      |

[Sjá alla Neovim-flýtilykla sem LazyVim stillir](https://www.lazyvim.org/keymaps).

## Fljótleg Emoji

Þú getur notað `Super + Ctrl + E` til að sýna heildar-emoji-veljara sem skrifar valið þitt beint inn í forritið sem þú ert í, eða þú getur notað þessa flýtivalkosti. Ýttu á `Shift + CapsLock`, slepptu og skrifaðu síðan tvo lyklana sem fylgja.

| Flýtilykill       | EM | Vísbending       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | bros      |
| `Shift + CapsLock M C` | 😂 | grátur        |
| `Shift + CapsLock M L` | 😍 | ást       |
| `Shift + CapsLock M V` | ✌️ | sigur    |
| `Shift + CapsLock M H` | ❤️ | hjarta      |
| `Shift + CapsLock M Y` | 👍 | já        |
| `Shift + CapsLock M N` | 👎 | nei         |
| `Shift + CapsLock M F` | 🖕 | fokk       |
| `Shift + CapsLock M W` | 🤞 | ósk       |
| `Shift + CapsLock M R` | 🤘 | rokk       |
| `Shift + CapsLock M K` | 😘 | koss       |
| `Shift + CapsLock M E` | 🙄 | augnrúlla    |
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
| `Shift + CapsLock M B` |🤯 | sprengja |

## Fljótlegar útfyllingar

| Flýtilykill       | Útfylling       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Nafnið þitt (eins og það var slegið inn við uppsetningu)  |
| `Shift + CapsLock Space E` | Netfangið þitt (eins og það var slegið inn við uppsetningu)  |

Þú getur bætt við fleiri sjálfur með því að breyta `~/.XCompose` og keyra síðan `omarchy restart xcompose` í útstöðinni til að breytingarnar taki gildi.
