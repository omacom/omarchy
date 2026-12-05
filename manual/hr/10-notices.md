# Obavijesti

Notifikacije slijeću u gornji desni kut zaslona u fokusu. Datum i vrijeme, stanje baterije i trenutačne vremenske prilike možete brzo provjeriti i obavijestima putem prečaca.

## Notifikacije

Notifikacije iz iste aplikacije ili web-mjesta slažu se u špil, pa razgovorljiv Slack kanal neće izgurati obavijest o neuspjelom buildu sa zaslona. Zadržite pokazivač iznad špila da ga raširite; dok čitate, ništa novo neće kliznuti pod vaš pokazivač. Kliknite karticu da skočite tamo odakle je došla, a odbacite je desnim klikom, srednjim klikom ili klikom na ✕.

Kartice nude ono što nose: _Kopiraj kod_ za verifikacijske kodove (koji se ne spremaju u [povijest međuspremnika](08-unified-clipboard-history.md) i brišu se nakon minute) te sve gumbe koje aplikacija ponudi. Veze u tekstu notifikacije otvaraju se klikom.

`Super + ,` odbacuje najnoviju notifikaciju ili otvara ono na što upućuje kad to nudi, `Super + Alt + ,` odbacuje samo posljednju, `Super + Shift + ,` odbacuje sve, a `Super + Shift + Alt + ,` otvara povijest. Da ih upotrijebite bez miša, pritisnite `Super + Ctrl + ,`. Odabire se najnovija notifikacija, a njezini su gumbi numerirani: pritisnite broj da upotrijebite jedan od njih, `Enter` da kliknete notifikaciju, `↑` i `↓` za kretanje između notifikacija, `Delete` da jednu odbacite i `Esc` da vratite tipkovnicu. Nakon nekoliko sekundi neaktivnosti i sama pušta tipkovnicu.

Utišavanjem notifikacija zadržavate ih, osim Omarchyjevih vlastitih potvrda, hitnih upozorenja i verifikacijskih kodova, koje ste zatražili prije trenutak. Notifikacije se na isti način zadržavaju dok je neki prozor u prikazu preko cijelog zaslona na tom zaslonu, pa igru ili video ništa ne prekida. Posljednjih nekoliko vratite na zaslon, zadržane ili ne, pomoću `Super + Shift + Alt + ,`. Povijest se čuva jedan dan.

## Obavijesti putem prečaca

### Datum i vrijeme

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Vremenske prilike

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Lokacija se otkriva iz vaše IP adrese, što je obično dovoljno točno, ali ne uvijek. Možete je precizirati pomoću `omarchy weather location --set Malibu` ili biti sasvim precizni dodavanjem koordinata: `omarchy weather location --set Malibu 34.0259,-118.7798`. Pokrenite `omarchy weather location` samostalno da vidite gdje misli da se nalazite, a `--clear` da se vratite na automatsko otkrivanje.

Jedinice slijede državu prikvačenog mjesta kad je neko spremljeno, a odabir prijedloga pretraživanja automatski sprema njegovu državu. Iz CLI-ja proslijedite dvoslovni kod: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` zadržava Melbourne u °C na sesiji `en_US` čak i kad wttr.in nije dostupan. Bez spremljene države jedinice slijede državu koju prijavi wttr.in, a zatim lokalizaciju sesije.

### Baterija

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
