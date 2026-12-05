# Aggiornamenti

Omarchy e i tuoi pacchetti vengono mantenuti aggiornati tramite _Aggiornamenti > Omarchy_ nel menu di Omarchy (`Super + Space`).

Omarchy stesso è installato come normali pacchetti pacman dal [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs), quindi un aggiornamento installa [l'ultima release di Omarchy](https://github.com/omacom/omarchy/releases), esegue eventuali migrazioni in sospeso per allineare il sistema all'ultima versione e aggiorna tutti i pacchetti di sistema dal [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) e da [AUR](https://aur.archlinux.org/) (se hai installato pacchetti AUR).

Quando vengono pubblicate nuove release, a destra dell'orologio comparirà un'icona con una freccia circolare. Fai clic su di essa e il processo di aggiornamento si avvierà.

![update-available](images/update-available.webp)

### Quattro canali

Omarchy viene aggiornato attraverso quattro canali: stable, RC, edge e dev. Le nuove installazioni partono dal canale stable (edge su Apple Silicon, dove puoi scegliere stable in _Aggiornamenti > Canale_), che segue le [release ufficiali](https://github.com/omacom/omarchy/releases/), oltre al [mirror Arch stabile di Omarchy](https://github.com/omacom-io/omarchy-mirror) che resta indietro di un mese rispetto alle versioni più recenti, così possiamo individuare eventuali nuove incompatibilità che richiedono modifiche alla configurazione prima che creino problemi alle persone.

Ma se vuoi aiutarci a individuare quei potenziali problemi, puoi usare il canale edge. In questo modo i tuoi pacchetti Omarchy seguiranno le build di sviluppo più recenti e potrai aggiornare ai pacchetti Arch più recenti non appena saranno disponibili. Dovresti farlo solo se hai esperienza con Linux e sai come recuperare un sistema che ha problemi.

Prima di ogni nuova release principale, effettueremo la convalida finale usando il canale RC. Se ti interessa aiutare con gli ultimi ritocchi, vieni a trovarci in #omarchy-release-candidates su Discord.

Infine, c'è il canale dev, che collega Omarchy direttamente a un checkout git del codice sorgente in `~/omarchy`, combinato con i pacchetti edge. Dovresti usare questo canale solo se sei un utente Linux esperto, lavori direttamente su Omarchy e sei disposto a tollerare rotture.

Puoi passare da un canale all'altro usando _Aggiornamenti > Canale_ dal menu di Omarchy (oppure `omarchy channel set <stable|rc|edge|dev>` nel terminale, con `omarchy channel current` per vedere dove ti trovi).

### Cambiare kernel

Omarchy avvia il proprio kernel `linux-omarchy`, ma puoi tenere installati altri kernel accanto a esso, come il kernel Arch stock `linux` o una build sperimentale che stai testando. Quando ce n'è più di uno, _Aggiornamenti > Kernel_ nel menu di Omarchy li elenca con un segno di spunta accanto a quello che si avvia per impostazione predefinita. Scegline un altro, inserisci la password una volta e si avvierà dopo il prossimo riavvio. Gli altri kernel restano nel menu di avvio, quindi puoi comunque sceglierne uno manualmente se il nuovo predefinito ti dà problemi. Nel terminale, `omarchy kernel` mostra il predefinito attuale, `omarchy kernel list` mostra cosa è installato e `omarchy kernel set <kernel>` serve per cambiarlo.

### Aggiornamenti del firmware

I tuoi pacchetti non sono l'unica cosa che diventa obsoleta. Molti portatili e periferiche distribuiscono firmware per BIOS, SSD e dock tramite il Linux Vendor Firmware Service, e _Aggiornamenti > Firmware_ nel menu di Omarchy scaricherà e installerà tutto ciò che il tuo hardware ha in attesa. La prima volta che lo esegui, installa `fwupd`. Molti firmware possono essere scritti solo durante un riavvio, quindi non sorprenderti se te ne viene chiesto uno.

Quando devi modificare un'impostazione nel BIOS stesso, tieni premuto `Alt` nel menu di sistema (`Super + Escape`) e _Riavvia_ diventa _Riavvia nel BIOS_, che riavvia direttamente nella configurazione del firmware senza dover premere il tasto giusto all'avvio. Dal terminale, il comando è `omarchy system firmware`.

### Avviso sugli aggiornamenti diretti con pacman/yay

Se hai già familiarità con Arch, potresti essere tentato di eseguire semplicemente `pacman -Syu` o `yay -Syu` da solo, ma se lo fai perderai lo snapshot, le migrazioni e gli aggiornamenti di configurazione che Omarchy esegue insieme ai nuovi pacchetti. Ecco perché Omarchy bloccherà di fatto un aggiornamento diretto del sistema e ti indirizzerà invece a `omarchy update`. (Se sai davvero cosa stai facendo, il meccanismo di protezione ti dirà come aggirarlo per una singola transazione.)

### Ripristinare aggiornamenti problematici

Se dopo un aggiornamento dovessi avere un problema, puoi ripristinare il sistema allo snapshot effettuato prima dell'aggiornamento. Nelle nuove installazioni, scegli _Sistema > Snapshot_ nel menu di Omarchy, oppure tieni premuto `Space` mentre la macchina si avvia, e scegli lo snapshot precedente all'aggiornamento. Nelle installazioni più vecchie che si avviano con Limine, premi un tasto qualsiasi all'avvio di Limine e scegli lì lo snapshot. Vedi [snapshot di sistema](47-system-snapshots.md) per rendere uno snapshot di nuovo il tuo sistema.

![bootloader](images/bootloader.webp)

Se in qualche modo i tuoi file di configurazione sono stati danneggiati, puoi anche eseguire una reinstallazione di Omarchy usando `omarchy reinstall` nel terminale. Questo reinstallerà tutti i pacchetti predefiniti di Omarchy, ti metterà su stable (edge su Apple Silicon), riporterà a una versione precedente eventuali pacchetti troppo nuovi e reimposterà tutti i file di configurazione. Nota che tutte le modifiche apportate alla configurazione utente rispetto ai valori predefiniti di Omarchy verranno sovrascritte in questo modo!
