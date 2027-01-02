# FAQ

Risposte brevi alle domande che le persone fanno nelle prime settimane, con un link al capitolo che racconta tutto per esteso. Se qualcosa è rotto invece che sconosciuto, vedi [Risoluzione dei problemi](50-troubleshooting.md).

## Primo giorno

### Come apro il menu o avvio un'app?

Premi `Super + Space`. Si apre il menu Omarchy, che fa anche da launcher delle app: inizia a digitare il nome di un'app e premi `Enter`. `Super + Alt + Space` mostra ogni app come una griglia. Vedi [finestre e workspace](08-navigation.md).

### Come chiudo una finestra?

`Super + W`. Vedi [finestre e workspace](08-navigation.md) per spostare, ridimensionare e tutto il resto.

### Come vedo tutte le scorciatoie da tastiera?

`Super + K` mostra sullo schermo tutte le principali. Vedi [scorciatoie da tastiera](10-hotkeys.md) per il riferimento completo.

### Come installo un'app?

Scegli _Install > Package_ nel menu Omarchy e digita il suo nome. Se non c'è, prova _Install > AUR_. Vedi [installare e rimuovere software](17-other-packages.md).

### Come mi libero di tutto il software extra?

Se non vuoi programmi come Obsidian o LibreOffice o qualsiasi altra roba preinstallata, puoi rimuoverla molto facilmente:

- **Un pacchetto alla volta:** esegui _Remove > Package_ per vedere ogni pacchetto installato. Seleziona quelli che vuoi rimuovere con `Tab`, poi rimuovi tutto ciò che hai selezionato con `Return`.
- **Web app:** usa _Remove > Web App_ per rimuovere qualsiasi web app preinstallata che non vuoi.
- **Tutto in una volta:** esegui _Remove > Preinstalls_ per spazzare via tutti gli extra preinstallati (web app, TUI e applicazioni opzionali) in un colpo solo. Le scorciatoie che le avviavano spariscono insieme a loro, così ti resta una lavagna pulita di associazioni da riempire con le tue in _Setup > Keyboard > Keybindings_.

### Come annullo un aggiornamento andato male?

Riavvia dallo snapshot che Omarchy ha creato prima dell'aggiornamento. Vedi [snapshot di sistema](48-system-snapshots.md).

### Come cambio la mia password?

_Update > Password_ nel menu Omarchy cambia insieme la password di accesso e la password del disco. Vedi [sicurezza](49-security.md#changing-your-passwords).

### Come uso Omarchy accanto a Windows?

Vedi [dual boot con Windows](04-dual-boot-install.md). Per eseguire invece Windows dentro Omarchy, vedi [Windows VM](24-windows-vm.md).

## Tastiera, orologio e regione

### Come passo da un layout di tastiera all'altro?

Scegli i layout che vuoi in _Setup > Keyboard > Layouts_ nel menu Omarchy, poi premi `Super + I` per scorrere tra loro e `Super + Shift + I` per tornare indietro. La barra superiore mostra il layout corrente quando ne hai più di uno, e puoi anche cliccarla per cambiare. Vedi [Tastiera, Mouse, Trackpad](35-keyboard-mouse-trackpad.md).

### Come cambio il formato dell'orologio in 12 ore?

Fai clic con il tasto destro sull'orologio nella barra superiore per scorrere tra i formati comuni, inclusi quelli a 12 ore. Puoi anche impostare il formato direttamente:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Questo mostrerà Domenica 10:55 AM.

### Come cambio il mio fuso orario?

Esegui _Setup > Region > Timezone_ nel menu Omarchy e scegli dall'elenco. Quando viaggi, Omarchy nota che l'ora locale è diversa e ti propone di cambiarla. Se il fuso orario è giusto ma l'orologio stesso è fuori sincrono, _Update > Time_ riavvia per te la sincronizzazione dell'ora.

## Rete e dischi

### Come cambio il mio DNS, condivido il mio Wi-Fi o controllo la velocità della mia connessione?

Il DNS si trova in _Setup > Network > DNS_, _Setup > Network > QR Code_ mostra un codice che un telefono può scansionare per connettersi al tuo Wi-Fi, e _Trigger > Speed Test > Network_ misura la tua connessione. Vedi [gestione della rete](36-networking.md).

### Come controllo quanto è veloce il mio disco?

_Trigger > Speed Test > Disk_ misura in tempo reale la velocità di lettura e scrittura del tuo disco, oppure `omarchy disk speedtest` dal terminale.

## Stampanti e schermi

### Come aggiungo una stampante?

La stampa è configurata e attiva fin da subito, ma le stampanti in rete non compaiono da sole, quindi devi aggiungere ciascuna manualmente:

1. Apri _Print Settings_ dalla griglia delle app (`Super + Alt + Space`).
2. Scegli _Add_ e dagli un attimo per cercare. Una stampante collegata via USB e la maggior parte delle stampanti di rete vengono trovate automaticamente.
3. Se la tua non è nell'elenco, scegli _Network Printer > Internet Printing Protocol (ipp)_ e inserisci il suo indirizzo. Il display della stampante stessa o la sua pagina web ti diranno qual è, di solito qualcosa come `192.168.1.50` con una coda `ipp/print`.
4. Scegli _Forward_ e seleziona un driver. Una stampante moderna funziona al meglio con il profilo senza driver _IPP Everywhere_, mentre una più vecchia richiede il driver specifico del modello.

Fai clic con il tasto destro su una stampante e scegli _Set as Default_ per scegliere quale le tue app devono usare per prima, e _Properties_ per impostare formato carta, fronte-retro e qualità.

La stampa su un file PDF funziona anche senza alcuna stampante.

### Come faccio a far funzionare altoparlanti + webcam sul mio Apple Studio Display?

Ti verrebbe da pensare che tutto dovrebbe funzionare semplicemente collegando l'USB-C, ma purtroppo non è così. La soluzione che ho trovato per farlo funzionare in modo affidabile è usare [il cavo WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). Poi altoparlanti e webcam funzionano che è una meraviglia.

Il controllo della luminosità per i display Apple (sia Studio che XDR) è integrato, sui normali tasti di luminosità della tastiera. Vedi [monitor](34-monitors.md#apple-displays).

## File

### Come cambio dove vengono salvati gli screenshot o le registrazioni dello schermo?

Gli screenshot salvati vanno per impostazione predefinita in `~/Pictures/Screenshots`. Per usare un'altra directory, aggiungi questo a un file in `~/.config/uwsm/env.d/` (come `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Puoi fare la stessa cosa per le registrazioni dello schermo usando `OMARCHY_SCREENRECORD_DIR`.

Omasnap, lo strumento per gli screenshot, crea automaticamente la sua directory per gli screenshot. Crea tu stesso la directory per le registrazioni dello schermo, poi riavvia Omarchy perché entrambe le modifiche abbiano effetto.
