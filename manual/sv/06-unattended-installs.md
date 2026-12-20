# Obemannade installationer

Det här kapitlet är för personer som installerar Omarchy på många maskiner eller virtuella maskiner (VMs) och inte vill svara på installationsprogrammets frågor varje gång. Om du installerar din egen dator kan du hoppa över det.

Omarchy-ISO:n kan installera sig själv utan någon vid tangentbordet. Du ger den dess svar som några filer på en liten andra enhet. Om installationsprogrammet hittar en andra enhet med etiketten `cidata` som innehåller de filerna kopierar det dem, hoppar helt över installationsguiden och startar på egen hand om till det färdiga systemet. Det finns inget speciellt ISO-bygge och ingen extra post i startmenyn: utan en sådan enhet ansluten ändras ingenting och du får den vanliga guiden.

Det gör Omarchy utmärkt som basavbildning för tillfälliga utvecklingsmiljöer: skapa en VM i Proxmox eller med Packer, starta den, skriv in disklösenordet när den startar om, anslut via SSH. Etiketten `cidata` är inte Omarchys påhitt. Det är den som cloud-init, standardverktyget för att konfigurera molnmaskiner, använder för sina `NoCloud`-enheter, så alla vanliga virtualiseringsverktyg vet redan hur man ansluter en sådan enhet.

## Konfigurationsfilerna

Filerna är exakt det som installationsprogrammets egen guide skriver, så det enklaste sättet att få en startuppsättning är att köra en interaktiv installation (i en VM, till exempel) och kopiera det den skrev till `/root`:

| Fil | Obligatorisk | Syfte |
|------|----------|---------|
| `user_configuration.json` | Ja | Disk, värdnamn, tidszon, tangentbord |
| `user_credentials.json` | Ja | Användarnamn och lösenordshash, och lösenordet för diskkryptering |
| `authorized_keys` | Nej | Offentliga SSH-nycklar, en per rad |
| `tailscale_authkey` | Nej | Tailscale-autentiseringsnyckel för att ansluta till ditt tailnet (ditt privata Tailscale-nätverk) vid första start |

Några detaljer att tänka på när du fyller i dem:

- Generera lösenordshashen för `user_credentials.json` med `openssl passwd -6 "yourpassword"`.
- Diskkrypteringslösenordet placeras på översta nivån i `user_credentials.json` som `encryption_password`. Det är där installationsprogrammet läser det, inte från blocket `disk_encryption` i `user_configuration.json`. Utan det stannar installationen innan den rör vid en disk, såvida inte provisioneringen har skjutits upp.
- Namnet och e-postadressen för git-commits ingår inte i installationen. Ställ in dem när maskinen är igång, till exempel över SSH, med `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Eftersom den innehåller disklösenordet ska du behandla cidata-enheten som den hemlighet den är.

### Installation utan ägare ännu

Du kan också lägga in en tom fil med namnet `defer-provisioning` i stället för `user_credentials.json`. Det kör samma [installation som förbereder för en annan ägare](02-getting-started.md) som du kan starta interaktivt: maskinen installeras utan personuppgifter, och den som startar den först väljer sitt tangentbord och skapar sin användare. Det är läget för avbildningsriggar, där enheten inte ska innehålla någons inloggningsuppgifter alls.

## SSH-åtkomst

När `authorized_keys` finns ställer installationen in nycklarna som användarens `~/.ssh/authorized_keys`, aktiverar `sshd` (tjänsten som tar emot SSH-inloggningar) och öppnar brandväggen för den. En standardinstallation av Omarchy levereras med den tjänsten inaktiverad och porten stängd, så en obemannad maskin skulle annars vara oåtkomlig. Installationen lägger bara till dina nycklar. Den lättar inte på några av SSH-daemonens andra autentiseringsinställningar.

När `tailscale_authkey` finns ansluter maskinen i stället till ditt tailnet vid första start: Tailscale installeras från ISO:ns medföljande paket, brandväggen tillåter tailnet-gränssnittet, och ett bakgrundsjobb kör anslutningen så snart maskinen faktiskt har nätverk, och försöker igen tills den lyckas. Använd en återanvändbar, förhandsgodkänd nyckel så att en enhetsavbildning kan betjäna många maskiner.

## Bygga cidata-enheten

Varje filsystem med rätt etikett fungerar. En liten ISO är det enkla sättet:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Anslut den sedan till din VM tillsammans med Omarchy-ISO:n. Här är ett komplett Proxmox-exempel:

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

Startordningen listar disken först med avsikt: den tomma disken faller vidare till ISO:n vid första starten, och det installerade systemet startar från disk för alltid därefter.

## Disklösenordet vid start

Varje installation är krypterad, så obemannade installationer är inte helt obemannade: någon måste fortfarande skriva in disklösenordet vid varje start.

- En maskin som måste starta utan någon på plats kan aktivera [Lösenordslös inloggning](49-security.md#passwordless-login) efter sin första start.
- Med `defer-provisioning` låser den första starten upp sig själv för konfiguration, och lösenordet som väljs där låser upp enheten från och med då.
