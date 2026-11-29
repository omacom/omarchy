# Kiirklahvid

Kõiki peamisi klahvikombinatsioone näed klahvidega `Super + K` (Tmuxi seoseid klahvidega `Super + Alt + K` ja Herdri seoseid klahvidega `Super + Ctrl + K`).

## Kuidas kiirklahvid on paigutatud

Iga kiirklahv asub tasandil, mille määravad selle muuteklahvid, ja igal tasandil on üks ülesanne. Just see hoiab kiirklahvid omavahel segunemast ja tähendab, et tavaliselt oskad arvata, kus miski asub.

| Tasand | Mis seal elab | Näited |
| --- | --- | --- |
| `Super + key` | Süsteem: aknad, tööalad, paigutused ja põhimenüüd | `Super + Space` Omarchy menüü, `Super + W` akna sulgemine, `Super + F` täisekraan |
| `Super + Shift + key` | Rakendused | `Super + Shift + B` brauser, `Super + Shift + E` e-post, `Super + Shift + N` redaktor |
| `Super + Ctrl + key` | Paneelid ja süsteemimenüüd | `Super + Ctrl + A` heli, `Super + Ctrl + N` võrk, `Super + Ctrl + C` jäädvustamismenüü |
| `Super + Ctrl + Alt + key` | Kiirtoimingud ja märguanded | `Super + Ctrl + Alt + T` kellaaja kuvamine, `Super + Ctrl + Alt + B` aku, `Super + Ctrl + Alt + C` ekraanipilt |

`Alt` lisamine kiirklahvile annab sulle sama asja variandi, mitte kunagi midagi seosetut:

- `Super + Shift + B` avab brauseri; `Super + Shift + Alt + B` avab privaatakna
- `Super + Shift + E` avab e-posti; `Super + Shift + Alt + E` alustab uut e-kirja
- `Super + F` läheb täisekraanile; `Super + Alt + F` läheb täislaiusesse
- `Super + Ctrl + C` avab jäädvustamismenüü; `Super + Ctrl + Alt + C` jätab menüü vahele ja teeb ekraanipildi

Kiirklahvi lisamisel:

1. Vali tasand selle järgi, mida see teeb, seejärel vali klahv.
2. Ära teisalda olemasolevat kiirklahvi, et ruumi teha. Leia õigel tasandil vaba klahv.
3. Kasuta `Alt` ainult selleta kiirklahvi variandi jaoks.

Mõned kiirklahvid rikuvad neid reegleid, sest nii on mugav. `Shift` koos noole või `Tab` klahviga teisaldab või pöörab suunda ümber, selle asemel et rakendust avada, ning `Print`, meediaklahvid, `Alt + Tab` ja `Ctrl + Alt + Del` töötavad nii, nagu nad töötavad kõikjal mujal. Need on erandid, mitte mustrid, mida kopeerida.

Kui vaikesäte sulle ei sobi (ütleme, et soovid ekraanipiltide jaoks `Super + Shift + S`, nagu Windowsis), seo see ümber failis `~/.config/hypr/bindings.lua`.

## Navigeerimine

