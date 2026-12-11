# File di configurazione (Dotfiles)

Quasi tutto ciò che riguarda Omarchy è impostato in file di testo semplice, e modificare la tua configurazione significa modificare uno di essi. Su Linux si chiamano dotfile, perché si trovano in cartelle nascoste i cui nomi iniziano con un punto. Ci sono due posti da conoscere:

- `~/.config` contiene i tuoi file, per le tue modifiche. Gli aggiornamenti li lasciano stare, tranne nella rara occasione in cui un aggiornamento deve ripristinare una configurazione all'originale, e in quel caso la tua versione viene conservata accanto a essa come file `.bak.<timestamp>`.
- `/usr/share/omarchy` contiene le impostazioni predefinite di Omarchy. Non modificarle: appartengono al pacchetto Omarchy, quindi le tue modifiche vengono semplicemente sovrascritte al prossimo aggiornamento. Per modificare un'impostazione predefinita, sovrascrivine invece il valore in `~/.config`.

Il modo più semplice per accedervi è il menu Omarchy (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ e _Setup > Config > [file]_ aprono le configurazioni principali nel tuo editor (Plain sulle nuove installazioni, Neovim sulle macchine installate prima della 4.6; cambialo in _Setup > Defaults > Editor_). Quando modifichi un file in questo modo, tutto ciò che deve essere riavviato viene riavviato per te quando chiudi l'editor.

### I file principali

| File                  | Scopo              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | La configurazione principale di Hyprland. Carica le impostazioni predefinite di Omarchy più i tuoi file di override qui sotto. [Scopri di più sulle configurazioni di Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Le tue scorciatoie da tastiera e le sostituzioni di quelle predefinite. |
| `~/.config/hypr/monitors.lua` | Le impostazioni dei monitor che il pannello dei monitor non copre, come la rotazione, modalità extra o mantenere un monitor spento. |
| `~/.config/hypr/input.lua` | Controlla il layout della tastiera, il mouse e le impostazioni del trackpad. |
| `~/.config/hypr/looknfeel.lua` | Controlla spazi, bordi, animazioni e il resto dell'aspetto. |
| `~/.config/hypr/autostart.lua` | Controlla i processi extra avviati con la sessione. |
| `~/.config/omarchy/shell.json` | Controlla la shell di Omarchy: posizione della barra, layout e widget, più i tempi di screensaver, blocco e inattività. |
| `~/.config/foot/foot.ini` | Controlla il tuo terminale (foot è quello predefinito). |
| `~/.XCompose` | Definisce le tue emoji ad accesso rapido e il completamento automatico di nome/email. Assicurati di eseguire `omarchy restart xcompose` dopo aver apportato modifiche. |

Se finisci per apportare molte modifiche per personalizzare la tua configurazione, è una buona idea eseguire il backup di tutti questi dotfile. [Stow è un ottimo modo per farlo](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Ripristino delle impostazioni predefinite

Se fai un pasticcio con la tua configurazione, ci sono tre livelli di annullamento, dal più lieve al più drastico:

| Cosa | Come | Cosa fa |
| --- | --- | --- |
| Una configurazione | _Update > Config_ nel menu Omarchy | Ripristina la configurazione che scegli all'impostazione predefinita di Omarchy |
| Tutte le configurazioni | `omarchy reinstall configs` | Ripristina ogni configurazione all'impostazione predefinita |
| Configurazioni e pacchetti | `omarchy reinstall` | Reinstalla tutti i pacchetti predefiniti di Omarchy, ti sposta sul canale stable (edge su Apple Silicon), esegue il downgrade di tutti i pacchetti troppo nuovi e ripristina tutti i file di configurazione |

Tutti e tre sovrascrivono le tue modifiche alle configurazioni che ripristinano, quindi copia prima tutto ciò che vuoi conservare.

Se il problema è arrivato da un aggiornamento invece che dalle tue modifiche, [torna indietro a uno snapshot](48-system-snapshots.md) invece.

### Modificare una scorciatoia da tastiera

Puoi modificare quasi ogni impostazione predefinita da `~/.config`, come le scorciatoie da tastiera predefinite. Modifica `~/.config/hypr/bindings.lua` per, ad esempio, sostituire [Obsidian](https://obsidian.md/) con [Joplin](https://joplinapp.org/) (installalo con `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` rimuove l'associazione esistente prima di aggiungere quella sostitutiva. Accetta gli stessi argomenti di `o.bind`, inclusi gli helper di avvio e le opzioni di associazione. Usa `o.bind` per aggiungere un'associazione, oppure `hl.unbind` per rimuoverne una senza sostituirla.

### Avviare le tue app con la sessione

Se vuoi che qualcosa venga eseguito ogni volta che accedi, come un demone di sincronizzazione, un'app di chat o un tuo script, mettilo in `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

In questo modo il comando viene avviato come parte della sessione, quindi viene ripulito correttamente quando effettui di nuovo la disconnessione.

### Aggiungere le tue esportazioni shell, funzioni e alias

Omarchy include un sacco di alias ergonomici e funzioni utili, ma è molto comune voler aggiungere i propri. Aggiungi alias, funzioni ed esportazioni in `~/.bashrc`. Questo file non verrà sovrascritto dagli aggiornamenti. Se vuoi modificare una qualsiasi delle impostazioni predefinite di Omarchy, puoi farlo in sicurezza anche qui.

### Impostare le variabili d'ambiente per il desktop

Le variabili che dovrebbe vedere l'intero desktop, non solo il tuo terminale, vanno nei file sotto `~/.config/uwsm/env.d/` (UWSM è il gestore di sessione che avvia il desktop). Questi file vengono eseguiti prima dell'avvio del desktop, quindi un errore della shell in uno di essi può rimandarti alla schermata di accesso. Tieni aperto un terminale funzionante mentre li modifichi. Per disattivare un override, spostalo fuori da `env.d`. Consulta [ripristino dell'accesso](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) se una modifica impedisce l'accesso.

### Aggiungere le tue voci di menu

Il menu Omarchy (`Super + Space`) può essere esteso con le tue righe modificando `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Le voci sono identificate da un id con punti, ed è l'id a posizionarle nell'albero, quindi `personal` appare nel menu principale e `personal.notes` appare al suo interno:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Riutilizza un id esistente e sovrascriverai quella riga invece di aggiungerne una nuova. Il file include tutti i campi disponibili documentati come commenti.

### Eseguire script in risposta agli eventi di sistema

Omarchy attiva degli hook in una manciata di momenti, e puoi agganciarci i tuoi script. Si trovano in `~/.config/omarchy/hooks/<event>.d/`, una directory per evento, e ogni file al suo interno che non termina con `.sample` viene eseguito con bash, come tuo utente, quando si verifica l'evento:

| Evento | Quando viene eseguito |
| ----- | ------------ |
| `post-boot` | Subito dopo l'avvio del desktop |
| `post-update` | Verso la fine di `omarchy update`, dopo pacchetti, migrazioni e riavvii dei servizi, prima che vengano aggiornati gli strumenti mise |
| `pre-refresh-pacman` | Dopo che `omarchy refresh pacman` ha risincronizzato la configurazione dei pacchetti, prima che aggiorni i pacchetti; un cambio di canale lo esegue durante quella stessa fase di aggiornamento |
| `theme-set` | Dopo un cambio di tema (nome del tema in `$1`) |
| `font-set` | Dopo un cambio di font (nome del font in `$1`) |
| `battery-low` | Quando il livello della batteria è basso (percentuale in `$1`) |

Ognuna di quelle directory contiene già un file `.sample` che mostra la forma di un hook. Elimina `.sample` dal nome per metterlo al lavoro. Per installare uno script che hai scritto altrove, usa `omarchy hook install post-boot ~/my-hook`, che lo copia lì e lo rende eseguibile.

Due note per gli hook dei pacchetti:

- `pre-refresh-pacman` è il posto giusto per i repository personalizzati o le righe `IgnorePkg`, dato che viene eseguito prima della transazione dei pacchetti.
- Un hook che usa `sudo` non ti chiederà di nuovo la password: `post-update` viene eseguito mentre l'autorizzazione sudo di `omarchy update` è ancora fresca, e `pre-refresh-pacman` viene eseguito subito dopo che `omarchy refresh pacman` ha usato sudo a sua volta.

### Mettere mano a Omarchy stesso

Senti, questo è il tuo computer. Puoi farci quello che vuoi. Ma se insisti a modificare i file interni di Omarchy, non modificare `/usr/share/omarchy`. Passa invece al canale dev tramite _Update > Channel > Dev_. In questo modo Omarchy viene collegato a un checkout git del codice sorgente in `~/omarchy`, che sei libero di modificare quanto ti pare. Non c'è proprio nessuno qui che ti dica cosa devi fare!
