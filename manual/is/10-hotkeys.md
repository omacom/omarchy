# Flýtilyklar

Þetta er yfirlitið yfir alla flýtilykla sem Omarchy setur upp. Þú þarft ekki að læra það utanbókar: `Super + K` sýnir alla helstu flýtilyklana á skjánum (`Super + Alt + K` fyrir Tmux-lyklana og `Super + Ctrl + K` fyrir Herdr-lyklana). Ef þú ert rétt að byrja skaltu fyrst lesa [gluggar og vinnusvæði](08-navigation.md).

Super er Windows-lykillinn á PC-lyklaborði og Command á Mac-lyklaborði.

## Hvernig flýtilyklarnir eru skipulagðir

Sérhver flýtilykill er á ákveðnu plani, sem breytitakkar hans ákvarða, og hvert plan hefur eitt hlutverk. Það er það sem kemur í veg fyrir að flýtilyklarnir renni saman í eitt, og það þýðir að þú getur yfirleitt giskað á hvar eitthvað er.

| Plan | Hvað er þar | Dæmi |
| --- | --- | --- |
| `Super + key` | Kerfið: gluggar, vinnusvæði, framsetningar og kjaravalmyndir | `Super + Space` Omarchy-valmynd, `Super + W` loka glugga, `Super + F` fullur skjár |
| `Super + Shift + key` | Forrit | `Super + Shift + B` vafri, `Super + Shift + E` tölvupóstur, `Super + Shift + N` ritill |
| `Super + Ctrl + key` | Borð og kerfisvalmyndir | `Super + Ctrl + A` hljóð, `Super + Ctrl + N` net, `Super + Ctrl + C` tökuvalmynd |
| `Super + Ctrl + Alt + key` | Fljótlegar aðgerðir og upplýsingar | `Super + Ctrl + Alt + T` sýna klukku, `Super + Ctrl + Alt + B` rafhlaða, `Super + Ctrl + Alt + C` skjámynd |

Þegar þú bætir `Alt` við flýtilykil færðu afbrigði af sama hlutnum, aldrei eitthvað óskylt:

- `Super + Shift + B` opnar vafrann; `Super + Shift + Alt + B` opnar einkaglugga
- `Super + Shift + E` opnar tölvupóst; `Super + Shift + Alt + E` byrjar nýjan tölvupóst
- `Super + F` fer í fullan skjá; `Super + Alt + F` fer í fulla breidd
- `Super + Ctrl + C` opnar tökuvalmyndina; `Super + Ctrl + Alt + C` sleppir valmyndinni og tekur skjámynd

Þegar þú bætir við flýtilykli:

1. Veldu planið út frá því hvað hann gerir, veldu síðan lykilinn.
2. Ekki færa núverandi flýtilykil til að búa til pláss. Finndu lausan lykil á rétta planinu.
3. Notaðu `Alt` aðeins fyrir afbrigði af flýtilyklinum án hans.

Nokkrir flýtilyklar brjóta þessar reglur af því að það er þægilegt. `Shift` með ör eða `Tab` færir eða snýr við í stað þess að opna forrit, og `Print`, miðlunarlyklarnir, `Alt + Tab` og `Ctrl + Alt + Del` virka eins og þeir gera alls staðar annars staðar. Þeir eru undantekningar, ekki mynstur til að líkja eftir.

Ef sjálfgefinn lykill hentar þér ekki (segjum að þú viljir `Super + Shift + S` fyrir skjámyndir eins og á Windows) skaltu endurbinda hann undir _Uppsetning > Lyklaborð > Lyklabindingar_ í Omarchy-valmyndinni.

## Að fara um

Sjá [gluggar og vinnusvæði](08-navigation.md) til að fara í gegnum þessa.

### Valmyndir og hjálp

