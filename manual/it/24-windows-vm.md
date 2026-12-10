# Windows VM

Quando c'è un programma Windows che ti serve assolutamente, come Microsoft Office, puoi eseguire Windows 11 in una macchina virtuale (VM) direttamente sul tuo desktop Omarchy. È pensata per le applicazioni normali: non c'è il GPU passthrough, quindi non è adatta per il gaming o il video editing. È disponibile su macchine x86_64 e aarch64 (installando Windows 11 on Arm su aarch64, inclusi i Mac con Apple Silicon che eseguono Omarchy).

## Installazione

Prima di iniziare, controlla due cose:

- **Virtualizzazione.** La tua macchina ha bisogno di KVM, la virtualizzazione integrata in Linux, che la maggior parte delle macchine supporta. Su x86_64 a volte è disattivata nel BIOS; su aarch64 Linux deve avviarsi con accesso alla modalità hypervisor (EL2). Il programma di installazione ti dirà se KVM non è disponibile.
- **Spazio su disco.** Ti serve quanto assegni a Windows, più circa 10GB per l'immagine stessa.

Poi:

1. Scegli _Install > Windows_ dal menu di Omarchy (`Super + Space`).
2. Indica quanta RAM, quanti core CPU e quanto disco assegnare (64GB o più è il minimo sensato).
3. Scegli un nome utente e una password per Windows. Lasciali vuoti e otterrai `docker` / `admin`.
4. Aspetta il download. 10-15 minuti sono normali, e puoi seguire l'avanzamento nel browser all'indirizzo `http://127.0.0.1:8006`. Il browser chiede lo stesso nome utente e la stessa password prima di aprire la console.

![Un desktop Windows con Outlook aperto, in esecuzione in una finestra su Omarchy](images/windows-vm.webp)

## Utilizzo

Una volta installato, avvia _Windows_ dal menu di Omarchy (`Super + Space`). Questo avvia la VM se non è già in esecuzione e ti collega a essa a schermo intero tramite RDP, il protocollo di desktop remoto di Windows. Concedile 15-30 secondi all'avvio a freddo.

La sessione include l'audio, il tuo microfono e una clipboard condivisa, quindi copiare testo tra Linux e Windows funziona e basta. La risoluzione segue la tua finestra, e Omarchy trasmette il ridimensionamento del tuo display, quindi non è un pasticcio sfocato su uno schermo HiDPI.

Quando chiudi la finestra, la VM si spegne automaticamente. Se preferisci lasciarla in esecuzione, diciamo che hai qualcosa che sta lavorando lì dentro, avviala con `omarchy windows vm launch --keep-alive`.

Il resto dei comandi è sullo stesso comando:

```bash
omarchy windows vm status    # is it running?
omarchy windows vm stop      # shut it down
omarchy windows vm launch    # start and connect
```

## Condivisione dei file

La directory `~/Windows` nella tua home directory è condivisa automaticamente con la VM. Metti lì i file se vuoi che siano accessibili a Windows. Il disco virtuale della VM si trova in `~/.windows`.

Windows non può raggiungere nient'altro sul tuo file system, quindi sei al sicuro da qualsiasi cosa brutta sul lato Windows. Nemmeno niente sulla tua rete può raggiungere Windows: le sue porte rispondono solo su localhost, e la console web sulla porta 8006 chiede il nome utente e la password di Windows, quindi un altro account locale non può pilotare la VM.

Entrambe le cartelle possono essere symlink a directory di tua proprietà, il che è comodo quando vuoi il disco virtuale su un'unità più grande. Il programma di installazione misura lo spazio libero sul filesystem che contiene effettivamente `~/.windows`. Mantieni le due cartelle come directory separate, e non mettere una dentro l'altra: la rimozione svuota la directory del disco e conserva quella condivisa, e Omarchy si rifiuta di rimuovere qualsiasi cosa se non riesce a distinguere le due.

## Licenza

La versione installata è Windows 11 Pro, non attivata. Ti servirà una tua chiave di licenza per usare le funzionalità soggette ad attivazione.

Se questo computer è arrivato con Windows, la chiave OEM è ancora nel firmware anche dopo aver installato Omarchy. Stampala con `omarchy windows key`. Quella chiave è legata a questa macchina. Attiverà Windows reinstallato su questo hardware, ma di solito non attiverà la VM.

## Modifica o rimozione

Per modificare in seguito l'allocazione delle risorse, esegui `omarchy windows vm install` in un terminale, che riscrive la configurazione della VM a partire dalle tue risposte.

Il file Docker Compose della VM si trova in `/var/lib/omarchy/windows/docker-compose.yml` ed è di proprietà di root, quindi un processo in esecuzione come te non può riscriverlo. Se devi modificarlo a mano (per esempio per montare un dispositivo USB), modificalo con `sudo` e vedi tutte le opzioni sul [progetto Dockur Windows](https://github.com/dockur/windows).

Per sbarazzarti di tutto, usa _Remove > Windows_ dal menu di Omarchy. Questo elimina il disco della VM in `~/.windows` e tutto ciò che è installato dentro Windows, quindi copia prima fuori dalla VM tutto ciò che ti serve. La tua cartella condivisa `~/Windows` viene lasciata in pace.
