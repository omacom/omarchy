# Alimentazione, Sospensione e Ibernazione

Questo capitolo spiega come la tua macchina risparmia energia: il profilo energetico in cui funziona, la sospensione (sleep, con la sessione conservata in memoria) e l'ibernazione (la sessione salvata su disco e la macchina spenta). La sospensione è attiva per impostazione predefinita. Per configurare l'ibernazione basta un comando. Se una delle due si comporta male sul tuo hardware, puoi disattivarla.

### Profili energetici

Un profilo energetico bilancia prestazioni e durata della batteria. Su un portatile, Omarchy ricorda il profilo separatamente per quando sei collegato alla corrente e per quando vai a batteria, e passa dall'uno all'altro quando colleghi e scolleghi l'alimentazione. Di fabbrica significa prestazioni con l'alimentazione da rete e bilanciato a batteria.

Il modo più rapido per cambiarlo è il pannello di alimentazione nella barra superiore (`Super + Ctrl + P`), che elenca i profili offerti dalla tua macchina. Sui portatili supportati imposta anche un limite di carica, con una ricarica completa al 100% per quando viaggi.

![Il pannello di alimentazione che mostra carica della batteria, stato di salute, un giorno di cronologia della batteria e i tre profili energetici](images/power-panel.webp)

Dal terminale:

| Comando | Cosa fa |
| --- | --- |
| `omarchy powerprofiles list` | Mostra i profili offerti dalla tua macchina |
| `omarchy powerprofiles set autodetect power-saver` | Imposta il profilo per lo stato in cui ti trovi attualmente |
| `omarchy powerprofiles set battery power-saver` | Imposta il profilo per uno stato indicandolo per nome, senza scollegare niente |

Qualsiasi cosa tu scelga è ciò che ritroverai la prossima volta che sarai in quello stato.

Su una macchina con pochissima memoria, o su una che deve dare tutto ciò che ha a un singolo lavoro, puoi eseguire Omarchy senza barra superiore, pannelli e animazioni. Vedi [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Attiva/disattiva la sospensione

La sospensione si trova nel menu di sistema, in _System_ nel menu di Omarchy o con `Super + Esc`. Anche chiudere il coperchio di un portatile quando vai a batteria sospende (vedi [monitor](34-monitors.md#extending-and-mirroring-laptop-displays) per cosa fa il coperchio quando sei collegato alla corrente).

Se la sospensione non funziona in modo affidabile sulla tua macchina, esegui `omarchy toggle suspend` nel terminale per nascondere l'opzione dal menu di sistema. Lo stesso comando la ripristina.

### Attiva/disattiva l'ibernazione

L'ibernazione non è configurata finché non sei tu a chiederlo:

1. Assicurati di avere spazio su disco. L'ibernazione crea un volume `/swap` sul disco di avvio della dimensione della tua RAM, quindi su una macchina da 32GB ti serviranno sempre più di 32GB liberi.
2. Esegui `omarchy hibernation setup` nel terminale.
3. Cerca l'opzione di ibernazione nel menu di sistema (_System_ o `Super + Esc`) e verifica se funziona in modo affidabile sul tuo sistema.

Se non funziona, rimuovila di nuovo con `omarchy hibernation remove`.

L'ibernazione funziona con entrambi i bootloader (systemd-boot o Limine), ma non mentre [Secure Boot](49-security.md#secure-boot) è attivo, e non è disponibile sui Mac Apple Silicon.

### NVIDIA DGX Spark e altre macchine GB10

Sulle macchine NVIDIA GB10, come DGX Spark e ASUS Ascent GX10, sospensione e ibernazione sono disattivate, come lo sono nel DGX OS di NVIDIA, perché non è ancora stato dimostrato che lo sleep funzioni su quell'hardware. L'interruttore per la sospensione e la configurazione dell'ibernazione lì non si applicano.

Per riattivare comunque lo sleep, rimuovi `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` con `sudo rm`. La sospensione torna quindi nel menu e l'ibernazione può essere configurata come sulle altre macchine. Eseguire `sudo omarchy apply hardware --install-user "$USER"` rimette il file al suo posto.
