# Estrazione di testo e dettatura

Due modi per ottenere testo senza digitarlo: estrailo da qualsiasi cosa sia sullo schermo, oppure dettalo a voce.

### Estrazione di testo

Premi `Super + Ctrl + Print Screen` per selezionare una regione sullo schermo per l'estrazione di testo. Tesseract, un motore OCR (riconoscimento del testo) open source, convertirà poi rapidamente quella selezione in testo e la inserirà negli appunti. Poi premi semplicemente `Super + V` per incollare. È disponibile anche in _Trigger > Capture_ nel menu Omarchy, insieme agli altri [strumenti di cattura](14-screenshots-recording.md).

È molto utile per ricavare indirizzi dai piè di pagina delle immagini o numeri di telefono incorporati nei titoli dei siti web.

![Una notifica che conferma che il testo della selezione è stato copiato negli appunti](images/text-extraction.webp)

### Dettatura

Tieni premuto `Right Alt` e parla, e il testo dettato apparirà nell'area di input attiva quando lo rilasci. Oppure premi `Alt + Space` per iniziare a dettare e di nuovo per interrompere.

Sono supportati quattro backend di dettatura (i programmi che eseguono la trascrizione), e gli stessi tasti di scelta rapida funzionano con tutti. Scegline uno tramite _Setup > Defaults > Dictation_ nel menu Omarchy. Selezionando un backend, questo viene installato se necessario e impostato come predefinito per la dettatura.

| Backend | Come funziona | Impostazioni |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Il predefinito sulle nuove installazioni, usa l'elaborazione cloud senza download di modelli offline | La sua finestra delle impostazioni, in cui scegli l'elaborazione cloud o locale. Viene mantenuto aggiornato da `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Funziona interamente sulla tua macchina, senza account né servizio in background. Un download da 420MB. Rimuove anche gli "um" e le false partenze, solo in inglese | Nulla da configurare. Un'icona di microfono appare nella barra superiore mentre ascolta |
| [Voxtype](https://voxtype.io/) | Funziona sulla tua macchina. Carica un modello inglese di base che occupa 150MB | Cambia il modello con `voxtype setup model`, e altre impostazioni in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Funziona sulla tua macchina. Scarica il suo modello vocale durante la configurazione e funziona come servizio utente `hex.service` | Apri la sua finestra dall'icona nel vassoio nella barra superiore o eseguendo `hex` per cambiare il modello e altre impostazioni |

Esegui `omarchy default dictation` per vedere quale è selezionato.

Alcune cose da sapere sui tasti:

- `Right Alt` avvia la dettatura anche quando viene usato insieme a un altro modificatore, quindi usa `Left Alt` per i tasti di scelta rapida che richiedono Alt.
- Sulle disposizioni di tastiera in cui `Right Alt` è AltGr, anche quando una disposizione di questo tipo è una a cui passi, tienilo premuto da solo per un momento per dettare. AltGr premuto insieme a un altro tasto continua a digitare il suo carattere.
- Selezionando Superwhisper, il suo tasto di scelta rapida per la pressione prolungata viene disattivato e il suo tasto di attivazione/disattivazione viene impostato su `Ctrl + Alt + Space`, mantenendolo separato dai tasti di registrazione di Omarchy. Superwhisper richiede almeno un suo tasto di scelta rapida per la registrazione, e il suo tasto di scelta rapida per l'annullamento resta disponibile. Non è necessaria alcuna configurazione di Superwhisper in `~/.config/hypr/`.
- Se hai configurato la dettatura prima che `Alt + Space` diventasse il predefinito, potresti avere ancora `F9` per il push-to-talk o `Super + Ctrl + X` per attivare/disattivare la dettatura. Anche il pannello degli agent usa `Super + Ctrl + X`. Per liberare quei tasti per le app e per il pannello, rimuovi eventuali associazioni legacy della dettatura in _Setup > Keyboard > Keybindings_.

Per i tuoi tasti di scelta rapida e script, usa `omarchy dictation start`, `omarchy dictation stop` e `omarchy dictation toggle`. Il backend selezionato gestisce la registrazione e la trascrizione.

### Aggiungere un altro backend

Backend aggiuntivi possono integrarsi senza modificare Omarchy:

- Fornisci un eseguibile chiamato `omarchy-dictation-<backend>` in `PATH` che accetti `start`, `stop` e `toggle` e risponda prontamente, con uno stato diverso da zero in caso di errore. `stop` deve avere esito positivo quando il provider è inattivo o non disponibile.
- Fornisci `omarchy-install-dictation-<backend>` per la configurazione; `omarchy default dictation <backend>` lo avvia. Configura il provider e chiama `omarchy-dictation-use <backend>` dopo una configurazione riuscita, operazione che arresta il backend precedente e salva la selezione.
- I nomi dei backend usano lettere minuscole, cifre e trattini.
- Aggiungi una voce al menu Defaults tramite un'estensione del menu Omarchy per chiamare quel selettore.
- L'integrazione desktop opzionale può risiedere in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
