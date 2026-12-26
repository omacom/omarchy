# Kiirklahvid

See on viide kõigile kiirklahvidele, mille Omarchy seadistab. Sa ei pea seda pähe õppima: `Super + K` näitab kõiki peamisi kiirklahve ekraanil (`Super + Alt + K` Tmux omi ja `Super + Ctrl + K` Herdr omi). Kui sa alles alustad, loe esmalt [aknad ja tööruumid](08-navigation.md).

Super on PC klaviatuuril Windowsi klahv ja Maci klaviatuuril Command.

## Kuidas kiirklahvid on paigutatud

Iga kiirklahv asub tasandil, mille määravad selle modifikaatorid, ja igal tasandil on üks ülesanne. Just see hoiab kiirklahve omavahel segamini minemast ja see tähendab, et tavaliselt oskad arvata, kus miski asub.

| Tasand | Mis sinna kuulub | Näited |
| --- | --- | --- |
| `Super + key` | Süsteem: aknad, tööruumid, paigutused ja põhimenüüd | `Super + Space` Omarchy menüü, `Super + W` akna sulgemine, `Super + F` täisekraan |
| `Super + Shift + key` | Rakendused | `Super + Shift + B` brauser, `Super + Shift + E` e-post, `Super + Shift + N` redaktor |
| `Super + Ctrl + key` | Paneelid ja süsteemimenüüd | `Super + Ctrl + A` heli, `Super + Ctrl + N` võrk, `Super + Ctrl + C` hõivemenüü |
| `Super + Ctrl + Alt + key` | Kiirtoimingud ja teadaanded | `Super + Ctrl + Alt + T` aja näitamine, `Super + Ctrl + Alt + B` aku, `Super + Ctrl + Alt + C` ekraanipilt |

`Alt` lisamine kiirklahvile annab sulle sama asja variandi, mitte kunagi midagi seosetut:

- `Super + Shift + B` avab brauseri; `Super + Shift + Alt + B` avab privaatse akna
- `Super + Shift + E` avab e-posti; `Super + Shift + Alt + E` alustab uut e-kirja
- `Super + F` läheb täisekraanile; `Super + Alt + F` läheb täislaiusesse
- `Super + Ctrl + C` avab hõivemenüü; `Super + Ctrl + Alt + C` jätab menüü vahele ja teeb ekraanipildi

Kiirklahvi lisamisel:

1. Vali tasand selle järgi, mida see teeb, seejärel vali klahv.
2. Ära liiguta olemasolevat kiirklahvi, et ruumi teha. Leia õigel tasandil vaba klahv.
3. Kasuta `Alt` ainult selle kiirklahvi variandi jaoks, millel seda pole.

Mõned kiirklahvid rikuvad neid reegleid, sest need on mugavad. `Shift` koos noole või `Tab`-iga liigutab või pöörab ümber, selle asemel et rakendust avada, ning `Print`, meediaklahvid, `Alt + Tab` ja `Ctrl + Alt + Del` töötavad nii, nagu nad töötavad kõikjal mujal. Need on erandid, mitte mustrid, mida kopeerida.

Kui vaikeseade sulle ei sobi (näiteks soovid ekraanipiltide jaoks `Super + Shift + S`, nagu Windowsis), määra see ümber Omarchy menüüs jaotises _Seadistus > Klaviatuur > Klahvisidemed_.

## Navigeerimine

Nende läbikäigu kohta vaata [aknad ja tööruumid](08-navigation.md).

