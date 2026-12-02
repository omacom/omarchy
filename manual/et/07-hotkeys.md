# Kiirklahvid

Kõiki peamisi klahvikombinatsioone näed klahvikombinatsiooniga `Super + K` (Tmuxi klahvikombinatsioonid klahvikombinatsiooniga `Super + Alt + K` ja Herdri klahvikombinatsioonid klahvikombinatsiooniga `Super + Ctrl + K`).

## Kuidas kiirklahvid on paigutatud

Iga kiirklahv asub tasandil, mille määravad selle modifikaatorid, ja igal tasandil on üks ülesanne. See hoiab kiirklahvid üksteisest eristatavana ja tähendab, et tavaliselt oskad ära arvata, kus miski asub.

| Tasand | Mis seal asub | Näited |
| --- | --- | --- |
| `Super + key` | Süsteem: aknad, tööruumid, paigutused ja põhimenüüd | `Super + Space` Omarchy menüü, `Super + W` sulge aken, `Super + F` täisekraan |
| `Super + Shift + key` | Rakendused | `Super + Shift + B` brauser, `Super + Shift + E` e-post, `Super + Shift + N` redaktor |
| `Super + Ctrl + key` | Paneelid ja süsteemimenüüd | `Super + Ctrl + A` heli, `Super + Ctrl + N` võrk, `Super + Ctrl + C` jäädvustusmenüü |
| `Super + Ctrl + Alt + key` | Kiirtoimingud ja teadaanded | `Super + Ctrl + Alt + T` näita aega, `Super + Ctrl + Alt + B` aku, `Super + Ctrl + Alt + C` ekraanitõmmis |

`Alt` lisamine kiirklahvile annab sama asja variandi, mitte kunagi midagi seosetut:

- `Super + Shift + B` avab brauseri; `Super + Shift + Alt + B` avab privaatse akna
- `Super + Shift + E` avab e-posti; `Super + Shift + Alt + E` alustab uut e-kirja
- `Super + F` läheb täisekraanile; `Super + Alt + F` läheb täislaiusesse
- `Super + Ctrl + C` avab jäädvustusmenüü; `Super + Ctrl + Alt + C` jätab menüü vahele ja teeb ekraanitõmmise

Kiirklahvi lisamisel:

1. Vali tasand selle järgi, mida see teeb, seejärel vali klahv.
2. Ära nihuta olemasolevat kiirklahvi ruumi tegemiseks. Leia õigel tasandil vaba klahv.
3. Kasuta `Alt`-i ainult selleta kiirklahvi variandi puhul.

Mõned kiirklahvid rikuvad neid reegleid, sest nii on mugav. `Shift` koos noole või `Tab`-iga nihutab või pöörab suunda, selle asemel et rakendust avada, ning `Print`, meediaklahvid, `Alt + Tab` ja `Ctrl + Alt + Del` töötavad samamoodi nagu kõikjal mujal. Need on erandid, mitte mustrid, mida kopeerida.

Kui vaikevalik sulle ei sobi (näiteks soovid ekraanitõmmiste jaoks Windowsi kombel `Super + Shift + S`), seo see ümber failis `~/.config/hypr/bindings.lua`.

