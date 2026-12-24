# Ozadja

Vsaka tema ima svoj nabor ozadij. Pritisnite `Super + Ctrl + W`, da izberete med ozadji za svojo trenutno temo. Tema brez lastnih ozadij dobi eno, sestavljeno iz njenih barv: logotip Omarchy v poudarni barvi teme na njeni barvi ozadja.

## Dodajanje lastnih

Dodatna ozadja se hranijo za vsako temo posebej, zato se ozadje, ki ga dodate, prikaže samo pri temi, ki ste ji ga dodali. Če želite dodati ozadje:

1. V meniju Omarchy (`Super + Space`) pojdite na _Install > Style > Background_. To odpre mapo, v kateri so shranjena ozadja za vašo trenutno temo.
2. Pritisnite `Super + Shift + F`, da odprete še en upravitelj datotek, poiščete svoje ozadje in ga prekopirate tja.
3. Pritisnite `Super + Ctrl + W` in vključeno bo med možnosti.

Če lastno ozadje dodate temi, ki ga prej ni imela, to nadomesti narisano ozadje z logotipom.

Ogromno zbirko odličnih, skrbno izbranih ozadij najdete v [dharmx/walls](https://github.com/dharmx/walls).

## Video ozadja

Ozadja so lahko videoposnetki in ne le slike. V isto mapo spustite datoteko `mp4`, `m4v`, `mov`, `webm`, `mkv` ali `avi` in prikazala se bo ob slikah.

Videoposnetke predvaja pogon za ozadja OWE. Video dekodira enkrat za vse monitorje, njegov zvok predvaja prek privzetega zvočnega izhoda in ustavi predvajanje, kadar ga ni mogoče videti. Video ozadje še vedno porabi precej več energije kot statično.

Zaklenjeni zaslon prikaže statično sličico video ozadja, tako kot prikaže statično sličico animiranega GIF-a.

## Uvodi in zanke

Tema lahko statičnemu ozadju doda dve vrsti spremljevalnega videoposnetka. Nobeden se ne prikaže v izbirniku ozadij.

| | Uvod | Zanka |
| --- | --- | --- |
| Kaj je to | Kratek videoposnetek, ki se predvaja enkrat, nato pa se vrne statična slika | Umirjena različica iste slike, ki se nenehno premika in je prikazana namesto statične slike |
| Datoteka za `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Kdaj se predvaja | Ob zagonu, ob preklopu na temo z izbranim tem ozadjem in ob izbiri tega ozadja. Ne ob osveževanju teme. | Ves čas, po uvodu, če ta obstaja. Pri napajanju iz baterije se namesto zanke prikaže statična slika, zanka pa se vrne, ko napravo priključite na napajanje. |

Z izbiro _Appearance > Animations Off_ izklopite tako uvode kot zanke, Omarchy pa to v virtualnem stroju naredi privzeto. Če želite izklopiti samo uvode, zaženite `omarchy theme bg intro toggle`.