| Flýtilykill | Virkni |
| --- | --- |
| `Super + Space` | Omarchy-valmynd (forrit og allt annað) |
| `Super + Alt + Space` | Forritaröð |
| `Super + D` | Byrja eða hætta að tala við Omavoice (segðu „stop“ til að enda) |
| `Super + Escape` | Kerfisvalmynd (sofna, endurræsa, o.s.frv.) |
| `Super + Ctrl + L` | Læsa tölvu |
| `Super + K` | Sýna alla flýtilykla |
| `Super + Alt + K` | Sýna tmux-flýtilykla |
| `Super + Ctrl + K` | Sýna herdr-flýtilykla |
| `Super + I` | Skipta um inntakstungumál (með fleiri en einni framsetningu eða inntaksaðferð) |
| `Super + Shift + I` | Skipta til baka um inntakstungumál |

### Gluggar og fókus

| Flýtilykill | Virkni |
| --- | --- |
| `Super + W` or `Super + Q` | Loka glugga |
| `Ctrl + Alt + Del` | Loka öllum gluggum |
| `Super + M` | Þrengja glugga niður í bryggjuna |
| `Super + T` | Skipta glugga á milli flísaleggingar/fljótandi |
| `Super + J` | Skipta um stöðu glugga (lárétt/lóðrétt) |
| `Super + O` | Skipta glugga yfir í límfljótandi stöðu |
| `Super + F` | Fara í fullan skjá |
| `Super + Alt + F` | Fara í fulla breidd |
| `Super + Ctrl + F` | Fara í fullan skjá inni í glugga |
| `Super + Arrow` | Færa fókus á glugga í átt örvarinnar, yfir á skjáinn þeim megin við jaðar skjásins |
| `Super + Shift + Arrow` | Skipta á glugga við annan í átt örvarinnar, þar á meðal einn á skjánum þeim megin |
| `Super + Left Mouse` | Draga glugga um |
| `Super + Right Mouse` | Breyta stærð glugga |
| `Alt + Tab` | Fara áfram í gegnum glugga á virka vinnusvæðinu |
| `Alt + Shift + Tab` | Fara aftur á bak í gegnum glugga á virka vinnusvæðinu |

### Framsetningar

| Flýtilykill | Virkni |
| --- | --- |
| `Super + L` | Fara í gegnum dwindle-, fljótandi og rúllandi framsetningarnar |
| `Super + Alt + L` | Fara í gegnum framsetningarnar í öfugri röð |

### Vinnusvæði

| Flýtilykill | Virkni |
| --- | --- |
| `Super + 1…9/0` | Hoppa á tiltekið vinnusvæði (0 er 10) á skjánum sem er í fókus |
| `Super + Tab` | Hoppa á næsta vinnusvæði á skjánum sem er í fókus |
| `Super + Shift + Tab` | Hoppa á fyrra vinnusvæði á skjánum sem er í fókus |
| `Super + Ctrl + Tab` | Hoppa á fyrrverandi vinnusvæði á skjánum sem er í fókus |
| `Super + Shift + 1…9/0` | Færa glugga á vinnusvæði á skjánum sem er í fókus |
| `Super + Shift + Alt + 1…9/0` | Færa glugga á vinnusvæði á skjánum sem er í fókus án þess að fylgja honum eftir |
| `Super + Scroll Wheel` | Skruna í gegnum vinnusvæði á skjánum sem er í fókus |
| `Super + S` | Kveikja/slökkva á fullri kladdasíðu |
| `Super + Alt + S` | Færa glugga á fulla kladdasíðu |
| `Super + U` | Sýna eða fela vinnusvæði umboðsmanna, þar sem umboðsmenn vinna án þess að vera fyrir þér |
| `Super + the key above Tab` (grave on US layouts) | Kveikja/slökkva á Quake-stjórnborði |
| `Super + Shift + the key above Tab` (grave on US layouts) | Færa glugga á Quake-stjórnborð |

