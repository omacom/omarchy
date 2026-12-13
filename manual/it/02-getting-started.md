# Installare Omarchy

Su un Mac con Apple Silicon, l'installazione avviene invece da macOS, senza ISO né chiavetta USB. Vedi [Omarchy per Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon).

Sulle altre macchine supportate, Omarchy si installa da una chiavetta USB in meno di un minuto sulle macchine moderne più veloci e in non più di 5 minuti anche su un computer più vecchio. L'installazione è sempre completamente crittografata, e un'installazione su disco intero cancella l'unità selezionata, quindi assicurati di fare un backup prima di usarne una esistente!

1. [Scarica la ISO di Omarchy](https://omarchy.org/) per la tua macchina (vedi [quale ISO](#which-iso) qui sotto).
2. Copiala su una chiavetta USB. Usa [Rufus](https://rufus.ie/) su Windows, [balenaEtcher](https://etcher.balena.io/) su Mac, oppure [caligula](https://github.com/ifd3f/caligula) su Linux.
3. Disattiva **Secure Boot** nelle impostazioni UEFI (la schermata del firmware che i PC più vecchi chiamano BIOS), ma lascia attivo **TPM 2.0**. Omarchy supporta Secure Boot, ma la chiavetta USB stessa non può ancora avviarsi con questa funzione attiva, quindi lo [configuri](49-security.md#secure-boot) una volta installato Omarchy.
4. Avvia dalla chiavetta.
5. Rispondi alle domande di configurazione e confermale così:

![La tabella di riepilogo dell'installer con le tue risposte, con Sì e "No, cambiala" sotto](images/install-config.webp)

6. Seleziona un'unità per l'installazione, rilassati e guarda lo spettacolo dell'installazione.

![L'installer che segnala che Omarchy è stato installato in 2.51 secondi, con un pulsante Reboot Now](images/install-done.webp)

Ora sei pronto per Omarchy!

Non sei pronto per installare? Premi `Space` sulla schermata di benvenuto dell'installer per provare il desktop Omarchy completo senza toccare i tuoi dischi. L'hardware e i driver della tua macchina vengono configurati per la sessione, così puoi provare davvero Wi-Fi, audio, temi e app.

### Quale ISO

Esistono tre ISO, quindi scegli quella per la tua macchina:

- **x86** per PC con processore Intel o AMD.
- **ARM** per NVIDIA DGX Spark, i laptop RTX Spark di ASUS e Dell e Raspberry Pi 4.
- **Snapdragon** per laptop con processore Qualcomm Snapdragon.

Nella Cina continentale, scarica invece le ISO dell'edizione China da [omarchy.cn](https://omarchy.cn/).

### Disco intero o dual boot

L'installer offre due tipi di installazione:

- Un'**installazione su disco intero** occupa l'intera unità e la cancella.
- Un'**installazione nello spazio libero** mette Omarchy nello spazio non allocato di un'unità. È così che fai dual boot accanto a Windows o a un altro OS. Prima dovrai disattivare BitLocker in Windows. Vedi [installazione in dual boot](04-dual-boot-install.md).

### Usa una tastiera cablata o a 2.4ghz!

La crittografia dell'intero disco non ti permetterà di inserire la password da una tastiera Bluetooth all'avvio, proprio come non puoi usare una tastiera Bluetooth per entrare nel BIOS su un PC. Ti servirà una tastiera che usi un dongle a 2.4ghz oppure un cavo (che comunque è molto meglio per la latenza!). Personalmente adoro la [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Installare per un altro proprietario

Se stai configurando una macchina per qualcun altro (un familiare, un nuovo dipendente, un acquirente), non dovresti rispondere alle domande personali al posto suo. Premi `Ctrl + C` nella primissima schermata dell'installer (la selezione della tastiera) e Omarchy proporrà invece di preparare la macchina per un altro proprietario.

Il sistema si installa subito, ma tutta la configurazione personale (layout della tastiera, nome utente, password) viene rinviata al primo avvio della macchina. L'unità resta comunque crittografata e la password che il nuovo proprietario sceglie a quel primo avvio diventa anche la password di crittografia.

Anche una macchina che hai già usato può essere ceduta senza reinstallare. Vedi [reimpostare il computer](49-security.md).

### Installazioni non presidiate

La ISO può anche installarsi completamente da sola, senza tastiera e senza procedura guidata, quando riceve la sua configurazione su una seconda unità. È il modo per trattare Omarchy come un'immagine di base per VM e macchine di un parco dispositivi. Vedi [installazioni non presidiate](06-unattended-installs.md).

### Crittografia

Non c'è alcuna opzione per installare senza crittografia. È la scelta sicura e responsabile per qualsiasi computer che possa essere perso o rubato. Non vuoi che chiunque abbia accesso al tuo hardware possa arrivare ai tuoi dati!

Per una macchina che deve avviarsi senza nessuno lì a digitare la password del disco, come una macchina remota o una che hai affidato a un agent, attiva invece [Accesso senza password](49-security.md#passwordless-login).

### Lingua

Omarchy parla 50 lingue, lo stesso insieme di omarchy.org, e l'inglese è l'impostazione predefinita. Per cambiarla, apri il menu di Omarchy e vai in _Impostazioni > Regione > Lingua_, oppure esegui `omarchy language <code>` in un terminale (`omarchy language list` mostra i codici). Il menu, il desktop e le notifiche di Omarchy cambiano lingua immediatamente, e anche ogni app che apri dopo segue. Le app già aperte cambiano quando le riavvii.

![Il menu di Omarchy che passa tra inglese, catalano, greco, polacco e singalese](images/language-menu.webp)

Per mantenere la lingua ma scrivere date, orari, numeri, denaro, unità e formati della carta come si fa in un'altra regione (inglese con date europee e orologio a 24 ore, per esempio), scegli una regione in _Impostazioni > Regione > Formati_, dove ogni scelta mostra un esempio, oppure esegui `omarchy region formats <code>` (`omarchy region formats list` mostra i codici). _Come la lingua_ torna ai formati propri della lingua. Come un cambio di lingua, si applica alle app che apri dopo.

Omarchy è disponibile in due edizioni. L'edizione China ha i mirror cinesi di Omarchy (i server da cui gli aggiornamenti vengono scaricati) e app che funzionano nella Cina continentale al posto di quelle bloccate, con le loro scorciatoie da tastiera. L'edizione globale è tutto il resto. L'installer sceglie l'edizione China in base a un fuso orario della Cina continentale.

Per cambiarla, scegli _China_ o _Global_ in _Impostazioni > Regione > Edizione_, oppure esegui `omarchy region set cn` o `omarchy region set global`. Aggiunge subito le app e le scorciatoie da tastiera dell'edizione e aggiorna il sistema dai suoi mirror; gli strumenti per sviluppatori come npm, pip e Go seguono dopo il prossimo riavvio.

### Aiuto se sei bloccato

Se sei bloccato, di solito puoi trovare qualcuno disposto ad aiutare nel canale _#omarchy-help_ sul [Discord della community](https://omarchy.org/discord).