| Kiirklahv | Funktsioon |
| ----------------------- | --------------------- |
| `Super + Space` | Omarchy menüü (rakendused ja kõik muu) |
| `Super + Alt + Space` | Rakenduste ruudustik |
| `Super + Escape` | Süsteemimenüü (peatamine, taaskäivitamine jne) |
| `Super + Ctrl + L` | Arvuti lukustamine |
| `Super + W` or `Super + Q` | Akna sulgemine |
| `Ctrl + Alt + Del` | Kõigi akende sulgemine |
| `Super + K` | Kõigi kiirklahvide kuvamine |
| `Super + Alt + K` | Tmuxi kiirklahvide kuvamine |
| `Super + Ctrl + K` | Herdri kiirklahvide kuvamine |
| `Super + M` | Akna minimeerimine dokki |
| `Super + T` | Akna lülitamine paanitud ja ujuva paigutuse vahel |
| `Super + J` | Akna asendi lülitamine (horisontaalne/vertikaalne) |
| `Super + O` | Akna esiletõstmise lülitamine kleepuvasse ja ujuvasse režiimi |
| `Super + L` | Järjest läbi dwindle, ujuva ja keriva paigutuse liikumine |
| `Super + Alt + L` | Paigutuste läbimine vastupidises järjestuses |
| `Super + P` | Pseudoakna stiili lülitamine (loomulik vs venitatud) |
| `Super + F` | Täisekraanile minemine |
| `Super + Alt + F` | Täislaiusesse minemine |
| `Super + Ctrl + F` | Täisekraanile minemine akna sees |
| `Super + 1…9/0` | Fokuseeritud monitoril kindlale tööalale hüppamine (0 on 10) |
| `Super + Tab` | Fokuseeritud monitoril järgmisele tööalale hüppamine |
| `Super + Shift + Tab` | Fokuseeritud monitoril eelmisele tööalale hüppamine |
| `Super + Ctrl + Tab` | Fokuseeritud monitoril varasemale tööalale hüppamine |
| `Super + Shift + 1…9/0` | Akna teisaldamine fokuseeritud monitoril tööalale |
| `Super + Shift + Alt + 1…9/0` | Akna teisaldamine fokuseeritud monitoril tööalale ilma kaasa minemata |
| `Super + S` | Täieliku scratchpadi lülitamine |
| `Super + Alt + S` | Akna teisaldamine täielikku scratchpadi |
| `Super + the key above Tab` (USA paigutustel grave) | Quake konsooli lülitamine |
| `Super + Shift + the key above Tab` (USA paigutustel grave) | Akna teisaldamine Quake konsooli |
| `Super + Shift + Ctrl + Arrows` | Akna teisaldamine selles suunas olevale monitorile |
| `Super + Shift + Alt + Arrows` | Tööala teisaldamine selles suunas olevale monitorile |
| `Super + Arrow` | Fookuse liigutamine noole suunas olevale aknale, ekraani serval selle poole monitori ületades |
| `Super + Shift + Arrow` | Akna vahetamine noole suunas oleva aknaga, sealhulgas selle poole monitoril oleva aknaga |
| `Super + Minus` | Akna laiendamine vasakule |
| `Super + Equal` | Akna kahandamine vasakule |
| `Super + Shift + Minus` | Akna kahandamine üles |
| `Super + Shift + Equal` | Akna laiendamine alla |
| `Super + Alt + Minus/Equal` | Sama suuruse muutmine väiksemate sammudega |
| `Super + Ctrl + Minus/Equal` | Sama suuruse muutmine suuremate sammudega |
| `Super + Alt + Home` | Akna laiuse salvestamine |
| `Super + Home` | Salvestatud akna laiuse taastamine |
| `Super + Left Mouse` | Akna ringi lohistamine |
| `Super + Right Mouse` | Akna suuruse muutmine |
| `Super + Scroll Wheel` | Fokuseeritud monitoril tööalade kerimine |
| `Super + G` | Akende rühmitamise lülitamine |
| `Super + Alt + G` | Akna rühmitusest välja teisaldamine |
| `Super + Alt + Tab` | Rühmituses olevate akende järjest läbimine |
| `Super + Alt + Shift + Tab` | Rühmituses olevate akende tagurpidi läbimine |
| `Super + Alt + Scroll Wheel` | Rühmituses olevate akende järjest läbimine |
| `Super + Alt + 1/2/3/4/5` | Rühmituses kindlale aknale hüppamine |
| `Super + Alt + Arrow` | Akna teisaldamine noole suunas rühmitusse, sealhulgas selle poole monitoril oleva aknaga |
| `Super + Ctrl + Left/Right` | Paanitud rühma sees akende vahel liikumine |
| `Super + Ctrl + Z` | Ekraanile sisse suumimine (suurema suumi jaoks korda) |
| `Super + Ctrl + Alt + Z` | Ekraanilt täielikult välja suumimine |
| `Super + /` | Monitori skaleerimisvalikute sammhaaval edasi läbimine |
| `Super + Alt + /` | Monitori skaleerimisvalikute sammhaaval tagasi läbimine |
| `Alt + Tab` | Aktiivse tööala akende järjest edasi läbimine |
| `Alt + Shift + Tab` | Aktiivse tööala akende järjest tagurpidi läbimine |
| `Ctrl + Alt + Tab` | Fookusega monitoride järjest edasi läbimine |
| `Ctrl + Alt + Shift + Tab` | Fookusega monitoride järjest tagurpidi läbimine |
| `Super + I` | Sisestuskeele vahetamine (kui on rohkem kui üks paigutus või sisestusmeetod) |
| `Super + Shift + I` | Sisestuskeele tagasi vahetamine |

