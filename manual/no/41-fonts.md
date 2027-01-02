# Skrifter

Omarchy bruker én monospace-skrift til alt: terminalen, topplinjen og alt annet som ber om en. Rett ut av esken er det JetBrainsMono Nerd Font, unntatt på en installasjon på forenklet kinesisk, som starter med Maple Mono CN (se nedenfor).

![Neovim som viser Ruby-kode i JetBrainsMono Nerd Font](images/fonts-jetbrainsmono.webp)

Endre den under _Utseende > Skrift_ i Omarchy-menyen (`Super + Space`).

Listen har også andre populære programmeringsskrifter: Cascadia Mono (som CaskaydiaMono), Meslo LG Mono, Fira Code, Victor Mono, Bitstream Vera Mono (som BitstromWera), Iosevka og Maple Mono CN. Velg en du ikke har ennå, så laster Omarchy den ned før den bytter til den. De kommer i Nerd Font-versjonene sine, som legger til ikonglyfene topplinjen og terminalen er avhengige av.

## Kinesisk, japansk og koreansk

Kinesisk, japansk og koreansk deler mange tegn, men tegner noen av dem forskjellig, så det samme tegnet ser riktig ut for én leser og fremmed ut for en annen. Når du velger ett av disse språkene under _Oppsett > Region > Språk_, eller inndatametoden for det, settes de matchende formene for deg.

For å velge dem selv kjører du `omarchy font cjk` i en terminal med ett av disse:

| Argument | Former |
| --- | --- |
| `jp` | Japansk |
| `kr` | Koreansk |
| `sc` | Forenklet kinesisk |
| `tc` | Tradisjonell kinesisk (Taiwan) |
| `hk` | Tradisjonell kinesisk (Hongkong) |
| `default` | Systemets valg, som er japanske former |

To ting beholder sine egne former uansett hva du setter: tekst som en nettside eller et dokument markerer med sitt eget språk, og hele skrivebordet mens språket dets er ett av disse tre.

Bruk Maple Mono CN i en terminal som viser kinesisk. Den tegner Han-tegn selv, hvert nøyaktig to celler bredt, i samme stil som de latinske bokstavene og ikonene sine. Omarchy installert på forenklet kinesisk starter med den, og å bytte språk senere endrer ikke skriften.

Maple Mono CN tegner alltid Han-tegn i fastlands-Kinas former. Så uansett hvor den er monospace-skriften din, ser monospace-Han-tekst ut på dens måte, og verken forminnstillingen ovenfor eller en sides egen språktagg endrer det. De når bare de andre skriftene.
