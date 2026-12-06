# Installazioni non presidiate

Questo capitolo è per chi installa Omarchy su molte macchine o macchine virtuali (VM) e non vuole rispondere ogni volta alle domande del programma di installazione. Se stai installando il tuo computer, puoi saltarlo.

La ISO di Omarchy può installarsi da sola, senza nessuno alla tastiera. Le dai le sue risposte sotto forma di pochi file su una piccola seconda unità. Se il programma di installazione trova una seconda unità etichettata `cidata` che contiene quei file, li copia, salta completamente la procedura guidata di configurazione e si riavvia da solo nel sistema finito. Non c'è nessuna build speciale della ISO e nessuna voce aggiuntiva nel menu di avvio: senza un'unità del genere collegata, non cambia nulla e ottieni la normale procedura guidata.

Questo rende Omarchy ottima come immagine di base per ambienti di sviluppo usa e getta: crea una VM in Proxmox o con Packer, avviala, digita la password del disco quando si riavvia, collegati via SSH. L'etichetta `cidata` non è un'invenzione di Omarchy. È quella che cloud-init, lo strumento standard per configurare le macchine cloud, usa per le sue unità `NoCloud`, quindi tutti i comuni strumenti di virtualizzazione sanno già come collegare un'unità del genere.

## I file di configurazione

I file sono esattamente quelli che scrive la procedura guidata del programma di installazione, quindi il modo più semplice per ottenere un set di partenza è eseguire un'installazione interattiva (in una VM, ad esempio) e copiare ciò che ha scritto in `/root`:

| File | Obbligatorio | Scopo |
|------|----------|---------|
| `user_configuration.json` | Sì | Disco, hostname, fuso orario, tastiera |
| `user_credentials.json` | Sì | Nome utente e hash della password, e password di crittografia del disco |
| `authorized_keys` | No | Chiavi pubbliche SSH, una per riga |
| `tailscale_authkey` | No | Chiave di autenticazione Tailscale per unire la macchina alla tua tailnet (la tua rete privata Tailscale) al primo avvio |

Qualche dettaglio su come compilarli:

- Genera l'hash della password per `user_credentials.json` con `openssl passwd -6 "yourpassword"`.
- La password di crittografia del disco va al livello superiore di `user_credentials.json` come `encryption_password`. È lì che il programma di installazione la legge, non dal blocco `disk_encryption` in `user_configuration.json`. Senza di essa, a meno che il provisioning non sia rinviato, l'installazione si ferma prima di toccare un disco.
- Il nome e l'email per i commit git non fanno parte dell'installazione. Impostali una volta che la macchina è attiva, via SSH ad esempio, con `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Poiché contiene la password del disco, tratta l'unità cidata come il segreto che è.

### Installare senza ancora un proprietario

Puoi anche inserire un file vuoto chiamato `defer-provisioning` al posto di `user_credentials.json`. Questo esegue la stessa [installazione preparata per un altro proprietario](02-getting-started.md) che puoi avviare in modo interattivo: la macchina viene installata senza dettagli personali, e chi la avvia per primo sceglie la propria tastiera e crea il proprio utente. È la modalità per le postazioni di imaging, dove l'unità non deve contenere affatto le credenziali di nessuno.

## Accesso SSH

Quando `authorized_keys` è presente, l'installazione configura le chiavi come `~/.ssh/authorized_keys` dell'utente, abilita `sshd` (il servizio che accetta gli accessi SSH) e apre il firewall per esso. Un'installazione Omarchy standard viene fornita con quel servizio disabilitato e la porta chiusa, quindi una macchina non presidiata sarebbe altrimenti irraggiungibile. L'installazione aggiunge solo le tue chiavi. Non allenta nessuna delle altre impostazioni di autenticazione del demone SSH.

Quando `tailscale_authkey` è presente, la macchina si unisce invece alla tua tailnet al primo avvio: Tailscale viene installato dai pacchetti inclusi nella ISO, il firewall consente l'interfaccia tailnet e un processo in background esegue l'adesione appena la macchina ha effettivamente una rete, riprovando finché non riesce. Usa una chiave riutilizzabile e pre-autorizzata, così un'unica immagine dell'unità può servire molte macchine.

## Creare l'unità cidata

Qualsiasi filesystem con l'etichetta giusta funziona. Una piccola ISO è il modo più semplice:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Poi collegala alla VM accanto alla ISO di Omarchy. Ecco un esempio completo con Proxmox:

```bash
qm create 101 --name my-omarchy \
  --bios ovmf --machine q35 --cpu host --cores 4 --memory 8192 \
  --ostype l26 --scsihw virtio-scsi-single \
  --efidisk0 local-lvm:0,efitype=4m,pre-enrolled-keys=0 \
  --scsi0 local-lvm:40,discard=on,iothread=1 \
  --net0 virtio,bridge=vmbr0 --vga virtio --serial0 socket \
  --ide2 local:iso/omarchy.iso,media=cdrom \
  --ide3 local:iso/cidata.iso,media=cdrom \
  --boot order='scsi0;ide2'

qm start 101
```

L'ordine di avvio elenca volutamente il disco per primo: al primo avvio il disco vuoto lascia passare alla ISO, e da lì in poi il sistema installato si avvia sempre dal disco.

## La password del disco all'avvio

Ogni installazione è crittografata, quindi le installazioni non presidiate non sono del tutto non presidiate: qualcuno deve comunque digitare la password del disco a ogni avvio.

- Una macchina che deve avviarsi senza nessuno presente può attivare l'[Accesso senza password](49-security.md#passwordless-login) dopo il primo avvio.
- Con `defer-provisioning`, al primo avvio la macchina si sblocca da sola per la configurazione, e la password scelta lì sblocca l'unità da quel momento in poi.
