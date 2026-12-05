# Terminal

[Foot](https://codeberg.org/dnkl/foot) er standardterminalen for Omarchy. Den er rask, lettvektig og kompatibel med selv gamle datamaskiner. Den støtter imidlertid ikke faner eller delinger innebygd.

Hvis du bruker Tmux, gjør det kanskje ikke noe, men hvis ikke, støtter vi også fullt ut _Alacritty_, _Ghostty_ og _Kitty_ som alternativer. Velg det du foretrekker under _Install > Terminal_ i Omarchy-menyen.

Du starter en ny terminal med `Super + Return`. (Denne tastebindingen peker automatisk til den terminalen du har installert via _Install > Terminal_, og du kan bytte mellom installerte terminaler under _Setup > Defaults > Terminal_.)

## Tmux

Tmux gir et konsistent, programmerbart grensesnitt for ruter, vinduer (også kjent som faner) og økter som kan gjenopptas, uansett hvilken terminal du bruker. Det fungerer til og med på eksterne verter, så når du SSH-er inn på en server, kan du bruke samme fremgangsmåte.

`Super + Alt + Return` åpner Tmux i en ny terminal. Første gang starter den en økt som heter Work; fordi Tmux er en vedvarende prosess, avsluttes den ikke når du lukker den terminalen, og samme hurtigtast sender deg rett tilbake til den. Trykk `Ctrl + Space` (kalles prefiks-tasten) og deretter `s` for å se alle de aktive øktene dine.

Omarchy leveres med en ergonomisk optimalisert Tmux-konfigurasjon, som har mange tastebindinger å lære seg, så ha [jukselappen for hånden](07-hotkeys.md#tmux).

## Funksjoner for Tmux-oppsett

Fordi Tmux er programmerbar, kan vi bruke funksjoner til å lage oppsett. Omarchy leveres med fire forskjellige funksjoner for vanlige oppsett for utviklere.

`tdl [agent]` starter et tredelt, IDE-lignende grensesnitt med editoren din til venstre, den AI-agenten du velger til høyre (som `c` for opencode eller `cx` for Claude eller `codex` for OpenAI), og deretter en terminal nederst. Editoren er det `$EDITOR` peker til, så velg Neovim (eller en annen terminaleditor) under _Setup > Defaults > Editor_ først; Plain, som er standard på nye installasjoner, åpnes i sitt eget vindu i stedet for i ruten.

Så `tdl c` ville startet dette (eller bare `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

Du kan også starte en andre agent med `tdl c cx` (opencode + claude) (eller bare `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

Det finnes også `tds`, som starter en firedelt firkant med Neovim øverst til venstre, en diff-overvåker som oppdateres direkte øverst til høyre, en terminal nederst til venstre og opencode nederst til høyre. Den trenger Hunk fra _Install > CLI_ og OpenCode fra _Install > AI > CLI_.

Du kan også starte denne oppsettkonfigurasjonen for hver undermappe i den gjeldende mappen med `tdlm [agent]`, og deretter navigere med `alt + 1/2/3/4/5/...`:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Til slutt kan du starte en sverm av agenter med `tsl [panes] [command]`. Så `tsl 4 c` vil gi deg et firedelt rutenett med opencode-agenter:

 ![tmux-tsl](images/tmux-tsl.webp)
