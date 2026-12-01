# Sicurezza

Omarchy prende la sicurezza estremamente sul serio. Questo vuole essere un sistema operativo che puoi usare per fare _Lavoro Vero_ nel _Mondo Reale_. Dove perdere un portatile non può portare a un'emergenza di sicurezza. Ecco quindi cosa facciamo:

1. *La crittografia dell'intero disco è sempre attiva*: è il passo più importante per la protezione fisica dei tuoi dati. Se il tuo computer viene perso o rubato, i dati sono completamente crittografati usando lo standard LUKS (Linux Unified Key Setup).
2. *Il firewall è abilitato per impostazione predefinita*: tutto il traffico in entrata è bloccato per impostazione predefinita, con poche eccezioni: la porta 53317 per [LocalSend](https://localsend.org/); le query DNS al resolver del computer stesso, all'indirizzo bridge di Docker (172.17.0.1), accettate dagli intervalli di indirizzi privati che Docker assegna ai suoi container; e il DNS multicast (porta 5353), che permette a stampanti e altri dispositivi sulla tua rete di trovarsi tra loro e annuncia anche lì il nome del tuo computer. Oltre a queste, il firewall mantiene le autorizzazioni standard di UFW per il ping, per ottenere un indirizzo dal tuo router (DHCP) e per l'individuazione UPnP. Persino ssh è disattivato finché non lo attivi tramite _Configurazione > Sicurezza > SSHD_, che autorizza la tua chiave SSH, disattiva gli accessi con password e solo allora apre la porta 22 (con limitazione della frequenza contro gli attacchi a forza bruta). Blocchiamo persino l'accesso a Docker usando la configurazione [ufw-docker](https://github.com/chaifeng/ufw-docker) per impedire che i tuoi container vengano accidentalmente esposti al mondo.
3. *Arch ha sempre gli aggiornamenti più recenti*: Arch, la distribuzione sottostante su cui è costruito Omarchy, è una distribuzione rolling. Questo significa che qualsiasi vulnerabilità di sicurezza scoperta e corretta in qualsiasi pacchetto diventa rapidamente disponibile per l'installazione usando `omarchy-update`. In questo modo esegui sempre le versioni più recenti e più sicure di tutto.
4. *Omarchy mantiene i propri pacchetti e il proprio mirror*: per impostazione predefinita, Omarchy si affida solo ai pacchetti dei repository core/extra/multilib di Arch (quelli di Arch Linux ARM sulle macchine ARM) e al proprio Omarchy Package Repository. Puoi installare software direttamente da AUR, ma l'installazione di base non lo fa: solo poche installazioni opzionali, come i browser di terze parti, attingono da AUR.
5. *Cloudflare ci protegge dai DDoS*: l'infrastruttura di distribuzione di Omarchy — le ISO, i pacchetti Omarchy, il mirror Arch — è protetta dietro il formidabile scudo anti-DDoS di Cloudflare e ospitata sulla loro CDN. Questo offre una disponibilità eccellente.

## Cambiare le password

Su un'installazione crittografata hai due password: quella che sblocca l'unità all'avvio e quella con cui accedi e usi `sudo`. L'impostazione iniziale le rende identiche. _Aggiornamento > Password_ nel menu di Omarchy le cambia entrambe in una volta, così restano identiche: chiede la password attuale dell'unità, poi quella nuova, cambia quella dell'unità e poi imposta la tua password di accesso in modo che coincida. Senza crittografia dell'unità cambia solo la tua password di accesso. Se una modifica viene interrotta, esegui di nuovo _Aggiornamento > Password_: chiede la password che sblocca ora l'unità, completa la modifica e imposta su di essa la tua password di accesso. Per cambiare la password di un'altra unità crittografata, esegui `omarchy-drive-password` in un terminale.

## Cedere una macchina che hai già usato

Se stai consegnando la tua macchina a qualcun altro, non devi reinstallarla. Esegui _Rimozione > Ripristino alle impostazioni di fabbrica_ nel menu di Omarchy, digita `reset` per confermare, inserisci la password di crittografia dell'unità se ti viene chiesta e riavvia. Questo cancella ogni account utente e tutto ciò che si trova in `/home`, elimina tutti i pacchetti e tutte le modifiche al sistema che hai apportato dall'installazione e cancella l'identità della macchina: connessioni di rete, chiavi host e tutto il resto. Ciò che ricompare è la procedura guidata di configurazione del primo avvio, pronta perché il nuovo proprietario inserisca il proprio nome e una password, che sblocca anche l'unità se è crittografata.

Funziona ripristinando l'istantanea di base acquisita dal programma di installazione, quindi è disponibile solo sulle macchine installate dall'ISO di Omarchy. E su un'unità installata senza crittografia, come consentivano i programmi di installazione più vecchi, un ripristino è una cancellazione anziché una cancellazione sicura, quindi, se i dati erano sensibili, esegui invece un'installazione da zero.

## Sudo senza password

A volte vuoi che `sudo` smetta di chiederti la password, il più delle volte quando un agente AI sta svolgendo per te un lungo lavoro sul sistema. _Configurazione > Sicurezza > Sudo senza password_ chiede per quanto tempo consentire l'accesso: **15 minuti**, **1 ora**, **1 giorno** o **In modo permanente**. Mentre l'accesso è attivo, accanto agli altri indicatori della barra dei menu compare un'icona di avviso rossa. Fai clic su di essa o esegui di nuovo il comando per disattivare l'accesso. Puoi anche passare un tuo numero di minuti (da 1 a 1440) con `omarchy-sudo-passwordless 30`, oppure usare `omarchy-sudo-passwordless permanent`.

L'accesso a tempo scade automaticamente, anche immediatamente dopo la ripresa da una sospensione che ha superato la scadenza. Il riavvio del computer lo termina in anticipo. L'accesso permanente sopravvive ai riavvii e rimane abilitato finché non lo disattivi.

L'aggiornamento o la rimozione del pacchetto delle impostazioni di Omarchy termina qualsiasi concessione temporanea prima che cambi il relativo supporto alla scadenza. Se il comando segnala un errore di autorizzazione o di pulizia, risolvilo prima di provare ad abilitare un'altra concessione; un errore non significa che l'accesso senza password sia inattivo.

Sii lucido su questo punto: mentre è attivo, qualsiasi cosa in esecuzione come tuo utente può fare qualsiasi cosa come root senza che ti venga chiesto nulla. È esattamente lo scopo, ed è anche esattamente il rischio.

## Accesso senza password

Alcune macchine devono avviarsi quando non c'è nessuno a digitare la password del disco: una macchina remota, un server domestico o una che hai affidato a un agente. _Configurazione > Sicurezza > Accesso senza password_ inserisce nell'immagine di avvio una chiave che sblocca il disco, così la macchina si avvia direttamente sul tuo desktop, per il **Prossimo avvio**, i **Prossimi 3 avvii** o **Sempre**. Anche al risveglio dalla sospensione smette di chiederti la password. Eseguilo di nuovo per disattivarlo, il che rimuove la chiave dal disco.

Mentre è attivo, la crittografia non protegge più la macchina da chiunque te la sottragga: la chiave viaggia con essa. Attivalo solo per il tempo che ti serve.

## Chiavi di firma

La chiave pubblica per tutte le firme ISO e per il pacchetto del repository di Omarchy è `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verificala su openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Anche il pacchetto `omarchy/omarchy-keyring` la contiene e verrà usato per distribuire senza intoppi tutti gli eventuali aggiornamenti.

Puoi trovare la firma di qualsiasi versione ISO aggiungendo `.sig` al suo URL, come `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
