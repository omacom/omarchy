# Sicurezza

Omarchy prende la sicurezza estremamente sul serio. Questo vuole essere un sistema operativo che puoi usare per fare _Lavoro Vero_ nel _Mondo Reale_, dove perdere un laptop non può trasformarsi in un'emergenza di sicurezza. Già pronto all'uso, senza che tu debba configurare nulla:

- **L'attuale ISO di Omarchy cifra il tuo sistema e i tuoi file.** Usa LUKS, la cifratura del disco standard di Linux. La password del disco protegge i tuoi file se il computer viene perso o rubato. Le installazioni più vecchie potrebbero essere state configurate senza cifratura.
- **Il firewall è attivo.** Tutto il traffico in ingresso è bloccato, tranne quel poco che serve a una rete domestica. Vedi [il firewall](#the-firewall).
- **Le correzioni di sicurezza arrivano rapidamente.** Arch, la distribuzione su cui è basato Omarchy, è una distribuzione rolling, quindi una correzione per qualsiasi vulnerabilità è disponibile non appena viene pacchettizzata. Esegui `omarchy update` e ce l'hai.
- **Il tuo software proviene da un breve elenco di fonti.** Vedi [da dove proviene il tuo software](#where-your-software-comes-from).

Il resto di questo capitolo riguarda ciò che puoi cambiare: le tue password, quando la macchina te le chiede, come cedere una macchina ad altri e Secure Boot. Per l'accesso con impronta digitale e FIDO2, vedi [autenticazione hardware](38-hardware-authentication.md).

## Cambiare le tue password

Un'installazione cifrata ha due password: una sblocca l'unità all'avvio, l'altra serve per l'accesso e `sudo`. La configurazione iniziale le rende uguali, e _Update > Password_ nel menu di Omarchy (`Super + Space`) le cambia entrambe insieme, così restano uguali. Chiede la password attuale dell'unità, poi quella nuova, cambia quella dell'unità e poi imposta la tua password di accesso in modo che corrisponda.

- Su una macchina senza cifratura dell'unità, cambia solo la tua password di accesso.
- Se un cambio viene interrotto, esegui di nuovo _Update > Password_. Chiede la password che sblocca ora l'unità, completa il cambio e imposta la tua password di accesso su di essa.
- Per cambiare la password di un'altra unità cifrata, esegui `omarchy drive password` in un terminale.

## Sudo senza password

A volte vuoi che `sudo` smetta di chiedere, più spesso quando un agente AI sta facendo per te un lungo tratto di lavoro di sistema. _Setup > Security > Passwordless Sudo_ chiede per quanto tempo consentire l'accesso: **15 minutes**, **1 Hour**, **1 Day** o **Permanently**. Un'icona di avviso rossa appare accanto agli altri indicatori nella barra superiore mentre l'accesso è attivo. Cliccala o esegui di nuovo il comando per disattivare l'accesso. Puoi anche passare un tuo numero di minuti (da 1 a 1440) con `omarchy sudo passwordless 30`, oppure usare `omarchy sudo passwordless permanent`.

L'accesso a tempo scade automaticamente, anche immediatamente dopo la ripresa da una sospensione che ha superato la scadenza. Riavviare il computer lo termina in anticipo. L'accesso permanente sopravvive ai riavvii e resta abilitato finché non lo disabiliti.

Un aggiornamento di Omarchy può terminare in anticipo l'accesso a tempo. E se il comando segnala un errore di autorizzazione o di pulizia, risolvilo prima di riprovare: un errore non significa che l'accesso senza password sia disattivato.

Sii consapevole di questo: mentre è attivo, qualsiasi cosa in esecuzione come tuo utente può fare qualsiasi cosa come root senza che venga chiesto nulla. È proprio questo il punto, ed è anche tutto il rischio.

## Accesso senza password

Alcune macchine devono avviarsi senza nessuno lì a digitare la password del disco: una macchina remota, un server domestico o una che hai affidato a un agente. _Setup > Security > Passwordless Login_ inserisce nell'immagine di avvio una chiave che sblocca il disco, così la macchina si avvia direttamente sul tuo desktop, per il **Next boot**, i **Next 3 boots** o **Always**. Anche al risveglio dalla sospensione smette di chiedere la tua password. Eseguilo di nuovo per disattivarlo, il che rimuove la chiave dal disco.

Mentre è attivo, la cifratura non protegge più la macchina da chi la prende: la chiave viaggia con essa. Attivalo solo per il tempo che ti serve. (Per le installazioni senza intervento di macchine di questo tipo, vedi [installazioni non presidiate](06-unattended-installs.md).)

## Agente SSH

Se la tua chiave SSH ha una passphrase, ti viene chiesta ogni volta che fai `ssh` o `git push`. Un agente SSH conserva per te la chiave sbloccata, così digiti la passphrase una sola volta. Omarchy non ne esegue uno già pronto all'uso, ma attivarlo richiede un solo passaggio:

1. Scegli _Setup > Security > SSH Agent_ nel menu di Omarchy.
2. Esci e rientra, così ogni app ne è a conoscenza.

La prima volta che usi una chiave con una passphrase, una finestra di dialogo te la chiede, con l'opzione di ricordarla nel tuo portachiavi così che non ti venga chiesta di nuovo.

Per disattivarlo, scegli _Remove > Services > SSH Agent_ ed esci e rientra.

Se usi 1Password per le tue chiavi SSH, non ti serve. 1Password ha il proprio agente.

## Il firewall

Il firewall è attivo per impostazione predefinita e blocca tutto il traffico in ingresso, con poche eccezioni:

| Consentito in ingresso | Perché |
| --- | --- |
| Porta 53317 | Condivisione di file con [LocalSend](https://localsend.org/) |
| DNS multicast (porta 5353) | Consente a stampanti e altri dispositivi sulla tua rete di trovarsi tra loro. Annuncia anche lì il nome del tuo computer. |
| Ping, DHCP e rilevamento UPnP | Le concessioni standard di UFW, incluso ottenere un indirizzo dal tuo router |
| Query DNS dai container Docker | Accettate solo all'indirizzo del bridge Docker (172.17.0.1), il resolver del computer stesso, dagli intervalli di indirizzi privati che Docker assegna ai suoi container |

Due altre cose sono bloccate che potresti aspettarti aperte:

- **SSH è disattivato** finché non lo attivi tramite _Setup > Security > SSHD_, che autorizza la tua chiave SSH, disattiva gli accessi con password e solo allora apre la porta 22 (con limitazione della frequenza contro la forza bruta).
- **Docker non può aprire porte al mondo per sbaglio.** Omarchy usa la configurazione [ufw-docker](https://github.com/chaifeng/ufw-docker) per impedire che i tuoi container vengano esposti.

## Da dove proviene il tuo software

Per impostazione predefinita, Omarchy si affida solo a pacchetti dai repository core/extra/multilib di Arch (quelli di Arch Linux ARM sulle macchine ARM) e dal proprio Omarchy Package Repository. Puoi installare software dall'AUR, ma l'installazione di base non lo fa. Solo poche installazioni opzionali, come i browser di terze parti, attingono dall'AUR.

L'infrastruttura di distribuzione di Omarchy (le ISO, i pacchetti Omarchy, il mirror di Arch) è ospitata sulla CDN di Cloudflare, dietro la sua protezione DDoS, che la mantiene disponibile. Tutto è firmato, vedi [chiavi di firma](#signing-keys).

## Cedere una macchina che hai già usato

Se stai cedendo la tua macchina a qualcun altro, non devi reinstallarla. Esegui _Remove > Factory Reset_ nel menu di Omarchy, digita `reset` per confermare, inserisci la password di cifratura dell'unità se richiesta e riavvia.

Questo cancella ogni account utente e tutto ciò che si trova in `/home`, elimina tutti i pacchetti e le modifiche di sistema che hai apportato dall'installazione e cancella l'identità della macchina: connessioni di rete, chiavi host e tutto il resto. Ciò che si riavvia è la procedura guidata di configurazione del primo avvio, pronta perché il nuovo proprietario inserisca il proprio nome e una password, che sblocca anche l'unità se è cifrata.

Tre cose da sapere prima:

- Funziona ripristinando lo [snapshot](48-system-snapshots.md) di base che il programma di installazione crea, quindi è disponibile solo su macchine installate dall'ISO di Omarchy.
- Il ripristino di fabbrica non è una cancellazione sicura. Su un'unità non cifrata elimina i tuoi file, e su una cifrata cambia la password senza cifrare di nuovo ciò che c'era. Se i dati erano sensibili, usa la procedura di cancellazione sicura del produttore dell'unità prima di reinstallare e cedere la macchina.
- Se hai attivato Secure Boot, [disattivalo](#turn-off-secure-boot) prima del ripristino. Una macchina che è stata spostata su systemd-boot per Secure Boot torna al suo bootloader originale, così il suo prossimo proprietario configura Secure Boot da zero.

## Chiavi di firma

Ogni ISO e pacchetto di Omarchy è firmato, così puoi verificare che ciò che hai scaricato è ciò che Omarchy ha pubblicato. La chiave pubblica per tutte le firme delle ISO e i pacchetti del repository di Omarchy è `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifica su openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Anche il pacchetto `omarchy/omarchy-keyring` la contiene ed è il modo in cui qualsiasi futuro cambio di chiave raggiunge la tua macchina.

Puoi trovare la firma per qualsiasi release ISO aggiungendo `.sig` al suo URL, come `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. Le ISO dell'edizione per la Cina iniziano invece con `omarchy-cn`, come `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

Secure Boot fa sì che il tuo computer verifichi che il bootloader (il piccolo programma che avvia Omarchy) e il kernel siano firmati prima di avviarli, così nulla di manomesso può caricarsi all'avvio. Non ti serve per l'uso quotidiano, ma ad alcuni giochi sì, come [Fortnite](23-gaming.md#fortnite).

Funziona sulla maggior parte dei PC Intel e AMD. Non è disponibile sulle macchine ARM (laptop RTX Spark, DGX Spark, laptop Snapdragon, Raspberry Pi), sui Mac, sulla Steam Deck o sull'HP ZBook Ultra G3a 16. Lo ZBook ha bisogno di una soluzione alternativa per la sospensione che entra in conflitto con Secure Boot.

Il modo più semplice per configurarlo è _Setup > Security > Secure Boot_ nel menu di Omarchy (`Super + Space`), che ti guida in tutto ciò che segue e si riapre dopo ogni riavvio. Se quella voce di menu non c'è, Secure Boot non è disponibile su questa installazione. I passaggi qui sotto sono la stessa cosa fatta a mano.

Diversi passaggi avvengono nelle impostazioni UEFI, la schermata di configurazione del firmware che un tempo si chiamava BIOS. `systemctl reboot --firmware-setup` riavvia direttamente al suo interno.

### Prima di iniziare

Sappi a cosa rinunci:

- L'ibernazione non funziona mentre Secure Boot è attivo.
- Alcuni snapshot più vecchi non possono essere ripristinati.

Poi verifica ognuno di questi punti:

- **Windows con BitLocker?** [Sospendi BitLocker](#windows-and-bitlocker) prima di cambiare qualsiasi cosa nelle impostazioni UEFI.
- **Tutto aggiornato?** Esegui `omarchy update` e riavvia se te lo chiede.
- **TPM 2.0 e IOMMU attivi?** Nelle impostazioni UEFI, attiva **TPM 2.0**, il chip di sicurezza nel tuo computer (spesso chiamato Intel PTT o AMD fTPM), e **IOMMU**, che delimita ciò che i dispositivi possono raggiungere in memoria (Intel VT-d o AMD-Vi).
- **Puoi cancellare le chiavi di Secure Boot?** Le tue impostazioni UEFI devono consentirlo. Alcuni laptop, come molti Razer Blade, non lo permettono e non possono ancora usare Secure Boot.
- **Quale bootloader?** Esegui `omarchy boot backend`. Se dice `limine`, devi usare il menu invece dei passaggi qui sotto, perché prima sposta il tuo computer su systemd-boot, il bootloader di cui Secure Boot ha bisogno. Questo richiede due riavvii e non può essere annullato. Lo spostamento elimina i tuoi snapshot più vecchi, e Windows potrebbe sparire dal menu di avvio, quindi assicurati che il menu di avvio del tuo computer possa avviare Windows prima di iniziare.

### Attivare Secure Boot

1. Verifica se il tuo computer è pronto.

   ```bash
   sudo omarchy boot secure --check
   ```

   Se non stampa nulla, sei pronto. Se segnala un problema, risolvilo (vedi [Risoluzione dei problemi](#troubleshooting)) ed esegui di nuovo la verifica.

2. Se hai già configurato Omarchy Secure Boot e conservato le sue chiavi, o gestisci le tue chiavi con `sbctl`, salta al passaggio 3. Se ti affidi ad altre chiavi Secure Boot personalizzate, fermati qui e verifica con chi gestisce quelle chiavi. Cancellarle può impedire l'avvio di un altro sistema operativo. Altrimenti, riavvia nelle impostazioni UEFI con `systemctl reboot --firmware-setup`, cancella tutte le chiavi di Secure Boot come mostrato nella tabella qui sotto, poi salva ed esci.

3. Di nuovo in Omarchy, attiva Secure Boot e riavvia:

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

| Marca | Dove trovarla |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: abilita **Custom Mode**, poi **Delete All Keys**. Lascia Custom Mode attivo. Se dopo, all'avvio, lo schermo resta nero su un desktop con una scheda grafica, collega invece il monitor alla scheda madre. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Su alcuni modelli, **Reset to Setup Mode** non le cancella tutte. |
| **ASUS** | _Boot > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, poi _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, disattiva **Provision Factory Default Keys**, poi _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, poi _Key Management > Reset to Setup Mode_. Rispondi no se offre **Reset without saving**. |
| **ASRock** | _Security > Secure Boot_: imposta **Secure Boot Mode** su **Custom**, poi _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, poi conferma al riavvio. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Lascia **Enforce Secure Boot** attivo. |

### Windows e BitLocker

BitLocker è la cifratura del disco di Windows e può richiedere la sua chiave di ripristino quando la configurazione di avvio cambia. Quindi, se usi anche Windows con BitLocker, sospendilo mentre configuri Secure Boot. (Sospenderlo è sufficiente qui. Installare Omarchy accanto a Windows è diverso: per quello, BitLocker deve essere [disattivato completamente](04-dual-boot-install.md#bitlocker).)

Prima, salva la tua chiave di ripristino di 48 cifre da qualche parte che non sia questo computer. Poi, prima di cambiare qualsiasi impostazione UEFI, apri un terminale come amministratore in Windows ed esegui:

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
3. Di nuovo in Omarchy, esegui:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Se hai sospeso BitLocker, avvia Windows e [riattivalo](#windows-and-bitlocker).

### Risoluzione dei problemi

| Problema | Soluzione |
|---|---|
| La verifica menziona moduli DKMS | I moduli DKMS sono driver che il tuo computer ha compilato da sé, e Secure Boot non può caricarli. Rimuovi il pacchetto `-dkms` che nomina e la sua cartella residua in `/var/lib/dkms`, oppure sostituiscilo con la versione firmata di Omarchy, come `linux-omarchy-nvidia-open` per `nvidia-open-dkms`. Per i controller Xbox, esegui `omarchy install gaming xbox-controllers`. I driver firmati richiedono che `linux-omarchy` sia il tuo unico kernel e che non sia escluso dagli aggiornamenti. |
| Manca TPM 2.0 | Attiva **TPM 2.0** (Intel PTT o AMD fTPM) nelle impostazioni UEFI. Se c'è un'impostazione per il banco PCR, scegli **SHA-256**. |
| IOMMU non è disponibile | Attiva **Intel VT-d** o **AMD-Vi** nelle impostazioni UEFI. |
| `iommu.passthrough=0 missing or overridden` | Esegui `sudo omarchy boot rebuild` e riavvia. |
| Un errore di chiave `immutable` durante la registrazione | Il tuo firmware potrebbe aver cancellato solo una chiave. Se stai configurando con chiavi nuove, usa l'opzione che cancella **tutte** le chiavi di Secure Boot. |
| `SecureBoot=0` dopo il riavvio | Attiva **Secure Boot** nelle impostazioni UEFI. Sulle schede ASUS, imposta anche **OS Type** su **Windows UEFI Mode**. |
| Un errore `extra signature` | Un altro strumento, come `sbctl sign`, ha firmato di nuovo i file di avvio di Omarchy. Esegui `sudo omarchy boot secure status` e usa `sudo sbctl remove-file <path>` per ogni percorso elencato nella riga `sbctl tracking`. Se l'errore nomina il kernel, reinstallalo con `sudo pacman -S linux-omarchy`. Se nomina il loader, esegui `sudo pacman -S systemd-boot-omarchy-signed`. Poi esegui `sudo omarchy boot rebuild`. Non usare `sbctl sign` sui file di Omarchy. |
| Il ripristino di fabbrica o il ripristino di uno snapshot si rifiuta di avviarsi | [Disattiva Secure Boot](#turn-off-secure-boot) prima. |
