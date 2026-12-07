# Hálózat

Wi-Fi-re csatlakozáshoz kattints a hálózat ikonra a [felső sávban](09-the-top-bar.md), vagy nyomd meg a `Super + Ctrl + N` billentyűkombinációt. Ez a panel Wi-Fi-hálózatokat keres, mutatja a jelerősséget, és csatlakozik. Az Ethernethez semmi sem kell: dugd be, és működik.

Ha inkább a terminálban maradnál, a `nmtui` ugyanazokat a vezérlőket adja, és van egy `omarchy network` parancscsoport is, amelyet [lent](#networking-from-the-terminal) tárgyalunk. Minden mögött a NetworkManager áll, a szokásos Linux hálózati szolgáltatás.

## Bejelentkezés szállodai és repülőtéri Wi-Fi-re

A szállodák, repülőterek és kávézók gyakran engednek csatlakozni a Wi-Fi-jükhöz, de blokkolják az internetet, amíg be nem jelentkezel, vagy el nem fogadod a feltételeiket egy weboldalon. Az Omarchy észreveszi, ha egy hálózat ezt teszi.

1. Csatlakozz a hálózathoz a szokásos módon a hálózati panelről (`Super + Ctrl + N`).
2. A hálózat _Bejelentkezés szükséges_ jelölést kap, és a panel egy _Bejelentkezés a hálózatba_ gombot mutat. Kattints rá.
3. A hálózat bejelentkezési oldala egy kis lebegő ablakban nyílik meg. Jelentkezz be, vagy fogadd el a feltételeket.
4. Az ablak magától bezáródik, amint online vagy.

Ha [Tailscale](#tailscale) kilépési csomópontot használsz, az Omarchy szünetelteti, amíg bejelentkezel, mivel a bejelentkezési oldal nem érhető el az alagúton keresztül, és újra bekapcsolja ugyanazt a kilépési csomópontot, amint online vagy. Egy értesítés szól, amikor mindkettőt megteszi.

Ha a panel ehelyett azt mondja: _Korlátozott internet-hozzáférés_, akkor a hálózatnak nincs felajánlható bejelentkezési oldala. Csatlakozva van, de a mögötte lévő internet nem válaszol.

## A Wi-Fi-d megosztása

Ahelyett, hogy hangosan felolvasnál egy hosszú jelszót, futtasd a _Beállítás > Hálózat > QR Code_ lehetőséget az Omarchy menüben (`Super + Space`), miközben Wi-Fi-n vagy. Ez egy QR-kódot tesz a képernyőre, amelyet bármely telefon kamerája be tud olvasni a csatlakozáshoz. Ez egyike azoknak a dolgoknak, amelyeket többször fogsz használni, mint várnád, ha egyszer tudod, hogy ott van.

Ha magára a jelszóra van szükséged, az `omarchy network password <interface>` kiírja.

## Munkahelyi és egyetemi Wi-Fi

Az eduroam vagy munkahelyi Wi-Fi esetén kövesd az intézményed Linux beállítási útmutatóját. Használd az általa megadott kapcsolati profilt, vagy állítsd be a NetworkManagerben az általa megadott hitelesítési módszert, megbízható tanúsítványt és kiszolgálónevet.

Az Omarchy hálózati panel és annak Wi-Fi-parancsa képes PEAP/MSCHAPv2 profilt létrehozni felhasználónévből és jelmondatból. Mindkettő üresen hagyja a kiszolgálótanúsítvány beállításait, így a számítógéped nem tudja ellenőrizni, hogy a hálózat az intézményedhez tartozik-e.

## Rejtett hálózatok

Az a hálózat, amely nem sugározza a nevét, nem lesz a listában, ezért név alapján csatlakozol hozzá a terminálból:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ha a rendszer kéri, add meg a Wi-Fi-jelszót. A NetworkManager elmenti a kapcsolatot a következő alkalomra.

## Statikus IP Etherneten

Az Ethernet automatikusan kapja meg a címét. Ha rögzítettre van szükséged, mondjuk egy kiszolgálóhoz vagy egy DHCP nélküli hálózathoz, állítsd be a terminálból:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

Az `omarchy network ethernet dhcp` visszaállítja az automatikus címzést, az `omarchy network ethernet status` pedig mutatja a kapcsolat sebességét és az aktuális címet. Ha a `--dns` kapcsolóval DNS-t állítasz be, a vezetékes profil megtartja azt a beállítást. Az automatikus DNS rendszerszintű visszaállításához válaszd a _Beállítás > Hálózat > DNS > DHCP_ lehetőséget.

## Hálózat a terminálból

Mindennek, amit a hálózati panel csinál, van parancsa, és az ügynököd is ezt használja:

| Parancs | Mire való |
| --- | --- |
| `omarchy network wifi status` | Rádió, kapcsolat, jel, sáv és IP |
| `omarchy network wifi list --rescan` | Közeli hálózatok (`--known` a mentettekhez) |
| `omarchy network wifi connect <ssid>` | Csatlakozás egy hálózathoz |
| `omarchy network wifi disconnect` | Kilépés az aktuális hálózatból |
| `omarchy network wifi forget <ssid>` | Mentett hálózat törlése |
| `omarchy network wifi on`, `off`, `toggle` | A Wi-Fi-rádió |
| `omarchy network ethernet status` | Vezetékes interfészek, kapcsolat sebessége és IP |
| `omarchy network ethernet static`, `dhcp` | Rögzített vagy automatikus cím |

A legtöbbjükhöz add hozzá a `--json` kapcsolót, hogy egy szkript által olvasható kimenetet kapj.

## DNS

Az Omarchy azt a DNS-t használja, amelyet a hálózatod DHCP-n keresztül ad. Ezt az egész gépre felülírhatod a _Beállítás > Hálózat > DNS_ alatt, ahol a Cloudflare és a Google egy kattintásra van. Válaszd az _Egyéni_ lehetőséget, hogy beírd a saját kiszolgálóidat.

A terminálból az `omarchy dns` kiírja az aktuális szolgáltatót, az `omarchy dns Cloudflare` pedig beállít egyet.

## A Wi-Fi-sáv rögzítése

Ha az útválasztód a 2.4GHz, 5GHz és 6GHz sávokat ugyanazon a hálózati néven teszi elérhetővé, a laptopod néha a lassúhoz fog ragaszkodni. Az `omarchy network band` megmutatja, melyik sávon vagy, az `omarchy network band 5` pedig rögzíti azt. Használd az `auto` értéket, hogy újra ő választhasson.

Ez a sávot rögzíti, nem egy adott hozzáférési pontot, így továbbra is normálisan vándorolsz az AP-k között.

## Milyen gyors?

Az _Indító > Sebességteszt > Hálózati sebességteszt_ egy számlappárral méri a tényleges fel- és letöltési sebességedet. A terminálból ez az `omarchy network speedtest down` vagy `up`. Az Omarchy saját szolgáltatásával szemben mér, és csak a saját tesztátviteleit számolja, így az egyidejűleg futó egyéb letöltések lassíthatják az eredményt, de nem adódnak hozzá. (Abban a menüben mellette ott ül egy lemezsebesség-teszt is, ha a másik szűk keresztmetszetet méred.)

## A számítógéped átnevezése

A számítógéped neve az, amit a többi gép lát a hálózaton és a Tailscale-ben. A beállítás során választottad ki, és a _Beállítás > Hálózat > Gazdanév_ lehetőséggel változtatod meg az Omarchy menüben, vagy az `omarchy setup hostname workshop` paranccsal egy terminálban.

Egy név betűket, számokat és kötőjeleket használhat, legfeljebb 63 karakter hosszúságban, és nem kezdődhet vagy végződhet kötőjellel.

## A tűzfal

A tűzfal alapértelmezetten be van kapcsolva, és minden bejövő forgalmat blokkol, egy kivétellel: az 53317-es portot, hogy a LocalSend fájlmegosztás (lásd a [GUI-k](20-guis.md) részt) azonnal működjön.

Az SSH, amellyel távolról jelentkezhetsz be erre a gépre, ki van kapcsolva, amíg be nem kapcsolod a _Beállítás > Biztonság > SSHD_ lehetőséggel, amely elindítja a szolgáltatást, sebességkorlátozással megnyitja a 22-es portot a nyers erővel történő próbálkozások ellen, és engedélyez egy kulcsot. A Docker is le van zárva, így a konténerek nem tehetik ki magukat véletlenül a világnak. A teljes történethez lásd a [biztonság](49-security.md#the-firewall) részt.

## Tailscale

A [Tailscale](https://tailscale.com/) egy mesh VPN, amely egyszerűvé és biztonságossá teszi az összes számítógéped és kiszolgálód elérését az interneten keresztül. Telepítsd a _Telepítés > Szolgáltatás > Tailscale_ lehetőséggel.

Ez ad egy Tailscale panelt a felső sávban, amely csatlakoztatja és leválasztja a tailnetedet (a Tailscale így nevezi a gépeid privát hálózatát), fiókot vált, és kilépési csomópontot választ. A saját gépeid és a Mullvad régiók is megjelennek abban a listában.

A panel a gépeidet is böngészi, és ott él a Taildrop, a Tailscale fájlküldője:

| Billentyű | A kiválasztott gépen |
| --- | --- |
| `s` | Fájlok küldése neki |
| `c` | Az IP-jének másolása |
| `n` | A nevének másolása |
| `d` | A teljes DNS-nevének másolása |

A terminál megfelelője az `omarchy tailscale send <machine> [file...]`. A neked küldött fájlok automatikusan a `~/Downloads` mappába érkeznek, és az érkezést bejelentő értesítés addig vár, amíg rá nem kattintasz a megnyitáshoz, vagy el nem veted, így az a fájl, amely akkor érkezik, amikor távol vagy, még ott lesz, amikor visszajössz.

A telepítése egy webalkalmazást is hozzáad a Tailscale adminisztrációs konzolhoz.

## Egyéb VPN-ek

A Tailscale-nek és a NordVPN-nek van telepítője a _Telepítés > Szolgáltatás_ alatt (lásd a [kereskedelmi alkalmazások és szolgáltatások](22-commercial-apps-services.md) részt). Egy olyan VPN-hez, amelyet a munkáltatód vagy szolgáltatód konfigurációs fájlként ad a kezedbe, közvetlenül a terminálból használod a NetworkManagert. A hálózati panel nem sorolja fel a VPN-kapcsolatokat, így azok be- és kikapcsolása is ott történik.

A **WireGuard** semmit sem igényel telepítve. A kapott `.conf` fájllal:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

A kapcsolat a fájlról kapja a nevét. A NetworkManager engedélyezi az automatikus csatlakozást az importált alagúthoz. Egy olyan kapcsolathoz, amelyet kézzel akarsz indítani, futtasd az `nmcli connection modify work connection.autoconnect no` parancsot. Tartsd privátként az eredeti konfigurációs fájlt, mert tartalmazza a privát kulcsodat.

Az **OpenVPN** először a NetworkManager beépülő modulját igényli, amely nincs előre telepítve:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

A `--ask` rákérdez a felhasználónévre és a jelszóra, ha a VPN kéri azokat. A `nmtui` is be- és kikapcsolhat bármelyik fajtát a _Kapcsolat aktiválása_ alatt.

## Amikor nem működik tovább

Újraindítás előtt próbáld meg önmagában újraindítani a hibás részt: _Frissítés > Hardver > Wi-Fi_ az Omarchy menüben. Lásd a [hibaelhárítás](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working) részt.

Annak ellenőrzéséhez, hogy a Wi-Fi- és Bluetooth-hardver egyáltalán működik-e, futtasd az `omarchy rollcall` parancsot. Lásd: [működik minden hardverem?](50-troubleshooting.md#is-all-my-hardware-working).
