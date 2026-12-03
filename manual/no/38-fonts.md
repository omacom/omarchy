# Skrifter

Omarchy bruker JetBrainsMono Nerd Font som både terminal- og systemskrift som standard, unntatt ved en installasjon med forenklet kinesisk, som starter med Maple Mono CN (se nedenfor).

 ![fonts-jetbrainsmono](images/fonts-jetbrainsmono.webp)

Du kan endre dette via menyen _Utseende > Skrift_ i Omarchy-menyen (`Super + Space`). Det setter monospace-skriften overalt: i terminalen, linjen og alt annet som ber om den.

Du kan installere andre populære programmeringsskrifter via _Installer > Stil > Skrift_ i Omarchy-menyen: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka og Maple Mono CN er alle bare ett klikk unna, i sine Nerd Font-versjoner slik at glyfene i linjen og terminalen fortsetter å fungere. Å installere én av dem bytter også hele systemet til den, og du kan bytte tilbake når som helst under _Utseende > Skrift_.

## Kinesisk, japansk og koreansk

Kinesisk, japansk og koreansk deler mange tegn, men tegner noen av dem forskjellig, så det samme tegnet ser riktig ut for én leser og fremmed ut for en annen. Å velge ett av disse språkene under _Oppsett > Region > Språk_, eller inndatametoden for det, setter de samsvarende formene. For å velge dem selv, kjør `omarchy font cjk jp`, `kr`, `sc`, `tc` (Taiwan) eller `hk` (Hong Kong) i en terminal; `omarchy font cjk default` går tilbake til systemets valg, som er japanske former. Tekst som en nettside eller et dokument merker med sitt eget språk, og hele skrivebordet mens det er på ett av disse språkene, beholder formene til det språket.

For en terminal som viser kinesisk, tegner Maple Mono CN Han-tegnene selv, hvert av dem nøyaktig to celler bredt, i samme stil som de latinske bokstavene og ikonene dens. Omarchy installert med forenklet kinesisk starter med den; å bytte språk senere endrer ikke skriften. Fordi den tegner Han selv, i Fastlands-Kinas former, rekker forminnstillingen ovenfor, og språket en side eller et dokument merker teksten sin med, bare til reserveskriftene: uansett hvor Maple Mono er monospace-skriften, tegnes Han i monospace-tekst på dens måte.
