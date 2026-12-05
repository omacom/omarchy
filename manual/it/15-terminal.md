# Terminale

[Foot](https://codeberg.org/dnkl/foot) è il terminale predefinito di Omarchy. È veloce, leggero e compatibile anche con computer datati. Non supporta, tuttavia, schede o divisioni native.

Se usi Tmux, la cosa potrebbe non pesarti, ma in caso contrario supportiamo pienamente anche _Alacritty_, _Ghostty_ e _Kitty_ come opzioni. Scegli quello che preferisci in _Install > Terminal_ nel menu di Omarchy.

Apri un nuovo terminale con `Super + Return`. (Questo collegamento punterà automaticamente a qualsiasi terminale tu abbia installato tramite _Install > Terminal_, e puoi passare da un terminale installato all'altro in _Setup > Defaults > Terminal_.)

## Tmux

Tmux offre un'interfaccia coerente e programmabile per riquadri, finestre (ovvero schede) e sessioni ripristinabili, indipendentemente dal tuo terminale. Funziona persino su host remoti, quindi quando ti connetti tramite SSH a un server, puoi usare lo stesso approccio.

`Super + Alt + Return` apre Tmux in un nuovo terminale. La prima volta, avvia una sessione chiamata Work; poiché Tmux è un processo persistente, chiudere quel terminale non la termina, e lo stesso tasto di scelta rapida ti riporta direttamente al suo interno. Premi `Ctrl + Space` (chiamato tasto prefisso) e poi `s` per vedere tutte le tue sessioni attive.

Omarchy include una configurazione di Tmux ottimizzata per l'ergonomia, che ha molti collegamenti da tastiera da imparare, quindi tieni [il promemoria a portata di mano](07-hotkeys.md#tmux).

## Funzioni di layout di Tmux

Poiché Tmux è programmabile, possiamo usare delle funzioni per creare dei layout. Omarchy include quattro funzioni diverse per i layout più comuni per gli sviluppatori.

`tdl [agent]` avvia un'interfaccia in stile IDE divisa in tre parti, con il tuo editor a sinistra, l'agente AI che hai scelto a destra (come `c` per opencode o `cx` per Claude o `codex` per OpenAI), e poi un terminale in basso. L'editor è quello a cui punta `$EDITOR`, quindi prima scegli Neovim (o un altro editor da terminale) in _Setup > Defaults > Editor_; Plain, l'impostazione predefinita sulle nuove installazioni, si apre in una sua finestra invece che nel riquadro.

Quindi `tdl c` avvierà questo (oppure semplicemente `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

Puoi anche avviare un secondo agente con `tdl c cx` (opencode + claude) (oppure semplicemente `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

C'è anche `tds`, che avvia una divisione in quattro quadranti con Neovim in alto a sinistra, un osservatore di diff in tempo reale in alto a destra, un terminale in basso a sinistra e opencode in basso a destra. Richiede Hunk da _Install > CLI_ e OpenCode da _Install > AI > CLI_.

Puoi anche avviare questa configurazione di layout per ogni sottodirectory nella directory corrente usando `tdlm [agent]`, quindi navigare usando `alt + 1/2/3/4/5/...`:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Infine, puoi avviare uno sciame di agenti usando `tsl [panes] [command]`. Quindi `tsl 4 c` ti darà una griglia a quattro riquadri di agenti opencode:

 ![tmux-tsl](images/tmux-tsl.webp)
