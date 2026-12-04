# Teated

Teavitused ilmuvad fokuseeritud ekraani paremasse ülanurka. Kuupäevale ja kellaajale, aku olekule ja praegusele ilmale pääsed kiiresti ligi ka kiirklahvi teadetega.

## Teavitused

Sama rakenduse või saidi teavitused kuhjuvad ühte pakki, nii et jutukas Slacki kanal ei lükka sinu ehituse ebaõnnestumise teavitust ekraanilt välja. Hõlju paki kohal, et see laiali lehvitada; samal ajal kui loed, ei libise midagi uut kursori alla. Klõpsa kaardil, et hüpata sinna, kust see tuli; selle sulgemiseks tee paremklõps, keskmine klõps või vajuta ✕.

Kaardid pakuvad seda, mida nad endaga kannavad: _Kopeeri kood_ kinnituskoodide jaoks (neid ei hoita [lõikepuhvri ajaloos](08-unified-clipboard-history.md) ja need kustutatakse minuti pärast), lisaks kõik nupud, mida rakendus pakub. Teavituse tekstis olevad lingid avanevad klõpsamisel.

`Super + ,` sulgeb uusima teavituse või avab selle, millele see osutab, kui see seda võimaldab, `Super + Alt + ,` sulgeb ainult viimase, `Super + Shift + ,` sulgeb need kõik ja `Super + Shift + Alt + ,` avab ajaloo. Nende kasutamiseks ilma hiireta vajuta `Super + Ctrl + ,`. Uusim teavitus valitakse ja selle nupud nummerdatakse: vajuta numbrit, et mõnda kasutada, `Enter`, et teavitusele klõpsata, `↑` ja `↓`, et teavituste vahel liikuda, `Delete`, et üks sulgeda, ja `Esc`, et klaviatuur tagasi anda. See laseb ka ise mõne jõudeoleku sekundi järel lahti.

Teavituste vaigistamine hoiab neid tagasi, välja arvatud Omarchy enda kinnitused, hädaolukorra hoiatused ja kinnituskoodid, mida sa hetk tagasi küsisid. Pane viimased mõned uuesti ekraanile, hoolimata sellest, kas neid hoiti tagasi või mitte, kasutades `Super + Shift + Alt + ,`. Ajalugu säilitatakse ühe päeva.

## Kiirklahvi teated

### Kuupäev ja kellaaeg

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Ilm

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Asukoht tuvastatakse sinu IP-aadressi järgi, mis on tavaliselt piisavalt täpne, kuid mitte alati. Saad selle paika panna käsuga `omarchy weather location --set Malibu` või olla täpne, lisades koordinaadid: `omarchy weather location --set Malibu 34.0259,-118.7798`. Käivita `omarchy weather location` eraldi, et näha, kus see sinu arvates oled, ja `--clear`, et naasta automaatse tuvastamise juurde.

Ühikud järgivad kinnitatud koha riiki, kui see on salvestatud, ja otsingusoovituse valimine salvestab selle riigi sinu eest. CLI kaudu anna kahetäheline kood: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` hoiab Melbourne'i °C juures `en_US` seansil isegi siis, kui wttr.in pole saadaval. Ilma salvestatud riigita järgivad ühikud wttr.in-i teatatud riiki, seejärel seansi lokaati.

### Aku

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
