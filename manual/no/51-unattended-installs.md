# Ubetjente installasjoner

Omarchy-ISO-en kan installere seg selv uten at noen sitter ved tastaturet. Hvis installasjonsprogrammet finner en ekstra stasjon merket `cidata` med konfigurasjonsfilene sine, kopierer det dem over, hopper over oppsettsveiviseren fullstendig og starter på nytt rett inn i det ferdige systemet på egen hånd. Ingen spesiell ISO-bygging, ingen ekstra oppføring i oppstartsmenyen — uten en slik stasjon tilkoblet endres ingenting, og du får den vanlige veiviseren.

Dette gjør Omarchy ypperlig som grunnbilde for engangsmiljøer for utvikling: opprett en VM i Proxmox eller med Packer, start den, skriv inn diskpassordet når den starter på nytt, og SSH inn. `cidata` er cloud-init-etiketten `NoCloud`, så alle de vanlige virtualiseringsverktøyene vet allerede hvordan de skal koble til en slik stasjon.

## Konfigurasjonsfilene

Filene er nøyaktig det installasjonsprogrammets egen veiviser skriver, så den enkleste måten å få et startsett på er å kjøre én interaktiv installasjon (i en VM, for eksempel) og kopiere det den skrev til `/root`:

| Fil | Påkrevd | Formål |
|------|----------|---------|
| `user_configuration.json` | Ja | Disk, vertsnavn, tidssone, tastatur |
| `user_credentials.json` | Ja | Brukernavn og passordhash, og LUKS-passfrasen |
| `authorized_keys` | Nei | Offentlige SSH-nøkler, én per linje |
| `tailscale_authkey` | Nei | Tailscale-autentiseringsnøkkel for å bli med i tailnet-et ditt ved første oppstart |

Generer passordhashen for `user_credentials.json` med `openssl passwd -6 "yourpassword"`.

Navnet og e-postadressen for git-commits er ikke en del av installasjonen. Angi dem når maskinen er oppe, over SSH for eksempel, med `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Du kan også legge inn en tom fil med navnet `defer-provisioning` i stedet for `user_credentials.json`. Det kjører den samme [installasjonen for klargjøring til en annen eier](02-getting-started.md) som du kan utløse interaktivt: maskinen installeres uten personlige opplysninger, og den som starter den først, velger tastaturet sitt og oppretter brukeren sin. Det er modusen for avbildningsrigger, der stasjonen ikke skal bære noens legitimasjon i det hele tatt.

## SSH-tilgang

Når `authorized_keys` er til stede, setter installasjonen opp nøklene som brukerens `~/.ssh/authorized_keys`, aktiverer `sshd` og åpner brannmuren for den. (En standard Omarchy-installasjon leveres med openssh med tjenesten deaktivert og porten lukket, så en ubetjent maskin ellers ville vært utilgjengelig.) Installasjonen legger bare til nøklene dine — den løsner ikke på noen av de andre autentiseringsinnstillingene til SSH-daemonen.

Når `tailscale_authkey` er til stede, blir maskinen i stedet med i tailnet-et ditt ved første oppstart: Tailscale installeres fra ISO-ens medfølgende pakker, brannmuren tillater tailnet-grensesnittet, og en bakgrunnsjobb kjører tilkoblingen så snart maskinen faktisk har nettverk, og prøver på nytt til den lykkes. Bruk en gjenbrukbar, forhåndsautorisert nøkkel, slik at ett stasjonsbilde kan betjene mange maskiner.

## Bygge cidata-stasjonen

Ethvert filsystem med riktig etikett fungerer. En liten ISO er den enkle måten:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Deretter kobler du den til VM-en sammen med Omarchy-ISO-en. Her er et fullstendig Proxmox-eksempel:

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

Oppstartsrekkefølgen lister disken først med vilje: den tomme disken faller gjennom til ISO-en ved første oppstart, og det installerte systemet starter fra disk for alltid etterpå.

## To forbehold

Hver installasjon er kryptert, så ubetjente installasjoner er ikke helt ubetjente — noen må fortsatt skrive inn LUKS-passfrasen ved hver oppstart. En maskin som må starte uten at noen er der, kan slå på [Passordfri pålogging](48-security.md#passwordless-login) etter første oppstart. Med `defer-provisioning` låser første oppstart seg selv opp for oppsett, og passordet som velges der, låser opp stasjonen fra da av.

Passfrasen legges på øverste nivå i `user_credentials.json` som `encryption_password` — archinstall leser den der, ikke fra `disk_encryption`-blokken i `user_configuration.json` — så behandle cidata-stasjonen som den hemmeligheten den er. Uten passfrasen stopper installasjonen før den rører en disk, med mindre klargjøringen er utsatt.
