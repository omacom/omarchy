# Instalēšana bez uzraudzības

Šī nodaļa ir paredzēta cilvēkiem, kuri instalē Omarchy uz daudzām mašīnām vai virtuālajām mašīnām (VM) un nevēlas katru reizi atbildēt uz instalētāja jautājumiem. Ja instalējat savu datoru, varat šo nodaļu izlaist.

Omarchy ISO var instalēt pats sevi tā, ka neviens nesēž pie tastatūras. Jūs sniedzat tam atbildes kā dažus failus nelielā otrajā diskā. Ja instalētājs atrod otru disku ar nosaukumu `cidata`, kurā ir šie faili, tas tos nokopē, pilnībā izlaiž iestatīšanas vedni un pats pārstartējas gatavajā sistēmā. Nav nekāda īpaša ISO būvējuma un nekādas papildu sāknēšanas izvēlnes ieraksta: ja šāda diska nav pievienots, nekas nemainās un jūs saņemat parasto vedni.

Tādēļ Omarchy ir lieliska kā bāzes attēls izmetamām izstrādes vidēm: izveidojiet VM Proxmox vai ar Packer, sāknējiet to, pēc pārstartēšanās vienreiz ierakstiet diska paroli, piekļūstiet pa SSH. Nosaukumu `cidata` nav izdomājis Omarchy. To izmanto cloud-init, standarta rīks mākoņa mašīnu konfigurēšanai, saviem `NoCloud` diskiem, tāpēc visi izplatītākie virtualizācijas rīki jau zina, kā šādu disku pievienot.

## Konfigurācijas faili

Faili ir tieši tie paši, ko raksta paša instalētāja vednis, tāpēc vienkāršākais veids, kā iegūt sākuma komplektu, ir veikt vienu interaktīvu instalēšanu (piemēram, VM) un nokopēt to, ko tas ierakstīja `/root`:

| Fails | Obligāts | Nolūks |
|------|----------|---------|
| `user_configuration.json` | Jā | Disks, resursdatora nosaukums, laika josla, tastatūra |
| `user_credentials.json` | Jā | Lietotājvārds un paroles jaucējvērtība, kā arī diska šifrēšanas parole |
| `authorized_keys` | Nē | SSH publiskās atslēgas, pa vienai katrā rindā |
| `tailscale_authkey` | Nē | Tailscale autentifikācijas atslēga pievienošanai jūsu tailnet (jūsu privātajam Tailscale tīklam) pirmajā sāknēšanā |

Dažas nianses par to aizpildīšanu:

- Ģenerējiet paroles jaucējvērtību priekš `user_credentials.json` ar `openssl passwd -6 "yourpassword"`.
- Diska šifrēšanas parole atrodas `user_credentials.json` augšējā līmenī kā `encryption_password`. Tieši tur instalētājs to lasa, nevis no `disk_encryption` bloka failā `user_configuration.json`. Bez tās, ja vien sagatavošana nav atlikta, instalēšana apstājas, pirms tā pieskaras diskam.
- Vārds un e-pasts git komitiem nav instalēšanas daļa. Iestatiet tos, kad mašīna ir gatava, piemēram, pa SSH ar `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Tā kā tajā glabājas diska parole, izturieties pret cidata disku kā pret noslēpumu, kas tas arī ir.

### Instalēšana vēl bez īpašnieka

Varat arī `user_credentials.json` vietā ielikt tukšu failu ar nosaukumu `defer-provisioning`. Tas palaiž to pašu [instalēšanu ar sagatavošanu citam īpašniekam](02-getting-started.md), ko varat aktivizēt interaktīvi: mašīna tiek instalēta bez personīgiem datiem, un tas, kurš to sāknē pirmais, izvēlas savu tastatūru un izveido savu lietotāju. Tas ir režīms attēlu veidošanas iekārtām, kur diskā vispār nedrīkst būt nekādu akreditācijas datu.

## SSH piekļuve

Kad ir klāt `authorized_keys`, instalēšana iestata atslēgas kā lietotāja `~/.ssh/authorized_keys`, iespējo `sshd` (pakalpojumu, kas pieņem SSH pieteikšanās) un atver tam ugunsmūri. Parastā Omarchy instalēšanā šis pakalpojums ir atspējots un ports ir slēgts, tāpēc mašīna bez uzraudzības citādi būtu nesasniedzama. Instalēšana tikai pievieno jūsu atslēgas. Tā neatbrīvo nevienu citu SSH dēmona autentifikācijas iestatījumu.

Kad ir klāt `tailscale_authkey`, mašīna tā vietā pirmajā sāknēšanā pievienojas jūsu tailnet: Tailscale tiek instalēts no ISO komplektā iekļautajām pakotnēm, ugunsmūris atļauj tailnet saskarni, un fona darbs veic pievienošanos, tiklīdz mašīnai patiešām ir tīkls, mēģinot no jauna, līdz tas izdodas. Izmantojiet atkārtoti lietojamu, iepriekš autorizētu atslēgu, lai viens diska attēls varētu apkalpot daudzas mašīnas.

## cidata diska izveide

Derēs jebkura failu sistēma ar pareizo nosaukumu. Vienkāršākais veids ir mazs ISO:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Pēc tam pievienojiet to VM līdzās Omarchy ISO. Lūk, pilns Proxmox piemērs:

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

Sāknēšanas secībā disks apzināti ir norādīts pirmais: tukšais disks pirmajā sāknēšanā izkrīt cauri līdz ISO, un instalētā sistēma pēc tam vienmēr sāknējas no diska.

## Diska parole pie sāknēšanas

Katra instalēšana ir šifrēta, tāpēc instalēšana bez uzraudzības nav pilnībā bez uzraudzības: kādam joprojām katrā sāknēšanā ir jāieraksta diska parole.

- Mašīna, kurai jāsāknējas tā, ka neviena nav klāt, pēc pirmās sāknēšanas var ieslēgt [pieteikšanos bez paroles](49-security.md#passwordless-login).
- Ar `defer-provisioning` pirmā sāknēšana pati sevi atbloķē iestatīšanai, un tur izvēlētā parole no tā brīža atbloķē disku.
