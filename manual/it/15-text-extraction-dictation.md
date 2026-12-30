# Estrazione del testo e dettatura

Due modi per ottenere testo senza digitarlo: estrarlo da qualsiasi cosa sia sullo schermo, oppure dettarlo a voce.

### Estrazione del testo

Premi `Super + Ctrl + Print Screen` per selezionare una regione sullo schermo da cui estrarre il testo. Tesseract, un motore OCR (riconoscimento del testo) open source, convertirà poi rapidamente quella selezione in testo e la inserirà negli appunti. A quel punto ti basta premere `Super + V` per incollare. Si trova anche in _Trigger > Capture_ nel menu di Omarchy, insieme al resto degli [strumenti di cattura](14-screenshots-recording.md).

È molto utile per recuperare indirizzi dai piè di pagina delle immagini o numeri di telefono incorporati nei titoli dei siti web.

![Una notifica che conferma che il testo della selezione è stato copiato negli appunti](images/text-extraction.webp)

### Dettatura

Tieni premuto `Right Alt` e parla, e il testo dettato apparirà nell'area di input attiva. Oppure premi `Alt + Space` per iniziare a dettare e di nuovo per interrompere.

Sono supportati quattro backend di dettatura (i programmi che eseguono la trascrizione), e gli stessi tasti di scelta rapida funzionano con tutti. Scegline uno tramite _Setup > Dictation > Engine_ nel menu di Omarchy. Selezionare un backend lo installa se necessario e lo rende quello predefinito per la dettatura.

| Backend | Come funziona | Impostazioni |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Il predefinito nelle nuove installazioni in ogni altra lingua, dove premere `Alt + Space` per la prima volta lo installa (un download di 65MB). Usa l'elaborazione cloud senza download di modelli offline | La sua finestra delle impostazioni, dove scegli l'elaborazione cloud o locale. Viene mantenuto aggiornato da `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Il predefinito nelle nuove installazioni in arabo, cinese, olandese, inglese, francese, tedesco, greco, italiano, giapponese, coreano, polacco, portoghese, spagnolo e vietnamita, e riconosce da solo quale di queste lingue stai parlando. Funziona interamente sulla tua macchina, senza account né servizi in background. Un download di 430MB, più circa 440MB su Intel Panther Lake, dove gira sulla NPU. Elimina anche gli "um" e le false partenze | Niente da configurare. Digita tutto in una volta quando ti fermi, oppure mentre parli con _Setup > Dictation > Live_. I nomi nella finestra in cui detti vengono scritti correttamente, perché legge la finestra mentre parli, senza memorizzare né inviare nulla. Elenca altri nomi e termini che sbaglia in _Setup > Dictation > Words_, uno per riga. Mentre ascolta, la musica e i video si mettono in pausa, un'icona del microfono compare nella barra superiore e un bagliore segue la tua voce lungo la parte inferiore della finestra |
| [Voxtype](https://voxtype.io/) | Funziona sulla tua macchina. Carica un modello inglese di base che occupa 150MB | Cambia il modello con `voxtype setup model`, e le altre impostazioni in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Funziona sulla tua macchina. Scarica il suo modello vocale durante la configurazione e gira come servizio utente `hex.service` | Apri la sua finestra dall'icona nel vassoio nella barra superiore o eseguendo `hex` per cambiare il modello e le altre impostazioni |

Esegui `omarchy default dictation` per vedere quale è selezionato.

Alcune cose da sapere sui tasti:

- `Right Alt` avvia la dettatura anche quando viene usato insieme a un altro modificatore, quindi usa `Left Alt` per i tasti di scelta rapida che richiedono Alt.
- Sui layout di tastiera in cui `Right Alt` è AltGr, incluso quando passi a un layout di questo tipo, tienilo premuto da solo per un momento per dettare. AltGr premuto insieme a un altro tasto continua a digitare il suo carattere.
- Selezionare Superwhisper disabilita il suo tasto di scelta rapida a pressione prolungata e imposta il suo interruttore su `Ctrl + Alt + Space`, mantenendolo separato dai tasti di registrazione di Omarchy. Superwhisper richiede almeno un tasto di scelta rapida di registrazione proprio, e il suo tasto di scelta rapida per l'annullamento resta disponibile. Non è necessaria alcuna configurazione di Superwhisper in `~/.config/hypr/`.
- Se hai configurato la dettatura prima che `Alt + Space` diventasse il predefinito, potresti avere ancora `F9` per il push-to-talk o `Super + Ctrl + X` per attivare o disattivare la dettatura. Anche il pannello degli agenti usa `Super + Ctrl + X`. Per liberare quei tasti per le app e per il pannello, rimuovi eventuali associazioni legacy della dettatura in _Setup > Keyboard > Keybindings_.

Per i tuoi tasti di scelta rapida e i tuoi script, usa `omarchy dictation start`, `omarchy dictation stop` e `omarchy dictation toggle`. Il backend selezionato gestisce la registrazione e la trascrizione.

### Aggiungere un altro backend

Altri backend possono integrarsi senza modificare Omarchy:

- Fornisci un eseguibile chiamato `omarchy-dictation-<backend>` sul `PATH` che accetti `start`, `stop` e `toggle` e risponda prontamente, con uno stato diverso da zero in caso di errore. `stop` deve avere esito positivo quando il provider è inattivo o non disponibile.
- Fornisci `omarchy-install-dictation-<backend>` per la configurazione; `omarchy default dictation <backend>` lo avvia. Configura il provider e chiama `omarchy-dictation-use <backend>` dopo una configurazione riuscita, il che arresta il backend precedente e salva la selezione.
- I nomi dei backend usano lettere minuscole, cifre e trattini.
- Aggiungi una voce di menu in `setup.dictation.engine` tramite un'estensione del menu di Omarchy per chiamare quel selettore.
- L'integrazione desktop opzionale può risiedere in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
