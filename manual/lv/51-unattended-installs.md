# Instalēšana bez uzraudzības

Omarchy ISO var instalēt pats sevi, nevienam nesēžot pie tastatūras. Ja instalētājs atrod otru disku ar nosaukumu `cidata`, kurā ir tā konfigurācijas faili, tas tos pārkopē, pilnībā izlaiž iestatīšanas vedni un pats pārstartējas gatavajā sistēmā. Nekādas īpašas ISO kompilācijas, nekādas papildu sāknēšanas izvēlnes ieraksta — ja šāda diska nav pieslēgta, nekas nemainās un jūs saņemat parasto vedni.

Tas padara Omarchy par lielisku bāzes tēlu vienreizlietojamām izstrādes vidēm: izveidojiet VM Proxmox vai ar Packer, sāknējiet to, pēc pārstartēšanas vienreiz ievadiet diska paroli, pieslēdzieties caur SSH. `cidata` ir cloud-init `NoCloud` nosaukums, tāpēc visi izplatītākie virtualizācijas rīki jau zina, kā pieslēgt šādu disku.

## Konfigurācijas faili

Šie faili ir tieši tie paši, ko raksta paša instalētāja vednis, tāpēc vienkāršākais veids, kā iegūt sākuma kopu, ir veikt vienu interaktīvu instalēšanu (piemēram, VM) un pārkopēt to, ko tas ierakstīja `/root`:

| Fails | Obligāts | Mērķis |
|------|----------|---------|
| `user_configuration.json` | Jā | Disks, saimniekdatora nosaukums, laika josla, tastatūra |
| `user_credentials.json` | Jā | Lietotājvārds un paroles jaucējkods, kā arī LUKS ieejas frāze |
| `authorized_keys` | Nē | SSH publiskās atslēgas, pa vienai katrā rindā |
| `tailscale_authkey` | Nē | Tailscale autentifikācijas atslēga, lai pirmajā sāknēšanas reizē pievienotos jūsu tailnet |

Ģenerējiet paroles jaucējkodu failam `user_credentials.json` ar `openssl passwd -6 "yourpassword"`.

Vārds un e-pasts git komitiem nav instalēšanas daļa. Iestatiet tos, kad iekārta ir gatava, piemēram, caur SSH ar `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Varat arī `user_credentials.json` vietā ievietot tukšu failu ar nosaukumu `defer-provisioning`. Tas palaiž to pašu [instalēšanu ar sagatavošanu citam īpašniekam](02-getting-started.md), ko varat palaist interaktīvi: iekārta tiek instalēta bez personīgiem datiem, un tas, kurš to sāknē pirmais, izvēlas savu tastatūru un izveido savu lietotāju. Tas ir režīms tēlu veidošanas iekārtām, kur diskā nevajadzētu būt neviena akreditācijas datiem.

## SSH piekļuve

Kad ir klāt `authorized_keys`, instalēšana iestata atslēgas kā lietotāja `~/.ssh/authorized_keys`, iespējo `sshd` un atver tam ugunsmūri. (Standarta Omarchy instalācijā openssh ir iekļauts ar atspējotu pakalpojumu un aizvērtu portu, tāpēc iekārta bez uzraudzības citādi būtu nesasniedzama.) Instalēšana tikai pievieno jūsu atslēgas — tā nemazina nevienu citu SSH dēmona autentifikācijas iestatījumu.

Kad ir klāt `tailscale_authkey`, iekārta tā vietā pirmajā sāknēšanas reizē pievienojas jūsu tailnet: Tailscale tiek instalēts no ISO komplektā iekļautajām pakotnēm, ugunsmūris atļauj tailnet saskarni, un fona darbs veic pievienošanos, tiklīdz iekārtai faktiski ir tīkls, mēģinot atkārtoti, līdz tas izdodas. Izmantojiet atkārtoti lietojamu, iepriekš autorizētu atslēgu, lai viens diska tēls varētu apkalpot daudzas iekārtas.

## cidata diska izveide

Der jebkura failu sistēma ar pareizo nosaukumu. Neliels ISO ir vienkāršākais veids:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Pēc tam pieslēdziet to VM līdzās Omarchy ISO. Šeit ir pilns Proxmox piemērs:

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

Sāknēšanas secībā disks ir norādīts pirmais ar nodomu: tukšais disks pirmajā sāknēšanas reizē pāriet uz ISO, un instalētā sistēma pēc tam vienmēr sāknējas no diska.

## Divas atrunas

Katrs instalējums ir šifrēts, tāpēc instalēšana bez uzraudzības nav pilnībā bez uzraudzības — kādam joprojām katrā sāknēšanas reizē jāievada LUKS ieejas frāze. Iekārta, kurai jāsāknējas bez neviena klātbūtnes, pēc pirmās sāknēšanas var ieslēgt [Pieteikšanos bez paroles](48-security.md#passwordless-login). Ar `defer-provisioning` pirmā sāknēšana atbloķējas pati iestatīšanai, un tur izvēlētā parole pēc tam atbloķē disku.

Ieejas frāze atrodas `user_credentials.json` augšējā līmenī kā `encryption_password` — archinstall to lasa tur, nevis no `disk_encryption` bloka failā `user_configuration.json` — tāpēc izturieties pret cidata disku kā pret noslēpumu, kas tas arī ir. Bez ieejas frāzes, ja vien nodrošināšana nav atlikta, instalēšana apstājas, pirms tā pieskaras diskam.
