# Hálózat

Wi-Fi-re csatlakozáshoz kattints a hálózati ikonra a [felső sávban](09-the-top-bar.md), vagy nyomd meg a `Super + Ctrl + N` billentyűkombinációt. Ez a panel megkeresi a Wi-Fi-hálózatokat, mutatja a jelerősséget, és csatlakozik. Az Ethernethez semmi sem kell: csak dugd be, és működik.

Ha inkább a terminálban maradnál, a `nmtui` ugyanezeket a vezérlőket adja, és van egy `omarchy network` parancscsoport is, amelyet [lent](#networking-from-the-terminal) tárgyalunk. Mindezek mögött a NetworkManager, a szokásos Linux hálózati szolgáltatás áll.

## Bejelentkezés szállodai és repülőtéri Wi-Fi-re

A szállodák, repülőterek és kávézók gyakran engednek csatlakozni a Wi-Fi-jükhöz, de letiltják az internetet, amíg be nem jelentkezel, vagy el nem fogadod a feltételeiket egy weboldalon. Az Omarchy észreveszi, ha egy hálózat ezt teszi.

1. Csatlakozz a hálózathoz a szokásos módon a hálózati panelről (`Super + Ctrl + N`).
2. A hálózat _Bejelentkezés szükséges_ jelölést kap, és a panel egy _Bejelentkezés a hálózatba_ gombot mutat. Kattints rá.
3. A hálózat bejelentkezési oldala egy kis lebegő ablakban nyílik meg. Jelentkezz be, vagy fogadd el a feltételeket.
4. Az ablak magától bezáródik, amint online vagy.

Ha [Tailscale](#tailscale) kilépési csomópontot használsz, az Omarchy szünetelteti azt, amíg bejelentkezel, mivel a bejelentkezési oldal nem érhető el az alagúton keresztül, és visszakapcsolja ugyanazt a kilépési csomópontot, amint online vagy. Egy értesítés jelzi, amikor mindkettőt megteszi.

Ha a panel ehelyett azt mondja, hogy _Korlátozott internet-hozzáférés_, akkor a hálózatnak nincs felajánlható bejelentkezési oldala. Csatlakozva van, de a mögötte lévő internet nem válaszol.

## A Wi-Fi-d megosztása

Ahelyett, hogy hangosan felolvasnál egy hosszú jelszót, futtasd az Omarchy menüben (`Super + Space`) a _Beállítás > Hálózat > QR-kód_ elemet, miközben Wi-Fi-n vagy. Ez egy QR-kódot tesz a képernyőre, amelyet bármely telefon kamerája be tud olvasni a csatlakozáshoz. Ez egyike azoknak a dolgoknak, amelyeket többször fogsz használni, mint gondolnád, ha egyszer tudod, hogy ott van.

Ha magára a jelszóra van szükséged, az `omarchy network password <interface>` kiírja azt.

## Munkahelyi és egyetemi Wi-Fi

Az eduroam vagy a munkahelyi Wi-Fi esetén kövesd az intézményed Linux beállítási utasításait. Használd az általa megadott kapcsolati profilt, vagy állítsd be a NetworkManagerben az általa megadott hitelesítési módszert, megbízható tanúsítványt és szervernevet.

Az Omarchy hálózati panel és a Wi-Fi parancsa képes PEAP/MSCHAPv2 profilt létrehozni egy felhasználónévből és jelmondatból. Mindkettő üresen hagyja a szerver tanúsítványának beállításait, így a számítógéped nem tudja ellenőrizni, hogy a hálózat az intézményedhez tartozik-e.

## Rejtett hálózatok

Az a hálózat, amely nem sugározza a nevét, nem lesz a listában, így név alapján csatlakozol hozzá a terminálból:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ha kéri, add meg a Wi-Fi jelszavát. A NetworkManager elmenti a kapcsolatot a következő alkalomra.

## Statikus IP Etherneten

Az Ethernet automatikusan kapja meg a címét. Ha fixre van szükséged, mondjuk egy szerverhez vagy egy DHCP nélküli hálózathoz, a terminálból állítsd be:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

Az `omarchy network ethernet dhcp` visszaállítja az automatikus címzést, az `omarchy network ethernet status` pedig mutatja a kapcsolat sebességét és az aktuális címet. Ha a `--dns` segítségével állítod be a DNS-t, a vezetékes profil megtartja ezt a beállítást. A rendszerszintű automatikus DNS visszaállításához válaszd a _Beállítás > Hálózat > DNS > DHCP_ elemet.

## Hálózatkezelés a terminálból

Minden, amit a hálózati panel tesz, elérhető parancsként is, és az ügynököd is ezt használja:

| Parancs | Mire való |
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

Ha a routered a 2.4GHz, 5GHz és 6GHz sávot ugyanazon a hálózati néven teszi elérhetővé, a laptopod néha a lassúhoz fog ragaszkodni. Az `omarchy network band` mutatja, melyik sávon vagy, az `omarchy network band 5` pedig rögzíti azt. Használd az `auto` értéket, hogy újra ő válasszon.

Ez a sávot rögzíti, nem egy konkrét hozzáférési pontot, így továbbra is normálisan barangolhatsz az AP-k között.

## Milyen gyors?

Az _Indító > Sebességteszt > Hálózat_ egy pár mérőórával méri a tényleges fel- és letöltési sebességedet. A terminálból ez az `omarchy network speedtest down` vagy `up`. Az Omarchy saját szolgáltatásával szemben mér, és csak a saját tesztátviteleit számolja, így az egyidejűleg futó más letöltések lelassíthatják az eredményt, de nem adódnak hozzá. (Abban a menüben mellette ott ül egy lemezsebesség-teszt is, ha a másik szűk keresztmetszetet méred.)

## A számítógéped átnevezése

A számítógéped neve az, amit a többi gép lát a hálózaton és a Tailscale-ben. A beállítás során választottad ki, és az Omarchy menüben a _Beállítás > Hálózat > Gépnév_ elemmel, vagy a terminálban az `omarchy setup hostname workshop` paranccsal változtatod meg.

Egy név betűket, számokat és kötőjeleket használhat, legfeljebb 63 karakter hosszúságban, és nem kezdődhet vagy végződhet kötőjellel.

## A tűzfal

A tűzfal alapértelmezés szerint be van kapcsolva, és minden bejövő forgalmat blokkol, egyetlen kivétellel: az 53317-es porttal, így a LocalSend fájlmegosztás (lásd [GUI-k](20-guis.md)) azonnal működik.

Az SSH, amellyel távolról jelentkezhetsz be erre a gépre, ki van kapcsolva, amíg be nem kapcsolod a _Beállítás > Biztonság > SSH > Bejelentkezések engedélyezése_ elemmel, amely elindítja a szolgáltatást, megnyitja a 22-es portot a brute force elleni sebességkorlátozással, és engedélyez egy kulcsot. A Docker is le van zárva, így a konténerek nem tehetik ki magukat véletlenül a világnak. A teljes történetért lásd a [biztonság](49-security.md#the-firewall) fejezetet.

## Tailscale

A [Tailscale](https://tailscale.com/) egy mesh VPN, amely egyszerűvé és biztonságossá teszi az összes számítógéped és szervered elérését az interneten keresztül. Telepítsd a _Telepítés > Szolgáltatás > Tailscale_ elemmel.

Ez egy Tailscale panelt ad a felső sávba, amely csatlakozik a tailnetedhez és leválaszt arról (ez a Tailscale neve a gépeid privát hálózatára), fiókot vált, és kilépési csomópontot választ. A saját gépeid és a Mullvad régiók egyaránt megjelennek abban a listában.

A panel a gépeidet is böngészi, és ott lakik a Taildrop, a Tailscale fájlküldője:

| Billentyű | A kiválasztott gépen |
| --- | --- |
| `s` | Fájlok küldése neki |
| `c` | Az IP-jének másolása |
| `n` | A nevének másolása |
| `d` | A teljes DNS-nevének másolása |

A terminálbeli megfelelője az `omarchy tailscale send <machine> [file...]`. A neked küldött fájlok automatikusan a `~/Downloads` mappába kerülnek, és az érkezésüket bejelentő értesítés megvárja, amíg rákattintasz a megnyitáshoz vagy elveted, így az a fájl, amely a távollétedben érkezik, még ott lesz, amikor visszajössz.

A telepítése egy webalkalmazást is ad a Tailscale adminisztrációs konzoljához.

### Egy másik tailnet elérése

A Tailscale egyszerre egy tailneten van, így a munkahelyi gépek elérése az otthoni tailnetedről ide-oda váltogatást jelent. Egy híd megkímél ettől. Válaszd ki a másik kapcsolatot a Tailscale panelben, és nyomd meg a `b` billentyűt (vagy a híd gombját), jelentkezz be abba a böngészőben, és a gépei SSH-n keresztül a `<machine>.<tailnet>.local` címen válaszolnak, miközben a Tailscale marad, ahol van:

```
ssh server.example.com.local
```

Ez mindenre kiterjed, ami ssh-n keresztül megy, mint a git, az rsync, az scp és a távoli terminálok. Az olyan Git-tárolók is működnek, mint a `https://server.example.com/app.git`, a szabványos porton. A weboldalaik a Chromium, a Chrome és a Brave böngészőben a saját nevükön nyílnak meg, mint a `https://server.example.com` vagy a gép `ts.net` neve, amint a böngésző a híd létrehozása után újraindul, amit az Omarchy felajánl, hogy megtesz helyetted. Amíg a híd nem működik, ezek az oldalak közvetlenül csatlakoznak, így akkor is megnyílnak, amikor maga a Tailscale azon a tailneten van. A híd a másik tailnetben saját gépeként jelenik meg, ennek a gépnek a nevével, a végén `-bridge` kiegészítéssel, és minden bejelentkezéskor újraindul, amíg újra meg nem nyomod a `b` billentyűt. Ez kijelentkezteti, ami offline állapotban hagyja a másik tailnet géplistájában, amíg valaki el nem távolítja az adminisztrációs konzolban. A gépei a panelben a Gépek alatt is megjelennek, azon a néven, amelyen az ssh eléri őket, és a Taildrop mindkét irányban működik ott a saját eszközeiddel: küldj nekik fájlokat a panelből, és amit ők küldenek a hídnak, az minden máshoz hasonlóan a `~/Downloads` mappába kerül. A terminálbeli megfelelője az `omarchy tailscale bridge add|remove|list`.

## Egyéb VPN-ek

A Tailscale és a NordVPN telepítővel rendelkezik a _Telepítés > Szolgáltatás_ alatt (lásd [kereskedelmi alkalmazások és szolgáltatások](22-commercial-apps-services.md)). Olyan VPN esetén, amelyet a munkáltatód vagy a szolgáltatód konfigurációs fájlként ad a kezedbe, a NetworkManagert közvetlenül a terminálból használod. A hálózati panel nem listázza a VPN-kapcsolatokat, így azok be- és kikapcsolása is ott történik.

A **WireGuard** nem igényel semmilyen telepítést. A kapott `.conf` fájllal:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

A kapcsolat a fájlról kapja a nevét. A NetworkManager engedélyezi az automatikus csatlakozást az importált alagúthoz. Olyan kapcsolathoz, amelyet kézzel szeretnél indítani, futtasd az `nmcli connection modify work connection.autoconnect no` parancsot. Tartsd privátként az eredeti konfigurációs fájlt, mert tartalmazza a privát kulcsodat.

Az **OpenVPN** előbb a NetworkManager bővítményét igényli, amely nincs előre telepítve:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

A `--ask` kéri a felhasználónevet és a jelszót, ha a VPN igényli őket. A `nmtui` is be- és ki tudja kapcsolni mindkét fajtát, a _Kapcsolat aktiválása_ alatt.

## Amikor nem működik tovább

Újraindítás előtt próbáld meg önmagában újraindítani a hibás részt: az Omarchy menüben a _Frissítés > Hardver > Wi-Fi_ elemet. Lásd a [hibaelhárítás](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working) fejezetet.

Annak ellenőrzéséhez, hogy a Wi-Fi és a Bluetooth hardver egyáltalán működik-e, futtasd az `omarchy rollcall` parancsot. Lásd: [működik minden hardverem?](50-troubleshooting.md#is-all-my-hardware-working).
