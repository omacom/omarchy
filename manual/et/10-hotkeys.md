# Kiirklahvid

See on ülevaade kõigist kiirklahvidest, mille Omarchy seadistab. Sul ei ole vaja neid pähe õppida: `Super + K` näitab kõiki peamisi kiirklahve ekraanil (`Super + Alt + K` Tmuxi omasid ja `Super + Ctrl + K` Herdr-i omasid). Kui alles alustad, loe esmalt [aknad ja tööruumid](08-navigation.md).

Super on PC-klaviatuuril Windowsi klahv ja Maci klaviatuuril Command.

## Kuidas kiirklahvid on paigutatud

Iga kiirklahv asub tasandil, mille määravad selle modifikaatorid, ja igal tasandil on üks ülesanne. Just see hoiab kiirklahvid omavahel segamini minemast ja tavaliselt saad seega arvata, kus miski asub.

| Tasand | Mis seal asub | Näited |
| --- | --- | --- |
| `Super + key` | Süsteem: aknad, tööruumid, paigutused ja põhimenuüd | `Super + Space` Omarchy menüü, `Super + W` sulge aken, `Super + F` täisekraan |
| `Super + Shift + key` | Rakendused | `Super + Shift + B` brauser, `Super + Shift + E` e-post, `Super + Shift + N` redaktor |
| `Super + Ctrl + key` | Paneelid ja süsteemimenüüd | `Super + Ctrl + A` heli, `Super + Ctrl + N` võrk, `Super + Ctrl + C` jäädvustusmenüü |
| `Super + Ctrl + Alt + key` | Kiirtoimingud ja teatised | `Super + Ctrl + Alt + T` näita kellaaega, `Super + Ctrl + Alt + B` aku, `Super + Ctrl + Alt + C` ekraanitõmmis |

`Alt` lisamine kiirklahvile annab sulle sama asja variandi, mitte kunagi midagi seosetut:

- `Super + Shift + B` avab brauseri; `Super + Shift + Alt + B` avab privaatse akna
- `Super + Shift + E` avab e-posti; `Super + Shift + Alt + E` alustab uut
- `Super + F` läheb täisekraanile; `Super + Alt + F` läheb täislaiusesse
- `Super + Ctrl + C` avab jäädvustusmenüü; `Super + Ctrl + Alt + C` jätab menüü vahele ja teeb ekraanitõmmise

Kiirklahvi lisamisel:

1. Vali tasand selle järgi, mida see teeb, seejärel vali klahv.
2. Ära nihuta olemasolevat kiirklahvi, et ruumi teha. Leia õigel tasandil vaba klahv.
3. Kasuta `Alt`-i ainult ilma selleta kiirklahvi variandi jaoks.

Mõned kiirklahvid rikuvad neid reegleid, sest nii on mugav. `Shift` koos noole või `Tab`-iga liigutab või pöörab suunda ümber, selle asemel et rakendust avada, ning `Print`, meediaklahvid, `Alt + Tab` ja `Ctrl + Alt + Del` töötavad samamoodi nagu igal pool mujal. Need on erandid, mitte mustrid, mida kopeerida.

Kui vaikevalik sulle ei sobi (näiteks soovid ekraanitõmmiste jaoks Windowsi kombel `Super + Shift + S`), määra see uuesti Omarchy menüüs jaotuses _Setup > Keyboard > Keybindings_.

## Navigeerimine

Nende läbikäimiseks vaata [aknad ja tööruumid](08-navigation.md).

