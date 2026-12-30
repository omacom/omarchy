# Estrazione del testo e dettatura

Due modi per ottenere testo senza digitarlo: estrarlo da qualsiasi cosa sia sullo schermo, oppure dirlo a voce.

### Estrazione del testo

Premi `Super + Ctrl + Print Screen` per selezionare una regione dello schermo da cui estrarre il testo. Tesseract, un motore OCR (riconoscimento del testo) open source, convertirà poi rapidamente quella selezione in testo e la metterà negli appunti. Poi ti basta premere `Super + V` per incollare. Si trova anche in _Trigger > Capture_ nel menu di Omarchy, insieme agli altri [strumenti di cattura](14-screenshots-recording.md).

È molto utile per catturare indirizzi dai piè di pagina delle immagini o numeri di telefono incorporati nei titoli dei siti web.

![Una notifica che conferma che il testo della selezione è stato copiato negli appunti](images/text-extraction.webp)

### Dettatura

Tieni premuto `Right Alt` e parla, e il testo dettato apparirà nell'area di input attiva. Oppure premi `Alt + Space` per iniziare a dettare e di nuovo per fermarti.

Sono supportati quattro backend di dettatura (i programmi che eseguono la trascrizione), e le stesse scorciatoie funzionano con tutti quanti. Scegline uno in _Setup > Defaults > Dictation_ nel menu di Omarchy. Selezionare un backend lo installa se necessario e lo rende quello predefinito per la dettatura.

| Backend | Come funziona | Impostazioni |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Il predefinito nelle installazioni nuove in ogni altra lingua, con elaborazione nel cloud senza download di modelli offline | La sua finestra delle impostazioni, dove scegli tra elaborazione nel cloud o locale. Viene mantenuto aggiornato da `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Il predefinito nelle installazioni nuove in arabo, cinese, olandese, inglese, francese, tedesco, greco, italiano, giapponese, coreano, polacco, portoghese, spagnolo e vietnamita, e capisce da solo quale di queste lingue stai parlando. Gira interamente sulla tua macchina, senza account né servizi in background. Un download da 430MB, più circa 440MB su Intel Panther Lake, dove gira sulla NPU. Elimina anche gli "ehm" e i falsi inizi | Niente da configurare. Scrive mentre parli, oppure tutto in una volta quando ti fermi con `omarchy dictation live off`. Mentre ascolta, la musica e i video si mettono in pausa, nella barra superiore compare un'icona a forma di microfono e un bagliore segue la tua voce lungo il bordo inferiore della finestra |
| [Voxtype](https://voxtype.io/) | Gira sulla tua macchina. Carica un modello inglese di base che occupa 150MB | Cambia il modello con `voxtype setup model`, e le altre impostazioni in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Gira sulla tua macchina. Scarica il suo modello vocale durante la configurazione e gira come servizio utente `hex.service` | Apri la sua finestra dall'icona nel vassoio nella barra superiore oppure eseguendo `hex` per cambiare il modello e le altre impostazioni |

Esegui `omarchy default dictation` per vedere quale è selezionato.

Alcune cose da sapere sui tasti:

- `Right Alt` avvia la dettatura anche quando viene usato insieme a un altro modificatore, quindi usa `Left Alt` per le scorciatoie che richiedono Alt.
- Nei layout di tastiera in cui `Right Alt` è AltGr, anche quando passi a un layout di quel tipo, tienilo premuto da solo per un momento per dettare. AltGr premuto insieme a un altro tasto continua a digitare il suo carattere.
- Selezionare Superwhisper disattiva la sua scorciatoia a pressione prolungata e imposta la sua scorciatoia di attivazione/disattivazione su `Ctrl + Alt + Space`, tenendola separata dai tasti di registrazione di Omarchy. Superwhisper richiede almeno una scorciatoia di registrazione propria, e la sua scorciatoia di annullamento resta disponibile. Non serve nessuna configurazione di Superwhisper in `~/.config/hypr/`.
- Se hai configurato la dettatura prima che `Alt + Space` diventasse il predefinito, potresti avere ancora `F9` per il push-to-talk o `Super + Ctrl + X` per attivare/disattivare la dettatura. Anche il pannello degli agenti usa `Super + Ctrl + X`. Per liberare quei tasti per le app e il pannello, rimuovi eventuali associazioni legacy della dettatura in _Setup > Keyboard > Keybindings_.

Per le tue scorciatoie e i tuoi script, usa `omarchy dictation start`, `omarchy dictation stop` e `omarchy dictation toggle`. Il backend selezionato si occupa della registrazione e della trascrizione.

### Aggiungere un altro backend

Altri backend possono integrarsi senza modificare Omarchy:

- Fornisci un eseguibile chiamato `omarchy-dictation-<backend>` sul `PATH` che accetti `start`, `stop` e `toggle` e risponda prontamente, con uno stato diverso da zero in caso di errore. `stop` deve riuscire quando il provider è inattivo o non disponibile.
- Fornisci `omarchy-install-dictation-<backend>` per la configurazione; `omarchy default dictation <backend>` lo avvia. Configura il provider e chiama `omarchy-dictation-use <backend>` dopo una configurazione riuscita, il che ferma il backend precedente e salva la selezione.
- I nomi dei backend usano lettere minuscole, cifre e trattini.
- Aggiungi una voce al menu Defaults tramite un'estensione del menu di Omarchy per richiamare quel selettore.
- L'integrazione opzionale con il desktop può trovarsi in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
