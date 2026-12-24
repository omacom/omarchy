# FAQ

Brevi risposte alle domande che le persone si pongono nelle prime settimane, con un link al capitolo che racconta tutto per intero. Se qualcosa è rotto, anziché ignoto, vedi [Risoluzione dei problemi](50-troubleshooting.md).

## Primo giorno

### Come apro il menu o avvio un'app?

Premi `Super + Space`. Si apre il menu di Omarchy, che è anche il launcher delle applicazioni: inizia a digitare il nome di un'app e premi `Enter`. `Super + Alt + Space` mostra ogni app in una griglia. Vedi [finestre e spazi di lavoro](08-navigation.md).

### Come chiudo una finestra?

`Super + W`. Vedi [finestre e spazi di lavoro](08-navigation.md) per spostare, ridimensionare e tutto il resto.

### Come vedo tutte le scorciatoie da tastiera?

`Super + K` mostra tutte le principali sullo schermo. Vedi [scorciatoie da tastiera](10-hotkeys.md) per il riferimento completo.

### Come installo un'app?

Scegli _Install > Package_ nel menu di Omarchy e digita il suo nome. Se non è lì, prova _Install > AUR_. Vedi [installazione e rimozione del software](17-other-packages.md).

### Come mi libero di tutto il software extra?

Se non vuoi programmi come Obsidian o LibreOffice o qualsiasi altra cosa preinstallata, puoi rimuoverla molto facilmente:

- **Un pacchetto alla volta:** esegui _Remove > Package_ per vedere ogni pacchetto installato. Seleziona quelli che vuoi rimuovere con `Tab`, poi rimuovi tutto ciò che hai selezionato con `Return`.
- **App web:** usa _Remove > Web App_ per rimuovere qualsiasi app web preinstallata che non vuoi.
- **Tutto in una volta:** esegui _Remove > Preinstalls_ per eliminare tutti gli extra preinstallati (app web, TUI e applicazioni opzionali) in un colpo solo. Le scorciatoie che le avviavano spariscono con loro, quindi ti resta una base pulita di associazioni da riempire con le tue in _Setup > Keyboard > Keybindings_.

### Come annullo un aggiornamento andato male?

Riavvia dallo snapshot che Omarchy ha creato prima dell'aggiornamento. Vedi [snapshot di sistema](48-system-snapshots.md).

### Come cambio la mia password?

_Update > Password_ nel menu di Omarchy cambia insieme la password di accesso e quella del disco. Vedi [sicurezza](49-security.md#changing-your-passwords).

### Come uso Omarchy accanto a Windows?

Vedi [dual boot con Windows](04-dual-boot-install.md). Per eseguire Windows dentro Omarchy, invece, vedi [VM Windows](24-windows-vm.md).

## Tastiera, orologio e regione

### Come passo da un layout di tastiera all'altro?

Scegli i layout che vuoi in _Setup > Keyboard > Keyboard Inputs_ nel menu di Omarchy, poi premi `Super + I` per scorrerli e `Super + Shift + I` per tornare indietro. La barra superiore mostra il layout attuale quando ne hai più di uno, e puoi anche fare clic su di esso per cambiare. Vedi [Tastiera, mouse, trackpad](35-keyboard-mouse-trackpad.md).

### Come cambio il formato dell'orologio in 12 ore?

Fai clic con il pulsante destro del mouse sull'orologio nella barra superiore per scorrere i formati comuni, inclusi quelli a 12 ore. Puoi anche impostare il formato direttamente:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Questo visualizzerà domenica 10:55 AM.

### Come cambio il fuso orario?

Esegui _Setup > Region > Timezone_ nel menu di Omarchy e scegli dall'elenco. Se il fuso orario è giusto ma l'orologio stesso è sfasato, _Update > Time_ riavvia per te la sincronizzazione dell'ora.

## Rete e dischi

### Come cambio il mio DNS, condivido il mio Wi-Fi o controllo la velocità della mia connessione?

Il DNS si trova in _Setup > Network > DNS_, _Setup > Network > QR Code_ mostra un codice che un telefono può scansionare per connettersi al tuo Wi-Fi, e _Trigger > Speed Test > Network Speed Test_ misura la tua connessione. Vedi [rete](36-networking.md).

### Come controllo quanto è veloce il mio disco?

_Trigger > Speed Test > Disk Speed Test_ misura in tempo reale la velocità di lettura e scrittura del tuo disco, oppure `omarchy disk speedtest` dal terminale.

## Stampanti e schermi

### Come aggiungo una stampante?

La stampa è configurata e attiva fin da subito, ma le stampanti in rete non compaiono da sole, quindi devi aggiungere ciascuna manualmente:

1. Apri _Print Settings_ dalla griglia delle app (`Super + Alt + Space`).
2. Scegli _Add_ e dagli un momento per cercare. Una stampante collegata via USB e la maggior parte delle stampanti di rete vengono trovate automaticamente.
3. Se la tua non è nell'elenco, scegli _Network Printer > Internet Printing Protocol (ipp)_ e inserisci il suo indirizzo. Il display della stampante stessa o la sua pagina web ti diranno qual è, di solito qualcosa come `192.168.1.50` con una coda `ipp/print`.
4. Scegli _Forward_ e seleziona un driver. Una stampante moderna funziona al meglio con il profilo senza driver _IPP Everywhere_, mentre una più vecchia richiede il driver specifico del modello.

Fai clic con il pulsante destro del mouse su una stampante e scegli _Set as Default_ per stabilire quale le app useranno per prima, e _Properties_ per impostare formato carta, fronte-retro e qualità.

Stampare su un file PDF funziona anche senza alcuna stampante.

### Come faccio a far funzionare altoparlanti + webcam sul mio Apple Studio Display?

Verrebbe da pensare che tutto dovrebbe funzionare semplicemente collegando l'USB-C, ma purtroppo non è così. La soluzione che ho trovato per farlo funzionare in modo affidabile è usare [il cavo WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Poi altoparlanti e webcam funzionano alla perfezione.

Il controllo della luminosità per gli schermi Apple (sia Studio sia XDR) è integrato, sui normali tasti di luminosità della tastiera. Vedi [monitor](34-monitors.md#apple-displays).

## File

### Come cambio dove vengono salvati screenshot o registrazioni dello schermo?

Gli screenshot salvati vanno per impostazione predefinita in `~/Pictures/Screenshots`. Per usare un'altra directory, aggiungi questo a un file in `~/.config/uwsm/env.d/` (come `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Puoi fare lo stesso per le registrazioni dello schermo usando `OMARCHY_SCREENRECORD_DIR`.

Omasnap, lo strumento per gli screenshot, crea automaticamente la sua directory per gli screenshot. Crea tu stesso la directory per le registrazioni dello schermo, poi riavvia Omarchy perché la modifica abbia effetto.
