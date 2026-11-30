# Flýtilyklar

Þú getur séð allar helstu lyklabindingar með `Super + K` (Tmux-bindingar með `Super + Alt + K` og Herdr-bindingar með `Super + Ctrl + K`).

## Hvernig flýtilyklar eru skipulagðir

Sérhver flýtilykill situr á plani, sem breytitakkar hans ákveða, og hvert plan hefur eitt hlutverk. Það er það sem kemur í veg fyrir að flýtilyklarnir renni saman, og það þýðir að þú getur yfirleitt giskað á hvar eitthvað býr.

| Plan | Hvað býr þar | Dæmi |
| --- | --- | --- |
| `Super + key` | Kerfið: gluggar, vinnusvæði, skipulag og kjarnavalmyndir | `Super + Space` Omarchy-valmynd, `Super + W` loka glugga, `Super + F` fullur skjár |
| `Super + Shift + key` | Forrit | `Super + Shift + B` vafri, `Super + Shift + E` tölvupóstur, `Super + Shift + N` ritill |
| `Super + Ctrl + key` | Spjöld og kerfisvalmyndir | `Super + Ctrl + A` hljóð, `Super + Ctrl + N` net, `Super + Ctrl + C` upptökuvalmynd |
| `Super + Ctrl + Alt + key` | Flýtiaðgerðir og tilkynningar | `Super + Ctrl + Alt + T` sýna tíma, `Super + Ctrl + Alt + B` rafhlaða, `Super + Ctrl + Alt + C` skjámynd |

Að bæta `Alt` við flýtilykil gefur þér afbrigði af sama hlutnum, aldrei eitthvað óskylt:

- `Super + Shift + B` opnar vafrann; `Super + Shift + Alt + B` opnar einkaglugga
- `Super + Shift + E` opnar tölvupóst; `Super + Shift + Alt + E` byrjar nýjan
- `Super + F` fer á fullan skjá; `Super + Alt + F` fer í fulla breidd
- `Super + Ctrl + C` opnar upptökuvalmyndina; `Super + Ctrl + Alt + C` sleppir valmyndinni og tekur skjámynd

Þegar flýtilykli er bætt við:

1. Veldu planið út frá því hvað hann gerir, veldu síðan lykilinn.
2. Ekki færa núverandi flýtilykil til að búa til pláss. Finndu lausan lykil á rétta planinu.
3. Notaðu `Alt` aðeins fyrir afbrigði af flýtilyklinum án hans.

Nokkrir flýtilyklar brjóta þessar reglur af því að þeir eru þægilegir. `Shift` með ör eða `Tab` færir eða snýr við í stað þess að opna forrit, og `Print`, margmiðlunarlyklarnir, `Alt + Tab` og `Ctrl + Alt + Del` virka eins og þeir gera alls staðar annars staðar. Þeir eru undantekningar, ekki mynstur til að herma eftir.

Ef sjálfgefið val hentar þér ekki (segjum að þú viljir `Super + Shift + S` fyrir skjámyndir eins og á Windows) skaltu endurbinda það í `~/.config/hypr/bindings.lua`.

