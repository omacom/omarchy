# Sicurezza

Omarchy prende la sicurezza estremamente sul serio. Questo vuole essere un sistema operativo che puoi usare per fare _Lavoro Vero_ nel _Mondo Reale_. Dove perdere un laptop non può trasformarsi in un'emergenza di sicurezza. Ecco quindi cosa facciamo:

1. *Crittografia completa del disco sempre attiva*: Questo è il passo più importante per proteggere fisicamente i tuoi dati. Se il tuo computer viene perso o rubato, i dati sono completamente crittografati usando il LUKS standard (Linux Unified Key Setup).
2. *Firewall abilitato per impostazione predefinita*: Tutto il traffico in entrata è bloccato per impostazione predefinita, con alcune eccezioni: la porta 53317 per [LocalSend](https://localsend.org/); le query DNS al resolver del computer stesso all'indirizzo del bridge Docker (172.17.0.1), accettate dagli intervalli di indirizzi privati che Docker assegna ai suoi container; e il DNS multicast (porta 5353), che permette a stampanti e altri dispositivi sulla tua rete di trovarsi tra loro e annuncia anche lì il nome del tuo computer. Oltre a queste, il firewall mantiene le autorizzazioni standard di UFW per ping, ottenere un indirizzo dal tuo router (DHCP) e il rilevamento UPnP. Persino ssh è disattivato finché non lo attivi tramite _Configurazione > Sicurezza > SSHD_, che autorizza la tua chiave SSH, disattiva gli accessi con password e solo allora apre la porta 22 (con limitazione della frequenza contro gli attacchi brute force). Blocchiamo persino l'accesso a Docker usando la configurazione [ufw-docker](https://github.com/chaifeng/ufw-docker) per impedire che i tuoi container vengano accidentalmente esposti al mondo.
3. *Arch ha sempre gli ultimi aggiornamenti*: Arch, la distribuzione sottostante su cui è costruito Omarchy, è una distribuzione rolling. Questo significa che qualsiasi vulnerabilità di sicurezza scoperta e corretta in qualsiasi pacchetto è rapidamente disponibile per l'installazione usando `omarchy-update`. In questo modo esegui sempre le versioni più recenti e più sicure di tutto.
4. *Omarchy mantiene i propri pacchetti e mirror*: Omarchy si affida per impostazione predefinita solo a pacchetti dai repository core/extra/multilib di Arch stessa (quelli di Arch Linux ARM sulle macchine ARM) e dal proprio Omarchy Package Repository. Puoi installare software direttamente da AUR, ma l'installazione di base non lo fa — solo alcune installazioni opzionali, come i browser di terze parti, attingono da AUR.
5. *Cloudflare ci protegge dai DDoS*: L'infrastruttura di distribuzione di Omarchy — le ISO, i pacchetti Omarchy, il mirror di Arch — è protetta dietro il formidabile scudo DDoS di Cloudflare e ospitata sulla loro CDN. Questo offre una disponibilità eccellente.

## Cambiare le tue password

Hai due password su un'installazione crittografata: quella che sblocca l'unità all'avvio e quella con cui accedi e usi `sudo`. La configurazione le rende uguali. _Aggiornamento > Password_ nel menu Omarchy le cambia entrambe contemporaneamente, così restano uguali: chiede la password attuale dell'unità, poi quella nuova, cambia quella dell'unità e poi imposta la tua password di accesso in modo che corrisponda. Senza crittografia dell'unità cambia solo la tua password di accesso. Se un cambiamento viene interrotto, esegui di nuovo _Aggiornamento > Password_: chiede la password che sblocca l'unità ora, completa il cambiamento e imposta su di essa la tua password di accesso. Per cambiare la password di un'altra unità crittografata, esegui `omarchy-drive-password` in un terminale.

## Cedere una macchina che hai già usato

Se stai consegnando la tua macchina a qualcun altro, non devi reinstallarla. Esegui _Rimuovi > Ripristino di fabbrica_ nel menu Omarchy, digita `reset` per confermare, inserisci la password di crittografia dell'unità se richiesto e riavvia. Questo cancella ogni account utente e tutto ciò che si trova in `/home`, elimina tutti i pacchetti e le modifiche al sistema apportate dall'installazione e cancella l'identità della macchina — connessioni di rete, chiavi host e tutto il resto. Ciò che si avvia è la procedura guidata di configurazione del primo avvio, pronta perché il nuovo proprietario inserisca il proprio nome e una password, che sblocca anche l'unità se è crittografata.

Funziona ripristinando lo snapshot di base che il programma di installazione acquisisce, quindi è disponibile solo su macchine installate dalla ISO di Omarchy. E su un'unità installata senza crittografia, come permettevano i programmi di installazione più vecchi, un ripristino è una cancellazione piuttosto che una cancellazione sicura, quindi se i dati erano sensibili, fai invece un'installazione pulita.

## Sudo senza password

A volte vuoi che `sudo` smetta di chiedere, più spesso quando un agente AI sta facendo per te un lungo tratto di lavoro sul sistema. _Configurazione > Sicurezza > Sudo senza password_ chiede per quanto tempo consentire l'accesso: **15 minuti**, **1 ora**, **1 giorno**, o **Permanentemente**. Un'icona di avviso rossa appare accanto agli altri indicatori della barra dei menu mentre l'accesso è attivo. Fai clic su di essa o esegui di nuovo il comando per disattivare l'accesso. Puoi anche passare il tuo numero di minuti (da 1 a 1440) con `omarchy-sudo-passwordless 30`, o usare `omarchy-sudo-passwordless permanent`.

L'accesso a tempo scade automaticamente, anche subito dopo la ripresa da una sospensione che ha superato la scadenza. Riavviare il computer lo termina in anticipo. L'accesso permanente sopravvive ai riavvii e resta abilitato finché non lo disabiliti.

L'aggiornamento o la rimozione del pacchetto delle impostazioni di Omarchy termina qualsiasi concessione temporanea prima che cambi il suo supporto alla scadenza. Se il comando segnala un errore di autorizzazione o di pulizia, risolvilo prima di provare ad abilitare un'altra concessione; un errore non significa che l'accesso senza password sia inattivo.

Sii lucido su questo punto: mentre è attivo, qualsiasi cosa in esecuzione come il tuo utente può fare qualsiasi cosa come root senza che venga chiesto nulla. È proprio questo lo scopo, ed è anche proprio questo il rischio.

## Accesso senza password

Alcune macchine devono avviarsi senza nessuno lì a digitare la password del disco: una macchina remota, un server domestico o una che hai consegnato a un agente. _Configurazione > Sicurezza > Accesso senza password_ inserisce nell'immagine di avvio una chiave che sblocca il disco, così la macchina si avvia direttamente sul tuo desktop, per il **Prossimo avvio**, i **Prossimi 3 avvii**, o **Sempre**. Anche al risveglio dalla sospensione smette di chiedere la tua password. Eseguilo di nuovo per disattivarlo, il che rimuove la chiave dal disco.

Mentre è attivo, la crittografia non protegge più la macchina da qualcuno che la prende: la chiave viaggia con essa. Attivalo solo per il tempo che ti serve.

## Secure Boot

Secure Boot fa sì che il tuo computer verifichi che il bootloader e il kernel siano firmati prima di avviarli. Alcuni giochi ne hanno bisogno, come [Fortnite](26-gaming.md#fortnite). Funziona sulla maggior parte dei PC Intel e AMD. Mac, Steam Deck e HP ZBook Ultra G3a 16 sono esclusi. Lo ZBook ha bisogno di una soluzione alternativa per la sospensione che è in conflitto con Secure Boot.

### Prima di iniziare

- Se usi anche Windows con BitLocker, [sospendi BitLocker](#windows-and-bitlocker) prima di cambiare qualsiasi cosa nelle tue impostazioni UEFI.
- Esegui `omarchy update` e riavvia se te lo chiede.
- Nelle tue impostazioni UEFI, attiva **TPM 2.0** (spesso chiamato Intel PTT o AMD fTPM) e **IOMMU** (Intel VT-d o AMD-Vi).
- Le tue impostazioni UEFI devono permetterti di cancellare le chiavi Secure Boot. Alcuni laptop, come molti Razer Blade, non lo permettono e non possono ancora usare Secure Boot.
- Esegui `omarchy-boot-backend`. Se dice `limine`, usa invece _Configurazione > Sicurezza > Secure Boot_ nel menu Omarchy (`Super + Space`) al posto dei passaggi seguenti. Prima sposta il tuo computer su systemd-boot, il boot loader di cui Secure Boot ha bisogno, il che richiede due riavvii e non può essere annullato, poi ti guida nell'attivazione di Secure Boot. Lo spostamento elimina i tuoi snapshot più vecchi e Windows potrebbe sparire dal menu di avvio, quindi assicurati che il menu di avvio del tuo computer possa avviare Windows prima di iniziare. Se quella voce di menu non è presente, Secure Boot non è disponibile su questa installazione.
- L'ibernazione non funziona mentre Secure Boot è attivo e alcuni snapshot più vecchi non possono essere ripristinati.

### Attivare Secure Boot

1. Verifica se il tuo computer è pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se non stampa nulla, sei pronto. Se segnala un problema, risolvilo (vedi [Risoluzione dei problemi](#troubleshooting)) ed esegui di nuovo la verifica.

2. Se hai già configurato Omarchy Secure Boot e hai conservato le sue chiavi, o gestisci le tue chiavi con `sbctl`, passa al passaggio 3. Se fai affidamento su altre chiavi Secure Boot personalizzate, fermati qui e verifica con chi gestisce quelle chiavi. Cancellarle può impedire l'avvio di un altro sistema operativo. Altrimenti, riavvia nelle tue impostazioni UEFI con `systemctl reboot --firmware-setup`, cancella tutte le chiavi Secure Boot come mostrato nella tabella qui sotto, poi salva ed esci.

3. Tornato in Omarchy, attiva Secure Boot e riavvia:

   ```bash
   sudo omarchy boot secure enable
   ```

4. La maggior parte dei computer attiva Secure Boot da sola dopo questa operazione. Se il tuo non lo fa, attivalo nelle tue impostazioni UEFI. Sulle schede ASUS, imposta anche **OS Type** su **Windows UEFI Mode**.

5. Verifica che funzioni. Ogni riga dovrebbe dire `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Se hai sospeso BitLocker, avvia Windows e [riattivalo](#windows-and-bitlocker).

### Cancellare le chiavi Secure Boot

Scegli l'opzione che cancella **tutte** le chiavi. Non scegliere **Restore Factory Keys**, **Reset All Keys** o **Reset BIOS Defaults**. I nomi dei menu variano tra i modelli, quindi consulta il manuale del tuo computer se non riesci a trovarla.

| Marca | Dove trovarlo |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: attiva **Custom Mode**, poi **Delete All Keys**. Lascia Custom Mode attiva. Se dopo, all'avvio, lo schermo resta nero su un desktop con una scheda grafica, collega invece il monitor alla scheda madre. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Su alcuni modelli, **Reset to Setup Mode** non le cancella tutte. |
| **ASUS** | _Boot > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, poi _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, disattiva **Provision Factory Default Keys**, poi _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, poi _Key Management > Reset to Setup Mode_. Rispondi no se offre **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, poi _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, poi conferma al riavvio. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lascia **Enforce Secure Boot** attiva. |

### Windows e BitLocker

Se usi anche Windows con BitLocker, salva la tua chiave di ripristino di 48 cifre da qualche parte che non sia questo computer. Prima di cambiare qualsiasi impostazione UEFI, apri un terminale come amministratore in Windows ed esegui:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Quando sei pronto a riattivare BitLocker, avvia Windows dal menu di avvio del tuo computer ed esegui questo in un terminale da amministratore.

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
| La verifica menziona moduli DKMS | Secure Boot non può caricare driver che il tuo computer ha compilato da sé. Rimuovi il pacchetto `-dkms` che nomina e la sua cartella residua in `/var/lib/dkms`, o sostituiscilo con la versione firmata di Omarchy, come `linux-omarchy-nvidia-open` per `nvidia-open-dkms`. Per i controller Xbox, esegui `omarchy install gaming xbox-controllers`. I driver firmati richiedono che `linux-omarchy` sia il tuo unico kernel e che non sia escluso dagli aggiornamenti. |
| Manca TPM 2.0 | Attiva **TPM 2.0** (Intel PTT o AMD fTPM) nelle tue impostazioni UEFI. Se c'è un'impostazione per il banco PCR, scegli **SHA-256**. |
| IOMMU non è disponibile | Attiva **Intel VT-d** o **AMD-Vi** nelle tue impostazioni UEFI. |
| `iommu.passthrough=0 missing or overridden` | Esegui `sudo omarchy-boot-rebuild` e riavvia. |
| Un errore di chiave `immutable` durante la registrazione | Il tuo firmware potrebbe aver cancellato una sola chiave. Se stai configurando con nuove chiavi, usa l'opzione che cancella **tutte** le chiavi Secure Boot. |
| `SecureBoot=0` dopo il riavvio | Attiva **Secure Boot** nelle tue impostazioni UEFI. Sulle schede ASUS, imposta anche **OS Type** su **Windows UEFI Mode**. |
| Un errore `extra signature` | Un altro strumento, come `sbctl sign`, ha firmato di nuovo i file di avvio di Omarchy. Esegui `sudo omarchy boot secure status` e usa `sudo sbctl remove-file <path>` per ogni percorso elencato sulla riga `sbctl tracking`. Se l'errore nomina il kernel, reinstallalo con `sudo pacman -S linux-omarchy`. Se nomina il loader, esegui `sudo pacman -S systemd-boot-omarchy-signed`. Poi esegui `sudo omarchy-boot-rebuild`. Non usare `sbctl sign` sui file di Omarchy. |
| Il ripristino di fabbrica o il ripristino di uno snapshot rifiuta di avviarsi | Prima [disattiva Secure Boot](#turn-off-secure-boot). |

## Chiavi di firma

La chiave pubblica per tutte le firme delle ISO e per il pacchetto del repository Omarchy è `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifica su openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Anche il pacchetto `omarchy/omarchy-keyring` la contiene e verrà usato per distribuire senza intoppi eventuali aggiornamenti.

Puoi trovare la firma di qualsiasi release ISO aggiungendo `.sig` al suo URL, come `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
