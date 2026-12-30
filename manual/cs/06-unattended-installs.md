# Bezobslužné instalace

Tato kapitola je pro lidi, kteří instalují Omarchy na mnoho počítačů nebo virtuálních strojů (VMs) a nechtějí pokaždé odpovídat na otázky instalátoru. Pokud instalujete vlastní počítač, můžete ji přeskočit.

ISO Omarchy se dokáže nainstalovat samo, aniž by někdo seděl u klávesnice. Odpovědi mu předáte jako několik souborů na malém druhém disku. Pokud instalátor najde druhý disk s označením `cidata`, který tyto soubory obsahuje, zkopíruje je z něj, úplně přeskočí průvodce nastavením a sám se restartuje do hotového systému. Neexistuje žádná speciální sestava ISO ani žádná další položka v nabídce spouštění: když žádný takový disk není připojený, nic se nemění a dostanete normálního průvodce.

Díky tomu je Omarchy skvělé jako základní obraz pro jednorázová vývojová prostředí: vytvoříte VM v Proxmox nebo pomocí Packer, spustíte ji, po jejím restartu zadáte heslo disku a připojíte se přes SSH. Označení `cidata` není výmysl Omarchy. Je to to, které cloud-init, standardní nástroj pro konfiguraci cloudových počítačů, používá pro své disky `NoCloud`, takže všechny běžné virtualizační nástroje už vědí, jak takový disk připojit.

## Konfigurační soubory

Tyto soubory jsou přesně to, co zapisuje vlastní průvodce instalátoru, takže nejjednodušší způsob, jak získat výchozí sadu, je provést jednu interaktivní instalaci (třeba ve VM) a zkopírovat to, co zapsala, do `/root`:

| File | Required | Purpose |
|------|----------|---------|
| `user_configuration.json` | Yes | Disk, hostname, timezone, keyboard |
| `user_credentials.json` | Yes | Username and password hash, and the disk encryption password |
| `authorized_keys` | No | SSH public keys, one per line |
| `tailscale_authkey` | No | Tailscale auth key for joining your tailnet (your private Tailscale network) on first boot |

Několik podrobností k jejich vyplnění:

- Hash hesla pro `user_credentials.json` vygenerujte příkazem `openssl passwd -6 "yourpassword"`.
- Heslo šifrování disku patří na nejvyšší úroveň `user_credentials.json` jako `encryption_password`. Tam ho instalátor čte, ne z bloku `disk_encryption` v `user_configuration.json`. Bez něj se instalace, pokud není zřízení odloženo, zastaví, než se dotkne disku.
- Jméno a e-mail pro commity gitu nejsou součástí instalace. Nastavte je, jakmile je počítač v provozu, třeba přes SSH, příkazem `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Protože obsahuje heslo disku, zacházejte s diskem cidata jako s tajemstvím, kterým je.

### Instalace zatím bez vlastníka

Místo `user_credentials.json` můžete také vložit prázdný soubor s názvem `defer-provisioning`. Tím se spustí stejná [instalace pro přípravu pro dalšího vlastníka](02-getting-started.md), kterou můžete spustit interaktivně: počítač se nainstaluje bez osobních údajů a ten, kdo ho spustí jako první, si vybere klávesnici a vytvoří svého uživatele. To je režim pro stanice pro vytváření obrazů, kde by disk neměl nést vůbec ničí přihlašovací údaje.

## Přístup přes SSH

Když je přítomen soubor `authorized_keys`, instalace nastaví klíče jako uživatelův soubor `~/.ssh/authorized_keys`, povolí `sshd` (službu, která přijímá přihlášení přes SSH) a otevře pro ni firewall. Běžná instalace Omarchy se dodává s touto službou zakázanou a portem uzavřeným, takže bezobslužný počítač by jinak byl nedostupný. Instalace pouze přidá vaše klíče. Neuvolňuje žádné z ostatních nastavení ověřování démona SSH.

Když je přítomen soubor `tailscale_authkey`, počítač se místo toho při prvním spuštění připojí k vašemu tailnet: Tailscale se nainstaluje z balíčků přibalených na ISO, firewall povolí rozhraní tailnet a úloha na pozadí provede připojení, jakmile má počítač skutečně síť, a opakuje pokusy, dokud neuspěje. Používejte opakovaně použitelný, předem autorizovaný klíč, aby jeden obraz disku mohl obsloužit mnoho počítačů.

## Vytvoření disku cidata

Funguje jakýkoli souborový systém se správným označením. Malé ISO je snadný způsob:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Pak ho připojte k VM spolu s ISO Omarchy. Zde je úplný příklad pro Proxmox:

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

Pořadí spouštění uvádí disk na prvním místě záměrně: prázdný disk při prvním spuštění propadne k ISO a nainstalovaný systém se od té doby spouští z disku.

## Heslo disku při spouštění

Každá instalace je šifrovaná, takže bezobslužné instalace nejsou úplně bez obsluhy: někdo přesto musí při každém spuštění zadat heslo disku.

- Počítač, který se musí spustit, aniž by u něj kdokoli byl, si může po prvním spuštění zapnout [Přihlášení bez hesla](49-security.md#passwordless-login).
- S `defer-provisioning` se první spuštění odemkne samo pro nastavení a heslo zvolené tam od té chvíle disk odemyká.
