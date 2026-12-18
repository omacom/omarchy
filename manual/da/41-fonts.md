# Skrifttyper

Omarchy bruger én monospace-skrifttype til alt: terminalen, topbjælken og alt andet, der beder om en. Lige fra start er det JetBrainsMono Nerd Font, undtagen på en installation med forenklet kinesisk, som starter med Maple Mono CN (se nedenfor).

![Neovim, der viser Ruby-kode i JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Skift den under _Appearance > Font_ i Omarchy-menuen (`Super + Space`).

Installér andre populære programmeringsskrifttyper via _Install > Style > Font_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka og Maple Mono CN er alle ét klik væk. De leveres i deres Nerd Font-versioner, som tilføjer de ikonglyffer, topbjælken og terminalen er afhængige af. Når du installerer én, skifter hele systemet også til den, og du kan til enhver tid skifte tilbage under _Appearance > Font_.

## Kinesisk, japansk og koreansk

Kinesisk, japansk og koreansk deler mange tegn, men tegner nogle af dem forskelligt, så det samme tegn ser rigtigt ud for én læser og fremmed for en anden. Når du vælger et af disse sprog under _Setup > Region > Language_ eller dets inputmetode, indstilles de matchende former for dig.

For selv at vælge dem skal du køre `omarchy font cjk` i en terminal med ét af disse:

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

Maple Mono CN tegner altid Han-tegn i Fastlandskinas former. Så uanset hvor den er din monospace-skrifttype, ser monospace-Han-tekst ud på dens måde, og hverken formindstillingen ovenfor eller en sides eget sprogmærke ændrer på det. De når kun ud til de andre skrifttyper.
