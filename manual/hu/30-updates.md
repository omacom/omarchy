# Frissítések

Az Omarchy és a csomagjaid az Omarchy menü _Frissítés > Omarchy_ pontján keresztül (`Super + Space`) tarthatók naprakészen.

Az Omarchy maga szokásos pacman-csomagokként települ az [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs) tárolóból, így a frissítés telepíti [a legújabb Omarchy kiadást](https://github.com/omacom/omarchy/releases), lefuttatja az esetlegesen függőben lévő migrációkat, hogy a rendszered szinkronba kerüljön a legújabb változattal, és frissíti az összes rendszercsomagot az [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) és az [AUR](https://aur.archlinux.org/) tárolóból (ha telepítettél bármilyen AUR-csomagot).

Amikor új kiadások érkeznek, egy környíl ikon jelenik meg az órád jobb oldalán. Kattints rá, és a frissítési folyamat elindul.

![update-available](images/update-available.webp)

### Négy csatorna

Az Omarchy négy csatornán keresztül frissül: stable, RC, edge és dev. Az új telepítések a stable csatornán indulnak (Apple Silicon esetén az edge csatornán, ahol a _Frissítés > Csatorna_ alatt választhatod a stable csatornát), amely a [hivatalos kiadásokat](https://github.com/omacom/omarchy/releases/), valamint a [stable Omarchy Arch mirrort](https://github.com/omacom-io/omarchy-mirror) követi, amely egy hónappal lemaradva követi a legújabbat, így még azelőtt elkaphatjuk az esetleges új inkompatibilitásokat, amelyek konfigurációs változtatásokat igényelnek, mielőtt problémát okoznának bárkinek.

De ha szeretnél segíteni ezeknek a lehetséges problémáknak a felderítésében, futhatsz az edge csatornán. Így az Omarchy-csomagjaid a legújabb fejlesztői buildeket követik, és a legújabb Arch-csomagokra is frissíthetsz, amint elérhetővé válnak. Csak akkor tedd ezt, ha tapasztalt Linux-felhasználó vagy, és tudod, hogyan kell helyreállítani egy problémás rendszert.

Minden új nagyobb kiadás előtt az RC csatornán végezzük el a végső ellenőrzést. Ha szívesen segítenél a végső simításokban, gyere és lógj velünk a Discordon a #omarchy-release-candidates csatornán.

Végül ott a dev csatorna, amely az Omarchyt közvetlenül a forráskód `~/omarchy` alatti git checkoutjához kapcsolja, az edge csomagokkal kombinálva. Csak akkor használd ezt a csatornát, ha tapasztalt Linux-felhasználó vagy, közvetlenül az Omarchyn dolgozol, és hajlandó vagy eltűrni a töréseket.

A csatornák között az Omarchy menü _Frissítés > Csatorna_ pontjával válthatsz (vagy terminálban az `omarchy channel set <stable|rc|edge|dev>` paranccsal, az `omarchy channel current` paranccsal pedig megnézheted, hol tartasz).

### Kernelváltás

Az Omarchy a saját `linux-omarchy` kernelével indul, de más kerneleket is telepítve tarthatsz mellette, például az alap Arch `linux` kernelt vagy egy kísérleti buildet, amelyet éppen tesztelsz. Ha egynél több van, az Omarchy menü _Frissítés > Kernel_ pontja felsorolja őket, és egy pipa jelzi azt, amelyik alapértelmezetten indul. Válassz egy másikat, add meg egyszer a jelszavad, és a következő újraindítás után már azzal indul a rendszer. A többi kernel a boot menüben marad, így kézzel is választhatsz egyet, ha az új alapértelmezett problémát okoz. Terminálban az `omarchy kernel` mutatja a jelenlegi alapértelmezettet, az `omarchy kernel list` a telepítetteket, az `omarchy kernel set <kernel>` pedig a váltáshoz használható.

### Firmware-frissítések

Nem csak a csomagjaid avulhatnak el. Számos laptop és periféria a Linux Vendor Firmware Service-en keresztül kínál BIOS-, SSD- és dokk-firmware-t, az Omarchy menü _Frissítés > Firmware_ pontja pedig lekéri és telepíti, ami csak vár a hardvereden. Első futtatáskor telepíti a `fwupd` csomagot. Rengeteg firmware csak újraindítás közben írható, úgyhogy ne lepődj meg, ha arra kér a rendszer.

Ha magában a BIOS-ban kell beállítást módosítanod, tartsd lenyomva az `Alt` billentyűt a rendszermenüben (`Super + Escape`), és az _Újraindítás_ _Újraindítás a BIOS-ba_ opcióvá változik, amely közvetlenül a firmware-beállításba indít újra, anélkül hogy el kellene kapnod a megfelelő billentyűt bootoláskor. Terminálból ez az `omarchy system firmware`.

### Figyelmeztetés a közvetlen pacman/yay frissítésekről

Ha már ismered az Archot, csábító lehet, hogy egyszerűen magad futtasd a `pacman -Syu` vagy a `yay -Syu` parancsot, de ha így teszel, kimarad a pillanatkép, a migrációk és a konfigurációs frissítések, amelyeket az Omarchy az új csomagokkal együtt futtat. Ezért az Omarchy valójában leállít egy közvetlen rendszerfrissítést, és helyette az `omarchy update` parancsra mutat. (Ha tényleg tudod, mit csinálsz, a védőmechanizmus megmondja, hogyan kerülheted meg egyetlen tranzakció erejéig.)

### Rossz frissítések visszaállítása

Ha egy frissítés után valaha problémád adódik, visszaállíthatod a rendszeredet a frissítés előtt készített pillanatképre. Új telepítéseken válaszd az Omarchy menü _Rendszer > Pillanatképek_ pontját, vagy tartsd lenyomva a `Space` billentyűt a gép indulásakor, és válaszd ki a frissítés előtti pillanatképet. A Limine-nal induló régebbi telepítéseken nyomj meg egy billentyűt a Limine indulásakor, és ott válaszd ki a pillanatképet. Lásd a [rendszer-pillanatképek](47-system-snapshots.md) oldalt arról, hogyan tehetsz egy pillanatképet ismét a rendszereddé.

![bootloader](images/bootloader.webp)

Ha a konfigurációs fájljaid valahogy megsérültek, az `omarchy reinstall` terminálparanccsal Omarchy újratelepítést is végezhetsz. Ez újratelepíti az összes alapértelmezett Omarchy-csomagot, a stable csatornára állít (Apple Silicon esetén az edge csatornára), visszaminősít minden túl új csomagot, és visszaállítja az összes konfigurációs fájlt. Megjegyzés: az Omarchy alapértelmezéseihez végzett összes felhasználói konfigurációs módosításod felülíródik ezzel!
