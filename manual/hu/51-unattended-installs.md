# Felügyelet nélküli telepítések

Az Omarchy ISO képes telepíteni magát úgy, hogy senki sem ül a billentyűzetnél. Ha a telepítő talál egy `cidata` címkéjű második meghajtót, amely a konfigurációs fájljait hordozza, lemásolja róla azokat, teljesen kihagyja a beállításvarázslót, és magától újraindul a kész rendszerbe. Nincs szükség speciális ISO-építésre, nincs extra rendszerindító menübejegyzés — ha nincs ilyen meghajtó csatlakoztatva, semmi sem változik, és a szokásos varázslót kapod.

Így az Omarchy remek alapimage eldobható fejlesztői környezetekhez: hozz létre egy VM-et Proxmoxban vagy Packerrel, indítsd el, írd be a lemez jelszavát egyszer, amikor újraindul, majd lépj be SSH-n. A `cidata` a cloud-init `NoCloud` címkéje, így minden elterjedt virtualizációs eszköz már tudja, hogyan kell ilyen meghajtót csatlakoztatni.

## A konfigurációs fájlok

A fájlok pontosan azok, amelyeket a telepítő saját varázslója ír, ezért a legegyszerűbben úgy juthatsz kiinduló készlethez, ha futtatsz egy interaktív telepítést (például egy VM-ben), és átmásolod, amit a `/root` alá írt:

| Fájl | Kötelező | Cél |
|------|----------|---------|
| `user_configuration.json` | Igen | Lemez, gépnév, időzóna, billentyűzet |
| `user_credentials.json` | Igen | Felhasználónév és jelszóhash, valamint a LUKS jelmondat |
| `authorized_keys` | Nem | SSH publikus kulcsok, soronként egy |
| `tailscale_authkey` | Nem | Tailscale hitelesítési kulcs a tailnetedhez való csatlakozáshoz az első rendszerindításkor |

A `user_credentials.json` jelszóhash-ét az `openssl passwd -6 "yourpassword"` paranccsal állítsd elő.

A git commitekhez tartozó név és e-mail-cím nem része a telepítésnek. Állítsd be őket, miután a gép elindult, például SSH-n keresztül az `omarchy setup git --name "Jane Doe" --email jane@example.com` paranccsal.

A `user_credentials.json` helyett bedobhatsz egy `defer-provisioning` nevű üres fájlt is. Ez ugyanazt a [más tulajdonosra felkészítő telepítést](02-getting-started.md) futtatja, amelyet interaktívan is elindíthatsz: a gép személyes adatok nélkül települ, és aki először elindítja, az választja ki a billentyűzetét és hozza létre a felhasználóját. Ez a mód az image-eket készítő gépekhez való, ahol a meghajtó egyáltalán nem hordozhatja senki hitelesítő adatait.

## SSH-hozzáférés

Amikor az `authorized_keys` jelen van, a telepítés beállítja a kulcsokat a felhasználó `~/.ssh/authorized_keys` fájljaként, engedélyezi az `sshd` szolgáltatást, és megnyitja hozzá a tűzfalat. (Egy gyári Omarchy telepítés openssh-val érkezik, de a szolgáltatás le van tiltva, a port pedig zárva van, így egy felügyelet nélküli gép egyébként elérhetetlen lenne.) A telepítés csak hozzáadja a kulcsaidat — az SSH démon egyéb hitelesítési beállításain nem lazít.

Amikor a `tailscale_authkey` jelen van, a gép helyette az első rendszerindításkor csatlakozik a tailnetedhez: a Tailscale az ISO mellékelt csomagjaiból települ, a tűzfal engedélyezi a tailnet interfészt, és egy háttérfeladat lefuttatja a csatlakozást, amint a gép ténylegesen hálózathoz jut, és addig próbálkozik újra, amíg nem sikerül. Használj újrahasználható, előzetesen engedélyezett kulcsot, hogy egyetlen meghajtóimage sok gépet ki tudjon szolgálni.

## A cidata meghajtó elkészítése

Bármilyen megfelelő címkéjű fájlrendszer működik. Egy apró ISO a könnyű út:

```bash
mkdir cidata
cp user_configuration.json user_credentials.json authorized_keys cidata/
genisoimage -output cidata.iso -volid cidata -joliet -rock cidata/
```

Ezután csatold a VM-hez az Omarchy ISO mellé. Íme egy teljes Proxmox példa:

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

A rendszerindítási sorrend szándékosan sorolja a lemezt első helyre: az üres lemez az első indításkor átengedi a vezérlést az ISO-nak, a telepített rendszer pedig onnantól kezdve mindig a lemezről indul.

## Két figyelmeztetés

Minden telepítés titkosított, így a felügyelet nélküli telepítések nem teljesen felügyelet nélküliek — valakinek továbbra is be kell írnia a LUKS jelmondatot minden rendszerindításkor. Egy olyan gép, amelynek úgy kell elindulnia, hogy senki sincs ott, az első rendszerindítása után bekapcsolhatja a [jelszó nélküli bejelentkezést](48-security.md#passwordless-login). A `defer-provisioning` használatával az első rendszerindítás magától feloldja magát a beállításhoz, és az ott választott jelszó oldja fel a meghajtót onnantól kezdve.

A jelmondat a `user_credentials.json` legfelső szintjére kerül `encryption_password` néven — az archinstall ott olvassa, nem a `user_configuration.json` fájl `disk_encryption` blokkjából — ezért kezeld a cidata meghajtót annyira titkosnak, amennyire az valójában az. A jelmondat nélkül, hacsak a kiépítés nincs elhalasztva, a telepítés leáll, mielőtt hozzáérne egy lemezhez.
