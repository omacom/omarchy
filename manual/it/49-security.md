# Sicurezza

Omarchy prende la sicurezza estremamente sul serio. Questo è pensato per essere un sistema operativo che puoi usare per fare _Lavoro Reale_ nel _Mondo Reale_, dove perdere un laptop non può portare a un'emergenza di sicurezza. Fin da subito, senza nulla da configurare da parte tua:

- **L'attuale ISO di Omarchy cifra il tuo sistema e i tuoi file.** Usa LUKS, la cifratura del disco standard di Linux. La tua password del disco protegge i tuoi file se il tuo computer viene perso o rubato. Le installazioni più vecchie potrebbero essere state configurate senza cifratura.
- **Il firewall è attivo.** Tutto il traffico in entrata è bloccato, eccetto il poco che serve a una rete domestica. Vedi [il firewall](#the-firewall).
- **Le correzioni di sicurezza arrivano rapidamente.** Arch, la distribuzione su cui è costruito Omarchy, è una distribuzione rolling, quindi una correzione per qualsiasi vulnerabilità è disponibile non appena viene pacchettizzata. Esegui `omarchy update` e ce l'hai.
- **Il tuo software proviene da un breve elenco di fonti.** Vedi [da dove proviene il tuo software](#where-your-software-comes-from).

Il resto di questo capitolo riguarda ciò che puoi cambiare: le tue password, quando la macchina le chiede, come cedere una macchina a qualcun altro, e Secure Boot. Per l'autenticazione con impronta digitale e FIDO2, vedi [autenticazione hardware](38-hardware-authentication.md).

## Cambiare le tue password

Un'installazione cifrata ha due password: una sblocca il disco all'avvio, l'altra è per l'accesso e `sudo`. L'installazione le rende uguali, e _Update > Password_ nel menu di Omarchy (`Super + Space`) le cambia entrambe insieme, così restano uguali. Chiede la password attuale del disco, poi quella nuova, cambia quella del disco, e poi imposta la tua password di accesso in modo che corrisponda.

- Su una macchina senza cifratura del disco, cambia solo la tua password di accesso.
- Se un cambiamento viene interrotto, esegui di nuovo _Update > Password_. Chiede la password che sblocca il disco ora, completa il cambiamento, e imposta la tua password di accesso su di essa.
- Per cambiare la password di un altro disco cifrato, esegui `omarchy drive password` in un terminale.

## Sudo senza password

A volte vuoi che `sudo` smetta di chiedere, più spesso quando un agente AI sta facendo un lungo tratto di lavoro di sistema per te. _Setup > Security > Passwordless Sudo_ attiva questa opzione, e resta attiva, anche dopo i riavvii, finché non la disattivi. Un'icona di avviso rossa si trova accanto agli altri indicatori nella barra superiore per tutto il tempo. Cliccala, o esegui di nuovo il comando, per disattivare sudo senza password. Da un terminale, è `omarchy security passwordless sudo`.

Se il comando segnala un errore di autorizzazione o di pulizia, risolvilo prima di riprovare: un errore non significa che sudo senza password sia disattivato.

Sii lucido su questo punto: mentre è attiva, qualsiasi cosa in esecuzione come il tuo utente può fare qualsiasi cosa come root senza che venga chiesto nulla. È proprio questo lo scopo, ed è anche proprio questo il rischio.

## Blocco del disco

Su un computer con un chip di sicurezza TPM 2.0, _Setup > Security > Disk Lock_ lega il tuo disco cifrato a questo computer. Digiti ancora la stessa password del disco all'avvio, ma funziona solo insieme al chip, quindi qualcuno che estrae il disco, o lo copia, non può aprirlo con la sola password. Una nuova installazione normalmente attiva questa opzione da sola quando il computer la supporta, ma la lascia disattivata su un disco cifrato che hai preparato tu stesso.

Attivarla ti fornisce una chiave di recupero, a meno che il disco non ne abbia già una. Salvala nel tuo gestore di password: apre il disco se il chip viene mai resettato o sostituito. Scegli di nuovo Disk Lock per disattivarla, cosa che dovresti fare prima di spostare il disco su un altro computer o sostituire la scheda madre. In un terminale, `omarchy security tpm` fa lo stesso.

## Accesso senza password

Alcune macchine devono avviarsi senza nessuno presente a digitare la password del disco: una macchina remota, un server domestico, o una che hai affidato a un agente. _Setup > Security > Passwordless Login_ inserisce una chiave che sblocca il disco nell'immagine di avvio, così la macchina si avvia direttamente sul tuo desktop. Anche il risveglio dalla sospensione smette di chiedere la tua password. Resta attiva, con un'icona di avviso rossa nella barra superiore, finché non clicchi quell'icona o non la esegui di nuovo per disattivarla, cosa che rimuove la chiave dal disco.

Mentre è attiva, la cifratura non protegge più la macchina da qualcuno che la prende: la chiave viaggia con essa. Attivala solo per il tempo che ti serve. (Per installazioni senza intervento di macchine di questo tipo, vedi [installazioni non presidiate](06-unattended-installs.md).)

## Chiavi SSH

Ogni computer con un TPM, il chip di sicurezza integrato nella maggior parte dei laptop dal 2016, può avere una chiave SSH propria, legata a quel chip. Nessun segreto viene mai copiato tra i tuoi computer, e perdere un laptop significa rimuovere una chiave. Esegui `omarchy security ssh key` per vedere la chiave pubblica di questo computer. La prima volta, ne crea una.

La chiave funziona senza passphrase o richiesta, e il suo file è inutile su qualsiasi altra macchina, quindi non può essere copiata e usata altrove. Un programma in esecuzione come te su questo computer può comunque usarla mentre è in esecuzione. Le chiavi TPM sono ECDSA, non Ed25519, che sia GitHub sia OpenSSH accettano.

Un computer senza TPM, come un Mac Apple Silicon, non riceve alcuna chiave da Omarchy. Portane una tua, con una passphrase.

Per usare la chiave tra i tuoi computer, accedi con `gh auth login` per mostrare Publish e Revoke nel menu SSH.

1. Scegli _Setup > Security > SSH > Publish Key to GitHub_ su ciascun computer, o esegui `omarchy security ssh publish`. Crea la chiave se non ce n'è ancora una, la copia, e apre la pagina di GitHub per aggiungerla. Intitolala con il nome del computer, così puoi distinguerle. È anche ciò che ti permette di fare `git push` tramite SSH.
2. Su un computer a cui vuoi accedere, scegli _Setup > Security > SSH > Allow Logins_ e scegli di prelevare le tue chiavi da GitHub.
3. Quando aggiungi o ritiri un computer, scegli _Setup > Security > SSH > Sync Keys from GitHub_ (o esegui `omarchy security ssh sync`) su quelli a cui accedi. Aggiunge le chiavi pubblicate da allora e rimuove quelle che hai eliminato da GitHub. Le chiavi che hai aggiunto manualmente vengono lasciate stare. Ogni account è associato al suo ID account GitHub, quindi se qualcun altro dovesse mai prendere il tuo nome utente, la sincronizzazione si rifiuta invece di far entrare le sue chiavi. Dopo aver rinominato il tuo account, sincronizza il nuovo nome.

Per ritirare un computer, o tagliare fuori uno che hai perso, scegli _Setup > Security > SSH > Revoke Key on GitHub_ (o esegui `omarchy security ssh revoke`). Apre la pagina di GitHub delle tue chiavi e mostra l'impronta digitale di questo computer, così puoi eliminare quella giusta, poi sincronizza come al passaggio 3. Se elimini l'ultima chiave sul tuo account GitHub, la sincronizzazione si rifiuta invece di bloccarti fuori, quindi rimuovi manualmente la sua riga `github:` da `~/.ssh/authorized_keys`.

Se ogni chiave su un account sincronizzato ha già restrizioni SSH locali, la sincronizzazione registra il suo ID account GitHub in un commento `# omarchy-ssh-sync` in `~/.ssh/authorized_keys`. Rimuovi quel commento per interrompere la sincronizzazione mantenendo le tue chiavi con restrizioni.

GitHub rimuove le chiavi che non sono state usate con esso per un anno. Un computer che accede solo ai tuoi altri computer verrà eliminato in quel modo, e la sincronizzazione successiva rimuove il suo accesso.

## Agente SSH

Su un computer con un TPM, Omarchy esegue un agente SSH fin da subito: l'agente TPM, che conserva la chiave di questo computer. Le altre chiavi che aggiungi con `ssh-add` passano all'agente proprio di OpenSSH dietro di esso, così un unico agente serve entrambi, e digiti la passphrase di una chiave una volta per accesso.

Se hai configurato in precedenza il vecchio agente gcr, Omarchy lo ha lasciato stare. Scegli _Setup > Security > SSH > Switch to TPM_ per passare, poi disconnettiti e riconnettiti. Crea la chiave di questo computer, e se `~/.ssh/config` invia ssh a gcr, punta quella riga all'agente TPM e conserva il vecchio file come `~/.ssh/config.bak`. Esegui `ssh-add path/to/private-key` dopo ogni accesso per sbloccare una chiave che gcr sbloccava dal tuo portachiavi.

Se usi 1Password per SSH, la sua riga `IdentityAgent` in `~/.ssh/config` invia ssh oltre la chiave di questo computer, e `omarchy security ssh key` lo segnala. Rimuovi quella riga per usare la chiave TPM, o mantieni entrambe: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` mostra come permettere all'agente TPM di raggiungere anche le chiavi di 1Password.

## Il firewall

Il firewall è attivo per impostazione predefinita e blocca tutto il traffico in entrata, con alcune eccezioni:

| Consentito in entrata | Motivo |
| --- | --- |
| Porta 53317 | Condivisione file [LocalSend](https://localsend.org/) |
| DNS multicast (porta 5353) | Permette a stampanti e altri dispositivi sulla tua rete di trovarsi a vicenda. Annuncia anche il nome del tuo computer lì. |
| Ping, DHCP e rilevamento UPnP | Le autorizzazioni standard di UFW, incluso ottenere un indirizzo dal tuo router |
| Query DNS dai container Docker | Accettate solo all'indirizzo del bridge Docker (172.17.0.1), il resolver proprio del computer, dagli intervalli di indirizzi privati che Docker assegna ai suoi container |

Altre due cose sono bloccate che potresti aspettarti siano aperte:

- **SSH è disattivato** finché non lo attivi tramite _Setup > Security > SSH > Allow Logins_, che autorizza la tua chiave SSH, disattiva gli accessi con password, e solo allora apre la porta 22 (con limitazione della frequenza contro la forza bruta). _Stop Logins_ nello stesso menu lo disattiva di nuovo.
- **Docker non può aprire porte al mondo per sbaglio.** Omarchy usa la configurazione [ufw-docker](https://github.com/chaifeng/ufw-docker) per impedire che i tuoi container vengano esposti.

## Da dove proviene il tuo software

Per impostazione predefinita, Omarchy si affida solo a pacchetti dai repository core/extra/multilib propri di Arch (quelli di Arch Linux ARM sulle macchine ARM) e dal proprio Omarchy Package Repository. Puoi installare software dall'AUR, ma l'installazione di base non lo fa. Solo poche installazioni opzionali, come i browser di terze parti, attingono dall'AUR.

L'infrastruttura di distribuzione di Omarchy (le ISO, i pacchetti Omarchy, il mirror Arch) è ospitata sulla CDN di Cloudflare, dietro la sua protezione DDoS, che la mantiene disponibile. Tutto è firmato, vedi [chiavi di firma](#signing-keys).

## Cedere una macchina che hai già usato

Se stai cedendo la tua macchina a qualcun altro, non devi reinstallarla. Esegui _Remove > Factory Reset_ nel menu di Omarchy, digita `reset` per confermare, inserisci la password di cifratura del disco se richiesta, e riavvia.

Questo cancella ogni account utente e tutto in `/home`, elimina tutti i pacchetti e le modifiche di sistema che hai fatto dall'installazione, e cancella l'identità della macchina: connessioni di rete, chiavi host, e tutto. Ciò che si riavvia è la procedura guidata di configurazione del primo avvio, pronta per il suo nuovo proprietario per inserire il proprio nome e una password, che sblocca anche il disco se è cifrato.

Tre cose da sapere prima:

- Funziona ripristinando lo [snapshot](48-system-snapshots.md) di base che l'installer cattura, quindi è disponibile solo su macchine installate dall'ISO di Omarchy.
- Il ripristino alle impostazioni di fabbrica non è una cancellazione sicura. Su un disco non cifrato elimina i tuoi file, e su uno cifrato cambia la password senza ricifrare ciò che c'era. Se i dati erano sensibili, usa la procedura di cancellazione sicura del produttore del disco prima di reinstallare e cedere la macchina.
- Se hai attivato Secure Boot, [disattivalo](#turn-off-secure-boot) prima del ripristino. Una macchina che è stata spostata a systemd-boot per Secure Boot torna al suo bootloader originale, così il suo prossimo proprietario configura Secure Boot dall'inizio.

## Chiavi di firma

Ogni ISO e pacchetto Omarchy è firmato, così puoi verificare che ciò che hai scaricato è ciò che Omarchy ha pubblicato. La chiave pubblica per tutte le firme ISO e i pacchetti del repository Omarchy è `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifica su openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Anche il pacchetto `omarchy/omarchy-keyring` lo contiene, ed è il modo in cui qualsiasi futuro cambiamento di chiave raggiunge la tua macchina.

Puoi trovare la firma per qualsiasi release ISO aggiungendo `.sig` al suo URL, come `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`, o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Le ISO dell'edizione Cina iniziano invece con `omarchy-cn`, come `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot fa in modo che il tuo computer verifichi che il bootloader (il piccolo programma che avvia Omarchy) e il kernel siano firmati prima di avviarli, così nulla di manomesso può caricarsi all'avvio. Non ti serve per l'uso quotidiano, ma alcuni giochi sì, come [Fortnite](23-gaming.md#fortnite).

Funziona sulla maggior parte dei PC Intel e AMD, e su macchine UEFI ARM64 con TPM 2.0, ARM SMMU, e il kernel ARM64 firmato (`linux-omarchy-efi-signed`, come i laptop Snapdragon supportati). Non è disponibile su Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16, o macchine ARM senza TPM 2.0 o gestione delle chiavi UEFI Secure Boot. Lo ZBook necessita di una soluzione alternativa per la sospensione che entra in conflitto con Secure Boot.

Il modo più semplice per configurarlo è _Setup > Security > Secure Boot_ nel menu di Omarchy (`Super + Space`), che ti guida attraverso la configurazione e si riapre dopo ogni riavvio. Se quella voce di menu non c'è, Secure Boot non è disponibile su questa installazione. I passaggi seguenti sono la stessa cosa fatta manualmente. Sulle schede MSI, controlla anche il preset del firmware al passaggio 4 di [Attivare Secure Boot](#turn-on-secure-boot).

Diversi passaggi avvengono nelle tue impostazioni UEFI, la schermata di configurazione del firmware che un tempo si chiamava BIOS. `systemctl reboot --firmware-setup` riavvia direttamente in essa.

### Prima di iniziare

Sappi a cosa rinunci:

- L'ibernazione non funziona mentre Secure Boot è attivo.
- Alcuni snapshot più vecchi non possono essere ripristinati.

Poi controlla ciascuno di questi:

- **Windows con BitLocker?** [Sospendi BitLocker](#windows-and-bitlocker) prima di cambiare qualsiasi cosa nelle tue impostazioni UEFI.
- **Aggiornato?** Esegui `omarchy update` e riavvia se te lo chiede.
- **TPM 2.0 e IOMMU attivi?** Nelle tue impostazioni UEFI, attiva **TPM 2.0**, il chip di sicurezza nel tuo computer (spesso chiamato Intel PTT o AMD fTPM), e **IOMMU**, che delimita ciò che i dispositivi possono raggiungere in memoria (Intel VT-d o AMD-Vi).
- **Puoi cancellare le chiavi Secure Boot?** Le tue impostazioni UEFI devono permettertelo. Alcuni laptop, come molti Razer Blades, non lo fanno, e non possono ancora usare Secure Boot.
- **Ancora su Limine con un disco MBR?** Prima che Omarchy possa passare a systemd-boot per Secure Boot, il disco che contiene la tua partizione di sistema EFI deve usare GPT. Il passaggio si interrompe prima di apportare modifiche se trova MBR (`dos`).
- **Quale bootloader?** Esegui `omarchy boot backend`. Se dice `limine`, devi usare il menu piuttosto che i passaggi seguenti, perché prima sposta il tuo computer a systemd-boot, il bootloader di cui Secure Boot ha bisogno. Ciò richiede due riavvii e non può essere annullato. Lo spostamento elimina i tuoi snapshot più vecchi, e Windows potrebbe sparire dal menu di avvio, quindi assicurati che il menu di avvio proprio del tuo computer possa avviare Windows prima di iniziare.

### Attivare Secure Boot

1. Controlla se il tuo computer è pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se non stampa nulla, sei pronto. Se segnala un problema, risolvilo (vedi [Risoluzione dei problemi](#troubleshooting)) e esegui di nuovo il controllo.

2. Se hai già configurato Omarchy Secure Boot e conservato le sue chiavi, o gestisci le tue chiavi con `sbctl`, salta al passaggio 3. Se fai affidamento su altre chiavi Secure Boot personalizzate, fermati qui e verifica con chi gestisce quelle chiavi. Cancellarle può impedire a un altro sistema operativo di avviarsi. Altrimenti, riavvia nelle tue impostazioni UEFI con `systemctl reboot --firmware-setup`, cancella tutte le chiavi Secure Boot come mostrato nella tabella seguente, poi salva ed esci.

3. Tornato in Omarchy, registra le chiavi Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Sul Snapdragon X2 HP OmniBook Ultra 14, riavvia direttamente nelle impostazioni UEFI con `systemctl reboot --firmware-setup` e imposta **Secure Boot** su **Enabled** prima di avviare Omarchy. Al primo avvio immediatamente dopo **Clear All Secure Boot Keys**, il firmware HP può cancellare una volta le chiavi appena registrate (anche quando si entra direttamente in UEFI); se UEFI mostra ancora **Platform Key: Not Enrolled**, esci senza salvare, registra di nuovo una volta, poi attiva **Secure Boot** in UEFI. Sugli altri modelli, riavvia normalmente.

4. La maggior parte dei computer attiva Secure Boot da sola dopo questo. Se il tuo non lo fa, attivalo nelle tue impostazioni UEFI. Sulle schede ASUS, imposta anche **OS Type** su **Windows UEFI Mode**.

   Sulle schede MSI, se le tue impostazioni UEFI hanno un'opzione **Secure Boot Preset**, assicurati che sia impostata su **Maximum Security**, anche se Secure Boot si è attivato automaticamente. Fallo prima di riprendere BitLocker se lo hai sospeso. Il preset **Hardware/OS Compatibility** può consentire componenti di avvio che non superano i controlli di firma.

5. Controlla che funzioni. Ogni riga dovrebbe dire `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Se hai sospeso BitLocker, avvia Windows e [riattivalo](#windows-and-bitlocker).

### Cancellare le chiavi Secure Boot

Scegli l'opzione che cancella **tutte** le chiavi. Non scegliere **Restore Factory Keys**, **Reset All Keys**, o **Reset BIOS Defaults**. I nomi dei menu variano tra i modelli, quindi controlla il manuale del tuo computer se non riesci a trovarla.

| Marca | Dove trovarlo |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: attiva **Custom Mode**, poi **Delete All Keys**. Lascia Custom Mode attivo. Sui modelli con un menu _Security_ InsydeH2O (come l'XPS 13 DX13260), imposta **Secure Boot** su **Enabled**, **Select Secure Mode** su **Audit Mode**, poi sotto _Expert Key Management_ attiva **Custom Mode** e imposta **Delete all Keys** su **YES**; accetta qualsiasi codice di conferma mostrato al riavvio. Vedi [Risoluzione dei problemi](#troubleshooting). Se lo schermo resta nero all'avvio successivamente su un desktop con una scheda grafica, collega il monitor alla scheda madre invece. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Su alcuni modelli, **Reset to Setup Mode** non le cancella tutte. |
| **ASUS** | _Boot > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, poi _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, disattiva **Provision Factory Default Keys**, poi _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, poi _Key Management > Reset to Setup Mode_. Rispondi no se offre **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, poi _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (o _Boot Options_ su OmniBook): **Clear All Secure Boot Keys**, poi conferma quando riavvii. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lascia **Enforce Secure Boot** attivo. |

### Windows e BitLocker

BitLocker è la cifratura del disco di Windows, e può richiedere la sua chiave di recupero quando la configurazione di avvio cambia. Quindi se usi anche Windows con BitLocker, sospendilo mentre configuri Secure Boot. (Sospendere è sufficiente qui. Installare Omarchy accanto a Windows è diverso: per quello, BitLocker deve essere [disattivato completamente](04-dual-boot-install.md#bitlocker).)

Prima, salva la tua chiave di recupero di 48 cifre da qualche parte diversa da questo computer. Poi, prima di cambiare qualsiasi impostazione UEFI, apri un terminale come amministratore in Windows ed esegui:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quando sei pronto a riattivare BitLocker, avvia Windows dal menu di avvio proprio del tuo computer ed esegui questo in un terminale amministratore.

```powershell
manage-bde -protectors -enable C:
```

### Disattivare Secure Boot

1. Se usi Windows con BitLocker, [sospendilo](#windows-and-bitlocker) prima.
2. Riavvia nelle tue impostazioni UEFI con `systemctl reboot --firmware-setup` e imposta **Secure Boot** su **Disabled**.
3. Tornato in Omarchy, esegui:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Se hai sospeso BitLocker, avvia Windows e [riattivalo](#windows-and-bitlocker).

### Risoluzione dei problemi

| Problema | Soluzione |
|---|---|
| Il controllo menziona i moduli DKMS | I moduli DKMS sono driver che il tuo computer ha costruito da sé, e Secure Boot non può caricarli. Rimuovi il pacchetto `-dkms` che indica e la sua cartella residua in `/var/lib/dkms`, o sostituiscilo con la versione firmata di Omarchy, come `linux-omarchy-nvidia-open` per `nvidia-open-dkms`. Per i controller Xbox, esegui `omarchy install gaming xbox-controllers`. I driver firmati richiedono che `linux-omarchy` sia il tuo unico kernel, e che non sia trattenuto dagli aggiornamenti. |
| Manca TPM 2.0 | Attiva **TPM 2.0** (Intel PTT o AMD fTPM) nelle tue impostazioni UEFI. Se c'è un'impostazione PCR bank, scegli **SHA-256**. |
| IOMMU non è disponibile | Attiva **Intel VT-d** o **AMD-Vi** nelle tue impostazioni UEFI. |
| `iommu.passthrough=0 missing or overridden` | Esegui `sudo omarchy boot rebuild` e riavvia. |
| Un errore di chiave `immutable` durante la registrazione | Il tuo firmware potrebbe aver cancellato solo una chiave. Se stai configurando con nuove chiavi, usa l'opzione che cancella **tutte** le chiavi Secure Boot. |
| La configurazione continua a chiederti di cancellare le chiavi, o l'UEFI offre solo **Audit Mode** | Sul firmware Dell interessato, cancella tutte le chiavi Secure Boot e seleziona **Audit Mode** in UEFI. Sul firmware InsydeH2O dell'XPS 13 DX13260 (scheda _Security_), imposta **Secure Boot** su **Enabled**, **Select Secure Mode** su **Audit Mode**, poi sotto _Expert Key Management_ imposta **Custom Mode** su **Enabled** e **Delete all Keys** su **YES**, e accetta il codice di conferma mostrato al riavvio. L'applicazione di Secure Boot resta disattivata mentre il firmware è in Audit Mode. Avvia Omarchy e apri _Setup > Security > Secure Boot_. Scegli **Re-enroll Secure Boot keys** se offerto, poi conferma **Enable Secure Boot now?** e segui le istruzioni di riavvio della procedura guidata. |
| `SecureBoot=0` dopo il riavvio | Attiva **Secure Boot** nelle tue impostazioni UEFI. Sulle schede ASUS, imposta anche **OS Type** su **Windows UEFI Mode**. |
| Un errore `extra signature` | Un altro strumento, come `sbctl sign`, ha rifirmato i file di avvio di Omarchy. Esegui `sudo omarchy boot secure status` e usa `sudo sbctl remove-file <path>` per ciascun percorso elencato sulla riga `sbctl tracking`. Se l'errore indica il kernel, reinstallalo con `sudo pacman -S linux-omarchy`. Se indica il loader, esegui `sudo pacman -S systemd-boot-omarchy-signed`. Poi esegui `sudo omarchy boot rebuild`. Non usare `sbctl sign` sui file di Omarchy. |
| Il ripristino alle impostazioni di fabbrica o il ripristino di uno snapshot si rifiuta di eseguirsi | [Disattiva Secure Boot](#turn-off-secure-boot) prima. |
