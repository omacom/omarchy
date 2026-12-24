# Bakgrunner

Hvert tema leveres med sitt eget sett med bakgrunner. Trykk `Super + Ctrl + W` for å velge mellom dem som hører til det gjeldende temaet ditt. Et tema uten egne bakgrunner får én som er tegnet ut fra fargene sine: Omarchy-logoen i temaets aksentfarge på bakgrunnsfargen.

## Legge til dine egne

Ekstra bakgrunner lagres per tema, så en bakgrunn du legger til, vises bare sammen med temaet du la den til i. Slik legger du til en:

1. Gå til _Install > Style > Background_ i Omarchy-menyen (`Super + Space`). Det åpner mappen der bakgrunnene for det gjeldende temaet ditt er lagret.
2. Trykk `Super + Shift + F` for å starte en annen filbehandler, finn bakgrunnen din og kopier den over.
3. Trykk `Super + Ctrl + W`, så er den med blant valgene.

Hvis du legger til en egen bakgrunn i et tema som ikke hadde noen fra før, erstatter den den tegnede logobakgrunnen.

Du finner en enorm samling med kule, nøye utvalgte bakgrunner i [dharmx/walls](https://github.com/dharmx/walls).

## Videobakgrunner

Bakgrunner kan være videoer så vel som stillbilder. Legg en `mp4`-, `m4v`-, `mov`-, `webm`-, `mkv`- eller `avi`-fil i den samme mappen, så vises den sammen med bildene.

Videoer spilles av av OWE-motoren for bakgrunner. Den dekoder videoen én gang for alle skjermer, spiller av lyden gjennom standard lydutgang og stopper avspillingen når ingenting kan se den. En videobakgrunn bruker likevel langt mer strøm enn en bakgrunn med stillbilde.

Låseskjermen viser et stillbilde fra en videobakgrunn, på samme måte som den viser et stillbilde fra en animert GIF.

## Introer og looper

Et tema kan gi en bakgrunn med stillbilde to typer tilhørende video. Ingen av dem vises i bakgrunnsvelgeren.

| | Intro | Loop |
| --- | --- | --- |
| Hva det er | En kort video som spilles av én gang, og deretter går tilbake til stillbildet | En rolig versjon av det samme bildet som fortsetter å bevege seg, og som vises i stedet for stillbildet |
| Fil for `backgrounds/road.webp` | `backgrounds/intros/road.mp4` | `backgrounds/loops/road.mp4` |
| Når den spilles av | Ved oppstart, når du bytter til et tema der den bakgrunnen er valgt, og når du velger den bakgrunnen. Ikke når et tema lastes på nytt. | Hele tiden, etter introen hvis det finnes en. På batteri vises stillbildet i stedet, og loopen kommer tilbake så snart du kobler til strøm. |

Hvis du velger _Appearance > Animations Off_, slås både introer og looper av, og Omarchy gjør dette som standard i en virtuell maskin. For å slå av bare introene kjører du `omarchy theme bg intro toggle`.