### Menüüd ja abi

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + Space` | Omarchy menüü (rakendused ja kõik muu) |
| `Super + Alt + Space` | Rakenduste ruudustik |
| `Super + D` | Alusta või lõpeta Omiga rääkimine (lõpetamiseks ütle "stop") |
| `Super + Escape` | Süsteemimenüü (peatamine, taaskäivitamine jne) |
| `Super + Ctrl + L` | Lukusta arvuti |
| `Super + K` | Näita kõiki kiirklahve |
| `Super + Alt + K` | Näita tmux kiirklahve |
| `Super + Ctrl + K` | Näita herdr kiirklahve |
| `Super + I` | Vaheta sisestuskeelt (kui on rohkem kui üks paigutus või sisestusmeetod) |
| `Super + Shift + I` | Vaheta sisestuskeel tagasi |

### Aknad ja fookus

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + W` or `Super + Q` | Sulge aken |
| `Ctrl + Alt + Del` | Sulge kõik aknad |
| `Super + M` | Minimeeri aken dokki |
| `Super + T` | Lülita aken plaatimise/ujuva režiimi vahel |
| `Super + J` | Lülita akna asendit (horisontaalne/vertikaalne) |
| `Super + O` | Lülita akna esiletõstmine režiimi sticky'n'floating |
| `Super + F` | Mine täisekraanile |
| `Super + Alt + F` | Mine täislaiusesse |
| `Super + Ctrl + F` | Mine täisekraanile akna sees |
| `Super + Arrow` | Liiguta fookus noole suunas asuvale aknale, liikudes ekraani serval sellel küljel asuvale monitorile |
| `Super + Shift + Arrow` | Vaheta aken noole suunas asuva teise aknaga, sealhulgas sellel küljel asuval monitoril oleva aknaga |
| `Super + Left Mouse` | Lohista akent ringi |
| `Super + Right Mouse` | Muuda akna suurust |
| `Alt + Tab` | Liigu aktiivsel tööruumil akende vahel edasi ringis |
| `Alt + Shift + Tab` | Liigu aktiivsel tööruumil akende vahel tagasi ringis |

### Paigutused

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + L` | Liigu dwindle, floating ja scrolling paigutuste vahel ringis |
| `Super + Alt + L` | Liigu paigutuste vahel ringis vastassuunas |

### Tööruumid

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + 1…9/0` | Hüppa fookuses oleval monitoril kindlale tööruumile (0 on 10) |
| `Super + Tab` | Hüppa fookuses oleval monitoril järgmisele tööruumile |
| `Super + Shift + Tab` | Hüppa fookuses oleval monitoril eelmisele tööruumile |
| `Super + Ctrl + Tab` | Hüppa fookuses oleval monitoril varasemale tööruumile |
| `Super + Shift + 1…9/0` | Liiguta aken fookuses oleval monitoril asuvale tööruumile |
| `Super + Shift + Alt + 1…9/0` | Liiguta aken fookuses oleval monitoril asuvale tööruumile ilma kaasa minemata |
| `Super + Scroll Wheel` | Keri fookuses oleval monitoril tööruumide vahel |
| `Super + S` | Lülita täielikku scratchpad'i |
| `Super + Alt + S` | Liiguta aken täielikku scratchpad'i |
| `Super + U` | Näita või peida agentide tööruumi, kus agendid töötavad sinu teelt eemal |
| `Super + the key above Tab` (grave on US layouts) | Lülita Quake konsooli |
| `Super + Shift + the key above Tab` (grave on US layouts) | Liiguta aken Quake konsooli |

Puuteplaadil lülitavad kolme- ja neljasõrme pühked tööruume, liigutavad aknaid ning avavad menüü ja Quake konsooli; žeste vaata jaotisest [klaviatuur, hiir ja puuteplaat](35-keyboard-mouse-trackpad.md).

### Monitorid ja suum

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Liiguta aken selles suunas asuvale monitorile |
| `Super + Shift + Alt + Arrows` | Liiguta tööruum selles suunas asuvale monitorile |
| `Ctrl + Alt + Tab`| Liigu monitoride vahel fookusega edasi ringis |
| `Ctrl + Alt + Shift + Tab`| Liigu monitoride vahel fookusega tagasi ringis |
| `Super + /` | Liigu monitori skaleerimisvalikute vahel edasi |
| `Super + Alt + /` | Liigu monitori skaleerimisvalikute vahel tagasi |
| `Super + Ctrl + Z` | Suumi ekraanil sisse (rohkemaks suumiks korda) |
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

Suuruse muutmine kasutab kahte 0-st paremal asuvat klahvi, ükskõik mida sinu klaviatuur neile trükib: USA klaviatuuridel `-` ja `=`, Taani ja Rootsi klaviatuuridel `+` ja `´`, Norra klaviatuuridel `+` ja `\`, Saksa klaviatuuridel `ß` ja `´`, Hispaania klaviatuuridel `'` ja `¡` ning Jaapani (JIS) klaviatuuridel `-` ja `^`. `Super + K` loetleb need sellisena, nagu sinu klaviatuur neid trükib. JIS-i puhul on `Super + ^` sama mis `Super + Equal`, samas kui `Super + Shift + -` (mis trükib `=`) on `Super + Shift + Minus`. Monitori skaleerimine ja paroolihaldur kasutavad `/`; paigutustel, mis trükivad `/` ainult koos Shiftiga, nagu enamik Euroopa omadest, kasutavad need hoopis paremast Shiftist vasakul asuvat klahvi (`-` Taani ja Saksa puhul).

