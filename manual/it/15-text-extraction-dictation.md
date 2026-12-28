# Estrazione del testo e dettatura

Due modi per ottenere testo senza digitarlo: estraendolo da qualsiasi cosa sia sullo schermo, o parlando.

### Estrazione del testo

Premi `Super + Ctrl + Print Screen` per selezionare una regione dello schermo per l'estrazione del testo. Tesseract, un motore OCR (riconoscimento del testo) open source, convertirà poi rapidamente quella selezione in testo e la inserirà negli appunti. Poi ti basta premere `Super + V` per incollare. Si trova anche in _Trigger > Capture_ nel menu di Omarchy, insieme agli altri [strumenti di cattura](14-screenshots-recording.md).

È molto utile per catturare indirizzi dai piè di pagina delle immagini o numeri di telefono incorporati nei titoli dei siti web.

![Una notifica che conferma che il testo della selezione è stato copiato negli appunti](images/text-extraction.webp)

### Dettatura

Tieni premuto `Right Alt` e parla, e il testo dettato apparirà nell'area di input attiva quando lo rilasci. Oppure premi `Alt + Space` per iniziare a dettare e di nuovo per interrompere.

Sono supportati quattro backend di dettatura (i programmi che si occupano della trascrizione), e le stesse scorciatoie funzionano con tutti. Scegline uno tramite _Setup > Defaults > Dictation_ nel menu di Omarchy. Selezionando un backend, questo viene installato se necessario e impostato come predefinito per la dettatura.

| Backend | Come funziona | Impostazioni |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Il predefinito nelle nuove installazioni in ogni altra lingua, con elaborazione cloud senza download di modelli offline | La sua finestra delle impostazioni, in cui scegli l'elaborazione cloud o locale. Viene mantenuto aggiornato da `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Il predefinito nelle nuove installazioni in arabo, cinese, olandese, inglese, francese, tedesco, greco, italiano, giapponese, coreano, polacco, portoghese, spagnolo e vietnamita, e capisce da solo quale di queste lingue stai parlando. Funziona interamente sulla tua macchina, senza account né servizi in background. Un download da 430MB, più circa 440MB su Intel Panther Lake, dove gira sulla NPU. Elimina anche gli "ehm" e le false partenze | Niente da configurare. Mentre ascolta, la musica e i video si mettono in pausa, un'icona del microfono compare nella barra superiore e un bagliore segue la tua voce lungo la parte inferiore della finestra |
| [Voxtype](https://voxtype.io/) | Funziona sulla tua macchina. Carica un modello inglese di base che occupa 150MB | Cambia il modello con `voxtype setup model`, e le altre impostazioni in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Funziona sulla tua macchina. Scarica il suo modello vocale durante la configurazione e funziona come servizio utente `hex.service` | Apri la sua finestra dall'icona nel vassoio nella barra superiore o eseguendo `hex` per cambiare il modello e le altre impostazioni |

Esegui `omarchy default dictation` per vedere quale è selezionato.

Alcune cose da sapere sui tasti:

- `Right Alt` avvia la dettatura anche quando viene usato insieme a un altro modificatore, quindi usa `Left Alt` per le scorciatoie che richiedono Alt.
- Sui layout di tastiera in cui `Right Alt` è AltGr, incluso quando passi a un layout di questo tipo, tienilo premuto da solo per un momento per dettare. AltGr premuto insieme a un altro tasto continua a digitare il suo carattere.
- Selezionando Superwhisper, la sua scorciatoia da tenere premuta viene disattivata e la sua scorciatoia di attivazione/disattivazione viene impostata su `Ctrl + Alt + Space`, mantenendola separata dai tasti di registrazione di Omarchy. Superwhisper richiede almeno una scorciatoia di registrazione propria, e la sua scorciatoia di annullamento resta disponibile. Non è necessaria alcuna configurazione di Superwhisper in `~/.config/hypr/`.
- Se hai configurato la dettatura prima che `Alt + Space` diventasse l'impostazione predefinita, potresti avere ancora `F9` per il push-to-talk o `Super + Ctrl + X` per attivare/disattivare la dettatura. Anche il pannello degli agenti usa `Super + Ctrl + X`. Per liberare quei tasti per le app e per il pannello, rimuovi eventuali associazioni di dettatura legacy in _Setup > Keyboard > Keybindings_.

Per le tue scorciatoie e i tuoi script, usa `omarchy dictation start`, `omarchy dictation stop` e `omarchy dictation toggle`. Il backend selezionato si occupa della registrazione e della trascrizione.

### Aggiungere un altro backend

I backend aggiuntivi possono integrarsi senza modificare Omarchy:

- Fornisci un eseguibile chiamato `omarchy-dictation-<backend>` in `PATH` che accetti `start`, `stop` e `toggle` e termini rapidamente, con uno stato diverso da zero in caso di errore. `stop` deve riuscire quando il provider è inattivo o non disponibile.
- Fornisci `omarchy-install-dictation-<backend>` per la configurazione; `omarchy default dictation <backend>` lo avvia. Configura il provider e chiama `omarchy-dictation-use <backend>` dopo una configurazione riuscita, che interrompe il backend precedente e salva la selezione.
- I nomi dei backend usano lettere minuscole, cifre e trattini.
- Aggiungi una voce al menu Defaults tramite un'estensione del menu di Omarchy per chiamare quel selettore.
- L'integrazione desktop opzionale può risiedere in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