## Að rata um

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Super + Space` | Omarchy-valmynd (forrit og allt annað) |
| `Super + Alt + Space` | Forritayfirlit |
| `Super + Escape` | Kerfisvalmynd (svæfa, endurræsa o.s.frv.) |
| `Super + Ctrl + L` | Læsa tölvu |
| `Super + W` or `Super + Q` | Loka glugga |
| `Ctrl + Alt + Del` | Loka öllum gluggum |
| `Super + K` | Sýna alla flýtilykla |
| `Super + Alt + K` | Sýna tmux-flýtilykla |
| `Super + Ctrl + K` | Sýna herdr-flýtilykla |
| `Super + M` | Lágmarka glugga í dokkinn |
| `Super + T` | Skipta glugga á milli flísalagningar/fljótandi |
| `Super + J` | Skipta um stöðu glugga (lárétt/lóðrétt) |
| `Super + O` | Skipta glugga yfir í sticky'n'floating |
| `Super + L` | Fara í gegnum dwindle-, fljótandi og skrunskipulögin |
| `Super + Alt + L` | Fara í gegnum skipulögin í öfugri röð |
| `Super + F` | Fara á fullan skjá |
| `Super + Alt + F` | Fara í fulla breidd |
| `Super + Ctrl + F` | Fara á fullan skjá inni í glugga |
| `Super + 1…9/0` | Hoppa á tiltekið vinnusvæði (0 er 10) á skjánum sem er í fókus |
| `Super + Tab` | Hoppa á næsta vinnusvæði á skjánum sem er í fókus |
| `Super + Shift + Tab` | Hoppa á fyrra vinnusvæði á skjánum sem er í fókus |
| `Super + Ctrl + Tab` | Hoppa á áður notað vinnusvæði á skjánum sem er í fókus |
| `Super + Shift + 1…9/0` | Færa glugga á vinnusvæði á skjánum sem er í fókus |
| `Super + Shift + Alt + 1…9/0` | Færa glugga á vinnusvæði á skjánum sem er í fókus án þess að fylgja eftir |
| `Super + S` | Skipta á fullum kladda |
| `Super + Alt + S` | Færa glugga í fullan kladda |
| `Super + the key above Tab` (grafarlykill á bandarískum lyklaborðum) | Skipta á Quake-stjórnborði |
| `Super + Shift + the key above Tab` (grafarlykill á bandarískum lyklaborðum) | Færa glugga í Quake-stjórnborð |
| `Super + Shift + Ctrl + Arrows` | Færa glugga á skjáinn í þá átt |
| `Super + Shift + Alt + Arrows` | Færa vinnusvæði á skjáinn í þá átt |
| `Super + Arrow` | Færa fókus á glugga í átt örvarinnar, fara yfir á skjáinn þeim megin við jaðar skjásins |
| `Super + Shift + Arrow` | Skipta glugga við annan í átt örvarinnar, þar á meðal einn á skjánum þeim megin |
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
| `Super + G` | Skipta á flokkun glugga |
| `Super + Alt + G` | Færa glugga úr flokki |
| `Super + Alt + Tab` | Fara á milli glugga í flokki |
| `Super + Alt + Shift + Tab` | Fara afturábak á milli glugga í flokki |
| `Super + Alt + Scroll Wheel` | Fara á milli glugga í flokki |
| `Super + Alt + 1/2/3/4/5` | Hoppa á tiltekinn glugga í flokki |
| `Super + Alt + Arrow` | Færa glugga inn í flokk í átt örvarinnar, þar á meðal einn á skjánum þeim megin |
| `Super + Ctrl + Left/Right` | Fara á milli glugga inni í flísahópi |
| `Super + Ctrl + Z` | Þysja inn á skjáinn (endurtaka fyrir meiri þysjun) |
| `Super + Ctrl + Alt + Z` | Þysja alveg út af skjánum |
| `Super + /` | Fara áfram í gegnum valkosti fyrir kvörðun skjás |
| `Super + Alt + /` | Fara afturábak í gegnum valkosti fyrir kvörðun skjás |
| `Alt + Tab` | Fara áfram í gegnum glugga á virka vinnusvæðinu |
| `Alt + Shift + Tab` | Fara afturábak í gegnum glugga á virka vinnusvæðinu |
| `Ctrl + Alt + Tab` | Færa fókus áfram í gegnum skjái |
| `Ctrl + Alt + Shift + Tab` | Færa fókus afturábak í gegnum skjái |
| `Super + I` | Skipta um inntakstungumál (með fleiri en eina uppröðun eða inntaksaðferð) |
| `Super + Shift + I` | Skipta inntakstungumáli til baka |

Á snertifleti skipta þriggja og fjögurra fingra strjúkingar um vinnusvæði, færa glugga og opna valmyndina og Quake-stjórnborðið; sjá [lyklaborð, mús og snertiflöt](34-keyboard-mouse-trackpad.md) fyrir bendingarnar.

Stærðarbreyting notar tvo lyklana hægra megin við 0, hvað sem lyklaborðið þitt prentar á þá: `-` og `=` á bandarískum lyklaborðum, `+` og `´` á dönskum og sænskum, `+` og `\` á norskum, `ß` og `´` á þýskum, `'` og `¡` á spænskum og `-` og `^` á japönskum (JIS). `Super + K` sýnir þá eins og lyklaborðið þitt prentar þá. Á JIS er `Super + ^` það sama og `Super + Equal`, en `Super + Shift + -` (sem slær inn `=`) er `Super + Shift + Minus`. Kvörðun skjás og lykilorðastjórinn nota `/`; á uppröðunum sem slá aðeins inn `/` með Shift, eins og flestar evrópskar gera, nota þau í staðinn lykilinn vinstra megin við hægri Shift (`-` á dönsku og þýsku).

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
| `Super + Ctrl + 1-9` | Skipta á spjaldi á stikunni eftir staðsetningu |
| `Super + Ctrl + S` | Deilingarvalmynd (í gegnum LocalSend) |
| `Super + Ctrl + C` | Upptökustýringar (skjámynd/-upptaka/veljari) |
| `Super + Ctrl + O` | Skipta á valmynd |
| `Super + Ctrl + H` | Vélbúnaðarvalmynd |
| `Super + Ctrl + E` | Emoji-veljari |
| `Super + Ctrl + .` | Umkóða margmiðlunarefni |
| `Super + Shift + Ctrl + A` | Ræsa sjálfgefna agentinn þinn |
| `Power` key | Kerfisvalmynd |
| `Super + Shift + Copilot` key | Omarchy-valmynd |

