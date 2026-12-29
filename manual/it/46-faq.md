# FAQ

### Come passo da un layout di tastiera all'altro?

Scegli i layout che vuoi in _Setup > Keyboard > Keyboard Inputs_ nel menu di Omarchy, poi premi `Super + I` per scorrerli in avanti e `Super + Shift + I` per tornare indietro. La barra mostra il layout attuale quando ne hai più di uno, e puoi anche farci clic sopra per cambiarlo. Vedi [Tastiera, mouse, trackpad](34-keyboard-mouse-trackpad.md) per saperne di più.

### Come imposto il formato dell'orologio a 12 ore?

Fai clic con il pulsante destro sull'orologio nella barra per scorrere i formati più comuni, inclusi quelli a 12 ore. Puoi anche impostare il formato direttamente:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Verrà visualizzato domenica 10:55 AM.

### Come cambio il mio fuso orario?

Avvia _Setup > Region > Timezone_ nel menu di Omarchy e scegli dall'elenco. Se il fuso orario è giusto ma l'orologio stesso è sfasato, _Update > Time_ riavvia per te la sincronizzazione dell'ora.

### Come cambio il mio DNS, condivido il mio Wi-Fi o controllo la velocità della mia connessione?

Si trova tutto in [rete](35-networking.md).

### Come controllo quanto è veloce il mio disco?

_Trigger > Speed Test > Disk Speed Test_ misura in tempo reale la velocità di lettura e scrittura del tuo disco, oppure usa `omarchy disk speedtest` dal terminale.

### Come aggiungo una stampante?

La stampa è già configurata e attiva fin da subito, e ogni stampante la aggiungi tu da _Print Settings_ nel launcher delle applicazioni (`Super + Alt + Space`).

Scegli _Add_ e dagli un attimo per cercare: una stampante collegata via USB e la maggior parte delle stampanti di rete vengono trovate per te. Se la tua non è nell'elenco, scegli _Network Printer > Internet Printing Protocol (ipp)_ e inserisci il suo indirizzo: il display della stampante stessa o la sua pagina web ti diranno qual è, di solito qualcosa come `192.168.1.50` con una coda `ipp/print`. _Forward_ ti propone poi un driver: una stampante moderna funziona meglio con il profilo senza driver _IPP Everywhere_, mentre una più vecchia vuole il driver specifico del modello.

Fai clic con il pulsante destro su una stampante e scegli _Set as Default_ per stabilire quale devono usare per prima le tue applicazioni, e _Properties_ per impostare formato della carta, duplex e qualità.

La rilevazione automatica, con cui le stampanti in rete compaiono senza essere aggiunte, è temporaneamente disattivata mentre viene rielaborata: ecco perché il primo passaggio qui sopra tocca a te invece di essere automatico. Stampare su un file PDF funziona anche senza alcuna stampante.

### Come cambio dove vengono salvati screenshot e registrazioni dello schermo?

Gli screenshot salvati vanno per impostazione predefinita in `~/Pictures/Screenshots`. Per usare un'altra directory, aggiungi questo a un file sotto `~/.config/uwsm/env.d/` (come `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Puoi fare lo stesso per le registrazioni dello schermo usando `OMARCHY_SCREENRECORD_DIR`.

Omasnap crea automaticamente la sua directory per gli screenshot. La directory per le registrazioni dello schermo creala tu, poi riavvia Omarchy perché l'una o l'altra modifica all'ambiente abbia effetto.

### Come faccio funzionare altoparlanti e webcam sul mio Apple Studio Display?

Verrebbe da pensare che tutto debba funzionare semplicemente collegando l'USB C, ma purtroppo non è così. La soluzione che ho trovato per farlo funzionare in modo affidabile è usare [il cavo WJESOG DisplayPort + USB-A => USB-C](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/). A quel punto altoparlanti e webcam funzionano a meraviglia.

Ricorda che in Omarchy hai il controllo della luminosità integrato per i display Apple (sia Studio sia XDR) usando i normali tasti di luminosità sulla tastiera.

### Come mi libero di tutto il software in più?

Se non vuoi programmi come Obsidian o LibreOffice o qualsiasi altra roba preinstallata, puoi rimuoverla molto facilmente.

Avvia _Remove > Package_ per vedere tutti i pacchetti installati. Poi puoi selezionare con tab qualsiasi pacchetto tu voglia rimuovere e avviare la rimozione di tutto ciò che hai selezionato con return.

E puoi usare _Remove > Web App_ dal menu di Omarchy per rimuovere qualsiasi web app preinstallata che non vuoi.

Oppure avvia _Remove > Preinstalls_ per eliminare in un colpo solo tutti gli extra preinstallati: web app, TUI e applicazioni facoltative. Le scorciatoie che le avviavano spariscono insieme a loro, così ti resta una lavagna pulita di associazioni da riempire con le tue in `~/.config/hypr/bindings.lua`.

---

Per errori e cose che non funzionano, vedi [la sezione Risoluzione dei problemi](45-troubleshooting.md).
