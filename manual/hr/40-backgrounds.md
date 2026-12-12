# Pozadine

Svaka tema isporučuje se s vlastitim skupom pozadina. Pritisnite `Super + Ctrl + W` da biste odabrali među onima za svoju trenutnu temu. Tema koja nema vlastitih pozadina dobiva jednu nacrtanu iz svojih boja: logotip Omarchy u naglasnoj boji teme na njezinoj boji pozadine.

## Dodavanje vlastitih

Dodatne pozadine čuvaju se po temi, pa se ona koju dodate prikazuje samo uz temu kojoj ste je dodali. Da biste dodali jednu:

1. Idite na _Install > Style > Background_ u izborniku Omarchy (`Super + Space`). Time se otvara mapa u kojoj su pohranjene pozadine za vašu trenutnu temu.
2. Pritisnite `Super + Shift + F` da biste pokrenuli još jedan upravitelj datoteka, pronađite svoju pozadinu i kopirajte je ovamo.
3. Pritisnite `Super + Ctrl + W` i ona je uključena u izbor.

Dodavanje vlastite pozadine temi koja nije imala nijednu zamjenjuje nacrtanu pozadinu s logotipom.

Ogromnu kolekciju sjajnih pažljivo odabranih pozadina možete pronaći u [dharmx/walls](https://github.com/dharmx/walls).

## Videopozadine

Pozadine mogu biti i videozapisi, a ne samo nepomične slike. Ubacite datoteku `mp4`, `m4v`, `mov`, `webm`, `mkv` ili `avi` u istu mapu i pojavit će se uz slike.

Videozapise reproducira OWE pogon za pozadine. On dekodira videozapis jednom za sve monitore, reproducira njegov zvuk preko zadanog audioizlaza i zaustavlja reprodukciju kad god ga ništa ne može vidjeti. Videopozadina i dalje troši daleko više energije od nepomične.

Zaključani zaslon prikazuje nepomični kadar videopozadine, na isti način na koji prikazuje nepomični kadar animiranog GIF-a.

## Uvodi i petlje

Tema nepomičnoj pozadini može dati dvije vrste pratećeg videozapisa. Nijedna se ne prikazuje u biraču pozadina.

| | Uvod | Petlja |
| --- | --- | --- |
| Što je to | Kratki videozapis koji se reproducira jednom, a zatim se vraća na nepomičnu sliku | Tiha verzija iste slike koja se neprestano kreće, prikazana umjesto nepomične slike |
| Datoteka za `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Kada se reproducira | Pri pokretanju sustava, pri prelasku na temu s odabranom tom pozadinom i pri odabiru te pozadine. Ne pri osvježavanju teme. | Cijelo vrijeme, nakon uvoda ako ga ima. Na bateriji se umjesto toga prikazuje nepomična slika, a petlja se vraća čim priključite napajanje. |

Odabir _Appearance > Animations Off_ isključuje i uvode i petlje, a Omarchy to prema zadanim postavkama radi u virtualnom stroju. Da biste isključili samo uvode, pokrenite `omarchy theme bg intro toggle`.