### Aknarühmad

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + G` | Lülita akende rühmitamist |
| `Super + Alt + G` | Liiguta aken rühmitusest välja |
| `Super + Alt + Tab` | Liigu rühmituses akende vahel ringis |
| `Super + Alt + Shift + Tab` | Liigu rühmituses akende vahel tagasi ringis |
| `Super + Alt + Scroll Wheel` | Liigu rühmituses akende vahel ringis |
| `Super + Alt + 1/2/3/4/5` | Hüppa rühmituses kindlale aknale |
| `Super + Alt + Arrow` | Liiguta aken noole suunas rühmitusse, sealhulgas sellel küljel asuval monitoril oleva aknaga |
| `Super + Ctrl + Left/Right` | Liigu plaaditud rühma sees akende vahel |

## Süsteemijuhtimine

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Helipaneel    |
| `Super + Ctrl + B`           | Bluetooth paneel    |
| `Super + Ctrl + N`           | Wifi/võrgupaneel    |
| `Super + Ctrl + D`           | Ekraanipaneel    |
| `Super + Ctrl + P`           | Toitepaneel    |
| `Super + Ctrl + X`           | Agentide paneel    |
| `Super + Ctrl + Alt + D`           | Kalendripaneel    |
| `Super + Ctrl + Alt + E`           | Maailmakella paneel    |
| `Super + Ctrl + 1-9`           | Lülita ribapaneeli asendi järgi    |
| `Super + Ctrl + S` | Jagamismenüü (LocalSend kaudu) |
| `Super + Ctrl + C` | Jäädvustusmenüü (ekraanitõmmis, salvestus, värvivalija) |
| `Super + Ctrl + O` | Lülitusmenüü |
| `Super + Ctrl + H` | Riistvaramenüü |
| `Super + Ctrl + E` | Emojivalija |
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
| `Keyboard Brightness Up/Down` | Klaviatuuri taustvalgustus heledamaks/tumedamaks |
| `Keyboard Backlight` | Liigu klaviatuuri taustvalgustuse tasemete vahel ringis |
| `Ctrl + Brightness Up/Down` | Klaviatuuri taustvalgustus heledamaks/tumedamaks klaviatuuridel, millel oma klahvid puuduvad |
| `Mic Mute` | Vaigista mikrofon |
| `Shift + Mute` | Vaheta heliväljundit |
| `Touchpad Toggle` | Lülita puuteplaat sisse või välja |
| `Display` key | Liigu tööruumi paigutuste vahel ringis |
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
| `Super + Shift + D`           | Docker (lazydocker, kui on installitud)    |
| `Super + Shift + T`           | Aktiivsus (btop)    |
| `Super + Shift + N`           | Redaktor (Plain või sinu valitud vaikevalik)  |
| `Super + Shift + C`           | Kalender ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-post ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Uus e-post ([HEY](https://hey.com/))  |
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

Muuda või lisa kiirklahve jaotuses _Setup > Keyboard > Keybindings_.

Hiina väljaandes lähevad teenuste kiirklahvid, mis Mandri-Hiinas ei tööta, nende kohalikele vastele: `Super + Shift + A` avab DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap ja `Super + Shift + X` Weibo. Spotify, Signal, HEY, WhatsApp, Google Messages ja Google Photos kiirklahvid on seal sidumata jäetud.

## Universaalne lõikelaud

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Super + A`           | Vali kõik rakendustes, mis toetavad `Ctrl + A`    |
| `Super + C`           | Kopeeri    |
| `Super + X`           | Lõika (mitte terminalis)    |
| `Super + V`           | Kleebi    |
| `Super + Ctrl + V`           | Lõikelaua haldur    |

Need töötavad kõikjal, sealhulgas terminalis. Vaata [lõikelaud](11-unified-clipboard-history.md).

## Jäädvustamine

