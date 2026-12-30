# Estrazione del testo e dettatura

Due modi per ottenere testo senza digitarlo: estrarlo da qualsiasi cosa sullo schermo, oppure dettarlo.

### Estrazione del testo

Premi `Super + Ctrl + Print Screen` per selezionare una regione dello schermo da cui estrarre il testo. Tesseract, un motore OCR (riconoscimento del testo) open source, convertirà poi rapidamente quella selezione in testo e la inserirà negli appunti. Poi ti basta premere `Super + V` per incollare. Si trova anche sotto _Trigger > Capture_ nel menu Omarchy, insieme al resto degli [strumenti di cattura](14-screenshots-recording.md).

È molto utile per recuperare indirizzi dai piè di pagina delle immagini o numeri di telefono incorporati nei titoli dei siti web.

![Una notifica che conferma che il testo della selezione è stato copiato negli appunti](images/text-extraction.webp)

### Dettatura

Tieni premuto `Right Alt` e parla, e il testo dettato appare nell'area di input attiva. Oppure premi `Alt + Space` per iniziare a dettare e di nuovo per interrompere.

Sono supportati quattro backend di dettatura (i programmi che eseguono la trascrizione) e le stesse scorciatoie funzionano con tutti. Scegline uno tramite _Setup > Dictation > Engine_ nel menu Omarchy. Selezionando un backend, questo viene installato se necessario e impostato come predefinito per la dettatura.

| Backend | Come funziona | Impostazioni |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Il predefinito nelle installazioni nuove in ogni altra lingua, con elaborazione cloud senza download di modelli offline | La sua finestra di impostazioni, in cui scegli l'elaborazione cloud o locale. Viene mantenuto aggiornato da `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Il predefinito nelle installazioni nuove in arabo, cinese, olandese, inglese, francese, tedesco, greco, italiano, giapponese, coreano, polacco, portoghese, spagnolo e vietnamita, e riconosce da solo quale di queste lingue stai parlando. Funziona interamente sulla tua macchina, senza account né servizi in background. Un download di 430MB, più circa 440MB su Intel Panther Lake, dove gira sulla NPU. Elimina anche gli "um" e i falsi inizi | Niente da configurare. Digita tutto in una volta quando smetti, oppure mentre parli con _Setup > Dictation > Live_. I nomi nella finestra in cui detti vengono scritti correttamente, perché legge la finestra mentre parli, senza memorizzare né inviare nulla. Elenca altri nomi e termini che sbaglia sotto _Setup > Dictation > Words_, uno per riga. Mentre ascolta, musica e video si mettono in pausa, nella barra superiore compare un'icona del microfono e un bagliore segue la tua voce lungo il bordo inferiore della finestra |
| [Voxtype](https://voxtype.io/) | Funziona sulla tua macchina. Carica un modello inglese di base che occupa 150MB | Cambia il modello con `voxtype setup model` e le altre impostazioni in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Funziona sulla tua macchina. Scarica il suo modello vocale durante la configurazione e gira come servizio utente `hex.service` | Apri la sua finestra dall'icona di sistema nella barra superiore oppure eseguendo `hex` per cambiare il modello e le altre impostazioni |

Esegui `omarchy default dictation` per vedere quale è selezionato.

Alcune cose da sapere sui tasti:

- `Right Alt` avvia la dettatura anche quando viene usato insieme a un altro modificatore, quindi usa `Left Alt` per le scorciatoie che richiedono Alt.
- Nei layout di tastiera in cui `Right Alt` è AltGr, anche quando passi a un layout di questo tipo, tienilo premuto da solo per un momento per dettare. AltGr premuto insieme a un altro tasto digita comunque il suo carattere.
- Selezionando Superwhisper, la sua scorciatoia di pressione prolungata viene disattivata e il suo interruttore viene impostato su `Ctrl + Alt + Space`, mantenendolo separato dai tasti di registrazione di Omarchy. Superwhisper richiede almeno una scorciatoia di registrazione propria e la sua scorciatoia di annullamento resta disponibile. Non è necessaria alcuna configurazione di Superwhisper in `~/.config/hypr/`.
- Se hai configurato la dettatura prima che `Alt + Space` diventasse l'impostazione predefinita, potresti avere ancora `F9` per il push-to-talk o `Super + Ctrl + X` per attivare/disattivare la dettatura. Anche il pannello degli agenti usa `Super + Ctrl + X`. Per liberare quei tasti per le app e per il pannello, rimuovi eventuali associazioni di dettatura obsolete sotto _Setup > Keyboard > Keybindings_.

Per le tue scorciatoie e i tuoi script, usa `omarchy dictation start`, `omarchy dictation stop` e `omarchy dictation toggle`. Il backend selezionato gestisce la registrazione e la trascrizione.

### Aggiungere un altro backend

I backend aggiuntivi possono integrarsi senza modificare Omarchy:

- Fornisci un eseguibile chiamato `omarchy-dictation-<backend>` su `PATH` che accetti `start`, `stop` e `toggle` e termini prontamente, con uno stato diverso da zero in caso di errore. `stop` deve avere esito positivo quando il provider è inattivo o non disponibile.
- Fornisci `omarchy-install-dictation-<backend>` per la configurazione; `omarchy default dictation <backend>` lo avvia. Configura il provider e chiama `omarchy-dictation-use <backend>` dopo una configurazione riuscita, che arresta il backend precedente e salva la selezione.
- I nomi dei backend usano lettere minuscole, cifre e trattini.
- Aggiungi una voce di menu sotto `setup.dictation.engine` tramite un'estensione del menu Omarchy per richiamare quel selettore.
- L'integrazione desktop facoltativa può risiedere in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