Á snertifleti skipta þriggja og fjögurra fingra strjúkingar um vinnusvæði, færa glugga og opna valmyndina og Quake-stjórnborðið; sjá [lyklaborð, mús og snertiflötur](35-keyboard-mouse-trackpad.md) fyrir látbragðið.

### Skjáir og aðdráttur

| Flýtilykill | Virkni |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Færa glugga á skjáinn í þá átt |
| `Super + Shift + Alt + Arrows` | Færa vinnusvæði á skjáinn í þá átt |
| `Ctrl + Alt + Tab`| Færa fókus áfram í gegnum skjái |
| `Ctrl + Alt + Shift + Tab`| Færa fókus aftur á bak í gegnum skjái |
| `Super + /` | Stíga áfram í gegnum valkosti fyrir stærðarhlutfall skjás |
| `Super + Alt + /` | Stíga aftur á bak í gegnum valkosti fyrir stærðarhlutfall skjás |
| `Super + Ctrl + Z` | Auka aðdrátt á skjá (endurtaktu fyrir meiri aðdrátt) |
| `Super + Ctrl + Alt + Z` | Minnka aðdrátt alveg út af skjá |

### Að breyta stærð glugga

| Flýtilykill | Virkni |
| --- | --- |
| `Super + Minus` | Stækka glugga til vinstri |
| `Super + Equal` | Þrengja glugga til vinstri |
| `Super + Shift + Minus` | Þrengja glugga upp |
| `Super + Shift + Equal` | Stækka glugga niður |
| `Super + Alt + Minus/Equal` | Sama stærðarbreyting í minni skrefum |
| `Super + Ctrl + Minus/Equal` | Sama stærðarbreyting í stærri skrefum |
| `Super + Alt + Home` | Vista breidd glugga |
| `Super + Home` | Endurheimta vistaða breidd glugga |

Stærðarbreyting notar tvo lyklana hægra megin við 0, hvað sem lyklaborðið þitt prentar á þá: `-` og `=` á bandarískum lyklaborðum, `+` og `´` á dönskum og sænskum, `+` og `\` á norskum, `ß` og `´` á þýskum, `'` og `¡` á spænskum, og `-` og `^` á japönskum (JIS). `Super + K` sýnir þá eins og lyklaborðið þitt prentar þá. Á JIS er `Super + ^` `Super + Equal`, en `Super + Shift + -` (sem skrifar `=`) er `Super + Shift + Minus`. Stærðarhlutfall skjás og lykilorðastjórinn nota `/`; á framsetningum þar sem `/` fæst aðeins með Shift, eins og á flestum evrópskum, nota þau í staðinn lykilinn vinstra megin við hægri Shift (`-` á dönsku og þýsku).

### Gluggahópar

| Flýtilykill | Virkni |
| --- | --- |
| `Super + G` | Kveikja/slökkva á flokkun glugga |
| `Super + Alt + G` | Færa glugga úr flokkun |
| `Super + Alt + Tab` | Fara á milli glugga í flokkun |
| `Super + Alt + Shift + Tab` | Fara aftur á bak á milli glugga í flokkun |
| `Super + Alt + Scroll Wheel` | Fara á milli glugga í flokkun |
| `Super + Alt + 1/2/3/4/5` | Hoppa á tiltekinn glugga í flokkun |
| `Super + Alt + Arrow` | Færa glugga inn í flokkun í átt örvarinnar, þar á meðal einn á skjánum þeim megin |
| `Super + Ctrl + Left/Right` | Fara á milli glugga inni í flísahópi |

