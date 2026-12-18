# Aggiornamenti

Una sola voce di menu mantiene tutto aggiornato: _Aggiorna > Omarchy_ nel menu di Omarchy (`Super + Space`), oppure `omarchy update` nel terminale. Aggiorna Omarchy stesso e ogni pacchetto presente sul sistema, e prima crea uno [snapshot](48-system-snapshots.md), così un aggiornamento andato male è sempre a un solo riavvio di distanza dall'essere annullato.

Quando è disponibile una nuova versione, a destra dell'orologio compare un'icona con una freccia circolare. Fai clic su di essa e il processo di aggiornamento si avvierà.

![L'icona di aggiornamento accanto all'orologio nella barra superiore](images/update-available.webp)

### Cosa fa un aggiornamento

Omarchy stesso è installato come normali pacchetti pacman (pacman è il gestore di pacchetti di Arch) dal [Repository dei pacchetti di Omarchy](https://github.com/omacom-io/omarchy-pkgs). Un aggiornamento:

1. Crea uno snapshot del sistema così com'è.
2. Installa [l'ultima versione di Omarchy](https://github.com/omacom/omarchy/releases) e aggiorna tutti i pacchetti di sistema dal [Mirror Arch di Omarchy](https://github.com/omacom-io/omarchy-mirror).
3. Esegue eventuali migrazioni in sospeso, i piccoli script che allineano la tua configurazione esistente alla nuova versione.
4. Aggiorna i pacchetti dall'[AUR](https://aur.archlinux.org/), se ne hai installati.

### Non aggiornare direttamente con pacman o yay

Se hai già familiarità con Arch, potresti essere tentato di eseguire semplicemente `pacman -Syu` o `yay -Syu` da solo. Ma così perderesti lo snapshot, le migrazioni e gli aggiornamenti di configurazione che Omarchy esegue insieme ai nuovi pacchetti. Ecco perché Omarchy blocca un aggiornamento diretto del sistema e ti indirizza invece a `omarchy update`. (Se sai davvero cosa stai facendo, la protezione ti dirà come aggirarla per una singola transazione.)

### Annullare aggiornamenti andati male

Se hai un problema dopo un aggiornamento, riporta il sistema allo snapshot creato subito prima di esso. Scegli _Sistema > Snapshot_ nel menu di Omarchy, oppure tieni premuto `Space` mentre la macchina si avvia, e scegli lo snapshot precedente all'aggiornamento. Sulle installazioni più vecchie che si avviano con Limine, premi un tasto qualsiasi all'avvio di Limine e scegli lì lo snapshot. Vedi [snapshot di sistema](48-system-snapshots.md) per la procedura completa, incluso cosa fare quando la macchina non si avvia affatto.

Se a essere danneggiati sono i tuoi file di configurazione piuttosto che l'aggiornamento, vedi [reimpostare i valori predefiniti](44-dotfiles.md#resetting-to-the-defaults).

### Aggiornamenti del firmware

I tuoi pacchetti non sono l'unica cosa che diventa obsoleta. Molti laptop e periferiche distribuiscono firmware per BIOS, SSD e dock tramite il Linux Vendor Firmware Service, e _Aggiorna > Firmware_ nel menu di Omarchy scaricherà e installerà tutto ciò che è in attesa per il tuo hardware. La prima volta che lo esegui installa `fwupd`. Molti firmware possono essere scritti solo durante un riavvio, quindi non sorprenderti se te ne viene chiesto uno.

Quando devi modificare un'impostazione nel BIOS stesso, tieni premuto `Alt` nel menu di sistema (`Super + Escape`) e _Riavvia_ si trasforma in _Riavvia nel BIOS_, che riavvia direttamente nella configurazione del firmware senza dover premere il tasto giusto all'avvio. Dal terminale, è `omarchy system firmware`.

### Quattro canali

Un canale decide quanto sono recenti i tuoi aggiornamenti. La maggior parte delle persone dovrebbe restare su stable.

| Canale | Cosa ottieni | A chi è rivolto |
| --- | --- | --- |
| stable | Le [versioni ufficiali](https://github.com/omacom/omarchy/releases/), più il [mirror Arch stabile di Omarchy](https://github.com/omacom-io/omarchy-mirror), che resta un mese indietro rispetto agli ultimi pacchetti Arch, così le nuove incompatibilità vengono intercettate prima che ti causino problemi | Tutti. Le nuove installazioni partono da qui (edge su Apple Silicon, dove puoi scegliere stable sotto _Aggiorna > Canale_). |
| RC | La release candidate della prossima versione principale, per la convalida finale | Chiunque voglia aiutare con gli ultimi ritocchi. Vieni a trovarci in #omarchy-release-candidates su Discord. |
| edge | Le ultime build di sviluppo di Omarchy e gli ultimi pacchetti Arch non appena sono disponibili | Persone esperte di Linux che sanno come ripristinare un sistema che ha problemi e vogliono aiutare a individuare i problemi in anticipo. |
| dev | Omarchy collegato direttamente a un checkout git del codice sorgente in `~/omarchy`, combinato con i pacchetti edge | Utenti Linux esperti che lavorano direttamente su Omarchy e sono disposti a tollerare rotture. |

Passa da un canale all'altro usando _Aggiorna > Canale_ dal menu di Omarchy, oppure `omarchy channel set <stable|rc|edge|dev>` nel terminale, con `omarchy channel current` per vedere dove ti trovi.

### Cambiare kernel

Il kernel è il cuore di Linux, la parte che comunica con il tuo hardware. Omarchy avvia il proprio kernel `linux-omarchy`, ma puoi mantenerne altri installati accanto a esso, come il kernel Arch standard `linux` o una build sperimentale che stai testando.

Quando ce n'è più di uno, _Aggiorna > Kernel_ nel menu di Omarchy li elenca con un segno di spunta accanto a quello che si avvia per impostazione predefinita. Scegline un altro, inserisci la password una volta, e si avvierà dopo il prossimo riavvio. Gli altri kernel restano nel menu di avvio, così puoi comunque sceglierne uno manualmente se il nuovo predefinito ti dà problemi.

Nel terminale:

- `omarchy kernel` mostra il predefinito attuale.
- `omarchy kernel list` mostra cosa è installato.
- `omarchy kernel set <kernel>` cambia.
