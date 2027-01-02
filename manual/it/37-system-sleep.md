# Alimentazione, sospensione e ibernazione

Questo capitolo spiega come la tua macchina risparmia energia: il profilo energetico attivo, la sospensione (sleep, con la tua sessione conservata in memoria) e l'ibernazione (la tua sessione salvata su disco e la macchina spenta). La sospensione è attiva per impostazione predefinita. L'ibernazione si configura con un solo comando. Se una delle due non si comporta bene sul tuo hardware, puoi disattivarla.

### Profili energetici

Un profilo energetico bilancia prestazioni e durata della batteria. Su un portatile, Omarchy ricorda il tuo profilo separatamente per quando sei collegato alla corrente e quando vai a batteria, e passa dall'uno all'altro quando colleghi e scolleghi l'alimentatore. Appena installato, significa prestazioni su AC e bilanciato a batteria.

Il modo più rapido per cambiarlo è il pannello di alimentazione nella barra superiore (`Super + Ctrl + P`), che elenca i profili offerti dalla tua macchina. Se il tuo portatile ha un tasto per le prestazioni, li scorre tutti. Sui portatili supportati imposta anche un limite di carica, con una ricarica al 100% per quando sei in viaggio.

![Il pannello di alimentazione che mostra carica della batteria, stato di salute, una giornata di cronologia della batteria e i tre profili energetici](images/power-panel.webp)

Dal terminale:

| Command | What it does |
| --- | --- |
| `omarchy powerprofiles list` | Mostra i profili offerti dalla tua macchina |
| `omarchy powerprofiles set autodetect power-saver` | Imposta il profilo per lo stato in cui ti trovi in questo momento |
| `omarchy powerprofiles set battery power-saver` | Imposta il profilo per uno stato per nome, senza scollegare niente |

Qualsiasi profilo tu scelga sarà quello che ritroverai la prossima volta che ti troverai in quello stato.

Su una macchina con pochissima memoria, o che deve dedicare tutto ciò che ha a un singolo lavoro, puoi eseguire Omarchy senza barra superiore, pannelli e animazioni. Vedi [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Attiva/disattiva la sospensione

La sospensione si trova nel menu di sistema, sotto _System_ nel menu di Omarchy o con `Super + Esc`. Anche chiudere il coperchio di un portatile a batteria sospende il sistema (vedi [monitors](34-monitors.md#extending-and-mirroring-laptop-displays) per sapere cosa fa il coperchio quando sei collegato alla corrente).

Se la sospensione non funziona in modo affidabile sulla tua macchina, esegui `omarchy toggle suspend` nel terminale per nascondere l'opzione dal menu di sistema. Lo stesso comando la ripristina.

### Attiva/disattiva l'ibernazione

L'ibernazione non viene configurata finché non lo chiedi:

1. Assicurati di avere spazio su disco. L'ibernazione crea un volume `/swap` sull'unità di avvio grande quanto la tua RAM, quindi su una macchina da 32GB ti serviranno sempre almeno 32GB liberi.
2. Esegui `omarchy hibernation setup` nel terminale.
3. Cerca l'opzione di ibernazione nel menu di sistema (_System_ o `Super + Esc`) e verifica se funziona in modo affidabile sul tuo sistema.

Se non funziona, rimuovila di nuovo con `omarchy hibernation remove`.

L'ibernazione funziona con entrambi i bootloader (systemd-boot o Limine), ma non mentre [Secure Boot](49-security.md#secure-boot) è attivo, e non è disponibile sui Mac Apple Silicon.

### NVIDIA DGX Spark e altre macchine GB10

Sulle macchine NVIDIA GB10, come DGX Spark e ASUS Ascent GX10, sospensione e ibernazione sono disattivate, come in DGX OS di NVIDIA, perché non è ancora stato dimostrato che lo sleep funzioni su quell'hardware. L'attivazione/disattivazione della sospensione e la configurazione dell'ibernazione lì non si applicano.

Per riattivare comunque lo sleep, rimuovi `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` con `sudo rm`. La sospensione torna così nel menu e l'ibernazione può essere configurata come sulle altre macchine. Eseguire `sudo omarchy apply hardware --install-user "$USER"` ripristina il file.
