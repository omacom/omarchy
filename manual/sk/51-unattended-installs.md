# Inštalácie bez obsluhy

Obraz ISO Omarchy sa vie nainštalovať aj bez toho, aby niekto sedel za klávesnicou. Ak inštalátor nájde druhú jednotku s označením `cidata`, na ktorej sú jeho konfiguračné súbory, skopíruje ich, úplne preskočí sprievodcu nastavením a sám sa reštartuje do hotového systému. Netreba žiadny špeciálny obraz ISO ani ďalšiu položku v bootovacom menu — ak takáto jednotka nie je pripojená, nič sa nemení a dostanete bežného sprievodcu.

Vďaka tomu je Omarchy skvelý základný obraz pre jednorazové vývojové prostredia: vytvorte VM v Proxmoxe alebo pomocou Packer, spustite ju, po reštarte zadajte heslo disku a pripojte sa cez SSH. `cidata` je označenie `NoCloud` z cloud-init, takže všetky bežné virtualizačné nástroje už vedia, ako takúto jednotku pripojiť.

## Konfiguračné súbory

Súbory sú presne tie, ktoré zapisuje vlastný sprievodca inštalátora, takže najjednoduchší spôsob, ako získať počiatočnú sadu, je spustiť jednu interaktívnu inštaláciu (napríklad vo VM) a skopírovať, čo zapísala do `/root`:

| File | Required | Purpose |
|------|----------|---------|
| `user_configuration.json` | Áno | Disk, názov hostiteľa, časové pásmo, klávesnica |
| `user_credentials.json` | Áno | Používateľské meno a hash hesla a prístupová fráza LUKS |
| `authorized_keys` | Nie | Verejné kľúče SSH, jeden na riadok |
| `tailscale_authkey` | Nie | Autentizačný kľúč Tailscale na pripojenie k vášmu tailnetu pri prvom spustení |

Hash hesla pre `user_credentials.json` vygenerujte príkazom `openssl passwd -6 "yourpassword"`.

Meno a e-mail pre commity v gite nie sú súčasťou inštalácie. Nastavte ich, keď už počítač beží, napríklad cez SSH, príkazom `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Namiesto `user_credentials.json` môžete vložiť aj prázdny súbor s názvom `defer-provisioning`. Tým sa spustí tá istá [inštalácia s prípravou pre iného vlastníka](02-getting-started.md), ktorú môžete spustiť interaktívne: počítač sa nainštaluje bez osobných údajov a ten, kto ho spustí ako prvý, si vyberie klávesnicu a vytvorí svojho používateľa. To je režim pre zostavy na vytváranie obrazov, kde jednotka nemá niesť vôbec ničíe prihlasovacie údaje.

## Prístup cez SSH

Keď je prítomný súbor `authorized_keys`, inštalácia nastaví kľúče ako používateľský súbor `~/.ssh/authorized_keys`, povolí `sshd` a otvorí preň firewall. (Bežná inštalácia Omarchy sa dodáva s openssh s vypnutou službou a zatvoreným portom, takže počítač bez obsluhy by bol inak nedosiahnuteľný.) Inštalácia pridá len vaše kľúče — neuvoľní žiadne ďalšie nastavenia overovania démona SSH.

Keď je prítomný súbor `tailscale_authkey`, počítač sa namiesto toho pri prvom spustení pripojí k vášmu tailnetu: Tailscale sa nainštaluje z balíkov priložených k obrazu ISO, firewall povolí rozhranie tailnetu a úloha na pozadí vykoná pripojenie hneď, ako bude mať počítač skutočne sieť, pričom to bude skúšať dovtedy, kým sa to nepodarí. Použite opakovane použiteľný, vopred autorizovaný kľúč, aby jeden obraz jednotky mohol slúžiť mnohým počítačom.

## Vytvorenie jednotky cidata

Funguje akýkoľvek súborový systém so správnym označením. Malý obraz ISO je jednoduchá cesta:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Potom ju pripojte k VM spolu s obrazom ISO Omarchy. Tu je úplný príklad pre Proxmox:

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

Poradie bootovania uvádza disk na prvom mieste zámerne: prázdny disk pri prvom spustení prepadne k obrazu ISO a nainštalovaný systém sa už potom bootuje z disku.

## Dve výhrady

Každá inštalácia je šifrovaná, takže inštalácie bez obsluhy nie sú úplne bez obsluhy — niekto stále musí zadať prístupovú frázu LUKS pri každom spustení. Počítač, ktorý sa musí spustiť bez prítomnosti kohokoľvek, si môže po prvom spustení zapnúť [prihlásenie bez hesla](48-security.md#passwordless-login). Pri `defer-provisioning` sa prvé spustenie odomkne samo na nastavenie a heslo zvolené tam odomyká jednotku odvtedy.

Prístupová fráza patrí na najvyššiu úroveň súboru `user_credentials.json` ako `encryption_password` — archinstall ju číta tam, nie z bloku `disk_encryption` v súbore `user_configuration.json` — takže s jednotkou cidata zaobchádzajte ako s tajomstvom, ktorým aj je. Bez prístupovej frázy, pokiaľ nie je príprava odložená, sa inštalácia zastaví skôr, ako sa dotkne disku.
