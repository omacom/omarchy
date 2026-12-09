# Estrazione di testo e dettatura

Due modi per ottenere testo senza digitarlo: estrailo da qualsiasi cosa sullo schermo, oppure dettalo a voce.

### Estrazione di testo

Premi `Super + Ctrl + Print Screen` per selezionare una regione sullo schermo da cui estrarre il testo. Tesseract, un motore OCR (riconoscimento del testo) open source, convertirà poi rapidamente quella selezione in testo e la inserirà negli appunti. Poi ti basta premere `Super + V` per incollare. Si trova anche in _Attiva > Acquisisci_ nel menu di Omarchy, insieme agli altri [strumenti di acquisizione](14-screenshots-recording.md).

È molto utile per prendere indirizzi dai piè di pagina delle immagini o numeri di telefono incorporati nei titoli dei siti web.

![Una notifica che conferma che il testo della selezione è stato copiato negli appunti](images/text-extraction.webp)

### Dettatura

Tieni premuto `Right Alt` e parla, e il testo dettato apparirà nell'area di input attiva quando lo rilasci. Oppure premi `Alt + Space` per iniziare a dettare e di nuovo per fermarti.

Sono supportati tre backend di dettatura (i programmi che eseguono la trascrizione), e le stesse scorciatoie funzionano con ognuno di essi. Scegline uno tramite _Configurazione > Predefiniti > Dettatura_ nel menu di Omarchy. Selezionare un backend lo installa se necessario e lo imposta come predefinito per la dettatura.

| Backend | Come funziona | Impostazioni |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Il predefinito nelle installazioni nuove, usa l'elaborazione cloud senza scaricare modelli offline | La sua finestra delle impostazioni, dove scegli l'elaborazione cloud o locale. Viene mantenuto aggiornato da `omarchy update` |
| [Voxtype](https://voxtype.io/) | Funziona sulla tua macchina. Carica un modello base in inglese che occupa 150MB | Cambia il modello con `voxtype setup model`, e le altre impostazioni in `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Funziona sulla tua macchina. Scarica il suo modello vocale durante la configurazione e funziona come servizio utente `hex.service` | Apri la sua finestra dall'icona nel vassoio nella barra superiore o eseguendo `hex` per cambiare il modello e altre impostazioni |

Esegui `omarchy default dictation` per vedere quale è selezionato.

Alcune cose da sapere sui tasti:

- `Right Alt` avvia la dettatura anche quando viene usato insieme a un altro modificatore, quindi usa `Left Alt` per le scorciatoie che richiedono Alt.
- Nei layout di tastiera in cui `Right Alt` è AltGr, incluso quando passi a un layout di questo tipo, tienilo premuto da solo per un momento per dettare. AltGr premuto insieme a un altro tasto digita comunque il suo carattere.
- Selezionando Superwhisper, la sua scorciatoia da tenere premuta viene disabilitata e la sua attivazione/disattivazione viene impostata su `Ctrl + Alt + Space`, mantenendola separata dai tasti di registrazione di Omarchy. Superwhisper richiede almeno una scorciatoia di registrazione propria, e la sua scorciatoia di annullamento resta disponibile. Non è necessaria alcuna configurazione di Superwhisper in `~/.config/hypr/`.
- Se hai configurato la dettatura prima che `Alt + Space` diventasse l'impostazione predefinita, potresti ancora avere `F9` per la funzione push-to-talk o `Super + Ctrl + X` per attivare/disattivare la dettatura. Anche il pannello degli agenti usa `Super + Ctrl + X`. Per liberare quei tasti per le app e per il pannello, rimuovi eventuali associazioni obsolete della dettatura in _Configurazione > Tastiera > Scorciatoie_.

Per le tue scorciatoie e i tuoi script, usa `omarchy dictation start`, `omarchy dictation stop` e `omarchy dictation toggle`. Il backend selezionato gestisce la registrazione e la trascrizione.

### Aggiungere un altro backend

Altri backend possono integrarsi senza modificare Omarchy:

- Fornisci un eseguibile chiamato `omarchy-dictation-<backend>` in `PATH` che accetti `start`, `stop` e `toggle` e risponda prontamente, con uno stato diverso da zero in caso di errore. `stop` deve riuscire quando il provider è inattivo o non disponibile.
- Fornisci `omarchy-install-dictation-<backend>` per la configurazione; `omarchy default dictation <backend>` lo avvia. Configura il provider e chiama `omarchy-dictation-use <backend>` dopo una configurazione riuscita, che ferma il backend precedente e salva la selezione.
- I nomi dei backend usano lettere minuscole, cifre e trattini.
- Aggiungi una voce al menu Predefiniti tramite un'estensione del menu di Omarchy per chiamare quel selettore.
- L'integrazione desktop opzionale può risiedere in `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
