# Flýtilyklar

Þetta er yfirlitið yfir alla flýtilykla sem Omarchy setur upp. Þú þarft ekki að læra það utanbókar: `Super + K` sýnir alla helstu flýtilyklana á skjánum (`Super + Alt + K` fyrir Tmux-flýtilyklana og `Super + Ctrl + K` fyrir Herdr-flýtilyklana). Ef þú ert rétt að byrja skaltu fyrst lesa [gluggar og vinnusvæði](08-navigation.md).

Super er Windows-lykillinn á PC-lyklaborði og Command á Mac-lyklaborði.

## Hvernig flýtilyklar eru skipulagðir

Sérhver flýtilykill situr á plani, sem afmarkast af breytilyklum hans, og hvert plan hefur eitt hlutverk. Það er það sem kemur í veg fyrir að flýtilyklarnir þokist saman, og það þýðir að þú getur yfirleitt giskað á hvar eitthvað er.

| Plan | Hvað er þar | Dæmi |
| --- | --- | --- |
| `Super + key` | Kerfið: gluggar, vinnusvæði, útlit og kjarna valmyndir | `Super + Space` Omarchy-valmynd, `Super + W` loka glugga, `Super + F` allur skjárinn |
| `Super + Shift + key` | Forrit | `Super + Shift + B` vafri, `Super + Shift + E` tölvupóstur, `Super + Shift + N` ritill |
| `Super + Ctrl + key` | Spjöld og kerfisvalmyndir | `Super + Ctrl + A` hljóð, `Super + Ctrl + N` net, `Super + Ctrl + C` tökuvalmynd |
| `Super + Ctrl + Alt + key` | Flýtiaðgerðir og tilkynningar | `Super + Ctrl + Alt + T` sýna tíma, `Super + Ctrl + Alt + B` rafhlaða, `Super + Ctrl + Alt + C` skjámynd |

Að bæta `Alt` við flýtilykil gefur þér afbrigði af sama hlutnum, aldrei eitthvað ótengt:

- `Super + Shift + B` opnar vafrann; `Super + Shift + Alt + B` opnar einkaglugga
- `Super + Shift + E` opnar tölvupóst; `Super + Shift + Alt + E` byrjar nýjan
- `Super + F` fer á allan skjáinn; `Super + Alt + F` fer á alla breiddina
- `Super + Ctrl + C` opnar tökuvalmyndina; `Super + Ctrl + Alt + C` sleppir valmyndinni og tekur skjámynd

Þegar þú bætir við flýtilykli:

1. Veldu planið eftir því hvað það gerir, veldu síðan lykilinn.
2. Ekki færa núverandi flýtilykil til að búa til pláss. Finndu lausan lykil á rétta planinu.
3. Notaðu `Alt` aðeins fyrir afbrigði af flýtilyklinum án þess.

Nokkrir flýtilyklar brjóta þessar reglur vegna þess að þeir eru þægilegir. `Shift` með ör eða `Tab` færir eða snýr við í stað þess að opna forrit, og `Print`, margmiðlunarlyklarnir, `Alt + Tab` og `Ctrl + Alt + Del` virka eins og þeir gera alls staðar annars staðar. Þeir eru undantekningar, ekki mynstur til að afrita.

Ef sjálfgefið val hentar þér ekki (segjum að þú viljir `Super + Shift + S` fyrir skjámyndir eins og á Windows) skaltu endurbinda það undir _Setup > Keyboard > Keybindings_ í Omarchy-valmyndinni.

## Leiðsögn

Sjá [gluggar og vinnusvæði](08-navigation.md) til að fara í gegnum þessa.

### Valmyndir og hjálp

| Flýtilykill | Aðgerð |
| --- | --- |
| `Super + Space` | Omarchy-valmynd (forrit og allt annað) |
| `Super + Alt + Space` | Forritayfirlit |
| `Super + D` | Byrja eða stöðva samtal við agent (segðu "stop" til að enda) |
| `Super + Escape` | Kerfisvalmynd (svefn, endurræsing o.s.frv.) |
| `Super + Ctrl + L` | Læsa tölvu |
| `Super + K` | Sýna alla flýtilykla |
| `Super + Alt + K` | Sýna tmux-flýtilykla |
| `Super + Ctrl + K` | Sýna herdr-flýtilykla |
| `Super + I` | Skipta um inntakstungumál (með fleiri en einu útliti eða inntaksaðferð) |
| `Super + Shift + I` | Skipta um inntakstungumál til baka |

