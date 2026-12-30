# Teavitused ja teated

Rakenduste ja Omarchy enda teavitused ilmuvad fokuseeritud ekraani paremasse ülanurka, välja arvatud juhul, kui sinu teema paigutab need mujale. Teated on teavitused, mille kutsud ise kiirklahviga esile: kuupäev ja kellaaeg, aku olek ja praegune ilm.

## Teavitused

Sama rakenduse või saidi teavitused kuhjuvad ühte virna, nii et jutukas Slacki kanal ei lükka sinu ehitustõrget ekraanilt minema. Teavituste fänniks laotamiseks vii kursor virna kohale; kuni sa loed, ei libise midagi uut sinu kursori alla. Kaardil klõpsamine viib sind sinna, kust see tuli. Teavitusest loobumiseks klõpsa parema hiireklahviga, keskmise hiireklahviga või vajuta ✕.

Kaardid pakuvad seda, mida nad endas kannavad: kinnituskoodide puhul _Kopeeri kood_ (neid ei hoita [lõikepuhvri ajaloos](11-unified-clipboard-history.md) ja need kustutatakse minuti pärast), lisaks kõik nupud, mida rakendus pakub. Teavituse tekstis olevad lingid avanevad klõpsamisel.

### Teavituste kiirklahvid

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + ,` | Loobu uusimast teavitusest või ava see, millele see viitab, kui see seda võimaldab |
| `Super + Alt + ,` | Loobu ainult viimasest |
| `Super + Shift + ,` | Loobu kõigist |
| `Super + Shift + Alt + ,` | Ava ajalugu |
| `Super + Ctrl + ,` | Juhti teavitusi klaviatuuriga |
| `Super + Ctrl + Alt + ,` | Vaigista teavitused või lõpeta nende vaigistamine |

`Super + Ctrl + ,` võimaldab sul kasutada teavitusi ilma hiireta. Uusim teavitus on valitud ja selle nupud on nummerdatud: nupu kasutamiseks vajuta numbrit, teavitusel klõpsamiseks vajuta `Return`, teavituste vahel liikumiseks kasuta `↑` ja `↓`, teavitusest loobumiseks vajuta `Delete` ja klaviatuuri tagasi andmiseks vajuta `Esc`. See laseb mõne jõudeoleku sekundi järel ka ise lahti.

### Teavituste vaigistamine

`Super + Ctrl + Alt + ,` vaigistab teavitused (mitte segada). Kuni see on sees, ei hüppa midagi ette ja läbikriipsutatud kellukese indikaator istub ülemisel ribal, et tuletada sulle meelde, miks töölaud on vaikseks jäänud. See on Omarchy menüüs ka valiku _Trigger > Toggle_ all koos teiste [lülititega](16-toggles-idle-screensaver.md).

Kolme liiki sõnumid pääsevad siiski läbi: Omarchy enda kinnitused millegi kohta, mida sa just tegid ("Teema muudetud", "Ekraanipilt salvestatud"), käsurealt saadetud kriitilised hoiatused ja kinnituskoodid. Vestlusrakendused, mis märgivad kõik kriitiliseks, et end sinu ette suruda, ei kvalifitseeru.

Teavitused hoitakse samamoodi tagasi ka siis, kui aken on sellel ekraanil täisekraanil, nii et mängu ega videot ei katkestata.

Midagi ei lähe siiski kaotsi. Pane viimased mõned uuesti ekraanile, olenemata sellest, kas need hoiti tagasi või mitte, kasutades `Super + Shift + Alt + ,`. Ajalugu säilitatakse päeva.

## Kiirklahvide teated

### Kuupäev ja kellaaeg

`Super + Ctrl + Alt + T`

![Teade, mis näitab päeva, kellaaega, kuupäeva ja nädala numbrit](images/notice-datetime.webp)

### Ilm

`Super + Ctrl + Alt + W`

![Ilmateade praeguse temperatuuri, tuule, õhuniiskuse ja kolmepäevase ilmaprognoosiga](images/notice-weather.webp)

Asukoht tuvastatakse sinu IP-aadressi järgi, mis on tavaliselt piisavalt täpne, kuid mitte alati. Saad selle paika panna käsuga `omarchy weather location --set Malibu` või olla selle suhtes täpne, lisades koordinaadid: `omarchy weather location --set Malibu 34.0259,-118.7798`. Käivita `omarchy weather location` üksinda, et näha, kus see arvab sinu olevat, ja `--clear`, et minna tagasi automaatse tuvastamise juurde.

Ühikud (°C või °F) järgivad kinnistatud koha riiki, kui see on salvestatud, ja otsingusoovituse valimine salvestab selle riigi sinu eest. Terminalist edasta kahetäheline riigikood: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` hoiab Melbourne'i °C juures isegi siis, kui sinu süsteemi keel on USA inglise keel. Ilma salvestatud riigita järgivad ühikud riiki, mille ilmateenistus teatab, ja seejärel sinu süsteemi keelt ja vorminguid.

### Aku

`Super + Ctrl + Alt + B`

![Teade, mis näitab aku protsenti, täislaadimiseni jäänud aega ja energiatarbimist](images/notice-battery.webp)