## Stillingar

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Hámarks birtustig skjás |
| `Shift + Brightness Down` | Lágmarks birtustig skjás |
| `Alt + Brightness Up/Down` | Nákvæmar 1% breytingar á birtustigi |
| `Alt + Volume Up/Down` | Nákvæmar 1% breytingar á hljóðstyrk |
| `Keyboard Brightness Up/Down` | Baklýsing lyklaborðs bjartari/daufari |
| `Keyboard Backlight` | Fara í gegnum stig baklýsingar lyklaborðs |
| `Ctrl + Brightness Up/Down` | Baklýsing lyklaborðs bjartari/daufari, á lyklaborðum án eigin lykla fyrir það |
| `Mic Mute` | Þagga hljóðnemann |
| `Shift + Mute` | Skipta um hljóðútgang |
| `Touchpad Toggle` | Kveikja eða slökkva á snertifletinum |
| `Display` key | Fara í gegnum skipulag vinnusvæðis |
| `Alt + Play` | Næsta lag |
| `Alt + Shift + Play` | Fyrra lag |

## Að ræsa forrit

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Super + Return` | Útstöð |
| `Super + Alt + Return` | Tmux-útstöð |
| `Super + Ctrl + Return` | Herdr (agent-stjóri) |
| `Super + Shift + Return` or `Super + Shift + B` | Vafri |
| `Super + Shift + Alt + B` | Vafri (einka/incognito) |
| `Super + Shift + F` | Skráarstjóri |
| `Super + Shift + Alt + F` | Skráarstjóri í cwd útstöðvarinnar |
| `Super + Shift + M` | Tónlist (Spotify) |
| `Super + Shift + Alt + M` | Tónlist (cliamp) |
| `Super + Shift + /` | Lykilorðastjóri (1password) |
| `Super + Shift + Q` or `Calculator` key | Reiknivél (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker, þegar það er uppsett) |
| `Super + Shift + T` | Virkni (btop) |
| `Super + Shift + N` | Ritill (Plain, eða sjálfgefinn ritill að þínu vali) |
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

## Alhliða klemmuspjald

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Super + A` | Velja allt í forritum sem styðja `Ctrl + A` |
| `Super + C` | Afrita |
| `Super + X` | Klippa (ekki í útstöð) |
| `Super + V` | Líma |
| `Super + Ctrl + V` | Klemmuspjaldsstjóri |

Venjulega á Linux þarftu `Ctrl + Shift + C/V` til að afrita og líma í útstöðinni og `Ctrl + C/V` til að gera það alls staðar annars staðar. Þessir sameinuðu klemmuspjaldsflýtilyklar Omarchy virka alls staðar.

## Upptaka

| Flýtilykill | Virkni |
| ------------------- | ------------------------------ |
| `Print Screen` | Skjámynd |
| `Super + Ctrl + Alt + C` | Skjámynd (sama mynd, fyrir lyklaborð án Print Screen-lykils) |
| `Super + Ctrl + C` | Upptökuvalmynd |
| `Alt + Print Screen` | Skjáupptaka |
| `Super + Shift + Ctrl + Alt + C` | Skjáupptaka án hljóðs, sleppir valmyndinni (ýttu aftur til að stöðva) |
| `Super + Print Screen` | Litaveljari |
| `Super + Ctrl + Print Screen` | Textaútdráttur á klemmuspjald |
| `Super + Alt + [` | Minnka yfirlag vefmyndavélar meðan á upptöku stendur |
| `Super + Alt + ]` | Stækka yfirlag vefmyndavélar meðan á upptöku stendur |
| `Alt + Shift + L` | Afrita núverandi URL úr vefforriti eða vafra |
| `Alt + Shift + D` | Sækja myndbandið á núverandi síðu í `~/Videos` |
| `Alt + Space` | Byrja/stöðva innlestur (krefst _Setup > Defaults > Dictation_) |
| `Right Alt` | Halda inni til að lesa inn (krefst _Setup > Defaults > Dictation_) |