### Gluggar og fókus

| Flýtilykill | Aðgerð |
| --- | --- |
| `Super + W` or `Super + Q` | Loka glugga |
| `Ctrl + Alt + Del` | Loka öllum gluggum |
| `Super + M` | Lágmarka glugga í dock |
| `Super + T` | Skipta glugga á milli flísalagningar/fljótandi |
| `Super + J` | Skipta um stöðu glugga (lárétt/lóðrétt) |
| `Super + O` | Skipta því að gluggi skjótist upp í sticky'n'floating |
| `Super + F` | Fara á allan skjáinn |
| `Super + Alt + F` | Fara á alla breiddina |
| `Super + Ctrl + F` | Fara á allan skjáinn inni í glugga |
| `Super + Arrow` | Færa fókus að glugga í átt að ör, yfir á skjáinn þeim megin við jaðar skjásins |
| `Super + Shift + Arrow` | Skipta glugga við annan í átt að ör, þar með talinn einn á skjánum þeim megin |
| `Super + Left Mouse` | Draga glugga um |
| `Super + Right Mouse` | Breyta stærð glugga |
| `Alt + Tab` | Fletta áfram í gegnum glugga á virka vinnusvæðinu |
| `Alt + Shift + Tab` | Fletta afturábak í gegnum glugga á virka vinnusvæðinu |

### Útlit

| Flýtilykill | Aðgerð |
| --- | --- |
| `Super + L` | Fletta í gegnum dwindle-, floating- og scrolling-útlitin |
| `Super + Alt + L` | Fletta í gegnum útlitin í öfugri röð |

### Vinnusvæði

| Flýtilykill | Aðgerð |
| --- | --- |
| `Super + 1…9/0` | Hoppa á tiltekið vinnusvæði (0 er 10) á skjánum sem er í fókus |
| `Super + Tab` | Hoppa á næsta vinnusvæði á skjánum sem er í fókus |
| `Super + Shift + Tab` | Hoppa á fyrra vinnusvæði á skjánum sem er í fókus |
| `Super + Ctrl + Tab` | Hoppa á fyrra vinnusvæðið á skjánum sem er í fókus |
| `Super + Shift + 1…9/0` | Færa glugga á vinnusvæði á skjánum sem er í fókus |
| `Super + Shift + Alt + 1…9/0` | Færa glugga á vinnusvæði á skjánum sem er í fókus án þess að fylgja eftir |
| `Super + Scroll Wheel` | Skruna í gegnum vinnusvæði á skjánum sem er í fókus |
| `Super + S` | Skipta á fullt scratchpad |
| `Super + Alt + S` | Færa glugga á fullt scratchpad |
| `Super + the key above Tab` (grave on US layouts) | Skipta á Quake console |
| `Super + Shift + the key above Tab` (grave on US layouts) | Færa glugga á Quake console |

Á snertifleti skipta þriggja og fjögurra fingra strjúkingar um vinnusvæði, færa glugga og opna valmyndina og Quake console; sjá [lyklaborð, mús og snertiflötur](35-keyboard-mouse-trackpad.md) fyrir bendingarnar.

### Skjáir og aðdráttur

| Flýtilykill | Aðgerð |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Færa glugga á skjáinn í þá átt |
| `Super + Shift + Alt + Arrows` | Færa vinnusvæði á skjáinn í þá átt |
| `Ctrl + Alt + Tab`| Fletta fókus áfram í gegnum skjái |
| `Ctrl + Alt + Shift + Tab`| Fletta fókus afturábak í gegnum skjái |
| `Super + /` | Stíga áfram í gegnum kvörðunarvalkosti skjás |
| `Super + Alt + /` | Stíga afturábak í gegnum kvörðunarvalkosti skjás |
| `Super + Ctrl + Z` | Auka aðdrátt á skjá (endurtaka fyrir meiri aðdrátt) |
| `Super + Ctrl + Alt + Z` | Draga aðdrátt alveg út af skjá |

### Breyta stærð glugga

