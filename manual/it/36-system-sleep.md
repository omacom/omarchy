# Sospensione del sistema

Omarchy abilita la sospensione per impostazione predefinita, e l'ibernazione una volta configurata, ma se hai problemi con una delle due sulla tua macchina, puoi disattivarle.

Sulle macchine NVIDIA GB10, come DGX Spark e ASUS Ascent GX10, la sospensione e l'ibernazione sono disattivate, come lo sono in DGX OS di NVIDIA, perché non è ancora stato dimostrato che la sospensione funzioni su quell'hardware. L'opzione per attivare/disattivare la sospensione e la configurazione dell'ibernazione non si applicano lì. Per riattivare la sospensione, rimuovi `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` con `sudo rm`; la voce Sospendi tornerà quindi nel menu e l'ibernazione potrà essere configurata come sulle altre macchine. Eseguire `sudo omarchy apply hardware --install-user "$USER"` ripristina il file.

### Profili energetici

Su un laptop, Omarchy ricorda il tuo profilo energetico separatamente per quando sei collegato alla corrente e quando vai a batteria, e passa dall'uno all'altro quando colleghi e scolleghi l'alimentatore. Di fabbrica significa prestazioni con l'alimentazione da rete e bilanciato a batteria.

Il modo più rapido per cambiarlo è il pannello energetico nella barra superiore (`Super + Ctrl + P`), che elenca i profili offerti dalla tua macchina. Sui laptop supportati imposta anche un limite di carica, con una ricarica fino al 100% per quando viaggi.

Puoi vedere cosa offre la tua macchina con `omarchy powerprofiles list`, e impostare quello che vuoi per lo stato in cui sei attualmente con `omarchy powerprofiles set autodetect power-saver`. Per impostare l'altro stato senza scollegare nulla, indicalo direttamente: `omarchy powerprofiles set battery power-saver`. Qualunque tu scelga è quello che ritroverai la prossima volta che sarai in quello stato.

### Attivare/disattivare la sospensione

Attivi/disattivi la sospensione eseguendo `omarchy toggle suspend` dal terminale. Questo si limita a mostrare/nascondere l'opzione in _Sistema_ (o `Super + Esc`), così puoi verificare se funziona in modo affidabile sul tuo sistema. In caso contrario, puoi nasconderla di nuovo con lo stesso comando.

### Attivare/disattivare l'ibernazione

Configuri l'ibernazione eseguendo `omarchy hibernation setup` dal terminale (non è disponibile sui Mac con Apple Silicon). L'ibernazione crea un sottovolume /swap sull'unità di avvio della dimensione della tua RAM fisica installata, quindi assicurati di avere spazio libero in abbondanza. Su una macchina da 32GB, avrai sempre bisogno di oltre 32GB liberi per questo volume. L'ibernazione funziona sia con systemd-boot sia con Limine, ma non quando [Secure Boot](48-security.md#secure-boot) è attivo.

Una volta configurata, vedrai l'opzione di ibernazione in _Sistema_ (o `Super + Esc`), così puoi verificare se funziona in modo affidabile sul tuo sistema. In caso contrario, puoi rimuoverla di nuovo eseguendo `omarchy hibernation remove`.
