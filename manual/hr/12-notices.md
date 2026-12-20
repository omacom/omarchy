# Obavijesti i napomene

Obavijesti iz aplikacija i iz samog Omarchyja stižu u gornji desni kut zaslona u fokusu. Napomene su obavijesti koje sami zatražite prečacem: datum i vrijeme, stanje baterije i trenutačnu vremensku prognozu.

## Obavijesti

Obavijesti iz iste aplikacije ili web-mjesta slažu se u špil, tako da brbljavi Slack kanal neće istisnuti vašu obavijest o neuspjelom buildu s ekrana. Zadržite pokazivač iznad špila da se raširi; dok čitate, ništa novo neće kliznuti pod vaš pokazivač. Kliknite karticu da skočite tamo odakle je došla. Kliknite desnom tipkom, srednjom tipkom ili pritisnite ✕ da je odbacite.

Kartice nude ono što nose: _Kopiraj kod_ za verifikacijske kodove (ne spremaju se u [povijest međuspremnika](11-unified-clipboard-history.md) i brišu se nakon minute), uz sve gumbe koje aplikacija ponudi. Poveznice u tekstu obavijesti otvaraju se kad ih kliknete.

### Prečaci za obavijesti

| Hotkey | Function |
| --- | --- |
| `Super + ,` | Odbacite najnoviju obavijest ili otvorite ono na što upućuje kad to ponudi |
| `Super + Alt + ,` | Odbacite samo posljednju |
| `Super + Shift + ,` | Odbacite ih sve |
| `Super + Shift + Alt + ,` | Otvorite povijest |
| `Super + Ctrl + ,` | Upravljajte obavijestima tipkovnicom |
| `Super + Ctrl + Alt + ,` | Utišajte obavijesti ili ih prestanite utišavati |

`Super + Ctrl + ,` omogućuje vam upotrebu obavijesti bez miša. Odabrana je najnovija obavijest, a njezini su gumbi numerirani: pritisnite broj da upotrijebite jedan, `Return` da kliknete obavijest, `↑` i `↓` za kretanje između obavijesti, `Delete` da odbacite jednu i `Esc` da vratite tipkovnicu. Nakon nekoliko sekundi neaktivnosti i sama se otpušta.

### Utišavanje obavijesti

`Super + Ctrl + Alt + ,` utišava obavijesti (ne ometaj). Dok je uključeno, ništa ne iskače, a prekriženi pokazatelj zvona u gornjoj traci podsjeća vas zašto je radna površina utihnula. Nalazi se i pod _Trigger > Toggle_ u izborniku Omarchyja, s ostalim [preklopnicima](16-toggles-idle-screensaver.md).

Tri vrste poruka ipak prolaze: vlastite potvrde Omarchyja za nešto što ste upravo napravili ("Theme changed", "Screenshot saved"), kritična upozorenja poslana iz naredbenog retka i verifikacijski kodovi. Aplikacije za chat koje sve označavaju kao kritično da bi se na silu progurale ispred vas ne prolaze.

Obavijesti se na isti način zadržavaju dok je prozor preko cijelog zaslona na tom zaslonu, pa igra ili video neće biti prekinuti.

No ništa se ne gubi. Posljednjih nekoliko vratite na zaslon, bile zadržane ili ne, pomoću `Super + Shift + Alt + ,`. Povijest se čuva jedan dan.

## Napomene putem prečaca

### Datum i vrijeme

`Super + Ctrl + Alt + T`

![Napomena s prikazom dana, vremena, datuma i broja tjedna](images/notice-datetime.webp)

### Vrijeme

`Super + Ctrl + Alt + W`

![Vremenska napomena s trenutačnom temperaturom, vjetrom, vlagom i trodnevnom prognozom](images/notice-weather.webp)

Lokacija se određuje prema vašoj IP adresi, što je obično dovoljno točno, ali ne uvijek. Možete je fiksirati pomoću `omarchy weather location --set Malibu` ili biti precizni dodavanjem koordinata: `omarchy weather location --set Malibu 34.0259,-118.7798`. Pokrenite `omarchy weather location` samostalno da vidite gdje misli da se nalazite, a `--clear` da se vratite na automatsko određivanje.

Jedinice (°C ili °F) slijede državu fiksiranog mjesta kad je jedna spremljena, a odabir prijedloga iz pretraživanja sprema njegovu državu umjesto vas. Iz terminala proslijedite dvoslovnu oznaku države: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` zadržava Melbourne u °C čak i kad je jezik vašeg sustava američki engleski. Bez spremljene države jedinice slijede državu koju prijavi vremenski servis, a zatim jezik i formate vašeg sustava.

### Baterija

`Super + Ctrl + Alt + B`

![Napomena s prikazom postotka baterije, vremena do potpunog punjenja i potrošnje energije](images/notice-battery.webp)