### Menüüd ja abi

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + Space` | Omarchy menüü (rakendused ja kõik muu) |
| `Super + Alt + Space` | Rakenduste ruudustik |
| `Super + D` | Alusta või lõpeta Omavoice'iga rääkimine (lõpetamiseks ütle "stop") |
| `Super + Escape` | Süsteemimenüü (peatamine, taaskäivitamine jne) |
| `Super + Ctrl + L` | Lukusta arvuti |
| `Super + K` | Näita kõiki kiirklahve |
| `Super + Alt + K` | Näita tmux kiirklahve |
| `Super + Ctrl + K` | Näita herdr kiirklahve |
| `Super + I` | Vaheta sisendkeelt (kui on rohkem kui üks paigutus või sisendmeetod) |
| `Super + Shift + I` | Vaheta sisendkeel tagasi |

### Aknad ja fookus

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + W` or `Super + Q` | Sulge aken |
| `Ctrl + Alt + Del` | Sulge kõik aknad |
| `Super + M` | Minimeeri aken dokki |
| `Super + T` | Lülita aken paanitud/ujuva režiimi vahel |
| `Super + J` | Lülita akna asendit (horisontaalne/vertikaalne) |
| `Super + O` | Lülita akna esilekerkimine kleepuvasse ja ujuvasse režiimi |
| `Super + F` | Mine täisekraanile |
| `Super + Alt + F` | Mine täislaiusesse |
| `Super + Ctrl + F` | Mine akna sees täisekraanile |
| `Super + Arrow` | Liiguta fookus noole suunas olevale aknale, liikudes ekraani serval sellel küljel olevale monitorile |
| `Super + Shift + Arrow` | Vaheta aken noole suunas oleva teise aknaga, kaasa arvatud sellel küljel oleval monitoril olevaga |
| `Super + Left Mouse` | Lohista akent ringi |
| `Super + Right Mouse` | Muuda akna suurust |
| `Alt + Tab` | Liigu aktiivsel tööruumil akende vahel edasi |
| `Alt + Shift + Tab` | Liigu aktiivsel tööruumil akende vahel tagasi |

### Paigutused

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + L` | Liigu järjest läbi dwindle-, ujuva ja keriva paigutuse |
| `Super + Alt + L` | Liigu paigutuste vahel vastupidises järjekorras |

### Tööruumid

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + 1…9/0` | Hüppa fookuses oleval monitoril kindlale tööruumile (0 on 10) |
| `Super + Tab` | Hüppa fookuses oleval monitoril järgmisele tööruumile |
| `Super + Shift + Tab` | Hüppa fookuses oleval monitoril eelmisele tööruumile |
| `Super + Ctrl + Tab` | Hüppa fookuses oleval monitoril varasemale tööruumile |
| `Super + Shift + 1…9/0` | Liiguta aken fookuses oleva monitori tööruumile |
| `Super + Shift + Alt + 1…9/0` | Liiguta aken fookuses oleva monitori tööruumile ilma kaasa minemata |
| `Super + Scroll Wheel` | Keri fookuses oleval monitoril läbi tööruumide |
| `Super + S` | Lülita täielik scratchpad sisse/välja |
| `Super + Alt + S` | Liiguta aken täielikku scratchpad'i |
| `Super + U` | Näita või peida agentide tööruumi, kus agendid töötavad sinu teelt eemal |
| `Super + the key above Tab` (grave on US layouts) | Lülita Quake konsool sisse/välja |
| `Super + Shift + the key above Tab` (grave on US layouts) | Liiguta aken Quake konsooli |

Puuteplaadil vahetavad kolme ja nelja sõrmega pühked tööruume, liigutavad aknaid ning avavad menüü ja Quake konsooli; žestide kohta vaata [klaviatuur, hiir ja puuteplaat](35-keyboard-mouse-trackpad.md).

### Monitorid ja suum

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Liiguta aken selles suunas olevale monitorile |
| `Super + Shift + Alt + Arrows` | Liiguta tööruum selles suunas olevale monitorile |
| `Ctrl + Alt + Tab`| Liigu monitoride fookuse vahel edasi |
| `Ctrl + Alt + Shift + Tab`| Liigu monitoride fookuse vahel tagasi |
| `Super + /` | Liigu monitori skaleerimisvalikute vahel edasi |
| `Super + Alt + /` | Liigu monitori skaleerimisvalikute vahel tagasi |
| `Super + Ctrl + Z` | Suumi ekraanil sisse (suurema suumi jaoks korda) |
| `Super + Ctrl + Alt + Z` | Suumi ekraanilt täielikult välja |

