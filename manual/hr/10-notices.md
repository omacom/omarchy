# Obavijesti

Obavijesti se prikazuju u gornjem desnom kutu zaslona u fokusu. Datumu i vremenu, statusu baterije i trenutačnom vremenu također možete brzo pristupiti pomoću obavijesti prečaca.

## Obavijesti

Obavijesti iz iste aplikacije ili web-mjesta slažu se u hrpu, pa bučni Slack kanal neće izgurati obavijest o neuspjelom buildu sa zaslona. Zadržite pokazivač iznad hrpe da biste je raširili; dok čitate, ništa novo neće kliznuti pod vaš pokazivač. Kliknite karticu da biste skočili na mjesto odakle je došla, a desnim klikom, srednjim klikom ili pritiskom na ✕ možete je odbaciti.

Kartice nude ono što nose: _Kopiraj kod_ za verifikacijske kodove (ne spremaju se u [povijest međuspremnika](08-unified-clipboard-history.md) i brišu se nakon minute) te sve gumbe koje aplikacija nudi. Poveznice u tekstu obavijesti otvaraju se klikom.

`Super + ,` odbacuje najnoviju obavijest ili otvara ono na što upućuje kada to nudi, `Super + Alt + ,` odbacuje samo posljednju, `Super + Shift + ,` odbacuje sve, a `Super + Shift + Alt + ,` otvara povijest. Da biste ih koristili bez miša, pritisnite `Super + Ctrl + ,`. Odabire se najnovija obavijest i njezini su gumbi numerirani: pritisnite broj da biste upotrijebili jedan, `Enter` da biste kliknuli obavijest, `↑` i `↓` za kretanje između obavijesti, `Delete` za odbacivanje jedne i `Esc` da biste vratili tipkovnicu. Nakon nekoliko sekundi mirovanja i sama se otpušta.

Utišavanje obavijesti zadržava ih, osim Omarchyjevih vlastitih potvrda, hitnih upozorenja i verifikacijskih kodova, koje ste zatražili prije trenutak. Posljednjih nekoliko vratite na zaslon, bile zadržane ili ne, pomoću `Super + Shift + Alt + ,`. Povijest se čuva jedan dan.

## Obavijesti prečaca

### Datum i vrijeme

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Vremenski uvjeti

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Lokacija se otkriva prema vašoj IP adresi, što je obično dovoljno točno, ali ne uvijek. Možete je precizirati pomoću `omarchy weather location --set Malibu` ili biti točni dodavanjem koordinata: `omarchy weather location --set Malibu 34.0259,-118.7798`. Pokrenite `omarchy weather location` samostalno da biste vidjeli gdje misli da se nalazite, a `--clear` za povratak na automatsko otkrivanje.

Jedinice slijede državu prikvačenog mjesta kada je jedna spremljena, a odabir prijedloga pretraživanja sprema njezinu državu za vas. Iz CLI-ja proslijedite dvoslovnu oznaku: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` zadržava Melbourne u °C na sesiji `en_US` čak i kada wttr.in nije dostupan. Bez spremljene države jedinice slijede državu koju prijavi wttr.in, a zatim lokalne postavke sesije.

### Baterija

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
