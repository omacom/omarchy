# Skrifttyper

Omarchy bruger JetBrainsMono Nerd Font som både terminal- og systemskrifttype som standard, undtagen på en installation på forenklet kinesisk, som starter med Maple Mono CN (se nedenfor).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Du kan ændre dette via menuen _Udseende > Skrifttype_ i Omarchy-menuen (`Super + Space`). Det indstiller monospace-skrifttypen overalt: terminalen, bjælken og alt andet, der beder om den.

Du kan installere andre populære programmeringsskrifttyper via _Installér > Stil > Skrifttype_ i Omarchy-menuen: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka og Maple Mono CN er alle ét klik væk, i deres Nerd Font-versioner, så glyfferne i bjælken og terminalen bliver ved med at virke. At installere én skifter også hele systemet til den, og du kan skifte tilbage når som helst under _Udseende > Skrifttype_.

## Kinesisk, japansk og koreansk

Kinesisk, japansk og koreansk deler mange tegn, men tegner nogle af dem forskelligt, så det samme tegn ser rigtigt ud for én læser og fremmed for en anden. At vælge et af disse sprog under _Opsætning > Region > Sprog_, eller dets inputmetode, indstiller de matchende former. For selv at vælge dem skal du køre `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan) eller `hk` (Hong Kong) i en terminal; `omarchy font cjk default` går tilbage til systemets valg, som er japanske former. Tekst, som en webside eller et dokument markerer med sit eget sprog, og hele skrivebordet, mens det er på et af disse sprog, beholder det pågældende sprogs former.

Til en terminal, der viser kinesisk, tegner Maple Mono CN selv Han-tegn, hvert præcis to celler bredt, i samme stil som dens latinske bogstaver og ikoner. Omarchy installeret på forenklet kinesisk starter med den; at skifte sprog senere ændrer ikke skrifttypen. Fordi den selv tegner Han, i fastlandskinas former, når indstillingen for former ovenfor og det sprog, en side eller et dokument mærker sin tekst med, kun fallback-skrifttyperne: hvor Maple Mono er monospace-skrifttypen, tegnes Han i monospace-tekst på dens måde.