### Akende suuruse muutmine

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + Minus` | Laienda akent vasakule |
| `Super + Equal` | Kahanda akent vasakule |
| `Super + Shift + Minus` | Kahanda akent üles |
| `Super + Shift + Equal` | Laienda akent alla |
| `Super + Alt + Minus/Equal` | Sama suuruse muutmine väiksemate sammudega |
| `Super + Ctrl + Minus/Equal` | Sama suuruse muutmine suuremate sammudega |
| `Super + Alt + Home` | Salvesta akna laius |
| `Super + Home` | Taasta salvestatud akna laius |

Suuruse muutmine kasutab kahte klahvi 0-st paremal, ükskõik mida sinu klaviatuur neile trükib: `-` ja `=` USA klaviatuuridel, `+` ja `´` taani ja rootsi keeles, `+` ja `\` norra keeles, `ß` ja `´` saksa keeles, `'` ja `¡` hispaania keeles ning `-` ja `^` jaapani keeles (JIS). `Super + K` loetleb need nii, nagu sinu klaviatuur need trükib. JIS-il on `Super + ^` sama mis `Super + Equal`, samas kui `Super + Shift + -` (mis trükib `=`) on `Super + Shift + Minus`. Monitori skaleerimine ja paroolihaldur kasutavad `/`; paigutustel, mis trükivad `/` ainult koos Shiftiga, nagu enamik Euroopa omi teeb, kasutavad nad selle asemel paremast Shiftist vasakul olevat klahvi (`-` taani ja saksa keeles).

### Aknarühmad

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + G` | Lülita akende rühmitamine sisse/välja |
| `Super + Alt + G` | Liiguta aken rühmitamisest välja |
| `Super + Alt + Tab` | Liigu rühmitatud akende vahel |
| `Super + Alt + Shift + Tab` | Liigu rühmitatud akende vahel tagasi |
| `Super + Alt + Scroll Wheel` | Liigu rühmitatud akende vahel |
| `Super + Alt + 1/2/3/4/5` | Hüppa rühmas kindlale aknale |
| `Super + Alt + Arrow` | Liiguta aken noole suunas rühma, kaasa arvatud sellel küljel oleval monitoril olevaga |
| `Super + Ctrl + Left/Right` | Liigu paanirühma sees akende vahel |

## Süsteemi juhtelemendid

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Helipaneel    |
| `Super + Ctrl + B`           | Bluetoothi paneel    |
| `Super + Ctrl + N`           | Wi-Fi/võrgu paneel    |
| `Super + Ctrl + D`           | Ekraanipaneel    |
| `Super + Ctrl + P`           | Toitepaneel    |
| `Super + Ctrl + X`           | Agentide paneel    |
| `Super + Ctrl + Alt + D`           | Kalendripaneel    |
| `Super + Ctrl + Alt + E`           | Maailmakella paneel    |
| `Super + Ctrl + 1-9`           | Lülita ribapaneeli asendi järgi sisse/välja    |
| `Super + Ctrl + S` | Jagamismenüü (LocalSendi kaudu) |
| `Super + Ctrl + C` | Hõivemenüü (ekraanipilt, salvestus, värvivalija) |
| `Super + Ctrl + O` | Lülitite menüü |
| `Super + Ctrl + H` | Riistvara menüü |
| `Super + Ctrl + E` | Emojivalija |
| `Super + Ctrl + .` | Transkoodi meediat |
| `Super + Shift + Ctrl + A` | Käivita oma vaikeagent |
| `Power` klahv | Süsteemimenüü |
| `Super + Shift + Copilot` klahv | Omarchy menüü |

## Kohandused

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Ekraani maksimaalne heledus |
| `Shift + Brightness Down` | Ekraani minimaalne heledus |
| `Alt + Brightness Up/Down` | Täpsed 1% heleduse muudatused |
| `Alt + Volume Up/Down` | Täpsed 1% helitugevuse muudatused |
| `Keyboard Brightness Up/Down` | Klaviatuuri taustvalgus heledamaks/tumedamaks |
| `Keyboard Backlight` | Liigu klaviatuuri taustvalguse tasemete vahel järjest |
| `Ctrl + Brightness Up/Down` | Klaviatuuri taustvalgus heledamaks/tumedamaks klaviatuuridel, millel pole oma klahve |
| `Mic Mute` | Vaigista mikrofon |
| `Shift + Mute` | Vaheta heliväljundit |
| `Touchpad Toggle` | Lülita puuteplaat sisse või välja |
| `Display` klahv | Liigu tööruumi paigutuste vahel järjest |
| `Alt + Play` | Järgmine lugu |
| `Alt + Shift + Play` | Eelmine lugu |

## Rakenduste käivitamine

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Tmux terminal |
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
| `Super + Shift + T`           | Aktiivsus (btop)    |
| `Super + Shift + N`           | Redaktor (Plain või sinu valitud vaikeseade)  |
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

Muuda või lisa kiirklahve jaotises _Seadistus > Klaviatuur > Klahvisidemed_.

Hiina väljaandes lähevad nende teenuste kiirklahvid, mis Mandri-Hiinas ei tööta, nende kohalikele asendajatele: `Super + Shift + A` avab DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap ja `Super + Shift + X` Weibo. Spotify, Signali, HEY, WhatsAppi, Google Messagesi ja Google Photosi kiirklahvid jäetakse seal sidumata.

## Universaalne lõikelaud

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Super + A`           | Vali kõik rakendustes, mis toetavad `Ctrl + A`    |
| `Super + C`           | Kopeeri    |
| `Super + X`           | Lõika (mitte terminalis)    |
| `Super + V`           | Kleebi    |
| `Super + Ctrl + V`           | Lõikelaua haldur    |