Puuteplaadil vahetavad kolme- ja neljasõrmepyyhked tööalasid, teisaldavad aknaid ning avavad menüü ja Quake konsooli; žeste vaata jaotisest [klaviatuur, hiir ja puuteplaat](34-keyboard-mouse-trackpad.md).

Suuruse muutmisel kasutatakse kahte 0-st paremal olevat klahvi, ükskõik mida sinu klaviatuur neile trükib: USA klaviatuuridel `-` ja `=`, Taani ja Rootsi klaviatuuridel `+` ja `´`, Norra klaviatuuridel `+` ja `\`, Saksa klaviatuuridel `ß` ja `´`, Hispaania klaviatuuridel `'` ja `¡` ning Jaapani (JIS) klaviatuuridel `-` ja `^`. `Super + K` loetleb need nii, nagu sinu klaviatuur need trükib. JIS-il on `Super + ^` sama mis `Super + Equal`, samas kui `Super + Shift + -` (mis trükib `=`) on `Super + Shift + Minus`. Monitori skaleerimine ja paroolihaldur kasutavad `/`; paigutustel, mis trükivad `/` ainult koos Shiftiga, nagu enamik Euroopa omadest, kasutavad nad selle asemel paremast Shiftist vasakul olevat klahvi (Taani ja Saksa puhul `-`).

## Süsteemijuhtimine

| Kiirklahv | Funktsioon |
| ----------------------- | --------------------- |
| `Super + Ctrl + A` | Helipaneel |
| `Super + Ctrl + B` | Bluetooth paneel |
| `Super + Ctrl + N` | Wi-Fi/võrgupaneel |
| `Super + Ctrl + D` | Kuvapaneel |
| `Super + Ctrl + P` | Toitepaneel |
| `Super + Ctrl + X` | Agentide paneel |
| `Super + Ctrl + Alt + D` | Kalendripaneel |
| `Super + Ctrl + Alt + E` | Maailmakella paneel |
| `Super + Ctrl + 1-9` | Ribapaneeli lülitamine asendi järgi |
| `Super + Ctrl + S` | Jagamismenüü (LocalSendi kaudu) |
| `Super + Ctrl + C` | Jäädvustamise juhtimine (ekraanipilt/-salvestus/-valija) |
| `Super + Ctrl + O` | Menüü lülitamine |
| `Super + Ctrl + H` | Riistvaramenüü |
| `Super + Ctrl + E` | Emojivalija |
| `Super + Ctrl + .` | Meedia ümberkodeerimine |
| `Super + Shift + Ctrl + A` | Oma vaikeagendi käivitamine |
| `Power` klahv | Süsteemimenüü |
| `Super + Shift + Copilot` klahv | Omarchy menüü |

## Kohandused

| Kiirklahv | Funktsioon |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Ekraani maksimaalne heledus |
| `Shift + Brightness Down` | Ekraani minimaalne heledus |
| `Alt + Brightness Up/Down` | Täpsed 1% heleduse muudatused |
| `Alt + Volume Up/Down` | Täpsed 1% helitugevuse muudatused |
| `Keyboard Brightness Up/Down` | Klaviatuuri taustvalgustus heledamaks/tumedamaks |
| `Keyboard Backlight` | Klaviatuuri taustvalgustuse tasemete järjest läbimine |
| `Ctrl + Brightness Up/Down` | Klaviatuuri taustvalgustus heledamaks/tumedamaks klaviatuuridel, millel pole oma klahve |
| `Mic Mute` | Mikrofoni vaigistamine |
| `Shift + Mute` | Heliväljundi vahetamine |
| `Touchpad Toggle` | Puuteplaadi sisse või välja lülitamine |
| `Display` klahv | Tööala paigutuse järjest läbimine |
| `Alt + Play` | Järgmine lugu |
| `Alt + Shift + Play` | Eelmine lugu |

## Rakenduste käivitamine

| Kiirklahv | Funktsioon |
| ----------------------- | --------------------- |
| `Super + Return` | Terminal |
| `Super + Alt + Return` | Tmuxi terminal |
| `Super + Ctrl + Return` | Herdr (agentide haldur) |
| `Super + Shift + Return` or `Super + Shift + B` | Brauser |
| `Super + Shift + Alt + B` | Brauser (privaatne/inkognito) |
| `Super + Shift + F` | Failihaldur |
| `Super + Shift + Alt + F` | Failihaldur terminali cwd-s |
| `Super + Shift + M` | Muusika (Spotify) |
| `Super + Shift + Alt + M` | Muusika (cliamp) |
| `Super + Shift + /` | Paroolihaldur (1password) |
| `Super + Shift + Q` or `Calculator` klahv | Kalkulaator (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker, kui see on installitud) |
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