## Navigeerimine

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Super + Space`           | Omarchy menüü (rakendused ja kõik muu)    |
| `Super + Alt + Space` | Rakenduste ruudustik |
| `Super + Escape` | Süsteemimenüü (peatamine, taaskäivitamine jne)  |
| `Super + Ctrl + L` | Lukusta arvuti |
| `Super + W` or `Super + Q` | Sulge aken             |
| `Ctrl + Alt + Del` | Sulge kõik aknad |
| `Super + K` | Näita kõiki kiirklahve |
| `Super + Alt + K` | Näita tmuxi kiirklahve |
| `Super + Ctrl + K` | Näita herdri kiirklahve |
| `Super + M` | Minimeeri aken dokki |
| `Super + T`               | Lülita aken paanitud/hõljuva režiimi vahel             |
| `Super + J` | Lülita akna asendit (horisontaalne/vertikaalne) |
| `Super + O`               | Lülita akna muutumine kleepuvaks ja hõljuvaks |
| `Super + L`               | Sirvi läbi dwindle'i, hõljuva ja keriva paigutuse |
| `Super + Alt + L`         | Sirvi paigutusi vastupidises järjekorras |
| `Super + F`                 | Mine täisekraanile              |
| `Super + Alt + F`                 | Mine täislaiusesse              |
| `Super + Ctrl + F`                 | Mine akna sees täisekraanile              |
| `Super + 1…9/0`         | Hüppa fookuses oleval monitoril konkreetsele tööruumile (0 on 10) |
| `Super + Tab` | Hüppa fookuses oleval monitoril järgmisele tööruumile |
| `Super + Shift + Tab` | Hüppa fookuses oleval monitoril eelmisele tööruumile |
| `Super + Ctrl + Tab` | Hüppa fookuses oleval monitoril varasemale tööruumile |
| `Super + Shift + 1…9/0` | Nihuta aken fookuses oleval monitoril tööruumile |
| `Super + Shift + Alt + 1…9/0` | Nihuta aken fookuses oleval monitoril tööruumile ilma järgnemata |
| `Super + S` | Lülita täielikku scratchpad'i |
| `Super + Alt + S` | Nihuta aken täielikku scratchpad'i |
| `Super + the key above Tab` (grave on US layouts) | Lülita Quake'i konsooli |
| `Super + Shift + the key above Tab` (grave on US layouts) | Nihuta aken Quake'i konsooli |
| `Super + Shift + Ctrl + Arrows` | Nihuta aken selles suunas olevale monitorile |
| `Super + Shift + Alt + Arrows` | Nihuta tööruum selles suunas olevale monitorile |
| `Super + Arrow`  | Nihuta fookus noole suunas olevale aknale, liikudes ekraani serval sellel küljel olevale monitorile |
| `Super + Shift + Arrow`  | Vaheta aken noole suunas oleva teisega, sealhulgas sellel küljel oleval monitoril olevaga |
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
| `Super + Scroll Wheel` | Keri läbi fookuses oleva monitori tööruumide |
| `Super + G`               | Lülita akende rühmitamist      |
| `Super + Alt + G`               | Nihuta aken rühmitamisest välja      |
| `Super + Alt + Tab`               | Sirvi rühmituses olevaid aknaid      |
| `Super + Alt + Shift + Tab`               | Sirvi rühmituses olevaid aknaid tagurpidi      |
| `Super + Alt + Scroll Wheel` | Sirvi rühmituses olevaid aknaid |
| `Super + Alt + 1/2/3/4/5`               | Hüppa rühmituses konkreetsele aknale      |
| `Super + Alt + Arrow`  | Nihuta aken noole suunas rühmitusse, sealhulgas sellel küljel oleval monitoril oleva juurde |
| `Super + Ctrl + Left/Right`  | Liigu paanitud rühma sees akende vahel |
| `Super + Ctrl + Z` | Suumi ekraanil sisse (korda suurema suumi jaoks) |
| `Super + Ctrl + Alt + Z` | Suumi ekraanilt täielikult välja |
| `Super + /` | Liigu monitori skaleerimisvalikutes edasi |
| `Super + Alt + /` | Liigu monitori skaleerimisvalikutes tagasi |
| `Alt + Tab` | Sirvi edasi aktiivse tööruumi aknaid |
| `Alt + Shift + Tab` | Sirvi tagurpidi aktiivse tööruumi aknaid |
| `Ctrl + Alt + Tab`| Sirvi fookust edasi läbi monitoride |
| `Ctrl + Alt + Shift + Tab`| Sirvi fookust tagurpidi läbi monitoride |
| `Super + I` | Vaheta sisendkeelt (kui on rohkem kui üks paigutus või sisendmeetod) |
| `Super + Shift + I` | Vaheta sisendkeel tagasi |

Puuteplaadil lülitavad kolme ja nelja sõrme pühked tööruume, nihutavad aknaid ning avavad menüü ja Quake'i konsooli; žeste vaata jaotisest [klaviatuur, hiir ja puuteplaat](34-keyboard-mouse-trackpad.md).

Suuruse muutmine kasutab kahte klahvi, mis on 0-st paremal, ükskõik mida sinu klaviatuur neile trükib: `-` ja `=` USA klaviatuuridel, `+` ja `´` Taani ja Rootsi omadel, `+` ja `\` Norra omal, `ß` ja `´` Saksa omal, `'` ja `¡` Hispaania omal ning `-` ja `^` Jaapani (JIS) omal. `Super + K` loetleb need nii, nagu sinu klaviatuur neid trükib. JIS-il on `Super + ^` sama mis `Super + Equal`, samas kui `Super + Shift + -` (mis trükib `=`) on `Super + Shift + Minus`. Monitori skaleerimine ja paroolihaldur kasutavad `/`; paigutustel, mis trükivad `/` ainult koos Shiftiga, nagu enamik Euroopa omadest, kasutavad need hoopis paremast Shiftist vasakul olevat klahvi (`-` Taani ja Saksa puhul).

