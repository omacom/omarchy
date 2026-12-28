# Estrazione di testo e dettatura

Due modi per ottenere testo senza digitarlo: estrarlo da qualsiasi cosa sullo schermo, o dettarlo a voce.

### Estrazione di testo

Premi `Super + Ctrl + Print Screen` per selezionare una regione sullo schermo da cui estrarre testo. Tesseract, un motore OCR (riconoscimento del testo) open source, convertirà poi rapidamente quella selezione in testo e la inserirà negli appunti. Poi basta premere `Super + V` per incollare. Si trova anche in _Trigger > Cattura_ nel menu di Omarchy, insieme agli altri [strumenti di cattura](14-screenshots-recording.md).

È molto utile per prendere indirizzi dai piè di pagina delle immagini o numeri di telefono incorporati nei titoli dei siti web.

![Una notifica che conferma che il testo della selezione è stato copiato negli appunti](images/text-extraction.webp)

### Dettatura

Tieni premuto `Right Alt` e parla, e il testo dettato apparirà nell'area di input attiva quando lo rilasci. Oppure premi `Alt + Space` per iniziare a dettare e di nuovo per interrompere.

Sono supportati quattro backend di dettatura (i programmi che effettuano la trascrizione) e le stesse scorciatoie funzionano con tutti. Scegline uno tramite _Configurazione > Predefinite > Dettatura_ nel menu di Omarchy. Selezionando un backend, questo viene installato se necessario e impostato come predefinito per la dettatura.

| Backend | Come funziona | Impostazioni |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Quello predefinito nelle nuove installazioni, usa l'elaborazione cloud senza download di modelli offline | La sua finestra di impostazioni, dove scegli tra elaborazione cloud o locale. Viene mantenuto aggiornato da `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Funziona interamente sulla tua macchina, senza account né servizio in background. Un download di 420MB. Rimuove anche gli «um» e le false partenze, solo in inglese | Niente da configurare. Mentre ascolta, nella barra superiore viene mostrata un'icona a forma di microfono e un bagliore segue la tua voce lungo la parte inferiore della finestra |
| [Voxtype](https://voxtype.io/) | Funziona sulla tua macchina. Carica un modello inglese di base che occupa 150MB | Cambia modello con `voxtype setup model` e le altre impostazioni in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Funziona sulla tua macchina. Scarica il suo modello vocale durante la configurazione e viene eseguito come servizio utente `hex.service` | Apri la sua finestra dall'icona nell'area di notifica nella barra superiore o eseguendo `hex` per cambiare modello e altre impostazioni |

Esegui `omarchy default dictation` per vedere quale è selezionato.

Alcune cose da sapere sui tasti:

- `Right Alt` avvia la dettatura anche quando viene usato insieme a un altro modificatore, quindi usa `Left Alt` per le scorciatoie che richiedono Alt.
- Nei layout di tastiera in cui `Right Alt` è AltGr, anche quando passi a un layout di questo tipo, tienilo premuto da solo per un momento per dettare. AltGr premuto insieme a un altro tasto continua a digitare il suo carattere.
- Selezionando Superwhisper, la sua scorciatoia da tenere premuta viene disattivata e la sua attivazione/disattivazione viene impostata su `Ctrl + Alt + Space`, mantenendola separata dai tasti di registrazione di Omarchy. Superwhisper richiede almeno una propria scorciatoia di registrazione e la sua scorciatoia di annullamento resta disponibile. Non è necessaria alcuna configurazione di Superwhisper in `~/.config/hypr/`.
- Se hai configurato la dettatura prima che `Alt + Space` diventasse l'impostazione predefinita, potresti avere ancora `F9` per la dettatura push-to-talk o `Super + Ctrl + X` per attivare/disattivare la dettatura. Anche il pannello degli agenti usa `Super + Ctrl + X`. Per liberare quei tasti per le app e il pannello, rimuovi eventuali associazioni legacy per la dettatura in _Configurazione > Tastiera > Associazioni tasti_.

Per le tue scorciatoie e i tuoi script, usa `omarchy dictation start`, `omarchy dictation stop` e `omarchy dictation toggle`. Il backend selezionato gestisce la registrazione e la trascrizione.

### Aggiungere un altro backend

I backend aggiuntivi possono integrarsi senza modificare Omarchy:

- Fornisci un eseguibile chiamato `omarchy-dictation-<backend>` nel `PATH` che accetti `start`, `stop` e `toggle` e termini rapidamente, con uno stato diverso da zero in caso di errore. `stop` deve riuscire quando il provider è inattivo o non disponibile.
- Fornisci `omarchy-install-dictation-<backend>` per la configurazione; `omarchy default dictation <backend>` lo avvia. Configura il provider e chiama `omarchy-dictation-use <backend>` dopo una configurazione riuscita, operazione che arresta il backend precedente e salva la selezione.
- I nomi dei backend usano lettere minuscole, cifre e trattini.
- Aggiungi una voce al menu delle impostazioni predefinite tramite un'estensione del menu di Omarchy per richiamare quel selettore.
- L'integrazione desktop opzionale può risiedere in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
