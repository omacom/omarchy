# Dotfiles

Omarchy è configurato principalmente tramite i cosiddetti dotfiles che si trovano in `~/.config`. Sono considerati i tuoi file, da modificare come vuoi. I file che si trovano in `/usr/share/omarchy` appartengono a Omarchy stesso e non dovresti metterci mano. Se devi modificare qualcosa in `/usr/share/omarchy`, dovresti invece sovrascrivere il valore in `~/.config`.

Le configurazioni principali possono essere modificate direttamente dal menu di Omarchy (`Super + Space`), come _Setup > Keyboard > Keybindings_, _Setup > Input_ e _Setup > Config > [file]_. Quando lo fai in questo modo, qualsiasi processo che deve essere riavviato dopo le modifiche alla configurazione lo sarà automaticamente dopo che avrai chiuso l'editor (Plain sulle nuove installazioni, Neovim sulle macchine installate prima della 4.6; puoi cambiarlo tramite _Setup > Defaults > Editor_).

Ecco un elenco dei file principali in `~/.config` e di cosa controllano:

| File                  | Scopo              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | La configurazione principale di Hyprland. Carica le impostazioni predefinite di Omarchy più i tuoi file di sostituzione qui sotto. [Scopri di più sulle configurazioni di Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Le tue scorciatoie da tastiera e le sostituzioni di quelle predefinite. |
| `~/.config/hypr/monitors.lua` | Impostazioni dei monitor che il pannello dei monitor non copre, come la rotazione, modalità aggiuntive o tenere un monitor spento. |
| `~/.config/hypr/input.lua` | Controlla il layout della tastiera, il mouse e le impostazioni del trackpad. |
| `~/.config/hypr/looknfeel.lua` | Controlla spazi, bordi, animazioni e il resto dell'aspetto. |
| `~/.config/hypr/autostart.lua` | Controlla i processi aggiuntivi avviati con la sessione. |
| `~/.config/omarchy/shell.json` | Controlla la shell di Omarchy: posizione della barra, layout e widget, oltre ai tempi di salvaschermo, blocco e inattività. |
| `~/.config/foot/foot.ini` | Controlla il tuo terminale (foot è quello predefinito). |
| `~/.XCompose` | Definisce le tue emoji ad accesso rapido e il completamento automatico di nome/email. Assicurati di eseguire `omarchy-restart-xcompose` dopo aver apportato modifiche. |

Se finisci per apportare molte modifiche per personalizzare la tua configurazione, è una buona idea eseguire il backup di tutti questi dotfiles. [Stow è un ottimo modo per farlo](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Avviare le tue app con la sessione

Se vuoi che qualcosa venga eseguito ogni volta che effettui l'accesso — un demone di sincronizzazione, un'app di chat, uno script tuo — inseriscilo in `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Questo avvia il comando come parte della sessione, quindi viene terminato correttamente quando effettui di nuovo la disconnessione.

### Eseguire script in risposta agli eventi di sistema

Omarchy attiva degli hook in alcuni momenti e puoi agganciarvi i tuoi script. Si trovano in `~/.config/omarchy/hooks/<event>.d/`, una directory per evento, e ogni file al suo interno che non termina con `.sample` viene eseguito con bash quando si verifica l'evento:

| Event | Quando viene eseguito |
| ----- | ------------ |
| `post-boot` | Subito dopo l'avvio del desktop |
| `post-update` | Verso la fine di `omarchy update`, dopo pacchetti, migrazioni e riavvii dei servizi, prima che vengano aggiornati gli strumenti di mise |
| `pre-refresh-pacman` | Dopo che `omarchy refresh pacman` ha risincronizzato la configurazione dei pacchetti, prima che aggiorni i pacchetti; un cambio di canale lo esegue durante quello stesso passaggio di refresh |
| `theme-set` | Dopo un cambio di tema (nome del tema in `$1`) |
| `font-set` | Dopo un cambio di carattere (nome del carattere in `$1`) |
| `battery-low` | Quando la batteria è scarica (percentuale in `$1`) |

L'hook `pre-refresh-pacman` è il posto giusto per i repository personalizzati o le righe `IgnorePkg`, poiché viene eseguito prima della transazione dei pacchetti. Entrambi vengono eseguiti come il tuo utente. `post-update` viene eseguito mentre l'autorizzazione sudo di `omarchy update` è ancora valida, quindi un hook che usa `sudo` non ti chiederà di nuovo la password; `pre-refresh-pacman` viene eseguito subito dopo che `omarchy refresh pacman` ha usato sudo a sua volta.

Ognuna di queste directory contiene già un file `.sample` che mostra la forma di un hook — togli `.sample` dal nome per metterlo al lavoro. Per installare uno script che hai scritto altrove, usa `omarchy hook install post-boot ~/my-hook`, che lo copia al suo interno e lo rende eseguibile.

### Aggiungere voci di menu personalizzate

Il menu di Omarchy (`Super + Space`) può essere esteso con le tue voci modificando `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Le voci sono identificate da un id con punti e l'id è ciò che le colloca nell'albero, quindi `personal` compare nel menu principale e `personal.notes` compare al suo interno:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Riutilizza un id esistente e sostituisci quella riga invece di aggiungerne una nuova. Il file viene fornito con tutti i campi disponibili documentati sotto forma di commenti.

### Aggiungere le tue esportazioni della shell, funzioni e alias

Omarchy viene fornito con una serie di alias ergonomici e funzioni utili, ma è molto comune voler aggiungere i propri. Dovresti aggiungere alias, funzioni ed esportazioni in `~/.bashrc`. Questo file non verrà sovrascritto dagli aggiornamenti. Se vuoi modificare una qualsiasi delle impostazioni predefinite di Omarchy, puoi aggiungerle in sicurezza anche qui.

### Impostare le variabili di ambiente per il desktop

Le esportazioni della sessione desktop appartengono a `~/.config/uwsm/env.d/`. Questi file vengono eseguiti prima dell'avvio del desktop, quindi un errore della shell può rimandarti alla schermata di accesso. Tieni aperto un terminale funzionante mentre li modifichi. Per disabilitare una sostituzione, spostala fuori da `env.d`. Consulta [ripristino dell'accesso](45-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) se una modifica impedisce l'accesso.

### Modificare i file interni di Omarchy

Ascolta, questo è il tuo computer. Puoi farci quello che vuoi, ma ti sconsiglio di modificare direttamente i file in `/usr/share/omarchy`. Appartengono al pacchetto pacman di Omarchy, quindi le tue modifiche verranno semplicemente sovrascritte al prossimo aggiornamento. Farai meglio a sovrascrivere semplicemente tutti i valori predefiniti che non ti piacciono nella cartella `~/.config/*`.

Puoi modificare quasi tutto in questo modo, come le scorciatoie da tastiera predefinite. Basta modificare `~/.config/hypr/bindings.lua` per, ad esempio, sostituire [Obsidian](https://obsidian.md/) con [Joplin](https://joplinapp.org/) (installalo con `omarchy-pkg-add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` rimuove l'associazione esistente prima di aggiungere quella sostitutiva. Accetta gli stessi argomenti di `o.bind`, inclusi gli helper di avvio e le opzioni di associazione. Usa `o.bind` per aggiungere un'associazione, oppure `hl.unbind` per rimuoverne una senza sostituirla.

Se insisti a mettere mano ai file interni di Omarchy, passa al canale dev tramite _Update > Channel > Dev_. Questo collega Omarchy a un checkout git del codice sorgente in `~/omarchy`, che sei libero di modificare quanto ti pare. Non c'è nessuno qui che possa dirti cosa fare!

### Ripristinare eventuali modifiche

Se finisci per fare un disastro con le configurazioni, puoi sempre ripristinarle ai valori predefiniti tramite _Update > Config_ nel menu di Omarchy. Oppure eseguendo `omarchy reinstall configs` per ripristinare tutto.
