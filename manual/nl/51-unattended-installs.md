# Installaties zonder toezicht

De Omarchy ISO kan zichzelf installeren zonder dat er iemand achter het toetsenbord zit. Als het installatieprogramma een tweede schijf vindt met het label `cidata` en daarop configuratiebestanden, kopieert het die eraf, slaat het de installatiewizard volledig over en start het uit zichzelf opnieuw op in het voltooide systeem. Geen speciale ISO-build, geen extra item in het opstartmenu — zonder zo'n schijf erbij verandert er niets en krijg je de normale wizard.

Hierdoor is Omarchy uitstekend geschikt als basisimage voor wegwerpbare ontwikkelomgevingen: maak een VM in Proxmox of met Packer, start hem op, typ één keer het schijfwachtwoord zodra hij opnieuw opstart, en log in via SSH. `cidata` is het `NoCloud`-label van cloud-init, dus alle gangbare virtualisatietools weten al hoe ze zo'n schijf moeten koppelen.

## De configuratiebestanden

De bestanden zijn precies wat de wizard van het installatieprogramma zelf schrijft, dus de makkelijkste manier om een startset te krijgen is één interactieve installatie uit te voeren (bijvoorbeeld in een VM) en te kopiëren wat die naar `/root` heeft geschreven:

| Bestand | Vereist | Doel |
|------|----------|---------|
| `user_configuration.json` | Ja | Schijf, hostnaam, tijdzone, toetsenbord |
| `user_credentials.json` | Ja | Gebruikersnaam en wachtwoordhash, en de LUKS-wachtzin |
| `authorized_keys` | Nee | Publieke SSH-sleutels, één per regel |
| `tailscale_authkey` | Nee | Tailscale-authenticatiesleutel om bij de eerste start lid te worden van je tailnet |

Genereer de wachtwoordhash voor `user_credentials.json` met `openssl passwd -6 "yourpassword"`.

De naam en het e-mailadres voor git-commits maken geen deel uit van de installatie. Stel ze in zodra de machine draait, bijvoorbeeld via SSH, met `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Je kunt ook een leeg bestand met de naam `defer-provisioning` neerzetten in plaats van `user_credentials.json`. Dat voert dezelfde [installatie ter voorbereiding op een andere eigenaar](02-getting-started.md) uit die je interactief kunt starten: de machine wordt geïnstalleerd zonder persoonlijke gegevens, en wie hem als eerste opstart, kiest zijn toetsenbord en maakt zijn gebruiker aan. Dat is de modus voor imaging-rigs, waarbij de schijf helemaal niemands inloggegevens zou moeten bevatten.

## Toegang via SSH

Wanneer `authorized_keys` aanwezig is, stelt de installatie de sleutels in als `~/.ssh/authorized_keys` van de gebruiker, schakelt ze `sshd` in en opent ze de firewall ervoor. (Een standaardinstallatie van Omarchy wordt geleverd met openssh met de service uitgeschakeld en de poort gesloten, zodat een machine zonder toezicht anders onbereikbaar zou zijn.) De installatie voegt alleen je sleutels toe — ze versoepelt geen van de andere authenticatie-instellingen van de SSH-daemon.

Wanneer `tailscale_authkey` aanwezig is, wordt de machine bij de eerste start in plaats daarvan lid van je tailnet: Tailscale wordt geïnstalleerd vanaf de meegeleverde pakketten op de ISO, de firewall staat de tailnet-interface toe, en een achtergrondtaak voert de aanmelding uit zodra de machine daadwerkelijk netwerk heeft, en blijft het proberen tot het lukt. Gebruik een herbruikbare, vooraf geautoriseerde sleutel, zodat één schijfimage veel machines kan bedienen.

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

De opstartvolgorde zet de schijf met opzet op de eerste plaats: de lege schijf valt bij de eerste start door naar de ISO, en het geïnstalleerde systeem start daarna voor altijd vanaf de schijf.

## Twee kanttekeningen

Elke installatie is versleuteld, dus installaties zonder toezicht zijn niet volledig zonder toezicht — er moet nog steeds iemand de LUKS-wachtzin typen bij elke start. Een machine die moet opstarten zonder dat er iemand bij is, kan na de eerste start [Wachtwoordloos inloggen](48-security.md#passwordless-login) inschakelen. Met `defer-provisioning` ontgrendelt de eerste start zichzelf voor de installatie, en het daar gekozen wachtwoord ontgrendelt de schijf vanaf dat moment.

De wachtzin staat op het hoogste niveau van `user_credentials.json` als `encryption_password` — archinstall leest hem daar, niet uit het `disk_encryption`-blok in `user_configuration.json` — dus behandel de cidata-schijf als het geheim dat hij is. Zonder de wachtzin stopt de installatie, tenzij de provisioning is uitgesteld, voordat ze een schijf aanraakt.
