# Estrazione del testo e dettatura

Due modi per ottenere del testo senza digitarlo: estrarlo da qualsiasi cosa sullo schermo, oppure dettarlo a voce.

### Estrazione del testo

Premi `Super + Ctrl + Print Screen` per selezionare un'area sullo schermo da cui estrarre il testo. Tesseract, un motore OCR (riconoscimento del testo) open source, convertirà poi rapidamente quella selezione in testo e la inserirà negli appunti. A quel punto ti basta premere `Super + V` per incollare. Si trova anche sotto _Trigger > Capture_ nel menu di Omarchy, insieme al resto degli [strumenti di cattura](14-screenshots-recording.md).

È molto utile per prendere al volo indirizzi dai piè di pagina delle immagini o numeri di telefono incorporati nei titoli dei siti web.

![Una notifica che conferma che il testo dalla selezione è stato copiato negli appunti](images/text-extraction.webp)

### Dettatura

Tieni premuto `Right Alt` e parla, e il testo dettato apparirà nell'area di inserimento attiva. Oppure premi `Alt + Space` per iniziare a dettare e di nuovo per fermarti.

Sono supportati due backend di dettatura (i programmi che si occupano della trascrizione), e gli stessi tasti di scelta rapida funzionano con entrambi. Scegline uno tramite _Setup > Dictation > Engine_ nel menu di Omarchy. Selezionare un backend lo installa se necessario e lo imposta come predefinito per la dettatura.

| Backend | Come funziona | Impostazioni |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Il predefinito nelle nuove installazioni in ogni altra lingua, dove premere `Alt + Space` per la prima volta lo installa (un download di 65MB). Usa l'elaborazione cloud senza download di modelli offline | La sua finestra delle impostazioni, dove scegli l'elaborazione cloud o locale. Viene mantenuto aggiornato da `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Il predefinito nelle nuove installazioni in arabo, cinese, olandese, inglese, francese, tedesco, greco, italiano, giapponese, coreano, polacco, portoghese, spagnolo e vietnamita, e capisce da solo quale di queste lingue stai parlando. Funziona interamente sulla tua macchina, senza account né servizi in background. Un download di 430MB, più circa 440MB su Intel Panther Lake, dove gira sulla NPU. Elimina anche gli "ehm" e le false partenze | Niente da configurare. Digita tutto in una volta quando ti fermi, oppure mentre parli con _Setup > Dictation > Live_. I nomi presenti nella finestra in cui detti vengono scritti correttamente, perché legge la finestra mentre parli, senza memorizzare né inviare nulla. Elenca altri nomi e termini che sbaglia sotto _Setup > Dictation > Words_, uno per riga. Mentre ascolta, la musica e i video si mettono in pausa, un'icona a forma di microfono appare nella barra superiore e un bagliore segue la tua voce lungo la parte inferiore della finestra |

Esegui `omarchy default dictation` per vedere quale è selezionato.

Alcune cose da sapere sui tasti:

- `Right Alt` avvia la dettatura anche quando viene usato insieme a un altro modificatore, quindi usa `Left Alt` per le scorciatoie che richiedono Alt.
- Sui layout di tastiera in cui `Right Alt` è AltGr, anche quando un layout di questo tipo è uno a cui passi, tienilo premuto da solo per un momento per dettare. AltGr premuto insieme a un altro tasto continua a digitare il suo carattere.
- Selezionare Superwhisper disabilita la sua scorciatoia a pressione prolungata e imposta la sua attivazione/disattivazione su `Ctrl + Alt + Space`, mantenendola separata dai tasti di registrazione di Omarchy. Superwhisper richiede almeno una scorciatoia di registrazione propria, e la sua scorciatoia di annullamento resta disponibile. Non è necessaria alcuna configurazione di Superwhisper in `~/.config/hypr/`.
- Se hai configurato la dettatura prima che `Alt + Space` diventasse il predefinito, potresti avere ancora `F9` per il push-to-talk o `Super + Ctrl + X` per attivare/disattivare la dettatura. Anche il pannello degli agenti usa `Super + Ctrl + X`. Per liberare quei tasti per le app e per il pannello, rimuovi eventuali associazioni legacy della dettatura sotto _Setup > Keyboard > Keybindings_.

Per le tue scorciatoie e i tuoi script, usa `omarchy dictation start`, `omarchy dictation stop` e `omarchy dictation toggle`. Il backend selezionato gestisce la registrazione e la trascrizione.

### Aggiungere un altro backend

Altri backend possono integrarsi senza modificare Omarchy:

- Fornisci un eseguibile chiamato `omarchy-dictation-<backend>` su `PATH` che accetti `start`, `stop` e `toggle` e termini prontamente, con uno stato diverso da zero in caso di errore. `stop` deve avere successo quando il provider è inattivo o non disponibile.
- Fornisci `omarchy-install-dictation-<backend>` per la configurazione; `omarchy default dictation <backend>` lo avvia. Configura il provider e chiama `omarchy-dictation-use <backend>` dopo una configurazione riuscita, il che arresta il backend precedente e salva la selezione.
- I nomi dei backend usano lettere minuscole, cifre e trattini.
- Aggiungi una voce di menu sotto `setup.dictation.engine` tramite un'estensione del menu di Omarchy per richiamare quel selettore.
- L'integrazione desktop opzionale può risiedere in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
