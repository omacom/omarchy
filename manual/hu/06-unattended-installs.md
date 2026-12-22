# Felügyelet nélküli telepítések

Ez a fejezet azoknak szól, akik sok gépre vagy virtuális gépre (VM) telepítik az Omarchy-t, és nem akarnak minden alkalommal válaszolni a telepítő kérdéseire. Ha a saját számítógépedet telepíted, nyugodtan kihagyhatod.

Az Omarchy ISO képes úgy telepíteni magát, hogy senki sem ül a billentyűzetnél. A válaszait néhány fájl formájában adod meg neki egy kicsi második meghajtón. Ha a telepítő talál egy `cidata` címkéjű második meghajtót, amely ezeket a fájlokat hordozza, lemásolja róluk a fájlokat, teljesen kihagyja a beállítási varázslót, és magától újraindul az elkészült rendszerbe. Nincs külön ISO-build és nincs extra indítómenü-bejegyzés: ha nincs ilyen meghajtó csatlakoztatva, semmi sem változik, és a szokásos varázslót kapod.

Így az Omarchy kiváló alapimage eldobható fejlesztői környezetekhez: létrehozol egy VM-et Proxmoxban vagy Packerrel, elindítod, egyszer begépeled a lemezjelszót, amikor újraindul, majd SSH-n keresztül bejelentkezel. A `cidata` címke nem az Omarchy találmánya. Ezt használja a cloud-init, a felhős gépek konfigurálásának szabványos eszköze, a `NoCloud` meghajtóihoz, így minden elterjedt virtualizációs eszköz már tudja, hogyan kell ilyen meghajtót csatlakoztatni.

## A konfigurációs fájlok

A fájlok pontosan azok, amelyeket a telepítő saját varázslója ír, ezért a legegyszerűbb úgy hozzájutni egy kiinduló készlethez, hogy lefuttatsz egy interaktív telepítést (mondjuk egy VM-ben), és átmásolod, amit a `/root` könyvtárba írt:

| Fájl | Kötelező | Cél |
|------|----------|---------|
| `user_configuration.json` | Igen | Lemez, hosztnév, időzóna, billentyűzet |
| `user_credentials.json` | Igen | Felhasználónév és jelszóhash, valamint a lemeztitkosítási jelszó |
| `authorized_keys` | Nem | SSH nyilvános kulcsok, soronként egy |
| `tailscale_authkey` | Nem | Tailscale-hitelesítőkulcs a tailnetedhez (a privát Tailscale-hálózatodhoz) való csatlakozáshoz az első indításkor |

Néhány részlet a kitöltésükhöz:

- A `user_credentials.json` jelszóhashét az `openssl passwd -6 "yourpassword"` paranccsal generáld.
- A lemeztitkosítási jelszó a `user_credentials.json` legfelső szintjére kerül `encryption_password` néven. A telepítő innen olvassa ki, nem a `user_configuration.json` fájl `disk_encryption` blokkjából. Enélkül — hacsak nincs elhalasztva a kiépítés — a telepítés megáll, mielőtt hozzányúlna bármelyik lemezhez.
- A git-commitokhoz használt név és e-mail-cím nem része a telepítésnek. Állítsd be őket, amikor a gép már működik, például SSH-n keresztül az `omarchy setup git --name "Jane Doe" --email jane@example.com` paranccsal.

Mivel a lemezjelszót hordozza, kezeld a cidata meghajtót akkora titokként, amekkora valójában.

### Telepítés még tulajdonos nélkül

A `user_credentials.json` helyett betehetsz egy `defer-provisioning` nevű üres fájlt is. Ez ugyanazt a [másik tulajdonos számára előkészítő telepítést](02-getting-started.md) futtatja, amelyet interaktívan is elindíthatsz: a gép személyes adatok nélkül települ, és aki először elindítja, az választja ki a billentyűzetét és hozza létre a felhasználóját. Ez az üzemmód való image-készítő gépekhez, ahol a meghajtónak egyáltalán nem szabad senki hitelesítő adatait hordoznia.

## SSH-hozzáférés

Ha az `authorized_keys` megvan, a telepítés beállítja a kulcsokat a felhasználó `~/.ssh/authorized_keys` fájljaként, engedélyezi az `sshd` szolgáltatást (az SSH-bejelentkezéseket fogadó szolgáltatást), és megnyitja előtte a tűzfalat. Egy gyári Omarchy-telepítésben ez a szolgáltatás le van tiltva, a port pedig zárva van, így egy felügyelet nélküli gép egyébként elérhetetlen lenne. A telepítés csak hozzáadja a kulcsaidat. Nem lazít az SSH-démon egyetlen más hitelesítési beállításán sem.

Ha a `tailscale_authkey` megvan, a gép ehelyett az első indításkor csatlakozik a tailnetedhez: a Tailscale az ISO mellékelt csomagjaiból települ, a tűzfal engedélyezi a tailnet interfészt, és egy háttérfeladat lefuttatja a csatlakozást, amint a gép ténylegesen hálózathoz jut, és sikerig újrapróbálkozik. Használj újrafelhasználható, előre engedélyezett kulcsot, hogy egyetlen meghajtóimage sok gépet kiszolgálhasson.

## A cidata meghajtó elkészítése

Bármilyen, megfelelő címkéjű fájlrendszer megfelel. Egy apró ISO a legegyszerűbb megoldás:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Azután csatold a VM-hez az Omarchy ISO mellé. Íme egy teljes Proxmox-példa:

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

Az indítási sorrend szándékosan sorolja előre a lemezt: az üres lemez az első indításkor átengedi az indítást az ISO-ra, azután pedig a telepített rendszer örökké a lemezről indul.

## A lemezjelszó indításkor

Minden telepítés titkosított, ezért a felügyelet nélküli telepítések mégsem teljesen felügyelet nélküliek: valakinek minden indításkor be kell gépelnie a lemezjelszót.

- Az a gép, amelynek úgy kell elindulnia, hogy senki sincs ott, az első indítása után bekapcsolhatja a [Jelszó nélküli bejelentkezést](49-security.md#passwordless-login).
- A `defer-provisioning` esetén az első indítás magától feloldja a zárolást a beállításhoz, az ott választott jelszó pedig attól kezdve oldja fel a meghajtót.
