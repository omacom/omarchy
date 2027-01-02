# Flýtilyklar

Þetta er yfirlitið yfir alla flýtilykla sem Omarchy setur upp. Þú þarft ekki að læra það utanbókar: `Super + K` sýnir alla helstu flýtilyklana á skjánum (`Super + Alt + K` fyrir Tmux-flýtilyklana og `Super + Ctrl + K` fyrir Herdr-flýtilyklana). Ef þú ert rétt að byrja skaltu fyrst lesa [gluggar og vinnusvæði](08-navigation.md).

Super er Windows-lykillinn á PC-lyklaborði og Command á Mac-lyklaborði.

## Hvernig flýtilyklum er raðað

Sérhver flýtilykill er á ákveðnu plani, sem breytilyklarnir ákveða, og hvert plan hefur eitt hlutverk. Það heldur flýtilyklunum aðgreindum og það þýðir að þú getur yfirleitt giskað á hvar eitthvað býr.

| Plan | Hvað býr þar | Dæmi |
| --- | --- | --- |
| `Super + key` | Kerfið: gluggar, vinnusvæði, uppsetningar og kjarnavalmyndir | `Super + Space` Omarchy-valmynd, `Super + W` loka glugga, `Super + F` fullur skjár |
| `Super + Shift + key` | Forrit | `Super + Shift + B` vafri, `Super + Shift + E` tölvupóstur, `Super + Shift + N` ritill |
| `Super + Ctrl + key` | Spjöld og kerfisvalmyndir | `Super + Ctrl + A` hljóð, `Super + Ctrl + N` net, `Super + Ctrl + C` upptökuvalmynd |
| `Super + Ctrl + Alt + key` | Flýtiaðgerðir og stutt skilaboð | `Super + Ctrl + Alt + T` sýna tímann, `Super + Ctrl + Alt + B` rafhlaða, `Super + Ctrl + Alt + C` skjámynd |

Að bæta `Alt` við flýtilykil gefur þér afbrigði af sama hlutnum, aldrei eitthvað óskylt:

- `Super + Shift + B` opnar vafrann; `Super + Shift + Alt + B` opnar einkaglugga
- `Super + Shift + E` opnar tölvupóst; `Super + Shift + Alt + E` byrjar nýjan
- `Super + F` fer á fullan skjá; `Super + Alt + F` fer í fulla breidd
- `Super + Ctrl + C` opnar upptökuvalmyndina; `Super + Ctrl + Alt + C` sleppir valmyndinni og tekur skjámynd

Þegar þú bætir við flýtilykli:

1. Veldu planið út frá því hvað hann gerir, veldu síðan lykilinn.
2. Ekki færa núverandi flýtilykil til að búa til pláss. Finndu lausan lykil á réttu plani.
3. Notaðu `Alt` aðeins fyrir afbrigði af flýtilyklinum án þess.

Fáeinir flýtilyklar brjóta þessar reglur af því að það er þægilegt. `Shift` með ör eða `Tab` færir eða snýr við í stað þess að opna forrit, og `Print`, margmiðlunarlyklarnir, `Alt + Tab` og `Ctrl + Alt + Del` virka eins og þeir gera alls staðar annars staðar. Þetta eru undantekningar, ekki mynstur til að herma eftir.

Ef sjálfgefin stilling hentar þér ekki (segjum að þú viljir hafa `Super + Shift + S` fyrir skjámyndir eins og á Windows) skaltu endurbinda hana undir _Uppsetning > Lyklaborð > Flýtilyklar_ í Omarchy-valmyndinni.

## Að fara um

Sjá [gluggar og vinnusvæði](08-navigation.md) fyrir yfirferð yfir þessa lykla.

### Valmyndir og hjálp