Með skjáupptökum spyr flýtilykillinn fyrst hvaða hljóð þú vilt, byrjar síðan upptökuna. Ýttu á hann aftur til að stöðva. Sjá [skjámyndir og upptaka](12-screenshots-recording.md) fyrir nánari upplýsingar.

Allir upptökuvalkostir eru einnig aðgengilegir undir _Trigger > Capture_ í Omarchy-valmyndinni (`Super + Space`).

## Tilkynningar

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Super + ,` | Bregðast við nýjustu tilkynningunni: opna hana eða ýta á eina hnappinn hennar, velja úr valkostum hennar, eða hunsa hana þegar hún hefur enga |
| `Super + Shift + ,` | Hunsa allar tilkynningar |
| `Super + Ctrl + ,` | Stjórna tilkynningum með lyklaborðinu |
| `Super + Alt + ,` | Hunsa nýjustu tilkynninguna |
| `Super + Shift + Alt + ,` | Opna tilkynningasögu |
| `Super + Ctrl + Alt + ,` | Skipta á þöggun tilkynninga |

## Stíll

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Velja nýtt þema (einnig `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Velja bakgrunn þema (einnig `Super + Ctrl + Space`) |
| `Super + Backspace` | Skipta á gegnsæi á glugga |
| `Super + Ctrl + Backspace` | Skipta á ferningslaga hlutfalli fyrir einn glugga |

Aukabakgrunnsmyndir búa í `~/.config/omarchy/backgrounds/<theme name>`. Einnig aðgengilegt í gegnum _Install > Style > Background_ í Omarchy-valmyndinni.

Allir stílvalkostir eru einnig aðgengilegir undir _Appearance_ í Omarchy-valmyndinni (`Super + Space`).

## Rofar

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Skipta á læsingu við aðgerðaleysi |
| `Super + Ctrl + Delete` | Skipta á skjá fartölvu kveikt/slökkt |
| `Super + Ctrl + Alt + Delete` | Skipta á speglun á skjá fartölvu |
| `Super + Shift + Space` | Skipta á efstu stikunni |
| `Shift + Mute` | Skipta yfir í næsta hljóðútgang |
| `Shift + Play` | Skipta yfir í næsta margmiðlunargjafa |
| `Super + Shift + Backspace` | Skipta á gluggabilum |
| `Super + Ctrl + Alt + F` | Skipta á fullskjás skjáborði (efsta stika + gluggabil) |

## Áminningar

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Stilla áminningu |
| `Super + Ctrl + Alt + R` | Sjá allar áminningar |
| `Super + Ctrl + Shift + R` | Hreinsa allar áminningar |

## Upplýsingar

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Sýna tíma sem tilkynningu |
| `Super + Ctrl + Alt + B` | Sýna rafhlöðu sem tilkynningu |
| `Super + Ctrl + Alt + W` | Skipta á veðri sem tilkynningu |

## Tmux

Forskeytislykillinn er `Ctrl + Space` (`Ctrl + B` virkar líka). Þú getur breytt þessum bindingum í `~/.config/tmux/tmux.conf`.

