# Installationer uden opsyn

Dette kapitel er for folk, der installerer Omarchy på mange maskiner eller virtuelle maskiner (VMs), og som ikke vil besvare installatørens spørgsmål hver gang. Hvis du installerer din egen computer, kan du springe det over.

Omarchy-ISO'en kan installere sig selv, uden at nogen sidder ved tastaturet. Du giver den svarene som nogle få filer på et lille ekstra drev. Hvis installatøren finder et ekstra drev med mærkaten `cidata`, der indeholder de filer, kopierer den dem derfra, springer hele opsætningsguiden over og genstarter af sig selv til det færdige system. Der findes ingen særlig ISO-build og intet ekstra menupunkt ved opstart: uden et sådant drev tilsluttet ændrer ingenting sig, og du får den normale guide.

Det gør Omarchy ideel som basisimage til engangsudviklingsmiljøer: opret en VM i Proxmox eller med Packer, start den, indtast diskadgangskoden, når den genstarter, og SSH ind. Mærkaten `cidata` er ikke Omarchys opfindelse. Det er den, som cloud-init, standardværktøjet til konfiguration af cloudmaskiner, bruger til sine `NoCloud`-drev, så alle de almindelige virtualiseringsværktøjer allerede ved, hvordan man tilslutter et sådant drev.

## Konfigurationsfilerne

Filerne er præcis det, som installatørens egen guide skriver, så den nemmeste måde at få et startsæt på er at køre én interaktiv installation (for eksempel i en VM) og kopiere det, den skrev til `/root`:

| Fil | Påkrævet | Formål |
|------|----------|---------|
| `user_configuration.json` | Ja | Disk, værtsnavn, tidszone, tastatur |
| `user_credentials.json` | Ja | Brugernavn og adgangskodehash samt diskkrypteringsadgangskoden |
| `authorized_keys` | Nej | SSH-offentlige nøgler, én pr. linje |
| `tailscale_authkey` | Nej | Tailscale-godkendelsesnøgle til at tilslutte dit tailnet (dit private Tailscale-netværk) ved første opstart |

Et par detaljer om at udfylde dem:

- Generer adgangskodehashen til `user_credentials.json` med `openssl passwd -6 "yourpassword"`.
- Diskkrypteringsadgangskoden skal stå på øverste niveau i `user_credentials.json` som `encryption_password`. Det er der, installatøren læser den, ikke fra blokken `disk_encryption` i `user_configuration.json`. Uden den stopper installationen, medmindre klargøringen er udskudt, før den rører ved en disk.
- Navn og e-mail til git-commits er ikke en del af installationen. Sæt dem, når maskinen er oppe at køre, for eksempel over SSH, med `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Fordi det indeholder diskadgangskoden, skal du behandle cidata-drevet som den hemmelighed, det er.

### Installation uden ejer endnu

Du kan også lægge en tom fil ved navn `defer-provisioning` i stedet for `user_credentials.json`. Det kører den samme [installation med klargøring til en anden ejer](02-getting-started.md), som du kan udløse interaktivt: maskinen installeres uden personlige oplysninger, og den, der starter den først, vælger sit tastatur og opretter sin bruger. Det er tilstanden til imaging-rigs, hvor drevet slet ikke bør indeholde nogens legitimationsoplysninger.

## SSH-adgang

Når `authorized_keys` er til stede, sætter installationen nøglerne op som brugerens `~/.ssh/authorized_keys`, aktiverer `sshd` (tjenesten, der accepterer SSH-logins) og åbner firewallen for den. En standardinstallation af Omarchy leveres med den tjeneste deaktiveret og porten lukket, så en maskine uden opsyn ellers ville være umulig at nå. Installationen tilføjer kun dine nøgler. Den løsner ingen af SSH-dæmonens øvrige godkendelsesindstillinger.

Når `tailscale_authkey` er til stede, tilslutter maskinen sig i stedet dit tailnet ved første opstart: Tailscale installeres fra ISO'ens medfølgende pakker, firewallen tillader tailnet-grænsefladen, og et baggrundsjob kører tilslutningen, så snart maskinen rent faktisk har netværk, og bliver ved med at prøve, indtil det lykkes. Brug en genanvendelig, forhåndsgodkendt nøgle, så ét drevimage kan betjene mange maskiner.

## Sådan bygger du cidata-drevet

Ethvert filsystem med den rigtige mærkat virker. En lille ISO er den nemme måde:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Tilslut den derefter til din VM sammen med Omarchy-ISO'en. Her er et komplet Proxmox-eksempel:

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

Opstartsrækkefølgen angiver med vilje disken først: den tomme disk falder igennem til ISO'en ved første opstart, og det installerede system starter fra disken fra da af og for altid.

## Diskadgangskoden ved opstart

Hver installation er krypteret, så installationer uden opsyn er ikke helt uden opsyn: nogen skal stadig indtaste diskadgangskoden ved hver opstart.

- En maskine, der skal starte, uden at nogen er til stede, kan slå [Log ind uden adgangskode](49-security.md#passwordless-login) til efter sin første opstart.
- Med `defer-provisioning` låser den første opstart sig selv op til opsætning, og adgangskoden, der vælges der, låser drevet op fra da af.
