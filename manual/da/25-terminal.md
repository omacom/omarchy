# Terminal

Terminalen er der, hvor du skriver kommandoer, og i Omarchy kommer du til at bruge den meget. Du starter en ny med `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) er standardterminalen til Omarchy. Den er hurtig, let og kompatibel med selv gamle computere. Den understøtter dog ikke indbyggede faner eller opdelinger.

Hvis du bruger [Tmux](#tmux), gør det dig måske ikke noget, men hvis ikke, understøtter Omarchy også fuldt ud _Alacritty_, _Ghostty_ og _Kitty_ som muligheder. Vælg din favorit under _Install > Terminal_ i Omarchy-menuen. `Super + Return` peger automatisk på den terminal, du har installeret på den måde, og du kan skifte mellem installerede terminaler under _Setup > Defaults > Terminal_.

## Tmux

Tmux opdeler én terminal i ruder og vinduer (også kaldet faner) og holder dem kørende i en session, efter du har lukket terminalen. Det fungerer på samme måde uanset din terminal, og endda på fjernværter, så når du SSH'er ind på en server, kan du bruge den samme fremgangsmåde.

`Super + Alt + Return` åbner Tmux i en frisk terminal. Første gang starter den en session ved navn Work. Lukker du den terminal, afslutter det ikke sessionen, og den samme genvejstast bringer dig direkte tilbage til den.

De fleste Tmux-genvejstaster starter med præfikstasten: tryk på `Ctrl + Space`, slip, og tryk så på den næste tast. Så `Ctrl + Space` og derefter `s` viser alle dine aktive sessioner.

Omarchy leveres med en ergonomisk optimeret Tmux-konfiguration, som har mange genvejstaster at lære, så hav [snydearket ved hånden](10-hotkeys.md#tmux) (`Super + Alt + K` viser det på skærmen).

## Tmux-layoutfunktioner

Fordi Tmux kan programmeres, kan én enkelt kommando bygge et helt layout. Omarchy leveres med fire funktioner til almindelige udviklerlayouts. Kør dem inde i en Tmux-session. Den korte liste findes i [shell-funktioner](28-shell-functions.md#dev-layouts).

`tdl [agent]` starter en tredelt IDE-lignende grænseflade med din editor til venstre, din valgte [AI-agent](32-ai.md) til højre (som `c` til opencode eller `cx` til Claude eller `codex` til OpenAI) og derefter en terminal nederst.

Editoren er den, som `$EDITOR` peger på, så vælg Neovim (eller en anden terminaleditor) under _Setup > Defaults > Editor_ først. Plain, standarden på nye installationer, åbner i sit eget vindue i stedet for i ruden.

Så `tdl c` ville starte dette (eller blot `ic`):

![tdl-layoutet: editor til venstre, en agent til højre og en terminal langs bunden](images/tmux-tdl.webp)

Du kan også starte en anden agent med `tdl c cx` (opencode + claude) (eller blot `icx`):

![tdl-layoutet med to agenter stablet til højre](images/tmux-tdl2.webp)

Der er også `tds`, som starter en firedelt firkant med Neovim øverst til venstre, en live diff-watcher øverst til højre, en terminal nederst til venstre og opencode nederst til højre. Den kræver Hunk fra _Install > CLI_ og OpenCode fra _Install > AI > CLI_.

Du kan også starte denne layoutkonfiguration for hver undermappe i den aktuelle mappe med `tdlm [agent]` og derefter navigere med `Alt + 1/2/3/4/5/...`:

![tdlm-layoutet med ét tmux-vindue pr. projektmappe](images/tmux-tdlm.webp)

Endelig kan du starte en sværm af agenter med `tsl [panes] [command]`. Så `tsl 4 c` giver dig et firedelt gitter af opencode-agenter:

![tsl-layoutet med fire agenter i et gitter](images/tmux-tsl.webp)