| Kiirklahv              | Funktsioon                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Ekraanitõmmis                      |
| `Super + Ctrl + Alt + C`            | Ekraanitõmmis (sama võte klaviatuuridele, millel Print Screen klahv puudub) |
| `Super + Ctrl + C` | Jäädvustusmenüü |
| `Alt + Print Screen`            | Ekraanisalvestus                     |
| `Super + Shift + Ctrl + Alt + C` | Ekraanisalvestus ilma helita, menüü vahele jättes (peatamiseks vajuta uuesti) |
| `Super + Print Screen` | Värvivalija |
| `Super + Ctrl + Print Screen` | Teksti eraldamine lõikelauale |
| `Super + Alt + [` | Tee veebikaamera ülekate salvestamise ajal väiksemaks |
| `Super + Alt + ]` | Tee veebikaamera ülekate salvestamise ajal suuremaks |
| `Alt + Shift + L` | Kopeeri praegune URL veebirakendusest või brauserist |
| `Alt + Shift + D` | Laadi praeguse lehe video alla kausta `~/Videos` |
| `Alt + Space` | Käivita/peata dikteerimine (nõuab _Setup > Defaults > Dictation_) |
| `Right Alt` | Hoia dikteerimiseks all (nõuab _Setup > Defaults > Dictation_) |

Ekraanisalvestuste puhul küsib kiirklahv esmalt, millist heli soovid, ja alustab seejärel salvestamist. Peatamiseks vajuta seda uuesti. Üksikasju vaata jaotisest [ekraanitõmmised ja salvestamine](14-screenshots-recording.md).

Kõik jäädvustusvalikud on kättesaadavad ka Omarchy menüü (`Super + Space`) jaotuses _Trigger > Capture_.

## Teavitused

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Super + ,` | Toimi viimase teavitusega: ava see või vajuta selle ainsat nuppu, vali selle valikute hulgast või sulge see, kui sellel valikuid ei ole  |
| `Super + Shift + ,` | Sulge kõik teavitused |
| `Super + Ctrl + ,` | Juhti teavitusi klaviatuuriga  |
| `Super + Alt + ,` | Sulge viimane teavitus  |
| `Super + Shift + Alt + ,` | Ava teavituste ajalugu  |
| `Super + Ctrl + Alt + ,` | Lülita teavituste vaigistamist  |

## Stiil

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Vali uus teema (ka `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Vali teema taust (ka `Super + Ctrl + Space`) |
| `Super + Backspace` | Lülita akna läbipaistvust |
| `Super + Ctrl + Backspace` | Lülita ühe akna ruudukujulist kuvasuhet |

Lisa oma taustapildid Omarchy menüü jaotuse _Appearance > Background > Install_ kaudu.

Kõik stiilivalikud on kättesaadavad ka Omarchy menüü (`Super + Space`) jaotuses _Appearance_.

## Lülitid

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Lülita jõudeolekul lukustamist |
| `Super + Ctrl + Delete` | Lülita sülearvuti ekraan sisse/välja |
| `Super + Ctrl + Alt + Delete` | Lülita sülearvuti ekraani peegeldamist |
| `Super + Shift + Space` | Lülita ülemist riba  |
| `Shift + Play` | Lülitu järgmisele meediaallikale |
| `Super + Shift + Backspace` | Lülita akende vahesid |
| `Super + Ctrl + Alt + F` | Lülita täisekraani töölauda (ülemine riba + akende vahed) |

## Meeldetuletused

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Määra meeldetuletus  |
| `Super + Ctrl + Alt + R` | Vaata kõiki meeldetuletusi  |
| `Super + Ctrl + Shift + R` | Kustuta kõik meeldetuletused  |

## Teatised

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Näita kellaaega teatisena  |
| `Super + Ctrl + Alt + B` | Näita akut teatisena  |
| `Super + Ctrl + Alt + W` | Lülita ilma teatisena  |

## Tmux

