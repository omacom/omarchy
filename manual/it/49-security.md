# Sicurezza

Omarchy prende la sicurezza estremamente sul serio. Questo vuole essere un sistema operativo che puoi usare per fare _Lavoro Vero_ nel _Mondo Reale_, dove perdere un portatile non deve trasformarsi in un'emergenza di sicurezza. Appena installato, senza che tu debba configurare nulla:

- **L'attuale ISO di Omarchy cifra il tuo sistema e i tuoi file.** Usa LUKS, la cifratura del disco standard di Linux. La password del disco protegge i tuoi file se il computer viene perso o rubato. Le installazioni più vecchie potrebbero essere state configurate senza cifratura.
- **Il firewall è attivo.** Tutto il traffico in entrata è bloccato, tranne quel poco che serve a una rete domestica. Vedi [il firewall](#the-firewall).
- **Le correzioni di sicurezza arrivano in fretta.** Arch, la distribuzione su cui è basato Omarchy, è una distribuzione rolling, quindi la correzione per qualsiasi vulnerabilità è disponibile appena viene pacchettizzata. Esegui `omarchy update` e ce l'hai.
- **Il tuo software proviene da un elenco ristretto di fonti.** Vedi [da dove proviene il tuo software](#where-your-software-comes-from).

Il resto di questo capitolo riguarda ciò che puoi cambiare: le tue password, quando il computer te le chiede, come cedere un computer ad altri e Secure Boot. Per l'accesso con impronta digitale e FIDO2, vedi [autenticazione hardware](38-hardware-authentication.md).

## Modifica delle password

Un'installazione cifrata ha due password: una sblocca l'unità all'avvio, l'altra serve per l'accesso e per `sudo`. La configurazione iniziale le rende uguali, e _Aggiorna > Password_ nel menu di Omarchy (`Super + Space`) le cambia entrambe insieme, così restano uguali. Chiede la password attuale dell'unità, poi quella nuova, cambia quella dell'unità e poi imposta la tua password di accesso in modo che corrisponda.

- Su un computer senza cifratura dell'unità, cambia solo la tua password di accesso.
- Se una modifica viene interrotta, esegui di nuovo _Aggiorna > Password_. Chiede la password che sblocca l'unità in quel momento, completa la modifica e imposta la tua password di accesso su quella.
- Per cambiare la password di un'altra unità cifrata, esegui `omarchy drive password` in un terminale.

## Sudo senza password

A volte vuoi che `sudo` smetta di chiedere, soprattutto quando un agente AI sta facendo per te un lungo tratto di lavoro sul sistema. _Configurazione > Sicurezza > Sudo senza password_ attiva questa modalità, e resta attiva, anche dopo i riavvii, finché non la disattivi. Per tutto il tempo, un'icona rossa di avviso resta accanto agli altri indicatori nella barra superiore. Cliccala, oppure esegui di nuovo il comando, per disattivare il sudo senza password. Da un terminale, il comando è `omarchy security passwordless sudo`.

Se il comando segnala un errore di autorizzazione o di pulizia, risolvilo prima di riprovare: un errore non significa che il sudo senza password sia disattivato.

Guardala con lucidità: mentre è attiva, qualsiasi cosa in esecuzione con il tuo utente può fare qualsiasi cosa come root senza che venga chiesto nulla. È proprio questo il punto, ed è anche tutto il rischio.

## Blocco del disco

Su un computer con un chip di sicurezza TPM 2.0, _Configurazione > Sicurezza > Blocco del disco_ lega il tuo disco cifrato a questo computer. Continui a digitare la stessa password del disco all'avvio, ma funziona solo insieme al chip, quindi chi estrae il disco, o lo copia, non può aprirlo con la sola password. Una nuova installazione normalmente attiva questa funzione da sola quando il computer la supporta, ma la lascia disattivata su un disco cifrato che hai preparato tu.

Attivarla ti fornisce una chiave di ripristino, a meno che il disco ne abbia già una. Salvala nel tuo gestore di password: apre il disco se il chip viene mai reimpostato o sostituito. Scegli di nuovo Blocco del disco per disattivarla, cosa che dovresti fare prima di spostare il disco su un altro computer o di sostituire la scheda madre. In un terminale, `omarchy security tpm` fa la stessa cosa.

## Accesso senza password

Alcuni computer devono avviarsi senza nessuno lì a digitare la password del disco: un computer remoto, un server domestico o uno che hai affidato a un agente. _Configurazione > Sicurezza > Accesso senza password_ inserisce nell'immagine di avvio una chiave che sblocca il disco, così il computer si avvia direttamente sul tuo desktop. Anche al risveglio dalla sospensione smette di chiedere la password. Resta attiva, con un'icona rossa di avviso nella barra superiore, finché non clicchi quell'icona o non esegui di nuovo la voce per disattivarla, cosa che rimuove la chiave dal disco.

Mentre è attiva, la cifratura non protegge più il computer da chi se ne impossessa: la chiave viaggia con lui. Attivala solo per il tempo che ti serve. (Per le installazioni automatiche di questi computer, vedi [installazioni non presidiate](06-unattended-installs.md).)

## Chiavi SSH

Ogni computer con un TPM, il chip di sicurezza integrato nella maggior parte dei portatili dal 2016, può avere una chiave SSH propria, legata a quel chip. Nessun segreto viene mai copiato tra i tuoi computer, e perdere un portatile significa rimuovere una sola chiave. Esegui `omarchy security ssh key` per vedere la chiave pubblica di questo computer. La prima volta, ne crea una.

La chiave funziona senza passphrase e senza alcuna richiesta, e il suo file è inutilizzabile su qualsiasi altro computer, quindi non può essere copiata e usata altrove. Un programma in esecuzione con il tuo utente su questo computer può comunque usarla mentre è in esecuzione. Le chiavi TPM sono ECDSA, non Ed25519, e sia GitHub sia OpenSSH le accettano.

Un computer senza TPM, come un Mac con Apple Silicon, non riceve alcuna chiave da Omarchy. Portati la tua, con una passphrase.

Per usare la chiave tra i tuoi computer, accedi con `gh auth login` per mostrare Pubblica e Revoca nel menu SSH.

1. Scegli _Configurazione > Sicurezza > SSH > Pubblica chiave SSH su GitHub_ su ogni computer, oppure esegui `omarchy security ssh publish`. Crea la chiave se non ce n'è ancora una, la copia e apre la pagina di GitHub per aggiungerla. Dalle come titolo il nome del computer, così puoi distinguerli. È anche ciò che ti permette di fare `git push` tramite SSH.
2. Su un computer a cui vuoi accedere, scegli _Configurazione > Sicurezza > SSH > Consenti accessi SSH_ e scegli di prelevare le tue chiavi da GitHub.
3. Quando aggiungi o ritiri un computer, scegli _Configurazione > Sicurezza > SSH > Sincronizza chiavi SSH da GitHub_ (oppure esegui `omarchy security ssh sync`) su quelli a cui accedi. Aggiunge le chiavi pubblicate nel frattempo e rimuove quelle che hai eliminato da GitHub. Le chiavi che hai aggiunto a mano vengono lasciate in pace. Ogni account è ancorato al suo ID account GitHub, quindi se qualcun altro dovesse mai impossessarsi del tuo nome utente, la sincronizzazione si rifiuta invece di far entrare le sue chiavi. Dopo aver rinominato il tuo account, sincronizza il nuovo nome.

Per ritirare un computer, o tagliare fuori uno che hai perso, scegli _Configurazione > Sicurezza > SSH > Revoca chiave SSH su GitHub_ (oppure esegui `omarchy security ssh revoke`). Apre la pagina di GitHub con le tue chiavi e mostra l'impronta digitale di questo computer, così puoi eliminare quella giusta, poi sincronizza come al passaggio 3. Se elimini l'ultima chiave sul tuo account GitHub, la sincronizzazione si rifiuta invece di chiuderti fuori, quindi rimuovi a mano la sua riga `github:` da `~/.ssh/authorized_keys`.

Se ogni chiave di un account sincronizzato ha già restrizioni SSH locali, la sincronizzazione registra il suo ID account GitHub in un commento `# omarchy-ssh-sync` in `~/.ssh/authorized_keys`. Rimuovi quel commento per interrompere la sincronizzazione mantenendo le tue chiavi con restrizioni.

GitHub rimuove le chiavi che non sono state usate con GitHub per un anno. Un computer che accede solo ai tuoi altri computer sparirà in questo modo, e la sincronizzazione successiva rimuoverà il suo accesso.

## Agente SSH

Su un computer con un TPM, Omarchy esegue un agente SSH fin da subito: l'agente TPM, che custodisce la chiave di questo computer. Le altre chiavi che aggiungi con `ssh-add` passano all'agente di OpenSSH dietro di esso, così un unico agente serve entrambi, e digiti la passphrase di una chiave una sola volta per accesso.

Se in precedenza hai configurato il vecchio agente gcr, Omarchy lo ha lasciato in pace. Scegli _Configurazione > Sicurezza > SSH > Passa SSH a TPM_ per spostarti, poi esci e rientra. Crea la chiave di questo computer e, se `~/.ssh/config` indirizza ssh a gcr, punta quella riga all'agente TPM e conserva il vecchio file come `~/.ssh/config.bak`. Esegui `ssh-add path/to/private-key` dopo ogni accesso per sbloccare una chiave che gcr sbloccava dal tuo portachiavi.

Se usi 1Password per SSH, la sua riga `IdentityAgent` in `~/.ssh/config` fa passare ssh oltre la chiave di questo computer, e `omarchy security ssh key` te lo dice. Rimuovi quella riga per usare la chiave TPM, oppure mantieni entrambe: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` mostra come permettere all'agente TPM di raggiungere anche le chiavi di 1Password.

## Il firewall

Il firewall è attivo per impostazione predefinita e blocca tutto il traffico in entrata, con alcune eccezioni:

| Consentito in entrata | Perché |
| --- | --- |
| Porta 53317 | Condivisione file con [LocalSend](https://localsend.org/) |
| DNS multicast (porta 5353) | Permette a stampanti e altri dispositivi sulla tua rete di trovarsi tra loro. Annuncia anche lì il nome del tuo computer. |
| Ping, DHCP e rilevamento UPnP | Le autorizzazioni standard di UFW, incluso ottenere un indirizzo dal tuo router |
| Query DNS dai container Docker | Accettate solo all'indirizzo bridge di Docker (172.17.0.1), il resolver del computer stesso, dagli intervalli di indirizzi privati che Docker assegna ai suoi container |

Altre due cose sono bloccate anche se potresti aspettarti che siano aperte:

- **SSH è disattivato** finché non lo attivi tramite _Configurazione > Sicurezza > SSH > Consenti accessi SSH_, che autorizza la tua chiave SSH, disattiva gli accessi con password e solo allora apre la porta 22 (con limitazione della frequenza contro la forza bruta). _Interrompi accessi SSH_ nello stesso menu lo disattiva di nuovo.
- **Docker non può aprire porte al mondo per sbaglio.** Omarchy usa la configurazione [ufw-docker](https://github.com/chaifeng/ufw-docker) per impedire che i tuoi container vengano esposti.

## Da dove proviene il tuo software

Per impostazione predefinita, Omarchy si affida solo a pacchetti dai repository core/extra/multilib di Arch (quelli di Arch Linux ARM sui computer ARM) e dal suo Omarchy Package Repository. Puoi installare software dall'AUR, ma l'installazione di base non lo fa. Solo alcune installazioni facoltative, come i browser di terze parti, prelevano dall'AUR.

L'infrastruttura di distribuzione di Omarchy (le ISO, i pacchetti Omarchy, il mirror di Arch) è ospitata sulla CDN di Cloudflare, dietro la sua protezione DDoS, che la mantiene disponibile. Tutto è firmato, vedi [chiavi di firma](#signing-keys).

## Cedere un computer già usato

Se stai cedendo il tuo computer a qualcun altro, non devi reinstallarlo. Esegui _Rimuovi > Ripristino alle impostazioni di fabbrica_ nel menu di Omarchy, digita `reset` per confermare, inserisci la password di cifratura dell'unità se richiesta e riavvia.

Questo cancella ogni account utente e tutto ciò che si trova in `/home`, elimina tutti i pacchetti e le modifiche al sistema che hai fatto dall'installazione e cancella l'identità del computer: connessioni di rete, chiavi host e tutto il resto. Al riavvio compare la procedura guidata di configurazione del primo avvio, pronta perché il nuovo proprietario inserisca il proprio nome e una password, che sblocca anche l'unità se è cifrata.

Tre cose da sapere prima:

- Funziona ripristinando lo [snapshot](48-system-snapshots.md) di base che il programma di installazione crea, quindi è disponibile solo sui computer installati dall'ISO di Omarchy.
- Il ripristino alle impostazioni di fabbrica non è una cancellazione sicura. Su un'unità non cifrata elimina i tuoi file, e su una cifrata cambia la password senza cifrare di nuovo ciò che c'era. Se i dati erano sensibili, usa la procedura di cancellazione sicura del produttore dell'unità prima di reinstallare e cedere il computer.
- Se hai attivato Secure Boot, [disattivalo](#turn-off-secure-boot) prima del ripristino. Un computer che è stato spostato a systemd-boot per Secure Boot torna al suo bootloader originale, così il proprietario successivo configura Secure Boot da zero.

## Chiavi di firma

Ogni ISO e pacchetto Omarchy è firmato, così puoi verificare che ciò che hai scaricato sia ciò che Omarchy ha pubblicato. La chiave pubblica per tutte le firme delle ISO e i pacchetti del repository Omarchy è `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifica su openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Anche il pacchetto `omarchy/omarchy-keyring` la contiene, ed è il modo in cui qualsiasi futuro cambio di chiave raggiunge il tuo computer.

Puoi trovare la firma di qualsiasi release ISO aggiungendo `.sig` al suo URL, come `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Le ISO dell'edizione cinese iniziano invece con `omarchy-cn`, come `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot fa sì che il tuo computer verifichi che il bootloader (il piccolo programma che avvia Omarchy) e il kernel siano firmati prima di avviarli, così nulla di manomesso può caricarsi all'avvio. Non ti serve per l'uso quotidiano, ma ad alcuni giochi sì, come [Fortnite](23-gaming.md#fortnite).

Funziona sulla maggior parte dei PC Intel e AMD, e sui computer UEFI ARM64 con TPM 2.0, ARM SMMU e il kernel ARM64 firmato (`linux-omarchy-efi-signed`, come i portatili Snapdragon supportati). Non è disponibile sui Mac, sul Raspberry Pi, sulla Steam Deck, sull'HP ZBook Ultra G3a 16 o sui computer ARM senza TPM 2.0 o senza gestione delle chiavi UEFI Secure Boot. Lo ZBook richiede una soluzione alternativa per la sospensione che confligge con Secure Boot.

Il modo più semplice per configurarlo è _Configurazione > Sicurezza > Secure Boot_ nel menu di Omarchy (`Super + Space`), che ti guida nella configurazione e si riapre dopo ogni riavvio. Se quella voce di menu non c'è, Secure Boot non è disponibile su questa installazione. I passaggi qui sotto sono la stessa cosa fatta a mano. Sulle schede MSI, controlla anche la preimpostazione del firmware al passaggio 4 di [Attivazione di Secure Boot](#turn-on-secure-boot).

Diversi passaggi avvengono nelle impostazioni UEFI, la schermata di configurazione del firmware che un tempo si chiamava BIOS. `systemctl reboot --firmware-setup` riavvia direttamente lì.

### Prima di iniziare

Sappi a cosa rinunci:

- L'ibernazione non funziona mentre Secure Boot è attivo.
- Alcuni snapshot più vecchi non possono essere ripristinati.

Poi controlla ognuno di questi punti:

- **Windows con BitLocker?** [Sospendi BitLocker](#windows-and-bitlocker) prima di cambiare qualsiasi cosa nelle impostazioni UEFI.
- **Aggiornato?** Esegui `omarchy update` e riavvia se te lo chiede.
- **TPM 2.0 e IOMMU attivi?** Nelle impostazioni UEFI, attiva **TPM 2.0**, il chip di sicurezza del tuo computer (spesso chiamato Intel PTT o AMD fTPM), e **IOMMU**, che delimita ciò a cui i dispositivi possono accedere in memoria (Intel VT-d o AMD-Vi).
- **Puoi cancellare le chiavi Secure Boot?** Le tue impostazioni UEFI devono permettertelo. Alcuni portatili, come molti Razer Blades, non lo permettono e non possono ancora usare Secure Boot.
- **Ancora su Limine con un disco MBR?** Prima che Omarchy possa passare a systemd-boot per Secure Boot, il disco che contiene la tua partizione di sistema EFI deve usare GPT. Il passaggio si interrompe prima di apportare modifiche se trova MBR (`dos`).
- **Quale bootloader?** Esegui `omarchy boot backend`. Se dice `limine`, devi usare il menu invece dei passaggi qui sotto, perché prima sposta il tuo computer a systemd-boot, il bootloader di cui Secure Boot ha bisogno. Richiede due riavvii e non può essere annullato. Lo spostamento elimina i tuoi snapshot più vecchi, e Windows potrebbe sparire dal menu di avvio, quindi assicurati che il menu di avvio del tuo computer possa avviare Windows prima di iniziare.

### Attivazione di Secure Boot

1. Controlla se il tuo computer è pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se non stampa nulla, sei pronto. Se segnala un problema, risolvilo (vedi [Risoluzione dei problemi](#troubleshooting)) ed esegui di nuovo il controllo.

2. Se hai già configurato Omarchy Secure Boot e hai conservato le sue chiavi, o gestisci le tue chiavi con `sbctl`, salta al passaggio 3. Se ti affidi ad altre chiavi Secure Boot personalizzate, fermati qui e verifica con chi gestisce quelle chiavi. Cancellarle può impedire l'avvio di un altro sistema operativo. Altrimenti, riavvia nelle impostazioni UEFI con `systemctl reboot --firmware-setup`, cancella tutte le chiavi Secure Boot come mostrato nella tabella qui sotto, poi salva ed esci.

3. Tornato in Omarchy, registra le chiavi Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Sul Snapdragon X2 HP OmniBook Ultra 14, riavvia direttamente nelle impostazioni UEFI con `systemctl reboot --firmware-setup` e imposta **Secure Boot** su **Enabled** prima di avviare Omarchy. Al primo avvio immediatamente successivo a **Clear All Secure Boot Keys**, il firmware HP può cancellare una volta le chiavi appena registrate (anche quando entri direttamente in UEFI); se UEFI mostra ancora **Platform Key: Not Enrolled**, esci senza salvare, registra di nuovo le chiavi un'altra volta, poi abilita **Secure Boot** in UEFI. Sugli altri modelli, riavvia normalmente.

4. La maggior parte dei computer attiva Secure Boot da sola dopo questo passaggio. Se il tuo non lo fa, attivalo nelle impostazioni UEFI. Sulle schede ASUS, imposta anche **OS Type** su **Windows UEFI Mode**.

   Sulle schede MSI, se le tue impostazioni UEFI hanno un'opzione **Secure Boot Preset**, assicurati che sia impostata su **Maximum Security**, anche se Secure Boot si è attivato automaticamente. Fallo prima di riattivare BitLocker, se lo hai sospeso. La preimpostazione **Hardware/OS Compatibility** può consentire componenti di avvio che non superano la verifica della firma.

5. Verifica che funzioni. Ogni riga dovrebbe dire `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Se hai sospeso BitLocker, avvia Windows e [riattivalo](#windows-and-bitlocker).

### Cancellazione delle chiavi Secure Boot

Scegli l'opzione che cancella **tutte** le chiavi. Non scegliere **Restore Factory Keys**, **Reset All Keys** o **Reset BIOS Defaults**. I nomi dei menu variano a seconda del modello, quindi consulta il manuale del tuo computer se non riesci a trovarla.

| Marca | Dove trovarla |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: attiva **Custom Mode**, poi **Delete All Keys**. Lascia Custom Mode attivo. Sui modelli con un menu _Security_ InsydeH2O (come l'XPS 13 DX13260), imposta **Secure Boot** su **Enabled**, **Select Secure Mode** su **Audit Mode**, poi in _Expert Key Management_ attiva **Custom Mode** e imposta **Delete all Keys** su **YES**; accetta qualsiasi codice di conferma mostrato al riavvio. Vedi [Risoluzione dei problemi](#troubleshooting). Se dopo, all'avvio, lo schermo resta nero su un desktop con una scheda grafica, collega invece il monitor alla scheda madre. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Su alcuni modelli, **Reset to Setup Mode** non le cancella tutte. |
| **ASUS** | _Boot > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, poi _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, disattiva **Provision Factory Default Keys**, poi _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, poi _Key Management > Reset to Setup Mode_. Rispondi no se ti propone **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, poi _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (oppure _Boot Options_ su OmniBook): **Clear All Secure Boot Keys**, poi conferma al riavvio. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lascia **Enforce Secure Boot** attivo. |

### Windows e BitLocker

BitLocker è la cifratura del disco di Windows e può richiedere la sua chiave di ripristino quando la configurazione di avvio cambia. Quindi, se usi anche Windows con BitLocker, sospendilo mentre configuri Secure Boot. (Qui basta sospenderlo. Installare Omarchy accanto a Windows è diverso: per quello, BitLocker deve essere [disattivato completamente](04-dual-boot-install.md#bitlocker).)

Prima, salva la tua chiave di ripristino a 48 cifre da qualche parte che non sia questo computer. Poi, prima di cambiare qualsiasi impostazione UEFI, apri un terminale come amministratore in Windows ed esegui:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quando sei pronto a riattivare BitLocker, avvia Windows dal menu di avvio del tuo computer ed esegui questo in un terminale da amministratore.

```powershell
manage-bde -protectors -enable C:
```

### Disattivazione di Secure Boot

1. Se usi Windows con BitLocker, [sospendilo](#windows-and-bitlocker) prima.
2. Riavvia nelle impostazioni UEFI con `systemctl reboot --firmware-setup` e imposta **Secure Boot** su **Disabled**.
3. Tornato in Omarchy, esegui:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Se hai sospeso BitLocker, avvia Windows e [riattivalo](#windows-and-bitlocker).

### Risoluzione dei problemi

| Problema | Soluzione |
|---|---|
| Il controllo menziona moduli DKMS | I moduli DKMS sono driver che il tuo computer ha compilato da solo, e Secure Boot non può caricarli. Rimuovi il pacchetto `-dkms` che indica e la sua cartella residua in `/var/lib/dkms`, oppure sostituiscilo con la versione firmata di Omarchy, come `linux-omarchy-nvidia-open` per `nvidia-open-dkms`. Per i controller Xbox, esegui `omarchy install gaming xbox-controllers`. I driver firmati richiedono che `linux-omarchy` sia il tuo unico kernel e che non sia escluso dagli aggiornamenti. |
| TPM 2.0 manca | Attiva **TPM 2.0** (Intel PTT o AMD fTPM) nelle impostazioni UEFI. Se c'è un'impostazione per il banco PCR, scegli **SHA-256**. |
| IOMMU non è disponibile | Attiva **Intel VT-d** o **AMD-Vi** nelle impostazioni UEFI. |
| `iommu.passthrough=0 missing or overridden` | Esegui `sudo omarchy boot rebuild` e riavvia. |
| Un errore di chiave `immutable` durante la registrazione | Il tuo firmware potrebbe aver cancellato una sola chiave. Se stai configurando con nuove chiavi, usa l'opzione che cancella **tutte** le chiavi Secure Boot. |
| La configurazione continua a chiederti di cancellare le chiavi, o l'UEFI offre solo **Audit Mode** | Sul firmware Dell interessato, cancella tutte le chiavi Secure Boot e seleziona **Audit Mode** in UEFI. Sul firmware InsydeH2O dell'XPS 13 DX13260 (scheda _Security_), imposta **Secure Boot** su **Enabled**, **Select Secure Mode** su **Audit Mode**, poi in _Expert Key Management_ imposta **Custom Mode** su **Enabled** e **Delete all Keys** su **YES**, e accetta il codice di conferma mostrato al riavvio. L'applicazione di Secure Boot resta disattivata mentre il firmware è in Audit Mode. Avvia Omarchy e apri _Configurazione > Sicurezza > Secure Boot_. Scegli **Registra di nuovo le chiavi Secure Boot** se viene offerto, poi conferma **Abilitare Secure Boot ora?** e segui le istruzioni di riavvio della procedura guidata. |
| `SecureBoot=0` dopo il riavvio | Attiva **Secure Boot** nelle impostazioni UEFI. Sulle schede ASUS, imposta anche **OS Type** su **Windows UEFI Mode**. |
| Un errore `extra signature` | Un altro strumento, come `sbctl sign`, ha firmato di nuovo i file di avvio di Omarchy. Esegui `sudo omarchy boot secure status` e usa `sudo sbctl remove-file <path>` per ogni percorso elencato nella riga `sbctl tracking`. Se l'errore indica il kernel, reinstallalo con `sudo pacman -S linux-omarchy`. Se indica il loader, esegui `sudo pacman -S systemd-boot-omarchy-signed`. Poi esegui `sudo omarchy boot rebuild`. Non usare `sbctl sign` sui file di Omarchy. |
| Il ripristino alle impostazioni di fabbrica o il ripristino di uno snapshot si rifiuta di avviarsi | [Disattiva Secure Boot](#turn-off-secure-boot) prima. |
