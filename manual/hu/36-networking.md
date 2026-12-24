# Hálózat

A Wi-Fi-re csatlakozáshoz kattints a hálózati ikonra a [felső sávban](09-the-top-bar.md), vagy nyomd meg a `Super + Ctrl + N` billentyűkombinációt. Ez a panel Wi-Fi-hálózatokat keres, mutatja a jelerősséget, és csatlakozik. Az Ethernetnek semmire sincs szüksége: bedugod, és működik.

Ha inkább a terminálban maradnál, az `nmtui` ugyanazokat a vezérlőket adja, és van egy `omarchy network` parancscsoport is, amelyet [lentebb](#networking-from-the-terminal) tárgyalunk. Mindezek mögött a NetworkManager áll, a szokásos Linux hálózati szolgáltatás.

## Bejelentkezés szállodai és repülőtéri Wi-Fi-re

A szállodák, repülőterek és kávézók gyakran engednek csatlakozni a Wi-Fi-jükhöz, de letiltják az internetet, amíg be nem jelentkezel, vagy el nem fogadod a feltételeiket egy weboldalon. Az Omarchy észreveszi, ha egy hálózat ezt teszi.

1. Csatlakozz a hálózathoz szokás szerint a hálózati panelről (`Super + Ctrl + N`).
2. A hálózat _Sign-in required_ jelölést kap, és a panel egy _Sign into network_ gombot mutat. Kattints rá.
3. A hálózat bejelentkezési oldala egy kis lebegő ablakban nyílik meg. Jelentkezz be, vagy fogadd el a feltételeket.
4. Az ablak magától bezárul, amint online vagy.

Ha [Tailscale](#tailscale) kilépési csomópontot használsz, az Omarchy szünetelteti azt, amíg bejelentkezel, mivel a bejelentkezési oldal nem érhető el az alagúton keresztül, és újra bekapcsolja ugyanazt a kilépési csomópontot, amint online vagy. Egy értesítés szól, amikor mindkettőt megteszi.

Ha a panel ehelyett azt mondja: _Limited internet access_, a hálózatnak nincs felkínálható bejelentkezési oldala. Csatlakozva van, de a mögötte lévő internet nem válaszol.

## A Wi-Fi megosztása

Ahelyett, hogy hangosan felolvasnál egy hosszú jelszót, futtasd a _Setup > Network > QR Code_ menüpontot az Omarchy menüben (`Super + Space`), miközben Wi-Fi-n vagy. Ez egy QR-kódot tesz a képernyőre, amelyet bármely telefon kamerája beolvashat a csatlakozáshoz. Ez egyike azoknak a dolgoknak, amelyeket többször fogsz használni, mint gondolnád, ha egyszer tudod, hogy ott van.

Ha tényleg magára a jelszóra van szükséged, az `omarchy network password <interface>` kiírja azt.

## Munkahelyi és egyetemi Wi-Fi

Az eduroam vagy a munkahelyi Wi-Fi esetében kövesd az intézményed Linux beállítási útmutatóját. Használd az általa biztosított kapcsolati profilt, vagy állítsd be a NetworkManagerben az általa megadott hitelesítési módszert, megbízható tanúsítványt és kiszolgálónevet.

Az Omarchy hálózati panel és annak Wi-Fi parancsa képes PEAP/MSCHAPv2 profilt létrehozni felhasználónévből és jelszóból. Mindkettő üresen hagyja a kiszolgálótánúsítvány beállításait, így a számítógéped nem tudja ellenőrizni, hogy a hálózat valóban az intézményedhez tartozik-e.

## Rejtett hálózatok

Egy olyan hálózat, amely nem szórja a nevét, nem lesz a listában, ezért név alapján csatlakozol hozzá a terminálból:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ha kéri, add meg a Wi-Fi jelszavát. A NetworkManager elmenti a kapcsolatot a következő alkalomra.

## Statikus IP Etherneten

Az Ethernet automatikusan kapja a címét. Ha fixre van szükséged, mondjuk egy kiszolgálóhoz vagy egy DHCP nélküli hálózathoz, állítsd be a terminálból:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

Az `omarchy network ethernet dhcp` visszaállítja az automatikus címzést, az `omarchy network ethernet status` pedig mutatja a kapcsolat sebességét és az aktuális címet. Ha DNS-t állítasz be a `--dns` kapcsolóval, a vezetékes profil megtartja azt a beállítást. A rendszer egészére vonatkozó automatikus DNS visszaállításához válaszd a _Setup > Network > DNS > DHCP_ menüpontot.

## Hálózatkezelés a terminálból

Mindennek, amit a hálózati panel csinál, van parancsa, és ezt használja az ágensed is:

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

Adj `--json` kapcsolót a legtöbbjükhöz olyan kimenetért, amelyet egy szkript olvasni tud.

## DNS

Az Omarchy azt a DNS-t használja, amelyet a hálózatod DHCP-n keresztül ad. Ezt az egész gépre felülírhatod a _Setup > Network > DNS_ alatt, ahol a Cloudflare és a Google egy kattintásra van. Válaszd a _Custom_ lehetőséget a saját kiszolgálóid begépeléséhez.

A terminálból az `omarchy dns` kiírja az aktuális szolgáltatót, az `omarchy dns Cloudflare` pedig beállít egyet.

## A Wi-Fi-sáv rögzítése

Ha a routered a 2.4GHz, 5GHz és 6GHz frekvenciát ugyanazon a hálózati néven adja, a laptopod néha a lassúhoz fog ragaszkodni. Az `omarchy network band` megmutatja, melyik sávon vagy, az `omarchy network band 5` pedig rögzíti azt. Használd az `auto` értéket, hogy újra ő választhasson.

Ez a sávot rögzíti, nem egy konkrét hozzáférési pontot, így továbbra is normálisan vándorolsz az AP-k között.

## Milyen gyors?

A _Trigger > Speed Test > Network Speed Test_ egy pár számlappal méri a tényleges fel- és letöltési sebességedet. A terminálból ez az `omarchy network speedtest down` vagy `up`. Az Omarchy saját szolgáltatásával szemben mér, és csak a saját tesztátviteleit számolja, így az egyidejűleg futó egyéb letöltések lassíthatják az eredményt, de nem adódnak hozzá. (Ott ül mellette abban a menüben egy lemezsebesség-teszt is, ha a másik szűk keresztmetszetet méred.)

## A számítógép átnevezése

A számítógéped neve az, amit a többi gép lát a hálózaton és a Tailscale-ben. A beállítás során választottad ki, és a _Setup > Network > Hostname_ menüponttal változtatod meg az Omarchy menüben, vagy az `omarchy setup hostname workshop` paranccsal egy terminálban.

Egy név betűket, számokat és kötőjeleket használhat, legfeljebb 63 karakter hosszúságban, és nem kezdődhet vagy végződhet kötőjellel.

## A tűzfal

A tűzfal alapértelmezés szerint be van kapcsolva, és minden bejövő forgalmat blokkol, egy kivétellel: az 53317-es portot, így a LocalSend fájlmegosztás (lásd: [GUI-k](20-guis.md)) azonnal működik.

Az SSH, amellyel távolról jelentkezhetsz be erre a gépre, ki van kapcsolva, amíg be nem kapcsolod a _Setup > Security > SSH > Allow SSH Logins_ menüponttal, amely elindítja a szolgáltatást, megnyitja a 22-es portot a brute force ellen sebességkorlátozva, és engedélyez egy kulcsot. A Docker is le van zárva, így a konténerek nem tehetik ki magukat véletlenül a világnak. Az egész történetet lásd a [biztonság](49-security.md#the-firewall) fejezetben.

## Tailscale

A [Tailscale](https://tailscale.com/) egy mesh VPN, amely egyszerűvé és biztonságossá teszi az összes számítógéped és kiszolgálód elérését az interneten keresztül. Telepítsd az _Install > Service > Tailscale_ menüponttal.

Ez egy Tailscale panelt ad a felső sávba, amely csatlakoztatja és leválasztja a tailnetedet (a Tailscale így hívja a gépeidből álló privát hálózatodat), fiókot vált, és kilépési csomópontot választ. A saját gépeid és a Mullvad-régiók egyaránt megjelennek abban a listában.

A panel a gépeidet is böngészi, és ott lakik a Taildrop, a Tailscale fájlküldője:

| Billentyű | A kiválasztott gépen |
| --- | --- |
| `s` | Fájlok küldése neki |
| `c` | Az IP-címének másolása |
| `n` | A nevének másolása |
| `d` | A teljes DNS-nevének másolása |

A terminálbeli megfelelője az `omarchy tailscale send <machine> [file...]`. A neked küldött fájlok automatikusan a `~/Downloads` mappába érkeznek, és az érkezést bejelentő értesítés megvárja, amíg rákattintasz a megnyitáshoz vagy elveted, így egy fájl, amely akkor érkezik, amikor távol vagy, még ott lesz, amikor visszajössz.

A telepítése egy webalkalmazást is hozzáad a Tailscale adminisztrációs konzolhoz.

### Egy másik tailnet elérése

A Tailscale egyszerre egy tailneten van, így a munkahelyi gépek elérése az otthoni tailnetedről ide-oda kapcsolgatást jelent. Egy híd megkímél ettől. Válaszd ki a másik kapcsolatot a Tailscale panelen, és nyomd meg a `b` billentyűt (vagy annak híd gombját), jelentkezz be rá a böngészőben, és a gépei ssh-n keresztül válaszolnak a `<machine>.<tailnet>.local` címen, miközben a Tailscale ott marad, ahol van:

```
ssh server.example.com.local
```

Ez mindenre kiterjed, ami ssh-n keresztül megy, mint a git, az rsync, az scp és a távoli terminálok. A Git remote-ok, például a `https://server.example.com/app.git`, szintén működnek, a szabványos porton. A webhelyei a saját nevükön nyílnak meg a Chromiumban, a Chrome-ban és a Brave-ben, mint a `https://server.example.com` vagy a gép `ts.net` neve, amint a böngésző újraindul a híd létrehozása után, amit az Omarchy felajánl, hogy megtesz helyetted. Amíg a híd le van állva, azok a webhelyek közvetlenül csatlakoznak, így akkor is megnyílnak, amikor maga a Tailscale van azon a tailneten. A híd a másik tailnetben saját gépként jelenik meg, erről a gépről elnevezve, a végén `-bridge` utótaggal, és minden bejelentkezéskor újraindul, amíg ismét meg nem nyomod a `b` billentyűt. Ez kijelentkezteti, ami offline állapotban hagyja a másik tailnet géplistájában, amíg valaki el nem távolítja az adminisztrációs konzolban. A gépei a panelen a Machines alatt is megjelennek, azon a néven, amelyen az ssh eléri őket, és a Taildrop mindkét irányban működik a saját eszközeiddel ott: küldj nekik fájlokat a panelről, és amit ők küldenek a hídnak, az a `~/Downloads` mappába érkezik, mint bármi más. A terminálbeli megfelelője az `omarchy tailscale bridge add|remove|list`.

## Egyéb VPN-ek

A Tailscale-nek és a NordVPN-nek telepítője van az _Install > Service_ alatt (lásd: [kereskedelmi alkalmazások és szolgáltatások](22-commercial-apps-services.md)). Egy olyan VPN-hez, amelyet a munkaadód vagy a szolgáltatód konfigurációs fájlként ad át, a NetworkManagert közvetlenül a terminálból használod. A hálózati panel nem listázza a VPN-kapcsolatokat, így a be- és kikapcsolásuk is ott történik.

**WireGuard** esetében semmit sem kell telepíteni. A kapott `.conf` fájllal:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

A kapcsolat a fájlról kapja a nevét. A NetworkManager engedélyezi az automatikus csatlakozást az importált alagúthoz. Egy olyan kapcsolathoz, amelyet kézzel szeretnél indítani, futtasd az `nmcli connection modify work connection.autoconnect no` parancsot. Tartsd privátban az eredeti konfigurációs fájlt, mert tartalmazza a privát kulcsodat.

Az **OpenVPN** esetében először a NetworkManager bővítményére van szükség, amely nincs előtelepítve:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

A `--ask` rákérdez a felhasználónévre és a jelszóra, ha a VPN kéri őket. Az `nmtui` is be- és kikapcsolhatja mindkét fajtát, az _Activate a connection_ alatt.

## Amikor leáll

Újraindítás előtt próbáld meg önmagában újraindítani a problémás részt: _Update > Hardware > Wi-Fi_ az Omarchy menüben. Lásd: [hibaelhárítás](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Annak ellenőrzéséhez, hogy a Wi-Fi- és Bluetooth-hardver egyáltalán működik-e, futtasd az `omarchy rollcall` parancsot. Lásd: [minden hardverem működik?](50-troubleshooting.md#is-all-my-hardware-working).
