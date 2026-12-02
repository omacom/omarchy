# Instalacije bez nadzora

Omarchy ISO može se instalirati sam, bez ikoga za tipkovnicom. Ako instalacijski program pronađe drugi pogon s oznakom `cidata` koji sadrži njegove konfiguracijske datoteke, kopirat će ih, u potpunosti preskočiti čarobnjak za postavljanje i sam se ponovno pokrenuti u gotov sustav. Nema posebnog ISO izdanja, nema dodatnog unosa u izborniku za pokretanje — ako takav pogon nije priključen, ništa se ne mijenja i dobivate uobičajeni čarobnjak.

Zbog toga je Omarchy odličan kao osnovna slika za jednokratna razvojna okruženja: stvorite VM u Proxmoxu ili pomoću Packera, pokrenite ga, upišite lozinku diska nakon što se ponovno pokrene i prijavite se putem SSH-a. `cidata` je oznaka cloud-init `NoCloud`, pa svi uobičajeni alati za virtualizaciju već znaju kako priključiti takav pogon.

## Konfiguracijske datoteke

Datoteke su točno ono što zapisuje sam čarobnjak instalacijskog programa, pa je početni skup najlakše dobiti tako da jednom obavite interaktivnu instalaciju (u VM-u, recimo) i kopirate ono što je zapisao u `/root`:

| Datoteka | Obavezno | Svrha |
|------|----------|---------|
| `user_configuration.json` | Da | Disk, naziv računala, vremenska zona, tipkovnica |
| `user_credentials.json` | Da | Korisničko ime i hash lozinke te LUKS pristupna fraza |
| `authorized_keys` | Ne | SSH javni ključevi, jedan po retku |
| `tailscale_authkey` | Ne | Tailscale autentikacijski ključ za pridruživanje vašem tailnetu pri prvom pokretanju |

Generirajte hash lozinke za `user_credentials.json` pomoću `openssl passwd -6 "yourpassword"`.

Ime i adresa e-pošte za git commitove nisu dio instalacije. Postavite ih nakon što se računalo pokrene, primjerice putem SSH-a, pomoću `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Možete i ubaciti praznu datoteku pod nazivom `defer-provisioning` umjesto `user_credentials.json`. Time se pokreće ista [instalacija s pripremom za drugog vlasnika](02-getting-started.md) koju možete pokrenuti interaktivno: računalo se instalira bez osobnih podataka, a tko ga prvi pokrene, odabire svoju tipkovnicu i stvara svog korisnika. To je način rada za opremu za izradu slika sustava, gdje pogon uopće ne bi smio sadržavati ničije vjerodajnice.

## SSH pristup

Kada je prisutna datoteka `authorized_keys`, instalacija postavlja ključeve kao korisnikovu datoteku `~/.ssh/authorized_keys`, omogućuje `sshd` i otvara vatrozid za njega. (Standardna instalacija Omarchyja isporučuje openssh s onemogućenom uslugom i zatvorenim portom, pa bi računalo bez nadzora inače bilo nedostupno.) Instalacija samo dodaje vaše ključeve — ne ublažava nijednu drugu postavku provjere autentičnosti SSH demona.

Kada je prisutna datoteka `tailscale_authkey`, računalo se umjesto toga pri prvom pokretanju pridružuje vašem tailnetu: Tailscale se instalira iz paketa priloženih ISO-u, vatrozid dopušta sučelje tailneta, a pozadinski posao pokreće pridruživanje čim računalo doista dobije mrežu i ponavlja pokušaje dok ne uspije. Upotrijebite višekratni, unaprijed autorizirani ključ kako bi jedna slika pogona mogla poslužiti mnogim računalima.

## Izrada cidata pogona

Radi bilo koji datotečni sustav s pravom oznakom. Mali ISO je jednostavan način:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Zatim ga priključite VM-u uz Omarchy ISO. Evo potpunog primjera za Proxmox:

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

Redoslijed pokretanja namjerno navodi disk na prvom mjestu: prazan disk pri prvom pokretanju prelazi na ISO, a instalirani sustav od tada se uvijek pokreće s diska.

## Dva upozorenja

Svaka instalacija je šifrirana, pa instalacije bez nadzora nisu potpuno bez nadzora — netko i dalje mora upisati LUKS pristupnu frazu pri svakom pokretanju. Računalo koje se mora pokrenuti bez ikoga prisutnog može nakon prvog pokretanja uključiti [Prijava bez lozinke](48-security.md#passwordless-login). S `defer-provisioning` prvo pokretanje samo se otključava radi postavljanja, a lozinka odabrana ondje od tada otključava pogon.

Pristupna fraza nalazi se na najvišoj razini datoteke `user_credentials.json` kao `encryption_password` — archinstall je čita ondje, a ne iz bloka `disk_encryption` u datoteci `user_configuration.json` — pa cidata pogon tretirajte kao tajnu, što i jest. Bez pristupne fraze, osim ako dodjela nije odgođena, instalacija se zaustavlja prije nego što dotakne disk.
