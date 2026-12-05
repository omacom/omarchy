# Terminal

[Foot](https://codeberg.org/dnkl/foot) er standardterminalen til Omarchy. Den er hurtig, let og kompatibel med selv gamle computere. Den understøtter dog ikke native faner eller opdelinger.

Hvis du bruger Tmux, gør det dig måske ikke noget, men hvis ikke, understøtter vi også fuldt ud _Alacritty_, _Ghostty_ og _Kitty_ som muligheder. Vælg din favorit under _Install > Terminal_ i Omarchy-menuen.

Du starter en ny terminal med `Super + Return`. (Denne tastebinding peger automatisk på den Terminal, du har installeret via _Install > Terminal_, og du kan skifte mellem installerede terminaler under _Setup > Defaults > Terminal_.)

## Tmux

Tmux giver en ensartet, programmerbar grænseflade til ruder, vinduer (aka faner) og sessioner, der kan genoptages, uanset din terminal. Den virker endda på eksterne værter, så når du SSH'er ind på en server, kan du bruge samme fremgangsmåde.

`Super + Alt + Return` åbner Tmux i en ny terminal. Første gang starter den en session ved navn Work; fordi Tmux er en vedvarende proces, afslutter det ikke sessionen at lukke den terminal, og samme genvejstast bringer dig direkte tilbage i den. Tryk på `Ctrl + Space` (kaldet prefix-tasten) og derefter `s` for at se alle dine aktive sessioner.

Omarchy leveres med en ergonomisk optimeret Tmux-konfiguration, som har en masse tastebindinger at lære, så hav [snydearket lige ved hånden](07-hotkeys.md#tmux).

## Tmux-layoutfunktioner

Fordi Tmux er programmerbar, kan vi bruge funktioner til at oprette layouts. Omarchy leveres med fire forskellige funktioner til almindelige udviklerlayouts.

`tdl [agent]` starter en tredelt IDE-lignende grænseflade med din editor til venstre, din valgte AI-agent til højre (som `c` til opencode eller `cx` til Claude eller `codex` til OpenAI) og derefter en terminal nederst. Editoren er det, `$EDITOR` peger på, så vælg Neovim (eller en anden terminaleditor) under _Setup > Defaults > Editor_ først; Plain, som er standard på nye installationer, åbner i sit eget vindue i stedet for i ruden.

Så `tdl c` ville starte dette (eller bare `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

Du kan også starte en anden agent med `tdl c cx` (opencode + claude) (eller bare `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

Der er også `tds`, som starter en firdelt firkant med Neovim øverst til venstre, en live diff-overvåger øverst til højre, en terminal nederst til venstre og opencode nederst til højre. Den kræver Hunk fra _Install > CLI_ og OpenCode fra _Install > AI > CLI_.

Du kan også starte denne layoutkonfiguration for hver undermappe i den aktuelle mappe med `tdlm [agent]` og derefter navigere med `alt + 1/2/3/4/5/...`:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Endelig kan du starte en sværm af agenter med `tsl [panes] [command]`. Så `tsl 4 c` giver dig et firdelt gitter af opencode-agenter:

 ![tmux-tsl](images/tmux-tsl.webp)
