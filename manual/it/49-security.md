# Sicurezza

Omarchy prende la sicurezza estremamente sul serio. Questo sistema operativo è pensato per essere usato per _Lavoro Vero_ nel _Mondo Reale_, dove perdere un laptop non può trasformarsi in un'emergenza di sicurezza. Già pronto all'uso, senza nulla da configurare:

- **L'attuale ISO di Omarchy cripta il tuo sistema e i tuoi file.** Usa LUKS, la crittografia del disco standard di Linux. La password del disco protegge i tuoi file se il computer viene perso o rubato. Le installazioni più vecchie potrebbero essere state configurate senza crittografia.
- **Il firewall è attivo.** Tutto il traffico in entrata è bloccato, tranne quel poco che serve a una rete domestica. Vedi [il firewall](#the-firewall).
- **Le correzioni di sicurezza arrivano in fretta.** Arch, la distribuzione su cui è basato Omarchy, è una distribuzione rolling, quindi una correzione per qualsiasi vulnerabilità è disponibile appena viene pacchettizzata. Esegui `omarchy update` e ce l'hai.
- **Il tuo software proviene da un breve elenco di fonti.** Vedi [da dove proviene il tuo software](#where-your-software-comes-from).

Il resto di questo capitolo riguarda ciò che puoi cambiare: le tue password, quando la macchina te le chiede, come cedere una macchina e Secure Boot. Per l'accesso con impronta digitale e FIDO2, vedi [autenticazione hardware](38-hardware-authentication.md).

## Modificare le password

Un'installazione criptata ha due password: una sblocca l'unità all'avvio, l'altra serve per l'accesso e `sudo`. La configurazione le rende uguali, e _Update > Password_ nel menu di Omarchy (`Super + Space`) le cambia entrambe insieme, così restano uguali. Chiede la password attuale dell'unità, poi quella nuova, cambia quella dell'unità e poi imposta la password di accesso in modo che corrisponda.

- Su una macchina senza crittografia dell'unità, cambia solo la password di accesso.
- Se una modifica viene interrotta, esegui di nuovo _Update > Password_. Chiede la password che sblocca l'unità adesso, completa la modifica e imposta la password di accesso su quella.
- Per cambiare la password di un'altra unità criptata, esegui `omarchy drive password` in un terminale.

## Sudo senza password

A volte vuoi che `sudo` smetta di chiedere, più spesso quando un agente AI sta facendo per te un lungo tratto di lavoro di sistema. _Setup > Security > Passwordless Sudo_ lo attiva, e resta attivo, anche dopo i riavvii, finché non lo disattivi. Un'icona di avviso, rossa nella maggior parte dei temi, sta accanto agli altri indicatori nella barra superiore per tutto il tempo. Cliccala, o esegui di nuovo il comando, per disattivare il sudo senza password. Da un terminale, è `omarchy security passwordless sudo`.

Se il comando segnala un errore di autorizzazione o di pulizia, risolvilo prima di riprovare: un errore non significa che il sudo senza password sia disattivato.

Guardalo con lucidità: mentre è attivo, qualsiasi cosa in esecuzione come il tuo utente può fare qualsiasi cosa come root senza che le venga chiesto nulla. È proprio questo il punto, ed è anche tutto il rischio.

## Blocco del disco

Su un computer con un chip di sicurezza TPM 2.0, _Setup > Security > Disk Lock_ lega il disco criptato a questo computer. Digiti comunque la stessa password del disco all'avvio, ma funziona solo insieme al chip, quindi chi estrae il disco, o lo copia, non può aprirlo con la sola password. Una nuova installazione normalmente lo attiva da sola quando il computer lo supporta, ma lo lascia disattivato su un disco criptato che hai preparato tu.

Attivarlo ti dà una chiave di ripristino, a meno che il disco non ne abbia già una. Salvala nel tuo gestore di password: apre il disco se il chip viene mai reimpostato o sostituito. Scegli di nuovo Disk Lock per disattivarlo, cosa che dovresti fare prima di spostare il disco su un altro computer o sostituire la scheda madre. In un terminale, `omarchy security tpm` fa la stessa cosa.

## Accesso senza password

Alcune macchine devono avviarsi senza nessuno lì a digitare la password del disco: una macchina remota, un server domestico o una che hai affidato a un agente. _Setup > Security > Passwordless Login_ inserisce nell'immagine di avvio una chiave che sblocca il disco, così la macchina si avvia direttamente sul desktop. Anche al risveglio dalla sospensione o da una schermata inattiva smette di chiederti la password, quindi ti viene chiesta solo quando hai bloccato tu lo schermo. Resta attivo, con un'icona di avviso nella barra superiore, finché non clicchi quell'icona o non lo esegui di nuovo per disattivarlo, cosa che rimuove la chiave dal disco.

Mentre è attivo, la crittografia non protegge più la macchina da chi la prende: la chiave viaggia con essa. Attivalo solo per il tempo che ti serve. (Per le installazioni senza intervento su macchine di questo tipo, vedi [installazioni senza supervisione](06-unattended-installs.md).)

## Chiavi SSH

Ogni computer dotato di TPM, il chip di sicurezza integrato nella maggior parte dei laptop dal 2016, può avere una propria chiave SSH, legata a quel chip. Nessun segreto viene mai copiato tra i tuoi computer, e perdere un laptop significa rimuovere una sola chiave. Esegui `omarchy security ssh key` per vedere la chiave pubblica di questo computer. La prima volta, ne crea una.

La chiave funziona senza passphrase o richieste, e il suo file è inutile su qualsiasi altra macchina, quindi non può essere copiato e usato altrove. Un programma in esecuzione come te su questo computer può comunque usarla mentre è in esecuzione. Le chiavi TPM sono ECDSA, non Ed25519, e sia GitHub sia OpenSSH le accettano.

Un computer senza TPM, come un Mac con Apple Silicon, non riceve alcuna chiave da Omarchy. Portati la tua, con una passphrase.

Per usare la chiave tra i tuoi computer, accedi con `gh auth login` per mostrare Publish e Revoke nel menu SSH.

1. Su ogni computer scegli _Setup > Security > SSH > Publish Key to GitHub_, oppure esegui `omarchy security ssh publish`. Crea la chiave se non ce n'è ancora una, la copia e apre la pagina di GitHub per aggiungerla. Intitolala con il nome del computer, così puoi distinguerli. È anche ciò che ti permette di fare `git push` tramite SSH.
2. Su un computer a cui vuoi accedere, scegli _Setup > Security > SSH > Allow Logins_ e scegli di recuperare le tue chiavi da GitHub.
3. Quando aggiungi o ritiri un computer, scegli _Setup > Security > SSH > Sync Keys from GitHub_ (oppure esegui `omarchy security ssh sync`) sui computer a cui accedi. Aggiunge le chiavi pubblicate da allora e rimuove quelle che hai eliminato da GitHub. Le chiavi che hai aggiunto a mano vengono lasciate in pace. Ogni account è ancorato al suo ID account GitHub, quindi se qualcun altro dovesse mai prendere il controllo del tuo nome utente, la sincronizzazione si rifiuta invece di far entrare le sue chiavi. Dopo aver rinominato il tuo account, sincronizza il nuovo nome.

Per ritirare un computer, o tagliar fuori uno che hai perso, scegli _Setup > Security > SSH > Revoke Key on GitHub_ (oppure esegui `omarchy security ssh revoke`). Apre la pagina GitHub delle tue chiavi e mostra l'impronta digitale di questo computer, così puoi eliminare quella giusta, poi sincronizza come al passaggio 3. Se elimini l'ultima chiave sul tuo account GitHub, la sincronizzazione si rifiuta invece di chiuderti fuori, quindi rimuovi a mano la sua riga `github:` da `~/.ssh/authorized_keys`.

Se ogni chiave di un account sincronizzato ha già restrizioni SSH locali, la sincronizzazione registra il suo ID account GitHub in un commento `# omarchy-ssh-sync` in `~/.ssh/authorized_keys`. Rimuovi quel commento per smettere di sincronizzare mantenendo le tue chiavi con restrizioni.

GitHub rimuove le chiavi che non sono state usate con esso per un anno. Un computer che accede solo ai tuoi altri computer sparirà in questo modo, e la sincronizzazione successiva rimuoverà il suo accesso.

## Agente SSH

Su un computer dotato di TPM, Omarchy esegue un agente SSH già pronto all'uso: l'agente TPM, che conserva la chiave di questo computer. Le altre chiavi che aggiungi con `ssh-add` passano all'agente di OpenSSH dietro di esso, così un unico agente serve entrambi e digiti la passphrase di una chiave una sola volta per accesso.

Se in passato hai configurato il vecchio agente gcr, Omarchy lo ha lasciato in pace. Scegli _Setup > Security > SSH > Switch to TPM_ per passare, poi esci e rientra. Crea la chiave di questo computer e, se `~/.ssh/config` invia ssh a gcr, punta quella riga all'agente TPM e conserva il vecchio file come `~/.ssh/config.bak`. Esegui `ssh-add path/to/private-key` dopo ogni accesso per sbloccare una chiave che gcr sbloccava dal tuo portachiavi.

Se usi 1Password per SSH, la sua riga `IdentityAgent` in `~/.ssh/config` invia ssh oltre la chiave di questo computer, e `omarchy security ssh key` te lo dice. Rimuovi quella riga per usare la chiave TPM, o mantieni entrambe: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` mostra come permettere all'agente TPM di raggiungere anche le chiavi di 1Password.

## Il firewall

Il firewall è attivo per impostazione predefinita e blocca tutto il traffico in entrata, con alcune eccezioni:

| Consentito in entrata | Perché |
| --- | --- |
| Porta 53317 | Condivisione di file con [LocalSend](https://localsend.org/) |
| Multicast DNS (porta 5353) | Permette a stampanti e altri dispositivi sulla tua rete di trovarsi a vicenda. Annuncia anche il nome del tuo computer lì. |
| Ping, DHCP e rilevamento UPnP | Le autorizzazioni standard di UFW, incluso ottenere un indirizzo dal router |
| Query DNS dai container Docker | Accettate solo all'indirizzo bridge di Docker (172.17.0.1), il resolver del computer stesso, dagli intervalli di indirizzi privati che Docker assegna ai suoi container |

Altre due cose sono bloccate che potresti aspettarti aperte:

- **SSH è disattivato** finché non lo attivi tramite _Setup > Security > SSH > Allow Logins_, che autorizza la tua chiave SSH, disattiva gli accessi con password e solo allora apre la porta 22 (con limite di frequenza contro gli attacchi di forza bruta). _Stop Logins_ nello stesso menu lo disattiva di nuovo.
- **Docker non può aprire porte verso il mondo per sbaglio.** Omarchy usa la configurazione [ufw-docker](https://github.com/chaifeng/ufw-docker) per impedire che i tuoi container vengano esposti.

## Da dove proviene il tuo software

Per impostazione predefinita, Omarchy si affida solo ai pacchetti dei repository core/extra/multilib di Arch (quelli di Arch Linux ARM sulle macchine ARM) e al proprio Omarchy Package Repository. Anche i programmi di installazione integrati per browser ed editor usano questi repository. Puoi comunque installare software dall'AUR usando _Install > AUR_.

L'infrastruttura di distribuzione di Omarchy (le ISO, i pacchetti Omarchy, il mirror di Arch) è ospitata sulla CDN di Cloudflare, dietro la sua protezione DDoS, che la mantiene disponibile. Tutto è firmato, vedi [chiavi di firma](#signing-keys).

## Cedere una macchina che hai già usato

Se stai cedendo la tua macchina a qualcun altro, non devi reinstallarla. Esegui _Remove > Factory Reset_ nel menu di Omarchy, digita `reset` per confermare, inserisci la password di crittografia dell'unità se richiesta e riavvia.

Questo cancella ogni account utente e tutto ciò che si trova in `/home`, elimina tutti i pacchetti e le modifiche al sistema apportate dall'installazione e cancella l'identità della macchina: connessioni di rete, chiavi host e tutto il resto. Ciò che si avvia è la procedura guidata di configurazione del primo avvio, pronta perché il nuovo proprietario inserisca il proprio nome e una password, che sblocca anche l'unità se è criptata.

Tre cose da sapere prima:

- Funziona ripristinando lo [snapshot](48-system-snapshots.md) di base che il programma di installazione crea, quindi è disponibile solo sulle macchine installate dall'ISO di Omarchy.
- Il ripristino alle impostazioni di fabbrica non è una cancellazione sicura. Su un'unità non criptata elimina i tuoi file, e su una criptata cambia la password senza criptare di nuovo ciò che c'era. Se i dati erano sensibili, usa la procedura di cancellazione sicura del produttore dell'unità prima di reinstallare e cedere la macchina.
- Se hai attivato Secure Boot, [disattivalo](#turn-off-secure-boot) prima del ripristino. Una macchina che è stata spostata su systemd-boot per Secure Boot torna al suo bootloader originale, così il proprietario successivo configura Secure Boot da zero.

## Chiavi di firma

Ogni ISO e pacchetto Omarchy è firmato, così puoi verificare che ciò che hai scaricato sia ciò che Omarchy ha pubblicato. La chiave pubblica per tutte le firme delle ISO e i pacchetti del repository Omarchy è `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifica su openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Anche il pacchetto `omarchy/omarchy-keyring` la contiene, ed è il modo in cui qualsiasi futura modifica della chiave raggiunge la tua macchina.

Puoi trovare la firma di qualsiasi release ISO aggiungendo `.sig` al suo URL, come `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Le ISO dell'edizione per la Cina iniziano invece con `omarchy-cn`, come `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot fa in modo che il computer verifichi che il bootloader (il piccolo programma che avvia Omarchy) e il kernel siano firmati prima di avviarli, così nulla di manomesso può caricarsi all'avvio. Non ti serve per l'uso quotidiano, ma ad alcuni giochi sì, come [Fortnite](23-gaming.md#fortnite).

Funziona sulla maggior parte dei PC Intel e AMD, e sulle macchine UEFI ARM64 con TPM 2.0, ARM SMMU e il kernel ARM64 firmato (`linux-omarchy-efi-signed`, come i laptop Snapdragon supportati). Non è disponibile sui Mac, sul Raspberry Pi, sullo Steam Deck o sulle macchine ARM senza TPM 2.0 o senza gestione delle chiavi UEFI Secure Boot.

Il modo più semplice per configurarlo è _Setup > Security > Secure Boot_ nel menu di Omarchy (`Super + Space`), che ti guida nella configurazione e si riapre dopo ogni riavvio. Se quella voce di menu non c'è, Secure Boot non è disponibile su questa installazione. I passaggi qui sotto fanno la stessa cosa a mano. Sulle schede MSI, controlla anche la preimpostazione del firmware al passaggio 4 di [Attivare Secure Boot](#turn-on-secure-boot).

Diversi passaggi avvengono nelle impostazioni UEFI, la schermata di configurazione del firmware che un tempo si chiamava BIOS. `systemctl reboot --firmware-setup` riavvia direttamente lì dentro.

### Prima di iniziare

Sappi a cosa rinunci:

- L'ibernazione non funziona mentre Secure Boot è attivo.
- Alcuni snapshot più vecchi non possono essere ripristinati.

Poi controlla ognuno di questi punti:

- **Windows con BitLocker?** [Sospendi BitLocker](#windows-and-bitlocker) prima di cambiare qualsiasi cosa nelle impostazioni UEFI.
- **Tutto aggiornato?** Esegui `omarchy update` e riavvia se te lo chiede.
- **TPM 2.0 e IOMMU attivi?** Nelle impostazioni UEFI, attiva **TPM 2.0**, il chip di sicurezza del computer (spesso chiamato Intel PTT o AMD fTPM), e **IOMMU**, che delimita ciò a cui i dispositivi possono accedere in memoria (Intel VT-d o AMD-Vi).
- **Puoi cancellare le chiavi di Secure Boot?** Le impostazioni UEFI devono permettertelo. Alcuni laptop, come molti Razer Blade, non lo permettono e non possono ancora usare Secure Boot.
- **Ancora su Limine con un disco MBR?** Prima che Omarchy possa passare a systemd-boot per Secure Boot, il disco che contiene la partizione di sistema EFI deve usare GPT. Il passaggio si ferma prima di apportare modifiche se trova MBR (`dos`).
- **Quale bootloader?** Esegui `omarchy boot backend`. Se dice `limine`, devi usare il menu invece dei passaggi qui sotto, perché prima sposta il computer su systemd-boot, il bootloader di cui Secure Boot ha bisogno. Servono due riavvii e non si può annullare. Lo spostamento elimina gli snapshot più vecchi, e Windows potrebbe sparire dal menu di avvio, quindi assicurati che il menu di avvio del computer stesso possa avviare Windows prima di iniziare.

### Attivare Secure Boot

1. Controlla se il computer è pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se non stampa nulla, sei pronto. Se segnala un problema, risolvilo (vedi [Risoluzione dei problemi](#troubleshooting)) ed esegui di nuovo il controllo.

2. Se hai già configurato Omarchy Secure Boot e hai conservato le sue chiavi, o gestisci le tue chiavi con `sbctl`, salta al passaggio 3. Se fai affidamento su altre chiavi Secure Boot personalizzate, fermati qui e verifica con chi gestisce quelle chiavi. Cambiarle può impedire l'avvio di un altro sistema operativo. Altrimenti, riavvia nelle impostazioni UEFI con `systemctl reboot --firmware-setup` e segui i passaggi per il tuo firmware qui sotto per entrare in Setup Mode. Salva le modifiche finali e avvia Omarchy.

3. Tornato in Omarchy, registra le chiavi di Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Sullo Snapdragon X2 HP OmniBook Ultra 14, riavvia direttamente nelle impostazioni UEFI con `systemctl reboot --firmware-setup` e imposta **Secure Boot** su **Enabled** prima di avviare Omarchy. Al primo avvio immediatamente successivo a **Clear All Secure Boot Keys**, il firmware HP può cancellare una volta le chiavi appena registrate (anche quando entri direttamente in UEFI); se UEFI mostra ancora **Platform Key: Not Enrolled**, esci senza salvare, registra di nuovo le chiavi un'altra volta, poi abilita **Secure Boot** in UEFI. Sugli altri modelli, riavvia normalmente.

4. La maggior parte dei computer attiva Secure Boot da sola dopo questo passaggio. Se il tuo non lo fa, attivalo nelle impostazioni UEFI. Sulle schede ASUS, imposta anche **OS Type** su **Windows UEFI Mode**.

   Sulle schede MSI, se le impostazioni UEFI hanno un'opzione **Secure Boot Preset**, assicurati che sia impostata su **Maximum Security**, anche se Secure Boot si è attivato automaticamente. Fallo prima di riattivare BitLocker se lo hai sospeso. La preimpostazione **Hardware/OS Compatibility** può consentire componenti di avvio che non superano la verifica della firma.

5. Verifica che funzioni. Ogni riga dovrebbe dire `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Se hai sospeso BitLocker, avvia Windows e [riattivalo](#windows-and-bitlocker).

### Cancellare le chiavi di Secure Boot

Usa i passaggi per il tuo firmware per entrare in Setup Mode. Per le altre marche, scegli l'opzione che cancella **tutte** le chiavi di Secure Boot. Scegli **Restore Factory Keys** solo quando quei passaggi lo richiedono. Evita **Reset All Keys** e **Reset BIOS Defaults**. I nomi dei menu variano tra i modelli, quindi consulta il manuale del computer se non trovi l'opzione.

| Marchio | Dove trovarlo |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: abilita **Custom Mode**, poi **Delete All Keys**. Lascia Custom Mode attiva. Sui modelli con un menu _Security_ InsydeH2O (come l'XPS 13 DX13260), imposta **Secure Boot** su **Enabled**, **Select Secure Mode** su **Audit Mode**, poi in _Expert Key Management_ abilita **Custom Mode** e imposta **Delete all Keys** su **YES**; accetta qualsiasi codice di conferma mostrato al riavvio. Vedi [Risoluzione dei problemi](#troubleshooting). Se dopo, all'avvio, lo schermo resta nero su un desktop con una scheda grafica, collega invece il monitor alla scheda madre. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Su alcuni modelli, **Reset to Setup Mode** non le cancella tutte. |
| **ASUS** | _Boot > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, poi _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, disattiva **Provision Factory Default Keys**, poi _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, poi _Key Management > Reset to Setup Mode_. Rispondi no se propone **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, poi _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (o _Boot Options_ su OmniBook): **Clear All Secure Boot Keys**, poi conferma quando riavvii. |
| **Framework** | _Security > Secure Boot > PK Options_: elimina solo la **Platform Key (PK)**. Lascia **Enforce Secure Boot** così com'è mentre elimini la PK. Evita **Erase all Secure Boot Settings**, che può nascondere lo stato di Secure Boot a Linux sui firmware interessati. Se hai già cancellato le chiavi, disattiva **Enforce Secure Boot**, scegli **Restore Secure Boot to Factory Settings**, poi salva e avvia Omarchy una volta. Torna al firmware per eliminare la PK e lascia **Enforce Secure Boot** disattivato finché Omarchy non registra le sue chiavi. Dopo la registrazione e il riavvio, riattiva **Enforce Secure Boot** in UEFI se Secure Boot resta disattivato. |

### Windows e BitLocker

BitLocker è la crittografia del disco di Windows, e può richiedere la sua chiave di ripristino quando la configurazione di avvio cambia. Quindi, se usi anche Windows con BitLocker, sospendilo mentre configuri Secure Boot. (Qui basta sospenderlo. Installare Omarchy accanto a Windows è diverso: per quello, BitLocker deve essere [disattivato completamente](04-dual-boot-install.md#bitlocker).)

Prima, salva la tua chiave di ripristino di 48 cifre da qualche parte che non sia questo computer. Poi, prima di cambiare qualsiasi impostazione UEFI, apri un terminale come amministratore in Windows ed esegui:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quando sei pronto a riattivare BitLocker, avvia Windows dal menu di avvio del computer stesso ed esegui questo comando in un terminale amministratore.

```powershell
manage-bde -protectors -enable C:
```

### Disattivare Secure Boot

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
| Il controllo menziona i moduli DKMS | I moduli DKMS sono driver che il computer ha compilato da sé, e Secure Boot non può caricarli. Rimuovi il pacchetto `-dkms` che indica e la sua cartella residua in `/var/lib/dkms`, oppure sostituiscilo con la versione firmata di Omarchy, come `linux-omarchy-nvidia-open` per `nvidia-open-dkms`. Per i controller Xbox, esegui `omarchy install gaming xbox-controllers`. I driver firmati richiedono che `linux-omarchy` sia il tuo unico kernel e che non venga trattenuto dagli aggiornamenti. |
| Manca TPM 2.0 | Attiva **TPM 2.0** (Intel PTT o AMD fTPM) nelle impostazioni UEFI. Se c'è un'impostazione per il banco PCR, scegli **SHA-256**. |
| IOMMU non è disponibile | Attiva **Intel VT-d** o **AMD-Vi** nelle impostazioni UEFI. |
| `iommu.passthrough=0 missing or overridden` | Esegui `sudo omarchy boot rebuild` e riavvia. |
| Un errore di chiave `immutable` durante la registrazione | Una chiave del firmware esistente potrebbe bloccare la registrazione. Se stai configurando con chiavi nuove, segui le [istruzioni per il tuo firmware](#clearing-secure-boot-keys) per entrare in Setup Mode. |
| La configurazione continua a chiederti di cancellare le chiavi, oppure UEFI offre solo **Audit Mode** | Sui firmware Dell interessati, cancella tutte le chiavi di Secure Boot e seleziona **Audit Mode** in UEFI. Sul firmware InsydeH2O dell'XPS 13 DX13260 (scheda _Security_), imposta **Secure Boot** su **Enabled**, **Select Secure Mode** su **Audit Mode**, poi in _Expert Key Management_ imposta **Custom Mode** su **Enabled** e **Delete all Keys** su **YES**, e accetta il codice di conferma mostrato al riavvio. L'applicazione di Secure Boot resta disattivata mentre il firmware è in Audit Mode. Avvia Omarchy e apri _Setup > Security > Secure Boot_. Scegli **Re-enroll Secure Boot keys** se viene offerto, poi conferma **Enable Secure Boot now?** e segui le istruzioni di riavvio della procedura guidata. |
| `SecureBoot=0` dopo il riavvio | Attiva **Secure Boot** nelle impostazioni UEFI. Sulle schede ASUS, imposta anche **OS Type** su **Windows UEFI Mode**. |
| Un errore `extra signature` | Un altro strumento, come `sbctl sign`, ha firmato di nuovo i file di avvio di Omarchy. Esegui `sudo omarchy boot secure status` e usa `sudo sbctl remove-file <path>` per ogni percorso elencato nella riga `sbctl tracking`. Se l'errore indica il kernel, reinstallalo con `sudo pacman -S linux-omarchy`. Se indica il loader, esegui `sudo pacman -S systemd-boot-omarchy-signed`. Poi esegui `sudo omarchy boot rebuild`. Non usare `sbctl sign` sui file di Omarchy. |
| Il ripristino alle impostazioni di fabbrica o il ripristino di uno snapshot si rifiuta di partire | Prima [disattiva Secure Boot](#turn-off-secure-boot). |
