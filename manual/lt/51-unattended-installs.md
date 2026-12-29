# Diegimas be priežiūros

Omarchy ISO gali įsidiegti pats, niekam nesėdint prie klaviatūros. Jei diegimo programa randa antrą diską su žyme `cidata`, kuriame yra jos konfigūracijos failai, ji juos nukopijuoja, visiškai praleidžia sąrankos vedlį ir pati persikrauna į paruoštą sistemą. Nereikia jokio specialaus ISO atvaizdo, jokio papildomo įkrovos meniu įrašo — jei tokio disko neprijungta, niekas nesikeičia ir gaunate įprastą vedlį.

Dėl to Omarchy puikiai tinka kaip bazinis atvaizdas vienkartinėms kūrimo aplinkoms: sukuriate VM programoje Proxmox arba su Packer, paleidžiate ją, jai persikrovus vieną kartą įvedate disko slaptažodį ir prisijungiate per SSH. `cidata` yra cloud-init `NoCloud` žymė, todėl visi įprasti virtualizacijos įrankiai jau moka prijungti tokį diską.

## Konfigūracijos failai

Tie failai yra tiksliai tai, ką įrašo pačios diegimo programos vedlys, todėl lengviausia pradinių rinkinį gauti atlikus vieną interaktyvų diegimą (pavyzdžiui, VM) ir nukopijavus tai, ką ji įrašė į `/root`:

| Failas | Būtinas | Paskirtis |
|------|----------|---------|
| `user_configuration.json` | Taip | Diskas, pagrindinio kompiuterio pavadinimas, laiko juosta, klaviatūra |
| `user_credentials.json` | Taip | Naudotojo vardas ir slaptažodžio maiša bei LUKS slaptafrazė |
| `authorized_keys` | Ne | SSH viešieji raktai, po vieną eilutėje |
| `tailscale_authkey` | Ne | Tailscale autentifikavimo raktas, skirtas prisijungti prie jūsų tailnet pirmojo paleidimo metu |

Sugeneruokite slaptažodžio maišą failui `user_credentials.json` naudodami `openssl passwd -6 "yourpassword"`.

Vardas ir el. paštas git įrašams nėra diegimo dalis. Nustatykite juos, kai kompiuteris jau veiks, pavyzdžiui, per SSH, naudodami `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Vietoj `user_credentials.json` taip pat galite įdėti tuščią failą pavadinimu `defer-provisioning`. Tai paleidžia tą patį [diegimą paruošiant kitam savininkui](02-getting-started.md), kurį galite paleisti interaktyviai: kompiuteris įdiegiamas be jokių asmeninių duomenų, o kas jį paleidžia pirmas, tas pasirenka savo klaviatūrą ir susikuria savo naudotoją. Tai režimas atvaizdų kūrimo stendams, kuriuose diskas išvis neturėtų nešioti niekieno prisijungimo duomenų.

## SSH prieiga

Kai yra `authorized_keys`, diegimas nustato raktus kaip naudotojo `~/.ssh/authorized_keys`, įjungia `sshd` ir atveria jai užkardą. (Įprastas Omarchy diegimas pateikia openssh su išjungta paslauga ir uždarytu prievadu, todėl be priežiūros diegiamas kompiuteris kitaip būtų nepasiekiamas.) Diegimas tik prideda jūsų raktus — jis nesušvelnina jokių kitų SSH tarnybos autentifikavimo nustatymų.

Kai yra `tailscale_authkey`, kompiuteris vietoj to pirmojo paleidimo metu prisijungia prie jūsų tailnet: Tailscale įdiegiama iš ISO pateikiamų paketų, užkarda leidžia tailnet sąsają, o foninė užduotis paleidžia prisijungimą, kai tik kompiuteris iš tikrųjų turi tinklą, ir kartoja, kol pavyksta. Naudokite daugkartinį, iš anksto autorizuotą raktą, kad vienas disko atvaizdas galėtų aptarnauti daug kompiuterių.

## cidata disko kūrimas

Tinka bet kuri failų sistema su tinkama žyme. Mažas ISO yra lengviausias būdas:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Tada prijunkite jį prie VM kartu su Omarchy ISO. Štai visas Proxmox pavyzdys:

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

Įkrovos tvarkoje diskas tyčia nurodytas pirmas: tuščias diskas pirmojo paleidimo metu praleidžiamas ir kraunama iš ISO, o po to įdiegta sistema visada kraunasi iš disko.

## Dvi išlygos

Kiekvienas diegimas yra šifruotas, todėl diegimas be priežiūros nėra visiškai be priežiūros — kažkas vis tiek turi įvesti LUKS slaptafrazę kiekvieno paleidimo metu. Kompiuteris, kuris turi paleisti, kai nieko nėra šalia, po pirmojo paleidimo gali įjungti [prisijungimą be slaptažodžio](48-security.md#passwordless-login). Naudojant `defer-provisioning`, pirmasis paleidimas atsirakina pats sąrankai, o ten pasirinktas slaptažodis nuo tada atrakina diską.

Slaptafrazė rašoma aukščiausiame `user_credentials.json` lygyje kaip `encryption_password` — archinstall ją skaito ten, o ne iš `disk_encryption` bloko faile `user_configuration.json` — todėl elkitės su cidata disku kaip su paslaptimi, kuria jis ir yra. Be slaptafrazės, nebent paruošimas atidėtas, diegimas sustoja dar prieš paliesdamas diską.
