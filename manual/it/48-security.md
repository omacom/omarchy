# Sicurezza

Omarchy prende la sicurezza estremamente sul serio. Questo vuole essere un sistema operativo che puoi usare per fare _Lavoro Vero_ nel _Mondo Reale_. Dove perdere un laptop non può trasformarsi in un'emergenza di sicurezza. Ecco cosa facciamo:

1. *La cifratura completa del disco è sempre attiva*: È il passo più importante per garantire la protezione fisica dei tuoi dati. Se il computer viene perso o rubato, i dati sono completamente cifrati usando LUKS standard (Linux Unified Key Setup).
2. *Il firewall è abilitato per impostazione predefinita*: Tutto il traffico in entrata è bloccato per impostazione predefinita, con poche eccezioni: la porta 53317 per [LocalSend](https://localsend.org/); le query DNS al resolver del computer stesso all'indirizzo bridge di Docker (172.17.0.1), accettate dagli intervalli di indirizzi privati che Docker assegna ai suoi container; e il DNS multicast (porta 5353), che permette a stampanti e altri dispositivi sulla tua rete di trovarsi a vicenda e annuncia anche lì il nome del tuo computer. In aggiunta a queste, il firewall mantiene le autorizzazioni standard di UFW per il ping, per ottenere un indirizzo dal tuo router (DHCP) e per il rilevamento UPnP. Persino ssh è disattivato finché non lo attivi tramite _Setup > Security > SSHD_, che autorizza la tua chiave SSH, disattiva gli accessi con password e solo a quel punto apre la porta 22 (con limitazione della frequenza contro gli attacchi brute force). Blocchiamo persino l'accesso a Docker usando la configurazione [ufw-docker](https://github.com/chaifeng/ufw-docker) per impedire che i tuoi container vengano accidentalmente esposti al mondo.
3. *Arch ha sempre gli ultimi aggiornamenti*: Arch, la distro sottostante su cui è costruito Omarchy, è una distribuzione rolling. Questo significa che qualsiasi vulnerabilità di sicurezza scoperta e corretta in un pacchetto diventa rapidamente disponibile per l'installazione usando `omarchy-update`. In questo modo esegui sempre le versioni più recenti e più sicure di tutto.
4. *Omarchy mantiene i propri pacchetti e mirror*: Per impostazione predefinita Omarchy si affida solo a pacchetti dai repository core/extra/multilib di Arch stessa (a quelli di Arch Linux ARM sulle macchine ARM) e dal proprio Omarchy Package Repository. Puoi installare software direttamente da AUR, ma l'installazione di base non lo fa — solo poche installazioni opzionali, come i browser di terze parti, attingono da AUR.
5. *Cloudflare ci protegge dai DDoS*: L'infrastruttura di distribuzione di Omarchy — le ISO, i pacchetti Omarchy, il mirror di Arch — è protetta dietro il formidabile scudo anti-DDoS di Cloudflare e ospitata sulla loro CDN. Questo garantisce una disponibilità eccellente.

## Modificare le tue password

Hai due password in un'installazione cifrata: quella che sblocca l'unità all'avvio e quella con cui accedi e usi `sudo`. La configurazione le rende uguali. _Update > Password_ nel menu di Omarchy le cambia entrambe in una volta, così restano uguali: chiede la password attuale dell'unità, poi quella nuova, cambia quella dell'unità e poi imposta la tua password di accesso in modo che corrisponda. Senza cifratura dell'unità cambia solo la tua password di accesso. Se una modifica viene interrotta, esegui di nuovo _Update > Password_: chiede la password che sblocca l'unità ora, completa la modifica e imposta su di essa la tua password di accesso. Per cambiare la password di un'altra unità cifrata, esegui `omarchy-drive-password` in un terminale.

## Cedere una macchina che hai già usato

Se stai cedendo la tua macchina a qualcun altro, non devi reinstallarla. Esegui _Remove > Factory Reset_ nel menu di Omarchy, digita `reset` per confermare, inserisci la password di cifratura dell'unità se richiesta e riavvia. Questo cancella ogni account utente e tutto ciò che si trova in `/home`, elimina tutti i pacchetti e le modifiche al sistema che hai apportato dall'installazione e cancella l'identità della macchina — connessioni di rete, chiavi host e tutto il resto. Ciò che si avvia al ritorno è la procedura guidata di configurazione del primo avvio, pronta perché il nuovo proprietario inserisca il proprio nome e una password, che sblocca anche l'unità se è cifrata.

Funziona ripristinando lo snapshot di base scattato dal programma di installazione, quindi è disponibile solo su macchine installate dalla ISO di Omarchy. E su un'unità installata senza cifratura, come consentivano i programmi di installazione più vecchi, un ripristino è una cancellazione anziché una cancellazione sicura, quindi se i dati erano sensibili, fai invece un'installazione pulita. Se hai attivato Secure Boot, [disattivalo](#turn-off-secure-boot) prima del ripristino. Una macchina che è stata spostata su systemd-boot per Secure Boot torna al suo boot loader originale, così il suo prossimo proprietario imposta Secure Boot da zero.

## sudo senza password

A volte vuoi che `sudo` smetta di chiedere, più spesso quando un agente AI sta facendo un lungo tratto di lavoro di sistema per te. _Setup > Security > Passwordless Sudo_ chiede per quanto tempo consentire l'accesso: **15 minuti**, **1 ora**, **1 giorno** o **In modo permanente**. Un'icona rossa di avviso appare accanto agli altri indicatori della barra dei menu mentre l'accesso è attivo. Cliccala o esegui di nuovo il comando per disattivare l'accesso. Puoi anche passare un tuo numero di minuti (da 1 a 1440) con `omarchy-sudo-passwordless 30`, oppure usare `omarchy-sudo-passwordless permanent`.

L'accesso a tempo scade automaticamente, anche immediatamente dopo la ripresa da una sospensione che ha superato la scadenza. Riavviare il computer lo termina in anticipo. L'accesso permanente sopravvive ai riavvii e resta abilitato finché non lo disabiliti.

L'aggiornamento o la rimozione del pacchetto delle impostazioni di Omarchy termina qualsiasi concessione temporanea prima che cambi il suo supporto alla scadenza. Se il comando segnala un errore di autorizzazione o di pulizia, risolvilo prima di provare ad abilitare un'altra concessione; un errore non significa che l'accesso senza password sia inattivo.

Sii lucido su questo punto: mentre è attivo, qualsiasi cosa in esecuzione come tuo utente può fare qualsiasi cosa come root senza che venga chiesto nulla. È proprio questo lo scopo, ed è anche proprio questo il rischio.

## Accesso senza password

Alcune macchine devono avviarsi senza nessuno lì a digitare la password del disco: una macchina remota, un server domestico o una che hai consegnato a un agente. _Setup > Security > Passwordless Login_ inserisce nell'immagine di avvio una chiave che sblocca il disco, così la macchina si avvia direttamente sul tuo desktop, per il **Prossimo avvio**, i **Prossimi 3 avvii** o **Sempre**. Anche al risveglio dalla sospensione smette di chiedere la tua password. Eseguilo di nuovo per disattivarlo, il che rimuove la chiave dal disco.

Mentre è attivo, la cifratura non protegge più la macchina da chi se ne impossessa: la chiave viaggia con essa. Attivalo solo per il tempo che ti serve.

## Secure Boot

Secure Boot fa in modo che il tuo computer verifichi che il bootloader e il kernel siano firmati prima di avviarli. Alcuni giochi ne hanno bisogno, come [Fortnite](26-gaming.md#fortnite). Funziona sulla maggior parte dei PC Intel e AMD. Non è disponibile sulle macchine ARM (laptop RTX Spark, DGX Spark, laptop Snapdragon, Raspberry Pi), sui Mac, sullo Steam Deck o sull'HP ZBook Ultra G3a 16. Lo ZBook ha bisogno di una soluzione alternativa per la sospensione che entra in conflitto con Secure Boot.

### Prima di iniziare

- Se usi anche Windows con BitLocker, [sospendi BitLocker](#windows-and-bitlocker) prima di cambiare qualsiasi cosa nelle impostazioni UEFI.
- Esegui `omarchy update` e riavvia se te lo chiede.
- Nelle impostazioni UEFI, attiva **TPM 2.0** (spesso chiamato Intel PTT o AMD fTPM) e **IOMMU** (Intel VT-d o AMD-Vi).
- Le impostazioni UEFI devono permetterti di cancellare le chiavi di Secure Boot. Alcuni laptop, come molti Razer Blade, non lo permettono e non possono ancora usare Secure Boot.
- Il modo più semplice è _Setup > Security > Secure Boot_ nel menu di Omarchy (`Super + Space`), che ti guida in tutto ciò che segue e si riapre dopo ogni riavvio. Se quella voce di menu non c'è, Secure Boot non è disponibile su questa installazione.
- Esegui prima `omarchy-boot-backend`. Se dice `limine`, devi usare il menu, perché prima sposta il tuo computer su systemd-boot, il boot loader di cui Secure Boot ha bisogno. Questo richiede due riavvii e non può essere annullato. Lo spostamento cancella i tuoi snapshot più vecchi e Windows potrebbe sparire dal menu di avvio, quindi assicurati che il menu di avvio del tuo computer possa avviare Windows prima di iniziare.
- L'ibernazione non funziona mentre Secure Boot è attivo e alcuni snapshot più vecchi non possono essere ripristinati.

### Attivare Secure Boot

1. Controlla se il tuo computer è pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se non stampa nulla, sei pronto. Se segnala un problema, risolvilo (vedi [Risoluzione dei problemi](#troubleshooting)) ed esegui di nuovo il controllo.

2. Se hai già configurato Omarchy Secure Boot e hai conservato le sue chiavi, o gestisci le tue chiavi con `sbctl`, salta al passo 3. Se fai affidamento su altre chiavi personalizzate di Secure Boot, fermati qui e verifica con chi gestisce quelle chiavi. Cancellarle può impedire a un altro sistema operativo di avviarsi. Altrimenti, riavvia nelle impostazioni UEFI con `systemctl reboot --firmware-setup`, cancella tutte le chiavi di Secure Boot come mostrato nella tabella qui sotto, quindi salva ed esci.

3. Tornato in Omarchy, attiva Secure Boot e riavvia:

   ```bash
   sudo omarchy boot secure enable
   ```

4. La maggior parte dei computer attiva Secure Boot da sola dopo questo passaggio. Se il tuo non lo fa, attivalo nelle impostazioni UEFI. Sulle schede ASUS, imposta anche **OS Type** su **Windows UEFI Mode**.

5. Verifica che funzioni. Ogni riga dovrebbe dire `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Se hai sospeso BitLocker, avvia Windows e [riattivalo](#windows-and-bitlocker).

### Cancellare le chiavi di Secure Boot

Scegli l'opzione che cancella **tutte** le chiavi. Non scegliere **Restore Factory Keys**, **Reset All Keys** o **Reset BIOS Defaults**. I nomi dei menu variano tra i modelli, quindi consulta il manuale del tuo computer se non riesci a trovarla.

| Marchio | Dove trovarlo |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: abilita **Custom Mode**, quindi **Delete All Keys**. Lascia Custom Mode attivo. Se dopo, all'avvio, lo schermo resta nero su un desktop con scheda grafica, collega invece il monitor alla scheda madre. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Su alcuni modelli, **Reset to Setup Mode** non le cancella tutte. |
| **ASUS** | _Boot > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, quindi _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, disattiva **Provision Factory Default Keys**, quindi _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, quindi _Key Management > Reset to Setup Mode_. Rispondi no se propone **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, quindi _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, quindi conferma al riavvio. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lascia **Enforce Secure Boot** attivo. |

### Windows e BitLocker

Se usi anche Windows con BitLocker, salva la tua chiave di ripristino di 48 cifre da qualche altra parte, non su questo computer. Prima di cambiare qualsiasi impostazione UEFI, apri un terminale come amministratore in Windows ed esegui:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quando sei pronto a riattivare BitLocker, avvia Windows dal menu di avvio del tuo computer ed esegui questo in un terminale da amministratore.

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
| Il controllo menziona i moduli DKMS | Secure Boot non può caricare i driver che il tuo computer ha compilato da solo. Rimuovi il pacchetto `-dkms` che indica e la sua cartella residua in `/var/lib/dkms`, oppure sostituiscilo con la versione firmata di Omarchy, come `linux-omarchy-nvidia-open` per `nvidia-open-dkms`. Per i controller Xbox, esegui `omarchy install gaming xbox-controllers`. I driver firmati richiedono che `linux-omarchy` sia il tuo unico kernel e che non sia trattenuto dagli aggiornamenti. |
| TPM 2.0 è assente | Attiva **TPM 2.0** (Intel PTT o AMD fTPM) nelle impostazioni UEFI. Se c'è un'impostazione per il banco PCR, scegli **SHA-256**. |
| IOMMU non è disponibile | Attiva **Intel VT-d** o **AMD-Vi** nelle impostazioni UEFI. |
| `iommu.passthrough=0 missing or overridden` | Esegui `sudo omarchy-boot-rebuild` e riavvia. |
| Un errore di chiave `immutable` durante la registrazione | Il tuo firmware potrebbe aver cancellato solo una chiave. Se stai configurando con nuove chiavi, usa l'opzione che cancella **tutte** le chiavi di Secure Boot. |
| `SecureBoot=0` dopo il riavvio | Attiva **Secure Boot** nelle impostazioni UEFI. Sulle schede ASUS, imposta anche **OS Type** su **Windows UEFI Mode**. |
| Un errore `extra signature` | Un altro strumento, come `sbctl sign`, ha firmato di nuovo i file di avvio di Omarchy. Esegui `sudo omarchy boot secure status` e usa `sudo sbctl remove-file <path>` per ogni percorso elencato sulla riga `sbctl tracking`. Se l'errore indica il kernel, reinstallalo con `sudo pacman -S linux-omarchy`. Se indica il loader, esegui `sudo pacman -S systemd-boot-omarchy-signed`. Quindi esegui `sudo omarchy-boot-rebuild`. Non usare `sbctl sign` sui file di Omarchy. |
| Il ripristino alle impostazioni di fabbrica o il ripristino di uno snapshot si rifiuta di avviarsi | [Disattiva Secure Boot](#turn-off-secure-boot) prima. |

## Chiavi di firma

La chiave pubblica per tutte le firme delle ISO e per i pacchetti del repository di Omarchy è `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifica su openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Anche il pacchetto `omarchy/omarchy-keyring` la contiene e verrà usato per distribuire senza intoppi eventuali aggiornamenti.

Puoi trovare la firma di qualsiasi release ISO aggiungendo `.sig` al suo URL, come `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Le ISO dell'edizione China iniziano invece con `omarchy-cn`, come `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
