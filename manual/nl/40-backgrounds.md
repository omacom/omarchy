# Achtergronden

Elk thema wordt geleverd met zijn eigen set achtergronden. Druk op `Super + Ctrl + W` om te kiezen uit de achtergronden voor je huidige thema. Een thema zonder eigen achtergronden krijgt er een die uit zijn kleuren is getekend: het Omarchy-logo in de accentkleur van het thema op de achtergrondkleur ervan.

## Je eigen achtergronden toevoegen

Extra achtergronden worden per thema bewaard, dus een achtergrond die je toevoegt, verschijnt alleen bij het thema waaraan je hem hebt toegevoegd. Zo voeg je er een toe:

1. Ga naar _Uiterlijk > Achtergrond > Installeren_ in het Omarchy-menu (`Super + Space`). Dat opent de map waarin de achtergronden voor je huidige thema zijn opgeslagen.
2. Druk op `Super + Shift + F` om een andere bestandsbeheerder te starten, zoek je achtergrond en kopieer hem hiernaartoe.
3. Druk op `Super + Ctrl + W`, en hij staat tussen de keuzes.

Je eigen achtergrond toevoegen aan een thema dat er geen had, vervangt de getekende logo-achtergrond.

Je vindt een enorme verzameling gave, zorgvuldig samengestelde achtergronden in [dharmx/walls](https://github.com/dharmx/walls).

## Videoachtergronden

Achtergronden kunnen zowel video's als stilstaande beelden zijn. Plaats een `mp4`-, `m4v`-, `mov`-, `webm`-, `mkv`- of `avi`-bestand in dezelfde map en het verschijnt naast de afbeeldingen.

Video's worden afgespeeld door de OWE wallpaper engine. Die decodeert de video één keer voor alle monitoren, speelt het geluid af via de standaard audio-uitvoer en stopt met afspelen zodra niets hem kan zien. Een videoachtergrond kost nog altijd veel meer stroom dan een stilstaande.

Het vergrendelscherm toont een stilstaand frame van een videoachtergrond, op dezelfde manier als het een stilstaand frame van een geanimeerde GIF toont.

## Intro's en loops

Een thema kan een stilstaande achtergrond twee soorten begeleidende video geven. Geen van beide verschijnt in de achtergrondkiezer.

| | Intro | Loop |
| --- | --- | --- |
| Wat het is | Een korte video die één keer afspeelt en daarna terugkeert naar het stilstaande beeld | Een rustige versie van dezelfde afbeelding die blijft bewegen, getoond in plaats van het stilstaande beeld |
| Bestand voor `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Wanneer hij afspeelt | Bij het opstarten, wanneer je overschakelt naar een thema met die achtergrond geselecteerd, en wanneer je die achtergrond kiest. Niet wanneer je een thema vernieuwt. | Altijd, na de intro als die er is. Op batterij wordt in plaats daarvan het stilstaande beeld getoond, en de loop komt terug zodra je de stekker insteekt. |

_Uiterlijk > Animaties uit_ kiezen schakelt zowel intro's als loops uit, en Omarchy doet dit standaard in een virtuele machine. Om alleen de intro's uit te schakelen, voer je `omarchy theme bg intro toggle` uit.
