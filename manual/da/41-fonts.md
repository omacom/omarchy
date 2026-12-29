# Skrifttyper

Omarchy bruger én monospace-skrifttype til alt: terminalen, den øverste bjælke og alt andet, der beder om en. Fra start er det JetBrainsMono Nerd Font, undtagen på en installation på forenklet kinesisk, som starter med Maple Mono CN (se nedenfor).

![Neovim, der viser Ruby-kode i JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Skift den under _Udseende > Skrifttype_ i Omarchy-menuen (`Super + Space`).

Installér andre populære programmeringsskrifttyper via _Udseende > Skrifttype > Installér_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka og Maple Mono CN er alle kun et klik væk. De leveres i deres Nerd Font-versioner, som tilføjer de ikonglyffer, den øverste bjælke og terminalen er afhængige af. Når du installerer en, skifter hele systemet også til den, og du kan til enhver tid skifte tilbage under _Udseende > Skrifttype_.

## Kinesisk, japansk og koreansk

Kinesisk, japansk og koreansk deler mange tegn, men tegner nogle af dem forskelligt, så det samme tegn ser rigtigt ud for én læser og fremmed ud for en anden. Hvis du vælger et af disse sprog under _Opsætning > Region > Sprog_, eller dets inputmetode, indstilles de matchende former for dig.

For selv at vælge dem skal du køre `omarchy font cjk` i en terminal med et af disse:

| Argument | Former |
| --- | --- |
| `jp` | Japansk |
| `kr` | Koreansk |
| `sc` | Forenklet kinesisk |
| `tc` | Traditionelt kinesisk (Taiwan) |
| `hk` | Traditionelt kinesisk (Hong Kong) |
| `default` | Systemets valg, som er japanske former |

To ting beholder deres egne former, uanset hvad du indstiller: tekst, som en webside eller et dokument markerer med sit eget sprog, og hele skrivebordet, mens dets sprog er et af disse tre.

Til en terminal, der viser kinesisk, skal du bruge Maple Mono CN. Den tegner selv Han-tegn, hvert præcis to celler bredt, i samme stil som dens latinske bogstaver og ikoner. Omarchy installeret på forenklet kinesisk starter med den, og hvis du skifter sprog senere, ændrer det ikke skrifttypen.

Maple Mono CN tegner altid Han-tegn i Fastlandskinas former. Så uanset hvor den er din monospace-skrifttype, ser monospace-Han-tekst ud på dens måde, og hverken indstillingen for former ovenfor eller en sides eget sprogtag ændrer på det. De når kun ud til de andre skrifttyper.
