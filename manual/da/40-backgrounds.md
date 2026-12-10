# Baggrunde

Hvert tema leveres med sit eget sæt af baggrunde. Tryk på `Super + Ctrl + W` for at vælge mellem dem til dit nuværende tema. Et tema uden nogen baggrunde selv får én tegnet ud fra sine farver: Omarchy-logoet i temaets accentfarve på dets baggrundsfarve.

## Tilføj dine egne

Ekstra baggrunde gemmes pr. tema, så en, du tilføjer, kun dukker op sammen med det tema, du tilføjede den til. Sådan tilføjer du en:

1. Gå til _Install > Style > Background_ i Omarchy-menuen (`Super + Space`). Det åbner mappen, hvor baggrundene til dit nuværende tema er gemt.
2. Tryk på `Super + Shift + F` for at starte en anden filhåndtering, find din baggrund, og kopiér den over.
3. Tryk på `Super + Ctrl + W`, så er den med blandt valgmulighederne.

Hvis du tilføjer din egen til et tema, der ingen havde, erstatter den den tegnede logobaggrund.

Du kan finde en kæmpe samling af fede, håndplukkede baggrunde i [dharmx/walls](https://github.com/dharmx/walls).

## Videobaggrunde

Baggrunde kan være videoer såvel som stillbilleder. Læg en `mp4`-, `m4v`-, `mov`-, `webm`-, `mkv`- eller `avi`-fil i den samme mappe, så dukker den op sammen med billederne.

Videoer afspilles af OWE wallpaper engine. Den afkoder videoen én gang til alle skærme, afspiller dens lyd gennem standardlydudgangen og stopper afspilningen, når intet kan se den. En videobaggrund koster stadig langt mere strøm end en stillbilledebaggrund.

Låseskærmen viser et stillbillede af en videobaggrund, på samme måde som den viser et stillbillede af en animeret GIF.

## Introer og loops

Et tema kan give en stillbilledebaggrund to slags ledsagevideoer. Ingen af dem dukker op i baggrundsvælgeren.

| | Intro | Loop |
| --- | --- | --- |
| Hvad det er | En kort video, der afspilles én gang og derefter vender tilbage til stillbilledet | En stille version af det samme billede, der bliver ved med at bevæge sig, vist i stillbilledets sted |
| Fil til `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Hvornår den afspilles | Ved opstart, når der skiftes til et tema med den baggrund valgt, og når den baggrund vælges. Ikke ved opdatering af et tema. | Hele tiden, efter introen, hvis der er en. På batteri vises stillbilledet i stedet, og loopet kommer tilbage, når du sætter strøm til. |

Hvis du vælger _Appearance > Animations Off_, slås både introer og loops fra, og Omarchy gør dette som standard i en VM. For kun at slå introerne fra skal du køre `omarchy theme bg intro toggle`.
