# Skrifttyper

Omarchy bruger én monospace-skrifttype til alt: terminalen, den øverste bjælke og alt andet, der beder om én. Fra start er det JetBrainsMono Nerd Font, undtagen på en installation på forenklet kinesisk, som starter med Maple Mono CN (se nedenfor).

![Neovim, der viser Ruby-kode i JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Skift den under _Udseende > Skrifttype_ i Omarchy-menuen (`Super + Space`).

Listen har også andre populære programmeringsskrifttyper: Cascadia Mono (som CaskaydiaMono), Meslo LG Mono, Fira Code, Victor Mono, Bitstream Vera Mono (som BitstromWera), Iosevka og Maple Mono CN. Vælg én, du ikke har endnu, og Omarchy downloader den, før den skifter til den. De kommer i deres Nerd Font-versioner, som tilføjer de ikonglyffer, den øverste bjælke og terminalen er afhængige af.

## Kinesisk, japansk og koreansk

Kinesisk, japansk og koreansk deler mange tegn, men tegner nogle af dem forskelligt, så det samme tegn ser rigtigt ud for én læser og fremmed ud for en anden. Hvis du vælger ét af disse sprog under _Opsætning > Region > Sprog_, eller dets inputmetode, indstilles de matchende former for dig.

For at vælge dem selv skal du køre `omarchy font cjk` i en terminal med ét af disse:

| Argument | Former |
| --- | --- |
| `jp` | Japansk |
| `kr` | Koreansk |
| `sc` | Forenklet kinesisk |
| `tc` | Traditionelt kinesisk (Taiwan) |
| `hk` | Traditionelt kinesisk (Hong Kong) |
| `default` | Systemets valg, som er japanske former |

To ting beholder deres egne former, uanset hvad du indstiller: tekst, som en webside eller et dokument markerer med sit eget sprog, og hele skrivebordet, mens dets sprog er ét af disse tre.

Til en terminal, der viser kinesisk, skal du bruge Maple Mono CN. Den tegner selv Han-tegn, hvert præcis to celler bredt, i samme stil som dens latinske bogstaver og ikoner. Omarchy installeret på forenklet kinesisk starter med den, og hvis du skifter sprog senere, ændrer det ikke skrifttypen.

Maple Mono CN tegner altid Han-tegn i fastlandskinas former. Så uanset hvor den er din monospace-skrifttype, ser monospace-Han-tekst ud på dens måde, og hverken formindstillingen ovenfor eller en sides eget sprogmærke ændrer det. De når kun de andre skrifttyper.
