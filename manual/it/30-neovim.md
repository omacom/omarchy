# Neovim

[Neovim](https://neovim.io/) è un editor di testo controllato da tastiera che gira nel terminale. Non è l'editor predefinito nelle nuove installazioni (quello è [Plain](20-guis.md#plain)), ma è installato con una configurazione completa, il pacchetto `omarchy-nvim`, curato con amore per mostrare fin da subito il meglio di ciò che è possibile. Senza che tu debba scrivere una singola riga di configurazione! È basato su [LazyVim](https://www.lazyvim.org/), una distribuzione di plugin e configurazioni per Neovim. È fantastico.

Neovim è un'implementazione moderna [dell'editor vi](<https://en.wikipedia.org/wiki/Vi_(text_editor)>) creato da Bill Joy nel lontano 1976. È un editor modale in cui la modalità di inserimento e la modalità comando sono separate, ed è un po' un superpotere una volta che impari anche solo una parte del set di comandi da tastiera incredibilmente profondo. Ma ha anche una curva di apprendimento notevole!

## Avviare Neovim

Di solito il modo più semplice è usare Neovim dal terminale, spostandoti nella directory in cui vuoi lavorare e digitando `n`. `n` è l'alias di `nvim`, che per impostazione predefinita aprirà la directory corrente. Puoi aprire un singolo file con `n myfile.txt`.

`Super + Shift + N` avvia il tuo editor predefinito, che nelle nuove installazioni è Plain. Scegli Neovim in _Setup > Defaults > Editor_ se vuoi che avvii invece Neovim.

## Imparare vim

Se sei completamente nuovo nell'editing in stile vim, ti consiglio di dare un'occhiata alla serie [ThePrimeagen's Vim As Your Editor](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) su YouTube. Quella ti insegnerà le basi. Sappi solo che, a differenza degli editor più familiari e diffusi, ti ci vorrà più tempo per raggiungere una competenza di base con vim. Ma una volta che ci riuscirai, anche il ritorno sarà maggiore.

Se vuoi imparare il linguaggio di base di vim, ho scritto della [sintassi in tre parti](https://world.hey.com/dhh/wonderful-vi-a1d034d3) e di come eseguire quelle combinazioni pazzesche!

Neovim è praticamente configurabile all'infinito. Se vuoi davvero esagerare, puoi creare da zero la tua configurazione di Neovim. C'è un ottimo corso di [Typecraft sulla configurazione di Neovim da zero](https://www.youtube.com/watch?v=zHTeCSVAFNY). E [anche ThePrimeagen ne ha uno](https://www.youtube.com/watch?v=w7i4amO_zaE).

## Nozioni di base su LazyVim

Non ti insegnerò vim in questa breve introduzione, ma posso mostrarti alcune nozioni di base di LazyVim e come muoverti.

Per prima cosa, Neovim ha il concetto di tasto leader. È praticamente la porta d'accesso a tutti i comandi. LazyVim lo ha impostato su `Space`. Quindi premi semplicemente quel tasto, aspetta un secondo e vedrai un sacco di opzioni spiegate in linea.

Ecco alcuni comandi di base che uso in continuazione:

- `Space Space` - Trova qualsiasi file nella directory corrente con la ricerca fuzzy.
- `Space S G` - Cerca in tutti i file usando grep con un'anteprima.
- `Space E` - Mostra/nascondi l'albero dei file.
- `Ctrl + W W` - Passa dall'albero dei file all'editor e viceversa.
- `Shift + H` - Spostati a sinistra tra le schede aperte (in vim si chiamano buffer).
- `Shift + L` - Spostati a destra tra le schede aperte.
- `Space B D` - Chiudi una scheda.
- `Space B O` - Chiudi tutte le altre schede tranne quella corrente.
- `Space G G` - Avvia LazyGit in un riquadro mobile dalla directory corrente.
- `Space U W` - Attiva/disattiva il ritorno a capo automatico.

Mentre sei nell'albero dei file (`Space E` per mostrarlo, `Ctrl + W W` per spostarti lì), puoi aggiungere un nuovo file con `a` o una nuova directory con `A`. Premi `?` mentre sei nell'albero per vedere tutti i comandi.

Puoi vedere tutti i comandi possibili nella [pagina LazyVim Keymaps](https://www.lazyvim.org/keymaps), e quelli qui sopra si trovano anche nella pagina di riferimento delle [scorciatoie da tastiera](10-hotkeys.md#neovim-w-lazyvim).

## Usare Neovim per le modifiche con sudo

Se devi modificare file che puoi cambiare solo come amministratore (root), esegui `sudoedit /etc/sudoers.d/00-sudo-only-file`. Apre il tuo editor predefinito, quindi imposta Neovim in _Setup > Defaults > Editor_ se lo vuoi lì con tutti i tuoi plugin.
