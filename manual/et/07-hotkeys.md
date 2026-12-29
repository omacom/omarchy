# Kiirklahvid

Kõiki peamisi klahviseadeid näed klahvikombinatsiooniga `Super + K` (Tmuxi seadeid `Super + Alt + K` ja Herdr'i seadeid `Super + Ctrl + K`).

## Kuidas kiirklahvid on paigutatud

Iga kiirklahv asub ühel tasandil, mille määravad selle modifikaatoriklahvid, ja igal tasandil on üks ülesanne. Just see hoiab kiirklahvid omavahel selgelt eristatuna ja tähendab, et tavaliselt oskad ära arvata, kus miski asub.

| Tasand | Mis seal asub | Näited |
| --- | --- | --- |
| `Super + key` | Süsteem: aknad, tööruumid, paigutused ja põhimenüüd | `Super + Space` Omarchy menüü, `Super + W` akna sulgemine, `Super + F` täisekraan |
| `Super + Shift + key` | Rakendused | `Super + Shift + B` brauser, `Super + Shift + E` e-post, `Super + Shift + N` redaktor |
| `Super + Ctrl + key` | Paneelid ja süsteemimenüüd | `Super + Ctrl + A` heli, `Super + Ctrl + N` võrk, `Super + Ctrl + C` jäädvustamismenüü |
| `Super + Ctrl + Alt + key` | Kiirtoimingud ja teated | `Super + Ctrl + Alt + T` kellaaja näitamine, `Super + Ctrl + Alt + B` aku, `Super + Ctrl + Alt + C` ekraanipilt |

`Alt` lisamine kiirklahvile annab sama asja variandi, mitte kunagi midagi täiesti muud:

- `Super + Shift + B` avab brauseri; `Super + Shift + Alt + B` avab privaatse akna
- `Super + Shift + E` avab e-posti; `Super + Shift + Alt + E` alustab uut kirja
- `Super + F` läheb täisekraanile; `Super + Alt + F` läheb täislaiusesse
- `Super + Ctrl + C` avab jäädvustamismenüü; `Super + Ctrl + Alt + C` jätab menüü vahele ja teeb ekraanipildi

Kiirklahvi lisamisel:

1. Vali tasand selle järgi, mida see teeb, seejärel vali klahv.
2. Ära liiguta olemasolevat kiirklahvi ruumi tegemiseks. Leia õigel tasandil vaba klahv.
3. Kasuta `Alt` ainult selle kiirklahvi variandi jaoks, millel seda pole.

Mõned kiirklahvid rikuvad neid reegleid, sest nii on mugav. `Shift` koos nooleklahvi või `Tab`-iga liigutab või pöörab suunda, selle asemel et avada rakendust, ning `Print`, meediaklahvid, `Alt + Tab` ja `Ctrl + Alt + Del` töötavad samamoodi nagu kõikjal mujal. Need on erandid, mitte mustrid, mida kopeerida.

Kui vaikeseade sulle ei sobi (näiteks soovid ekraanipiltide jaoks `Super + Shift + S` nagu Windowsis), seo see ümber failis `~/.config/hypr/bindings.lua`.

## Navigeerimine

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + Space` | Omarchy menüü (rakendused ja kõik muu) |
| `Super + Alt + Space` | Rakenduste ruudustik |
| `Super + Escape` | Süsteemimenüü (peatamine, taaskäivitamine jne) |
| `Super + Ctrl + L` | Arvuti lukustamine |
| `Super + W` või `Super + Q` | Akna sulgemine |
| `Ctrl + Alt + Del` | Kõigi akende sulgemine |
| `Super + K` | Kõigi kiirklahvide näitamine |
| `Super + Alt + K` | tmuxi kiirklahvide näitamine |
| `Super + Ctrl + K` | herdr'i kiirklahvide näitamine |
| `Super + M` | Akna minimeerimine dokki |
| `Super + T` | Akna lülitamine paanpaigutuse ja hõljumise vahel |
| `Super + J` | Akna asendi lülitamine (horisontaalne/vertikaalne) |
| `Super + O` | Akna lülitamine kleepuvaks ja hõljuvaks |
| `Super + L` | Liigu läbi dwindle'i, hõljuva ja keriva paigutuse |
| `Super + Alt + L` | Liigu läbi paigutuste tagurpidi |
| `Super + F` | Täisekraanile minek |
| `Super + Alt + F` | Täislaiusesse minek |
| `Super + Ctrl + F` | Täisekraanile minek akna sees |
| `Super + 1…9/0` | Hüppa fokuseeritud monitoril kindlasse tööruumi (0 on 10) |
| `Super + Tab` | Hüppa fokuseeritud monitoril järgmisse tööruumi |
| `Super + Shift + Tab` | Hüppa fokuseeritud monitoril eelmisse tööruumi |
| `Super + Ctrl + Tab` | Hüppa fokuseeritud monitoril varasemasse tööruumi |
| `Super + Shift + 1…9/0` | Liiguta aken fokuseeritud monitori tööruumi |
| `Super + Shift + Alt + 1…9/0` | Liiguta aken fokuseeritud monitori tööruumi ilma järgnemata |
| `Super + S` | Täieliku scratchpad'i lülitamine |
| `Super + Alt + S` | Liiguta aken täielikku scratchpad'i |
| `Super + the key above Tab` (grave USA paigutustel) | Quake'i konsooli lülitamine |
| `Super + Shift + the key above Tab` (grave USA paigutustel) | Liiguta aken Quake'i konsooli |
| `Super + Shift + Ctrl + Arrows` | Liiguta aken selles suunas asuvale monitorile |
| `Super + Shift + Alt + Arrows` | Liiguta tööruum selles suunas asuvale monitorile |
| `Super + Arrow` | Liiguta fookus noole suunas olevale aknale, liikudes ekraani serval edasi selle külje monitorile |
| `Super + Shift + Arrow` | Vaheta aken noole suunas oleva teisega, sealhulgas selle külje monitoril olevaga |
| `Super + Minus` | Laienda akent vasakule |
| `Super + Equal` | Kahanda akent vasakule |
| `Super + Shift + Minus` | Kahanda akent üles |
| `Super + Shift + Equal` | Laienda akent alla |
| `Super + Alt + Minus/Equal` | Sama suuruse muutmine väiksemate sammudega |
| `Super + Ctrl + Minus/Equal` | Sama suuruse muutmine suuremate sammudega |
| `Super + Alt + Home` | Salvesta akna laius |
| `Super + Home` | Taasta salvestatud akna laius |
| `Super + Left Mouse` | Lohista akent ringi |
| `Super + Right Mouse` | Muuda akna suurust |
| `Super + Scroll Wheel` | Keri läbi fokuseeritud monitori tööruumide |
| `Super + G` | Akende rühmitamise lülitamine |
| `Super + Alt + G` | Liiguta aken rühmitusest välja |
| `Super + Alt + Tab` | Liigu rühmas akende vahel |
| `Super + Alt + Shift + Tab` | Liigu rühmas akende vahel tagurpidi |
| `Super + Alt + Scroll Wheel` | Liigu rühmas akende vahel |
| `Super + Alt + 1/2/3/4/5` | Hüppa rühmas kindla akna juurde |
| `Super + Alt + Arrow` | Liiguta aken noole suunas rühma, sealhulgas selle külje monitoril olevasse |
| `Super + Ctrl + Left/Right` | Liigu paanpaigutuse rühma sees akende vahel |
| `Super + Ctrl + Z` | Suumi ekraanil sisse (korda suurema suumi jaoks) |
| `Super + Ctrl + Alt + Z` | Suumi ekraanilt täielikult välja |
| `Super + /` | Liigu edasi läbi monitori skaleerimisvalikute |
| `Super + Alt + /` | Liigu tagasi läbi monitori skaleerimisvalikute |
| `Alt + Tab` | Liigu edasi läbi aktiivse tööruumi akende |
| `Alt + Shift + Tab` | Liigu tagurpidi läbi aktiivse tööruumi akende |
| `Ctrl + Alt + Tab` | Liiguta fookust edasi läbi monitoride |
| `Ctrl + Alt + Shift + Tab` | Liiguta fookust tagurpidi läbi monitoride |
| `Super + I` | Vaheta sisestuskeelt (kui on rohkem kui üks paigutus või sisestusmeetod) |
| `Super + Shift + I` | Vaheta sisestuskeelt tagasi |

Puuteplaadil vahetavad kolme ja nelja sõrme pühked tööruume, liigutavad aknaid ning avavad menüü ja Quake'i konsooli; žestide kohta vaata [klaviatuur, hiir ja puuteplaat](34-keyboard-mouse-trackpad.md).

Suuruse muutmine kasutab kahte klahvi, mis asuvad 0-st paremal, ükskõik mida sinu klaviatuur neile trükib: `-` ja `=` USA klaviatuuridel, `+` ja `´` taani ja rootsi klaviatuuridel, `+` ja `\` norra klaviatuuridel, `ß` ja `´` saksa klaviatuuridel, `'` ja `¡` hispaania klaviatuuridel ning `-` ja `^` jaapani (JIS) klaviatuuridel. `Super + K` loetleb need nii, nagu sinu klaviatuur neid trükib. JIS-il on `Super + ^` sama mis `Super + Equal`, samas kui `Super + Shift + -` (mis trükib `=`) on `Super + Shift + Minus`. Monitori skaleerimine ja paroolihaldur kasutavad `/`; paigutustel, mis trükivad `/` ainult koos Shiftiga, nagu enamik Euroopa omi teeb, kasutavad nad selle asemel paremast Shiftist vasakul asuvat klahvi (`-` taani ja saksa puhul).

## Süsteemi juhtelemendid

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + Ctrl + A` | Helipaneel |
| `Super + Ctrl + B` | Bluetoothi paneel |
| `Super + Ctrl + N` | Wifi/võrgu paneel |
| `Super + Ctrl + D` | Ekraanipaneel |
| `Super + Ctrl + P` | Toitepaneel |
| `Super + Ctrl + X` | Agentide paneel |
| `Super + Ctrl + Alt + D` | Kalendripaneel |
| `Super + Ctrl + Alt + E` | Maailmakella paneel |
| `Super + Ctrl + 1-9` | Lülita ribapaneeli asendi järgi |
| `Super + Ctrl + S` | Jagamismenüü (LocalSendi kaudu) |
| `Super + Ctrl + C` | Jäädvustamise juhtelemendid (ekraanipilt/-salvestus/valija) |
| `Super + Ctrl + O` | Menüü lülitamine |
| `Super + Ctrl + H` | Riistvaramenüü |
| `Super + Ctrl + E` | Emoji valija |
| `Super + Ctrl + .` | Meedia transkoodimine |
| `Super + Shift + Ctrl + A` | Käivita oma vaikeagent |
| `Power` klahv | Süsteemimenüü |
| `Super + Shift + Copilot` klahv | Omarchy menüü |

## Kohandused

| Kiirklahv | Funktsioon |
| --- | --- |
| `Shift + Brightness Up` | Maksimaalne ekraani heledus |
| `Shift + Brightness Down` | Minimaalne ekraani heledus |
| `Alt + Brightness Up/Down` | Täpsed 1% heleduse muutused |
| `Alt + Volume Up/Down` | Täpsed 1% helitugevuse muutused |
| `Keyboard Brightness Up/Down` | Klaviatuuri taustvalgus heledamaks/tumedamaks |
| `Keyboard Backlight` | Klaviatuuri taustvalguse tasemete vahel liikumine |
| `Ctrl + Brightness Up/Down` | Klaviatuuri taustvalgus heledamaks/tumedamaks klaviatuuridel, millel pole oma klahve |
| `Mic Mute` | Mikrofoni vaigistamine |
| `Shift + Mute` | Heliväljundi vahetamine |
| `Touchpad Toggle` | Puuteplaadi sisse- või väljalülitamine |
| `Display` klahv | Tööruumi paigutuse vahetamine |
| `Alt + Play` | Järgmine lugu |
| `Alt + Shift + Play` | Eelmine lugu |

## Rakenduste käivitamine

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + Return` | Terminal |
| `Super + Alt + Return` | Tmuxi terminal |
| `Super + Ctrl + Return` | Herdr (agentide haldur) |
| `Super + Shift + Return` või `Super + Shift + B` | Brauser |
| `Super + Shift + Alt + B` | Brauser (privaatne/inkognito) |
| `Super + Shift + F` | Failihaldur |
| `Super + Shift + Alt + F` | Failihaldur terminali cwd-s |
| `Super + Shift + M` | Muusika (Spotify) |
| `Super + Shift + Alt + M` | Muusika (cliamp) |
| `Super + Shift + /` | Paroolihaldur (1password) |
| `Super + Shift + Q` või `Calculator` klahv | Kalkulaator (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker, kui see on paigaldatud) |
| `Super + Shift + T` | Aktiivsus (btop) |
| `Super + Shift + N` | Redaktor (Plain või sinu valitud vaikeredaktor) |
| `Super + Shift + C` | Kalender ([HEY](https://hey.com/)) |
| `Super + Shift + E` | E-post ([HEY](https://hey.com/)) |
| `Super + Shift + Alt + E` | Uus e-kiri ([HEY](https://hey.com/)) |
| `Super + Shift + A` | AI (ChatGPT) |
| `Super + Shift + Alt + A` | AI (Grok) |
| `Super + Shift + G` | Sõnumirakendus (Signal) |
| `Super + Shift + P` | Google Photos |
| `Super + Shift + S` | Google Maps |
| `Super + Shift + Alt + G` | Sõnumirakendus (WhatsApp) |
| `Super + Shift + Ctrl + G` | Sõnumirakendus (Google) |
| `Super + Shift + O` | Obsidian |
| `Super + Shift + W` | Kirjutamine (Omawrite) |
| `Super + Shift + X` | X |
| `Super + Shift + Alt + X` | X (uus postitus) |
| `Super + Shift + Y` | YouTube |

Muuda/lisa seadeid failis `~/.config/hypr/bindings.lua`.

Hiina väljaandes lähevad nende teenuste kiirklahvid, mis Mandri-Hiinas ei tööta, nende kohalikele asendajatele: `Super + Shift + A` avab DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap ja `Super + Shift + X` Weibo. Spotify, Signal, HEY, WhatsApp, Google Messages ja Google Photos kiirklahvid on seal sidumata jäetud.

## Universaalne lõikelaud

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + A` | Vali kõik rakendustes, mis toetavad `Ctrl + A` |
| `Super + C` | Kopeeri |
| `Super + X` | Lõika (mitte terminalis) |
| `Super + V` | Kleebi |
| `Super + Ctrl + V` | Lõikelaua haldur |

Tavaliselt Linuxis pead terminalis kopeerimiseks ja kleepimiseks kasutama `Ctrl + Shift + C/V` ja mujal kõikjal `Ctrl + C/V`. Need Omarchy ühtsed lõikelaua kiirklahvid töötavad kõikjal.

## Jäädvustamine

| Kiirklahv | Funktsioon |
| --- | --- |
| `Print Screen` | Ekraanipilt |
| `Super + Ctrl + Alt + C` | Ekraanipilt (sama võte klaviatuuridele, millel pole Print Screen klahvi) |
| `Super + Ctrl + C` | Jäädvustamismenüü |
| `Alt + Print Screen` | Ekraanisalvestus |
| `Super + Shift + Ctrl + Alt + C` | Ekraanisalvestus ilma helita, menüü vahele jättes (peatamiseks vajuta uuesti) |
| `Super + Print Screen` | Värvivalija |
| `Super + Ctrl + Print Screen` | Teksti eraldamine lõikelauale |
| `Super + Alt + [` | Tee veebikaamera ülekate salvestamise ajal väiksemaks |
| `Super + Alt + ]` | Tee veebikaamera ülekate salvestamise ajal suuremaks |
| `Alt + Shift + L` | Kopeeri praegune URL veebirakendusest või brauserist |
| `Alt + Shift + D` | Laadi praegusel lehel olev video alla kausta `~/Videos` |
| `Alt + Space` | Dikteerimise alustamine/peatamine (nõuab _Setup > Defaults > Dictation_) |
| `Right Alt` | Hoia dikteerimiseks all (nõuab _Setup > Defaults > Dictation_) |

Ekraanisalvestuste puhul küsib kiirklahv esmalt, millist heli soovid, seejärel alustab salvestamist. Peatamiseks vajuta seda uuesti. Üksikasju vaata [ekraanipildid ja salvestamine](12-screenshots-recording.md).

Kõik jäädvustamisvalikud on juurdepääsetavad ka Omarchy menüüs (`Super + Space`) jaotuses _Trigger > Capture_.

## Teavitused

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + ,` | Tegutse viimase teavitusega: ava see või vajuta selle ainsale nupule, vali selle valikute seast või sulge see, kui valikuid pole |
| `Super + Shift + ,` | Sulge kõik teavitused |
| `Super + Ctrl + ,` | Juhi teavitusi klaviatuuriga |
| `Super + Alt + ,` | Sulge viimane teavitus |
| `Super + Shift + Alt + ,` | Ava teavituste ajalugu |
| `Super + Ctrl + Alt + ,` | Teavituste vaigistamise lülitamine |

## Stiil

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + Ctrl + T` | Vali uus teema (ka `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Vali teema taust (ka `Super + Ctrl + Space`) |
| `Super + Backspace` | Akna läbipaistvuse lülitamine |
| `Super + Ctrl + Backspace` | Ühe akna ruudukujulise kuvasuhte lülitamine |

Täiendavad taustapildid asuvad kaustas `~/.config/omarchy/backgrounds/<theme name>`. Saadaval ka Omarchy menüü kaudu _Install > Style > Background_.

Kõik stiilivalikud on juurdepääsetavad ka Omarchy menüüs (`Super + Space`) jaotuses _Appearance_.

## Lülitid

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + Ctrl + I` | Jõudeolekul lukustamise lülitamine |
| `Super + Ctrl + Delete` | Sülearvuti ekraani sisse-/väljalülitamine |
| `Super + Ctrl + Alt + Delete` | Sülearvuti ekraani peegeldamise lülitamine |
| `Super + Shift + Space` | Ülemise riba lülitamine |
| `Shift + Mute` | Lülitu järgmisele heliväljundile |
| `Shift + Play` | Lülitu järgmisele meediaallikale |
| `Super + Shift + Backspace` | Aknavahede lülitamine |
| `Super + Ctrl + Alt + F` | Täisekraani töölauda lülitamine (ülemine riba + aknavahed) |

## Meeldetuletused

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + Ctrl + R` | Määra meeldetuletus |
| `Super + Ctrl + Alt + R` | Vaata kõiki meeldetuletusi |
| `Super + Ctrl + Shift + R` | Kustuta kõik meeldetuletused |

## Märguanded

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + Ctrl + Alt + T` | Näita kellaaega teavitusena |
| `Super + Ctrl + Alt + B` | Näita akut teavitusena |
| `Super + Ctrl + Alt + W` | Ilma teavitusena lülitamine |

## Tmux

Prefiksiklahv on `Ctrl + Space` (töötab ka `Ctrl + B`). Neid seadeid saad muuta failis `~/.config/tmux/tmux.conf`.

### Paanid

| Kiirklahv | Funktsioon |
| --- | --- |
| `Prefix + v` | Jaga paan kõrvuti (vertikaalne) |
| `Prefix + h` | Jaga paan alla (horisontaalne) |
| `Prefix + x` | Sulge paan |
| `Prefix + z` | Paani suumi lülitamine (täisekraan) |
| `Alt + Enter` | Jaga paan alla (ilma prefiksita) |
| `Alt + Shift + Enter` | Jaga paan kõrvuti (ilma prefiksita) |
| `Alt + Escape` | Sulge paan (ilma prefiksita) |
| `Ctrl + Alt + Arrows` | Liigu paanide vahel |
| `Ctrl + Alt + Shift + Arrows` | Muuda paanide suurust |

### Aknad

| Kiirklahv | Funktsioon |
| --- | --- |
| `Prefix + c` | Uus aken |
| `Prefix + k` | Sulge aken |
| `Prefix + r` | Nimeta aken ümber |
| `Alt + 1-9` | Mine kindla akna juurde |
| `Alt + Arrow Left/Right` | Liigu akende vahel |
| `Alt + Shift + Arrow Left/Right` | Liiguta akent vasakule/paremale |

### Seansid

| Kiirklahv | Funktsioon |
| --- | --- |
| `Prefix + C` | Uus seanss |
| `Prefix + K` | Sulge seanss |
| `Prefix + R` | Nimeta seanss ümber |
| `Prefix + N` | Järgmine seanss |
| `Prefix + P` | Eelmine seanss |
| `Alt + Arrow Up/Down` | Liigu seansside vahel |
| `Prefix + s` | Loetle seansid |
| `Prefix + d` | Eraldu seansist |

### Kopeerimisrežiim (vi-stiilis)

| Kiirklahv | Funktsioon |
| --- | --- |
| `Prefix + [` | Sisene kopeerimisrežiimi |
| `v` | Alusta valikut (kopeerimisrežiimis) |
| `y` | Kopeeri valik (kopeerimisrežiimis) |

### Üldine

| Kiirklahv | Funktsioon |
| --- | --- |
| `Prefix + q` | Laadi konfiguratsioon uuesti |
| `Prefix + ?` | Näita Tmuxi klahviseadeid |
| `Prefix + :` | Käsuviip |

### Tmuxi paigutusfunktsioonid

Neid funktsioone tuleb käivitada Tmuxi seansi sees.

| Käsk | Funktsioon |
| --- | --- |
| `tdl <ai> [<second_ai>]` | Loo arenduspaigutus redaktori, AI ja terminaliga |
| `tdlm <ai> [<second_ai>]` | Loo arenduspaigutus iga alamkataloogi jaoks |
| `tds` | Loo arendusruut redaktori, diff-jälgija, terminali ja opencode'iga |
| `tsl <count> <command>` | Loo mitme paaniga parvepaigutus |

## Ghostty Terminal

Ghostty terminal paigaldatakse Omarchy menüü kaudu _Install > Terminal_ abil.

| Kiirklahv | Funktsioon |
| --- | --- |
| `Ctrl + Shift + E` | Uus jaotus alla |
| `Ctrl + Shift + O` | Uus jaotus kõrvale |
| `Ctrl + Alt + Arrows` | Liigu jaotuste vahel |
| `Super + Ctrl + Shift + Arrows` | Muuda jaotuse suurust 10 rea võrra |
| `Super + Ctrl + Shift + Alt + Arrows` | Muuda jaotuse suurust 100 rea võrra |
| `Ctrl + Shift + T` | Uus vahekaart |
| `Ctrl + Shift + Arrows` | Liigu vahekaartide vahel |
| `Alt + Numbers` | Mine kindla vahekaardi juurde |
| `Shift + Pg Up/Down` | Keri ajalugu |
| `Ctrl + Left mouse` | Ava link brauseris |

## Failihaldur

| Kiirklahv | Funktsioon |
| --- | --- |
| `Ctrl + L` | Mine tee juurde |
| `Space` | Faili eelvaade (nooled navigeerivad) |
| `Alt + Up` | Mine üles ülemkausta |

## Neovim (w/ lazyvim)

### Navigeerimine

| Kiirklahv | Funktsioon |
| --- | --- |
| `Space` | Näita käsuvalikuid |
| `Space Space` | Ava fail hägusotsinguga |
| `Space E` | Külgriba lülitamine |
| `Space G G` | Näita giti juhtelemente |
| `Space S G` | Otsi faili sisu |
| `Ctrl + W W` | Hüppa külgriba ja redaktori vahel |
| `Ctrl + Left/right arrow` | Muuda külgriba suurust |
| `Shift + H` | Mine vasakpoolse failivahekaardi juurde |
| `Shift + L` | Mine parempoolse failivahekaardi juurde |
| `Space B D` | Sulge failivahekaart |

### Külgribal olles

| Kiirklahv | Funktsioon |
| --- | --- |
| `A` | Lisa uus fail ülemkataloogi |
| `Shift + A` | Lisa uus alamkataloog ülemkataloogi |
| `D` | Kustuta esiletõstetud fail/kataloog |
| `M` | Liiguta esiletõstetud faili/kataloogi |
| `R` | Nimeta esiletõstetud fail/kataloog ümber |
| `?` | Näita kõigi käskude abi |

[Vaata kõiki LazyVimi seadistatud Neovimi kiirklahve](https://www.lazyvim.org/keymaps).

## Kiiremojid

Saad kasutada `Super + Ctrl + E`, et näidata täielikku emoji valijat, mis trükib sinu valiku otse rakendusse, milles oled, või saad kasutada neid kiirpääsu valikuid.

| Kiirklahv | EM | Vihje |
| --- | --- | --- |
| `Shift + CapsLock M S` | 😄 | naeratus |
| `Shift + CapsLock M C` | 😂 | nutt |
| `Shift + CapsLock M L` | 😍 | armastus |
| `Shift + CapsLock M V` | ✌️ | võit |
| `Shift + CapsLock M H` | ❤️ | süda |
| `Shift + CapsLock M Y` | 👍 | jah |
| `Shift + CapsLock M N` | 👎 | ei |
| `Shift + CapsLock M F` | 🖕 | fuck |
| `Shift + CapsLock M W` | 🤞 | soov |
| `Shift + CapsLock M R` | 🤘 | rokk |
| `Shift + CapsLock M K` | 😘 | suudlus |
| `Shift + CapsLock M E` | 🙄 | silmapööre |
| `Shift + CapsLock M I` | 😉 | silmapilgutus |
| `Shift + CapsLock M P` | 🙏 | palve |
| `Shift + CapsLock M D` | 🤤 | ila |
| `Shift + CapsLock M M` | 💰 | raha |
| `Shift + CapsLock M X` | 🎉 | tähistamine |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | terviseks |
| `Shift + CapsLock M O` | 👌 | ok |
| `Shift + CapsLock M G` | 👋 | tervitus |
| `Shift + CapsLock M A` | 💪 | käsivars |
| `Shift + CapsLock M B` | 🤯 | jahmatus |

## Kiirtäiendused

| Kiirklahv | Täiendus |
| --- | --- |
| `Shift + CapsLock Space Space` | — (mdash) |
| `Shift + CapsLock Space N` | Sinu nimi (nagu seadistamisel sisestatud) |
| `Shift + CapsLock Space E` | Sinu e-post (nagu seadistamisel sisestatud) |

Saad omalt poolt rohkem lisada, muutes faili `~/.XCompose`, seejärel käivitades terminalis `omarchy restart xcompose`, et muudatused rakenduksid.
