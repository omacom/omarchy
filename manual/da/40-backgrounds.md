# Baggrunde

Hvert tema leveres med sit eget sæt baggrunde. Tryk på `Super + Ctrl + W` for at vælge mellem dem til dit nuværende tema. Et tema uden sine egne baggrunde får én tegnet ud fra dets farver: Omarchy-logoet i temaets accentfarve på dets baggrundsfarve.

## Tilføj dine egne

Ekstra baggrunde opbevares pr. tema, så en, du tilføjer, kun vises sammen med det tema, du tilføjede den til. Sådan tilføjer du en:

1. Gå til _Udseende > Baggrund > Installér_ i Omarchy-menuen (`Super + Space`). Det åbner mappen, hvor baggrundene til dit nuværende tema er gemt.
2. Tryk på `Super + Shift + F` for at starte en anden filhåndtering, find din baggrund, og kopiér den over.
3. Tryk på `Super + Ctrl + W`, så er den med blandt valgmulighederne.

Hvis du tilføjer din egen til et tema, der ikke havde nogen, erstatter den den tegnede logobaggrund.

Du kan finde en kæmpe samling af fede, nøje udvalgte baggrunde i [dharmx/walls](https://github.com/dharmx/walls).

## Videobaggrunde

Baggrunde kan være videoer såvel som stillbilleder. Smid en `mp4`-, `m4v`-, `mov`-, `webm`-, `mkv`- eller `avi`-fil i samme mappe, så vises den sammen med billederne.

Videoer afspilles af OWE-baggrundsmotoren. Den afkoder videoen én gang til alle skærme, afspiller dens lyd gennem standardlydudgangen og stopper afspilningen, når intet kan se den. En videobaggrund bruger stadig langt mere strøm end en stillbaggrund.

Låseskærmen viser et stillbillede af en videobaggrund på samme måde, som den viser et stillbillede af en animeret GIF.

## Introer og loops

Et tema kan give en stillbaggrund to slags ledsagende videoer. Ingen af dem vises i baggrundsvælgeren.

| | Intro | Loop |
| --- | --- | --- |
| Hvad det er | En kort video, der afspilles én gang og derefter vender tilbage til stillbilledet | En rolig version af samme billede, der bliver ved med at bevæge sig og vises i stillbilledets sted |
| Fil til `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Hvornår den afspilles | Ved opstart, når du skifter til et tema med den baggrund valgt, og når du vælger den baggrund. Ikke når du genopfrisker et tema. | Hele tiden, efter introen, hvis der er en. På batteri vises stillbilledet i stedet, og loopet vender tilbage, når du sætter strøm til. |

Valget af _Udseende > Animationer fra_ slår både introer og loops fra, og Omarchy gør dette som standard i en virtuel maskine. For kun at slå introerne fra skal du køre `omarchy theme bg intro toggle`.
