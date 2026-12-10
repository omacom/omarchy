# Achtergronden

Elk thema wordt geleverd met zijn eigen set achtergronden. Druk op `Super + Ctrl + W` om te kiezen tussen de achtergronden voor je huidige thema. Een thema zonder eigen achtergronden krijgt er een die uit zijn kleuren wordt getekend: het Omarchy-logo in de accentkleur van het thema op zijn achtergrondkleur.

## Je eigen toevoegen

Extra achtergronden worden per thema bewaard, dus een achtergrond die je toevoegt, verschijnt alleen bij het thema waaraan je hem hebt toegevoegd. Om er een toe te voegen:

1. Ga naar _Installeren > Stijl > Achtergrond_ in het Omarchy-menu (`Super + Space`). Dat opent de map waarin de achtergronden voor je huidige thema zijn opgeslagen.
2. Druk op `Super + Shift + F` om een andere bestandsbeheerder te starten, zoek je achtergrond en kopieer hem erheen.
3. Druk op `Super + Ctrl + W`, en hij staat tussen de keuzes.

Als je je eigen achtergrond toevoegt aan een thema dat er geen had, vervangt dat de getekende logo-achtergrond.

Je vindt een enorme verzameling coole, zorgvuldig samengestelde achtergronden in [dharmx/walls](https://github.com/dharmx/walls).

## Videoachtergronden

Achtergronden kunnen zowel video's als stilstaande beelden zijn. Zet een `mp4`-, `m4v`-, `mov`-, `webm`-, `mkv`- of `avi`-bestand in dezelfde map en het verschijnt naast de afbeeldingen.

Video's worden afgespeeld door de OWE-wallpaper-engine. Die decodeert de video één keer voor alle monitoren, speelt het geluid af via de standaard audio-uitvoer en stopt met afspelen zodra niets hem kan zien. Een video-wallpaper kost nog steeds veel meer stroom dan een stilstaande.

Het vergrendelscherm toont een stilstaand frame van een videoachtergrond, op dezelfde manier als het een stilstaand frame van een geanimeerde GIF toont.

## Intro's en loops

Een thema kan een stilstaande achtergrond twee soorten bijbehorende video geven. Geen van beide verschijnt in de achtergrondkiezer.

| | Intro | Loop |
| --- | --- | --- |
| Wat het is | Een korte video die één keer speelt en dan terugkeert naar het stilstaande beeld | Een rustige versie van dezelfde afbeelding die blijft bewegen, weergegeven in plaats van het stilstaande beeld |
| Bestand voor `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Wanneer het speelt | Bij het opstarten, bij het overschakelen naar een thema met die achtergrond geselecteerd en bij het kiezen van die achtergrond. Niet bij het vernieuwen van een thema. | Altijd, na de intro als die er is. Op batterij wordt in plaats daarvan het stilstaande beeld getoond, en de loop komt terug zodra je de stekker erin steekt. |

Kiezen voor _Uiterlijk > Animaties uit_ schakelt zowel intro's als loops uit, en Omarchy doet dit standaard in een virtuele machine. Om alleen de intro's uit te schakelen, voer je `omarchy theme bg intro toggle` uit.
