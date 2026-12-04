# Obemannade installationer

Omarchy-ISO:n kan installera sig själv utan att någon sitter vid tangentbordet. Om installationsprogrammet hittar en andra enhet med etiketten `cidata` som innehåller dess konfigurationsfiler kopierar det över dem, hoppar helt över installationsguiden och startar om till det färdiga systemet på egen hand. Ingen särskild ISO-version, ingen extra post i startmenyn — utan en sådan enhet ansluten ändras ingenting och du får den vanliga guiden.

Det gör Omarchy utmärkt som basavbildning för tillfälliga utvecklingsmiljöer: skapa en VM i Proxmox eller med Packer, starta den, skriv in disklösenordet när den startar om, logga in via SSH. `cidata` är cloud-inits `NoCloud`-etikett, så alla vanliga virtualiseringsverktyg vet redan hur man ansluter en sådan enhet.

## Konfigurationsfilerna

Filerna är exakt det som installationsprogrammets egen guide skriver, så det enklaste sättet att få en första uppsättning är att köra en interaktiv installation (i en VM, till exempel) och kopiera det den skrev till `/root`:

| Fil | Obligatorisk | Syfte |
|------|----------|---------|
| `user_configuration.json` | Ja | Disk, värdnamn, tidszon, tangentbord |
| `user_credentials.json` | Ja | Användarnamn och lösenordshash, samt LUKS-lösenfrasen |
| `authorized_keys` | Nej | Offentliga SSH-nycklar, en per rad |
| `tailscale_authkey` | Nej | Tailscale-autentiseringsnyckel för att gå med i ditt tailnet vid första start |

Generera lösenordshashen för `user_credentials.json` med `openssl passwd -6 "yourpassword"`.

Namnet och e-postadressen för git-commits ingår inte i installationen. Ställ in dem när maskinen är igång, över SSH till exempel, med `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Du kan också lägga in en tom fil med namnet `defer-provisioning` i stället för `user_credentials.json`. Det kör samma [installation med förberedelse för en annan ägare](02-getting-started.md) som du kan starta interaktivt: maskinen installeras utan några personuppgifter, och den som startar den först väljer sitt tangentbord och skapar sin användare. Det är läget för avbildningsriggar, där enheten inte ska innehålla någons inloggningsuppgifter överhuvudtaget.

## SSH-åtkomst

När `authorized_keys` finns på plats konfigurerar installationen nycklarna som användarens `~/.ssh/authorized_keys`, aktiverar `sshd` och öppnar brandväggen för den. (En vanlig Omarchy-installation levereras med openssh där tjänsten är inaktiverad och porten stängd, så en obemannad maskin skulle annars vara onåbar.) Installationen lägger bara till dina nycklar — den lättar inte på några av SSH-daemonens övriga autentiseringsinställningar.

När `tailscale_authkey` finns på plats ansluter maskinen i stället till ditt tailnet vid första starten: Tailscale installeras från ISO:ns medföljande paket, brandväggen tillåter tailnet-gränssnittet, och ett bakgrundsjobb kör anslutningen så snart maskinen faktiskt har nätverk och försöker igen tills det lyckas. Använd en återanvändbar, förhandsgodkänd nyckel så att en enda enhetsavbildning kan betjäna många maskiner.

## Bygga cidata-enheten

Alla filsystem med rätt etikett fungerar. En liten ISO är det enkla sättet:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Anslut den sedan till VM:en tillsammans med Omarchy-ISO:n. Här är ett komplett Proxmox-exempel:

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

Startordningen listar disken först med flit: den tomma disken faller igenom till ISO:n vid första starten, och det installerade systemet startar från disken för all framtid därefter.

## Två förbehåll

Varje installation är krypterad, så obemannade installationer är inte helt obemannade — någon måste fortfarande skriva in LUKS-lösenfrasen vid varje start. En maskin som måste starta utan att någon är där kan slå på [Lösenordslös inloggning](48-security.md#passwordless-login) efter sin första start. Med `defer-provisioning` låser den första starten upp sig själv för konfiguration, och lösenordet som väljs där låser upp enheten från och med då.

Lösenfrasen läggs på den översta nivån i `user_credentials.json` som `encryption_password` — archinstall läser den där, inte från `disk_encryption`-blocket i `user_configuration.json` — så behandla cidata-enheten som den hemlighet den är. Utan lösenfrasen, såvida inte provisioneringen skjuts upp, stannar installationen innan den rör en disk.
