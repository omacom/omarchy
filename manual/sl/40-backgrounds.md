# Ozadja

Vsaka tema prinaša svoj nabor ozadij. Pritisnite `Super + Ctrl + W`, da izberete med tistimi za svojo trenutno temo. Tema, ki nima lastnih ozadij, dobi eno, narisano iz njenih barv: logotip Omarchy v poudarni barvi teme na njeni barvi ozadja.

## Dodajanje lastnih

Dodatna ozadja se hranijo za vsako temo posebej, zato se ozadje, ki ga dodate, prikaže samo pri temi, ki ste ji ga dodali. Če ga želite dodati:

1. Pojdite na _Videz > Ozadje > Namesti_ v meniju Omarchy (`Super + Space`). Odpre se mapa, v kateri so shranjena ozadja za vašo trenutno temo.
2. Pritisnite `Super + Shift + F`, da zaženete drug upravitelj datotek, poiščite svoje ozadje in ga kopirajte sem.
3. Pritisnite `Super + Ctrl + W` in vključeno bo med možnosti.

Če dodate svoje ozadje temi, ki prej ni imela nobenega, to zamenja narisano ozadje z logotipom.

Ogromno zbirko kul skrbno izbranih ozadij najdete v [dharmx/walls](https://github.com/dharmx/walls).

## Videoozadja

Ozadja so lahko tudi videoposnetki, ne le mirujoče slike. Odložite datoteko `mp4`, `m4v`, `mov`, `webm`, `mkv` ali `avi` v isto mapo in pojavila se bo poleg slik.

Videoposnetke predvaja pogon za ozadja OWE. Videoposnetek dekodira enkrat za vse monitorje, njegov zvok predvaja prek privzetega zvočnega izhoda in ustavi predvajanje, kadar ga nič ne more videti. Videoozadje še vedno porabi precej več energije kot mirujoče ozadje.

Zaklenjeni zaslon prikaže mirujoč kader videoozadja, enako kot prikaže mirujoč kader animiranega GIF-a.

## Uvodni videoposnetki in zanke

Tema lahko mirujočemu ozadju doda dve vrsti spremljevalnih videoposnetkov. Nobeden se ne prikaže v izbirniku ozadij.

| | Uvod | Zanka |
| --- | --- | --- |
| Kaj je to | Kratek videoposnetek, ki se predvaja enkrat, nato se vrne na mirujočo sliko | Umirjena različica iste slike, ki se nenehno premika in je prikazana namesto mirujoče slike |
| Datoteka za `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Kdaj se predvaja | Ob zagonu, ob preklopu na temo z izbranim tem ozadjem in ob izbiri tega ozadja. Ne ob osvežitvi teme. | Ves čas, po uvodnem videoposnetku, če obstaja. Na bateriji je namesto tega prikazana mirujoča slika, zanka pa se vrne, ko priklopite napajanje. |

Izbira _Videz > Izklop animacij_ izklopi tako uvodne videoposnetke kot zanke, Omarchy pa to privzeto stori v navideznem stroju. Če želite izklopiti samo uvodne videoposnetke, zaženite `omarchy theme bg intro toggle`.