Enamik Tmux kiirklahve algab eesliiteklahviga: vajuta seda, lase lahti ja vajuta seejärel järgmist klahvi. Eesliide on `Ctrl + Space` (`Ctrl + B` töötab samuti). Neid kiirklahve saad muuta failis `~/.config/tmux/tmux.conf`. Mis Tmux on, vaata jaotisest [terminal](25-terminal.md#tmux).

### Paanid

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Prefix + v` | Jaga paan kõrvuti (vertikaalselt) |
| `Prefix + h` | Jaga paan alla (horisontaalselt) |
| `Prefix + x` | Sulge paan |
| `Prefix + z` | Lülita paani suumi (täisekraan) |
| `Alt + Return` | Jaga paan alla (ilma eesliiteta) |
| `Alt + Shift + Return` | Jaga paan kõrvuti (ilma eesliiteta) |
| `Alt + Escape` | Sulge paan (ilma eesliiteta) |
| `Ctrl + Alt + Arrows` | Liigu paanide vahel |
| `Ctrl + Alt + Shift + Arrows` | Muuda paanide suurust |

### Aknad

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Prefix + c` | Uus aken |
| `Prefix + k` | Sulge aken |
| `Prefix + r` | Nimeta aken ümber |
| `Alt + 1-9` | Mine kindlale aknale |
| `Alt + Arrow Left/Right` | Liigu akende vahel |
| `Alt + Shift + Arrow Left/Right` | Liiguta aken vasakule/paremale |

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
| `Prefix + ?` | Näita Tmux kiirklahve |
| `Prefix + :` | Käsuviip |

### Tmux paigutusfunktsioonid

Neid funktsioone tuleb käitada Tmux seansi sees. Kuidas igaüks neist välja näeb, vaata jaotisest [Tmux paigutusfunktsioonid](25-terminal.md#tmux-layout-functions).

| Käsk | Funktsioon |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Loo arenduspaigutus redaktori, AI ja terminaliga |
| `tdlm <ai> [<second_ai>]` | Loo arenduspaigutus iga alamkataloogi kohta |
| `tds` | Loo arendusruut redaktori, diff-jälgija, terminali ja opencode'ga |
| `tsl <count> <command>` | Loo mitme paaniga swarm-paigutus |

## Ghostty Terminal

Ghostty on üks [terminalidest](25-terminal.md), mille saad installida Omarchy menüü jaotuse _Install > Terminal_ kaudu.

| Kiirklahv                  | Funktsioon              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Uus jaotus alla |
| `Ctrl + Shift + O` | Uus jaotus kõrvuti |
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
| `Ctrl + L`            | Mine teele                     |
| `Space`               | Vaata faili eelvaadet (nooled navigeerivad) |
| `Alt + Up`       | Mine üles ülemkataloogi        |

## Neovim (w/ lazyvim)

### Navigeerimine

| Kiirklahv                   | Funktsioon                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Näita käsuvalikuid            |
| `Space Space`              | Ava fail häguotsinguga      |
| `Space E`                  | Lülita külgriba                  |
| `Space G G`                | Näita git juhtnuppe               |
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
| `M`                        | Liiguta esiletõstetud fail/kataloog       |
| `R`                        | Nimeta esiletõstetud fail/kataloog ümber     |
| `?`                        | Näita kõigi käskude abi      |

[Vaata kõiki LazyVim konfigureeritud Neovim kiirklahve](https://www.lazyvim.org/keymaps).

## Kiiremojid

Saad kasutada `Super + Ctrl + E`, et näidata täielikku emojivalijat, mis trükib sinu valiku otse rakendusse, milles oled, või saad kasutada neid kiirjuurdepääsu valikuid. Vajuta `Shift + CapsLock`, lase lahti ja trüki seejärel kaks järgnevat klahvi.

| Kiirklahv       | EM | Vihje       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | naeratus      |
| `Shift + CapsLock M C` | 😂 | nutt        |
| `Shift + CapsLock M L` | 😍 | armastus       |
| `Shift + CapsLock M V` | ✌️ | võit    |
| `Shift + CapsLock M H` | ❤️ | süda      |
| `Shift + CapsLock M Y` | 👍 | jah        |
| `Shift + CapsLock M N` | 👎 | ei         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | soov       |
| `Shift + CapsLock M R` | 🤘 | rokk       |
| `Shift + CapsLock M K` | 😘 | musi       |
| `Shift + CapsLock M E` | 🙄 | silmade pööritamine    |
| `Shift + CapsLock M I` | 😉 | silmapilgutamine       |
| `Shift + CapsLock M P` | 🙏 | palve |
| `Shift + CapsLock M D` | 🤤 | ila      |
| `Shift + CapsLock M M` | 💰 | raha      |
| `Shift + CapsLock M X` | 🎉 | pidu |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | terviseks      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | tervitus |
| `Shift + CapsLock M A` |💪 | käsivars |
| `Shift + CapsLock M B` |🤯 | plahvatus |

## Kiirtäiendused

| Kiirklahv       | Täiendus       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Sinu nimi (nagu seadistamisel sisestatud)  |
| `Shift + CapsLock Space E` | Sinu e-posti aadress (nagu seadistamisel sisestatud)  |

Saad oma valikuid juurde lisada, muutes faili `~/.XCompose` ja käivitades seejärel terminalis käsu `omarchy restart xcompose`, et muudatused kasutusele võetaks.