## Kerfisstýringar

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Hljóðborð    |
| `Super + Ctrl + B`           | Bluetooth-borð    |
| `Super + Ctrl + N`           | Wi-Fi/netborð    |
| `Super + Ctrl + D`           | Skjáborð    |
| `Super + Ctrl + P`           | Orkuborð    |
| `Super + Ctrl + X`           | Umboðsmannaborð    |
| `Super + Ctrl + Alt + D`           | Dagatalsborð    |
| `Super + Ctrl + Alt + E`           | Heimsklukkuborð    |
| `Super + Ctrl + 1-9`           | Kveikja/slökkva á stöngborði eftir stöðu    |
| `Super + Ctrl + S` | Deilivalmynd (í gegnum LocalSend) |
| `Super + Ctrl + C` | Tökuvalmynd (skjámynd, upptaka, litaveljari) |
| `Super + Ctrl + O` | Rofavalmynd |
| `Super + Ctrl + H` | Vélbúnaðarvalmynd |
| `Super + Ctrl + E` | Emojí-veljari |
| `Super + Ctrl + .` | Umbreyta miðlum |
| `Super + Shift + Ctrl + A` | Ræsa sjálfgefna agentinn þinn |
| `Power` key | Kerfisvalmynd |
| `Super + Shift + Copilot` key | Omarchy-valmynd |

## Aðlögun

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
| `Touchpad Toggle` | Kveikja eða slökkva á snertifleti |
| `Display` key | Fara í gegnum framsetningar vinnusvæða |
| `Alt + Play` | Næsta lag |
| `Alt + Shift + Play` | Fyrra lag |

## Að ræsa forrit

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Super + Return`           | Skjáhermir    |
| `Super + Alt + Return` | Tmux-skjáhermir |
| `Super + Ctrl + Return` | Herdr (agent-stjóri) |
| `Super + Shift + Return` or `Super + Shift + B`  | Vafri    |
| `Super + Shift + Alt + B`           | Vafri (einka-/hulduhamur)    |
| `Super + Shift + F`           | Skráarstjóri    |
| `Super + Shift + Alt + F`           | Skráarstjóri í vinnuskrá skjáhermis    |
| `Super + Shift + M`           | Tónlist (Spotify)    |
| `Super + Shift + Alt + M`           | Tónlist (cliamp)    |
| `Super + Shift + /`           | Lykilorðastjóri (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Reiknivél (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, eftir uppsetningu)    |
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

Breyttu eða bættu við flýtilyklum undir _Uppsetning > Lyklaborð > Lyklabindingar_.

Í útgáfunni fyrir Kína fara flýtilyklarnir fyrir þjónustur sem virka ekki á meginlandi Kína á staðbundnu staðgenglana þeirra: `Super + Shift + A` opnar DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap og `Super + Shift + X` Weibo. Flýtilyklarnir fyrir Spotify, Signal, HEY, WhatsApp, Google Messages og Google Photos eru skildir eftir óbundnir þar.

## Alhliða klippiborð

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Super + A`           | Velja allt í forritum sem styðja `Ctrl + A`    |
| `Super + C`           | Afrita    |
| `Super + X`           | Klippa (ekki í skjáhermi)    |
| `Super + V`           | Líma    |
| `Super + Ctrl + V`           | Klippiborðsstjóri    |

Þetta virkar alls staðar, líka í skjáherminum. Sjá [klippiborð](11-unified-clipboard-history.md).

## Taka

| Flýtilykill              | Virkni                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Skjámynd                      |
| `Super + Ctrl + Alt + C`            | Skjámynd (sama mynd, fyrir lyklaborð án Print Screen-lykils) |
| `Super + Ctrl + C` | Tökuvalmynd |
| `Alt + Print Screen`            | Skjáupptaka                     |
| `Super + Shift + Ctrl + Alt + C` | Skjáupptaka án hljóðs, sleppir valmyndinni (ýttu aftur til að stöðva) |
| `Super + Print Screen` | Litaveljari |
| `Super + Ctrl + Print Screen` | Textatöku á klippiborð |
| `Super + Alt + [` | Gera vefmyndavélarlag minna meðan á upptöku stendur |
| `Super + Alt + ]` | Gera vefmyndavélarlag stærra meðan á upptöku stendur |
| `Alt + Shift + L` | Afrita núverandi URL frá vefforriti eða vafra |
| `Alt + Shift + D` | Sækja myndbandið á núverandi síðu í `~/Videos` |
| `Alt + Space` | Byrja/stöðva talinnslátt (þarfnast _Uppsetning > Sjálfgefið > Talinnsláttur_) |
| `Right Alt` | Haltu inni til að tala inn (þarfnast _Uppsetning > Sjálfgefið > Talinnsláttur_) |

