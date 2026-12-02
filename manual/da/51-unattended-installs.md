# Installationer uden opsyn

Omarchy ISO'en kan installere sig selv uden nogen ved tastaturet. Hvis installationsprogrammet finder et ekstra drev med mærkatet `cidata`, som indeholder dets konfigurationsfiler, kopierer det dem derfra, springer opsætningsguiden helt over og genstarter af sig selv til det færdige system. Ingen særlig ISO-bygning, ingen ekstra post i opstartsmenuen — uden et sådant drev tilsluttet ændrer intet sig, og du får den normale guide.

Det gør Omarchy oplagt som basisimage til midlertidige udviklingsmiljøer: opret en VM i Proxmox eller med Packer, start den, indtast diskadgangskoden, når den genstarter, og log ind via SSH. `cidata` er cloud-inits `NoCloud`-mærkat, så alle de almindelige virtualiseringsværktøjer ved allerede, hvordan man tilslutter et sådant drev.

## Konfigurationsfilerne

Filerne er præcis dem, installationsprogrammets egen guide skriver, så den nemmeste måde at få et startsæt på er at køre én interaktiv installation (f.eks. i en VM) og kopiere det, den skrev, til `/root`:

| Fil | Påkrævet | Formål |
|------|----------|---------|
| `user_configuration.json` | Ja | Disk, værtsnavn, tidszone, tastatur |
| `user_credentials.json` | Ja | Brugernavn og hash af adgangskode samt LUKS-adgangsfrasen |
| `authorized_keys` | Nej | Offentlige SSH-nøgler, én pr. linje |
| `tailscale_authkey` | Nej | Tailscale-godkendelsesnøgle til at tilslutte dit tailnet ved første opstart |

Generer hashen af adgangskoden til `user_credentials.json` med `openssl passwd -6 "yourpassword"`.

Navn og e-mail til git-commits er ikke en del af installationen. Indstil dem, når maskinen er oppe at køre, f.eks. via SSH, med `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Du kan også lægge en tom fil ved navn `defer-provisioning` ind i stedet for `user_credentials.json`. Det kører den samme [installation med klargøring til en anden ejer](02-getting-started.md), som du kan udløse interaktivt: maskinen installeres uden personlige oplysninger, og den, der starter den først, vælger sit tastatur og opretter sin bruger. Det er den tilstand, der skal bruges til kloningsmaskiner, hvor drevet slet ikke bør indeholde nogens legitimationsoplysninger.

## SSH-adgang

Når `authorized_keys` er til stede, opsætter installationen nøglerne som brugerens `~/.ssh/authorized_keys`, aktiverer `sshd` og åbner firewallen for den. (En almindelig Omarchy-installation leveres med openssh med tjenesten deaktiveret og porten lukket, så en maskine uden opsyn ellers ville være umulig at nå.) Installationen tilføjer kun dine nøgler — den lempeliggør ingen af SSH-daemonens øvrige godkendelsesindstillinger.

Når `tailscale_authkey` er til stede, tilslutter maskinen sig i stedet dit tailnet ved første opstart: Tailscale installeres fra ISO'ens medfølgende pakker, firewallen tillader tailnet-grænsefladen, og et baggrundsjob kører tilslutningen, så snart maskinen rent faktisk har netværk, og bliver ved med at prøve, indtil det lykkes. Brug en genanvendelig, forhåndsgodkendt nøgle, så ét drevimage kan betjene mange maskiner.

## Sådan bygger du cidata-drevet

Ethvert filsystem med det rigtige mærkat virker. En lille ISO er den nemme vej:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Tilslut den derefter til VM'en ved siden af Omarchy ISO'en. Her er et komplet Proxmox-eksempel:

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

Opstartsrækkefølgen angiver med vilje disken først: den tomme disk falder videre til ISO'en ved første opstart, og det installerede system starter fra disken fra da af.

## To forbehold

Alle installationer er krypterede, så installationer uden opsyn er ikke helt uden opsyn — nogen skal stadig indtaste LUKS-adgangsfrasen ved hver opstart. En maskine, der skal starte, uden at nogen er til stede, kan slå [Adgangskodefri login](48-security.md#passwordless-login) til efter sin første opstart. Med `defer-provisioning` låser den første opstart sig selv op til opsætning, og den adgangskode, der vælges der, låser drevet op fra da af.

Adgangsfrasen placeres på øverste niveau i `user_credentials.json` som `encryption_password` — archinstall læser den der, ikke fra `disk_encryption`-blokken i `user_configuration.json` — så behandl cidata-drevet som den hemmelighed, det er. Uden adgangsfrasen stopper installationen, før den rører en disk, medmindre klargøringen er udskudt.
