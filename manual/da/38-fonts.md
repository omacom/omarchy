# Skrifttyper

Omarchy bruger JetBrainsMono Nerd Font som både terminal- og systemskrifttype som standard, undtagen på en installation til det kinesiske fastland (`cn`-regionen), som starter med Maple Mono CN (se nedenfor).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Du kan ændre dette via menuen _Udseende > Skrifttype_ i Omarchy-menuen (`Super + Space`). Det indstiller monospace-skrifttypen overalt: terminalen, bjælken og alt andet, der beder om den.

Du kan installere andre populære programmeringsskrifttyper via _Installer > Stil > Skrifttype_ i Omarchy-menuen: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka og Maple Mono CN er alle ét klik væk, i deres Nerd Font-versioner, så glyfferne i bjælken og terminalen bliver ved med at virke. Når du installerer en, skifter hele systemet også til den, og du kan skifte tilbage når som helst under _Udseende > Skrifttype_.

## Kinesisk, japansk og koreansk

Kinesisk, japansk og koreansk deler mange tegn, men tegner nogle af dem forskelligt, så det samme tegn ser rigtigt ud for én læser og fremmed ud for en anden. Hvis du vælger et af disse sprog under _Opsætning > Region > Sprog_ eller dets inputmetode, indstilles de matchende former. For selv at vælge dem skal du køre `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan) eller `hk` (Hong Kong) i en terminal; `omarchy font cjk default` vender tilbage til systemets valg, som er japanske former. Tekst, som en webside eller et dokument markerer med sit eget sprog, og hele skrivebordet, mens det er på et af disse sprog, beholder det pågældende sprogs former.

Til en terminal, der viser kinesisk, tegner Maple Mono CN selv Han-tegn, hvert præcis to celler bredt, i samme stil som dens latinske bogstaver og ikoner. En installation til det kinesiske fastland starter med den. Fordi den selv tegner Han, i det kinesiske fastlands former, når indstillingen for former ovenfor og det sprog, en side eller et dokument tagger sin tekst med, kun fallback-skrifttyperne: Overalt hvor Maple Mono er monospace-skrifttypen, bliver Han i monospace-tekst tegnet på dens måde.