| Flýtilykill | Aðgerð |
| --- | --- |
| `Super + Minus` | Stækka glugga til vinstri |
| `Super + Equal` | Minnka glugga til vinstri |
| `Super + Shift + Minus` | Minnka glugga upp |
| `Super + Shift + Equal` | Stækka glugga niður |
| `Super + Alt + Minus/Equal` | Sama stærðarbreyting í minni skrefum |
| `Super + Ctrl + Minus/Equal` | Sama stærðarbreyting í stærri skrefum |
| `Super + Alt + Home` | Vista breidd glugga |
| `Super + Home` | Endurheimta vistaða breidd glugga |

Stærðarbreyting notar tvo lyklana hægra megin við 0, hvað sem lyklaborðið þitt prentar á þá: `-` og `=` á bandarískum lyklaborðum, `+` og `´` á dönskum og sænskum, `+` og `\` á norskum, `ß` og `´` á þýskum, `'` og `¡` á spænskum og `-` og `^` á japönskum (JIS). `Super + K` listar þá eins og lyklaborðið þitt prentar þá. Á JIS er `Super + ^` `Super + Equal`, en `Super + Shift + -` (sem skrifar `=`) er `Super + Shift + Minus`. Kvörðun skjás og lykilorðastjórinn nota `/`; á útlitum sem skrifa `/` aðeins með Shift, eins og flest evrópsk gera, nota þau lykilinn vinstra megin við hægri Shift í staðinn (`-` á dönsku og þýsku).

### Gluggahópar

| Flýtilykill | Aðgerð |
| --- | --- |
| `Super + G` | Skipta á gluggahópun |
| `Super + Alt + G` | Færa glugga úr hópun |
| `Super + Alt + Tab` | Fletta á milli glugga í hópun |
| `Super + Alt + Shift + Tab` | Fletta afturábak á milli glugga í hópun |
| `Super + Alt + Scroll Wheel` | Fletta á milli glugga í hópun |
| `Super + Alt + 1/2/3/4/5` | Hoppa á tiltekinn glugga í hópun |
| `Super + Alt + Arrow` | Færa glugga inn í hópun í átt að ör, þar með talinn einn á skjánum þeim megin |
| `Super + Ctrl + Left/Right` | Færa á milli glugga inni í flísahópi |

## Kerfisstýringar

| Flýtilykill                  | Aðgerð              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Hljóðspjald    |
| `Super + Ctrl + B`           | Bluetooth-spjald    |
| `Super + Ctrl + N`           | Wifi/netspjald    |
| `Super + Ctrl + D`           | Skjáspjald    |
| `Super + Ctrl + P`           | Orkuspjald    |
| `Super + Ctrl + X`           | Agents-spjald    |
| `Super + Ctrl + Alt + D`           | Dagatalsspjald    |
| `Super + Ctrl + Alt + E`           | Heimsklukkuspjald    |
| `Super + Ctrl + 1-9`           | Skipta á spjald á stikunni eftir stöðu    |
| `Super + Ctrl + S` | Deilivalmynd (í gegnum LocalSend) |
| `Super + Ctrl + C` | Tökuvalmynd (skjámynd, upptaka, litaveljari) |
| `Super + Ctrl + O` | Skiptivalmynd |
| `Super + Ctrl + H` | Vélbúnaðarvalmynd |
| `Super + Ctrl + E` | Emoji-veljari |
| `Super + Ctrl + .` | Umkóða margmiðlun |
| `Super + Shift + Ctrl + A` | Ræsa sjálfgefna agent-inn þinn |
| `Power` key | Kerfisvalmynd |
| `Super + Shift + Copilot` key | Omarchy-valmynd |

## Stillingar

| Flýtilykill                  | Aðgerð              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Hámarks birtustig skjás |
| `Shift + Brightness Down` | Lágmarks birtustig skjás |
| `Alt + Brightness Up/Down` | Nákvæmar 1% breytingar á birtustigi |
| `Alt + Volume Up/Down` | Nákvæmar 1% breytingar á hljóðstyrk |
| `Keyboard Brightness Up/Down` | Baklýsing lyklaborðs bjartari/daufari |
| `Keyboard Backlight` | Fletta í gegnum stig baklýsingar lyklaborðs |
| `Ctrl + Brightness Up/Down` | Baklýsing lyklaborðs bjartari/daufari, á lyklaborðum án eigin lykla |
| `Mic Mute` | Þagga hljóðnemann |
| `Shift + Mute` | Skipta um hljóðúttak |
| `Touchpad Toggle` | Kveikja eða slökkva á snertifleti |
| `Display` key | Fletta í gegnum útlit vinnusvæðis |
| `Alt + Play` | Næsta lag |
| `Alt + Shift + Play` | Fyrra lag |

