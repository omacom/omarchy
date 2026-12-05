# Per iniziare

Omarchy si installa usando una ISO. Puoi scegliere tra un'installazione su disco intero, che occupa l'intero disco, o un'installazione nello spazio libero, che mette Omarchy nello spazio non allocato su un disco — è così che fai il dual boot accanto a Windows o a un altro OS (vedi [installazione in dual-boot](50-dual-boot-install.md) — nota che prima dovrai disattivare BitLocker in Windows). In entrambi i casi, l'installazione è sempre completamente crittografata, e l'opzione su disco intero cancellerà il disco selezionato, quindi assicurati di fare un backup prima di usarne uno esistente!

Su un Mac con Apple Silicon, installi invece da macOS, senza ISO né chiavetta USB. Vedi [Omarchy per Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon).

[Scarica l'ISO di Omarchy](https://omarchy.org/) prima, mettila su una chiavetta USB (usa [Rufus](https://rufus.ie/) su Windows, [balenaEtcher](https://etcher.balena.io/) su Mac, o [caligula](https://github.com/ifd3f/caligula) su Linux), e avvia dalla chiavetta.

Ci sono tre ISO, quindi scegli quella per la tua macchina:

- **x86** per PC con un processore Intel o AMD.
- **ARM** per NVIDIA DGX Spark, i laptop RTX Spark di ASUS e Dell, e Raspberry Pi 4.
- **Snapdragon** per laptop con un processore Qualcomm Snapdragon.

Nella Cina continentale, scarica invece le ISO dell'edizione cinese da [omarchy.cn](https://omarchy.cn/).

Omarchy supporta Secure Boot, e lo [configuri](48-security.md#secure-boot) una volta installato Omarchy. La chiavetta USB stessa non può ancora avviarsi con Secure Boot attivo, quindi disattiva **Secure Boot** nelle impostazioni UEFI prima di avviare dalla chiavetta, ma lascia **TPM 2.0** attivo.

Non sei pronto per installare? Premi `Space` nella schermata di benvenuto dell'installer per provare l'intero desktop Omarchy senza toccare i tuoi dischi. L'hardware e i driver della tua macchina vengono configurati per la sessione, così puoi testare davvero Wi-Fi, audio, temi e app.

Poi rispondi alle domande di configurazione, e confermale così:

 ![install-config](images/install-config.webp)

Poi seleziona un disco per l'installazione, e rilassati a guardare lo spettacolo dell'installazione. Può finire in meno di un minuto sulle macchine moderne più veloci, ma non dovrebbe richiedere più di 5 minuti nemmeno su un computer più vecchio.

 ![install-done](images/install-done.webp)

Ora sei pronto per Omarchy!

### Usa una tastiera cablata o a 2.4ghz!

La crittografia dell'intero disco non ti permetterà di inserire la password da una tastiera Bluetooth all'avvio. Proprio come non puoi usare una tastiera Bluetooth per entrare nel BIOS su un PC. Ti servirà una tastiera che usi un dongle a 2.4ghz oppure un cavo (che comunque è molto meglio per la latenza!). Personalmente adoro la [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installazione per un altro proprietario

Se stai configurando una macchina per qualcun altro — un familiare, un nuovo dipendente, un acquirente — non dovresti rispondere alle domande personali al posto suo. Premi `Ctrl + C` nella primissima schermata dell'installer (la selezione della tastiera), e Omarchy proporrà invece di preparare la macchina per un altro proprietario. Il sistema si installa subito, ma tutta la configurazione personale — layout della tastiera, nome utente, password — viene rinviata al primo avvio della macchina. Il disco è comunque crittografato, e la password che il nuovo proprietario sceglie a quel primo avvio diventa anche la password di crittografia. (Anche una macchina che hai già usato può essere ceduta senza reinstallare — vedi [reimpostare il computer](48-security.md).)

### Installazioni senza intervento

L'ISO può anche installarsi completamente da sola — senza tastiera, senza procedura guidata — quando le viene fornita la sua configurazione su un secondo disco. È il modo per trattare Omarchy come un'immagine di base per VM e macchine di un parco macchine. Vedi [installazioni senza intervento](51-unattended-installs.md).

### Crittografia

Omarchy viene sempre installato con la crittografia. È la scelta sicura e responsabile per qualsiasi computer che possa essere perso o rubato. Non vuoi che chiunque abbia accesso al tuo hardware possa arrivare ai tuoi dati!

Per una macchina che deve avviarsi senza nessuno lì a digitare la password del disco, come una macchina remota o una che hai affidato a un agent, attiva invece l'[accesso senza password](48-security.md#passwordless-login).

### Lingua

Omarchy parla 50 lingue — lo stesso set di omarchy.org — e l'inglese è la lingua predefinita. Per cambiarla, apri il menu di Omarchy e vai in _Setup > Region > Language_, oppure esegui `omarchy language <code>` in un terminale (`omarchy language list` mostra i codici). Il menu, il desktop e le notifiche di Omarchy cambiano lingua immediatamente, e anche ogni applicazione che apri dopo segue. Le app già aperte cambiano quando le riavvii.

Per mantenere la lingua ma scrivere date, orari, numeri, denaro, unità di misura e formati carta come si fa in un'altra regione (inglese con date europee e orologio a 24 ore, per esempio), scegli una regione in _Setup > Region > Formats_, dove ogni scelta mostra un esempio, oppure esegui `omarchy region formats <code>` (`omarchy region formats list` mostra i codici). _Same as language_ torna ai formati propri della lingua. Come un cambio di lingua, si applica alle app che apri successivamente.

Omarchy è disponibile in due edizioni. L'edizione cinese ha i mirror cinesi di Omarchy, e app che funzionano nella Cina continentale al posto di quelle bloccate, con le loro scorciatoie; l'edizione globale è tutto il resto. L'installer sceglie l'edizione cinese in base a un fuso orario della Cina continentale. Per cambiarla, scegli _China_ o _Global_ in _Setup > Region > Edition_, oppure esegui `omarchy region set cn` o `omarchy region set global`. Aggiunge subito le app e le scorciatoie dell'edizione e aggiorna il sistema dai suoi mirror; gli strumenti per sviluppatori come npm, pip e Go seguono dopo il prossimo riavvio.

### Aiuto se sei bloccato

Se sei bloccato, di solito puoi trovare qualcuno disposto ad aiutarti nel canale _#omarchy-help_ sul [Discord della community](https://omarchy.org/discord).
