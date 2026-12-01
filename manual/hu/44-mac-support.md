# Mac-támogatás

## Omarchy Apple Siliconra

Az Omarchy for Apple Silicon hivatalos Omacom-megoldás, amely először az Omarchy 4.5 verzióval jelent meg. A macOS mellé települ, és a Mac indításakor választhatsz a kettő közül.

Kaptál értesítést az Omarchy Macről? Ugrás ide: [Áttérés az Omarchy Macről](#coming-from-omarchy-mac).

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

Az M4-es és újabb Macek még nem támogatottak. Az M4 támogatása tesztelés alatt áll az edge csatornán, és következik. A telepítő ellenőrzi a Macedet, mielőtt bármit módosítana.

Bármely Apple Silicon Macen, az M4-es és újabb modelleket is beleértve, virtuális gépben futtathatod az Omarchyt a [Try Omarchy](https://github.com/omacom/try-omarchy) segítségével.

### Amire szükséged van

- macOS 15 Sequoia vagy újabb, és egy rendszergazdai fiók
- Szabad lemezterület az Omarchy számára. A telepítő javasol egy méretet, és hagyja módosítani.
- Biztonsági mentés a Macedről, áramellátás és internetkapcsolat. A telepítés több gigabájtot letölt.

### Telepítés

A macOS-ből telepítesz. Telepítsd az Omarchy Installert a [Homebrew](https://brew.sh) segítségével:

```sh
brew install omacom/mac/omarchy
```

Vagy töltsd le az Omarchy Installert az [omarchy.org](https://omarchy.org/#install) oldalról, és nyisd meg.

A telepítő ellenőrzi a Macedet, megmutatja a tervet, és helyet csinál az Omarchynak a macOS-partíció zsugorításával. A macOS a lemezen marad, és nincs szükség USB-meghajtóra. Amikor az első szakasz kész, végigvezet a beállítás macOS Recoveryben történő befejezésén: kapcsold ki, tartsd nyomva a bekapcsológombot, amíg meg nem jelenik a „Loading startup options”, válaszd az Omarchyt, és kövesd a lépéseket.

Az első indításkor az Omarchy egy jelszót kér, amely titkosítja a lemezét. Nincs helyreállítási kulcs: ha elfelejted a jelszót, az Omarchy-fájljaid nem állíthatók helyre.

Ha később váltani akarsz az Omarchy és a macOS között, kapcsold ki, majd tartsd nyomva a bekapcsológombot, amíg meg nem jelennek az indítási lehetőségek, és válassz egyet.

### Áttérés az Omarchy Macről

Az Omarchy Mac most már az Omarchy for Apple Silicon része, és minden Mac támogatott, amelyen futott. A jelenlegi telepítésed tovább működik, és a rendszercsomagjai továbbra is frissülnek, de több Omarchy-frissítést nem kap. Nincs határidő és nincs helyben történő frissítés: biztonsági mentést készítesz, eltávolítod a régi telepítést, frissen telepítesz, és visszaállítasz. A 2–5. lépés macOS-ben történik, ezért újraindítás előtt nyisd meg ezt az oldalt a telefonodon.

1. **Készíts biztonsági mentést az Omarchy alól, a Macen kívülre.** A régi telepítés eltávolítása törli azt, és a macOS nem tudja olvasni az Omarchy-lemezt. Másold a saját mappádat egy külső meghajtóra vagy másik számítógépre, az SSH- és GPG-kulcsokkal, a böngészőprofilokkal és a fel nem töltött munkával együtt. Mentsd el a csomaglistádat a `pacman -Qqe > ~/packages.txt` paranccsal. Készíts biztonsági mentést a macOS-ről is, mivel az eltávolítás és a telepítés is átméretezi a lemezét.
2. **Indítsd a Macedet macOS-ben.** Kapcsold ki, tartsd nyomva a bekapcsológombot, amíg meg nem jelennek az indítási lehetőségek, és válaszd a macOS-t.
3. **Telepítsd az Omarchy Installert** a [Telepítés](#installing) részben leírtak szerint.
4. **Távolítsd el a régi telepítést.** Nyisd meg az Omarchy Installert, és válaszd az Installation > Remove Omarchy lehetőséget. Megmutatja, mit fog törölni, és visszaadja a helyet a macOS-nek. Ha nem ismeri fel a telepítésedet, a lemez módosítása nélkül leáll. Kérj segítséget a [Discord](https://discord.gg/tXFUdasqhY) szerveren, ahelyett hogy kézzel törölnél partíciókat, ami törölheti a macOS-t.
5. **Telepítsd az Omarchy for Apple Silicont** a telepítővel.
6. **Állítsd vissza a fájljaidat.** A beállításaidat részletekben hozd vissza, ahelyett hogy az összes `~/.config` tartalmat átmásolnád az új alapértelmezésekre, mivel a régi beállítások felülírhatják azokat.

### Jó tudni

- Az M1-es és M2-es MacBookokon a fedél felnyitásával vagy a bekapcsológomb megnyomásával ébresztheted fel a gépet alvó állapotból.
- Kérdések vagy problémák: kérdezz a [Discord](https://discord.gg/tXFUdasqhY) szerverünkön.

A [telepítő README-je](https://github.com/omacom/omarchy-mac-installer#readme) tárgyalja a kiadási csatornákat, a telepítő frissítését és az Omarchy eltávolítását.

## Intel Macek

Egy egyszerű tesztben 36%-os teljesítménynövekedést értünk el egy 2019-es MacBook Prón pusztán az Omarchy telepítésével.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Az Omarchy telepítése Macre

Az Omarchy jelenleg csak egyedüli OS-ként telepítve támogatott. A telepítés során a meghajtó törlődik, és a MacOS többé nem lesz indítható.

Később még visszaállíthatod az Internet Recovery segítségével, ha szeretnéd.

Ebben a részben feltételezzük, hogy már átnézted a [Getting Started](02-getting-started.md) útmutatót, és készen áll az USB-meghajtód. Ha nem, tedd meg most.

#### A Secure Boot letiltása

A bootolható USB, valamint az OS indításához le kell tiltani az Apple Secure Boot funkcióját. A letiltáshoz tedd a következőket:

1. Kapcsold ki a Macedet
2. Kapcsold be, és _azonnal_ nyomd meg és tartsd nyomva a Command-R billentyűket, amíg meg nem jelenik a betöltőképernyő
3. Válaszd ki a felhasználódat, és add meg a jelszavadat, ha a rendszer kéri
4. A helyreállítási képernyőn válaszd a menüsorból a **Utilities > Startup Security Utility** lehetőséget
5. A hitelesítéshez add meg a jelszavadat, amikor a rendszer kéri
6. Válaszd a „No Security” lehetőséget a Secure Boot beállításai közül
7. Válaszd az „Allow booting from external or removable media” lehetőséget az External Boot beállításai közül

#### A telepítés indítása

1. Helyezd be az USB-meghajtót
2. Indítsd újra a Macedet, és _azonnal_ nyomd meg és tartsd nyomva az Option billentyűt, amíg meg nem jelenik az indítóeszközök képernyője
3. Válaszd a narancssárga EFI Boot eszközt
4. Folytasd a [szokásos telepítéssel](02-getting-started.md)

A telepítő észleli a Mac hardverét, és automatikusan alkalmazza a szükséges javításokat: a Broadcom Wi-Fi illesztőprogramokat és firmware-t, a FaceTime HD kamera illesztőprogramját a Broadcom 1570-nel rendelkező gépeken (ennek firmware-e az Apple-től töltődik le, amint a Mac online állapotba kerül, mivel a telepítő offline működik), az SPI billentyűzet-illesztőprogramot azokon a MacBook modelleken, amelyeknek szükségük van rá, valamint egy NVMe felfüggesztési javítást ugyanezekhez a modellekhez.

### Ismert korlátozások

A közösség tagjai folyamatosan dolgoznak ezeknek a kihívásoknak a megoldásán, ezért ha ezek problémát jelentenek neked, csatlakozz az #omarchy-on-other csatornához a [Discord](https://discord.gg/tXFUdasqhY) szerverünkön, és nézd meg, vannak-e naprakész módszerek a megoldásukra.

#### FaceTime HD kamera

A kamera illesztőprogramja lefagyasztja a gépet, ha be van töltve, amikor a Mac hibernál, ezért előtte kiürítésre kerül. Nem üríthető ki, amíg egy alkalmazás nyitva tartja a kamerát, ezért a hibernálás megszakad egy értesítéssel, amely megnevezi az alkalmazást: zárd be, és hibernálj újra. Ez vonatkozik a kritikus akkumulátorszint esetén történő automatikus hibernálásra, valamint a suspend-then-hibernate folyamatra is, amely még a felfüggesztés előtt elutasításra kerül. A szokásos felfüggesztést maga az illesztőprogram utasítja el, amíg a kamera nyitva van, értesítés nélkül.

A kamera firmware-e az Apple-től töltődik le, ezért a kamera csak akkor működik, ha a Mac már volt online. A letöltés indításkor kezdődik, és 15 percenként újrapróbálkozik, amíg a hálózat a probléma; ha az Apple fájlja megváltozott, leáll, és Omarchy-frissítésre vár. Ha a kamera nem jelenik meg, a `journalctl -u facetimehd-firmware-fetcher` megmondja, miért, a `sudo systemctl restart facetimehd-firmware-fetcher` újrapróbálja, egy újraindítás pedig betölti az illesztőprogramot, ha a letöltés befejeződött, de a kamera még mindig nincs ott.

#### T1 chippel rendelkező eszközök

Az Apple T1 chip 2016 végén jelent meg, és kizárólag az első generációs, Touch Barral rendelkező MacBook Pro modellekben használták.
- MacBook Pro 13 hüvelykes (2016, két Thunderbolt 3 port) – Modell: A1706
- MacBook Pro 13 hüvelykes (2016, négy Thunderbolt 3 port) – Modell: A1708
- MacBook Pro 15 hüvelykes (2016) – Modell: A1707

#### Ismert problémák

- A Touch Bar nem működik
- A hang nem működik

#### T2 chippel rendelkező eszközök

Az Apple T2 Security Chip 2017-ben jelent meg. A T2 chipet az Apple siliconra (M-sorozatú chipekre) való átállással, 2020-tól kezdve, megszüntették.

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

Ezeken a modelleken a telepítő automatikusan beállítja a patchelt `linux-t2` kernelt, a T2 hangkonfigurációt, az Apple Broadcom Wi-Fi/Bluetooth firmware-ét és a ventilátorvezérlést a `t2fanrd` segítségével. A Touch Bar a kernel beépített, Boot Camp-stílusú támogatásával működik.

#### iMac Retina 5K (2017)

A 2017-es 27 hüvelykes iMacben nincs T2 chip, ezért a telepítő a többi Intel Machez hasonlóan állítja be.

- iMac (Retina 5K, 27 hüvelykes, 2017) – Modell: A1419

#### Ismert problémák

- A kijelző nem a natív 5120×2880 felbontásán fut: a panel két csempéből áll, és az alap illesztőprogram csak az egyiket világítja meg
- A hang nem működik
- A fényerő-szabályozásnak nincs hatása
- Az alvó állapot lefagyasztja a gépet; csak a ki- és bekapcsolás állítja helyre

Ehhez a modellhez egy közösségi patchelő javítja a kijelzőt, a hangot és a fényerőt: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
