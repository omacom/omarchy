# Diegimas be priežiūros

Šis skyrius skirtas žmonėms, kurie diegia Omarchy daugelyje kompiuterių ar virtualiųjų mašinų (VM) ir nenori kiekvieną kartą atsakinėti į diegimo programos klausimus. Jei diegiate savąjį kompiuterį, galite jį praleisti.

Omarchy ISO gali įsidiegti pats, kai prie klaviatūros nieko nėra. Atsakymus jam pateikiate kaip kelis failus mažame antrajame diske. Jei diegimo programa randa antrąjį diską su žyme `cidata`, kuriame yra tie failai, ji juos nukopijuoja, visiškai praleidžia sąrankos vedlį ir pati persikrauna į baigtą sistemą. Nėra jokio specialaus ISO atvaizdo ir jokio papildomo įrašo paleidimo meniu: kai toks diskas neprijungtas, niekas nesikeičia ir gaunate įprastą vedlį.

Dėl to Omarchy puikiai tinka kaip bazinis atvaizdas vienkartinėms kūrimo aplinkoms: sukuriate VM Proxmox aplinkoje arba su Packer, ją paleidžiate, jai persikrovus vieną kartą įvedate disko slaptažodį ir prisijungiate per SSH. `cidata` žymės nesugalvojo Omarchy. Ją cloud-init, standartinis debesijos kompiuterių konfigūravimo įrankis, naudoja savo `NoCloud` diskams, todėl visos įprastos virtualizacijos priemonės jau moka tokį diską prijungti.

## Konfigūracijos failai

Failai yra būtent tie, kuriuos įrašo pačios diegimo programos vedlys, todėl lengviausias būdas gauti pradinį rinkinį yra vieną kartą atlikti interaktyvų diegimą (tarkime, VM) ir nukopijuoti tai, ką jis įrašė į `/root`:

| Failas | Privalomas | Paskirtis |
|------|----------|---------|
| `user_configuration.json` | Taip | Diskas, kompiuterio vardas, laiko juosta, klaviatūra |
| `user_credentials.json` | Taip | Naudotojo vardas ir slaptažodžio maiša bei disko šifravimo slaptažodis |
| `authorized_keys` | Ne | SSH viešieji raktai, po vieną eilutėje |
| `tailscale_authkey` | Ne | Tailscale autentifikavimo raktas, skirtas prisijungti prie jūsų tailnet (jūsų privataus Tailscale tinklo) pirmojo paleidimo metu |

Kelios pastabos, kaip juos užpildyti:

- Sukurkite slaptažodžio maišą failui `user_credentials.json` su `openssl passwd -6 "yourpassword"`.
- Disko šifravimo slaptažodis įrašomas aukščiausiame `user_credentials.json` lygmenyje kaip `encryption_password`. Būtent ten jo ieško diegimo programa, o ne `disk_encryption` bloke faile `user_configuration.json`. Be jo, nebent teikimas atidedamas, diegimas sustoja dar prieš paliesdamas diską.
- Vardas ir el. paštas git įrašams nėra diegimo dalis. Nustatykite juos, kai kompiuteris jau veiks, pavyzdžiui per SSH, su `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Kadangi jame yra disko slaptažodis, su cidata disku elkitės kaip su paslaptimi, kuria jis ir yra.

### Diegimas dar neturint savininko

Taip pat galite vietoj `user_credentials.json` įdėti tuščią failą pavadinimu `defer-provisioning`. Taip paleidžiamas tas pats [diegimas paruošiant kitam savininkui](02-getting-started.md), kurį galite paleisti interaktyviai: kompiuteris įdiegiamas be jokių asmeninių duomenų, o tas, kas jį paleidžia pirmas, pasirenka klaviatūrą ir susikuria savo naudotoją. Tai režimas atvaizdų kūrimo stotims, kai diske apskritai neturėtų būti niekieno prisijungimo duomenų.

## SSH prieiga

Kai yra `authorized_keys`, diegimas įdeda raktus kaip naudotojo `~/.ssh/authorized_keys`, įjungia `sshd` (tarnybą, priimančią SSH prisijungimus) ir atveria jai ugniasienę. Įprastas Omarchy diegimas pateikiamas su išjungta šia tarnyba ir uždarytu prievadu, todėl neprižiūrimas kompiuteris kitaip būtų nepasiekiamas. Diegimas tik prideda jūsų raktus. Jis nesušvelnina jokių kitų SSH daemono autentifikavimo nustatymų.

Kai yra `tailscale_authkey`, kompiuteris pirmojo paleidimo metu prisijungia prie jūsų tailnet: Tailscale įdiegiama iš ISO pridėtų paketų, ugniasienė leidžia tailnet sąsają, o foninė užduotis prisijungimą atlieka, kai tik kompiuteris iš tikrųjų turi tinklą, ir bando iš naujo, kol pavyksta. Naudokite daugkartinį, iš anksto autorizuotą raktą, kad vienas disko atvaizdas galėtų aptarnauti daug kompiuterių.

## cidata disko kūrimas

Tinka bet kuri failų sistema su tinkama žyme. Mažas ISO yra lengviausias būdas:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Tada prijunkite jį prie VM šalia Omarchy ISO. Štai visas Proxmox pavyzdys:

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

Paleidimo tvarkoje diskas tyčia nurodytas pirmas: tuščias diskas pirmojo paleidimo metu praleidžiamas ir paleidžiamas ISO, o nuo tada įdiegta sistema visada pasileidžia iš disko.

## Disko slaptažodis paleidimo metu

Kiekvienas diegimas yra užšifruotas, todėl diegimas be priežiūros nėra visiškai be priežiūros: kažkas vis tiek turi įvesti disko slaptažodį kiekvieno paleidimo metu.

- Kompiuteris, kuris turi pasileisti, kai šalia nieko nėra, po pirmojo paleidimo gali įjungti [Prisijungimą be slaptažodžio](49-security.md#passwordless-login).
- Su `defer-provisioning` pirmasis paleidimas pats atsirakina sąrankai, o ten pasirinktas slaptažodis nuo tada atrakina diską.
