# Namestitve brez nadzora

To poglavje je namenjeno ljudem, ki Omarchy nameščajo na številne stroje ali navidezne stroje (VM) in ne želijo vsakič odgovarjati na vprašanja namestitvenega programa. Če nameščate svoj računalnik, ga lahko preskočite.

Omarchy ISO se lahko namesti sam, brez nikogar za tipkovnico. Odgovore mu posredujete kot nekaj datotek na majhnem drugem pogonu. Če namestitveni program najde drugi pogon z oznako `cidata`, na katerem so te datoteke, jih prekopira, v celoti preskoči čarovnika za nastavitev in se sam znova zažene v dokončan sistem. Ni posebne različice ISO in ni dodatnega vnosa v zagonskem meniju: če tak pogon ni priklopljen, se nič ne spremeni in dobite običajnega čarovnika.

Zato je Omarchy odličen kot osnovni posnetek za razvojna okolja za enkratno uporabo: ustvarite VM v okolju Proxmox ali s programom Packer, ga zaženite, ob ponovnem zagonu vnesite geslo za disk in se povežite prek SSH. Oznake `cidata` si ni izmislil Omarchy. Uporablja jo cloud-init, standardno orodje za konfiguriranje strojev v oblaku, za svoje pogone `NoCloud`, zato vsa običajna orodja za virtualizacijo tak pogon že znajo priklopiti.

## Konfiguracijske datoteke

Datoteke so natanko tiste, ki jih zapiše čarovnik namestitvenega programa, zato najlažje dobite začetni nabor tako, da izvedete eno interaktivno namestitev (na primer v VM) in prekopirate, kar je zapisal v `/root`:

| Datoteka | Obvezna | Namen |
|------|----------|---------|
| `user_configuration.json` | Da | Disk, ime gostitelja, časovni pas, tipkovnica |
| `user_credentials.json` | Da | Uporabniško ime in zgoščena vrednost gesla ter geslo za šifriranje diska |
| `authorized_keys` | Ne | Javni ključi SSH, po en v vsaki vrstici |
| `tailscale_authkey` | Ne | Ključ za preverjanje pristnosti Tailscale za pridružitev vašemu omrežju tailnet (vašemu zasebnemu omrežju Tailscale) ob prvem zagonu |

Nekaj podrobnosti o njihovem izpolnjevanju:

- Zgoščeno vrednost gesla za `user_credentials.json` ustvarite z `openssl passwd -6 "yourpassword"`.
- Geslo za šifriranje diska gre na najvišjo raven datoteke `user_credentials.json` kot `encryption_password`. Tam ga namestitveni program prebere, ne iz bloka `disk_encryption` v datoteki `user_configuration.json`. Brez njega se namestitev, razen če je priprava odložena, ustavi, preden se dotakne diska.
- Ime in e-poštni naslov za potrditve git nista del namestitve. Nastavite ju, ko stroj deluje, na primer prek SSH, z `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Ker vsebuje geslo za disk, ravnajte s pogonom cidata kot s skrivnostjo, kar tudi je.

### Namestitev še brez lastnika

Namesto datoteke `user_credentials.json` lahko vstavite tudi prazno datoteko z imenom `defer-provisioning`. To zažene isto [namestitev s pripravo za drugega lastnika](02-getting-started.md), ki jo lahko sprožite interaktivno: stroj se namesti brez osebnih podatkov, kdor ga prvi zažene, pa izbere svojo tipkovnico in ustvari svojega uporabnika. To je način za naprave za izdelavo posnetkov, kjer pogon sploh ne bi smel vsebovati nikogaršnjih poverilnic.

## Dostop SSH

Ko je prisotna datoteka `authorized_keys`, namestitev nastavi ključe kot uporabnikovo datoteko `~/.ssh/authorized_keys`, omogoči `sshd` (storitev, ki sprejema prijave SSH) in zanjo odpre požarni zid. Privzeta namestitev Omarchy je dobavljena s to storitvijo onemogočeno in zaprtimi vrati, zato stroja brez nadzora sicer ne bi bilo mogoče doseči. Namestitev doda samo vaše ključe. Ne omili nobene druge nastavitve preverjanja pristnosti demona SSH.

Ko je prisotna datoteka `tailscale_authkey`, se stroj ob prvem zagonu namesto tega pridruži vašemu omrežju tailnet: Tailscale se namesti iz paketov, priloženih datoteki ISO, požarni zid dovoli vmesnik tailnet, opravilo v ozadju pa izvede pridružitev, takoj ko ima stroj dejansko omrežje, in poskuša znova, dokler ne uspe. Uporabite ključ za večkratno uporabo z vnaprejšnjo odobritvijo, da lahko en posnetek pogona služi številnim strojem.

## Izdelava pogona cidata

Deluje kateri koli datotečni sistem s pravo oznako. Majhen ISO je preprosta pot:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Nato ga priklopite v VM poleg datoteke Omarchy ISO. Tukaj je celoten primer za Proxmox:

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

Vrstni red zagona namenoma najprej navaja disk: prazen disk ob prvem zagonu preide na ISO, nameščeni sistem pa se odtlej vedno zažene z diska.

## Geslo za disk ob zagonu

Vsaka namestitev je šifrirana, zato namestitve brez nadzora niso povsem brez nadzora: nekdo mora ob vsakem zagonu še vedno vnesti geslo za disk.

- Stroj, ki se mora zagnati brez navzočnosti kogar koli, lahko po prvem zagonu vklopi [Prijava brez gesla](49-security.md#passwordless-login).
- Z datoteko `defer-provisioning` se prvi zagon odklene sam za nastavitev, tam izbrano geslo pa odtlej odklepa pogon.