## Süsteemi juhtelemendid

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Helipaneel    |
| `Super + Ctrl + B`           | Bluetoothi paneel    |
| `Super + Ctrl + N`           | Wi-Fi/võrgupaneel    |
| `Super + Ctrl + D`           | Kuvapaneel    |
| `Super + Ctrl + P`           | Toitepaneel    |
| `Super + Ctrl + X`           | Agentide paneel    |
| `Super + Ctrl + Alt + D`           | Kalendripaneel    |
| `Super + Ctrl + Alt + E`           | Maailmakella paneel    |
| `Super + Ctrl + 1-9`           | Lülita ribapaneeli asendi järgi    |
| `Super + Ctrl + S` | Jagamismenüü (LocalSendi kaudu) |
| `Super + Ctrl + C` | Jäädvustuse juhtelemendid (ekraanitõmmis/-salvestus/valija) |
| `Super + Ctrl + O` | Lülita menüüd |
| `Super + Ctrl + H` | Riistvaramenüü |
| `Super + Ctrl + E` | Emoji valija |
| `Super + Ctrl + .` | Transkoodi meediat |
| `Super + Shift + Ctrl + A` | Käivita oma vaikeagent |
| `Power` key | Süsteemimenüü |
| `Super + Shift + Copilot` key | Omarchy menüü |

## Kohandused

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Ekraani maksimaalne heledus |
| `Shift + Brightness Down` | Ekraani minimaalne heledus |
| `Alt + Brightness Up/Down` | Täpsed 1% heleduse muudatused |
| `Alt + Volume Up/Down` | Täpsed 1% helitugevuse muudatused |
| `Keyboard Brightness Up/Down` | Klaviatuuri taustvalgus heledamaks/tumedamaks |
| `Keyboard Backlight` | Sirvi klaviatuuri taustvalguse tasemeid |
| `Ctrl + Brightness Up/Down` | Klaviatuuri taustvalgus heledamaks/tumedamaks klaviatuuridel, millel pole oma klahve |
| `Mic Mute` | Vaigista mikrofon |
| `Shift + Mute` | Vaheta heliväljundit |
| `Touchpad Toggle` | Lülita puuteplaat sisse või välja |
| `Display` key | Sirvi tööruumi paigutust |
| `Alt + Play` | Järgmine lugu |
| `Alt + Shift + Play` | Eelmine lugu |

