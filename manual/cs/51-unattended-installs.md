# Bezobslužné instalace

ISO Omarchy se dokáže nainstalovat samo, aniž by někdo seděl u klávesnice. Pokud instalační program najde druhý disk s označením `cidata`, který obsahuje jeho konfigurační soubory, zkopíruje je, zcela přeskočí průvodce nastavením a sám se restartuje do hotového systému. Žádné speciální sestavení ISO, žádná další položka v zaváděcí nabídce — když žádný takový disk připojený není, nic se nemění a dostanete běžného průvodce.

Díky tomu se Omarchy skvěle hodí jako základní obraz pro jednorázová vývojová prostředí: vytvoříte VM v Proxmox nebo pomocí Packer, spustíte ji, po restartu jednou zadáte heslo k disku a připojíte se přes SSH. `cidata` je označení cloud-init `NoCloud`, takže všechny běžné nástroje pro virtualizaci už vědí, jak takový disk připojit.

## Konfigurační soubory

Tyto soubory jsou přesně tím, co zapisuje vlastní průvodce instalačního programu, takže nejjednodušší způsob, jak získat výchozí sadu, je provést jednu interaktivní instalaci (třeba ve VM) a zkopírovat to, co zapsala, do `/root`:

| Soubor | Povinný | Účel |
|------|----------|---------|
| `user_configuration.json` | Ano | Disk, název hostitele, časové pásmo, klávesnice |
| `user_credentials.json` | Ano | Uživatelské jméno a hash hesla a přístupová fráze LUKS |
| `authorized_keys` | Ne | Veřejné klíče SSH, jeden na řádek |
| `tailscale_authkey` | Ne | Autentizační klíč Tailscale pro připojení k vaší tailnet při prvním spuštění |

Hash hesla pro `user_credentials.json` vygenerujte pomocí `openssl passwd -6 "yourpassword"`.

Jméno a e-mail pro commity v gitu nejsou součástí instalace. Nastavte je, až bude počítač v provozu, například přes SSH, pomocí `omarchy setup git --name "Jane Doe" --email jane@example.com`.

Můžete také místo `user_credentials.json` vložit prázdný soubor s názvem `defer-provisioning`. Tím se spustí stejná [instalace s přípravou pro jiného vlastníka](02-getting-started.md), kterou můžete spustit interaktivně: počítač se nainstaluje bez jakýchkoli osobních údajů a ten, kdo jej spustí jako první, si vybere klávesnici a vytvoří si svůj uživatelský účet. To je režim pro zařízení na přípravu obrazů, kde by disk neměl obsahovat vůbec ničí přihlašovací údaje.

## Přístup přes SSH

Když je přítomen soubor `authorized_keys`, instalace nastaví klíče jako uživatelův soubor `~/.ssh/authorized_keys`, povolí `sshd` a otevře pro něj firewall. (Běžná instalace Omarchy dodává openssh s vypnutou službou a zavřeným portem, takže bezobslužně nainstalovaný počítač by jinak nebyl dosažitelný.) Instalace pouze přidá vaše klíče — neuvolňuje žádná další nastavení ověřování démona SSH.

Když je přítomen soubor `tailscale_authkey`, počítač se při prvním spuštění místo toho připojí k vaší tailnet: Tailscale se nainstaluje z balíčků přibalených k ISO, firewall povolí rozhraní tailnet a úloha na pozadí provede připojení, jakmile bude mít počítač skutečně síť, a bude to opakovat, dokud neuspěje. Použijte opakovaně použitelný, předem autorizovaný klíč, aby jeden obraz disku mohl sloužit mnoha počítačům.

## Vytvoření disku cidata

Funguje jakýkoli souborový systém se správným označením. Malé ISO je snadná cesta:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Poté jej připojte k VM spolu s ISO Omarchy. Zde je úplný příklad pro Proxmox:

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

## Dvě upozornění

Každá instalace je šifrovaná, takže bezobslužné instalace nejsou zcela bezobslužné — někdo stále musí při každém spuštění zadat přístupovou frázi LUKS. Počítač, který se musí spustit, aniž by u něj kdokoli byl, si může po prvním spuštění zapnout [Přihlášení bez hesla](48-security.md#passwordless-login). S `defer-provisioning` se první spuštění pro nastavení odemkne samo a heslo zvolené při něm pak odemyká disk.

Přístupová fráze patří na nejvyšší úroveň souboru `user_credentials.json` jako `encryption_password` — archinstall ji čte odtud, nikoli z bloku `disk_encryption` v souboru `user_configuration.json` — takže s diskem cidata zacházejte jako s tajemstvím, kterým je. Bez přístupové fráze, pokud není příprava odložena, se instalace zastaví dříve, než se dotkne disku.
