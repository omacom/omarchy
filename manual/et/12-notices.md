# Teavitused ja teated

Rakenduste ja Omarchy enda teavitused ilmuvad fokuseeritud ekraani paremasse ülanurka. Teated on teavitused, mille sa ise kiirklahviga esile kutsud: kuupäev ja kellaaeg, aku olek ja praegune ilm.

## Teavitused

Sama rakenduse või saidi teavitused kuhjuvad ühte pakki, nii et jutukas Slacki kanal ei lükka sinu ehitustõrke teavitust ekraanilt minema. Hõlju hiirega paki kohal, et see laiali lehvitada; lugemise ajal ei libise midagi uut su kursori alla. Klõpsa kaardil, et hüpata sinna, kust see pärit on. Sulgemiseks tee paremklõps, keskmine klõps või vajuta ✕.

Kaardid pakuvad seda, mida nad endas kannavad: kinnituskoodide puhul _Kopeeri kood_ (hoitakse eemal [lõikelaua ajaloost](11-unified-clipboard-history.md) ja kustutatakse minuti pärast), lisaks kõik nupud, mida rakendus pakub. Teavituse tekstis olevad lingid avanevad klõpsamisel.

### Teavituste kiirklahvid

| Kiirklahv | Funktsioon |
| --- | --- |
| `Super + ,` | Sulge uusim teavitus või ava see, millele see viitab, kui see seda võimaldab |
| `Super + Alt + ,` | Sulge ainult viimane |
| `Super + Shift + ,` | Sulge need kõik |
| `Super + Shift + Alt + ,` | Ava ajalugu |
| `Super + Ctrl + ,` | Juhti teavitusi klaviatuuriga |
| `Super + Ctrl + Alt + ,` | Vaigista teavitused või lõpeta nende vaigistamine |

`Super + Ctrl + ,` võimaldab sul teavitusi hiireta kasutada. Uusim teavitus on valitud ja selle nupud on nummerdatud: vajuta numbrit, et mõnda kasutada, `Return`, et teavitusele klõpsata, `↑` ja `↓`, et teavituste vahel liikuda, `Delete`, et mõni sulgeda, ja `Esc`, et klaviatuur tagasi anda. See laseb mõne jõudeoleku sekundi pärast ka ise lahti.

### Teavituste vaigistamine

`Super + Ctrl + Alt + ,` vaigistab teavitused (mitte segada). Kui see on sees, ei hüppa midagi ette ja läbikriipsutatud kellukese indikaator istub ülemisel ribal, et sulle meelde tuletada, miks töölaud on vaikseks jäänud. See asub ka Omarchy menüüs jaotises _Trigger > Toggle_, koos teiste [lülititega](16-toggles-idle-screensaver.md).

Kolme sorti sõnumid pääsevad ikkagi läbi: Omarchy enda kinnitused millegi kohta, mida sa just tegid („Teema vahetatud“, „Ekraanipilt salvestatud“), käsurealt saadetud kriitilised hoiatused ja kinnituskoodid. Vestlusrakendused, mis märgivad kõik kriitiliseks, et end sinu ette suruda, siia ei kvalifitseeru.

Teavitusi hoitakse samamoodi tagasi ka siis, kui aken on sellel ekraanil täisekraanil, nii et mängu ega videot ei katkestata.

Midagi ei lähe siiski kaduma. Too viimased paar `Super + Shift + Alt + ,` abil ekraanile tagasi, olgu need tagasi hoitud või mitte. Ajalugu säilitatakse ühe päeva.

## Kiirklahvide teated

### Kuupäev ja kellaaeg

`Super + Ctrl + Alt + T`

![Teade, mis näitab päeva, kellaaega, kuupäeva ja nädala numbrit](images/notice-datetime.webp)

### Ilm

`Super + Ctrl + Alt + W`

![Ilmateade praeguse temperatuuri, tuule, õhuniiskuse ja kolme päeva prognoosiga](images/notice-weather.webp)

Asukoht tuvastatakse sinu IP-aadressi järgi, mis on tavaliselt piisavalt lähedal, kuid mitte alati. Saad selle paika panna käsuga `omarchy weather location --set Malibu` või olla täpne ja lisada koordinaadid: `omarchy weather location --set Malibu 34.0259,-118.7798`. Käivita `omarchy weather location` eraldi, et näha, kus see sinu arvates asud, ja `--clear`, et naasta automaatse tuvastamise juurde.

Ühikud (°C või °F) järgivad kinnitatud koha riiki, kui see on salvestatud, ja otsingusoovituse valimine salvestab selle riigi sinu eest. Terminalist anna kaasa kahetäheline riigikood: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` hoiab Melbourne'i °C juures isegi siis, kui sinu süsteemi keel on USA inglise keel. Ilma salvestatud riigita järgivad ühikud riiki, mille ilmateenistus teatab, seejärel sinu süsteemi keelt ja vorminguid.

### Aku

`Super + Ctrl + Alt + B`

![Teade, mis näitab aku protsenti, täislaadimiseni kuluvat aega ja energiatarvet](images/notice-battery.webp)
