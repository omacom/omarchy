# Obavijesti i napomene

Obavijesti iz aplikacija i samog Omarchyja pojavljuju se u gornjem desnom kutu zaslona u fokusu, osim ako ih vaša tema ne smješta drugdje. Napomene su obavijesti koje zatražite prečacem: datum i vrijeme, stanje baterije i trenutno vrijeme.

## Obavijesti

Obavijesti iz iste aplikacije ili web-mjesta slažu se u špil, pa bučni Slack kanal neće izgurati obavijest o neuspjeloj izgradnji sa zaslona. Zadržite pokazivač iznad špila da se raširi; ništa novo neće kliznuti pod vaš pokazivač dok čitate. Kliknite karticu da skočite na mjesto odakle je došla. Kliknite desnom tipkom, srednjom tipkom ili pritisnite ✕ da je odbacite.

Kartice nude ono što nose: _Kopiraj kod_ za verifikacijske kodove (koji se ne čuvaju u [povijesti međuspremnika](11-unified-clipboard-history.md) i brišu se nakon minute) te sve gumbe koje aplikacija pruži. Poveznice u tekstu obavijesti otvaraju se kad ih kliknete.

### Prečaci za obavijesti

| Prečac | Funkcija |
| --- | --- |
| `Super + ,` | Odbaci najnoviju obavijest ili otvori ono na što upućuje kad to nudi |
| `Super + Alt + ,` | Odbaci samo posljednju |
| `Super + Shift + ,` | Odbaci ih sve |
| `Super + Shift + Alt + ,` | Otvori povijest |
| `Super + Ctrl + ,` | Upravljaj obavijestima tipkovnicom |
| `Super + Ctrl + Alt + ,` | Utišaj obavijesti ili prestani ih utišavati |

`Super + Ctrl + ,` omogućuje vam da obavijesti koristite bez miša. Najnovija obavijest je odabrana, a njezini su gumbi numerirani: pritisnite broj da upotrijebite jedan od njih, `Return` da kliknete obavijest, `↑` i `↓` da se krećete među obavijestima, `Delete` da odbacite jednu i `Esc` da vratite tipkovnicu. Sam će se otpustiti i nakon nekoliko sekundi mirovanja.

### Utišavanje obavijesti

`Super + Ctrl + Alt + ,` utišava obavijesti (ne ometaj). Ništa ne iskače dok je to uključeno, a prekriženi indikator zvona nalazi se u gornjoj traci da vas podsjeti zašto je radna površina utihnula. Nalazi se i pod _Trigger > Toggle_ u izborniku Omarchy, s ostalim [preklopkama](16-toggles-idle-screensaver.md).

Tri vrste poruka i dalje prolaze: vlastite potvrde Omarchyja za nešto što ste upravo učinili ("Tema je promijenjena", "Snimka zaslona je spremljena"), kritična upozorenja poslana iz naredbenog retka i verifikacijski kodovi. Aplikacije za razgovor koje sve označavaju kao kritično da bi se silom probile ispred vas ne ispunjavaju uvjete.

Obavijesti se na isti način zadržavaju dok je neki prozor na tom zaslonu u prikazu preko cijelog zaslona, pa igra ili video neće biti prekinuti.

Ništa se ipak ne gubi. Vratite posljednjih nekoliko na zaslon, zadržanih ili ne, s `Super + Shift + Alt + ,`. Povijest se čuva jedan dan.

## Napomene putem prečaca

### Datum i vrijeme

`Super + Ctrl + Alt + T`

![Napomena koja prikazuje dan, vrijeme, datum i broj tjedna](images/notice-datetime.webp)

### Vrijeme

`Super + Ctrl + Alt + W`

![Napomena o vremenu s trenutnom temperaturom, vjetrom, vlagom i trodnevnom prognozom](images/notice-weather.webp)

Lokacija se otkriva iz vaše IP adrese, što je obično dovoljno točno, ali ne uvijek. Možete je precizirati s `omarchy weather location --set Malibu` ili biti točni dodavanjem koordinata: `omarchy weather location --set Malibu 34.0259,-118.7798`. Pokrenite `omarchy weather location` samostalno da vidite gdje misli da se nalazite, a `--clear` da se vratite na automatsko otkrivanje.

Jedinice (°C ili °F) prate državu prikvačenog mjesta kad je neka spremljena, a odabirom prijedloga pretraživanja njegova se država sprema za vas. Iz terminala proslijedite dvoslovnu oznaku države: `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` zadržava Melbourne u °C čak i kad je jezik vašeg sustava američki engleski. Bez spremljene države, jedinice prate državu koju prijavi vremenska služba, a zatim jezik i formate vašeg sustava.

### Baterija

`Super + Ctrl + Alt + B`

![Napomena koja prikazuje postotak baterije, vrijeme do potpunog punjenja i potrošnju energije](images/notice-battery.webp)
