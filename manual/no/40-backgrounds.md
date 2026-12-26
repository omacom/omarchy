# Bakgrunner

Hvert tema leveres med sitt eget sett med bakgrunner. Trykk på `Super + Ctrl + W` for å velge mellom bakgrunnene for det gjeldende temaet ditt. Et tema uten egne bakgrunner får én som tegnes ut fra fargene i temaet: Omarchy-logoen i temaets aksentfarge på temaets bakgrunnsfarge.

## Legge til dine egne

Ekstra bakgrunner lagres per tema, så en bakgrunn du legger til, vises bare med temaet du la den til i. Slik legger du til en:

1. Gå til _Appearance > Background > Install_ i Omarchy-menyen (`Super + Space`). Da åpnes mappen der bakgrunnene for det gjeldende temaet ditt er lagret.
2. Trykk på `Super + Shift + F` for å starte en annen filbehandler, finn bakgrunnen din og kopier den over.
3. Trykk på `Super + Ctrl + W`, så er den med blant valgene.

Hvis du legger til en egen bakgrunn i et tema som ikke hadde noen fra før, erstatter den den tegnede logobakgrunnen.

Du finner en enorm samling med kule, nøye utvalgte bakgrunner i [dharmx/walls](https://github.com/dharmx/walls).

## Videobakgrunner

Bakgrunner kan være videoer så vel som stillbilder. Legg en `mp4`-, `m4v`-, `mov`-, `webm`-, `mkv`- eller `avi`-fil i den samme mappen, så vises den sammen med bildene.

Videoer spilles av av OWE-bakgrunnsmotoren. Den dekoder videoen én gang for alle skjermer, spiller av lyden gjennom standard lydutgang og stopper avspillingen når ingenting kan se den. En videobakgrunn bruker likevel langt mer strøm enn en stillbildebakgrunn.

Låseskjermen viser et stillbilde fra en videobakgrunn på samme måte som den viser et stillbilde fra en animert GIF.

## Introer og looper

Et tema kan gi en stillbildebakgrunn to typer følgevideo. Ingen av dem vises i bakgrunnsvelgeren.

| | Intro | Loop |
| --- | --- | --- |
| Hva det er | En kort video som spilles av én gang og deretter går tilbake til stillbildet | En rolig versjon av det samme bildet som fortsetter å bevege seg, og som vises i stedet for stillbildet |
| Fil for `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Når den spilles av | Ved oppstart, når du bytter til et tema med den bakgrunnen valgt, og når du velger den bakgrunnen. Ikke når du oppdaterer et tema. | Hele tiden, etter introen hvis det finnes en. På batteri vises stillbildet i stedet, og loopen kommer tilbake når du kobler til strøm igjen. |

Når du velger _Appearance > Animations Off_, slås både introer og looper av, og Omarchy gjør dette som standard i en VM. Hvis du bare vil slå av introene, kjører du `omarchy theme bg intro toggle`.