## Rakenduste käivitamine

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Tmuxi terminal |
| `Super + Ctrl + Return` | Herdr (agentide haldur) |
| `Super + Shift + Return` or `Super + Shift + B`  | Brauser    |
| `Super + Shift + Alt + B`           | Brauser (privaatne/inkognito)    |
| `Super + Shift + F`           | Failihaldur    |
| `Super + Shift + Alt + F`           | Failihaldur terminali cwd-s    |
| `Super + Shift + M`           | Muusika (Spotify)    |
| `Super + Shift + Alt + M`           | Muusika (cliamp)    |
| `Super + Shift + /`           | Paroolihaldur (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Kalkulaator (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, kui see on installitud)    |
| `Super + Shift + T`           | Tegevus (btop)    |
| `Super + Shift + N`           | Redaktor (Plain või sinu valitud vaikevalik)  |
| `Super + Shift + C`           | Kalender ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-post ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Uus e-kiri ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Sõnumirakendus (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Sõnumirakendus (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Sõnumirakendus (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Kirjutamine (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (uus postitus) |
| `Super + Shift + Y`           | YouTube |

Muuda/lisa seoseid failis `~/.config/hypr/bindings.lua`.

## Universaalne lõikelaud

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Super + A`           | Vali kõik rakendustes, mis toetavad `Ctrl + A`    |
| `Super + C`           | Kopeeri    |
| `Super + X`           | Lõika (mitte terminalis)    |
| `Super + V`           | Kleebi    |
| `Super + Ctrl + V`           | Lõikelaua haldur    |

Tavaliselt on Linuxis terminalis kopeerimiseks ja kleepimiseks vaja `Ctrl + Shift + C/V` ja kõikjal mujal `Ctrl + C/V`. Need Omarchy ühtsed lõikelaua kiirklahvid töötavad kõikjal.

## Jäädvustamine

| Kiirklahv              | Funktsioon                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Ekraanitõmmis                      |
| `Super + Ctrl + Alt + C`            | Ekraanitõmmis (sama võte klaviatuuridele, millel pole Print Screeni klahvi) |
| `Super + Ctrl + C` | Jäädvustusmenüü |
| `Alt + Print Screen`            | Ekraanisalvestus                     |
| `Super + Shift + Ctrl + Alt + C` | Ekraanisalvestus ilma helita, menüü vahele jättes (peata uuesti vajutades) |
| `Super + Print Screen` | Värvivalija |
| `Super + Ctrl + Print Screen` | Teksti eraldamine lõikelauale |
| `Super + Alt + [` | Tee veebikaamera ülekatet salvestamise ajal väiksemaks |
| `Super + Alt + ]` | Tee veebikaamera ülekatet salvestamise ajal suuremaks |
| `Alt + Shift + L` | Kopeeri praegune URL veebirakendusest või brauserist |
| `Alt + Shift + D` | Laadi praegusel lehel olev video alla kausta `~/Videos` |
| `Alt + Space` | Alusta/peata dikteerimine (nõuab _Setup > Defaults > Dictation_) |
| `Right Alt` | Hoia dikteerimiseks all (nõuab _Setup > Defaults > Dictation_) |

Ekraanisalvestuste puhul küsib kiirklahv kõigepealt, millist heli soovid, seejärel alustab salvestamist. Peatamiseks vajuta seda uuesti. Üksikasju vaata jaotisest [ekraanitõmmised ja salvestamine](12-screenshots-recording.md).

Kõik jäädvustusvalikud on kättesaadavad ka Omarchy menüü (`Super + Space`) jaotise _Trigger > Capture_ alt.

## Teavitused

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Super + ,` | Toimi viimase teavitusega: ava see või vajuta selle ainsat nuppu, vali selle valikute hulgast või eemalda see, kui sellel valikuid pole  |
| `Super + Shift + ,` | Eemalda kõik teavitused |
| `Super + Ctrl + ,` | Juhi teavitusi klaviatuuriga  |
| `Super + Alt + ,` | Eemalda viimane teavitus  |
| `Super + Shift + Alt + ,` | Ava teavituste ajalugu  |
| `Super + Ctrl + Alt + ,` | Lülita teavituste vaigistamist  |

## Stiil

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Vali uus teema (ka `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Vali teema taust (ka `Super + Ctrl + Space`) |
| `Super + Backspace` | Lülita akna läbipaistvust |
| `Super + Ctrl + Backspace` | Lülita üksiku akna ruudukujulist kuvasuhet |

Täiendavad taustapildid asuvad kaustas `~/.config/omarchy/backgrounds/<theme name>`. Saadaval ka Omarchy menüü jaotise _Install > Style > Background_ kaudu.

Kõik stiilivalikud on kättesaadavad ka Omarchy menüü (`Super + Space`) jaotise _Appearance_ alt.

## Lülitid

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Lülita jõudeolekul lukustamist |
| `Super + Ctrl + Delete` | Lülita sülearvuti ekraan sisse/välja |
| `Super + Ctrl + Alt + Delete` | Lülita sülearvuti ekraani peegeldamist |
| `Super + Shift + Space` | Lülita ülemist riba  |
| `Shift + Mute` | Vaheta järgmisele heliväljundile |
| `Shift + Play` | Vaheta järgmisele meediaallikale |
| `Super + Shift + Backspace` | Lülita aknavahesid |
| `Super + Ctrl + Alt + F` | Lülita täisekraani töölauda (ülemine riba + aknavahed) |

## Meeldetuletused

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Määra meeldetuletus  |
| `Super + Ctrl + Alt + R` | Vaata kõiki meeldetuletusi  |
| `Super + Ctrl + Shift + R` | Tühjenda kõik meeldetuletused  |

## Teadaanded

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Näita aega teavitusena  |
| `Super + Ctrl + Alt + B` | Näita akut teavitusena  |
| `Super + Ctrl + Alt + W` | Lülita ilma teavitusena näitamist  |

## Tmux

Prefiksiklahv on `Ctrl + Space` (`Ctrl + B` töötab samuti). Neid seoseid saad muuta failis `~/.config/tmux/tmux.conf`.

### Paanid

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Prefix + v` | Jaga paan kõrvuti (vertikaalselt) |
| `Prefix + h` | Jaga paan alla (horisontaalselt) |
| `Prefix + x` | Sulge paan |
| `Prefix + z` | Lülita paani suumi (täisekraan) |
| `Alt + Enter` | Jaga paan alla (ilma prefiksita) |
| `Alt + Shift + Enter` | Jaga paan kõrvuti (ilma prefiksita) |
| `Alt + Escape` | Sulge paan (ilma prefiksita) |
| `Ctrl + Alt + Arrows` | Liigu paanide vahel |
| `Ctrl + Alt + Shift + Arrows` | Muuda paanide suurust |

### Aknad

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Prefix + c` | Uus aken |
| `Prefix + k` | Sulge aken |
| `Prefix + r` | Nimeta aken ümber |
| `Alt + 1-9` | Mine konkreetsele aknale |
| `Alt + Arrow Left/Right` | Liigu akende vahel |
| `Alt + Shift + Arrow Left/Right` | Nihuta akent vasakule/paremale |

### Seansid

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Prefix + C` | Uus seanss |
| `Prefix + K` | Sulge seanss |
| `Prefix + R` | Nimeta seanss ümber |
| `Prefix + N` | Järgmine seanss |
| `Prefix + P` | Eelmine seanss |
| `Alt + Arrow Up/Down` | Liigu seansside vahel |
| `Prefix + s` | Loetle seansid |
| `Prefix + d` | Eemaldu seansist |

### Kopeerimisrežiim (vi-stiilis)

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Prefix + [` | Sisene kopeerimisrežiimi |
| `v` | Alusta valikut (kopeerimisrežiimis) |
| `y` | Kopeeri valik (kopeerimisrežiimis) |

### Üldine

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Prefix + q` | Laadi konfiguratsioon uuesti |
| `Prefix + ?` | Näita Tmuxi klahviseoseid |
| `Prefix + :` | Käsuviip |

### Tmuxi paigutusfunktsioonid

Neid funktsioone tuleb käitada Tmuxi seansi sees.

| Käsk | Funktsioon |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Loo arenduspaigutus redaktori, AI ja terminaliga |
| `tdlm <ai> [<second_ai>]` | Loo arenduspaigutus iga alamkataloogi kohta |
| `tsl <count> <command>` | Loo mitme paaniga sülemi paigutus |

## Ghostty terminal

Ghostty terminal installitakse Omarchy menüü kaudu jaotises _Install > Terminal_.

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Uus jaotus all |
| `Ctrl + Shift + O` | Uus jaotus kõrval |
| `Ctrl + Alt + Arrows` | Liigu jaotuste vahel |
| `Super + Ctrl + Shift + Arrows` | Muuda jaotuse suurust 10 rea võrra |
| `Super + Ctrl + Shift + Alt + Arrows` | Muuda jaotuse suurust 100 rea võrra |
| `Ctrl + Shift + T` | Uus vahekaart  |
| `Ctrl + Shift + Arrows` | Liigu vahekaartide vahel |
| `Alt + Numbers` | Mine konkreetsele vahekaardile |
| `Shift + Pg Up/Down` | Keri ajalugu |
| `Ctrl + Left mouse` | Ava link brauseris |

## Failihaldur

| Kiirklahv              | Funktsioon                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Mine asukohta                     |
| `Space`               | Eelvaata faili (nooled navigeerivad) |
| `Alt + Up`       | Mine üles ülemkausta        |

## Neovim (koos lazyvimiga)

### Navigeerimine

| Kiirklahv                   | Funktsioon                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Näita käsuvalikuid            |
| `Space Space`              | Ava fail hägusa otsinguga      |
| `Space E`                  | Lülita külgriba                  |
| `Space G G`                | Näita giti juhtelemente               |
| `Space S G`                | Otsi faili sisust             |
| `Ctrl + W W`               | Hüppa külgriba ja redaktori vahel |
| `Ctrl + Left/right arrow`  | Muuda külgriba suurust          |
| `Shift + H`                      | Mine vasakpoolsele failivahekaardile             |
| `Shift + L`                      | Mine parempoolsele failivahekaardile            |
| `Space B D`                | Sulge failivahekaart                  |

### Külgribal olles

| Kiirklahv                   | Funktsioon                        |
| ------------------------ | ------------------------------- |
| `A`                        | Lisa uus fail ülemkataloogi      |
| `Shift + A`                | Lisa uus alamkataloog ülemkataloogi    |
| `D`                        | Kustuta esiletõstetud fail/kataloog     |
| `M`                        | Nihuta esiletõstetud faili/kataloogi       |
| `R`                        | Nimeta esiletõstetud fail/kataloog ümber     |
| `?`                        | Näita kõigi käskude abi      |

[Vaata kõiki LazyVimi konfigureeritud Neovimi kiirklahve](https://www.lazyvim.org/keymaps).

## Kiired emojid

Võid kasutada klahvikombinatsiooni `Super + Ctrl + E`, et näidata täielikku emoji valijat, mis paneb valiku lõikelauale, või võid kasutada neid kiirpääsuvalikuid.

| Kiirklahv       | EM | Vihje       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | smile      |
| `Shift + CapsLock M C` | 😂 | cry        |
| `Shift + CapsLock M L` | 😍 | love       |
| `Shift + CapsLock M V` | ✌️ | victory    |
| `Shift + CapsLock M H` | ❤️ | heart      |
| `Shift + CapsLock M Y` | 👍 | yes        |
| `Shift + CapsLock M N` | 👎 | no         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | wish       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | kiss       |
| `Shift + CapsLock M E` | 🙄 | eyeroll    |
| `Shift + CapsLock M I` | 😉 | wink       |
| `Shift + CapsLock M P` | 🙏 | pray |
| `Shift + CapsLock M D` | 🤤 | drool      |
| `Shift + CapsLock M M` | 💰 | money      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | toast      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | greeting |
| `Shift + CapsLock M A` |💪 | arm |
| `Shift + CapsLock M B` |🤯 | blowing |

## Kiired täiendused

| Kiirklahv       | Täiendus       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mõttekriips)   |
| `Shift + CapsLock Space N` | Sinu nimi (nagu seadistamisel sisestatud)  |
| `Shift + CapsLock Space E` | Sinu e-posti aadress (nagu seadistamisel sisestatud)  |

Saad ise juurde lisada, muutes faili `~/.XCompose` ja käivitades seejärel terminalis käsu `omarchy restart xcompose`, et muudatused rakenduksid.
