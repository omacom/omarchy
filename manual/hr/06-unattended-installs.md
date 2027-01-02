# Instalacije bez nadzora

Ovo je poglavlje za ljude koji instaliraju Omarchy na mnogo strojeva ili virtualnih strojeva (VM) i ne žele svaki put odgovarati na pitanja instalacijskog programa. Ako instalirate svoje vlastito računalo, možete ga preskočiti.

Omarchy ISO može se instalirati sam, bez ikoga za tipkovnicom. Odgovore mu dajete kao nekoliko datoteka na malom drugom pogonu. Ako instalacijski program pronađe drugi pogon s oznakom `cidata` na kojem se nalaze te datoteke, kopirat će ih, u potpunosti preskočiti čarobnjak za postavljanje i sam se ponovno pokrenuti u gotov sustav. Nema posebne ISO izgradnje ni dodatne stavke u izborniku za pokretanje: bez priključenog takvog pogona ništa se ne mijenja i dobivate uobičajeni čarobnjak.

Zbog toga je Omarchy odličan kao osnovna slika za jednokratna razvojna okruženja: stvorite VM u Proxmoxu ili pomoću Packera, pokrenite ga, upišite lozinku diska nakon što se ponovno pokrene, prijavite se putem SSH-a. Oznaka `cidata` nije Omarchyjev izum. To je ona koju cloud-init, standardni alat za konfiguriranje strojeva u oblaku, koristi za svoje `NoCloud` pogone, pa svi uobičajeni alati za virtualizaciju već znaju kako priključiti takav pogon.

## Konfiguracijske datoteke

Datoteke su točno ono što zapisuje sam čarobnjak instalacijskog programa, pa je najlakši način da dobijete početni skup taj da jednom izvedete interaktivnu instalaciju (recimo u VM-u) i kopirate ono što je zapisao u `/root`:

| Datoteka | Obavezno | Namjena |
|------|----------|---------|
| `user_configuration.json` | Da | Disk, naziv računala, vremenska zona, tipkovnica |
| `user_credentials.json` | Da | Korisničko ime i hash lozinke te lozinka za šifriranje diska |
| `authorized_keys` | Ne | SSH javni ključevi, jedan po retku |
| `tailscale_authkey` | Ne | Tailscale auth key za pridruživanje vašem tailnetu (vašoj privatnoj Tailscale mreži) pri prvom pokretanju |

Nekoliko pojedinosti o njihovu ispunjavanju:

- Hash lozinke za `user_credentials.json` generirajte pomoću `openssl passwd -6 "yourpassword"`.
- Lozinka za šifriranje diska nalazi se na najvišoj razini datoteke `user_credentials.json` kao `encryption_password`. Instalacijski program čita je odande, a ne iz bloka `disk_encryption` u datoteci `user_configuration.json`. Bez nje, osim ako je priprema odgođena, instalacija se zaustavlja prije nego što dotakne disk.
- Ime i e-pošta za git commitove nisu dio instalacije. Postavite ih nakon što stroj proradi, na primjer putem SSH-a, pomoću `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Budući da sadrži lozinku diska, tretirajte cidata pogon kao tajnu, što i jest.

### Instalacija bez vlasnika zasad

Možete ubaciti i praznu datoteku pod nazivom `defer-provisioning` umjesto datoteke `user_credentials.json`. Time se pokreće ista [instalacija pripreme za drugog vlasnika](02-getting-started.md) koju možete pokrenuti interaktivno: stroj se instalira bez osobnih podataka, a tko ga prvi pokrene, bira svoju tipkovnicu i stvara svog korisnika. To je način rada za strojeve za izradu slika sustava, gdje pogon uopće ne bi smio sadržavati ničije vjerodajnice.

## SSH pristup

Kada je prisutna datoteka `authorized_keys`, instalacija postavlja ključeve kao korisnikovu datoteku `~/.ssh/authorized_keys`, omogućuje `sshd` (uslugu koja prihvaća SSH prijave) i otvara vatrozid za nju. Standardna Omarchy instalacija isporučuje se s tom uslugom onemogućenom i priključkom zatvorenim, pa bi stroj bez nadzora inače bio nedostupan. Instalacija samo dodaje vaše ključeve. Ne ublažava nijednu drugu postavku provjere autentičnosti SSH daemona.

Kada je prisutna datoteka `tailscale_authkey`, stroj se umjesto toga pri prvom pokretanju pridružuje vašem tailnetu: Tailscale se instalira iz paketa priloženih uz ISO, vatrozid dopušta sučelje tailneta, a pozadinski posao pokreće pridruživanje čim stroj doista dobije mrežu i ponavlja pokušaje dok ne uspije. Upotrijebite višekratni, unaprijed autorizirani ključ kako bi jedna slika pogona mogla poslužiti za mnogo strojeva.

## Izrada cidata pogona

Radi bilo koji datotečni sustav s pravom oznakom. Mali ISO jednostavan je način:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Zatim ga priključite VM-u uz Omarchy ISO. Evo potpunog Proxmox primjera:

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

Redoslijed pokretanja namjerno navodi disk na prvom mjestu: prazan disk pri prvom pokretanju ne može se pokrenuti pa se prelazi na ISO, a instalirani sustav nakon toga zauvijek se pokreće s diska.

## Lozinka diska pri pokretanju

Svaka je instalacija šifrirana, pa instalacije bez nadzora nisu u potpunosti bez nadzora: netko ipak mora upisati lozinku diska pri svakom pokretanju.

- Stroj koji se mora pokrenuti bez ikoga prisutnog može nakon prvog pokretanja uključiti [Prijavu bez lozinke](49-security.md#passwordless-login).
- Uz `defer-provisioning`, prvo pokretanje samo se otključava za postavljanje, a lozinka odabrana ondje od tada otključava pogon.
