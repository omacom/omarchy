# Installaties zonder toezicht

Dit hoofdstuk is voor mensen die Omarchy op veel machines of virtuele machines (VMs) installeren en niet telkens de vragen van het installatieprogramma willen beantwoorden. Als je je eigen computer installeert, kun je het overslaan.

De Omarchy ISO kan zichzelf installeren zonder dat er iemand achter het toetsenbord zit. Je geeft de antwoorden mee als een paar bestanden op een kleine tweede schijf. Als het installatieprogramma een tweede schijf vindt met het label `cidata` waarop die bestanden staan, kopieert het ze daarvan af, slaat het de installatiewizard volledig over en start het vanzelf opnieuw op in het voltooide systeem. Er is geen speciale ISO-build en geen extra item in het opstartmenu: is er geen dergelijke schijf aangesloten, dan verandert er niets en krijg je de normale wizard.

Daardoor is Omarchy uitstekend geschikt als basisimage voor wegwerpbare ontwikkelomgevingen: maak een VM aan in Proxmox of met Packer, start hem op, typ het schijfwachtwoord zodra hij opnieuw opstart en log in via SSH. Het label `cidata` is geen uitvinding van Omarchy. Het is het label dat cloud-init, de standaardtool voor het configureren van cloudmachines, gebruikt voor zijn `NoCloud`-schijven, dus alle gangbare virtualisatietools weten al hoe ze zo'n schijf moeten koppelen.

## De configuratiebestanden

De bestanden zijn precies wat de wizard van het installatieprogramma zelf schrijft, dus de makkelijkste manier om een startset te krijgen is één interactieve installatie uit te voeren (in een VM, bijvoorbeeld) en te kopiëren wat die naar `/root` heeft geschreven:

| Bestand | Vereist | Doel |
|------|----------|---------|
| `user_configuration.json` | Ja | Schijf, hostnaam, tijdzone, toetsenbord |
| `user_credentials.json` | Ja | Gebruikersnaam en wachtwoordhash, en het wachtwoord voor schijfversleuteling |
| `authorized_keys` | Nee | SSH-publieke sleutels, één per regel |
| `tailscale_authkey` | Nee | Tailscale-authenticatiesleutel om bij de eerste keer opstarten lid te worden van je tailnet (je privénetwerk van Tailscale) |

Een paar details over het invullen ervan:

- Genereer de wachtwoordhash voor `user_credentials.json` met `openssl passwd -6 "yourpassword"`.
- Het wachtwoord voor schijfversleuteling staat op het hoogste niveau van `user_credentials.json` als `encryption_password`. Daar leest het installatieprogramma het, niet uit het blok `disk_encryption` in `user_configuration.json`. Zonder dat wachtwoord stopt de installatie, tenzij de provisioning is uitgesteld, voordat ze een schijf aanraakt.
- De naam en het e-mailadres voor git-commits maken geen deel uit van de installatie. Stel ze in zodra de machine draait, bijvoorbeeld via SSH, met `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Omdat ze het schijfwachtwoord bevat, moet je de cidata-schijf behandelen als het geheim dat ze is.

### Installeren zonder nog een eigenaar

Je kunt in plaats van `user_credentials.json` ook een leeg bestand met de naam `defer-provisioning` neerzetten. Daarmee draai je dezelfde [installatie om voor te bereiden op een andere eigenaar](02-getting-started.md) die je ook interactief kunt starten: de machine wordt geïnstalleerd zonder persoonlijke gegevens, en wie hem als eerste opstart, kiest zijn toetsenbord en maakt zijn gebruiker aan. Dat is de modus voor imaging-rigs, waarbij de schijf helemaal niemands inloggegevens mag bevatten.

## SSH-toegang

Als `authorized_keys` aanwezig is, stelt de installatie de sleutels in als de `~/.ssh/authorized_keys` van de gebruiker, schakelt ze `sshd` in (de service die SSH-aanmeldingen accepteert) en opent ze de firewall daarvoor. Een standaardinstallatie van Omarchy wordt geleverd met die service uitgeschakeld en de poort gesloten, dus een machine zonder toezicht zou anders onbereikbaar zijn. De installatie voegt alleen je sleutels toe. Ze versoepelt geen van de andere authenticatie-instellingen van de SSH-daemon.

Als `tailscale_authkey` aanwezig is, wordt de machine in plaats daarvan bij de eerste keer opstarten lid van je tailnet: Tailscale wordt geïnstalleerd uit de meegeleverde pakketten van de ISO, de firewall staat de tailnet-interface toe, en een achtergrondtaak voert het lid worden uit zodra de machine daadwerkelijk netwerk heeft, en blijft het proberen tot het lukt. Gebruik een herbruikbare, vooraf geautoriseerde sleutel, zodat één schijfimage veel machines kan bedienen.

## De cidata-schijf bouwen

Elk bestandssysteem met het juiste label werkt. Een kleine ISO is de makkelijke manier:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Koppel hem vervolgens naast de Omarchy ISO aan de VM. Hier is een volledig Proxmox-voorbeeld:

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

De opstartvolgorde zet de schijf met opzet op de eerste plaats: de lege schijf valt bij de eerste keer opstarten door naar de ISO, en het geïnstalleerde systeem start daarna altijd vanaf schijf op.

## Het schijfwachtwoord bij het opstarten

Elke installatie is versleuteld, dus installaties zonder toezicht zijn niet volledig zonder toezicht: er moet nog steeds iemand het schijfwachtwoord typen bij elke keer opstarten.

- Een machine die moet opstarten zonder dat er iemand bij is, kan na de eerste keer opstarten [Inloggen zonder wachtwoord](49-security.md#passwordless-login) inschakelen.
- Met `defer-provisioning` ontgrendelt de eerste keer opstarten zichzelf voor de configuratie, en het daar gekozen wachtwoord ontgrendelt de schijf vanaf dan.
