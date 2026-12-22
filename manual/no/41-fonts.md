# Skrifter

Omarchy bruker én monospace-skrift til alt: terminalen, topplinjen og alt annet som ber om en. Rett ut av boksen er det JetBrainsMono Nerd Font, bortsett fra ved en installasjon på forenklet kinesisk, som starter med Maple Mono CN (se nedenfor).

![Neovim som viser Ruby-kode i JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Endre den under _Utseende > Skrift_ i Omarchy-menyen (`Super + Space`).

Installer andre populære programmeringsskrifter via _Installer > Stil > Skrift_: Cascadia Mono, Meslo LG Mono, Fira Code, Victor Code, Bitstream Vera Mono, Iosevka og Maple Mono CN er alle ett klikk unna. De kommer i sine Nerd Font-versjoner, som legger til ikonglyfene topplinjen og terminalen er avhengige av. Å installere en bytter også hele systemet til den, og du kan bytte tilbake når som helst under _Utseende > Skrift_.

## Kinesisk, japansk og koreansk

Kinesisk, japansk og koreansk deler mange tegn, men tegner noen av dem forskjellig, så det samme tegnet ser riktig ut for én leser og fremmed ut for en annen. Å velge ett av disse språkene under _Oppsett > Region > Språk_, eller inndatametoden for det, setter de matchende formene for deg.

For å velge dem selv kjører du `omarchy font cjk` i en terminal med ett av disse:

| Argument | Former |
| --- | --- |
| `jp` | Japansk |
| `kr` | Koreansk |
| `sc` | Forenklet kinesisk |
| `tc` | Tradisjonell kinesisk (Taiwan) |
| `hk` | Tradisjonell kinesisk (Hong Kong) |
| `default` | Systemets valg, som er japanske former |

To ting beholder sine egne former uansett hva du setter: tekst som en nettside eller et dokument markerer med sitt eget språk, og hele skrivebordet mens språket dets er ett av disse tre.

For en terminal som viser kinesisk, bruk Maple Mono CN. Den tegner Han-tegn selv, hvert nøyaktig to celler bredt, i samme stil som dens latinske bokstaver og ikoner. Omarchy installert på forenklet kinesisk starter med den, og å bytte språk senere endrer ikke skriften.

Maple Mono CN tegner alltid Han-tegn i fastlands-Kinas former. Så uansett hvor den er monospace-skriften din, ser monospace-Han-tekst ut på dens måte, og verken forminnstillingen ovenfor eller en sides eget språktagg endrer det. De når bare de andre skriftene.
