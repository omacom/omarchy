# Terminal

Terminalen er der du skriver kommandoer, og i Omarchy kommer du til å bruke den mye. Du starter en ny med `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) er standardterminalen for Omarchy. Den er rask, lett og kompatibel selv med gamle datamaskiner. Den støtter imidlertid ikke innebygde faner eller delinger.

Hvis du bruker [Tmux](#tmux), bryr du deg kanskje ikke om det, men hvis ikke, støtter Omarchy også fullt ut _Alacritty_, _Ghostty_ og _Kitty_ som alternativer. Velg det du foretrekker under _Install > Terminal_ i Omarchy-menyen. `Super + Return` peker automatisk til den terminalen du har installert på den måten, og du kan bytte mellom installerte terminaler under _Setup > Defaults > Terminal_.

## Tmux

Tmux deler én terminal opp i ruter og vinduer (også kjent som faner), og holder dem kjørende i en økt etter at du har lukket terminalen. Det fungerer på samme måte uansett hvilken terminal du bruker, og til og med på eksterne verter, så når du kobler til en server med SSH, kan du bruke samme fremgangsmåte.

`Super + Alt + Return` åpner Tmux i en fersk terminal. Første gangen starter den en økt som heter Work. Å lukke den terminalen avslutter ikke økten, og samme hurtigtast tar deg rett tilbake til den.

De fleste hurtigtastene i Tmux starter med prefiks-tasten: trykk `Ctrl + Space`, slipp, og trykk deretter på neste tast. Så `Ctrl + Space` og deretter `s` viser alle de aktive øktene dine.

Omarchy leveres med en ergonomisk optimalisert Tmux-konfigurasjon, som har mange hurtigtaster å lære seg, så ha [juksearket for hånden](10-hotkeys.md#tmux) (`Super + Alt + K` viser det på skjermen).

## Oppsettsfunksjoner for Tmux

Fordi Tmux kan programmeres, kan én enkelt kommando bygge et helt oppsett. Omarchy leveres med fire funksjoner for vanlige utvikleroppsett. Kjør dem inne i en Tmux-økt. Den korte listen finner du i [shell-funksjoner](28-shell-functions.md#dev-layouts).

`tdl [agent]` starter et tredelt, IDE-lignende grensesnitt med editoren din til venstre, den [AI-agenten](32-ai.md) du har valgt til høyre (som `c` for opencode eller `cx` for Claude eller `codex` for OpenAI), og deretter en terminal nederst.

Editoren er det `$EDITOR` peker på, så velg Neovim (eller en annen terminaleditor) under _Setup > Defaults > Editor_ først. Plain, som er standard på nye installasjoner, åpnes i sitt eget vindu i stedet for i ruten.

Så `tdl c` starter dette (eller bare `ic`):

![tdl-oppsettet: editor til venstre, en agent til høyre og en terminal langs bunnen](images/tmux-tdl.webp)

Du kan også starte en andre agent med `tdl c cx` (opencode + claude) (eller bare `icx`):

![tdl-oppsettet med to agenter stablet til høyre](images/tmux-tdl2.webp)

Det finnes også `tds`, som starter en firedelt firkant med Neovim øverst til venstre, en sanntids diff-visning øverst til høyre, en terminal nederst til venstre og opencode nederst til høyre. Den krever Hunk fra _Install > CLI_ og OpenCode fra _Install > AI > CLI_.

Du kan også starte denne oppsettskonfigurasjonen for hver undermappe i gjeldende mappe med `tdlm [agent]`, og deretter navigere med `Alt + 1/2/3/4/5/...`:

![tdlm-oppsettet med ett Tmux-vindu per prosjektmappe](images/tmux-tdlm.webp)

Til slutt kan du starte en sverm av agenter med `tsl [panes] [command]`. Så `tsl 4 c` gir deg et firedelt rutenett med opencode-agenter:

![tsl-oppsettet med fire agenter i et rutenett](images/tmux-tsl.webp)
