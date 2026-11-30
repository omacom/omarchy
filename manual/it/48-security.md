# Sicurezza

Omarchy prende la sicurezza estremamente sul serio. Questo vuole essere un sistema operativo che puoi usare per fare _Lavoro Vero_ nel _Mondo Reale_. Dove perdere un computer portatile non può trasformarsi in un'emergenza di sicurezza. Ecco quindi cosa facciamo:

1. *La crittografia completa del disco è sempre attiva*: questo è il passo più importante per garantire la protezione fisica dei tuoi dati. Se il tuo computer viene perso o rubato, i dati sono completamente crittografati usando lo standard LUKS (Linux Unified Key Setup).
2. *Il firewall è abilitato per impostazione predefinita*: tutto il traffico in entrata è bloccato per impostazione predefinita, con poche eccezioni: la porta 53317 per [LocalSend](https://localsend.org/); le query DNS al resolver del computer stesso all'indirizzo del bridge Docker (172.17.0.1), accettate dagli intervalli di indirizzi privati che Docker assegna ai suoi container; e il DNS multicast (porta 5353), che consente a stampanti e altri dispositivi sulla tua rete di trovarsi a vicenda e annuncia anche lì il nome del tuo computer. Oltre a queste, il firewall mantiene le autorizzazioni standard di UFW per il ping, per ottenere un indirizzo dal tuo router (DHCP) e per il rilevamento UPnP. Persino ssh è disattivato finché non lo attivi tramite _Setup > Security > SSHD_, che autorizza la tua chiave SSH, disattiva gli accessi con password e solo allora apre la porta 22 (con limitazione della frequenza contro gli attacchi di forza bruta). Blocchiamo persino l'accesso a Docker utilizzando la configurazione [ufw-docker](https://github.com/chaifeng/ufw-docker) per impedire che i tuoi container vengano accidentalmente esposti al mondo.
3. *Arch ha sempre gli aggiornamenti più recenti*: Arch, la distribuzione sottostante su cui è costruito Omarchy, è una distribuzione rolling. Questo significa che qualsiasi vulnerabilità di sicurezza scoperta e corretta in qualsiasi pacchetto diventa rapidamente disponibile per l'installazione usando `omarchy-update`. In questo modo esegui sempre le versioni più recenti e più sicure di tutto.
4. *Omarchy mantiene i propri pacchetti e il proprio mirror*: per impostazione predefinita, Omarchy si affida solo ai pacchetti dai repository core/extra/multilib di Arch stessa (quelli di Arch Linux ARM sulle macchine ARM, più Asahi ALARM su Apple Silicon) e dal proprio Omarchy Package Repository. Puoi installare software direttamente da AUR, ma l'installazione di base non lo fa: solo alcune installazioni opzionali, come i browser di terze parti, attingono da AUR.
5. *Cloudflare ci protegge dai DDoS*: l'infrastruttura di distribuzione di Omarchy — le ISO, i pacchetti Omarchy, il mirror di Arch — è protetta dietro il formidabile scudo anti-DDoS di Cloudflare e ospitata sulla loro CDN. Questo offre una disponibilità eccellente.

## Modificare le tue password

Su un'installazione crittografata hai due password: quella che sblocca l'unità all'avvio e quella con cui accedi e usi `sudo`. La configurazione le rende uguali. _Update > Password_ nel menu di Omarchy le cambia entrambe contemporaneamente, così restano uguali: chiede la password attuale dell'unità, poi quella nuova, cambia quella dell'unità e poi imposta la tua password di accesso in modo che corrisponda. Senza crittografia dell'unità cambia solo la tua password di accesso. Se una modifica viene interrotta, esegui di nuovo _Update > Password_: chiede la password che sblocca l'unità adesso, completa la modifica e imposta su di essa la tua password di accesso. Per cambiare la password di un'altra unità crittografata, esegui `omarchy-drive-password` in un terminale.

## Cedere una macchina che hai già usato

Se stai cedendo la tua macchina a qualcun altro, non devi reinstallarla. Esegui _Remove > Factory Reset_ nel menu di Omarchy, digita `reset` per confermare, inserisci la password di crittografia dell'unità se ti viene chiesto e riavvia. Questo cancella ogni account utente e tutto ciò che si trova in `/home`, butta via tutti i pacchetti e le modifiche al sistema che hai apportato dall'installazione e cancella l'identità della macchina: connessioni di rete, chiavi host, tutto. Ciò che si avvia è la procedura guidata di configurazione del primo avvio, pronta perché il nuovo proprietario inserisca il proprio nome, la propria password e la propria password di crittografia.

Funziona ripristinando lo snapshot di riferimento che il programma di installazione crea, quindi è disponibile solo sulle macchine installate dalla ISO di Omarchy. E su un'unità installata senza crittografia, come consentivano i programmi di installazione più vecchi, un ripristino è una semplice cancellazione piuttosto che una cancellazione sicura, quindi se i dati erano sensibili, fai invece un'installazione da zero.

## sudo senza password

A volte vuoi che `sudo` smetta di chiedertela, più spesso quando un agente AI sta svolgendo per te un lungo tratto di lavoro sul sistema. _Setup > Security > Passwordless Sudo_ chiede per quanto tempo consentire l'accesso: **15 minuti**, **1 ora**, **1 giorno** o **permanentemente**. Un'icona di avviso rossa appare accanto agli altri indicatori della barra dei menu mentre l'accesso è attivo. Fai clic su di essa o esegui di nuovo il comando per disattivare l'accesso. Puoi anche passare il tuo numero di minuti (da 1 a 1440) con `omarchy-sudo-passwordless 30`, oppure usare `omarchy-sudo-passwordless permanent`.

L'accesso a tempo scade automaticamente, anche immediatamente dopo la ripresa da una sospensione che ha oltrepassato la scadenza. Riavviare il computer lo termina in anticipo. L'accesso permanente sopravvive ai riavvii e resta abilitato finché non lo disattivi.

L'aggiornamento o la rimozione del pacchetto delle impostazioni di Omarchy pone fine a qualsiasi concessione temporanea prima che cambi il relativo supporto alla scadenza. Se il comando segnala un errore di autorizzazione o di pulizia, risolvilo prima di provare ad abilitare un'altra concessione; un errore non significa che l'accesso senza password sia inattivo.

Guardala con lucidità: mentre è attivo, qualsiasi cosa in esecuzione come il tuo utente può fare qualsiasi cosa come root senza che le venga chiesto nulla. È proprio questo il punto, ed è anche tutto il rischio.

## Accesso senza password

Alcune macchine devono avviarsi senza nessuno presente a digitare la password del disco: una macchina remota, un server domestico o una macchina che hai consegnato a un agente. _Setup > Security > Passwordless Login_ mette nell'immagine di avvio una chiave che sblocca il disco, così la macchina si avvia direttamente sul tuo desktop, per il **prossimo avvio**, per i **prossimi 3 avvii** o **sempre**. Anche al risveglio dalla sospensione smette di chiederti la password. Eseguilo di nuovo per disattivarlo, e la chiave verrà rimossa dal disco.

Mentre è attivo, la crittografia non protegge più la macchina da qualcuno che la prende: la chiave viaggia con essa. Attivalo solo per il tempo che ti serve.

## Chiavi di firma

La chiave pubblica per tutte le firme delle ISO e per i pacchetti del repository di Omarchy è `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifica su openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Anche il pacchetto `omarchy/omarchy-keyring` la contiene e verrà utilizzato per distribuire senza intoppi eventuali aggiornamenti.

Puoi trovare la firma di qualsiasi versione ISO aggiungendo `.sig` al suo URL, come `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
