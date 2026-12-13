# Mac-támogatás

Az Omarchy mindkét típusú Macen fut, de a két telepítésnek alig van köze egymáshoz:

- Az **[Apple Silicon Mac gépek](#omarchy-for-apple-silicon)** (M1, M2, M3 és a MacBook Neo) macOS-ből telepíthetők, és az Omarchy a macOS mellett él.
- Az **[Intel Mac gépek](#intel-macs)** USB-meghajtóról telepíthetők, akár egy PC-n, és az Omarchy felváltja a macOS-t.

Kaptál értesítést az Omarchy Macről? Ugorj ide: [Omarchy Macről érkezőknek](#coming-from-omarchy-mac).

## Omarchy Apple Siliconra

Az Omarchy Apple Siliconra az Omacom hivatalos megoldása. A macOS mellé települ, és a Mac indításakor választhatsz a kettő között.

Ezeken a Mac gépeken fut:

| Mac | Chipek |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Az M4-es és újabb Mac gépek még nem támogatottak. Az M4-támogatás az edge csatornán tesztelés alatt áll, és ez következik. A telepítő ellenőrzi a Macedet, mielőtt bármit módosítana.

Bármely Apple Silicon Macen, beleértve az M4-es és újabb gépeket is, futtathatod az Omarchyt virtuális gépben a [Try Omarchy](https://github.com/omacom/try-omarchy) segítségével.

### Amire szükséged van

- macOS 15 Sequoia vagy újabb, és egy rendszergazdai fiók
- Szabad lemezterület az Omarchy számára. A telepítő javasol egy méretet, és hagyja, hogy módosítsd.
- Biztonsági mentés a Macedről, áramellátás és internetkapcsolat. A telepítés több gigabájtot tölt le.

### Telepítés

macOS-ből telepítesz. A macOS a lemezen marad, és nincs szükség USB-meghajtóra.

1. Szerezd be az Omarchy Installert. Telepítsd a [Homebrew](https://brew.sh) segítségével:

   ```sh
   brew install omacom/mac/omarchy
   ```

   Vagy töltsd le az [omarchy.org](https://omarchy.org/#install) oldalról, és nyisd meg.

2. Futtasd a telepítőt. Ellenőrzi a Macedet, megmutatja a tervet, és helyet csinál az Omarchy számára a macOS-partíció zsugorításával.
3. Amikor az első szakasz kész, fejezd be a beállítást a macOS Recoveryben, ahogy a telepítő végigvezet: állítsd le a gépet, tartsd nyomva a bekapcsológombot, amíg meg nem jelenik a „Loading startup options” felirat, válaszd az Omarchyt, és kövesd a lépéseket.
4. Az első indításkor válaszd ki azt a jelszót, amely titkosítja az Omarchy lemezét. Nincs helyreállítási kulcs: ha elfelejted a jelszót, az Omarchy-fájljaid nem állíthatók helyre.

### Váltás az Omarchy és a macOS között

Állítsd le a gépet, majd tartsd nyomva a bekapcsológombot, amíg meg nem jelennek az indítási lehetőségek, és válassz egyet.

### Jó tudni

- M1-es és M2-es MacBookokon a fedél felnyitásával vagy a bekapcsológomb megnyomásával ébresztheted fel a gépet alvó állapotból.
- Az új telepítések az edge [csatornán](47-updates.md#four-channels) indulnak. Van stabil csatorna is, mint minden más Omarchy-gépen: az Omarchy menüben az _Update > Channel_ alatt válthatsz.
- A hibernálás és a Secure Boot nem érhető el Apple Silicon Mac gépeken.
- Kérdések vagy problémák: kérdezz a [Discordon](https://discord.gg/tXFUdasqhY).

A [telepítő README-je](https://github.com/omacom/omarchy-mac-installer#readme) ismerteti a kiadási csatornákat, a telepítő frissítését és az Omarchy eltávolítását.

## Intel Mac gépek

Egy egyszerű tesztben egy 2019-es MacBook Pro 36%-kal lett gyorsabb pusztán az Omarchy telepítésétől.

![Ugyanaz a tesztcsomag macOS-en 396 másodperc, Omarchy alatt 253 másodperc alatt végez](images/macbook-omarchy.webp)

Intel Macen az Omarchynak kell lennie az **egyetlen** telepített OS-nek. A telepítés során a meghajtó törlődik, és a macOS többé nem lesz indítható. Ha szeretnéd, később az Internet Recovery segítségével még visszaállíthatod a macOS-t.

### Telepítés Intel Macre

Először olvasd el [Az Omarchy telepítése](02-getting-started.md) részt, és készítsd elő az USB-meghajtódat az x86 ISO-val. Ezután két Mac-specifikus rész következik: engedélyezni, hogy a Mac USB-ről induljon, és elindulni a meghajtóról.

#### 1. A Secure Boot letiltása

Az Apple Secure Bootnak ki kell kapcsolva lennie ahhoz, hogy mind az USB-meghajtóról, mind magáról az Omarchyról el tudj indulni:

1. Kapcsold ki a Macedet.
2. Kapcsold be, és _azonnal_ nyomd meg és tartsd nyomva a `Cmd + R` billentyűkombinációt, amíg meg nem jelenik a betöltőképernyő.
3. Válaszd ki a felhasználódat, és add meg a jelszavadat, ha a rendszer kéri.
4. A helyreállítási képernyőn válaszd a menüsávban az _Utilities > Startup Security Utility_ lehetőséget.
5. Add meg a jelszavadat, amikor a rendszer hitelesítésre kér.
6. Válaszd a **No Security** lehetőséget a Secure Boot beállításai közül.
7. Válaszd az **Allow booting from external or removable media** lehetőséget az External Boot beállításai közül.

#### 2. A telepítés indítása

1. Helyezd be az USB-meghajtót.
2. Indítsd újra a Macedet, és _azonnal_ nyomd meg és tartsd nyomva az `Option` billentyűt, amíg meg nem jelenik az indítóeszközök képernyője.
3. Válaszd a narancssárga EFI Boot eszközt.
4. Folytasd a [telepítést a szokásos módon](02-getting-started.md).

A telepítő felismeri a Mac hardverét, és automatikusan alkalmazza a szükséges javításokat:

- Broadcom Wi-Fi illesztőprogramok és firmware.
- A FaceTime HD kamera illesztőprogramja a Broadcom 1570-nel rendelkező gépeken. A firmware-e az Apple-től töltődik le, amint a Mac online lesz, mivel a telepítő offline működik.
- Az SPI billentyűzet illesztőprogramja azokon a MacBook modelleken, amelyeknek szükségük van rá, valamint egy NVMe felfüggesztési javítás ugyanezekhez a modellekhez.

### Mely Intel Mac gépek működnek, és mennyire jól

Az, hogy mi működik, leginkább attól függ, milyen Apple biztonsági chip van a Macben.

| Mac | Modell | Chip | Mire számíthatsz |
| --- | --- | --- | --- |
| MacBook Pro 13 hüvelykes (2016, két Thunderbolt 3 port) | A1706 | T1 | A Touch Bar és a hang nem működik |
| MacBook Pro 13 hüvelykes (2016, négy Thunderbolt 3 port) | A1708 | T1 | A Touch Bar és a hang nem működik |
| MacBook Pro 15 hüvelykes (2016) | A1707 | T1 | A Touch Bar és a hang nem működik |
| iMac (Retina 5K, 27 hüvelykes, 2017) | A1419 | Nincs | Lásd [lent](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Automatikusan beállítódik |
| MacBook Pro 13 hüvelykes (2018, négy Thunderbolt 3 port) | A1989 | T2 | Automatikusan beállítódik |
| MacBook Pro 15 hüvelykes (2018) | A1990 | T2 | Automatikusan beállítódik |
| MacBook Air (Retina, 13 hüvelykes, 2018) | A1932 | T2 | Automatikusan beállítódik |
| Mac mini (2018) | A1998 | T2 | Automatikusan beállítódik |
| MacBook Pro 13 hüvelykes (2019, két Thunderbolt 3 port) | A2159 | T2 | Automatikusan beállítódik |
| MacBook Pro 13 hüvelykes (2019, négy Thunderbolt 3 port) | A2178 | T2 | Automatikusan beállítódik |
| MacBook Pro 15 hüvelykes (2019) | A1990 | T2 | Automatikusan beállítódik |
| iMac (Retina 5K, 27 hüvelykes, 2020) | A2115 (iMac20,1 és iMac20,2) | T2 | Automatikusan beállítódik |
| MacBook Pro 13 hüvelykes (2020, két Thunderbolt 3 port) | A2265 | T2 | Automatikusan beállítódik |
| MacBook Pro 15 hüvelykes (2020) | A1990 | T2 | Automatikusan beállítódik |

A T1 chipet csak az első generációs, Touch Barral rendelkező MacBook Pro modellekben használták, 2016 végétől. A T2 chip 2017-ben követte, és az Apple Siliconra való átállásig, 2020-ig maradt.

T2-es modelleken a telepítő automatikusan beállítja a javított `linux-t2` kernelt, a T2 hangkonfigurációt, az Apple Broadcom Wi-Fi/Bluetooth firmware-ét és a ventilátorvezérlést a `t2fanrd` segítségével. A Touch Bar a kernel beépített, Boot Camp-stílusú támogatásával működik.

A közösség folyamatosan dolgozik a fennmaradó hiányosságokon, ezért ha valamelyik problémát jelent számodra, csatlakozz a #omarchy-on-other csatornához a [Discordon](https://discord.gg/tXFUdasqhY), és nézd meg, van-e naprakész javítás.

#### iMac Retina 5K (2017)

A 2017-es 27 hüvelykes iMacben nincs T2 chip, ezért a telepítő a többi Intel Machez hasonlóan állítja be. Ezek az ismert problémái:

- A kijelző nem a natív 5120×2880 felbontásán fut: a panel két csempéből áll, és az alap illesztőprogram csak az egyiket világítja meg.
- A hang nem működik.
- A fényerőszabályozásnak nincs hatása.
- Az alvó állapot lefagyasztja a gépet, és csak a ki- és bekapcsolás hozza helyre.

Ehhez a modellhez egy közösségi javítóeszköz javítja a kijelzőt, a hangot és a fényerőt: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### A FaceTime HD kamera

Két dolgot érdemes tudni az Intel Mac gépek beépített kamerájáról:

**Csak akkor működik, ha a Mac már volt online.** A kamera firmware-e az Apple-től töltődik le. A letöltés indításkor kezdődik, és 15 percenként újrapróbálkozik, amíg a hálózat a probléma; ha az Apple fájlja megváltozott, leáll, és Omarchy-frissítésre vár. Ha a kamera nem jelenik meg:

| Parancs | Mit csinál |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Megmondja, miért hiúsult meg a letöltés |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Újra megpróbálja a letöltést |

Ha a letöltés befejeződött, de a kamera még mindig nincs ott, indítsd újra a gépet az illesztőprogram betöltéséhez.

**Zárd be a kameraalkalmazásokat, mielőtt hibernálsz.** A kamera illesztőprogramja lefagyasztja a gépet, ha be van töltve, amikor a Mac hibernál, ezért az Omarchy előbb eltávolítja, és nem távolítható el, amíg egy alkalmazás nyitva tartja a kamerát. Ilyenkor a hibernálás megszakad egy értesítéssel, amely megnevezi az alkalmazást: zárd be, és hibernálj újra. Ez magában foglalja a kritikus akkumulátorszintnél történő automatikus hibernálást, valamint a suspend-then-hibernate módot is, amelyet még a felfüggesztés előtt elutasít. A szokásos felfüggesztést maga az illesztőprogram utasítja el, amíg a kamera nyitva van, értesítés nélkül.

## Omarchy Macről érkezőknek

Az Omarchy Mac, az Apple Silicon Mac gépekre készült korábbi Omarchy, most már az Omarchy Apple Siliconra része, és minden Mac támogatott, amelyen futott. A jelenlegi telepítésed tovább fut, és a rendszercsomagjai továbbra is frissülnek, de több Omarchy-frissítést már nem kap.

Nincs határidő és nincs helyben történő frissítés: biztonsági mentést készítesz, eltávolítod a régi telepítést, frissen telepítesz, és visszaállítasz. A 2–5. lépés macOS-ben történik, ezért újraindítás előtt nyisd meg ezt az oldalt a telefonodon.

1. **Készíts biztonsági mentést az Omarchyból, a Macen kívülre.** A régi telepítés eltávolítása törli azt, és a macOS nem tudja olvasni az Omarchy lemezét. Másold a home mappádat egy külső meghajtóra vagy egy másik számítógépre, beleértve az SSH- és GPG-kulcsokat, a böngészőprofilokat és a még nem pusholt munkát is. Mentsd el a csomaglistádat ezzel: `pacman -Qqe > ~/packages.txt`. Készíts biztonsági mentést a macOS-ről is, mivel az eltávolítás és a telepítés is átméretezi a lemezét.
2. **Indítsd el a Macedet macOS-ben.** Állítsd le, tartsd nyomva a bekapcsológombot, amíg meg nem jelennek az indítási lehetőségek, és válaszd a macOS-t.
3. **Telepítsd az Omarchy Installert** a [Telepítés](#installing) részben leírtak szerint.
4. **Távolítsd el a régi telepítést.** Nyisd meg az Omarchy Installert, és válaszd az _Installation > Remove Omarchy_ lehetőséget. Megmutatja, mit fog törölni, és visszaadja a helyet a macOS-nek. Ha nem ismeri fel a telepítésedet, leáll anélkül, hogy módosítaná a lemezt. Kérj segítséget a [Discordon](https://discord.gg/tXFUdasqhY), ahelyett hogy kézzel törölnéd a partíciókat, ami törölheti a macOS-t.
5. **Telepítsd az Omarchy Apple Siliconra változatát** a telepítővel.
6. **Állítsd vissza a fájljaidat.** A beállításaidat darabonként hozd vissza, ahelyett hogy a teljes `~/.config` mappát az új alapértelmezésekre másolnád, mivel a régi beállítások felülírhatják azokat.
