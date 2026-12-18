# Hálózat

Ha Wi-Fi-re szeretnél csatlakozni, kattints a hálózati ikonra a [felső sávban](09-the-top-bar.md), vagy nyomd meg a `Super + Ctrl + N` billentyűkombinációt. Ez a panel Wi-Fi-hálózatokat keres, megmutatja a jelerősséget, és csatlakozik. Az Ethernethez semmi sem kell: dugd be, és működik.

Ha inkább a terminálban maradnál, a `nmtui` ugyanazokat a vezérlőket adja, és van egy `omarchy network` parancscsoport is, amelyet [alább](#networking-from-the-terminal) tárgyalunk. Mindezek mögött a NetworkManager áll, a szokásos Linux hálózati szolgáltatás.

## Bejelentkezés szállodai és repülőtéri Wi-Fi-re

A szállodák, repülőterek és kávézók gyakran engednek csatlakozni a Wi-Fi-jükhöz, de letiltják az internetet, amíg be nem jelentkezel, vagy el nem fogadod a feltételeiket egy weboldalon. Az Omarchy észreveszi, amikor egy hálózat ezt teszi.

1. Csatlakozz a hálózathoz a szokásos módon a hálózati panelről (`Super + Ctrl + N`).
2. A hálózat _Bejelentkezés szükséges_ jelölést kap, és a panelen megjelenik egy _Bejelentkezés a hálózatba_ gomb. Kattints rá.
3. A hálózat bejelentkezési oldala egy kis lebegő ablakban nyílik meg. Jelentkezz be, vagy fogadd el a feltételeket.
4. Az ablak magától bezáródik, amint online vagy.

Ha [Tailscale](#tailscale) exit node-ot használsz, az Omarchy szünetelteti azt, amíg bejelentkezel, mivel a bejelentkezési oldal nem érhető el az alagúton keresztül, és visszakapcsolja ugyanazt az exit node-ot, amint online vagy. Értesítés jelzi, amikor mindkettőt megteszi.

Ha a panel ehelyett azt írja, hogy _Korlátozott internet-hozzáférés_, akkor a hálózatnak nincs felkínálható bejelentkezési oldala. Csatlakozva van, de a mögötte lévő internet nem válaszol.

## A Wi-Fi megosztása

Ahelyett, hogy hangosan felolvasnál egy hosszú jelszót, indítsd el a _Beállítás > Hálózat > QR Code_ menüpontot az Omarchy menüben (`Super + Space`), miközben Wi-Fi-n vagy. Ez egy QR-kódot tesz a képernyőre, amelyet bármely telefon kamerája beolvashat a csatlakozáshoz. Egyike azoknak a dolgoknak, amelyeket többször fogsz használni, mint gondolnád, ha egyszer tudod, hogy ott van.

Ha magára a jelszóra van szükséged, az `omarchy network password <interface>` kiírja azt.

## Munkahelyi és egyetemi Wi-Fi

Az eduroam vagy munkahelyi Wi-Fi esetén kövesd az intézményed Linuxos beállítási utasításait. Használd az általa biztosított kapcsolati profilt, vagy állítsd be a NetworkManagerben az általa megadott hitelesítési módszert, megbízható tanúsítványt és kiszolgálónevet.

Az Omarchy hálózati panelje és a Wi-Fi parancsa képes PEAP/MSCHAPv2 profilt létrehozni egy felhasználónévből és egy jelmondatból. Mindkettő üresen hagyja a kiszolgálótanúsítvány beállításait, így a számítógéped nem tudja ellenőrizni, hogy a hálózat valóban az intézményedhez tartozik-e.

## Rejtett hálózatok

Az a hálózat, amely nem sugározza a nevét, nem lesz ott a listában, így név alapján csatlakozol hozzá a terminálból:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Ha a rendszer kéri, add meg a Wi-Fi jelszót. A NetworkManager elmenti a kapcsolatot a következő alkalomra.

## Statikus IP Etherneten

Az Ethernet automatikusan kapja meg a címét. Ha fixre van szükséged, mondjuk egy kiszolgálóhoz vagy egy DHCP nélküli hálózathoz, állítsd be a terminálból:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

Az `omarchy network ethernet dhcp` visszaállítja az automatikus címzést, az `omarchy network ethernet status` pedig megmutatja a kapcsolat sebességét és az aktuális címet. Ha a `--dns` kapcsolóval DNS-t állítasz be, a vezetékes profil megtartja azt a beállítást. A rendszer egészére vonatkozó automatikus DNS visszaállításához válaszd a _Beállítás > Hálózat > DNS > DHCP_ menüpontot.

## Hálózatkezelés a terminálból

Mindennek, amit a hálózati panel tud, van parancsa, és az ügynököd is ezeket használja:

| Parancs | Mire való |
| --- | --- |
| `omarchy network wifi status` | Rádió, kapcsolat, jel, sáv és IP |
| `omarchy network wifi list --rescan` | Közeli hálózatok (a mentettekhez `--known`) |
| `omarchy network wifi connect <ssid>` | Csatlakozás egy hálózathoz |
| `omarchy network wifi disconnect` | Kilépés az aktuális hálózatból |
| `omarchy network wifi forget <ssid>` | Mentett hálózat törlése |
| `omarchy network wifi on`, `off`, `toggle` | A Wi-Fi-rádió |
| `omarchy network ethernet status` | Vezetékes interfészek, kapcsolat sebessége és IP |
| `omarchy network ethernet static`, `dhcp` | Fix vagy automatikus cím |

A legtöbbjükhöz add hozzá a `--json` kapcsolót olyan kimenetért, amelyet egy szkript olvasni tud.

## DNS

Az Omarchy azt a DNS-t használja, amelyet a hálózatod DHCP-n keresztül ad. Ezt az egész gépre felülírhatod a _Beállítás > Hálózat > DNS_ alatt, ahol a Cloudflare és a Google egy kattintásra van. Válaszd az _Egyéni_ lehetőséget a saját kiszolgálóid begépeléséhez.

A terminálból az `omarchy dns` kiírja az aktuális szolgáltatót, az `omarchy dns Cloudflare` pedig beállít egyet.

## A Wi-Fi-sáv rögzítése

Ha az útválasztód a 2.4GHz-et, az 5GHz-et és a 6GHz-et ugyanazon a hálózati néven kínálja, a laptopod néha a lassúhoz fog ragaszkodni. Az `omarchy network band` megmutatja, melyik sávon vagy, az `omarchy network band 5` pedig rögzíti azt. Használd az `auto` értéket, hogy újra ő választhasson.

Ez a sávot rögzíti, nem egy konkrét hozzáférési pontot, így továbbra is rendesen vándorolhatsz az AP-k között.

## Milyen gyors?

Az _Indítás > Sebességteszt > Hálózati sebességteszt_ egy pár számlappal méri a tényleges fel- és letöltési sebességedet. A terminálból ez az `omarchy network speedtest down` vagy az `up`. Az Omarchy saját szolgáltatásával szemben mér, és csak a saját tesztátviteleit számolja, így az egyidejűleg futó egyéb letöltések lassíthatják az eredményt, de nem adódnak hozzá. (Ott ül mellette abban a menüben egy lemezsebesség-teszt is, ha a másik szűk keresztmetszetet méred.)

## A számítógép átnevezése

A számítógéped neve az, amit a többi gép lát a hálózaton és a Tailscale-ben. A beállítás során választottad ki, és a _Beállítás > Hálózat > Hostname_ menüponttal változtathatod meg az Omarchy menüben, vagy az `omarchy setup hostname workshop` paranccsal egy terminálban.

Egy név betűket, számokat és kötőjeleket használhat, legfeljebb 63 karakter hosszú lehet, és nem kezdődhet vagy végződhet kötőjellel.

## A tűzfal

A tűzfal alapértelmezés szerint be van kapcsolva, és minden bejövő forgalmat blokkol, egy kivétellel: az 53317-es porttal, így a LocalSend fájlmegosztás (lásd: [GUI-k](20-guis.md)) azonnal működik.

Az SSH, amellyel távolról jelentkezhetsz be erre a gépre, ki van kapcsolva, amíg be nem kapcsolod a _Beállítás > Biztonság > SSH > SSH-bejelentkezések engedélyezése_ menüponttal, amely elindítja a szolgáltatást, a nyers erővel végrehajtott támadások elleni sebességkorlátozással megnyitja a 22-es portot, és engedélyez egy kulcsot. A Docker is le van zárva, így a konténerek nem tehetik ki magukat véletlenül a világnak. Az egész történetet lásd a [biztonság](49-security.md#the-firewall) részben.

## Tailscale

A [Tailscale](https://tailscale.com/) egy mesh VPN, amely egyszerűvé és biztonságossá teszi az összes számítógéped és kiszolgálód elérését az interneten keresztül. Telepítsd a _Telepítés > Szolgáltatás > Tailscale_ menüponttal.

Ez egy Tailscale panelt ad a felső sávba, amely csatlakoztatja és leválasztja a tailnetedet (ez a Tailscale elnevezése a gépeid magánhálózatára), fiókot vált, és exit node-ot választ. A saját gépeid és a Mullvad régiók egyaránt megjelennek abban a listában.

A panel a gépeidet is böngészi, és ott lakik a Taildrop, a Tailscale fájlküldője is:

| Billentyű | A kiválasztott gépen |
| --- | --- |
| `s` | Fájlok küldése neki |
| `c` | Az IP-jének másolása |
| `n` | A nevének másolása |
| `d` | A teljes DNS-nevének másolása |

A terminálos megfelelője az `omarchy tailscale send <machine> [file...]`. A neked küldött fájlok automatikusan a `~/Downloads` mappába érkeznek, és az érkezést jelző értesítés addig vár, amíg rá nem kattintasz a megnyitáshoz vagy el nem veted, így az a fájl, amely akkor érkezik, amikor távol vagy, akkor is ott lesz, amikor visszajössz.

A telepítése egy webalkalmazást is hozzáad a Tailscale adminisztrációs konzolhoz.

### Egy másik tailnet elérése

A Tailscale egyszerre egy tailneten van, így a munkahelyi gépek elérése az otthoni tailnetedről oda-vissza váltogatást jelent. Egy híd megkímél ettől. Válaszd ki a másik kapcsolatot a Tailscale panelen, és nyomd meg a `b` billentyűt (vagy a híd gombját), jelentkezz be rá a böngészőben, és a gépei ssh-n keresztül a `<machine>.<tailnet>.local` címen válaszolnak, miközben a Tailscale marad, ahol van:

```
ssh server.example.com.local
```

Ez mindenre kiterjed, ami ssh-n keresztül megy, például a gitre, az rsync-re, az scp-re és a távoli terminálokra. A webhelyei a Chromiumban, a Chrome-ban és a Brave-ben a saját nevükön nyílnak meg, például `https://server.example.com` vagy a gép `ts.net` neve alatt, amint a böngésző a hídképzés után újraindul, amit az Omarchy fel is ajánl neked. Amíg a híd le van állva, azok a webhelyek közvetlenül csatlakoznak, így akkor is megnyílnak, amikor maga a Tailscale van azon a tailneten. A híd a másik tailnetben saját gépként jelenik meg, erről a gépről elnevezve, a végén `-bridge` utótaggal, és minden bejelentkezéskor újra elindul, amíg újra meg nem nyomod a `b` billentyűt. Ez kijelentkezteti, ami offline állapotban hagyja a másik tailnet géplistájában, amíg valaki el nem távolítja az adminisztrációs konzolban. A gépei a panelben a Gépek alatt is megjelennek, azon a néven, amelyen az ssh eléri őket, és a Taildrop mindkét irányban működik ott a saját eszközeiddel: küldj nekik fájlokat a panelről, és amit ők küldenek a hídnak, az minden máshoz hasonlóan a `~/Downloads` mappába érkezik. A terminálos megfelelője az `omarchy tailscale bridge add|remove|list`.

## Egyéb VPN-ek

A Tailscale-nek és a NordVPN-nek telepítője van a _Telepítés > Szolgáltatás_ alatt (lásd: [kereskedelmi alkalmazások és szolgáltatások](22-commercial-apps-services.md)). Ahhoz a VPN-hez, amelyet a munkáltatód vagy a szolgáltatód konfigurációs fájlként ad át neked, közvetlenül a terminálból használod a NetworkManagert. A hálózati panel nem sorolja fel a VPN-kapcsolatokat, így a be- és kikapcsolásuk is ott történik.

A **WireGuard** esetében semmit sem kell telepíteni. A kapott `.conf` fájllal:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

A kapcsolat a fájlról kapja a nevét. A NetworkManager engedélyezi az automatikus csatlakozást az importált alagúthoz. Ahhoz a kapcsolathoz, amelyet kézzel szeretnél elindítani, futtasd az `nmcli connection modify work connection.autoconnect no` parancsot. Tartsd az eredeti konfigurációs fájlt bizalmasan, mert tartalmazza a privát kulcsodat.

Az **OpenVPN**-hez először a NetworkManager bővítménye kell, amely nincs előre telepítve:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

A `--ask` rákérdez a felhasználónévre és a jelszóra, ha a VPN kéri azokat. Az `nmtui` is be- és kikapcsolhatja mindkét fajtát, a _Kapcsolat aktiválása_ alatt.

## Amikor nem működik tovább

Újraindítás előtt próbáld meg önmagában újraindítani a hibás részt: _Frissítés > Hardver > Wi-Fi_ az Omarchy menüben. Lásd: [hibaelhárítás](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Annak ellenőrzéséhez, hogy a Wi-Fi- és Bluetooth-hardver egyáltalán működik-e, futtasd az `omarchy rollcall` parancsot. Lásd: [működik az összes hardverem?](50-troubleshooting.md#is-all-my-hardware-working).