Með skjáupptökum spyr flýtilykillinn fyrst hvaða hljóð þú vilt, byrjar síðan upptökuna. Ýttu á hann aftur til að stöðva. Sjá [skjámyndir og upptaka](14-screenshots-recording.md) fyrir nánari upplýsingar.

Allir tökuvalkostir eru líka aðgengilegir undir _Kveikja > Taka_ í Omarchy-valmyndinni (`Super + Space`).

## Tilkynningar

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Super + ,` | Bregðast við nýjustu tilkynningunni: opna hana eða ýta á eina hnappinn hennar, velja úr valkostum hennar, eða vísa henni frá þegar hún hefur enga  |
| `Super + Shift + ,` | Vísa öllum tilkynningum frá |
| `Super + Ctrl + ,` | Stjórna tilkynningum með lyklaborðinu  |
| `Super + Alt + ,` | Vísa nýjustu tilkynningunni frá  |
| `Super + Shift + Alt + ,` | Opna feril tilkynninga  |
| `Super + Ctrl + Alt + ,` | Kveikja/slökkva á þöggun tilkynninga  |

## Stíll

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Velja nýtt þema (einnig `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Velja bakgrunn þema (einnig `Super + Ctrl + Space`) |
| `Super + Backspace` | Kveikja/slökkva á gegnsæi á glugga |
| `Super + Ctrl + Backspace` | Kveikja/slökkva á ferköntuðu hlutfalli fyrir einn glugga |

Bættu við þínum eigin bakgrunnsmyndum með _Setja upp > Stíll > Bakgrunnur_ í Omarchy-valmyndinni.

Allir stílvalkostir eru líka aðgengilegir undir _Útlit_ í Omarchy-valmyndinni (`Super + Space`).

## Rofar

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Kveikja/slökkva á læsingu í aðgerðaleysi |
| `Super + Ctrl + Delete` | Kveikja/slökkva á skjá fartölvu |
| `Super + Ctrl + Alt + Delete` | Kveikja/slökkva á speglun skjás fartölvu |
| `Super + Shift + Space` | Kveikja/slökkva á efstu stönginni  |
| `Shift + Play` | Skipta yfir í næstu miðilsuppsprettu |
| `Super + Shift + Backspace` | Kveikja/slökkva á bilum milli glugga |
| `Super + Ctrl + Alt + F` | Kveikja/slökkva á fullskjásborði (efsta stöng + bil milli glugga) |

## Áminningar

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Stilla áminningu  |
| `Super + Ctrl + Alt + R` | Sjá allar áminningar  |
| `Super + Ctrl + Shift + R` | Hreinsa allar áminningar  |

## Upplýsingar

| Flýtilykill                  | Virkni              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Sýna klukku sem tilkynningu  |
| `Super + Ctrl + Alt + B` | Sýna rafhlöðu sem tilkynningu  |
| `Super + Ctrl + Alt + W` | Kveikja/slökkva á veðri sem tilkynningu  |

## Tmux