| Flýtilykill | Hlutverk |
| --- | --- |
| `Super + Space` | Omarchy-valmynd (forrit og allt annað) |
| `Super + Alt + Space` | Yfirlit yfir forrit |
| `Super + D` | Byrja eða hætta að tala við Omi (segðu "stop" til að hætta) |
| `Super + Escape` | Kerfisvalmynd (sofna, endurræsa o.s.frv.) |
| `Super + Ctrl + L` | Læsa tölvu |
| `Super + K` | Sýna alla flýtilykla |
| `Super + Alt + K` | Sýna tmux-flýtilykla |
| `Super + Ctrl + K` | Sýna herdr-flýtilykla |
| `Super + I` | Skipta um inntakstungumál (þegar fleiri en ein uppsetning eða inntaksaðferð er til staðar) |
| `Super + Shift + I` | Skipta aftur um inntakstungumál |

### Gluggar og fókus

| Flýtilykill | Hlutverk |
| --- | --- |
| `Super + W` or `Super + Q` | Loka glugga |
| `Ctrl + Alt + Del` | Loka öllum gluggum |
| `Super + M` | Lágmarka glugga niður í dockið |
| `Super + T` | Skipta glugga á milli flísalagningar/fljótandi |
| `Super + J` | Skipta um stöðu glugga (lárétt/lóðrétt) |
| `Super + O` | Kveikja/slökkva á því að gluggi skjótist upp í sticky'n'floating |
| `Super + F` | Fara á fullan skjá |
| `Super + Alt + F` | Fara í fulla breidd |
| `Super + Ctrl + F` | Fara á fullan skjá inni í glugga |
| `Super + Arrow` | Færa fókus á glugga í átt örvarinnar, yfir á skjáinn þeim megin þegar komið er að brún skjásins |
| `Super + Shift + Arrow` | Skipta glugga við annan í átt örvarinnar, þar með talinn glugga á skjánum þeim megin |
| `Super + Left Mouse` | Draga glugga til |
| `Super + Right Mouse` | Breyta stærð glugga |
| `Alt + Tab` | Fara áfram í gegnum glugga á virka vinnusvæðinu |
| `Alt + Shift + Tab` | Fara aftur á bak í gegnum glugga á virka vinnusvæðinu |

### Uppsetningar

| Flýtilykill | Hlutverk |
| --- | --- |
| `Super + L` | Fara í gegnum dwindle-, floating- og scrolling-uppsetningarnar |
| `Super + Alt + L` | Fara í gegnum uppsetningarnar í öfugri röð |

### Vinnusvæði

| Flýtilykill | Hlutverk |
| --- | --- |
| `Super + 1…9/0` | Hoppa á tiltekið vinnusvæði (0 er 10) á skjánum sem er í fókus |
| `Super + Tab` | Hoppa á næsta vinnusvæði á skjánum sem er í fókus |
| `Super + Shift + Tab` | Hoppa á fyrra vinnusvæði á skjánum sem er í fókus |
| `Super + Ctrl + Tab` | Hoppa á vinnusvæðið sem var notað áður á skjánum sem er í fókus |
| `Super + Shift + 1…9/0` | Færa glugga á vinnusvæði á skjánum sem er í fókus |
| `Super + Shift + Alt + 1…9/0` | Færa glugga á vinnusvæði á skjánum sem er í fókus án þess að fylgja með |
| `Super + Scroll Wheel` | Skruna í gegnum vinnusvæði á skjánum sem er í fókus |
| `Super + S` | Kveikja/slökkva á fullu scratchpad-i |
| `Super + Alt + S` | Færa glugga á fullt scratchpad |
| `Super + U` | Sýna eða fela vinnusvæði agentanna, þar sem agentar vinna án þess að vera fyrir þér |
| `Super + the key above Tab` (grave on US layouts) | Kveikja/slökkva á Quake-stjórnborði |
| `Super + Shift + the key above Tab` (grave on US layouts) | Færa glugga á Quake-stjórnborð |