Need töötavad kõikjal, ka terminalis. Vaata [lõikelaud](11-unified-clipboard-history.md).

## Hõive

| Kiirklahv              | Funktsioon                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Ekraanipilt                      |
| `Super + Ctrl + Alt + C`            | Ekraanipilt (sama võte klaviatuuridele, millel pole Print Screen klahvi) |
| `Super + Ctrl + C` | Hõivemenüü |
| `Alt + Print Screen`            | Ekraanisalvestus                     |
| `Super + Shift + Ctrl + Alt + C` | Ekraanisalvestus ilma helita, menüü vahele jättes (peatamiseks vajuta uuesti) |
| `Super + Print Screen` | Värvivalija |
| `Super + Ctrl + Print Screen` | Teksti väljavõtmine lõikelauale |
| `Super + Alt + [` | Tee veebikaamera ülekate salvestamise ajal väiksemaks |
| `Super + Alt + ]` | Tee veebikaamera ülekate salvestamise ajal suuremaks |
| `Alt + Shift + L` | Kopeeri praegune URL veebirakendusest või brauserist |
| `Alt + Shift + D` | Laadi praegusel lehel olev video alla kausta `~/Videos` |
| `Alt + Space` | Alusta/peata dikteerimine (nõuab _Seadistus > Vaikesätted > Dikteerimine_) |
| `Right Alt` | Hoia dikteerimiseks all (nõuab _Seadistus > Vaikesätted > Dikteerimine_) |

Ekraanisalvestuste puhul küsib kiirklahv esmalt, millist heli sa soovid, ja alustab seejärel salvestamist. Peatamiseks vajuta seda uuesti. Üksikasju vaata jaotisest [ekraanipildid ja salvestamine](14-screenshots-recording.md).

Kõik hõivevalikud on juurdepääsetavad ka Omarchy menüü (`Super + Space`) jaotises _Käiviti > Hõive_.

## Teavitused

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Super + ,` | Toimi viimase teavitusega: ava see või vajuta selle ainsat nuppu, vali selle valikute hulgast või sulge see, kui sellel pole ühtegi  |
| `Super + Shift + ,` | Sulge kõik teavitused |
| `Super + Ctrl + ,` | Juhi teavitusi klaviatuuriga  |
| `Super + Alt + ,` | Sulge viimane teavitus  |
| `Super + Shift + Alt + ,` | Ava teavituste ajalugu  |
| `Super + Ctrl + Alt + ,` | Lülita teavituste vaigistamine sisse/välja  |

## Stiil

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Vali uus teema (ka `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Vali teema taust (ka `Super + Ctrl + Space`) |
| `Super + Backspace` | Lülita akna läbipaistvus sisse/välja |
| `Super + Ctrl + Backspace` | Lülita ühe akna ruudukujuline kuvasuhe sisse/välja |

