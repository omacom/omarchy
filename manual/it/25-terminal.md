# Terminale

Il terminale è dove digiti i comandi, e in Omarchy lo userai moltissimo. Ne avvii uno nuovo usando `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) è il terminale predefinito per Omarchy. È veloce, leggero e compatibile anche con i computer vecchi. Non supporta, però, tab o split nativi.

Se usi [Tmux](#tmux), potrebbe non importarti, ma in caso contrario Omarchy supporta pienamente anche _Alacritty_, _Ghostty_ e _Kitty_ come opzioni. Scegli la tua preferenza sotto _Install > Terminal_ nel menu di Omarchy. `Super + Return` punterà automaticamente a qualsiasi terminale tu abbia installato in quel modo, e puoi passare da un terminale installato all'altro sotto _Setup > Defaults > Terminal_.

## Tmux

Tmux divide un terminale in pannelli e finestre (alias tab), e li mantiene in esecuzione in una sessione dopo che chiudi il terminale. Funziona allo stesso modo indipendentemente dal tuo terminale, e anche su host remoti, quindi quando ti colleghi via SSH a un server, puoi usare lo stesso approccio.

`Super + Alt + Return` apre Tmux in un terminale nuovo. La prima volta, avvia una sessione chiamata Work. Chiudere quel terminale non termina la sessione, e la stessa scorciatoia ti riporta dritto dentro.

La maggior parte delle scorciatoie di Tmux inizia con il tasto prefisso: premi `Ctrl + Space`, lascia andare, poi premi il tasto successivo. Quindi `Ctrl + Space` poi `s` mostra tutte le tue sessioni attive.

Omarchy include una configurazione di Tmux ottimizzata per l'ergonomia, che ha molte scorciatoie da imparare, quindi tieni [il foglio riassuntivo a portata di mano](10-hotkeys.md#tmux) (`Super + Alt + K` lo mostra sullo schermo).

## Funzioni di layout di Tmux

Poiché Tmux è programmabile, un singolo comando può creare un intero layout. Omarchy include quattro funzioni per i layout più comuni per gli sviluppatori. Eseguile dentro una sessione Tmux. L'elenco breve è nelle [funzioni shell](28-shell-functions.md#dev-layouts).

`tdl [agent]` avvia un'interfaccia divisa in tre parti stile IDE con il tuo editor a sinistra, l'[agente AI](32-ai.md) che hai scelto a destra (come `c` per opencode o `cx` per Claude o `codex` per OpenAI), e poi un terminale in basso.

L'editor è quello a cui punta `$EDITOR`, quindi prima scegli Neovim (o un altro editor da terminale) sotto _Setup > Defaults > Editor_. Plain, il predefinito sulle nuove installazioni, si apre nella sua finestra invece che nel pannello.

Quindi `tdl c` avvierebbe questo (o semplicemente `ic`):

![Il layout tdl: editor a sinistra, un agente a destra e un terminale lungo il fondo](images/tmux-tdl.webp)

Puoi anche avviare un secondo agente con `tdl c cx` (opencode + claude) (o semplicemente `icx`):

![Il layout tdl con due agenti impilati a destra](images/tmux-tdl2.webp)

C'è anche `tds`, che avvia un quadrato diviso in quattro parti con Neovim in alto a sinistra, un watcher live delle diff in alto a destra, un terminale in basso a sinistra e opencode in basso a destra. Richiede Hunk da _Install > CLI_ e OpenCode da _Install > AI > CLI_.

Puoi anche avviare questa configurazione di layout per ogni sottodirectory nella directory corrente usando `tdlm [agent]`, poi navigare usando `Alt + 1/2/3/4/5/...`:

![Il layout tdlm con una finestra tmux per ogni cartella di progetto](images/tmux-tdlm.webp)

Infine, puoi avviare uno sciame di agenti usando `tsl [panes] [command]`. Quindi `tsl 4 c` ti darà una griglia divisa in quattro parti di agenti opencode:

![Il layout tsl con quattro agenti in una griglia](images/tmux-tsl.webp)