Seoseid saad muuta/lisada failis `~/.config/hypr/bindings.lua`.

## Universaalne lõikelaud

| Kiirklahv | Funktsioon |
| ----------------------- | --------------------- |
| `Super + A` | Kõigi valimine rakendustes, mis toetavad `Ctrl + A` |
| `Super + C` | Kopeerimine |
| `Super + X` | Lõikamine (mitte terminalis) |
| `Super + V` | Kleepimine |
| `Super + Ctrl + V` | Lõikelauahaldur |

Tavaliselt vajad Linuxis terminalis kopeerimiseks ja kleepimiseks `Ctrl + Shift + C/V` ning mujal tegemiseks `Ctrl + C/V`. Need Omarchy ühtsed lõikelaua kiirklahvid töötavad kõikjal.

## Jäädvustamine

| Kiirklahv | Funktsioon |
| ------------------- | ------------------------------ |
| `Print Screen` | Ekraanipilt |
| `Super + Ctrl + Alt + C` | Ekraanipilt (sama võte klaviatuuridele, millel pole Print Screen klahvi) |
| `Super + Ctrl + C` | Jäädvustamismenüü |
| `Alt + Print Screen` | Ekraanisalvestus |
| `Super + Shift + Ctrl + Alt + C` | Ekraanisalvestus ilma helita, menüü vahele jättes (peatamiseks vajuta uuesti) |
| `Super + Print Screen` | Värvivalija |
| `Super + Ctrl + Print Screen` | Teksti eraldamine lõikelauale |
| `Super + Alt + [` | Veebikaamera ülekatte väiksemaks tegemine salvestamise ajal |
| `Super + Alt + ]` | Veebikaamera ülekatte suuremaks tegemine salvestamise ajal |
| `Alt + Shift + L` | Praeguse URL-i kopeerimine veebirakendusest või brauserist |
| `Alt + Shift + D` | Praeguse lehe video allalaadimine kausta `~/Videos` |
| `Alt + Space` | Dikteerimise alustamine/peatamine (nõuab _Setup > Defaults > Dictation_) |
| `Right Alt` | Dikteerimiseks all hoidmine (nõuab _Setup > Defaults > Dictation_) |

Ekraanisalvestuste puhul küsib kiirklahv esmalt, millist heli soovid, seejärel alustab salvestamist. Peatamiseks vajuta seda uuesti. Üksikasju vaata jaotisest [ekraanipildid ja salvestamine](12-screenshots-recording.md).

Kõik jäädvustamisvalikud on kättesaadavad ka Omarchy menüüs (`Super + Space`) jaotises _Trigger > Capture_.

## Teavitused

| Kiirklahv | Funktsioon |
| ----------------------- | --------------------- |
| `Super + ,` | Viimase teavituse põhjal tegutsemine: selle avamine või ainsa nupu vajutamine, selle valikute hulgast valimine või selle sulgemine, kui sellel pole ühtegi valikut |
| `Super + Shift + ,` | Kõigi teavituste sulgemine |
| `Super + Ctrl + ,` | Teavituste juhtimine klaviatuuriga |
| `Super + Alt + ,` | Viimase teavituse sulgemine |
| `Super + Shift + Alt + ,` | Teavituste ajaloo avamine |
| `Super + Ctrl + Alt + ,` | Teavituste vaigistamise lülitamine |

## Stiil

