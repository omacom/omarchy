# Mac támogatás

## Omarchy Apple Siliconra

Az Omarchy for Apple Silicon az Omacom hivatalos megoldása, amely először az Omarchy 4.5 verzióval jelent meg. A macOS mellé települ, és a Mac indításakor választhatsz a kettő között.

Kaptál értesítést az Omarchy Macről? Ugrás ide: [Omarchy Macről érkezőknek](#coming-from-omarchy-mac).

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

Az M4-es és újabb Macek még nem támogatottak. Az M4 támogatása tesztelés alatt áll az edge csatornán, és ez következik. A telepítő ellenőrzi a Macedet, mielőtt bármit megváltoztatna.

Bármely Apple Silicon Macen, beleértve az M4-es és újabb modelleket is, futtathatod az Omarchyt virtuális gépben a [Try Omarchy](https://github.com/omacom/try-omarchy) segítségével.

### Amire szükséged van

- macOS 15 Sequoia vagy újabb, és rendszergazdai fiók
- Szabad lemezterület az Omarchy számára. A telepítő javasol egy méretet, és hagyja, hogy módosítsd.
- Biztonsági mentés a Macedről, áramellátás és internetkapcsolat. A telepítés több gigabájtot tölt le.

### Telepítés

A telepítést a macOS-ből végzed. Telepítsd az Omarchy Installert a [Homebrew](https://brew.sh) segítségével:

```sh
brew install omacom/mac/omarchy
```

Vagy töltsd le az Omarchy Installert az [omarchy.org](https://omarchy.org/#install) oldalról, és nyisd meg.

A telepítő ellenőrzi a Macedet, megmutatja a tervet, és helyet csinál az Omarchynak a macOS-partíció zsugorításával. A macOS a lemezen marad, és nincs szükség USB-meghajtóra. Amikor az első szakasz kész, végigvezet a beállítás befejezésén a macOS Recoveryben: állítsd le a gépet, tartsd nyomva a bekapcsológombot, amíg meg nem jelenik a "Loading startup options" felirat, válaszd az Omarchyt, és kövesd a lépéseket.

Első indításkor az Omarchy kér egy jelszót, amely titkosítja a lemezét. Nincs helyreállítási kulcs: ha elfelejted a jelszót, az Omarchy-fájljaid nem állíthatók helyre.

Ha később váltani szeretnél az Omarchy és a macOS között, állítsd le a gépet, majd tartsd nyomva a bekapcsológombot, amíg meg nem jelennek az indítási lehetőségek, és válassz egyet.

### Omarchy Macről érkezőknek

Az Omarchy Mac mostantól az Omarchy for Apple Silicon része, és minden Mac támogatott, amelyen futott. A jelenlegi telepítésed továbbra is fut, és a rendszercsomagjai továbbra is frissülnek, de több Omarchy-frissítést nem kap. Nincs határidő és nincs helyben végrehajtható frissítés: biztonsági mentést készítesz, eltávolítod a régi telepítést, frissen telepítesz, és visszaállítasz. A 2–5. lépés a macOS-ben történik, ezért még újraindítás előtt nyisd meg ezt az oldalt a telefonodon.

1. **Készíts biztonsági mentést az Omarchyból, a Macen kívülre.** A régi telepítés eltávolítása törli azt, és a macOS nem tudja olvasni az Omarchy lemezét. Másold a home mappádat egy külső meghajtóra vagy egy másik számítógépre, beleértve az SSH- és GPG-kulcsokat, a böngészőprofilokat és a még nem pusholt munkát. Mentsd el a csomaglistádat a `pacman -Qqe > ~/packages.txt` paranccsal. Készíts biztonsági mentést a macOS-ről is, mivel az eltávolítás és a telepítés is átméretezi a lemezét.
2. **Indítsd el a Macedet macOS-ben.** Állítsd le, tartsd nyomva a bekapcsológombot, amíg meg nem jelennek az indítási lehetőségek, és válaszd a macOS-t.
3. **Telepítsd az Omarchy Installert** a [Telepítés](#installing) részben leírtak szerint.
4. **Távolítsd el a régi telepítést.** Nyisd meg az Omarchy Installert, és válaszd az Installation > Remove Omarchy lehetőséget. Megmutatja, mit fog törölni, és visszaadja a területet a macOS-nek. Ha nem ismeri fel a telepítésedet, leáll anélkül, hogy megváltoztatná a lemezt. Kérj segítséget a [Discord](https://discord.gg/tXFUdasqhY) felületén, ahelyett hogy kézzel törölnéd a partíciókat, ami a macOS-t is törölheti.
5. **Telepítsd az Omarchy for Apple Silicont** a telepítővel.
6. **Állítsd vissza a fájljaidat.** A beállításaidat darabonként hozd vissza, ahelyett hogy a teljes `~/.config` mappát az új alapértelmezések fölé másolnád, mivel a régi beállítások felülírhatják azokat.

### Jó tudni

- M1-es és M2-es MacBookokon a fedél felnyitásával vagy a bekapcsológomb megnyomásával ébreszd fel a gépet alvó állapotból.
- Az Omarchy for Apple Siliconnak stabil csatornája van, mint minden más Omarchy-gépnek. Az Omarchy menüben az _Update > Channel_ alatt válthatsz.
- Kérdések vagy problémák: kérdezz a [Discord](https://discord.gg/tXFUdasqhY) felületünkön.

A [telepítő README-je](https://github.com/omacom/omarchy-mac-installer#readme) foglalkozik a kiadási csatornákkal, a telepítő frissítésével és az Omarchy eltávolításával.

## Intel Macek

Egy egyszerű tesztben 36%-os teljesítménynövekedést tudtunk elérni egy 2019-es MacBook Prón pusztán az Omarchy telepítésével.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Az Omarchy telepítése Macre

Az Omarchy jelenleg csak egyedüli telepített operációs rendszerként támogatott. A telepítés során a meghajtó törlődik, és a macOS többé nem lesz indítható.

Később még mindig visszaállíthatod az Internet Recovery segítségével, ha szeretnéd.

Ennek a résznek a kedvéért feltételezzük, hogy már átnézted az [Első lépések](02-getting-started.md) részt, és készen áll az USB-meghajtód. Ha nem, menj és tedd meg most.

#### A Secure Boot letiltása

Le kell tiltani az Apple Secure Boot funkcióját ahhoz, hogy elindíthasd a bootolható USB-t, valamint az operációs rendszert. A letiltásához tedd a következőket:

1. Kapcsold ki a Macedet
2. Kapcsold be, és _azonnal_ tartsd nyomva a Command-R billentyűkombinációt, amíg meg nem jelenik a betöltőképernyő
3. Válaszd ki a felhasználódat, és add meg a jelszavadat, ha a rendszer kéri
4. Amint a helyreállítási képernyőre érsz, válaszd a **Utilities > Startup Security Utility** lehetőséget a menüsorból
5. Add meg a jelszavadat, amikor hitelesítésre kér
6. Válaszd a "No Security" lehetőséget a Secure Boot beállításai közül
7. Válaszd az "Allow booting from external or removable media" lehetőséget az External Boot beállításai közül

#### A telepítés megkezdése

1. Helyezd be az USB-meghajtót
2. Indítsd újra a Macedet, és _azonnal_ tartsd nyomva az Option billentyűt, amíg meg nem jelenik a bootolható eszközök képernyője
3. Válaszd a narancssárga EFI Boot eszközt
4. Folytasd a [telepítést a szokásos módon](02-getting-started.md)

A telepítő észleli a Mac hardverét, és automatikusan alkalmazza a szükséges javításokat: a Broadcom Wi-Fi-illesztőprogramokat és firmware-t, a FaceTime HD kamera illesztőprogramját a Broadcom 1570-nel rendelkező gépeken (ennek firmware-e az Apple-től töltődik le, amint a Mac online lesz, mivel a telepítő offline működik), az SPI-billentyűzet illesztőprogramját azokon a MacBook-modelleken, amelyeknek szükségük van rá, és egy NVMe-felfüggesztési javítást ugyanezekhez a modellekhez.

### Ismert korlátozások

A közösség tagjai folyamatosan dolgoznak ezeknek a kihívásoknak a megoldásán, ezért ha ezek problémát okoznak neked, csatlakozz a #omarchy-on-other csatornához a [Discord](https://discord.gg/tXFUdasqhY) felületünkön, és nézd meg, vannak-e naprakész módszerek a megoldásukra.

#### FaceTime HD kamera

A kameraillesztő megakasztja a gépet, ha be van töltve, amikor a Mac hibernál, ezért először eltávolítják. Nem távolítható el, amíg egy alkalmazás nyitva tartja a kamerát, ezért a hibernálás megszakad egy értesítéssel, amely megnevezi az alkalmazást: zárd be, és hibernálj újra. Ez magában foglalja a kritikus akkumulátorszintnél történő automatikus hibernálást, valamint a suspend-then-hibernate módot is, amelyet a rendszer még a felfüggesztés előtt elutasít. A szokásos felfüggesztést maga az illesztőprogram utasítja el, amíg a kamera nyitva van, értesítés nélkül.

A kamera firmware-e az Apple-től töltődik le, ezért a kamera csak akkor működik, ha a Mac már volt online. A letöltés indításkor kezdődik, és 15 percenként újrapróbálkozik, amíg a hálózat a probléma; ha az Apple fájlja megváltozott, leáll, és Omarchy-frissítésre vár. Ha a kamera nem jelenik meg, a `journalctl -u facetimehd-firmware-fetcher` megmondja, miért, a `sudo systemctl restart facetimehd-firmware-fetcher` újrapróbálja, és egy újraindítás betölti az illesztőprogramot, ha a letöltés befejeződött, de a kamera még mindig nincs ott.

#### T1 chippel rendelkező eszközök

Az Apple T1 chipet 2016 végén mutatták be, és kizárólag a Touch Barral rendelkező első generációs MacBook Pro modellekben használták.
- MacBook Pro 13 hüvelykes (2016, két Thunderbolt 3 port) – Modell: A1706
- MacBook Pro 13 hüvelykes (2016, négy Thunderbolt 3 port) – Modell: A1708
- MacBook Pro 15 hüvelykes (2016) – Modell: A1707

#### Ismert hibák

- A Touch Bar nem működik
- A hang nem működik

#### T2 chippel rendelkező eszközök

Az Apple T2 Security Chipet 2017-ben mutatták be. A T2 chipet megszüntették az Apple Siliconra (M-szériás chipekre) való átállással, amely 2020-ban kezdődött.

- iMac Pro (2017) – Modell: A1862
- MacBook Pro 13 hüvelykes (2018, négy Thunderbolt 3 port) – Modell: A1989
- MacBook Pro 15 hüvelykes (2018) – Modell: A1990
- MacBook Air (Retina, 13 hüvelykes, 2018) – Modell: A1932
- Mac mini (2018) – Modell: A1998
- MacBook Pro 13 hüvelykes (2019, két Thunderbolt 3 port) – Modell: A2159
- MacBook Pro 13 hüvelykes (2019, négy Thunderbolt 3 port) – Modell: A2178
- MacBook Pro 15 hüvelykes (2019) – Modell: A1990
- iMac (Retina 5K, 27 hüvelykes, 2020) – Modell: A2115 (iMac20,1 és iMac20,2)
- MacBook Pro 13 hüvelykes (2020, két Thunderbolt 3 port) – Modell: A2265
- MacBook Pro 15 hüvelykes (2020) – Modell: A1990

Ezeken a modelleken a telepítő automatikusan beállítja a javított `linux-t2` kernelt, a T2 hangkonfigurációt, az Apple Broadcom Wi-Fi/Bluetooth firmware-ét és a ventilátorvezérlést a `t2fanrd` segítségével. A Touch Bar a kernel beépített, Boot Camp-stílusú támogatásával működik.

#### iMac Retina 5K (2017)

A 2017-es 27 hüvelykes iMacben nincs T2 chip, ezért a telepítő a többi Intel Machez hasonlóan állítja be.

- iMac (Retina 5K, 27 hüvelykes, 2017) – Modell: A1419

#### Ismert hibák

- A kijelző nem a natív 5120×2880 felbontásán fut: a panel két csempéből áll, és az alap illesztőprogram csak az egyiket világítja meg
- A hang nem működik
- A fényerő-szabályozásnak nincs hatása
- Az alvó állapot megakasztja a gépet; csak a ki- és bekapcsolás állítja helyre

Ehhez a modellhez készült közösségi javító javítja a kijelzőt, a hangot és a fényerőt: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