Lisa oma taustpildid Omarchy menüü jaotises _Välimus > Taust > Installimine_.

Kõik stiilivalikud on juurdepääsetavad ka Omarchy menüü (`Super + Space`) jaotises _Välimus_.

## Lülitid

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Lülita jõudeolekul lukustamine sisse/välja |
| `Super + Ctrl + Delete` | Lülita sülearvuti ekraan sisse/välja |
| `Super + Ctrl + Alt + Delete` | Lülita sülearvuti ekraani peegeldamine sisse/välja |
| `Super + Shift + Space` | Lülita ülemine riba sisse/välja  |
| `Shift + Play` | Vaheta järgmisele meediaallikale |
| `Super + Shift + Backspace` | Lülita akna vahed sisse/välja |
| `Super + Ctrl + Alt + F` | Lülita täisekraani töölaud sisse/välja (ülemine riba + akna vahed) |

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
| `Super + Ctrl + Alt + W` | Lülita ilm teavitusena sisse/välja  |

## Tmux

Enamik Tmux kiirklahve algab prefiksiklahviga: vajuta seda, lase lahti ja vajuta seejärel järgmist klahvi. Prefiks on `Ctrl + Space` (`Ctrl + B` töötab ka). Sa saad neid kiirklahve muuta failis `~/.config/tmux/tmux.conf`. Mis Tmux on, vaata jaotisest [terminal](25-terminal.md#tmux).

### Paanid

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Prefix + v` | Jaga paan kõrvale (vertikaalselt) |
| `Prefix + h` | Jaga paan alla (horisontaalselt) |
| `Prefix + x` | Tapa paan |
| `Prefix + z` | Lülita paani suum sisse/välja (täisekraan) |
| `Alt + Return` | Jaga paan alla (ilma prefiksita) |
| `Alt + Shift + Return` | Jaga paan kõrvale (ilma prefiksita) |
| `Alt + Escape` | Tapa paan (ilma prefiksita) |
| `Ctrl + Alt + Arrows` | Liigu paanide vahel |
| `Ctrl + Alt + Shift + Arrows` | Muuda paanide suurust |

### Aknad

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Prefix + c` | Uus aken |
| `Prefix + k` | Tapa aken |
| `Prefix + r` | Nimeta aken ümber |
| `Alt + 1-9` | Mine kindlale aknale |
| `Alt + Arrow Left/Right` | Liigu akende vahel |
| `Alt + Shift + Arrow Left/Right` | Liiguta akent vasakule/paremale |

### Seansid

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Prefix + C` | Uus seanss |
| `Prefix + K` | Tapa seanss |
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
| `Prefix + ?` | Näita Tmux kiirklahve |
| `Prefix + :` | Käsuviip |

### Tmux paigutusfunktsioonid

Neid funktsioone tuleb käivitada Tmux seansi sees. Mida igaüks neist teeb, vaata jaotisest [Tmux paigutusfunktsioonid](25-terminal.md#tmux-layout-functions).

| Käsk | Funktsioon |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Loo arenduspaigutus redaktori, AI ja terminaliga |
| `tdlm <ai> [<second_ai>]` | Loo arenduspaigutus iga alamkataloogi jaoks |
| `tds` | Loo arendusruut redaktori, diff-jälgija, terminali ja opencode'iga |
| `tsl <count> <command>` | Loo mitme paaniga swarm-paigutus |

## Ghostty Terminal

Ghostty on üks [terminalidest](25-terminal.md), mille saad installida Omarchy menüü jaotises _Installimine > Terminal_.

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Uus jaotus all |
| `Ctrl + Shift + O` | Uus jaotus kõrval |
| `Ctrl + Alt + Arrows` | Liigu jaotuste vahel |
| `Super + Ctrl + Shift + Arrows` | Muuda jaotuse suurust 10 rea võrra |
| `Super + Ctrl + Shift + Alt + Arrows` | Muuda jaotuse suurust 100 rea võrra |
| `Ctrl + Shift + T` | Uus vahekaart  |
| `Ctrl + Shift + Arrows` | Liigu vahekaartide vahel |
| `Alt + Numbers` | Mine kindlale vahekaardile |
| `Shift + Pg Up/Down` | Keri ajalugu |
| `Ctrl + Left mouse` | Ava link brauseris |

## Failihaldur

| Kiirklahv              | Funktsioon                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Mine asukohale                     |
| `Space`               | Faili eelvaade (nooled navigeerivad) |
| `Alt + Up`       | Mine üles ülemkausta        |

## Neovim (w/ lazyvim)

### Navigeerimine

| Kiirklahv                   | Funktsioon                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Näita käsuvalikuid            |
| `Space Space`              | Ava fail häguotsinguga      |
| `Space E`                  | Lülita külgriba sisse/välja                  |
| `Space G G`                | Näita git juhtelemente               |
| `Space S G`                | Otsi faili sisust             |
| `Ctrl + W W`               | Hüppa külgriba ja redaktori vahel |
| `Ctrl + Left/right arrow`  | Muuda külgriba suurust          |
| `Shift + H`                      | Mine vasakule failivahekaardile             |
| `Shift + L`                      | Mine paremale failivahekaardile            |
| `Space B D`                | Sulge failivahekaart                  |

### Külgribas olles

| Kiirklahv                   | Funktsioon                        |
| ------------------------ | ------------------------------- |
| `A`                        | Lisa uus fail ülemkataloogi      |
| `Shift + A`                | Lisa uus alamkataloog ülemkataloogi    |
| `D`                        | Kustuta esiletõstetud fail/kataloog     |
| `M`                        | Liiguta esiletõstetud faili/kataloogi       |
| `R`                        | Nimeta esiletõstetud fail/kataloog ümber     |
| `?`                        | Näita kõigi käskude abi      |

[Vaata kõiki LazyVimi seadistatud Neovimi kiirklahve](https://www.lazyvim.org/keymaps).

## Kiiremojid

Sa saad kasutada `Super + Ctrl + E`, et näidata täielikku emojivalijat, mis trükib sinu valiku otse rakendusse, kus sa oled, või sa saad kasutada neid kiirpääsuvalikuid. Vajuta `Shift + CapsLock`, lase lahti ja trüki seejärel kaks järgnevat klahvi.

| Kiirklahv       | EM | Vihje       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | naeratus      |
| `Shift + CapsLock M C` | 😂 | nutt        |
| `Shift + CapsLock M L` | 😍 | armastus       |
| `Shift + CapsLock M V` | ✌️ | võit    |
| `Shift + CapsLock M H` | ❤️ | süda      |
| `Shift + CapsLock M Y` | 👍 | jah        |
| `Shift + CapsLock M N` | 👎 | ei         |
| `Shift + CapsLock M F` | 🖕 | perse       |
| `Shift + CapsLock M W` | 🤞 | soov       |
| `Shift + CapsLock M R` | 🤘 | rokk       |
| `Shift + CapsLock M K` | 😘 | suudlus       |
| `Shift + CapsLock M E` | 🙄 | silmade pööritamine    |
| `Shift + CapsLock M I` | 😉 | silmapilgutus       |
| `Shift + CapsLock M P` | 🙏 | palve |
| `Shift + CapsLock M D` | 🤤 | ilastamine      |
| `Shift + CapsLock M M` | 💰 | raha      |
| `Shift + CapsLock M X` | 🎉 | tähistamine |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | toost      |
| `Shift + CapsLock M O` |👌 | okei |
| `Shift + CapsLock M G` |👋 | tervitus |
| `Shift + CapsLock M A` |💪 | käsivars |
| `Shift + CapsLock M B` |🤯 | plahvatamas |

## Kiirtäiendused

| Kiirklahv       | Täiendus       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mõttekriips)   |
| `Shift + CapsLock Space N` | Sinu nimi (nii, nagu seadistamisel sisestati)  |
| `Shift + CapsLock Space E` | Sinu e-post (nii, nagu seadistamisel sisestati)  |

Sa saad lisada rohkem enda omi, redigeerides faili `~/.XCompose`, seejärel käivitades terminalis `omarchy restart xcompose`, et muudatused kasutusele võetaks.