Á snertiplötu skipta þriggja og fjögurra fingra strjúkingar um vinnusvæði, færa glugga og opna valmyndina og Quake-stjórnborðið; sjá [lyklaborð, mús og snertiplata](35-keyboard-mouse-trackpad.md) fyrir bendingarnar.

### Skjáir og aðdráttur

| Flýtilykill | Hlutverk |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Færa glugga á skjáinn í þá átt |
| `Super + Shift + Alt + Arrows` | Færa vinnusvæði á skjáinn í þá átt |
| `Ctrl + Alt + Tab`| Fara áfram með fókus í gegnum skjái |
| `Ctrl + Alt + Shift + Tab`| Fara aftur á bak með fókus í gegnum skjái |
| `Super + /` | Fara áfram í gegnum valkosti fyrir skölun skjás |
| `Super + Alt + /` | Fara aftur á bak í gegnum valkosti fyrir skölun skjás |
| `Super + Ctrl + Z` | Stækka skjámynd (endurtaktu fyrir meiri stækkun) |
| `Super + Ctrl + Alt + Z` | Minnka skjámynd alveg út |

### Að breyta stærð glugga

| Flýtilykill | Hlutverk |
| --- | --- |
| `Super + Minus` | Stækka glugga til vinstri |
| `Super + Equal` | Minnka glugga til vinstri |
| `Super + Shift + Minus` | Minnka glugga upp |
| `Super + Shift + Equal` | Stækka glugga niður |
| `Super + Alt + Minus/Equal` | Sama stærðarbreyting í minni skrefum |
| `Super + Ctrl + Minus/Equal` | Sama stærðarbreyting í stærri skrefum |
| `Super + Alt + Home` | Vista breidd glugga |
| `Super + Home` | Endurheimta vistaða breidd glugga |

Stærðarbreyting notar tvo lyklana hægra megin við 0, hvað sem lyklaborðið þitt prentar á þá: `-` og `=` á bandarískum lyklaborðum, `+` og `´` á dönskum og sænskum, `+` og `\` á norskum, `ß` og `´` á þýskum, `'` og `¡` á spænskum og `-` og `^` á japönskum (JIS). `Super + K` listar þá eins og lyklaborðið þitt prentar þá. Á JIS er `Super + ^` það sama og `Super + Equal`, en `Super + Shift + -` (sem skrifar `=`) er `Super + Shift + Minus`. Skölun skjás og lykilorðastjórinn nota `/`; á uppsetningum sem skrifa `/` aðeins með Shift, eins og flestar evrópskar gera, nota þau í staðinn lykilinn vinstra megin við hægri Shift (`-` á dönsku og þýsku).

### Gluggahópar

| Flýtilykill | Hlutverk |
| --- | --- |
| `Super + G` | Kveikja/slökkva á gluggahópun |
| `Super + Alt + G` | Færa glugga úr hóp |
| `Super + Alt + Tab` | Fara á milli glugga í hóp |
| `Super + Alt + Shift + Tab` | Fara aftur á bak á milli glugga í hóp |
| `Super + Alt + Scroll Wheel` | Fara á milli glugga í hóp |
| `Super + Alt + 1/2/3/4/5` | Hoppa á tiltekinn glugga í hóp |
| `Super + Alt + Arrow` | Færa glugga inn í hóp í átt örvarinnar, þar með talinn glugga á skjánum þeim megin |
| `Super + Ctrl + Left/Right` | Fara á milli glugga inni í flísalögðum hóp |

## Kerfisstjórnun