Flestir Tmux-flýtilyklar byrja á forskeytislyklinum: ýttu á hann, slepptu, ýttu síðan á næsta lykil. Forskeytið er `Ctrl + Space` (`Ctrl + B` virkar líka). Þú getur breytt þessum flýtilyklum í `~/.config/tmux/tmux.conf`. Sjá [skjáhermir](25-terminal.md#tmux) fyrir hvað Tmux er.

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
| `Prefix + s` | Sýna lista yfir lotur |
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

### Tmux-framsetningarföll

Þessi föll verður að keyra inni í Tmux-lotu. Sjá [Tmux-framsetningarföll](25-terminal.md#tmux-layout-functions) fyrir hvernig hvert þeirra lítur út.

| Skipun | Virkni |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Búa til þróunarframsetningu með ritli, AI og skjáhermi |
| `tdlm <ai> [<second_ai>]` | Búa til þróunarframsetningu fyrir hverja undirskrá |
| `tds` | Búa til þróunarferning með ritli, mismunavaktara, skjáhermi og opencode |
| `tsl <count> <command>` | Búa til kvik af rúðum í framsetningu |

## Ghostty-skjáhermir

Ghostty er einn af [skjáhermunum](25-terminal.md) sem þú getur sett upp með _Setja upp > Skjáhermir_ í Omarchy-valmyndinni.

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
| `Shift + Pg Up/Down` | Skruna ferilinn |
| `Ctrl + Left mouse` | Opna hlekk í vafra |

## Skráarstjóri

| Flýtilykill              | Virkni                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Fara á slóð                     |
| `Space`               | Forskoða skrá (örvar færa þig um) |
| `Alt + Up`       | Fara upp í efri möppu        |

## Neovim (w/ lazyvim)

### Að fara um

| Flýtilykill                   | Virkni                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Sýna valkosti skipana            |
| `Space Space`              | Opna skrá með óljósri leit      |
| `Space E`                  | Kveikja/slökkva á hliðarrönd                  |
| `Space G G`                | Sýna git-stýringar               |
| `Space S G`                | Leita í innihaldi skráa             |
| `Ctrl + W W`               | Hoppa á milli hliðarrandar og ritils |
| `Ctrl + Left/right arrow`  | Breyta stærð hliðarrandar          |
| `Shift + H`                      | Fara á skráarflipa til vinstri             |
| `Shift + L`                      | Fara á skráarflipa til hægri            |
| `Space B D`                | Loka skráarflipa                  |

### Í hliðarröndinni

| Flýtilykill                   | Virkni                        |
| ------------------------ | ------------------------------- |
| `A`                        | Bæta við nýrri skrá í efri skrá      |
| `Shift + A`                | Bæta við nýrri undirskrá í efri skrá    |
| `D`                        | Eyða auðkenndri skrá/skráarsafni     |
| `M`                        | Færa auðkennda skrá/skráarsafn       |
| `R`                        | Endurnefna auðkennda skrá/skráarsafn     |
| `?`                        | Sýna hjálp fyrir allar skipanir      |

[Sjá alla Neovim-flýtilyklana sem LazyVim setur upp](https://www.lazyvim.org/keymaps).

## Fljótleg emojí

Þú getur notað `Super + Ctrl + E` til að sýna heildstæðan emojí-veljara sem skrifar valið þitt beint inn í forritið sem þú ert í, eða þú getur notað þessa fljótlegu aðgangskosti. Ýttu á `Shift + CapsLock`, slepptu og skrifaðu síðan tvo lyklana sem fylgja.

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
| `Shift + CapsLock M X` | 🎉 | fagna |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | skála      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | kveðja |
| `Shift + CapsLock M A` |💪 | handleggur |
| `Shift + CapsLock M B` |🤯 | springa |

## Fljótlegar útfyllingar

| Flýtilykill       | Útfylling       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (langband)   |
| `Shift + CapsLock Space N` | Nafnið þitt (eins og þú slóst það inn við uppsetningu)  |
| `Shift + CapsLock Space E` | Netfangið þitt (eins og þú slóst það inn við uppsetningu)  |

Þú getur bætt við fleiri sjálfur með því að breyta `~/.XCompose` og keyra síðan `omarchy restart xcompose` í skjáherminum til að breytingarnar taki gildi.
