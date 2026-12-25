# Bezobslužné inštalácie

Táto kapitola je pre ľudí, ktorí inštalujú Omarchy na mnoho počítačov alebo virtuálnych počítačov (VM) a nechcú zakaždým odpovedať na otázky inštalátora. Ak inštalujete svoj vlastný počítač, môžete ju preskočiť.

Obraz ISO systému Omarchy sa dokáže nainštalovať sám, bez nikoho pri klávesnici. Odpovede mu poskytnete v niekoľkých súboroch na malej druhej jednotke. Ak inštalátor nájde druhú jednotku s označením `cidata`, ktorá tieto súbory obsahuje, skopíruje ich z nej, úplne preskočí sprievodcu nastavením a sám sa reštartuje do hotového systému. Nepotrebujete žiadny špeciálny obraz ISO ani ďalšiu položku v ponuke zavádzania: bez pripojenej takejto jednotky sa nič nemení a zobrazí sa vám bežný sprievodca.

Vďaka tomu je Omarchy skvelý ako základný obraz pre jednorazové vývojové prostredia: vytvorte VM v Proxmox alebo pomocou Packer, spustite ho, po reštarte raz zadajte heslo disku a pripojte sa cez SSH. Označenie `cidata` nie je vynálezom Omarchy. Je to označenie, ktoré používa cloud-init, štandardný nástroj na konfiguráciu cloudových počítačov, pre svoje jednotky `NoCloud`, takže všetky bežné virtualizačné nástroje už vedia, ako takúto jednotku pripojiť.

## Konfiguračné súbory

Tie súbory sú presne tie, ktoré zapisuje vlastný sprievodca inštalátora, takže najjednoduchší spôsob, ako získať počiatočnú sadu, je spustiť jednu interaktívnu inštaláciu (napríklad vo VM) a skopírovať to, čo zapísal do `/root`:

| Súbor | Povinné | Účel |
|------|----------|---------|
| `user_configuration.json` | Áno | Disk, názov hostiteľa, časové pásmo, klávesnica |
| `user_credentials.json` | Áno | Používateľské meno a hash hesla a heslo šifrovania disku |
| `authorized_keys` | Nie | Verejné kľúče SSH, jeden na riadok |
| `tailscale_authkey` | Nie | Autentifikačný kľúč Tailscale na pripojenie k vašej sieti tailnet (vašej súkromnej sieti Tailscale) pri prvom spustení |

Niekoľko podrobností k ich vyplneniu:

- Hash hesla pre `user_credentials.json` vygenerujte príkazom `openssl passwd -6 "yourpassword"`.
- Heslo šifrovania disku patrí na najvyššiu úroveň súboru `user_credentials.json` ako `encryption_password`. Práve odtiaľ ho inštalátor číta, nie z bloku `disk_encryption` v súbore `user_configuration.json`. Bez neho sa inštalácia, pokiaľ nie je zriadenie odložené, zastaví skôr, ako sa dotkne disku.
- Meno a e-mail pre commity v nástroji git nie sú súčasťou inštalácie. Nastavte ich, keď počítač beží, napríklad cez SSH, príkazom `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Keďže obsahuje heslo disku, zaobchádzajte s jednotkou cidata ako s tajomstvom, ktorým je.

### Inštalácia zatiaľ bez vlastníka

Namiesto súboru `user_credentials.json` môžete vložiť aj prázdny súbor s názvom `defer-provisioning`. Tým sa spustí rovnaká [inštalácia s prípravou pre iného vlastníka](02-getting-started.md), akú môžete spustiť interaktívne: počítač sa nainštaluje bez akýchkoľvek osobných údajov a ten, kto ho spustí prvý, si vyberie klávesnicu a vytvorí si používateľa. Je to režim pre pracoviská na prípravu obrazov, kde jednotka nemá obsahovať vôbec nikoho prihlasovacie údaje.

## Prístup cez SSH

Keď je prítomný súbor `authorized_keys`, inštalácia nastaví kľúče ako používateľov súbor `~/.ssh/authorized_keys`, povolí službu `sshd` (službu, ktorá prijíma prihlásenia cez SSH) a otvorí pre ňu firewall. Bežná inštalácia Omarchy sa dodáva s touto službou zakázanou a portom zatvoreným, takže bezobslužný počítač by inak nebol dosiahnuteľný. Inštalácia len pridá vaše kľúče. Neuvoľní žiadne z ostatných nastavení overovania démona SSH.

Keď je prítomný súbor `tailscale_authkey`, počítač sa namiesto toho pri prvom spustení pripojí k vašej sieti tailnet: Tailscale sa nainštaluje z balíčkov priložených k obrazu ISO, firewall povolí rozhranie siete tailnet a úloha na pozadí spustí pripojenie hneď, ako bude mať počítač skutočne sieť, a bude to opakovať, kým sa to nepodarí. Použite opakovane použiteľný, vopred autorizovaný kľúč, aby jeden obraz jednotky mohol slúžiť mnohým počítačom.

## Vytvorenie jednotky cidata

Funguje akýkoľvek súborový systém so správnym označením. Jednoduchým spôsobom je malé ISO:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Potom ju pripojte k VM popri obraze ISO systému Omarchy. Tu je úplný príklad pre Proxmox:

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

Poradie zavádzania uvádza disk na prvom mieste zámerne: pri prvom spustení prázdny disk prepadne k obrazu ISO a nainštalovaný systém sa odvtedy zavádza z disku.

## Heslo disku pri spustení

Každá inštalácia je šifrovaná, takže bezobslužné inštalácie nie sú úplne bezobslužné: niekto aj tak musí pri každom spustení zadať heslo disku.

- Počítač, ktorý sa musí spustiť bez prítomnosti kohokoľvek, si môže po prvom spustení zapnúť [Prihlásenie bez hesla](49-security.md#passwordless-login).
- So súborom `defer-provisioning` sa prvé spustenie samo odomkne na nastavenie a heslo zvolené tam odvtedy odomyká disk.
