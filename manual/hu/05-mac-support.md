# Mac-támogatás

Az Omarchy mindkét fajta Macen fut, de a két telepítésben kevés a közös:

- Az **[Apple Silicon Mac-ek](#omarchy-for-apple-silicon)** (M1, M2, M3 és a MacBook Neo) macOS alól telepíthetők, és az Omarchy a macOS mellett él.
- Az **[Intel Mac-ek](#intel-macs)** USB-meghajtóról telepíthetők, akárcsak egy PC-n, és az Omarchy felváltja a macOS-t.

Értesítést kaptál az Omarchy Macről? Ugorj ide: [Omarchy Macről érkezőknek](#coming-from-omarchy-mac).

## Omarchy Apple Siliconra

Az Apple Siliconra készült Omarchy hivatalos Omacom-megoldás. A macOS mellé települ, és a Mac indulásakor választhatsz a kettő közül.

Ezeken a Maceken fut:

| Mac | Chipek |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Az M4-es és újabb Macek még nem támogatottak. Az M4 támogatása az edge csatornán már tesztelés alatt áll, és következik. A telepítő ellenőrzi a Macedet, mielőtt bármit megváltoztatna.

Bármely Apple Silicon Macen, az M4-es és újabb modelleket is beleértve, virtuális gépben is futtathatod az Omarchy-t a [Try Omarchy](https://github.com/omacom/try-omarchy) segítségével.

### Amire szükséged lesz

- macOS 15 Sequoia vagy újabb, és egy rendszergazdai fiók
- Szabad lemezterület az Omarchy számára. A telepítő javasol egy méretet, és hagyja, hogy módosítsd.
- Biztonsági mentés a Macedről, áramellátás és internetkapcsolat. A telepítés több gigabájtot tölt le.

### Telepítés

A telepítést macOS alól végzed. A macOS a lemezen marad, és nincs szükség USB-meghajtóra.

1. Szerezd be az Omarchy Installert. Telepítsd [Homebrew](https://brew.sh) segítségével:

   ```sh
   brew install omacom/mac/omarchy
   ```

   Vagy töltsd le az [omarchy.org](https://omarchy.org/#install) oldalról, és nyisd meg.

2. Futtasd a telepítőt. Ellenőrzi a Macedet, megmutatja a tervet, és helyet csinál az Omarchy számára a macOS-partíció zsugorításával.
3. Amikor az első szakasz kész, fejezd be a beállítást a macOS Recoveryben, ahogy a telepítő végigvezet rajta: kapcsold ki a gépet, tartsd nyomva a bekapcsológombot, amíg meg nem jelenik a „Loading startup options” felirat, válaszd az Omarchy-t, és kövesd a lépéseket.
4. Első induláskor válaszd ki azt a jelszót, amely az Omarchy lemezét titkosítja. Nincs helyreállítási kulcs: ha elfelejted a jelszót, az Omarchy-fájljaidat nem lehet visszaállítani.

### Váltás az Omarchy és a macOS között

Kapcsold ki a gépet, majd tartsd nyomva a bekapcsológombot, amíg meg nem jelennek az indítási lehetőségek, és válassz egyet.

### Jó tudni

- M1 és M2 MacBookokon a fedél felnyitásával vagy a bekapcsológomb megnyomásával ébresztheted fel a gépet alvó állapotból.
- Az új telepítések az edge [csatornán](47-updates.md#four-channels) indulnak. Van stabil csatorna is, ahogy minden más Omarchy-gépen: az Omarchy menüben az _Update > Channel_ alatt válthatsz.
- A hibernálás és a Secure Boot Apple Silicon Maceken nem érhető el.
- Kérdések vagy problémák: kérdezz a [Discordon](https://discord.gg/tXFUdasqhY).

A [telepítő README-je](https://github.com/omacom/omarchy-mac-installer#readme) kitér a kiadási csatornákra, a telepítő frissítésére és az Omarchy eltávolítására.

## Intel Mac-ek

Egy egyszerű tesztben egy 2019-es MacBook Pro 36%-os teljesítménynövekedést ért el pusztán az Omarchy telepítésével.

![Ugyanaz a tesztcsomag macOS alatt 396 másodperc, Omarchy alatt 253 másodperc alatt végez](images/macbook-omarchy.webp)

Intel Macen az Omarchy-nak kell lennie az **egyetlen** telepített operációs rendszernek. A telepítés során a meghajtót töröljük, és a macOS többé nem lesz indítható. Később azért még visszaállíthatod a macOS-t az Internet Recovery segítségével, ha szeretnéd.

### Telepítés Intel Macre

Előbb olvasd el az [Omarchy telepítése](02-getting-started.md) részt, és legyen kéznél az USB-meghajtód a x86 ISO-val. Ezután két Mac-specifikus rész következik: hagyni, hogy a Mac USB-ről induljon, és elindulni a meghajtóról.

#### 1. A Secure Boot kikapcsolása

Az Apple Secure Bootnak ki kell kapcsolva lennie ahhoz, hogy mind az USB-meghajtó, mind maga az Omarchy elindulhasson:

1. Kapcsold ki a Macedet.
2. Kapcsold be, és _azonnal_ nyomd meg és tartsd nyomva a `Cmd + R` billentyűkombinációt, amíg meg nem jelenik a betöltőképernyő.
3. Válaszd ki a felhasználódat, és add meg a jelszavadat, ha a rendszer kéri.
4. Amint a helyreállítási képernyőn vagy, válaszd a menüsávban az _Utilities > Startup Security Utility_ lehetőséget.
5. Add meg a jelszavadat, amikor a rendszer hitelesítésre kér.
6. Válaszd a **No Security** lehetőséget a Secure Boot beállításai közül.
7. Válaszd az **Allow booting from external or removable media** lehetőséget az External Boot beállításai közül.

#### 2. A telepítés elindítása

1. Helyezd be az USB-meghajtót.
2. Indítsd újra a Macedet, és _azonnal_ nyomd meg és tartsd nyomva az `Option` billentyűt, amíg meg nem jelenik az indítóeszközök képernyője.
3. Válaszd a narancssárga EFI Boot eszközt.
4. Folytasd a [szokásos telepítéssel](02-getting-started.md).

A telepítő felismeri a Mac-hardvert, és automatikusan alkalmazza a szükséges javításokat:

- Broadcom Wi-Fi illesztőprogramok és firmware.
- A FaceTime HD kamera illesztőprogramja a Broadcom 1570-nel szerelt gépeken. A firmware-ét az Apple-től tölti le, amint a Mac online állapotba kerül, mivel a telepítő offline működik.
- Az SPI-billentyűzet illesztőprogramja azokon a MacBook modelleken, amelyeknek szükségük van rá, és egy NVMe-felfüggesztési javítás ugyanezekhez a modellekhez.

### Mely Intel Mac-ek működnek, és mennyire jól

Az, hogy mi működik, leginkább attól függ, milyen Apple biztonsági chip van a Macben.

| Mac | Modell | Chip | Mire számíthatsz |
| --- | --- | --- | --- |
| MacBook Pro 13 hüvelykes (2011) | A1278 (MacBookPro8,1) | Nincs | Automatikusan beállítva |
| MacBook Pro 13 hüvelykes (2016, két Thunderbolt 3 port) | A1706 | T1 | A Touch Bar és a hang nem működik |
| MacBook Pro 13 hüvelykes (2016, négy Thunderbolt 3 port) | A1708 | T1 | A Touch Bar és a hang nem működik |
| MacBook Pro 15 hüvelykes (2016) | A1707 | T1 | A Touch Bar és a hang nem működik |
| iMac (Retina 5K, 27 hüvelykes, 2017) | A1419 | Nincs | Lásd [alább](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Automatikusan beállítva |
| MacBook Pro 13 hüvelykes (2018, négy Thunderbolt 3 port) | A1989 | T2 | Automatikusan beállítva |
| MacBook Pro 15 hüvelykes (2018) | A1990 | T2 | Automatikusan beállítva |
| MacBook Air (Retina, 13 hüvelykes, 2018) | A1932 | T2 | Automatikusan beállítva |
| Mac mini (2018) | A1998 | T2 | Automatikusan beállítva |
| MacBook Pro 13 hüvelykes (2019, két Thunderbolt 3 port) | A2159 | T2 | Automatikusan beállítva |
| MacBook Pro 13 hüvelykes (2019, négy Thunderbolt 3 port) | A2178 | T2 | Automatikusan beállítva |
| MacBook Pro 15 hüvelykes (2019) | A1990 | T2 | Automatikusan beállítva |
| iMac (Retina 5K, 27 hüvelykes, 2020) | A2115 (iMac20,1 és iMac20,2) | T2 | Automatikusan beállítva |
| MacBook Pro 13 hüvelykes (2020, két Thunderbolt 3 port) | A2265 | T2 | Automatikusan beállítva |
| MacBook Pro 15 hüvelykes (2020) | A1990 | T2 | Automatikusan beállítva |

A T1 chipet csak az első generációs, Touch Barral szerelt MacBook Pro modellekben használták, 2016 végétől. A T2 chip 2017-ben követte, és az Apple Siliconra való 2020-as átállásig tartott ki.

T2-es modelleken a telepítő automatikusan beállítja a patchelt `linux-t2` kernelt, a T2 hangkonfigurációt, az Apple Broadcom Wi-Fi/Bluetooth firmware-ét és a ventilátorvezérlést a `t2fanrd` segítségével. A Touch Bar a kernel beépített, Boot Camp-stílusú támogatásával fut.

A közösség folyamatosan dolgozik a fennmaradó hiányosságokon, ezért ha valamelyik problémát jelent számodra, csatlakozz a #omarchy-on-other csatornához a [Discordon](https://discord.gg/tXFUdasqhY), és nézd meg, van-e naprakész javítás.

#### iMac Retina 5K (2017)

A 2017-es, 27 hüvelykes iMacben nincs T2 chip, ezért a telepítő a többi Intel Machez hasonlóan állítja be. Ezek az ismert problémái:

- A kijelző nem a natív 5120×2880-as felbontásán fut: a panel két csempéből áll, és az alap illesztőprogram csak az egyiket világítja meg.
- A hang nem működik.
- A fényerőszabályozásnak nincs hatása.
- Az alvó állapot lefagyasztja a gépet, és csak egy ki- és bekapcsolási ciklus hozza helyre.

Ehhez a modellhez egy közösségi patcheelő javítja a kijelzőt, a hangot és a fényerőt: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### A FaceTime HD kamera

Két dolgot érdemes tudni az Intel Mac-ek beépített kamerájáról:

**Csak akkor működik, ha a Mac már volt online.** A kamera firmware-ét az Apple-től tölti le a gép. A letöltés induláskor kezdődik, és 15 percenként újrapróbálkozik, amíg a hálózat a probléma; ha az Apple fájlja megváltozott, leáll, és megvár egy Omarchy-frissítést. Ha a kamera nem jelenik meg:

| Parancs | Mit csinál |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Megmondja, miért hiúsult meg a letöltés |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Újra megpróbálja a letöltést |

Ha a letöltés befejeződött, de a kamera még mindig nincs ott, indítsd újra a gépet az illesztőprogram betöltéséhez.

**Zárd be a kameraalkalmazásokat, mielőtt hibernálsz.** A kamera illesztőprogramja lefagyasztja a gépet, ha be van töltve, amikor a Mac hibernál, ezért az Omarchy előbb eltávolítja, és nem lehet eltávolítani, amíg egy alkalmazás nyitva tartja a kamerát. Ilyenkor a hibernálás egy értesítéssel szakad meg, amely megnevezi az alkalmazást: zárd be, és hibernálj újra. Ez vonatkozik a kritikus akkumulátorszintnél történő automatikus hibernálásra is, valamint a suspend-then-hibernate módra, amelyet a rendszer még a felfüggesztés előtt elutasít. A szokásos felfüggesztést maga az illesztőprogram utasítja el, amíg a kamera nyitva van, értesítés nélkül.

## Omarchy Macről érkezőknek

Az Omarchy Mac, az Apple Silicon Mac-ekre készült korábbi Omarchy most az Apple Siliconra készült Omarchy része, és minden Mac támogatott, amelyen futott. A jelenlegi telepítésed tovább fut, és a rendszercsomagjai továbbra is frissülnek, de Omarchy-frissítéseket már nem kap.

Nincs határidő és nincs helyben történő frissítés: biztonsági mentést készítesz, eltávolítod a régi telepítést, frissen telepítesz, és visszaállítasz. A 2–5. lépések macOS-ben történnek, ezért az újraindítás előtt nyisd meg ezt az oldalt a telefonodon.

1. **Készíts biztonsági mentést az Omarchy alól, a Macen kívülre.** A régi telepítés eltávolítása törli azt, és a macOS nem tudja olvasni az Omarchy lemezét. Másold a saját mappádat egy külső meghajtóra vagy egy másik számítógépre, beleértve az SSH- és GPG-kulcsokat, a böngészőprofilokat és a fel nem töltött munkát. Mentsd el a csomaglistádat ezzel: `pacman -Qqe > ~/packages.txt`. A macOS-ről is készíts biztonsági mentést, mivel az eltávolítás és a telepítés is átméretezi a lemezét.
2. **Indítsd a Macedet macOS-ben.** Kapcsold ki, tartsd nyomva a bekapcsológombot, amíg meg nem jelennek az indítási lehetőségek, és válaszd a macOS-t.
3. **Telepítsd az Omarchy Installert** a [Telepítés](#installing) részben leírtak szerint.
4. **Távolítsd el a régi telepítést.** Nyisd meg az Omarchy Installert, és válaszd az _Installation > Remove Omarchy_ lehetőséget. Megmutatja, mit fog törölni, és visszaadja a helyet a macOS-nek. Ha nem ismeri fel a telepítésedet, megáll anélkül, hogy a lemezhez nyúlna. Kérj segítséget a [Discordon](https://discord.gg/tXFUdasqhY), ahelyett hogy kézzel törölnél partíciókat, mert azzal a macOS-t is törölheted.
5. **Telepítsd az Apple Siliconra készült Omarchy-t** a telepítővel.
6. **Állítsd vissza a fájljaidat.** A beállításaidat darabonként hozd vissza, ahelyett hogy a teljes `~/.config` mappát az új alapértelmezésekre másolnád, mivel a régi beállítások felülírhatják azokat.
