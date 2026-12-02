# Sicurezza

Omarchy prende la sicurezza estremamente sul serio. Questo vuole essere un sistema operativo che puoi usare per fare _Lavoro Vero_ nel _Mondo Reale_. Dove perdere un laptop non può portare a un'emergenza di sicurezza. Ecco dunque cosa facciamo:

1. *La crittografia completa del disco è sempre attiva*: Questo è il passo più importante per mettere al sicuro la protezione fisica dei tuoi dati. Se il tuo computer viene perso o rubato, i dati sono completamente crittografati usando LUKS (Linux Unified Key Setup) standard.
2. *Il firewall è abilitato per impostazione predefinita*: Tutto il traffico in entrata è bloccato per impostazione predefinita, con poche eccezioni: la porta 53317 per [LocalSend](https://localsend.org/); le query DNS al resolver del computer stesso all'indirizzo del bridge Docker (172.17.0.1), accettate dagli intervalli di indirizzi privati che Docker assegna ai suoi container; e il DNS multicast (porta 5353), che consente a stampanti e altri dispositivi sulla tua rete di trovarsi a vicenda e annuncia anche lì il nome del tuo computer. Oltre a queste, il firewall mantiene le concessioni standard di UFW per il ping, per ottenere un indirizzo dal tuo router (DHCP) e per il rilevamento UPnP. Persino ssh è disattivato finché non lo attivi tramite _Setup > Security > SSHD_, che autorizza la tua chiave SSH, disattiva gli accessi con password e solo allora apre la porta 22 (con limitazione della frequenza contro gli attacchi brute force). Blocchiamo persino l'accesso a Docker usando la configurazione [ufw-docker](https://github.com/chaifeng/ufw-docker) per impedire che i tuoi container vengano accidentalmente esposti al mondo.
3. *Arch ha sempre gli aggiornamenti più recenti*: Arch, la distro sottostante su cui è costruito Omarchy, è una distribuzione rolling. Questo significa che qualsiasi vulnerabilità di sicurezza scoperta e corretta in qualsiasi pacchetto diventa rapidamente disponibile per l'installazione usando `omarchy-update`. In questo modo esegui sempre le versioni più recenti e più sicure di tutto.
4. *Omarchy mantiene i propri pacchetti e il proprio mirror*: Per impostazione predefinita, Omarchy si affida solo a pacchetti dai repository core/extra/multilib di Arch (quelli di Arch Linux ARM sulle macchine ARM) e dal proprio Omarchy Package Repository. Puoi installare software direttamente da AUR, ma l'installazione di base non lo fa — solo alcune installazioni opzionali, come i browser di terze parti, attingono da AUR.
5. *Cloudflare ci protegge dai DDoS*: L'infrastruttura di distribuzione di Omarchy — le ISO, i pacchetti Omarchy, il mirror di Arch — è protetta dietro il formidabile scudo anti-DDoS di Cloudflare e ospitata sulla loro CDN. Questo offre una disponibilità eccellente.

## Cambiare le tue password

Su un'installazione crittografata hai due password: quella che sblocca il disco all'avvio e quella con cui accedi e usi `sudo`. L'installazione le rende uguali. _Update > Password_ nel menu di Omarchy le cambia entrambe in una volta, così restano uguali: chiede la password attuale del disco, poi quella nuova, cambia quella del disco e poi imposta la tua password di accesso in modo che corrisponda. Senza crittografia del disco cambia solo la tua password di accesso. Se una modifica viene interrotta, esegui di nuovo _Update > Password_: chiede la password che sblocca il disco adesso, completa la modifica e imposta la tua password di accesso su quella. Per cambiare la password di un altro disco crittografato, esegui `omarchy-drive-password` in un terminale.

## Passare a qualcun altro una macchina che hai già usato

Se stai consegnando la tua macchina a qualcun altro, non devi reinstallarla. Esegui _Remove > Factory Reset_ nel menu di Omarchy, digita `reset` per confermare, inserisci la password di crittografia del disco se richiesta e riavvia. Questo cancella ogni account utente e tutto ciò che si trova in `/home`, elimina tutti i pacchetti e le modifiche di sistema che hai fatto dall'installazione e cancella l'identità della macchina — connessioni di rete, chiavi host e tutto. Ciò che si avvia è la procedura guidata di configurazione del primo avvio, pronta perché il nuovo proprietario inserisca il proprio nome e una password, che sblocca anche il disco se è crittografato.

Funziona ripristinando l'istantanea di base che il programma di installazione scatta, quindi è disponibile solo su macchine installate dalla ISO di Omarchy. E su un disco installato senza crittografia, come consentivano i programmi di installazione più vecchi, un ripristino è una cancellazione anziché una cancellazione sicura, quindi se i dati erano sensibili, fai invece un'installazione da zero.

## sudo senza password

A volte vuoi che `sudo` smetta di chiedere, più spesso quando un agente AI sta facendo per te un lungo tratto di lavoro di sistema. _Setup > Security > Passwordless Sudo_ chiede per quanto tempo consentire l'accesso: **15 minuti**, **1 ora**, **1 giorno** o **In modo permanente**. Un'icona di avviso rossa compare accanto agli altri indicatori della barra dei menu mentre l'accesso è attivo. Fai clic su di essa o esegui di nuovo il comando per disattivare l'accesso. Puoi anche passare il tuo numero di minuti (da 1 a 1440) con `omarchy-sudo-passwordless 30`, oppure usare `omarchy-sudo-passwordless permanent`.

L'accesso a tempo scade automaticamente, anche immediatamente dopo la ripresa da una sospensione che ha superato la scadenza. Riavviare il computer lo termina in anticipo. L'accesso permanente sopravvive ai riavvii e resta abilitato finché non lo disattivi.

Aggiornare o rimuovere il pacchetto delle impostazioni di Omarchy termina qualsiasi concessione temporanea prima che cambi il suo supporto alla scadenza. Se il comando segnala un errore di autorizzazione o di pulizia, risolvilo prima di provare ad abilitare un'altra concessione; un errore non significa che l'accesso senza password sia inattivo.

Sii lucido su questo punto: mentre è attivo, tutto ciò che viene eseguito come tuo utente può fare qualsiasi cosa come root senza che gli venga chiesto nulla. È esattamente lo scopo, ed è anche esattamente il rischio.

## Accesso senza password

Alcune macchine devono avviarsi senza nessuno lì a digitare la password del disco: una macchina remota, un server domestico o una che hai consegnato a un agente. _Setup > Security > Passwordless Login_ mette una chiave che sblocca il disco nell'immagine di avvio, così la macchina si avvia direttamente sul tuo desktop, per il **Prossimo avvio**, i **Prossimi 3 avvii** o **Sempre**. Anche il risveglio dalla sospensione smette di chiederti la password. Eseguilo di nuovo per disattivarlo, il che rimuove la chiave dal disco.

Mentre è attivo, la crittografia non protegge più la macchina da qualcuno che la prende: la chiave viaggia con essa. Attivalo solo per il tempo che ti serve.

## Secure Boot

Omarchy offre UEFI Secure Boot opzionale su x86_64 con bootloader e kernel firmati da Omarchy. Non devi generare, archiviare o ruotare chiavi di firma del kernel sulla tua macchina: Omarchy firma il bootloader e il kernel centralmente, e `omarchy-boot-secure` registra la Root CA pubblica di Omarchy accanto alle chiavi di Microsoft.

Prima di abilitare Secure Boot, conferma che la tua macchina soddisfi questi requisiti:

- **Firmware UEFI x86_64** con **TPM 2.0** e **IOMMU hardware** (Intel VT-d o AMD-Vi) abilitati nelle impostazioni UEFI. L'avvio BIOS/legacy, i Mac Intel e T2, Steam Deck, HP ZBook Ultra G3a 16 e ARM (`aarch64`) non sono supportati oggi.
- **`systemd-boot` attivo:** verifica con `omarchy-boot-backend`. Se la tua macchina usa Limine, passa prima con _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`), che richiede due avvii riusciti per completarsi, e conferma `Switch: active` con `omarchy-boot-switch status`. Il passaggio rimuove le istantanee di Limine e può eliminare altre voci di sistemi operativi dal menu di avvio.
- **Nessun modulo DKMS attivo:** sotto il lockdown del kernel, i moduli DKMS non firmati compilati localmente non possono caricarsi. Rimuovi qualsiasi pacchetto `*-dkms` e gli alberi residui sotto `/var/lib/dkms`, oppure passa ai pacchetti di driver Omarchy precompilati (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (o chiavi `sbctl` esistenti):** il tuo firmware deve consentirti di cancellare le chiavi Secure Boot in Setup Mode affinché `omarchy-boot-secure` possa registrare la Root CA di Omarchy. I laptop il cui firmware nasconde la gestione delle chiavi Secure Boot (come molti modelli Razer Blade) non possono registrare CA personalizzate finché Omarchy non fornirà uno shim firmato da Microsoft.
- **Compromesso sull'ibernazione:** il lockdown del kernel blocca la ripresa di immagini di ibernazione non verificate, quindi l'ibernazione non è disponibile mentre Secure Boot è abilitato.

### Abilitare Secure Boot

1. Esegui `omarchy update` e riavvia se è stato installato un nuovo kernel.

2. Installa lo strumento di configurazione e verifica la tua macchina prima di toccare le impostazioni UEFI:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Se fai dual-boot con Windows con **BitLocker**, sospendi BitLocker in una Windows PowerShell con privilegi elevati **prima** di cambiare qualsiasi chiave o impostazione di Secure Boot (inclusi gli aggiornamenti delle chiavi in User Mode), e tieni a portata di mano la tua chiave di ripristino BitLocker di 48 cifre:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Entra in UEFI Setup Mode (passo BIOS una tantum).** Salta questo passo se gestisci già le chiavi con `sbctl` in User Mode o se la Root CA di Omarchy è già registrata. Fai il backup di qualsiasi chiave personalizzata che vuoi conservare, riavvia nelle impostazioni UEFI con `systemctl reboot --firmware-setup`, e cancella **tutte** le chiavi Secure Boot (non scegliere _Restore Factory Keys_, _Reset All Keys_ di Dell o _Reset BIOS Defaults_):

   | Firmware / Produttore | Dove entrare in Setup Mode |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (mantieni _Enforce Secure Boot_ abilitato). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Lascia _Custom Mode_ abilitato ed evita _Reset All Keys_. Sui desktop Dell XPS con GPU discrete (come XPS 8950/8960), passa il monitor all'uscita video integrata se il POST diventa vuoto dopo aver cancellato le chiavi. |
   | **ThinkPad / Lenovo** | Usa l'opzione specifica del modello sotto _Security > Secure Boot_ che cancella **tutte** le chiavi Secure Boot. Cancellare solo `PK` può lasciare `KEK` e `db` immutabili. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, desktop)** | _Security_ o _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (o _Delete all Secure Boot variables_). |

5. Torna ad avviare in Omarchy e abilita Secure Boot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Riavvia. Molte schede attivano Secure Boot automaticamente dopo la registrazione; se la tua lo lascia disattivato, apri le impostazioni UEFI e imposta **Secure Boot** su **Enabled**. Dopo essere tornato ad avviare in Omarchy, verifica che tutti i 14 controlli passino:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Se fai dual-boot con Windows, avvia Windows tramite il menu di avvio del firmware per confermare che parta senza problemi. Se BitLocker è stato sospeso al passo 3, verifica che `Confirm-SecureBootUEFI` restituisca `True` in una PowerShell con privilegi elevati e riprendi BitLocker affinché si risigilli rispetto al database Secure Boot aggiornato:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Non eseguire mai `sbctl sign` sul kernel di Omarchy o su `systemd-boot` — entrambi arrivano già firmati da Omarchy, e `omarchy-boot-secure` rifiuta le copie rifirmate localmente.

### Disabilitare Secure Boot

1. Se fai dual-boot con Windows con BitLocker, sospendi BitLocker (`Suspend-BitLocker -MountPoint C: -RebootCount 0`) prima di cambiare le impostazioni UEFI Secure Boot o ripristinare le chiavi di fabbrica.
2. Riavvia nelle impostazioni del firmware UEFI e imposta **Secure Boot** su **Disabled**.
3. Torna ad avviare in Omarchy ed esegui:

   ```bash
   sudo omarchy-boot-secure disable
   ```

`omarchy-boot-secure disable` rifiuta mentre il firmware segnala ancora Secure Boot abilitato, così non puoi lasciare accidentalmente la tua macchina non avviabile. Una volta disabilitato, puoi opzionalmente ripristinare le chiavi di fabbrica nel BIOS e poi avviare Windows per riprendere BitLocker.

### Risoluzione dei problemi

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Rimuovi il pacchetto `*-dkms` elencato e la directory residua sotto `/var/lib/dkms`, oppure passa a un pacchetto firmato precompilato come `linux-omarchy-nvidia-open` o `linux-omarchy-nvidia-580xx`, poi esegui di nuovo `sudo omarchy-boot-secure --check`.
- **`File is immutable: .../KEK-...` or `db-...`:** È stato cancellato solo `PK`. Usa l'opzione del firmware che cancella **tutte** le chiavi Secure Boot, riavvia e riprova `sudo omarchy-boot-secure enable`.
- **`Stored kernel image has an extra signature` or `Signed systemd-boot loader has an extra signature`:** Smetti di tracciare il percorso segnalato con `sudo sbctl remove-file <path>`, reinstalla `linux-omarchy` o `systemd-boot-omarchy-signed`, esegui `sudo omarchy-boot-rebuild` e riprova.
- **`Omarchy Secure Boot is enabled` during factory reset or old snapshot restore:** Disattiva Secure Boot nel firmware ed esegui prima `sudo omarchy-boot-secure disable`.

## Chiavi di firma

La chiave pubblica per tutte le firme delle ISO e per il pacchetto del repository Omarchy è `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifica su openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Anche il pacchetto `omarchy/omarchy-keyring` la contiene e verrà usato per distribuire senza intoppi eventuali aggiornamenti.

Puoi trovare la firma per qualsiasi versione ISO aggiungendo `.sig` al suo URL, come `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
