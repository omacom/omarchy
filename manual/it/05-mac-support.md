# Supporto Mac

Omarchy funziona su entrambi i tipi di Mac, ma le due installazioni hanno poco in comune:

- **[Mac Apple Silicon](#omarchy-for-apple-silicon)** (M1, M2, M3 e MacBook Neo) si installano da macOS, e Omarchy vive accanto a macOS.
- **[Mac Intel](#intel-macs)** si installano da una chiavetta USB come un PC, e Omarchy sostituisce macOS.

Hai ricevuto un avviso su Omarchy Mac? Vai a [Arrivi da Omarchy Mac](#coming-from-omarchy-mac).

## Omarchy per Apple Silicon

Omarchy per Apple Silicon è una soluzione ufficiale Omacom. Si installa accanto a macOS, e scegli tra i due quando il Mac si avvia.

Funziona su questi Mac:

| Mac | Chip |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

I Mac M4 e più recenti non sono ancora supportati. Il supporto per M4 è in fase di test sul canale edge e arriverà prossimamente. Il programma di installazione controlla il tuo Mac prima di modificare qualsiasi cosa.

Su qualsiasi Mac Apple Silicon, inclusi M4 e più recenti, puoi eseguire Omarchy in una macchina virtuale con [Try Omarchy](https://github.com/omacom/try-omarchy).

### Cosa ti serve

- macOS 15 Sequoia o successivo, e un account amministratore
- Spazio libero su disco per Omarchy. Il programma di installazione suggerisce una dimensione e ti permette di modificarla.
- Un backup del tuo Mac, alimentazione e una connessione a internet. L'installazione scarica diversi gigabyte.

### Installazione

Si installa da macOS. macOS resta sul disco e non serve alcuna unità USB.

1. Procurati l'Omarchy Installer. Installalo con [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/omarchy
   ```

   Oppure scaricalo da [omarchy.org](https://omarchy.org/#install) e aprilo.

2. Esegui il programma di installazione. Controlla il tuo Mac, ti mostra il piano e fa spazio a Omarchy riducendo la partizione macOS.
3. Quando la prima fase è terminata, completa la configurazione in macOS Recovery, mentre il programma di installazione ti guida: spegni, tieni premuto il pulsante di accensione finché non appare "Loading startup options", scegli Omarchy e segui i passaggi.
4. Al primo avvio, scegli la password che crittografa il disco di Omarchy. Non c'è una chiave di recupero: se dimentichi la password, i tuoi file Omarchy non potranno essere recuperati.

### Passare da Omarchy a macOS e viceversa

Spegni, poi tieni premuto il pulsante di accensione finché non appaiono le opzioni di avvio e scegline una.

### Da sapere

- Sui MacBook M1 e M2, riattiva dal sonno aprendo il coperchio o premendo il pulsante di accensione.
- Le nuove installazioni partono sul [canale](47-updates.md#four-channels) edge. C'è un canale stable come su ogni altra macchina Omarchy: cambialo in _Update > Channel_ nel menu Omarchy.
- Ibernazione e Secure Boot non sono disponibili sui Mac Apple Silicon.
- Domande o problemi: chiedi nel [Discord](https://discord.gg/tXFUdasqhY).

Il [README del programma di installazione](https://github.com/omacom/omarchy-mac-installer#readme) copre i canali di rilascio, l'aggiornamento del programma di installazione e la rimozione di Omarchy.

## Mac Intel

In un semplice test, un MacBook Pro del 2019 ha guadagnato il 36% in prestazioni solo installando Omarchy.

![La stessa suite di test che finisce in 396 secondi su macOS e 253 secondi su Omarchy](images/macbook-omarchy.webp)

Su un Mac Intel, Omarchy deve essere l'**unico** OS installato. Durante l'installazione, l'unità viene cancellata e macOS non sarà più avviabile. Puoi comunque ripristinare macOS in seguito tramite Internet Recovery, se lo desideri.

### Installazione su un Mac Intel

Leggi prima [Installazione di Omarchy](02-getting-started.md) e tieni pronta la chiavetta USB con l'ISO x86. Poi ci sono due parti specifiche per Mac: permettere al Mac di avviarsi da USB, e partire dalla chiavetta.

#### 1. Disattiva Secure Boot

Secure Boot di Apple deve essere disattivato per avviare sia la chiavetta USB sia Omarchy stesso:

1. Spegni il Mac.
2. Accendilo e premi e tieni premuto _immediatamente_ `Cmd + R` finché non vedi apparire la schermata di caricamento.
3. Seleziona il tuo utente e inserisci la password se richiesto.
4. Una volta nella schermata di recupero, scegli _Utilities > Startup Security Utility_ dalla barra dei menu.
5. Inserisci la password quando richiesto per autenticarti.
6. Scegli **No Security** dalle opzioni Secure Boot.
7. Scegli **Allow booting from external or removable media** dalle opzioni External Boot.

#### 2. Avvia l'installazione

1. Inserisci la chiavetta USB.
2. Riavvia il Mac e premi e tieni premuto _immediatamente_ `Option` finché non vedi una schermata con i dispositivi di avvio.
3. Seleziona il dispositivo EFI Boot arancione.
4. Procedi con l'[installazione come al solito](02-getting-started.md).

Il programma di installazione rileva l'hardware Mac e applica automaticamente le correzioni necessarie:

- Driver e firmware Wi-Fi Broadcom.
- Il driver della fotocamera FaceTime HD sulle macchine con un Broadcom 1570. Il suo firmware viene scaricato da Apple una volta che il Mac è online, dato che il programma di installazione funziona offline.
- Il driver della tastiera SPI sui modelli MacBook che ne hanno bisogno, e una correzione per la sospensione NVMe per quegli stessi modelli.

### Quali Mac Intel funzionano, e quanto bene

Ciò che funziona dipende soprattutto da quale chip di sicurezza Apple ha il Mac.

| Mac | Modello | Chip | Cosa aspettarti |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2011) | A1278 (MacBookPro8,1) | None | Configurato automaticamente |
| MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) | A1706 | T1 | Touch Bar e audio non funzionano |
| MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) | A1708 | T1 | Touch Bar e audio non funzionano |
| MacBook Pro 15-inch (2016) | A1707 | T1 | Touch Bar e audio non funzionano |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | None | Vedi [sotto](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Configurato automaticamente |
| MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) | A1989 | T2 | Configurato automaticamente |
| MacBook Pro 15-inch (2018) | A1990 | T2 | Configurato automaticamente |
| MacBook Air (Retina, 13-inch, 2018) | A1932 | T2 | Configurato automaticamente |
| Mac mini (2018) | A1998 | T2 | Configurato automaticamente |
| MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) | A2159 | T2 | Configurato automaticamente |
| MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) | A2178 | T2 | Configurato automaticamente |
| MacBook Pro 15-inch (2019) | A1990 | T2 | Configurato automaticamente |
| iMac (Retina 5K, 27-inch, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Configurato automaticamente |
| MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) | A2265 | T2 | Configurato automaticamente |
| MacBook Pro 15-inch (2020) | A1990 | T2 | Configurato automaticamente |

Il chip T1 è stato usato solo nei modelli MacBook Pro di prima generazione con Touch Bar, da fine 2016. Il chip T2 è arrivato nel 2017 ed è durato fino al passaggio ad Apple Silicon nel 2020.

Sui modelli T2, il programma di installazione configura automaticamente il kernel `linux-t2` con patch, la configurazione audio T2, il firmware Wi-Fi/Bluetooth Broadcom di Apple e il controllo delle ventole tramite `t2fanrd`. La Touch Bar funziona con il supporto in stile Boot Camp integrato nel kernel.

La community lavora costantemente sulle lacune rimanenti, quindi se una è un problema per te, unisciti a #omarchy-on-other nel [Discord](https://discord.gg/tXFUdasqhY) e verifica se c'è una correzione aggiornata.

#### iMac Retina 5K (2017)

L'iMac da 27 pollici del 2017 non ha un chip T2, quindi il programma di installazione lo configura come gli altri Mac Intel. Ha questi problemi noti:

- Lo schermo non funziona alla sua risoluzione nativa 5120×2880: il pannello è composto da due tile, e il driver di serie ne illumina solo una.
- L'audio non funziona.
- Il controllo della luminosità non ha alcun effetto.
- Il sonno blocca la macchina, e solo un ciclo di spegnimento e riaccensione la recupera.

Un patcher della community per questo modello corregge schermo, audio e luminosità: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### La fotocamera FaceTime HD

Due cose da sapere sulla fotocamera integrata sui Mac Intel:

**Funziona solo dopo che il Mac è stato online.** Il firmware della fotocamera viene scaricato da Apple. Il download parte all'avvio e viene ritentato ogni 15 minuti mentre il problema è la rete; se il file di Apple è cambiato, si ferma e attende un aggiornamento Omarchy. Se la fotocamera non appare:

| Comando | Cosa fa |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Dice perché il download è fallito |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Riprova il download |

Se il download è terminato ma la fotocamera ancora non c'è, riavvia per caricare il driver.

**Chiudi le app della fotocamera prima di ibernare.** Il driver della fotocamera blocca la macchina se è caricato quando il Mac iberna, quindi Omarchy lo scarica prima, e non può essere scaricato mentre un'app ha la fotocamera aperta. In quel caso l'ibernazione viene annullata con una notifica che indica l'app: chiudila e iberna di nuovo. Questo include l'ibernazione automatica con batteria critica, e suspend-then-hibernate, che viene rifiutata prima che sospenda. La sospensione ordinaria viene rifiutata dal driver stesso mentre la fotocamera è aperta, senza una notifica.

## Arrivi da Omarchy Mac

Omarchy Mac, il precedente Omarchy per Mac Apple Silicon, ora fa parte di Omarchy per Apple Silicon, e ogni Mac che lo eseguiva è supportato. La tua installazione attuale continua a funzionare, e i suoi pacchetti di sistema continuano ad aggiornarsi, ma non riceve più aggiornamenti Omarchy.

Non c'è una scadenza e non c'è un aggiornamento sul posto: fai il backup, rimuovi la vecchia installazione, installi da zero e ripristini. I passaggi da 2 a 5 avvengono in macOS, quindi apri questa pagina sul telefono prima di riavviare.

1. **Fai il backup da Omarchy, fuori dal Mac.** La rimozione della vecchia installazione la cancella, e macOS non può leggere il disco Omarchy. Copia la tua cartella home su un'unità esterna o su un altro computer, incluse chiavi SSH e GPG, profili del browser e lavoro non pushato. Salva l'elenco dei pacchetti con `pacman -Qqe > ~/packages.txt`. Fai il backup anche di macOS, dato che sia la rimozione sia l'installazione ridimensionano il suo disco.
2. **Avvia il Mac in macOS.** Spegni, tieni premuto il pulsante di accensione finché non appaiono le opzioni di avvio, e scegli macOS.
3. **Installa l'Omarchy Installer** come mostrato in [Installazione](#installing).
4. **Rimuovi la vecchia installazione.** Apri l'Omarchy Installer e scegli _Installation > Remove Omarchy_. Mostra cosa eliminerà e restituisce lo spazio a macOS. Se non riconosce la tua installazione, si ferma senza modificare il disco. Chiedi aiuto in [Discord](https://discord.gg/tXFUdasqhY) invece di eliminare le partizioni a mano, cosa che può cancellare macOS.
5. **Installa Omarchy per Apple Silicon** con il programma di installazione.
6. **Ripristina i tuoi file.** Riporta le impostazioni un pezzo alla volta invece di copiare tutta `~/.config` sopra i nuovi valori predefiniti, dato che le vecchie impostazioni possono sovrascriverli.
