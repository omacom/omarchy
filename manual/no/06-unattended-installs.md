# Ubetjente installasjoner

Dette kapittelet er for folk som installerer Omarchy på mange maskiner eller virtuelle maskiner (VMs) og ikke vil svare på spørsmålene fra installasjonsprogrammet hver gang. Hvis du installerer på din egen datamaskin, kan du hoppe over det.

Omarchy-ISO-en kan installere seg selv uten noen ved tastaturet. Du gir den svarene i form av noen få filer på en liten disk nummer to. Hvis installasjonsprogrammet finner en disk nummer to med etiketten `cidata` som inneholder disse filene, kopierer det dem av, hopper helt over oppsettsveiviseren og starter på nytt inn i det ferdige systemet helt av seg selv. Det finnes ingen spesiell ISO-bygg og ingen ekstra oppføring i oppstartsmenyen: uten en slik disk tilkoblet endres ingenting, og du får den vanlige veiviseren.

Dette gjør Omarchy ypperlig som basebilde for kjør-og-kast-utviklingsmiljøer: opprett en VM i Proxmox eller med Packer, start den opp, skriv inn diskpassordet når den starter på nytt, og logg inn via SSH. Etiketten `cidata` er ikke Omarchys oppfinnelse. Det er etiketten cloud-init, standardverktøyet for å konfigurere skymaskiner, bruker for sine `NoCloud`-disker, så alle de vanlige virtualiseringsverktøyene vet allerede hvordan en slik disk skal kobles til.

## Konfigurasjonsfilene

Filene er nøyaktig det installasjonsprogrammets egen veiviser skriver, så den enkleste måten å få tak i et startsett på er å kjøre én interaktiv installasjon (i en VM, for eksempel) og kopiere det den skrev, til `/root`:

| Fil | Påkrevd | Formål |
|------|----------|---------|
| `user_configuration.json` | Ja | Disk, vertsnavn, tidssone, tastatur |
| `user_credentials.json` | Ja | Brukernavn og passord-hash, og passordet for diskkryptering |
| `authorized_keys` | Nei | Offentlige SSH-nøkler, én per linje |
| `tailscale_authkey` | Nei | Tailscale-godkjenningsnøkkel for å bli med i tailnet-et ditt (det private Tailscale-nettverket ditt) ved første oppstart |

Noen detaljer om hvordan de fylles ut:

- Generer passord-hashen for `user_credentials.json` med `openssl passwd -6 "yourpassword"`.
- Passordet for diskkryptering ligger på øverste nivå i `user_credentials.json` som `encryption_password`. Det er der installasjonsprogrammet leser det fra, ikke fra `disk_encryption`-blokken i `user_configuration.json`. Uten det stopper installasjonen før den rører en disk, med mindre klargjøringen er utsatt.
- Navn og e-postadresse for git-commits er ikke en del av installasjonen. Sett dem når maskinen er oppe, for eksempel over SSH, med `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Fordi den inneholder diskpassordet, skal du behandle cidata-disken som den hemmeligheten den er.

### Installasjon uten eier ennå

Du kan også legge inn en tom fil med navnet `defer-provisioning` i stedet for `user_credentials.json`. Det kjører den samme [installasjonen for klargjøring til en annen eier](02-getting-started.md) som du kan starte interaktivt: maskinen installeres uten personlige opplysninger, og den som starter den først, velger tastaturet sitt og oppretter brukeren sin. Det er modusen for avbildningsrigger, der disken ikke skal bære noens påloggingsopplysninger i det hele tatt.

## SSH-tilgang

Når `authorized_keys` finnes, setter installasjonen nøklene opp som brukerens `~/.ssh/authorized_keys`, aktiverer `sshd` (tjenesten som tar imot SSH-pålogginger) og åpner brannmuren for den. En standard Omarchy-installasjon leveres med den tjenesten deaktivert og porten lukket, så en ubetjent maskin ellers ville vært utilgjengelig. Installasjonen legger bare til nøklene dine. Den løsner ikke på noen av de andre autentiseringsinnstillingene til SSH-daemonen.

Når `tailscale_authkey` finnes, blir maskinen i stedet med i tailnet-et ditt ved første oppstart: Tailscale installeres fra ISO-ens medfølgende pakker, brannmuren tillater tailnet-grensesnittet, og en bakgrunnsjobb kjører tilmeldingen så snart maskinen faktisk har nettverk, og prøver på nytt til den lykkes. Bruk en gjenbrukbar, forhåndsgodkjent nøkkel, så ett diskbilde kan betjene mange maskiner.

## Å bygge cidata-disken

Ethvert filsystem med riktig etikett fungerer. En liten ISO er den enkle måten:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Koble den deretter til VM-en sammen med Omarchy-ISO-en. Her er et komplett Proxmox-eksempel:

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

Oppstartsrekkefølgen har disken først med vilje: den tomme disken faller gjennom til ISO-en ved første oppstart, og det installerte systemet starter fra disk hver gang etter det.

## Diskpassordet ved oppstart

Alle installasjoner er kryptert, så ubetjente installasjoner er ikke helt ubetjente: noen må fortsatt skrive inn diskpassordet ved hver oppstart.

- En maskin som må starte opp uten noen til stede, kan slå på [Passordløs pålogging](49-security.md#passwordless-login) etter første oppstart.
- Med `defer-provisioning` låser første oppstart seg selv opp for oppsett, og passordet som velges der, låser opp disken fra da av.
