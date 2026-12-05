# Sicurezza

Omarchy prende la sicurezza estremamente sul serio. È pensato per essere un sistema operativo che puoi usare per fare _Lavoro Vero_ nel _Mondo Reale_, dove perdere un portatile non può trasformarsi in un'emergenza di sicurezza. Fin da subito, senza che tu debba configurare nulla:

- **L'attuale ISO di Omarchy cripta il tuo sistema e i tuoi file.** Usa LUKS, la crittografia del disco standard di Linux. La password del disco protegge i tuoi file se il computer viene perso o rubato. Le installazioni più vecchie potrebbero essere state configurate senza crittografia.
- **Il firewall è attivo.** Tutto il traffico in entrata è bloccato, tranne quel poco che serve a una rete domestica. Vedi [il firewall](#the-firewall).
- **Le correzioni di sicurezza arrivano rapidamente.** Arch, la distribuzione su cui è basato Omarchy, è una distribuzione rolling, quindi una correzione per qualsiasi vulnerabilità è disponibile non appena viene pacchettizzata. Esegui `omarchy update` e ce l'hai.
- **Il tuo software proviene da un breve elenco di fonti.** Vedi [da dove proviene il tuo software](#where-your-software-comes-from).

Il resto di questo capitolo riguarda ciò che puoi cambiare: le tue password, quando la macchina le chiede, come cedere una macchina e Secure Boot. Per l'accesso con impronta digitale e FIDO2, vedi [autenticazione hardware](38-hardware-authentication.md).

## Cambiare le tue password

Un'installazione criptata ha due password: una sblocca il disco all'avvio, l'altra serve per l'accesso e per `sudo`. La configurazione le rende uguali, e _Aggiornamento > Password_ nel menu di Omarchy (`Super + Space`) le cambia entrambe insieme, così restano uguali. Chiede la password attuale del disco, poi quella nuova, cambia quella del disco e quindi imposta la tua password di accesso in modo che corrisponda.

- Su una macchina senza crittografia del disco, cambia solo la tua password di accesso.
- Se una modifica viene interrotta, esegui di nuovo _Aggiornamento > Password_. Chiede la password che sblocca ora il disco, completa la modifica e imposta la tua password di accesso su quella.
- Per cambiare la password di un altro disco criptato, esegui `omarchy drive password` in un terminale.

## Sudo senza password

A volte vuoi che `sudo` smetta di chiedere, il più delle volte quando un agente AI sta facendo per te un lungo tratto di lavoro di sistema. _Configurazione > Sicurezza > Sudo senza password_ chiede per quanto tempo consentire l'accesso: **15 minuti**, **1 Hour**, **1 Day** o **Permanently**. Un'icona di avviso rossa appare accanto agli altri indicatori nella barra superiore mentre l'accesso è attivo. Cliccala o esegui di nuovo il comando per disattivare l'accesso. Puoi anche passare un tuo numero di minuti (da 1 a 1440) con `omarchy sudo passwordless 30`, oppure usare `omarchy sudo passwordless permanent`.

L'accesso a tempo scade automaticamente, anche subito dopo la ripresa da una sospensione che ha superato la scadenza. Riavviare il computer lo termina in anticipo. L'accesso permanente sopravvive ai riavvii e resta abilitato finché non lo disabiliti.

Un aggiornamento di Omarchy può terminare in anticipo l'accesso a tempo. E se il comando segnala un errore di autorizzazione o di pulizia, risolvilo prima di riprovare: un errore non significa che l'accesso senza password sia disattivato.

Sii lucido su questo: mentre è attivo, qualsiasi cosa in esecuzione con il tuo utente può fare qualsiasi cosa come root senza che venga chiesto nulla. È proprio questo il punto, ed è anche tutto il rischio.

## Accesso senza password

Alcune macchine devono avviarsi senza nessuno lì a digitare la password del disco: una macchina remota, un server domestico o una che hai affidato a un agente. _Configurazione > Sicurezza > Accesso senza password_ inserisce nell'immagine di avvio una chiave che sblocca il disco, così la macchina si avvia direttamente al tuo desktop, per il **Next boot**, le **Next 3 boots** o **Always**. Anche al risveglio dalla sospensione smette di chiedere la tua password. Eseguilo di nuovo per disattivarlo, il che rimuove la chiave dal disco.

Mentre è attivo, la crittografia non protegge più la macchina da chi la prende: la chiave viaggia con essa. Attivalo solo per il tempo che ti serve. (Per le installazioni senza intervento di macchine di questo tipo, vedi [installazioni non presidiate](06-unattended-installs.md).)

## Agente SSH

Se la tua chiave SSH ha una passphrase, ti viene chiesta ogni volta che fai `ssh` o `git push`. Un agente SSH conserva per te la chiave sbloccata, così digiti la passphrase una sola volta. Omarchy non ne esegue uno fin da subito, ma basta un passaggio per attivarlo:

1. Scegli _Configurazione > Sicurezza > Agente SSH_ nel menu di Omarchy.
2. Esci e rientra, così ogni app ne viene a conoscenza.

La prima volta che usi una chiave con una passphrase, una finestra di dialogo te la chiede, con l'opzione di ricordarla nel tuo portachiavi così non ti viene chiesta di nuovo.

Per disattivarlo, scegli _Rimuovi > Servizi > Agente SSH_ ed esci e rientra.

Se usi 1Password per le tue chiavi SSH, non ti serve. 1Password ha il suo agente.

## Il firewall

Il firewall è attivo per impostazione predefinita e blocca tutto il traffico in entrata, con alcune eccezioni:

| Consentito in entrata | Perché |
| --- | --- |
| Porta 53317 | Condivisione file con [LocalSend](https://localsend.org/) |
| Multicast DNS (porta 5353) | Consente a stampanti e altri dispositivi sulla tua rete di trovarsi tra loro. Annuncia anche lì il nome del tuo computer. |
| Ping, DHCP e rilevamento UPnP | Le concessioni standard di UFW, incluso ottenere un indirizzo dal tuo router |
| Query DNS dai container Docker | Accettate solo all'indirizzo bridge di Docker (172.17.0.1), il resolver del computer stesso, dagli intervalli di indirizzi privati che Docker assegna ai suoi container |

Altre due cose sono bloccate che potresti aspettarti aperte:

- **SSH è disattivato** finché non lo attivi tramite _Configurazione > Sicurezza > SSHD_, che autorizza la tua chiave SSH, disattiva gli accessi con password e solo allora apre la porta 22 (con limitazione della frequenza contro la forza bruta).
- **Docker non può aprire porte verso il mondo per sbaglio.** Omarchy usa la configurazione [ufw-docker](https://github.com/chaifeng/ufw-docker) per evitare che i tuoi container vengano esposti.

## Da dove proviene il tuo software

Per impostazione predefinita, Omarchy si affida solo a pacchetti dai repository core/extra/multilib di Arch stessa (quelli di Arch Linux ARM sulle macchine ARM) e dal suo Omarchy Package Repository. Puoi installare software dall'AUR, ma l'installazione di base non lo fa. Solo poche installazioni opzionali, come i browser di terze parti, attingono dall'AUR.

L'infrastruttura di distribuzione di Omarchy (le ISO, i pacchetti Omarchy, il mirror di Arch) è ospitata sulla CDN di Cloudflare, dietro la sua protezione DDoS, che la mantiene disponibile. Tutto è firmato, vedi [chiavi di firma](#signing-keys).

## Cedere una macchina che hai già usato

Se stai cedendo la tua macchina a qualcun altro, non devi reinstallarla. Esegui _Rimuovi > Ripristino di fabbrica_ nel menu di Omarchy, digita `reset` per confermare, inserisci la password di crittografia del disco se ti viene chiesta e riavvia.

Questo cancella ogni account utente e tutto ciò che sta in `/home`, butta via tutti i pacchetti e le modifiche di sistema che hai fatto dall'installazione e cancella l'identità della macchina: connessioni di rete, chiavi host e tutto. Ciò che torna su è la procedura guidata di configurazione del primo avvio, pronta perché il suo nuovo proprietario inserisca il proprio nome e una password, che sblocca anche il disco se è criptato.

Tre cose da sapere prima:

- Funziona ripristinando l'[istantanea](48-system-snapshots.md) di base che il programma di installazione scatta, quindi è disponibile solo su macchine installate dall'ISO di Omarchy.
- Il ripristino di fabbrica non è una cancellazione sicura. Su un disco non criptato elimina i tuoi file, e su uno criptato cambia la password senza ricriptare ciò che c'era. Se i dati erano sensibili, usa la procedura di cancellazione sicura del produttore del disco prima di reinstallare e cedere la macchina.
- Se hai attivato Secure Boot, [disattivalo](#turn-off-secure-boot) prima del ripristino. Una macchina che è stata spostata a systemd-boot per Secure Boot torna al suo bootloader originale, così il suo prossimo proprietario configura Secure Boot fin dall'inizio.

## Chiavi di firma

Ogni ISO e pacchetto Omarchy è firmato, così puoi verificare che ciò che hai scaricato è ciò che Omarchy ha pubblicato. La chiave pubblica per tutte le firme delle ISO e i pacchetti del repository Omarchy è `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifica su openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Anche il pacchetto `omarchy/omarchy-keyring` la contiene, ed è il modo in cui qualsiasi futura modifica della chiave raggiunge la tua macchina.

Puoi trovare la firma di qualsiasi release ISO aggiungendo `.sig` al suo URL, come `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Le ISO dell'edizione China iniziano invece con `omarchy-cn`, come `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot fa sì che il tuo computer verifichi che il bootloader (il piccolo programma che avvia Omarchy) e il kernel siano firmati prima di avviarli, così all'avvio non può caricarsi nulla di manomesso. Non ti serve per l'uso quotidiano, ma ad alcuni giochi sì, come [Fortnite](23-gaming.md#fortnite).

Funziona sulla maggior parte dei PC Intel e AMD, e sulle macchine UEFI ARM64 con TPM 2.0, ARM SMMU e il kernel ARM64 firmato (`linux-omarchy-efi-signed`, come i portatili Snapdragon supportati). Non è disponibile sui Mac, sul Raspberry Pi, sullo Steam Deck, sull'HP ZBook Ultra G3a 16, né sulle macchine ARM senza TPM 2.0 o senza gestione delle chiavi UEFI Secure Boot. Lo ZBook ha bisogno di una soluzione alternativa per la sospensione che confligge con Secure Boot.

Il modo più semplice per configurarlo è _Configurazione > Sicurezza > Secure Boot_ nel menu di Omarchy (`Super + Space`), che ti guida in tutto ciò che segue e si riapre dopo ogni riavvio. Se quella voce di menu non c'è, Secure Boot non è disponibile su questa installazione. I passaggi qui sotto sono la stessa cosa fatta a mano.

Diversi passaggi avvengono nelle tue impostazioni UEFI, la schermata di configurazione del firmware che un tempo si chiamava BIOS. `systemctl reboot --firmware-setup` riavvia direttamente lì dentro.

### Prima di iniziare

Sappi a cosa rinunci:

- L'ibernazione non funziona mentre Secure Boot è attivo.
- Alcune istantanee più vecchie non possono essere ripristinate.

Poi verifica ognuno di questi punti:

- **Windows con BitLocker?** [Sospendi BitLocker](#windows-and-bitlocker) prima di cambiare qualsiasi cosa nelle tue impostazioni UEFI.
- **Aggiornato?** Esegui `omarchy update` e riavvia se te lo chiede.
- **TPM 2.0 e IOMMU attivi?** Nelle tue impostazioni UEFI, attiva **TPM 2.0**, il chip di sicurezza nel tuo computer (spesso chiamato Intel PTT o AMD fTPM), e **IOMMU**, che delimita ciò a cui i dispositivi possono accedere in memoria (Intel VT-d o AMD-Vi).
- **Puoi cancellare le chiavi Secure Boot?** Le tue impostazioni UEFI devono permettertelo. Alcuni portatili, come molti Razer Blades, non lo fanno e non possono ancora usare Secure Boot.
- **Quale bootloader?** Esegui `omarchy boot backend`. Se dice `limine`, devi usare il menu invece dei passaggi qui sotto, perché prima sposta il tuo computer a systemd-boot, il bootloader di cui Secure Boot ha bisogno. Servono due riavvii e non si può annullare. Lo spostamento elimina le tue istantanee più vecchie, e Windows potrebbe sparire dal menu di avvio, quindi assicurati che il menu di avvio del tuo computer possa avviare Windows prima di cominciare.

### Attivare Secure Boot

1. Verifica se il tuo computer è pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se non stampa nulla, sei pronto. Se segnala un problema, risolvilo (vedi [Risoluzione dei problemi](#troubleshooting)) ed esegui di nuovo il controllo.

2. Se hai già configurato Omarchy Secure Boot e hai conservato le sue chiavi, o gestisci le tue chiavi con `sbctl`, salta al passaggio 3. Se ti affidi ad altre chiavi Secure Boot personalizzate, fermati qui e verifica con chi gestisce quelle chiavi. Cancellarle può impedire a un altro sistema operativo di avviarsi. Altrimenti, riavvia nelle tue impostazioni UEFI con `systemctl reboot --firmware-setup`, cancella tutte le chiavi Secure Boot come mostrato nella tabella qui sotto, quindi salva ed esci.

3. Tornato in Omarchy, registra le chiavi Secure Boot:

   ```bash
   sudo omarchy boot secure enable
   ```

   Sul Snapdragon X2 HP OmniBook Ultra 14, riavvia direttamente nelle impostazioni UEFI con `systemctl reboot --firmware-setup` e imposta **Secure Boot** su **Enabled** prima di avviare Omarchy. Al primo avvio immediatamente successivo a **Clear All Secure Boot Keys**, il firmware HP può cancellare una volta le chiavi appena registrate (anche entrando direttamente in UEFI); se UEFI mostra ancora **Platform Key: Not Enrolled**, esci senza salvare, registrale ancora una volta, quindi abilita **Secure Boot** in UEFI. Sugli altri modelli, riavvia normalmente.

4. La maggior parte dei computer attiva Secure Boot da sola dopo questo. Se il tuo non lo fa, attivalo nelle tue impostazioni UEFI. Sulle schede ASUS, imposta anche **OS Type** su **Windows UEFI Mode**.

5. Verifica che funzioni. Ogni riga dovrebbe dire `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Se hai sospeso BitLocker, avvia Windows e [riattivalo](#windows-and-bitlocker).

### Cancellare le chiavi Secure Boot

Scegli l'opzione che cancella **tutte** le chiavi. Non scegliere **Restore Factory Keys**, **Reset All Keys** o **Reset BIOS Defaults**. I nomi dei menu variano tra i modelli, quindi consulta il manuale del tuo computer se non riesci a trovarla.

| Marca | Dove trovarla |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: abilita **Custom Mode**, quindi **Delete All Keys**. Lascia Custom Mode attivo. Se dopo, all'avvio, lo schermo resta nero su un desktop con una scheda grafica, collega invece il monitor alla scheda madre. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Su alcuni modelli, **Reset to Setup Mode** non le cancella tutte. |
| **ASUS** | _Boot > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, quindi _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, disattiva **Provision Factory Default Keys**, quindi _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, quindi _Key Management > Reset to Setup Mode_. Rispondi no se offre **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, quindi _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (o _Boot Options_ su OmniBook): **Clear All Secure Boot Keys**, quindi conferma al riavvio. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lascia **Enforce Secure Boot** attivo. |

### Windows e BitLocker

BitLocker è la crittografia del disco di Windows, e può richiedere la sua chiave di ripristino quando la configurazione di avvio cambia. Quindi, se usi anche Windows con BitLocker, sospendilo mentre configuri Secure Boot. (Qui sospendere basta. Installare Omarchy accanto a Windows è diverso: per quello, BitLocker deve essere [disattivato completamente](04-dual-boot-install.md#bitlocker).)

Prima, salva la tua chiave di ripristino di 48 cifre da qualche parte che non sia questo computer. Poi, prima di cambiare qualsiasi impostazione UEFI, apri un terminale come amministratore in Windows ed esegui:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quando sei pronto a riattivare BitLocker, avvia Windows dal menu di avvio del tuo computer ed esegui questo in un terminale amministratore.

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

| Problema | Correzione |
|---|---|
| Il controllo menziona moduli DKMS | I moduli DKMS sono driver che il tuo computer ha compilato da sé, e Secure Boot non può caricarli. Rimuovi il pacchetto `-dkms` che indica e la sua cartella residua in `/var/lib/dkms`, oppure sostituiscilo con la versione firmata di Omarchy, come `linux-omarchy-nvidia-open` per `nvidia-open-dkms`. Per i controller Xbox, esegui `omarchy install gaming xbox-controllers`. I driver firmati richiedono che `linux-omarchy` sia il tuo unico kernel, e che non sia trattenuto dagli aggiornamenti. |
| TPM 2.0 è mancante | Attiva **TPM 2.0** (Intel PTT o AMD fTPM) nelle tue impostazioni UEFI. Se c'è un'impostazione per il banco PCR, scegli **SHA-256**. |
| IOMMU non è disponibile | Attiva **Intel VT-d** o **AMD-Vi** nelle tue impostazioni UEFI. |
| `iommu.passthrough=0 missing or overridden` | Esegui `sudo omarchy boot rebuild` e riavvia. |
| Un errore di chiave `immutable` durante la registrazione | Il tuo firmware potrebbe aver cancellato solo una chiave. Se stai configurando con chiavi nuove, usa l'opzione che cancella **tutte** le chiavi Secure Boot. |
| `SecureBoot=0` dopo il riavvio | Attiva **Secure Boot** nelle tue impostazioni UEFI. Sulle schede ASUS, imposta anche **OS Type** su **Windows UEFI Mode**. |
| Un errore `extra signature` | Un altro strumento, come `sbctl sign`, ha rifirmato i file di avvio di Omarchy. Esegui `sudo omarchy boot secure status` e usa `sudo sbctl remove-file <path>` per ogni percorso elencato sulla riga `sbctl tracking`. Se l'errore indica il kernel, reinstallalo con `sudo pacman -S linux-omarchy`. Se indica il loader, esegui `sudo pacman -S systemd-boot-omarchy-signed`. Quindi esegui `sudo omarchy boot rebuild`. Non usare `sbctl sign` sui file di Omarchy. |
| Il ripristino di fabbrica o il ripristino di un'istantanea si rifiuta di partire | [Disattiva Secure Boot](#turn-off-secure-boot) prima. |
