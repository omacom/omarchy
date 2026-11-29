# Sicurezza

Omarchy prende la sicurezza estremamente sul serio. Questo vuole essere un sistema operativo che puoi usare per fare _Lavoro Vero_ nel _Mondo Reale_. Dove perdere un portatile non può trasformarsi in un'emergenza di sicurezza. Ecco cosa facciamo:

1. *La crittografia dell'intero disco è attiva per impostazione predefinita*: è il passo più importante per mettere al sicuro la protezione fisica dei tuoi dati. Se il computer viene perso o rubato, i dati sono completamente crittografati usando lo standard LUKS (Linux Unified Key Setup). L'installer ti permette di rinunciarci per macchine usa e getta (vedi [Per iniziare](02-getting-started.md)); un'installazione senza crittografia non ha nulla di questa protezione, e chiunque abbia in mano il disco può leggerlo.
2. *Il firewall è abilitato per impostazione predefinita*: tutto il traffico in entrata è bloccato per impostazione predefinita, con poche eccezioni: la porta 53317 per [LocalSend](https://localsend.org/); le query DNS al resolver del computer stesso all'indirizzo del bridge Docker (172.17.0.1), accettate dagli intervalli di indirizzi privati che Docker assegna ai suoi container; e il DNS multicast (porta 5353), che permette a stampanti e altri dispositivi sulla tua rete di trovarsi a vicenda e annuncia anche lì il nome del tuo computer. In aggiunta a queste, il firewall mantiene le concessioni standard di UFW per il ping, per ottenere un indirizzo dal tuo router (DHCP) e per il rilevamento UPnP. Persino ssh è spento finché non lo attivi tramite _Configurazione > Sicurezza > SSHD_, che autorizza la tua chiave SSH, disattiva gli accessi con password e solo allora apre la porta 22 (con limitazione della frequenza contro la forza bruta). Blocchiamo persino l'accesso a Docker usando la configurazione [ufw-docker](https://github.com/chaifeng/ufw-docker) per impedire che i tuoi container vengano accidentalmente esposti al mondo.
3. *Arch ha sempre gli ultimi aggiornamenti*: Arch, la distro sottostante su cui è costruito Omarchy, è una distribuzione rolling. Questo significa che qualsiasi vulnerabilità di sicurezza scoperta e corretta in qualsiasi pacchetto diventa rapidamente disponibile per l'installazione usando `omarchy-update`. In questo modo esegui sempre le versioni più recenti e più sicure di tutto.
4. *Omarchy mantiene i propri pacchetti e il proprio mirror*: per impostazione predefinita, Omarchy si affida solo ai pacchetti dei repository core/extra/multilib di Arch stessa (quelli di Arch Linux ARM sulle macchine ARM, più Asahi ALARM su Apple Silicon) e al proprio Omarchy Package Repository. Puoi installare software direttamente da AUR, ma l'installazione di base non lo fa: solo poche installazioni opzionali, come i browser di terze parti, attingono da AUR.
5. *Cloudflare ci protegge dai DDoS*: l'infrastruttura di distribuzione di Omarchy — le ISO, i pacchetti Omarchy, il mirror di Arch — è protetta dietro il formidabile scudo anti-DDoS di Cloudflare e ospitata sulla loro CDN. Questo garantisce una disponibilità eccellente.

## Cambiare le tue password

Su un'installazione crittografata hai due password: quella che sblocca il disco all'avvio e quella con cui accedi e usi `sudo`. La configurazione le rende uguali. _Aggiornamento > Password_ nel menu Omarchy le cambia entrambe in una volta sola, così restano uguali: chiede la password attuale del disco, poi quella nuova, cambia quella del disco e quindi imposta la tua password di accesso in modo che corrisponda. Senza crittografia del disco cambia solo la tua password di accesso. Se un cambio viene interrotto, esegui di nuovo _Aggiornamento > Password_: chiede la password che sblocca il disco adesso, completa il cambio e imposta su di essa la tua password di accesso. Per cambiare la password di un altro disco crittografato, esegui `omarchy-drive-password` in un terminale.

## Cedere una macchina che hai già usato

Se stai cedendo la tua macchina a qualcun altro, non devi reinstallarla. Esegui _Rimuovi > Ripristino di fabbrica_ nel menu Omarchy, digita `reset` per confermare, inserisci la password di crittografia del disco se ti viene chiesta e riavvia. Questo cancella ogni account utente e tutto ciò che sta in `/home`, butta via tutti i pacchetti e le modifiche al sistema che hai fatto dall'installazione e azzera l'identità della macchina — connessioni di rete, chiavi host e tutto. Quello che si riavvia è la procedura guidata di configurazione del primo avvio, pronta perché il nuovo proprietario inserisca il proprio nome, la propria password e la propria password di crittografia.

Funziona ripristinando l'istantanea di base che l'installer scatta, quindi è disponibile solo su macchine installate dalla ISO di Omarchy. E su un disco senza crittografia, un ripristino è una cancellazione, non una cancellazione sicura, quindi se i dati erano sensibili fai invece un'installazione da zero.

## sudo senza password

A volte vuoi che `sudo` smetta di chiedere, il più delle volte quando un agente AI sta facendo per te un lungo tratto di lavoro sul sistema. _Configurazione > Sicurezza > Sudo senza password_ chiede per quanto tempo consentire l'accesso: **15 minuti**, **1 ora**, **1 giorno** o **Permanentemente**. Un'icona di avviso rossa compare accanto agli altri indicatori della barra dei menu mentre l'accesso è attivo. Cliccala o esegui di nuovo il comando per disattivare l'accesso. Puoi anche passare un tuo numero di minuti (da 1 a 1440) con `omarchy-sudo-passwordless 30`, oppure usare `omarchy-sudo-passwordless permanent`.

L'accesso a tempo scade automaticamente, anche subito dopo la ripresa da una sospensione che ha superato la scadenza. Riavviare il computer lo termina in anticipo. L'accesso permanente sopravvive ai riavvii e resta abilitato finché non lo disattivi.

Aggiornare o rimuovere il pacchetto delle impostazioni di Omarchy termina qualsiasi concessione temporanea prima che cambi il suo supporto alla scadenza. Se il comando segnala un errore di autorizzazione o di pulizia, risolvilo prima di provare ad abilitare un'altra concessione; un errore non significa che l'accesso senza password sia inattivo.

Sii lucido su questo punto: mentre è attivo, qualsiasi cosa in esecuzione come il tuo utente può fare qualsiasi cosa come root senza che le venga chiesto nulla. È proprio questo il punto, ed è anche proprio questo il rischio.

## Chiavi di firma

La chiave pubblica per tutte le firme delle ISO e per il pacchetto del repository Omarchy è `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([verifica su openpgp.org](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Anche il pacchetto `omarchy/omarchy-keyring` la contiene e verrà usato per distribuire senza intoppi eventuali aggiornamenti.

Puoi trovare la firma di qualsiasi release ISO aggiungendo `.sig` al suo URL, come `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` o `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