## Ræsa forrit

| Flýtilykill                  | Aðgerð              |
| ----------------------- | --------------------- |
| `Super + Return`           | Útstöð    |
| `Super + Alt + Return` | Tmux-útstöð |
| `Super + Ctrl + Return` | Herdr (agent-stjóri) |
| `Super + Shift + Return` or `Super + Shift + B`  | Vafri    |
| `Super + Shift + Alt + B`           | Vafri (einka/incognito)    |
| `Super + Shift + F`           | Skráarstjóri    |
| `Super + Shift + Alt + F`           | Skráarstjóri í cwd útstöðvarinnar    |
| `Super + Shift + M`           | Tónlist (Spotify)    |
| `Super + Shift + Alt + M`           | Tónlist (cliamp)    |
| `Super + Shift + /`           | Lykilorðastjóri (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Reiknivél (Omacalc)    |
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

## Alhliða klemmuspjald

| Flýtilykill                  | Aðgerð              |
| ----------------------- | --------------------- |
| `Super + A`           | Velja allt í forritum sem styðja `Ctrl + A`    |
| `Super + C`           | Afrita    |
| `Super + X`           | Klippa (ekki í útstöð)    |
| `Super + V`           | Líma    |
| `Super + Ctrl + V`           | Klemmuspjaldsstjóri    |

Þetta virkar alls staðar, þar með talið í útstöðinni. Sjá [klemmuspjald](11-unified-clipboard-history.md).

## Taka

| Flýtilykill              | Aðgerð                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Skjámynd                      |
| `Super + Ctrl + Alt + C`            | Skjámynd (sama mynd, fyrir lyklaborð án Print Screen-lykils) |
| `Super + Ctrl + C` | Tökuvalmynd |
| `Alt + Print Screen`            | Skjáupptaka                     |
| `Super + Shift + Ctrl + Alt + C` | Skjáupptaka án hljóðs, sleppir valmyndinni (ýttu aftur til að stöðva) |
| `Super + Print Screen` | Litaveljari |
| `Super + Ctrl + Print Screen` | Textaútdráttur á klemmuspjald |
| `Super + Alt + [` | Gera yfirlag vefmyndavélar minna meðan á upptöku stendur |
| `Super + Alt + ]` | Gera yfirlag vefmyndavélar stærra meðan á upptöku stendur |
| `Alt + Shift + L` | Afrita núverandi URL úr vefforriti eða vafra |
| `Alt + Shift + D` | Sækja myndbandið á núverandi síðu í `~/Videos` |
| `Alt + Space` | Byrja/stöðva talinnslátt (krefst _Setup > Defaults > Dictation_) |
| `Right Alt` | Halda til að tala inn (krefst _Setup > Defaults > Dictation_) |

Með skjáupptökum spyr flýtilykillinn fyrst hvaða hljóð þú vilt og byrjar síðan upptökuna. Ýttu á hann aftur til að stöðva. Sjá [skjámyndir og upptaka](14-screenshots-recording.md) fyrir nánari upplýsingar.

Allir tökuvalkostir eru einnig aðgengilegir undir _Trigger > Capture_ í Omarchy-valmyndinni (`Super + Space`).

## Tilkynningar

| Flýtilykill                  | Aðgerð              |
| ----------------------- | --------------------- |
| `Super + ,` | Bregðast við nýjustu tilkynningu: opna hana eða ýta á eina hnappinn hennar, velja úr valkostum hennar eða loka henni þegar hún hefur enga  |
| `Super + Shift + ,` | Loka öllum tilkynningum |
| `Super + Ctrl + ,` | Stjórna tilkynningum með lyklaborðinu  |
| `Super + Alt + ,` | Loka nýjustu tilkynningu  |
| `Super + Shift + Alt + ,` | Opna tilkynningasögu  |
| `Super + Ctrl + Alt + ,` | Skipta á að þagga tilkynningar  |

## Stíll

| Flýtilykill                  | Aðgerð              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Velja nýtt þema (einnig `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Velja bakgrunn þema (einnig `Super + Ctrl + Space`) |
| `Super + Backspace` | Skipta á gegnsæi á glugga |
| `Super + Ctrl + Backspace` | Skipta á ferkantað hlutfall fyrir einn glugga |

Bættu við þínum eigin bakgrunnsmyndum með _Install > Style > Background_ í Omarchy-valmyndinni.

Allir stílvalkostir eru einnig aðgengilegir undir _Appearance_ í Omarchy-valmyndinni (`Super + Space`).

## Skipti

| Flýtilykill                  | Aðgerð              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Skipta á læsingu í aðgerðaleysi |
| `Super + Ctrl + Delete` | Kveikja/slökkva á skjá fartölvu |
| `Super + Ctrl + Alt + Delete` | Skipta á speglun á skjá fartölvu |
| `Super + Shift + Space` | Skipta á efstu stikuna  |
| `Shift + Play` | Skipta yfir í næsta margmiðlunargjafa |
| `Super + Shift + Backspace` | Skipta á bil á milli glugga |
| `Super + Ctrl + Alt + F` | Skipta á allan skjáborðsskjáinn (efsta stika + bil á milli glugga) |

## Áminningar

| Flýtilykill                  | Aðgerð              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Stilla áminningu  |
| `Super + Ctrl + Alt + R` | Sjá allar áminningar  |
| `Super + Ctrl + Shift + R` | Hreinsa allar áminningar  |

## Stutt skilaboð

| Flýtilykill                  | Aðgerð              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Sýna tíma sem tilkynningu  |
| `Super + Ctrl + Alt + B` | Sýna rafhlöðu sem tilkynningu  |
| `Super + Ctrl + Alt + W` | Skipta á veður sem tilkynningu  |

## Tmux

Flestir Tmux-flýtilyklar byrja á forskeytislyklinum: ýttu á hann, slepptu og ýttu síðan á næsta lykil. Forskeytið er `Ctrl + Space` (`Ctrl + B` virkar líka). Þú getur breytt þessum flýtilyklum í `~/.config/tmux/tmux.conf`. Sjá [útstöð](25-terminal.md#tmux) fyrir hvað Tmux er.

### Rúður

| Flýtilykill                  | Aðgerð              |
| ----------------------- | --------------------- |
| `Prefix + v` | Skipta rúðu við hliðina (lóðrétt) |
| `Prefix + h` | Skipta rúðu fyrir neðan (lárétt) |
| `Prefix + x` | Drepa rúðu |
| `Prefix + z` | Skipta á aðdrátt rúðu (allur skjárinn) |
| `Alt + Return` | Skipta rúðu fyrir neðan (án forskeytis) |
| `Alt + Shift + Return` | Skipta rúðu við hliðina (án forskeytis) |
| `Alt + Escape` | Drepa rúðu (án forskeytis) |
| `Ctrl + Alt + Arrows` | Færa á milli rúða |
| `Ctrl + Alt + Shift + Arrows` | Breyta stærð rúða |

### Gluggar

| Flýtilykill                  | Aðgerð              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nýr gluggi |
| `Prefix + k` | Drepa glugga |
| `Prefix + r` | Endurnefna glugga |
| `Alt + 1-9` | Fara á tiltekinn glugga |
| `Alt + Arrow Left/Right` | Færa á milli glugga |
| `Alt + Shift + Arrow Left/Right` | Færa glugga til vinstri/hægri |

### Setur

| Flýtilykill                  | Aðgerð              |
| ----------------------- | --------------------- |
| `Prefix + C` | Ný seta |
| `Prefix + K` | Drepa setu |
| `Prefix + R` | Endurnefna setu |
| `Prefix + N` | Næsta seta |
| `Prefix + P` | Fyrri seta |
| `Alt + Arrow Up/Down` | Færa á milli seta |
| `Prefix + s` | Lista setur |
| `Prefix + d` | Aftengjast setu |

### Afritunarhamur (vi-stíll)

| Flýtilykill                  | Aðgerð              |
| ----------------------- | --------------------- |
| `Prefix + [` | Fara í afritunarham |
| `v` | Byrja val (í afritunarham) |
| `y` | Afrita val (í afritunarham) |

### Almennt

| Flýtilykill                  | Aðgerð              |
| ----------------------- | --------------------- |
| `Prefix + q` | Endurhlaða stillingum |
| `Prefix + ?` | Sýna Tmux-flýtilykla |
| `Prefix + :` | Skipanalína |

### Tmux-útlitsföll

Þessi föll verður að keyra inni í Tmux-setu. Sjá [Tmux-útlitsföll](25-terminal.md#tmux-layout-functions) fyrir hvernig hvert þeirra lítur út.

| Skipun | Aðgerð |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Búa til þróunarútlit með ritli, AI og útstöð |
| `tdlm <ai> [<second_ai>]` | Búa til þróunarútlit fyrir hverja undirmöppu |
| `tds` | Búa til þróunarferning með ritli, diff-vaktara, útstöð og opencode |
| `tsl <count> <command>` | Búa til sveimútlit með mörgum rúðum |

## Ghostty-útstöð

Ghostty er ein af [útstöðvunum](25-terminal.md) sem þú getur sett upp með _Install > Terminal_ í Omarchy-valmyndinni.

| Flýtilykill                  | Aðgerð              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Ný skipting fyrir neðan |
| `Ctrl + Shift + O` | Ný skipting við hliðina |
| `Ctrl + Alt + Arrows` | Færa á milli skiptinga |
| `Super + Ctrl + Shift + Arrows` | Breyta stærð skiptingar um 10 línur |
| `Super + Ctrl + Shift + Alt + Arrows` | Breyta stærð skiptingar um 100 línur |
| `Ctrl + Shift + T` | Nýr flipi  |
| `Ctrl + Shift + Arrows` | Færa á milli flipa |
| `Alt + Numbers` | Fara á tiltekinn flipa |
| `Shift + Pg Up/Down` | Skruna söguna |
| `Ctrl + Left mouse` | Opna tengil í vafra |

## Skráarstjóri

| Flýtilykill              | Aðgerð                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Fara á slóð                     |
| `Space`               | Forskoða skrá (örvar fletta) |
| `Alt + Up`       | Fara upp í yfirmöppu        |

## Neovim (w/ lazyvim)

### Leiðsögn

| Flýtilykill                   | Aðgerð                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Sýna skipunavalkosti            |
| `Space Space`              | Opna skrá með óljósri leit      |
| `Space E`                  | Skipta á hliðarstiku                  |
| `Space G G`                | Sýna git-stýringar               |
| `Space S G`                | Leita í innihaldi skráa             |
| `Ctrl + W W`               | Hoppa á milli hliðarstiku og ritils |
| `Ctrl + Left/right arrow`  | Breyta stærð hliðarstiku          |
| `Shift + H`                      | Fara á skráarflipa til vinstri             |
| `Shift + L`                      | Fara á skráarflipa til hægri            |
| `Space B D`                | Loka skráarflipa                  |

### Á meðan þú ert í hliðarstikunni

| Flýtilykill                   | Aðgerð                        |
| ------------------------ | ------------------------------- |
| `A`                        | Bæta við nýrri skrá í yfirmöppu      |
| `Shift + A`                | Bæta við nýrri undirmöppu í yfirmöppu    |
| `D`                        | Eyða merktri skrá/möppu     |
| `M`                        | Færa merkta skrá/möppu       |
| `R`                        | Endurnefna merkta skrá/möppu     |
| `?`                        | Sýna hjálp fyrir allar skipanir      |

[Sjá alla Neovim-flýtilyklana sem LazyVim stillir](https://www.lazyvim.org/keymaps).

## Flýtival á emoji

Þú getur notað `Super + Ctrl + E` til að sýna heildar emoji-veljara sem skrifar val þitt beint inn í forritið sem þú ert í, eða þú getur notað þessa flýtivalkosti. Ýttu á `Shift + CapsLock`, slepptu og skrifaðu síðan tvo lyklana sem fylgja.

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
| `Shift + CapsLock M E` | 🙄 | augnagot    |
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
| `Shift + CapsLock M B` |🤯 | blása |

## Flýtifyllingar

| Flýtilykill       | Fylling       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Nafnið þitt (eins og það var slegið inn við uppsetningu)  |
| `Shift + CapsLock Space E` | Netfangið þitt (eins og það var slegið inn við uppsetningu)  |

Þú getur bætt við fleiri af þínum eigin með því að breyta `~/.XCompose` og keyra síðan `omarchy restart xcompose` í útstöðinni til að breytingarnar taki gildi.
