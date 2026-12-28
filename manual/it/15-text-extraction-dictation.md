# Estrazione del testo e dettatura

Due modi per ottenere testo senza digitarlo: estrarlo da qualsiasi cosa sia sullo schermo, oppure dettarlo a voce.

### Estrazione del testo

Premi `Super + Ctrl + Print Screen` per selezionare una regione sullo schermo per l'estrazione del testo. Tesseract, un motore OCR (riconoscimento del testo) open source, convertirà poi rapidamente quella selezione in testo e la inserirà negli appunti. Poi ti basta premere `Super + V` per incollare. Si trova anche in _Trigger > Capture_ nel menu di Omarchy, insieme agli altri [strumenti di cattura](14-screenshots-recording.md).

È molto utile per estrarre indirizzi dai piè di pagina delle immagini o numeri di telefono incorporati nei titoli dei siti web.

![Una notifica che conferma che il testo della selezione è stato copiato negli appunti](images/text-extraction.webp)

### Dettatura

Tieni premuto `Right Alt` e parla, e il testo dettato apparirà nell'area di input attiva quando lo rilasci. Oppure premi `Alt + Space` per iniziare a dettare e di nuovo per fermarti.

Sono supportati quattro backend di dettatura (i programmi che eseguono la trascrizione) e gli stessi tasti di scelta rapida funzionano con ognuno di essi. Scegline uno tramite _Setup > Defaults > Dictation_ nel menu di Omarchy. La selezione di un backend lo installa se necessario e lo rende predefinito per la dettatura.

| Backend | Come funziona | Impostazioni |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Il predefinito nelle nuove installazioni, usa l'elaborazione cloud senza download di modelli offline | La sua finestra delle impostazioni, in cui scegli l'elaborazione cloud o locale. Viene mantenuto aggiornato da `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Funziona interamente sulla tua macchina, senza account né servizio in background. Un download da 430MB, più circa 440MB su Intel Panther Lake, dove funziona sulla NPU. Elimina anche gli "um" e le false partenze | Niente da configurare. Mentre ascolta, musica e video si mettono in pausa, un'icona del microfono viene mostrata nella barra superiore e un bagliore segue la tua voce lungo la parte inferiore della finestra |
| [Voxtype](https://voxtype.io/) | Funziona sulla tua macchina. Carica un modello inglese di base che occupa 150MB | Cambia il modello con `voxtype setup model` e altre impostazioni in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Funziona sulla tua macchina. Scarica il suo modello vocale durante la configurazione e funziona come servizio utente `hex.service` | Apri la sua finestra dall'icona nel vassoio nella barra superiore o eseguendo `hex` per cambiare il modello e altre impostazioni |

Esegui `omarchy default dictation` per vedere quale è selezionato.

Alcune cose da sapere sui tasti:

- `Right Alt` avvia la dettatura anche quando viene usato insieme a un altro modificatore, quindi usa `Left Alt` per le scorciatoie che richiedono Alt.
- Nei layout di tastiera in cui `Right Alt` è AltGr, anche quando passi a un layout di questo tipo, tienilo premuto da solo per un momento per dettare. AltGr premuto insieme a un altro tasto digita comunque il suo carattere.
- La selezione di Superwhisper disabilita la sua scorciatoia a pressione prolungata e imposta il suo interruttore su `Ctrl + Alt + Space`, mantenendolo separato dai tasti di registrazione di Omarchy. Superwhisper richiede almeno una sua scorciatoia di registrazione e la sua scorciatoia di annullamento resta disponibile. Non è necessaria alcuna configurazione di Superwhisper in `~/.config/hypr/`.
- Se hai configurato la dettatura prima che `Alt + Space` diventasse l'impostazione predefinita, potresti avere ancora `F9` per il push-to-talk o `Super + Ctrl + X` per attivare/disattivare la dettatura. Anche il pannello degli agenti usa `Super + Ctrl + X`. Per liberare quei tasti per le app e il pannello, rimuovi eventuali associazioni legacy della dettatura in _Setup > Keyboard > Keybindings_.

Per le tue scorciatoie e i tuoi script, usa `omarchy dictation start`, `omarchy dictation stop` e `omarchy dictation toggle`. Il backend selezionato gestisce la registrazione e la trascrizione.

### Aggiungere un altro backend

Altri backend possono integrarsi senza modificare Omarchy:

- Fornisci un eseguibile chiamato `omarchy-dictation-<backend>` nel `PATH` che accetti `start`, `stop` e `toggle` e termini rapidamente, con uno stato diverso da zero in caso di errore. `stop` deve avere successo quando il provider è inattivo o non disponibile.
- Fornisci `omarchy-install-dictation-<backend>` per la configurazione; `omarchy default dictation <backend>` lo avvia. Configura il provider e chiama `omarchy-dictation-use <backend>` dopo una configurazione riuscita, che arresta il backend precedente e salva la selezione.
- I nomi dei backend usano lettere minuscole, cifre e trattini.
- Aggiungi una voce al menu Defaults tramite un'estensione del menu di Omarchy per richiamare quel selettore.
- L'integrazione desktop facoltativa può risiedere in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
