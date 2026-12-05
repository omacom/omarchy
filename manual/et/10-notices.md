# Teavitused

Teavitused ilmuvad fokuseeritud ekraani paremasse ülanurka. Kiirklahvi teavitustega saad kiiresti vaadata ka kuupäeva ja kellaaega, aku olekut ja praegust ilma.

## Teavitused

Sama rakenduse või saidi teavitused kuhjuvad ühte pakki, nii et jutukas Slack kanal ei lükka sinu ehituse ebaõnnestumise teadet ekraanilt minema. Hõlju paki kohal, et see laiali lehvitada; samal ajal kui loed, ei libise midagi uut sinu kursori alla. Klõpsa kaardil, et hüpata selle allika juurde, selle sulgemiseks tee paremklõps, keskmine klõps või vajuta ✕.

Kaardid pakuvad seda, mida nad endas kannavad: _Kopeeri kood_ kinnituskoodide jaoks (hoitakse [lõikelaua ajaloost](08-unified-clipboard-history.md) väljas ja kustutatakse minuti pärast), lisaks kõik nupud, mida rakendus pakub. Teavituse tekstis olevad lingid avanevad klõpsamisel.

`Super + ,` lükkab tagasi uusima teavituse või avab selle, millele see osutab, kui see seda pakub, `Super + Alt + ,` lükkab tagasi ainult viimase, `Super + Shift + ,` lükkab tagasi kõik ja `Super + Shift + Alt + ,` avab ajaloo. Et kasutada neid ilma hiireta, vajuta `Super + Ctrl + ,`. Uusim teavitus on valitud ja selle nupud on nummerdatud: vajuta numbrit, et üht kasutada, `Enter`, et teavitust klõpsata, `↑` ja `↓`, et teavituste vahel liikuda, `Delete`, et üks tagasi lükata, ja `Esc`, et klaviatuur tagasi anda. See laseb ka ise mõne tegevusetu sekundi järel lahti.

Teavituste vaigistamine hoiab need kinni, välja arvatud Omarchy enda kinnitused, hädaolukorra hoiatused ja kinnituskoodid, mida sa just hetk tagasi palusid. Teavitused hoitakse samamoodi kinni, kui aken on sellel ekraanil täisekraanil, nii et mängu või videot ei katkestata. Too viimased paar, kinni hoitud või mitte, ekraanile tagasi klahvidega `Super + Shift + Alt + ,`. Ajalugu säilitatakse üks päev.

## Kiirklahvi teavitused

### Kuupäev ja kellaaeg

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Ilm

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Asukoht tuvastatakse sinu IP aadressi alusel, mis on tavaliselt piisavalt täpne, kuid mitte alati. Saad selle kinnitada käsuga `omarchy weather location --set Malibu` või olla täpne, lisades koordinaadid: `omarchy weather location --set Malibu 34.0259,-118.7798`. Käivita `omarchy weather location` eraldi, et näha, kus see arvab sind olevat, ja `--clear`, et minna tagasi automaatsele tuvastamisele.

Ühikud lähtuvad kinnitatud koha riigist, kui see on salvestatud, ja otsingusoovituse valimine salvestab selle riigi sinu eest. CLI kaudu anna kahetäheline kood: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` hoiab Melbourne'i °C juures `en_US` seansil ka siis, kui wttr.in pole saadaval. Ilma salvestatud riigita lähtuvad ühikud wttr.in teatatud riigist, seejärel seansi lokaadist.

### Aku

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