| Flýtilykill                  | Hlutverk              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Hljóðspjald    |
| `Super + Ctrl + B`           | Bluetooth-spjald    |
| `Super + Ctrl + N`           | Wi-Fi/netspjald    |
| `Super + Ctrl + D`           | Skjáspjald    |
| `Super + Ctrl + P`           | Orkuspjald    |
| `Super + Ctrl + X`           | Agentaspjald    |
| `Super + Ctrl + Alt + D`           | Dagatalsspjald    |
| `Super + Ctrl + Alt + E`           | Heimsklukkuspjald    |
| `Super + Ctrl + 1-9`           | Kveikja/slökkva á spjaldi á stikunni eftir staðsetningu    |
| `Super + Ctrl + S` | Deilingarvalmynd (í gegnum LocalSend) |
| `Super + Ctrl + C` | Upptökuvalmynd (skjámynd, upptaka, litaveljari) |
| `Super + Ctrl + O` | Valmynd fyrir rofa |
| `Super + Ctrl + H` | Vélbúnaðarvalmynd |
| `Super + Ctrl + E` | Emoji-veljari |
| `Super + Ctrl + .` | Umkóða margmiðlunarefni |
| `Super + Shift + Ctrl + A` | Ræsa sjálfgefna agentinn þinn |
| `Power` key | Kerfisvalmynd |
| `Copilot` key | Byrja eða hætta að tala við Omi |

## Fínstillingar

| Flýtilykill                  | Hlutverk              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Hámarksbirta skjás |
| `Shift + Brightness Down` | Lágmarksbirta skjás |
| `Alt + Brightness Up/Down` | Nákvæmar breytingar á birtu um 1% |
| `Alt + Volume Up/Down` | Nákvæmar breytingar á hljóðstyrk um 1% |
| `Keyboard Brightness Up/Down` | Baklýsing lyklaborðs bjartari/daufari |
| `Keyboard Backlight` | Fara í gegnum stig baklýsingar lyklaborðs |
| `Ctrl + Brightness Up/Down` | Baklýsing lyklaborðs bjartari/daufari, á lyklaborðum án eigin lykla fyrir það |
| `Mic Mute` | Þagga hljóðnemann |
| `Shift + Mute` | Skipta um hljóðúttak |
| `Touchpad Toggle` | Kveikja eða slökkva á snertiplötunni |
| `Display` key | Fara í gegnum uppsetningu vinnusvæða |
| `Alt + Play` | Næsta lag |
| `Alt + Shift + Play` | Fyrra lag |

## Að ræsa forrit