| Kiirklahv | Funktsioon |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Uue teema valimine (ka `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Teema tausta valimine (ka `Super + Ctrl + Space`) |
| `Super + Backspace` | Akna läbipaistvuse lülitamine |
| `Super + Ctrl + Backspace` | Ühe akna ruudukujulise kuvasuhte lülitamine |

Täiendavad taustapildid asuvad kaustas `~/.config/omarchy/backgrounds/<theme name>`. Saadaval ka Omarchy menüü jaotise _Install > Style > Background_ kaudu.

Kõik stiilivalikud on kättesaadavad ka Omarchy menüüs (`Super + Space`) jaotises _Appearance_.

## Lülitid

| Kiirklahv | Funktsioon |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Jõudeolekul lukustamise lülitamine |
| `Super + Ctrl + Delete` | Sülearvuti ekraani sisse/välja lülitamine |
| `Super + Ctrl + Alt + Delete` | Sülearvuti ekraani peegeldamise lülitamine |
| `Super + Shift + Space` | Ülemise riba lülitamine |
| `Shift + Mute` | Järgmisele heliväljundile vahetamine |
| `Shift + Play` | Järgmisele meediaallikale vahetamine |
| `Super + Shift + Backspace` | Aknavahese lülitamine |
| `Super + Ctrl + Alt + F` | Täisekraani töölaua lülitamine (ülemine riba + aknavahed) |

## Meeldetuletused

| Kiirklahv | Funktsioon |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Meeldetuletuse määramine |
| `Super + Ctrl + Alt + R` | Kõigi meeldetuletuste vaatamine |
| `Super + Ctrl + Shift + R` | Kõigi meeldetuletuste kustutamine |

## Märguanded

| Kiirklahv | Funktsioon |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Kellaaja kuvamine teavitusena |
| `Super + Ctrl + Alt + B` | Aku kuvamine teavitusena |
| `Super + Ctrl + Alt + W` | Ilma lülitamine teavitusena |

## Tmux

Eesliiteklahv on `Ctrl + Space` (töötab ka `Ctrl + B`). Neid seoseid saad muuta failis `~/.config/tmux/tmux.conf`.

### Paanid

| Kiirklahv | Funktsioon |
| ----------------------- | --------------------- |
| `Prefix + v` | Paani jagamine kõrvuti (vertikaalselt) |
| `Prefix + h` | Paani jagamine alla (horisontaalselt) |
| `Prefix + x` | Paani hävitamine |
| `Prefix + z` | Paani suumi lülitamine (täisekraan) |
| `Alt + Enter` | Paani jagamine alla (ilma eesliiteta) |
| `Alt + Shift + Enter` | Paani jagamine kõrvuti (ilma eesliiteta) |
| `Alt + Escape` | Paani hävitamine (ilma eesliiteta) |
| `Ctrl + Alt + Arrows` | Paanide vahel liikumine |
| `Ctrl + Alt + Shift + Arrows` | Paanide suuruse muutmine |

### Aknad

| Kiirklahv | Funktsioon |
| ----------------------- | --------------------- |
| `Prefix + c` | Uus aken |
| `Prefix + k` | Akna hävitamine |
| `Prefix + r` | Akna ümbernimetamine |
| `Alt + 1-9` | Kindlale aknale minemine |
| `Alt + Arrow Left/Right` | Akende vahel liikumine |
| `Alt + Shift + Arrow Left/Right` | Akna teisaldamine vasakule/paremale |

### Seansid

| Kiirklahv | Funktsioon |
| ----------------------- | --------------------- |
| `Prefix + C` | Uus seanss |
| `Prefix + K` | Seansi hävitamine |
| `Prefix + R` | Seansi ümbernimetamine |
| `Prefix + N` | Järgmine seanss |
| `Prefix + P` | Eelmine seanss |
| `Alt + Arrow Up/Down` | Seansside vahel liikumine |
| `Prefix + s` | Seansside loetlemine |
| `Prefix + d` | Seansist lahtiühendamine |

### Kopeerimisrežiim (vi-stiilis)

| Kiirklahv | Funktsioon |
| ----------------------- | --------------------- |
| `Prefix + [` | Kopeerimisrežiimi sisenemine |
| `v` | Valiku alustamine (kopeerimisrežiimis) |
| `y` | Valiku kopeerimine (kopeerimisrežiimis) |

### Üldine

| Kiirklahv | Funktsioon |
| ----------------------- | --------------------- |
| `Prefix + q` | Konfiguratsiooni uuesti laadimine |
| `Prefix + ?` | Tmuxi klahvikombinatsioonide kuvamine |
| `Prefix + :` | Käsuviip |

### Tmuxi paigutusfunktsioonid

Neid funktsioone tuleb käivitada Tmuxi seansi sees.

| Käsk | Funktsioon |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Arenduspaigutuse loomine redaktori, AI ja terminaliga |
| `tdlm <ai> [<second_ai>]` | Arenduspaigutuse loomine iga alamkausta jaoks |
| `tsl <count> <command>` | Mitme paaniga sülempaigutuse loomine |

## Ghostty Terminal

Ghostty terminal installitakse Omarchy menüü kaudu jaotises _Install > Terminal_.

| Kiirklahv | Funktsioon |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Uus jaotus all |
| `Ctrl + Shift + O` | Uus jaotus kõrval |
| `Ctrl + Alt + Arrows` | Jaotuste vahel liikumine |
| `Super + Ctrl + Shift + Arrows` | Jaotuse suuruse muutmine 10 rea võrra |
| `Super + Ctrl + Shift + Alt + Arrows` | Jaotuse suuruse muutmine 100 rea võrra |
| `Ctrl + Shift + T` | Uus vahekaart |
| `Ctrl + Shift + Arrows` | Vahekaartide vahel liikumine |
| `Alt + Numbers` | Kindlale vahekaardile minemine |
| `Shift + Pg Up/Down` | Ajaloo kerimine |
| `Ctrl + Left mouse` | Lingi avamine brauseris |

## File Manager

| Kiirklahv | Funktsioon |
| ------------------- | ------------------------------ |
| `Ctrl + L` | Asukohta minemine |
| `Space` | Faili eelvaade (nooled navigeerivad) |
| `Alt + Up` | Ülemkausta üles minemine |

## Neovim (w/ lazyvim)

### Navigeerimine

| Kiirklahv | Funktsioon |
| ------------------------ | ------------------------------- |
| `Space` | Käsuvalikute kuvamine |
| `Space Space` | Faili avamine hägusotsinguga |
| `Space E` | Külgriba lülitamine |
| `Space G G` | Giti juhtelementide kuvamine |
| `Space S G` | Faili sisu otsimine |
| `Ctrl + W W` | Külgriba ja redaktori vahel hüppamine |
| `Ctrl + Left/right arrow` | Külgriba suuruse muutmine |
| `Shift + H` | Vasakpoolsele failivahekaardile minemine |
| `Shift + L` | Parempoolsele failivahekaardile minemine |
| `Space B D` | Failivahekaardi sulgemine |

### Külgribal olles

| Kiirklahv | Funktsioon |
| ------------------------ | ------------------------------- |
| `A` | Uue faili lisamine ülemkausta |
| `Shift + A` | Uue alamkausta lisamine ülemkausta |
| `D` | Esiletõstetud faili/kausta kustutamine |
| `M` | Esiletõstetud faili/kausta teisaldamine |
| `R` | Esiletõstetud faili/kausta ümbernimetamine |
| `?` | Kõigi käskude abi kuvamine |

[Vaata kõiki LazyVimi seadistatud Neovimi kiirklahve](https://www.lazyvim.org/keymaps).

## Kiiremojid

Saad kasutada `Super + Ctrl + E`, et kuvada täielik emojivalija, mis asetab valiku lõikelauale, või saad kasutada neid kiirjuurdepääsuvalikuid.

| Kiirklahv | EM | Vihje |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | naeratus |
| `Shift + CapsLock M C` | 😂 | nutt |
| `Shift + CapsLock M L` | 😍 | armastus |
| `Shift + CapsLock M V` | ✌️ | võit |
| `Shift + CapsLock M H` | ❤️ | süda |
| `Shift + CapsLock M Y` | 👍 | jah |
| `Shift + CapsLock M N` | 👎 | ei |
| `Shift + CapsLock M F` | 🖕 | vittu |
| `Shift + CapsLock M W` | 🤞 | soov |
| `Shift + CapsLock M R` | 🤘 | rokk |
| `Shift + CapsLock M K` | 😘 | musi |
| `Shift + CapsLock M E` | 🙄 | silmade pööritamine |
| `Shift + CapsLock M I` | 😉 | silmapilgutus |
| `Shift + CapsLock M P` | 🙏 | palve |
| `Shift + CapsLock M D` | 🤤 | ilastamine |
| `Shift + CapsLock M M` | 💰 | raha |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | terviseks |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | tervitus |
| `Shift + CapsLock M A` |💪 | käsivars |
| `Shift + CapsLock M B` |🤯 | plahvatus |

## Kiirtäiendused

| Kiirklahv | Täiendus |
| ------------ | ---------- |
| `Shift + CapsLock Space Space` | — (mdash) |
| `Shift + CapsLock Space N` | Sinu nimi (nagu seadistamisel sisestatud) |
| `Shift + CapsLock Space E` | Sinu e-post (nagu seadistamisel sisestatud) |

Saad omalt poolt rohkem lisada, muutes faili `~/.XCompose` ja käivitades seejärel terminalis `omarchy restart xcompose`, et muudatused kasutusele võetaks.