### Rúður

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Prefix + v` | Skipta rúðu við hliðina (lóðrétt) |
| `Prefix + h` | Skipta rúðu fyrir neðan (lárétt) |
| `Prefix + x` | Drepa rúðu |
| `Prefix + z` | Skipta á þysjun rúðu (fullur skjár) |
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

### Setur

| Flýtilykill | Virkni |
| ----------------------- | --------------------- |
| `Prefix + C` | Ný seta |
| `Prefix + K` | Drepa setu |
| `Prefix + R` | Endurnefna setu |
| `Prefix + N` | Næsta seta |
| `Prefix + P` | Fyrri seta |
| `Alt + Arrow Up/Down` | Fara á milli seta |
| `Prefix + s` | Lista setur |
| `Prefix + d` | Aftengjast setu |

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
| `Prefix + ?` | Sýna Tmux-lyklabindingar |
| `Prefix + :` | Skipanalína |

### Tmux-skipulagsföll

Þessi föll verður að keyra inni í Tmux-setu.

| Skipun | Virkni |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Búa til þróunarskipulag með ritli, AI og útstöð |
| `tdlm <ai> [<second_ai>]` | Búa til þróunarskipulag fyrir hverja undirmöppu |
| `tsl <count> <command>` | Búa til fjölrúðu sveimskipulag |

## Ghostty-útstöð

Ghostty-útstöðin er sett upp með _Install > Terminal_ í gegnum Omarchy-valmyndina.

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

## Skráarstjóri

| Flýtilykill | Virkni |
| ------------------- | ------------------------------ |
| `Ctrl + L` | Fara á slóð |
| `Space` | Forskoða skrá (örvar fletta) |
| `Alt + Up` | Fara upp í yfirmöppu |

## Neovim (með lazyvim)

### Leiðsögn

| Flýtilykill | Virkni |
| ------------------------ | ------------------------------- |
| `Space` | Sýna skipunavalkosti |
| `Space Space` | Opna skrá með fuzzy-leit |
| `Space E` | Skipta á hliðarstiku |
| `Space G G` | Sýna git-stýringar |
| `Space S G` | Leita í innihaldi skráa |
| `Ctrl + W W` | Hoppa á milli hliðarstiku og ritils |
| `Ctrl + Left/right arrow` | Breyta stærð hliðarstiku |
| `Shift + H` | Fara á vinstri skráarflipa |
| `Shift + L` | Fara á hægri skráarflipa |
| `Space B D` | Loka skráarflipa |

### Í hliðarstikunni

| Flýtilykill | Virkni |
| ------------------------ | ------------------------------- |
| `A` | Bæta við nýrri skrá í yfirmöppu |
| `Shift + A` | Bæta við nýrri undirmöppu í yfirmöppu |
| `D` | Eyða auðkenndri skrá/möppu |
| `M` | Færa auðkennda skrá/möppu |
| `R` | Endurnefna auðkennda skrá/möppu |
| `?` | Sýna hjálp fyrir allar skipanir |

[Sjá alla Neovim-flýtilykla sem LazyVim stillir](https://www.lazyvim.org/keymaps).

## Fljótleg emoji-tákn

Þú getur notað `Super + Ctrl + E` til að sýna heildstæðan emoji-veljara sem setur valið á klemmuspjaldið, eða þú getur notað þessa flýtiaðgangsmöguleika.

| Flýtilykill | EM | Vísbending |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | bros |
| `Shift + CapsLock M C` | 😂 | grátur |
| `Shift + CapsLock M L` | 😍 | ást |
| `Shift + CapsLock M V` | ✌️ | sigur |
| `Shift + CapsLock M H` | ❤️ | hjarta |
| `Shift + CapsLock M Y` | 👍 | já |
| `Shift + CapsLock M N` | 👎 | nei |
| `Shift + CapsLock M F` | 🖕 | fjandi |
| `Shift + CapsLock M W` | 🤞 | ósk |
| `Shift + CapsLock M R` | 🤘 | rokk |
| `Shift + CapsLock M K` | 😘 | koss |
| `Shift + CapsLock M E` | 🙄 | augnrullingur |
| `Shift + CapsLock M I` | 😉 | blikk |
| `Shift + CapsLock M P` | 🙏 | biðja |
| `Shift + CapsLock M D` | 🤤 | slef |
| `Shift + CapsLock M M` | 💰 | peningar |
| `Shift + CapsLock M X` | 🎉 | fagnaður |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | skála |
| `Shift + CapsLock M O` |👌 | í lagi |
| `Shift + CapsLock M G` |👋 | kveðja |
| `Shift + CapsLock M A` |💪 | handleggur |
| `Shift + CapsLock M B` |🤯 | hugarblástur |

## Fljótlegar útfyllingar

| Flýtilykill | Útfylling |
| ------------ | ---------- |
| `Shift + CapsLock Space Space` | — (langt bandstrik) |
| `Shift + CapsLock Space N` | Nafnið þitt (eins og það var slegið inn við uppsetningu) |
| `Shift + CapsLock Space E` | Netfangið þitt (eins og það var slegið inn við uppsetningu) |

Þú getur bætt við fleiri af þínum eigin með því að breyta `~/.XCompose` og keyra síðan `omarchy restart xcompose` í útstöðinni til að breytingarnar taki gildi.
