# Installazioni non presidiate

L'ISO di Omarchy può installarsi da sola senza nessuno alla tastiera. Se il programma di installazione trova una seconda unità etichettata `cidata` con i suoi file di configurazione, li copia, salta completamente la procedura guidata di configurazione e si riavvia da solo nel sistema finito. Nessuna build ISO speciale, nessuna voce extra nel menu di avvio: senza un'unità del genere collegata, non cambia nulla e ottieni la normale procedura guidata.

Questo rende Omarchy ottima come immagine di base per ambienti di sviluppo usa e getta: crea una VM in Proxmox o con Packer, avviala, digita la password del disco una volta che si riavvia, entra via SSH. `cidata` è l'etichetta `NoCloud` di cloud-init, quindi tutti gli strumenti di virtualizzazione più comuni sanno già come collegare un'unità del genere.

## I file di configurazione

I file sono esattamente quelli che scrive la procedura guidata del programma di installazione, quindi il modo più semplice per ottenere un set di partenza è eseguire un'installazione interattiva (in una VM, ad esempio) e copiare ciò che ha scritto in `/root`:

| File | Obbligatorio | Scopo |
|------|----------|---------|
| `user_configuration.json` | Sì | Disco, hostname, fuso orario, tastiera |
| `user_credentials.json` | Sì | Nome utente e hash della password, e la passphrase LUKS |
| `authorized_keys` | No | Chiavi pubbliche SSH, una per riga |
| `tailscale_authkey` | No | Chiave di autenticazione Tailscale per unirsi alla tua tailnet al primo avvio |

Genera l'hash della password per `user_credentials.json` con `openssl passwd -6 "yourpassword"`.

Il nome e l'email per i commit git non fanno parte dell'installazione. Impostali una volta che la macchina è attiva, via SSH ad esempio, con `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Puoi anche inserire un file vuoto chiamato `defer-provisioning` al posto di `user_credentials.json`. In questo modo viene eseguita la stessa [installazione prepare-for-another-owner](02-getting-started.md) che puoi attivare in modo interattivo: la macchina si installa senza dettagli personali, e chi la avvia per primo sceglie la tastiera e crea il proprio utente. È la modalità per le postazioni di imaging, dove l'unità non dovrebbe contenere le credenziali di nessuno.

## Accesso SSH

Quando `authorized_keys` è presente, l'installazione configura le chiavi come `~/.ssh/authorized_keys` dell'utente, abilita `sshd` e apre il firewall per esso. (Un'installazione Omarchy standard viene fornita con openssh con il servizio disabilitato e la porta chiusa, quindi una macchina non presidiata sarebbe altrimenti irraggiungibile.) L'installazione aggiunge solo le tue chiavi: non allenta nessuna delle altre impostazioni di autenticazione del daemon SSH.

Quando `tailscale_authkey` è presente, la macchina si unisce invece alla tua tailnet al primo avvio: Tailscale viene installato dai pacchetti inclusi nell'ISO, il firewall consente l'interfaccia tailnet e un processo in background esegue l'adesione non appena la macchina ha effettivamente una rete, riprovando finché non riesce. Usa una chiave riutilizzabile e preautorizzata, così una sola immagine dell'unità può servire molte macchine.

## Creare l'unità cidata

Qualsiasi filesystem con l'etichetta giusta va bene. Una piccola ISO è il modo più semplice:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Poi collegala alla VM insieme all'ISO di Omarchy. Ecco un esempio completo per Proxmox:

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

L'ordine di avvio elenca volutamente il disco per primo: il disco vuoto passa all'ISO al primo avvio, e il sistema installato si avvia dal disco per sempre da lì in poi.

## Due avvertenze

Ogni installazione è crittografata, quindi le installazioni non presidiate non sono del tutto non presidiate: qualcuno deve comunque digitare la passphrase LUKS a ogni avvio. Una macchina che deve avviarsi senza nessuno presente può attivare l'[accesso senza password](48-security.md#passwordless-login) dopo il primo avvio. Con `defer-provisioning`, il primo avvio si sblocca da solo per la configurazione, e la password scelta lì sblocca l'unità da quel momento in poi.

La passphrase va al livello superiore di `user_credentials.json` come `encryption_password` — archinstall la legge lì, non dal blocco `disk_encryption` in `user_configuration.json` — quindi tratta l'unità cidata come il segreto che è. Senza la passphrase, a meno che il provisioning non sia differito, l'installazione si ferma prima di toccare un disco.
