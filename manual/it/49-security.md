# Sicurezza

Omarchy prende la sicurezza estremamente sul serio. Questo deve essere un sistema operativo che puoi usare per fare _Lavoro Vero_ nel _Mondo Reale_, dove perdere un laptop non può portare a un'emergenza di sicurezza. Già pronto all'uso, senza nulla da configurare:

- **L'attuale ISO di Omarchy cifra il tuo sistema e i tuoi file.** Usa LUKS, la cifratura del disco standard di Linux. La password del disco protegge i tuoi file se il computer viene perso o rubato. Le installazioni più vecchie potrebbero essere state configurate senza cifratura.
- **Il firewall è attivo.** Tutto il traffico in entrata è bloccato, tranne il poco che serve a una rete domestica. Vedi [il firewall](#the-firewall).
- **Le correzioni di sicurezza arrivano rapidamente.** Arch, la distribuzione su cui è basato Omarchy, è una distribuzione rolling, quindi una correzione per qualsiasi vulnerabilità è disponibile non appena viene pacchettizzata. Esegui `omarchy update` e ce l'hai.
- **Il tuo software proviene da un breve elenco di fonti.** Vedi [da dove proviene il tuo software](#where-your-software-comes-from).

Il resto di questo capitolo riguarda ciò che puoi modificare: le tue password, quando la macchina le chiede, come cedere una macchina a qualcun altro e Secure Boot. Per l'accesso con impronta digitale e FIDO2, vedi [autenticazione hardware](38-hardware-authentication.md).

## Modificare le tue password

Un'installazione cifrata ha due password: una sblocca l'unità all'avvio, l'altra serve per l'accesso e per `sudo`. La configurazione iniziale le rende uguali, e _Update > Password_ nel menu di Omarchy (`Super + Space`) le modifica entrambe insieme, in modo che restino uguali. Chiede la password attuale dell'unità, poi quella nuova, modifica quella dell'unità e poi imposta la tua password di accesso in modo che corrisponda.

- Su una macchina senza cifratura dell'unità, modifica solo la tua password di accesso.
- Se una modifica viene interrotta, esegui di nuovo _Update > Password_. Chiede la password che sblocca l'unità in questo momento, completa la modifica e imposta la tua password di accesso su quella.
- Per modificare la password di un'altra unità cifrata, esegui `omarchy drive password` in un terminale.

## Sudo senza password

A volte vuoi che `sudo` smetta di chiedere, il più delle volte quando un agente AI sta facendo un lungo tratto di lavoro di sistema per te. _Setup > Security > Passwordless Sudo_ chiede per quanto tempo consentire l'accesso: **15 minuti**, **1 ora**, **1 giorno** o **In modo permanente**. Un'icona di avviso rossa appare accanto agli altri indicatori nella barra superiore mentre l'accesso è attivo. Fai clic su di essa o esegui di nuovo il comando per disattivare l'accesso. Puoi anche passare un tuo numero di minuti (da 1 a 1440) con `omarchy security passwordless sudo 30`, oppure usare `omarchy security passwordless sudo permanent`.

L'accesso a tempo scade automaticamente, anche immediatamente dopo la ripresa da una sospensione che ha superato la scadenza. Riavviare il computer lo termina in anticipo. L'accesso permanente sopravvive ai riavvii e resta attivo finché non lo disattivi.

Un aggiornamento di Omarchy può terminare in anticipo l'accesso a tempo. E se il comando segnala un errore di autorizzazione o di pulizia, risolvilo prima di riprovare: un errore non significa che l'accesso senza password sia disattivato.

Sii lucido su questo punto: mentre è attivo, qualsiasi cosa in esecuzione come tuo utente può fare qualsiasi cosa come root senza che venga chiesto nulla. È proprio questo il punto, ed è anche tutto il rischio.

## Accesso senza password

Alcune macchine devono avviarsi senza nessuno lì a digitare la password del disco: una macchina remota, un server domestico o una che hai affidato a un agente. _Setup > Security > Passwordless Login_ inserisce nell'immagine di avvio una chiave che sblocca il disco, in modo che la macchina si avvii direttamente sul tuo desktop, per il **Prossimo avvio**, i **Prossimi 3 avvii** o **Sempre**. Anche il risveglio dalla sospensione smette di chiederti la password. Eseguilo di nuovo per disattivarlo, il che rimuove la chiave dal disco.

Mentre è attivo, la cifratura non protegge più la macchina da chi la prende: la chiave viaggia con essa. Attivalo solo per il tempo che ti serve. (Per le installazioni senza intervento su macchine di questo tipo, vedi [installazioni non presidiate](06-unattended-installs.md).)

## Chiavi SSH

Ogni computer con un TPM, il chip di sicurezza integrato nella maggior parte dei laptop dal 2016, può avere una chiave SSH propria, legata a quel chip. Nessun segreto viene mai copiato tra i tuoi computer, e perdere un laptop significa rimuovere una chiave. Esegui `omarchy security ssh key` per vedere la chiave pubblica di questo computer. La prima volta, ne crea una.

La chiave funziona senza passphrase né richiesta, e il suo file è inutile su qualsiasi altra macchina, quindi non può essere copiato e usato altrove. Un programma in esecuzione come te su questo computer può comunque usarla mentre è in esecuzione. Le chiavi TPM sono ECDSA, non Ed25519, e sia GitHub sia OpenSSH le accettano.

Un computer senza TPM, come un Mac Apple Silicon, non riceve alcuna chiave da Omarchy. Portane una tua, con una passphrase.

Per usare la chiave tra i tuoi computer, accedi con `gh auth login` per mostrare Publish e Revoke nel menu SSH.

1. Scegli _Setup > Security > SSH > Publish SSH Key to GitHub_ su ogni computer, oppure esegui `omarchy security ssh publish`. Crea la chiave se non ce n'è ancora una, la copia e apre la pagina di GitHub per aggiungerla. Dalle come titolo il nome del computer, in modo da poterle distinguere. È anche ciò che ti consente di fare `git push` tramite SSH.
2. Su un computer a cui vuoi accedere, scegli _Setup > Security > SSH > Allow SSH Logins_ e scegli di prendere le tue chiavi da GitHub.
3. Quando aggiungi o ritiri un computer, scegli _Setup > Security > SSH > Sync SSH Keys from GitHub_ (oppure esegui `omarchy security ssh sync`) su quelli a cui accedi. Aggiunge le chiavi pubblicate da allora e rimuove quelle che hai eliminato da GitHub. Le chiavi che hai aggiunto a mano vengono lasciate stare. Ogni account è legato al suo GitHub account ID, quindi se qualcun altro dovesse mai prendere il tuo nome utente, la sincronizzazione si rifiuta invece di far entrare le sue chiavi. Dopo aver rinominato il tuo account, sincronizza il nuovo nome.

Per ritirare un computer, o tagliar fuori uno che hai perso, scegli _Setup > Security > SSH > Revoke SSH Key on GitHub_ (oppure esegui `omarchy security ssh revoke`). Apre la pagina di GitHub con le tue chiavi e mostra l'impronta digitale di questo computer, in modo che tu possa eliminare quella giusta, poi sincronizza come al passaggio 3. Se elimini l'ultima chiave sul tuo account GitHub, la sincronizzazione si rifiuta invece di bloccarti fuori, quindi rimuovi a mano la sua riga `github:` da `~/.ssh/authorized_keys`.

Se ogni chiave su un account sincronizzato ha già restrizioni SSH locali, la sincronizzazione registra il suo GitHub account ID in un commento `# omarchy-ssh-sync` in `~/.ssh/authorized_keys`. Rimuovi quel commento per interrompere la sincronizzazione mantenendo le tue chiavi con restrizioni.

GitHub rimuove le chiavi che non sono state usate con esso per un anno. Un computer che accede solo ai tuoi altri computer verrà eliminato in questo modo, e la sincronizzazione successiva rimuoverà il suo accesso.

## Agente SSH

Su un computer con un TPM, Omarchy esegue un agente SSH già pronto all'uso: l'agente TPM, che conserva la chiave di questo computer. Le altre chiavi che aggiungi con `ssh-add` vanno nell'agente proprio di OpenSSH dietro di esso, quindi un solo agente serve entrambi, e digiti la passphrase di una chiave una volta per accesso.

Se in precedenza hai configurato il vecchio agente gcr, Omarchy lo ha lasciato stare. Scegli _Setup > Security > SSH > Switch SSH to TPM_ per passare a esso, poi esci e rientra. Crea la chiave di questo computer e, se `~/.ssh/config` invia ssh a gcr, punta quella riga all'agente TPM e conserva il vecchio file come `~/.ssh/config.bak`. Esegui `ssh-add path/to/private-key` dopo ogni accesso per sbloccare una chiave che gcr sbloccava dal tuo portachiavi.

Se usi 1Password per SSH, la sua riga `IdentityAgent` in `~/.ssh/config` invia ssh oltre la chiave di questo computer, e `omarchy security ssh key` lo dice. Rimuovi quella riga per usare la chiave TPM, oppure mantieni entrambe: `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` mostra come consentire all'agente TPM di raggiungere anche le chiavi di 1Password.

## Il firewall

Il firewall è attivo per impostazione predefinita e blocca tutto il traffico in entrata, con alcune eccezioni:

| Consentito in entrata | Perché |
| --- | --- |
| Porta 53317 | Condivisione file [LocalSend](https://localsend.org/) |
| Multicast DNS (porta 5353) | Consente a stampanti e altri dispositivi sulla tua rete di trovarsi tra loro. Annuncia anche il nome del tuo computer lì. |
| Ping, DHCP e rilevamento UPnP | Le concessioni standard di UFW, incluso ottenere un indirizzo dal tuo router |
| Query DNS dai container Docker | Accettate solo all'indirizzo del bridge Docker (172.17.0.1), il resolver proprio del computer, dagli intervalli di indirizzi privati che Docker assegna ai suoi container |

Altre due cose sono bloccate, anche se potresti aspettarti che siano aperte:

- **SSH è disattivato** finché non lo attivi tramite _Setup > Security > SSH > Allow SSH Logins_, che autorizza la tua chiave SSH, disattiva gli accessi con password e solo allora apre la porta 22 (con limite di frequenza contro la forza bruta). _Stop SSH Logins_ nello stesso menu lo disattiva di nuovo.
- **Docker non può aprire porte al mondo per sbaglio.** Omarchy usa la configurazione [ufw-docker](https://github.com/chaifeng/ufw-docker) per impedire che i tuoi container vengano esposti.

## Da dove proviene il tuo software

Per impostazione predefinita, Omarchy si affida solo a pacchetti dai repository core/extra/multilib propri di Arch (quelli di Arch Linux ARM sulle macchine ARM) e dal suo Omarchy Package Repository. Puoi installare software dall'AUR, ma l'installazione di base non lo fa. Solo alcune installazioni facoltative, come i browser di terze parti, attingono dall'AUR.

L'infrastruttura di distribuzione di Omarchy (le ISO, i pacchetti Omarchy, il mirror Arch) è ospitata sulla CDN di Cloudflare, dietro la sua protezione DDoS, che la mantiene disponibile. Tutto è firmato, vedi [chiavi di firma](#signing-keys).

## Cedere una macchina che hai già usato

Se stai cedendo la tua macchina a qualcun altro, non devi reinstallarla. Esegui _Remove > Factory Reset_ nel menu di Omarchy, digita `reset` per confermare, inserisci la password di cifratura dell'unità se richiesta e riavvia.

Questo cancella ogni account utente e tutto in `/home`, elimina tutti i pacchetti e le modifiche di sistema che hai fatto dall'installazione e cancella l'identità della macchina: connessioni di rete, chiavi host e tutto. Ciò che si riavvia è la procedura guidata di configurazione del primo avvio, pronta perché il nuovo proprietario inserisca il proprio nome e una password, che sblocca anche l'unità se è cifrata.

Tre cose da sapere prima:

- Funziona ripristinando la [istantanea](48-system-snapshots.md) di base che il programma di installazione crea, quindi è disponibile solo su macchine installate dalla ISO di Omarchy.
- Il ripristino alle impostazioni di fabbrica non è una cancellazione sicura. Su un'unità non cifrata elimina i tuoi file, e su una cifrata modifica la password senza cifrare di nuovo ciò che c'era. Se i dati erano sensibili, usa la procedura di cancellazione sicura del produttore dell'unità prima di reinstallare e cedere la macchina.
- Se hai attivato Secure Boot, [disattivalo](#turn-off-secure-boot) prima del ripristino. Una macchina che è stata spostata su systemd-boot per Secure Boot torna al suo bootloader originale, quindi il suo prossimo proprietario configura Secure Boot fin dall'inizio.

## Chiavi di firma

Ogni ISO e pacchetto Omarchy è firmato, quindi puoi verificare che ciò che hai scaricato è ciò che Omarchy ha pubblicato. La chiave pubblica per tutte le firme delle ISO e per i pacchetti del repository Omarchy è `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifica su openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Anche il pacchetto `omarchy/omarchy-keyring` la contiene, ed è il modo in cui qualsiasi futuro cambio di chiave raggiunge la tua macchina.

Puoi trovare la firma per qualsiasi release ISO aggiungendo `.sig` al suo URL, come `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Le ISO dell'edizione China iniziano invece con `omarchy-cn`, come `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot fa sì che il computer verifichi che il bootloader (il piccolo programma che avvia Omarchy) e il kernel siano firmati prima di avviarli, in modo che nulla di manomesso possa caricarsi all'avvio. Non ti serve per l'uso quotidiano, ma ad alcuni giochi sì, come [Fortnite](23-gaming.md#fortnite).

Funziona sulla maggior parte dei PC Intel e AMD, e sulle macchine UEFI ARM64 con TPM 2.0, ARM SMMU e il kernel ARM64 firmato (`linux-omarchy-efi-signed`, come i laptop Snapdragon supportati). Non è disponibile su Mac, Raspberry Pi, Steam Deck, HP ZBook Ultra G3a 16 o macchine ARM senza TPM 2.0 o senza gestione delle chiavi UEFI Secure Boot. Lo ZBook ha bisogno di una soluzione alternativa per la sospensione che è in conflitto con Secure Boot.

Il modo più semplice per configurarlo è _Setup > Security > Secure Boot_ nel menu di Omarchy (`Super + Space`), che ti guida in tutto ciò che segue e si riapre dopo ogni riavvio. Se quella voce di menu non c'è, Secure Boot non è disponibile su questa installazione. I passaggi qui sotto sono la stessa cosa fatta a mano.

Diversi passaggi avvengono nelle impostazioni UEFI, la schermata di configurazione del firmware che un tempo veniva chiamata BIOS. `systemctl reboot --firmware-setup` riavvia direttamente in essa.

### Prima di iniziare

Sappi a cosa rinunci:

- L'ibernazione non funziona mentre Secure Boot è attivo.
- Alcune istantanee più vecchie non possono essere ripristinate.

Poi verifica ciascun punto:

- **Windows con BitLocker?** [Sospendi BitLocker](#windows-and-bitlocker) prima di modificare qualsiasi cosa nelle impostazioni UEFI.
- **Aggiornato?** Esegui `omarchy update` e riavvia se te lo chiede.
- **TPM 2.0 e IOMMU attivi?** Nelle impostazioni UEFI, attiva **TPM 2.0**, il chip di sicurezza nel tuo computer (spesso chiamato Intel PTT o AMD fTPM), e **IOMMU**, che delimita ciò a cui i dispositivi possono accedere in memoria (Intel VT-d o AMD-Vi).
- **Puoi cancellare le chiavi Secure Boot?** Le tue impostazioni UEFI devono consentirtelo. Alcuni laptop, come molti Razer Blades, non lo fanno e non possono ancora usare Secure Boot.
- **Ancora su Limine con un disco MBR?** Prima che Omarchy possa passare a systemd-boot per Secure Boot, il disco che contiene la tua partizione di sistema EFI deve usare GPT. Il passaggio si ferma prima di fare modifiche se trova MBR (`dos`).
- **Quale bootloader?** Esegui `omarchy boot backend`. Se dice `limine`, devi usare il menu invece dei passaggi qui sotto, perché prima sposta il tuo computer su systemd-boot, il bootloader di cui Secure Boot ha bisogno. Questo richiede due riavvii e non può essere annullato. Lo spostamento elimina le tue istantanee più vecchie, e Windows potrebbe sparire dal menu di avvio, quindi assicurati che il menu di avvio proprio del tuo computer possa avviare Windows prima di iniziare.

### Attivare Secure Boot

1. Verifica se il tuo computer è pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se non stampa nulla, sei pronto. Se segnala un problema, risolvilo (vedi [Risoluzione dei problemi](#troubleshooting)) ed esegui di nuovo la verifica.

2. Se hai già configurato Omarchy Secure Boot e conservato le sue chiavi, o gestisci le tue chiavi con `sbctl`, passa al passaggio 3. Se ti affidi ad altre chiavi Secure Boot personalizzate, fermati qui e verifica con chi gestisce quelle chiavi. Cancellarle può impedire a un altro sistema operativo di avviarsi. Altrimenti, riavvia nelle impostazioni UEFI con `systemctl reboot --firmware-setup`, cancella tutte le chiavi Secure Boot come mostrato nella tabella qui sotto, poi salva ed esci.

3. Tornato in Omarchy, registra le chiavi Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Sul Snapdragon X2 HP OmniBook Ultra 14, riavvia direttamente nelle impostazioni UEFI con `systemctl reboot --firmware-setup` e imposta **Secure Boot** su **Enabled** prima di avviare Omarchy. Al primo avvio immediatamente successivo a **Clear All Secure Boot Keys**, il firmware HP può cancellare una volta le chiavi appena registrate (anche quando si entra direttamente in UEFI); se UEFI mostra ancora **Platform Key: Not Enrolled**, esci senza salvare, registralo ancora una volta, poi attiva **Secure Boot** in UEFI. Su altri modelli, riavvia normalmente.

4. La maggior parte dei computer attiva Secure Boot da sola dopo questo. Se il tuo non lo fa, attivalo nelle impostazioni UEFI. Sulle schede ASUS, imposta anche **OS Type** su **Windows UEFI Mode**.

5. Verifica che funzioni. Ogni riga dovrebbe dire `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Se hai sospeso BitLocker, avvia Windows e [riattivalo](#windows-and-bitlocker).

### Cancellare le chiavi Secure Boot

Scegli l'opzione che cancella **tutte** le chiavi. Non scegliere **Restore Factory Keys**, **Reset All Keys** o **Reset BIOS Defaults**. I nomi dei menu variano tra i modelli, quindi consulta il manuale del tuo computer se non riesci a trovarla.

| Marchio | Dove si trova |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: attiva **Custom Mode**, poi **Delete All Keys**. Lascia Custom Mode attivo. Sui modelli con un menu _Security_ InsydeH2O (come XPS 13 DX13260), imposta **Secure Boot** su **Enabled**, **Select Secure Mode** su **Audit Mode**, poi in _Expert Key Management_ attiva **Custom Mode** e imposta **Delete all Keys** su **YES**; accetta qualsiasi codice di conferma mostrato al riavvio. Vedi [Risoluzione dei problemi](#troubleshooting). Se lo schermo resta nero all'avvio successivo su un desktop con una scheda grafica, collega il monitor alla scheda madre. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Su alcuni modelli, **Reset to Setup Mode** non le cancella tutte. |
| **ASUS** | _Boot > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, poi _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, disattiva **Provision Factory Default Keys**, poi _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, poi _Key Management > Reset to Setup Mode_. Rispondi no se offre **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, poi _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (o _Boot Options_ su OmniBook): **Clear All Secure Boot Keys**, poi conferma quando riavvii. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lascia **Enforce Secure Boot** attivo. |

### Windows e BitLocker

BitLocker è la cifratura del disco di Windows, e può chiedere la sua chiave di ripristino quando la configurazione di avvio cambia. Quindi, se usi anche Windows con BitLocker, sospendilo mentre configuri Secure Boot. (Sospendere è sufficiente qui. Installare Omarchy accanto a Windows è diverso: per quello, BitLocker deve essere [disattivato completamente](04-dual-boot-install.md#bitlocker).)

Prima salva la tua chiave di ripristino di 48 cifre da qualche parte che non sia questo computer. Poi, prima di modificare qualsiasi impostazione UEFI, apri un terminale come amministratore in Windows ed esegui:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quando sei pronto a riattivare BitLocker, avvia Windows dal menu di avvio proprio del tuo computer ed esegui questo in un terminale da amministratore.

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
| La verifica menziona moduli DKMS | I moduli DKMS sono driver che il tuo computer ha compilato da sé, e Secure Boot non può caricarli. Rimuovi il pacchetto `-dkms` che indica e la sua cartella residua in `/var/lib/dkms`, oppure sostituiscilo con la versione firmata di Omarchy, come `linux-omarchy-nvidia-open` per `nvidia-open-dkms`. Per i controller Xbox, esegui `omarchy install gaming xbox-controllers`. I driver firmati richiedono che `linux-omarchy` sia il tuo unico kernel, e che non sia trattenuto dagli aggiornamenti. |
| TPM 2.0 è mancante | Attiva **TPM 2.0** (Intel PTT o AMD fTPM) nelle impostazioni UEFI. Se c'è un'impostazione per il banco PCR, scegli **SHA-256**. |
| IOMMU non è disponibile | Attiva **Intel VT-d** o **AMD-Vi** nelle impostazioni UEFI. |
| `iommu.passthrough=0 missing or overridden` | Esegui `sudo omarchy boot rebuild` e riavvia. |
| Un errore di chiave `immutable` durante la registrazione | Il tuo firmware potrebbe aver cancellato solo una chiave. Se stai configurando con nuove chiavi, usa l'opzione che cancella **tutte** le chiavi Secure Boot. |
| La configurazione continua a chiederti di cancellare le chiavi, o UEFI offre solo **Audit Mode** | Sul firmware Dell interessato, cancella tutte le chiavi Secure Boot e seleziona **Audit Mode** in UEFI. Sul firmware InsydeH2O di XPS 13 DX13260 (scheda _Security_), imposta **Secure Boot** su **Enabled**, **Select Secure Mode** su **Audit Mode**, poi in _Expert Key Management_ imposta **Custom Mode** su **Enabled** e **Delete all Keys** su **YES**, e accetta il codice di conferma mostrato al riavvio. L'applicazione di Secure Boot resta disattivata mentre il firmware è in Audit Mode. Avvia Omarchy e apri _Setup > Security > Secure Boot_. Scegli **Re-enroll Secure Boot keys** se offerto, poi conferma **Enable Secure Boot now?** e segui le istruzioni di riavvio della procedura guidata. |
| `SecureBoot=0` dopo il riavvio | Attiva **Secure Boot** nelle impostazioni UEFI. Sulle schede ASUS, imposta anche **OS Type** su **Windows UEFI Mode**. |
| Un errore `extra signature` | Un altro strumento, come `sbctl sign`, ha rifirmato i file di avvio di Omarchy. Esegui `sudo omarchy boot secure status` e usa `sudo sbctl remove-file <path>` per ogni percorso elencato nella riga `sbctl tracking`. Se l'errore indica il kernel, reinstallalo con `sudo pacman -S linux-omarchy`. Se indica il loader, esegui `sudo pacman -S systemd-boot-omarchy-signed`. Poi esegui `sudo omarchy boot rebuild`. Non usare `sbctl sign` sui file di Omarchy. |
| Il ripristino alle impostazioni di fabbrica o il ripristino di un'istantanea si rifiuta di partire | [Disattiva Secure Boot](#turn-off-secure-boot) prima. |
