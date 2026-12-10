# Hálózat

A Wi-Fi-re csatlakozáshoz kattints a hálózat ikonra a [felső sávban](09-the-top-bar.md), vagy nyomd meg a `Super + Ctrl + N` billentyűkombinációt. Ez a panel felderíti a Wi-Fi-hálózatokat, mutatja a jelerősséget, és csatlakozik. Az Ethernethez semmi sem kell: dugd be, és működik.

Ha inkább a terminálban maradnál, az `nmtui` ugyanazokat a vezérlőket adja, és van egy `omarchy network` parancscsoport is, amelyről [alább](#networking-from-the-terminal) lesz szó. Mindezek mögött a NetworkManager áll, a szokásos Linux hálózati szolgáltatás.

## Bejelentkezés szállodai és repülőtéri Wi-Fi-re

A szállodák, repülőterek és kávézók gyakran engednek csatlakozni a Wi-Fi-jükhöz, de letiltják az internetet, amíg be nem jelentkezel, vagy el nem fogadod a feltételeiket egy weboldalon. Az Omarchy észreveszi, ha egy hálózat ezt teszi.

1. Csatlakozz a hálózathoz a szokásos módon a hálózati panelről (`Super + Ctrl + N`).
2. A hálózat _Bejelentkezés szükséges_ jelölést kap, és a panel egy _Bejelentkezés a hálózatba_ gombot mutat. Kattints rá.
3. A hálózat bejelentkezési oldala egy kis lebegő ablakban nyílik meg. Jelentkezz be, vagy fogadd el a feltételeket.
4. Az ablak magától bezárul, amint online vagy.

Ha [Tailscale](#tailscale) kilépési csomópontot használsz, az Omarchy szünetelteti azt, amíg bejelentkezel, mivel a bejelentkezési oldal nem érhető el az alagúton keresztül, és ugyanazt a kilépési csomópontot kapcsolja vissza, amint online vagy. Egy értesítés szól, amikor mindkettőt megteszi.

Ha a panel ehelyett azt mondja: _Korlátozott internet-hozzáférés_, akkor a hálózatnak nincs felkínálható bejelentkezési oldala. Csatlakozva van, de a mögötte lévő internet nem válaszol.

## A Wi-Fi-d megosztása

Ahelyett, hogy hangosan felolvasnál egy hosszú jelszót, futtasd a _Beállítás > Hálózat > QR-kód_ elemet az Omarchy menüben (`Super + Space`), miközben Wi-Fi-n vagy. Ez egy QR-kódot tesz a képernyőre, amelyet bármely telefon kamerája beolvashat a csatlakozáshoz. Egyike azoknak a dolgoknak, amelyeket többször fogsz használni, mint gondolnád, ha egyszer tudod, hogy ott van.

Ha magára a jelszóra van szükséged, az `omarchy network password <interface>` kiírja azt.

## Munkahelyi és egyetemi Wi-Fi

Az eduroam vagy munkahelyi Wi-Fi esetében kövesd az intézményed Linux beállítási útmutatóját. Használd az általa megadott kapcsolati profilt, vagy állítsd be a NetworkManagerben az általa megadott hitelesítési módszert, megbízható tanúsítványt és szervernevet.

Az Omarchy hálózati panelje és annak Wi-Fi-parancsa képes PEAP/MSCHAPv2 profilt létrehozni egy felhasználónévből és jelmondatból. Mindkettő üresen hagyja a szerver tanúsítványának beállításait, így a számítógéped nem tudja ellenőrizni, hogy a hálózat az intézményedhez tartozik-e.

## Rejtett hálózatok

Az a hálózat, amely nem sugározza a nevét, nem lesz a listában, ezért név alapján csatlakozol hozzá a terminálból:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ha a rendszer kéri, add meg a Wi-Fi-jelszót. A NetworkManager elmenti a kapcsolatot a következő alkalomra.

## Statikus IP Etherneten

Az Ethernet automatikusan kapja meg a címét. Ha fixre van szükséged, mondjuk egy szerverhez vagy egy DHCP nélküli hálózathoz, állítsd be a terminálból:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

Az `omarchy network ethernet dhcp` visszaállítja az automatikus címzést, az `omarchy network ethernet status` pedig mutatja a kapcsolat sebességét és az aktuális címet. Ha a `--dns` kapcsolóval állítasz be DNS-t, a vezetékes profil megőrzi azt a beállítást. A rendszer egészére vonatkozó automatikus DNS visszaállításához válaszd a _Beállítás > Hálózat > DNS > DHCP_ elemet.

## Hálózatkezelés a terminálból

Mindennek, amit a hálózati panel tesz, van parancsa, és az ügynököd is ezt használja:

| Parancs | Mit csinál |
| --- | --- |
| `omarchy network wifi status` | Rádió, kapcsolat, jel, sáv és IP |
| `omarchy network wifi list --rescan` | Közeli hálózatok (`--known` a mentettekhez) |
| `omarchy network wifi connect <ssid>` | Csatlakozás egy hálózathoz |
| `omarchy network wifi disconnect` | Kilépés az aktuális hálózatból |
| `omarchy network wifi forget <ssid>` | Mentett hálózat törlése |
| `omarchy network wifi on`, `off`, `toggle` | A Wi-Fi-rádió |
| `omarchy network ethernet status` | Vezetékes interfészek, kapcsolat sebessége és IP |
| `omarchy network ethernet static`, `dhcp` | Fix vagy automatikus cím |

A legtöbbjükhöz add hozzá a `--json` kapcsolót olyan kimenetért, amelyet egy szkript olvasni tud.

## DNS

Az Omarchy azt a DNS-t használja, amelyet a hálózatod DHCP-n keresztül ad. Ezt az egész gépre felülírhatod a _Beállítás > Hálózat > DNS_ alatt, ahol a Cloudflare és a Google egy kattintásra van. Válaszd az _Egyéni_ lehetőséget a saját szervereid beírásához.

A terminálból az `omarchy dns` kiírja az aktuális szolgáltatót, az `omarchy dns Cloudflare` pedig beállít egyet.

## A Wi-Fi-sáv rögzítése

Ha az útválasztód a 2.4GHz, 5GHz és 6GHz frekvenciákat ugyanarra a hálózati névre teszi, a laptopod néha a lassúhoz fog ragaszkodni. Az `omarchy network band` megmutatja, melyik sávon vagy, az `omarchy network band 5` pedig rögzíti azt. Használd az `auto` értéket, hogy újra ő válasszon.

Ez a sávot rögzíti, nem egy konkrét hozzáférési pontot, így továbbra is normálisan vándorolsz az AP-k között.

## Milyen gyors?

A _Indító > Sebességteszt > Hálózati sebességteszt_ egy számlappárral méri a tényleges fel- és letöltési sebességedet. A terminálból ez az `omarchy network speedtest down` vagy `up`. Az Omarchy saját szolgáltatásával szemben mér, és csak a saját tesztátviteleit számolja, így az egyidejűleg futó egyéb letöltések lassíthatják az eredményt, de nem adódnak hozzá. (Abban a menüben mellette ott ül egy lemezsebesség-teszt is, ha a másik szűk keresztmetszetet méred.)

## A számítógéped átnevezése

A számítógéped neve az, amit a többi gép lát a hálózaton és a Tailscale-ben. A beállítás során választottad ki, és a _Beállítás > Hálózat > Gépnév_ elemmel változtatod meg az Omarchy menüben, vagy az `omarchy setup hostname workshop` paranccsal egy terminálban.

Egy név betűket, számokat és kötőjeleket használhat, legfeljebb 63 karakter hosszúságban, és nem kezdődhet vagy végződhet kötőjellel.

## A tűzfal

A tűzfal alapértelmezés szerint be van kapcsolva, és minden bejövő forgalmat blokkol, egy kivétellel: az 53317-es porttal, hogy a LocalSend fájlmegosztás (lásd: [Grafikus felületek](20-guis.md)) azonnal működjön.

Az SSH, amellyel távolról jelentkezhetsz be erre a gépre, ki van kapcsolva, amíg be nem kapcsolod a _Beállítás > Biztonság > SSH > SSH-bejelentkezések engedélyezése_ elemmel, amely elindítja a szolgáltatást, sebességkorlátozással megnyitja a 22-es portot a nyers erővel történő próbálkozások ellen, és engedélyez egy kulcsot. A Docker is le van zárva, így a konténerek nem tehetik ki magukat véletlenül a világnak. A teljes történethez lásd a [biztonságot](49-security.md#the-firewall).

## Tailscale

A [Tailscale](https://tailscale.com/) egy mesh VPN, amely egyszerűvé és biztonságossá teszi az összes számítógéped és szervered elérését az interneten keresztül. Telepítsd a _Telepítés > Szolgáltatás > Tailscale_ elemmel.

Ez egy Tailscale panelt ad a felső sávba, amely csatlakoztatja és leválasztja a tailnetedet (a Tailscale neve a gépeid magánhálózatára), fiókot vált, és kilépési csomópontot választ. A saját gépeid és a Mullvad régiók egyaránt megjelennek abban a listában.

A panel a gépeidet is böngészi, és ott lakik a Taildrop, a Tailscale fájlküldése:

| Billentyű | A kijelölt gépen |
| --- | --- |
| `s` | Fájlok küldése neki |
| `c` | Az IP-címének másolása |
| `n` | A nevének másolása |
| `d` | A teljes DNS-nevének másolása |

A terminálbeli megfelelője az `omarchy tailscale send <machine> [file...]`. A neked küldött fájlok automatikusan a `~/Downloads` mappába érkeznek, és az érkezést bejelentő értesítés addig vár, amíg rá nem kattintasz a megnyitásához, vagy el nem veted, így az a fájl, amely akkor érkezik, amikor távol vagy, még ott lesz, amikor visszajössz.

A telepítése egy webalkalmazást is hozzáad a Tailscale adminisztrációs konzolhoz.

## Egyéb VPN-ek

A Tailscale-nek és a NordVPN-nek van telepítője a _Telepítés > Szolgáltatás_ alatt (lásd: [kereskedelmi alkalmazások és szolgáltatások](22-commercial-apps-services.md)). Olyan VPN-hez, amelyet a munkáltatód vagy szolgáltatód konfigurációs fájlként ad át, a NetworkManagert használod közvetlenül a terminálból. A hálózati panel nem listázza a VPN-kapcsolatokat, így azok be- és kikapcsolása is ott történik.

A **WireGuard** nem igényel semmit telepíteni. A kapott `.conf` fájllal:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

A kapcsolat a fájlról kapja a nevét. A NetworkManager engedélyezi az automatikus csatlakozást az importált alagúthoz. Olyan kapcsolathoz, amelyet kézzel akarsz indítani, futtasd az `nmcli connection modify work connection.autoconnect no` parancsot. Tartsd az eredeti konfigurációs fájlt bizalmasan, mert tartalmazza a privát kulcsodat.

Az **OpenVPN** először a NetworkManager bővítményét igényli, amely nincs előre telepítve:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

A `--ask` kéri a felhasználónevet és a jelszót, ha a VPN igényli őket. Az `nmtui` is be- és kikapcsolhatja mindkét fajtát, a _Kapcsolat aktiválása_ alatt.

## Amikor abbahagyja a működést

Újraindítás előtt próbáld meg önmagában újraindítani a hibás részt: _Frissítés > Hardver > Wi-Fi_ az Omarchy menüben. Lásd: [hibaelhárítás](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Annak ellenőrzéséhez, hogy a Wi-Fi- és Bluetooth-hardver egyáltalán működik-e, futtasd az `omarchy rollcall` parancsot. Lásd: [működik minden hardverem?](50-troubleshooting.md#is-all-my-hardware-working).