| Flýtilykill                  | Hlutverk              |
| ----------------------- | --------------------- |
| `Super + Return`           | Skjáhermir    |
| `Super + Alt + Return` | Tmux-skjáhermir |
| `Super + Ctrl + Return` | Herdr (agentastjóri) |
| `Super + Shift + Return` or `Super + Shift + B`  | Vafri    |
| `Super + Shift + Alt + B`           | Vafri (einka/incognito)    |
| `Super + Shift + F`           | Skráarstjóri    |
| `Super + Shift + Alt + F`           | Skráarstjóri í cwd skjáhermisns    |
| `Super + Shift + M`           | Tónlist (Spotify)    |
| `Super + Shift + Alt + M`           | Tónlist (cliamp)    |
| `Super + Shift + /`           | Lykilorðastjóri (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Reiknivél (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, þegar það hefur verið sett upp)    |
| `Super + Shift + T`           | Virkni (btop)    |
| `Super + Shift + N`           | Ritill (Plain, eða sá sem þú hefur valið sem sjálfgefinn)  |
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

Breyttu eða bættu við flýtilyklum undir _Uppsetning > Lyklaborð > Flýtilyklar_.

Í China-útgáfunni fara flýtilyklar fyrir þjónustur sem virka ekki á meginlandi Kína til staðbundinna staðgengla þeirra: `Super + Shift + A` opnar DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap og `Super + Shift + X` Weibo. Flýtilyklarnir fyrir Spotify, Signal, HEY, WhatsApp, Google Messages og Google Photos eru skildir eftir óbundnir þar.

## Sameiginlegt klemmuspjald

| Flýtilykill                  | Hlutverk              |
| ----------------------- | --------------------- |
| `Super + A`           | Velja allt í forritum sem styðja `Ctrl + A`    |
| `Super + C`           | Afrita    |
| `Super + X`           | Klippa (ekki í skjáhermi)    |
| `Super + V`           | Líma    |
| `Super + Ctrl + V`           | Klemmuspjaldsstjóri    |

Þetta virkar alls staðar, líka í skjáherminum. Sjá [klemmuspjald](11-unified-clipboard-history.md).

## Upptaka

| Flýtilykill              | Hlutverk                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Skjámynd                      |
| `Super + Ctrl + Alt + C`            | Skjámynd (sama mynd, fyrir lyklaborð án Print Screen-lykils) |
| `Super + Ctrl + C` | Upptökuvalmynd |
| `Alt + Print Screen`            | Skjáupptaka                     |
| `Super + Shift + Ctrl + Alt + C` | Skjáupptaka án hljóðs, án valmyndar (ýttu aftur til að stöðva) |
| `Super + Print Screen` | Litaveljari |
| `Super + Ctrl + Print Screen` | Textaútdráttur á klemmuspjald |
| `Super + Alt + [` | Gera yfirlögn vefmyndavélar minni meðan á upptöku stendur |
| `Super + Alt + ]` | Gera yfirlögn vefmyndavélar stærri meðan á upptöku stendur |
| `Alt + Shift + L` | Afrita núverandi URL úr vefforriti eða vafra |
| `Alt + Shift + D` | Sækja myndbandið á núverandi síðu í `~/Videos` |
| `Alt + Space` | Byrja/stöðva innlestur (krefst _Uppsetning > Innlestur > Vél_) |
| `Right Alt` | Haltu inni til að lesa inn (krefst _Uppsetning > Innlestur > Vél_) |

Með skjáupptökum spyr flýtilykillinn fyrst hvaða hljóð þú vilt, byrjar síðan upptökuna. Ýttu á hann aftur til að stöðva. Sjá [skjámyndir og upptaka](14-screenshots-recording.md) fyrir nánari upplýsingar.

Allir upptökuvalkostir eru líka aðgengilegir undir _Kveikja > Upptaka_ í Omarchy-valmyndinni (`Super + Space`).

## Tilkynningar

| Flýtilykill                  | Hlutverk              |
| ----------------------- | --------------------- |
| `Super + ,` | Bregðast við nýjustu tilkynningu: opna hana eða ýta á eina hnappinn hennar, velja úr valkostum hennar eða hunsa hana þegar hún hefur enga  |
| `Super + Shift + ,` | Hunsa allar tilkynningar |
| `Super + Ctrl + ,` | Stjórna tilkynningum með lyklaborðinu  |
| `Super + Alt + ,` | Hunsa nýjustu tilkynningu  |
| `Super + Shift + Alt + ,` | Opna tilkynningasögu  |
| `Super + Ctrl + Alt + ,` | Kveikja/slökkva á þöggun tilkynninga  |

## Stíll

| Flýtilykill                  | Hlutverk              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Velja nýtt þema (líka `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Velja bakgrunn þema (líka `Super + Ctrl + Space`) |
| `Super + Backspace` | Kveikja/slökkva á gagnsæi á glugga |
| `Super + Ctrl + Backspace` | Kveikja/slökkva á ferköntuðu hlutfalli fyrir einn glugga |

Bættu við þínum eigin bakgrunnsmyndum með _Útlit > Bakgrunnur > Setja upp_ í Omarchy-valmyndinni.

Allir stílvalkostir eru líka aðgengilegir undir _Útlit_ í Omarchy-valmyndinni (`Super + Space`).

## Rofar

| Flýtilykill                  | Hlutverk              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Kveikja/slökkva á læsingu við aðgerðaleysi |
| `Super + Ctrl + Delete` | Kveikja/slökkva á skjá fartölvu |
| `Super + Ctrl + Alt + Delete` | Kveikja/slökkva á speglun á skjá fartölvu |
| `Super + Shift + Space` | Kveikja/slökkva á efstu stikunni  |
| `Shift + Play` | Skipta yfir í næsta margmiðlunargjafa |
| `Super + Shift + Backspace` | Kveikja/slökkva á bilum á milli glugga |
| `Super + Ctrl + Alt + F` | Kveikja/slökkva á fullu skjáborði á fullum skjá (efsta stika + bil á milli glugga) |

## Áminningar

| Flýtilykill                  | Hlutverk              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Stilla áminningu  |
| `Super + Ctrl + Alt + R` | Sjá allar áminningar  |
| `Super + Ctrl + Shift + R` | Hreinsa allar áminningar  |

## Stutt skilaboð

| Flýtilykill                  | Hlutverk              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Sýna tímann sem tilkynningu  |
| `Super + Ctrl + Alt + B` | Sýna rafhlöðuna sem tilkynningu  |
| `Super + Ctrl + Alt + W` | Kveikja/slökkva á veðri sem tilkynningu  |

## Tmux

Flestir Tmux-flýtilyklar byrja á forskeytislyklinum: ýttu á hann, slepptu og ýttu síðan á næsta lykil. Forskeytið er `Ctrl + Space` (`Ctrl + B` virkar líka). Þú getur breytt þessum flýtilyklum í `~/.config/tmux/tmux.conf`. Sjá [skjáhermir](25-terminal.md#tmux) fyrir hvað Tmux er.

### Reitir

| Flýtilykill                  | Hlutverk              |
| ----------------------- | --------------------- |
| `Prefix + v` | Skipta reit við hliðina (lóðrétt) |
| `Prefix + h` | Skipta reit fyrir neðan (lárétt) |
| `Prefix + x` | Drepa reit |
| `Prefix + z` | Kveikja/slökkva á þysjun reits (fullur skjár) |
| `Alt + Return` | Skipta reit fyrir neðan (án forskeytis) |
| `Alt + Shift + Return` | Skipta reit við hliðina (án forskeytis) |
| `Alt + Escape` | Drepa reit (án forskeytis) |
| `Ctrl + Alt + Arrows` | Fara á milli reita |
| `Ctrl + Alt + Shift + Arrows` | Breyta stærð reita |

### Gluggar

| Flýtilykill                  | Hlutverk              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nýr gluggi |
| `Prefix + k` | Drepa glugga |
| `Prefix + r` | Endurnefna glugga |
| `Alt + 1-9` | Fara á tiltekinn glugga |
| `Alt + Arrow Left/Right` | Fara á milli glugga |
| `Alt + Shift + Arrow Left/Right` | Færa glugga til vinstri/hægri |

### Setur

| Flýtilykill                  | Hlutverk              |
| ----------------------- | --------------------- |
| `Prefix + C` | Ný seta |
| `Prefix + K` | Drepa setu |
| `Prefix + R` | Endurnefna setu |
| `Prefix + N` | Næsta seta |
| `Prefix + P` | Fyrri seta |
| `Alt + Arrow Up/Down` | Fara á milli seta |
| `Prefix + s` | Lista setur |
| `Prefix + d` | Aftengjast setu |

### Afritunarhamur (í vi-stíl)

| Flýtilykill                  | Hlutverk              |
| ----------------------- | --------------------- |
| `Prefix + [` | Fara í afritunarham |
| `v` | Byrja val (í afritunarham) |
| `y` | Afrita val (í afritunarham) |

### Almennt

| Flýtilykill                  | Hlutverk              |
| ----------------------- | --------------------- |
| `Prefix + q` | Endurhlaða stillingum |
| `Prefix + ?` | Sýna Tmux-flýtilykla |
| `Prefix + :` | Skipanalína |

### Föll fyrir Tmux-uppsetningu

Þessi föll verður að keyra inni í Tmux-setu. Sjá [Föll fyrir Tmux-uppsetningu](25-terminal.md#tmux-layout-functions) til að sjá hvernig hvert þeirra lítur út.

| Skipun | Hlutverk |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Búa til þróunaruppsetningu með ritli, AI og skjáhermi |
| `tdlm <ai> [<second_ai>]` | Búa til þróunaruppsetningu fyrir hverja undirmöppu |
| `tds` | Búa til þróunarferning með ritli, diff-vaktara, skjáhermi og opencode |
| `tsl <count> <command>` | Búa til fjölreita svermsuppsetningu |

## Ghostty-skjáhermir

Ghostty er einn af [skjáhermunum](25-terminal.md) sem þú getur sett upp með _Setja upp > Skjáhermir_ í Omarchy-valmyndinni.

| Flýtilykill                  | Hlutverk              |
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

| Flýtilykill              | Hlutverk                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Fara á slóð                     |
| `Space`               | Forskoða skrá (örvar færa á milli) |
| `Alt + Up`       | Fara upp í yfirmöppu        |

## Neovim (w/ lazyvim)

### Að fara um

| Flýtilykill                   | Hlutverk                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Sýna valkosti fyrir skipanir            |
| `Space Space`              | Opna skrá með óskýrri leit      |
| `Space E`                  | Kveikja/slökkva á hliðarstiku                  |
| `Space G G`                | Sýna git-stjórntæki               |
| `Space S G`                | Leita í innihaldi skráa             |
| `Ctrl + W W`               | Hoppa á milli hliðarstiku og ritils |
| `Ctrl + Left/right arrow`  | Breyta stærð hliðarstiku          |
| `Shift + H`                      | Fara á skráarflipa til vinstri             |
| `Shift + L`                      | Fara á skráarflipa til hægri            |
| `Space B D`                | Loka skráarflipa                  |

### Þegar þú ert í hliðarstikunni

| Flýtilykill                   | Hlutverk                        |
| ------------------------ | ------------------------------- |
| `A`                        | Bæta við nýrri skrá í yfirmöppu      |
| `Shift + A`                | Bæta við nýrri undirmöppu í yfirmöppu    |
| `D`                        | Eyða auðkenndri skrá/möppu     |
| `M`                        | Færa auðkennda skrá/möppu       |
| `R`                        | Endurnefna auðkennda skrá/möppu     |
| `?`                        | Sýna hjálp fyrir allar skipanir      |

[Sjáðu alla Neovim-flýtilykla sem LazyVim setur upp](https://www.lazyvim.org/keymaps).

## Snögg emoji-tákn

Þú getur notað `Super + Ctrl + E` til að sýna heildstæðan emoji-veljara sem skrifar valið þitt beint inn í forritið sem þú ert í, eða þú getur notað þessa flýtivalkosti. Ýttu á `Shift + CapsLock`, slepptu og skrifaðu síðan tvo lyklana sem fylgja.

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
| `Shift + CapsLock M E` | 🙄 | augnsnúningur    |
| `Shift + CapsLock M I` | 😉 | blink       |
| `Shift + CapsLock M P` | 🙏 | bæn |
| `Shift + CapsLock M D` | 🤤 | slef      |
| `Shift + CapsLock M M` | 💰 | peningar      |
| `Shift + CapsLock M X` | 🎉 | fögnuður |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | skál      |
| `Shift + CapsLock M O` |👌 | í lagi |
| `Shift + CapsLock M G` |👋 | kveðja |
| `Shift + CapsLock M A` |💪 | handleggur |
| `Shift + CapsLock M B` |🤯 | springur |

## Flýtifyllingar

| Flýtilykill       | Fylling       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Nafnið þitt (eins og það var slegið inn við uppsetningu)  |
| `Shift + CapsLock Space E` | Netfangið þitt (eins og það var slegið inn við uppsetningu)  |

Þú getur bætt við fleiri sjálfur með því að breyta `~/.XCompose` og keyra síðan `omarchy restart xcompose` í skjáherminum til að breytingarnar taki gildi.
