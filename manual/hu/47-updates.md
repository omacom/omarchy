# Frissítések

Egyetlen menüpont tart mindent naprakészen: az _Update > Omarchy_ az Omarchy menüben (`Super + Space`), vagy az `omarchy update` a terminálban. Ez frissíti magát az Omarchy-t és a rendszer minden csomagját, és előtte készít egy [pillanatképet](48-system-snapshots.md), így egy rossz frissítés visszavonása sosem több egy újraindításnál.

Amikor elérhető egy új kiadás, egy kör alakú nyíl ikon jelenik meg az órád jobb oldalán. Kattints rá, és elindul a frissítési folyamat.

![A frissítés ikon az óra mellett a felső sávban](images/update-available.webp)

### Mit csinál egy frissítés

Maga az Omarchy szokásos pacman csomagokként települ (a pacman az Arch csomagkezelője) az [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs) csomagtárból. Egy frissítés:

1. Pillanatképet készít a rendszerről a jelenlegi állapotában.
2. Telepíti [a legújabb Omarchy kiadást](https://github.com/omacom/omarchy/releases), és frissíti az összes rendszercsomagot az [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) tükörről.
3. Lefuttatja a függőben lévő migrációkat, azokat a kis szkripteket, amelyek a meglévő beállításaidat az új kiadáshoz igazítják.
4. Frissíti az [AUR](https://aur.archlinux.org/) csomagjait, ha telepítettél onnan bármit.

### Ne frissíts közvetlenül pacman vagy yay használatával

Ha már ismered az Archot, kísértésbe eshetsz, hogy egyszerűen magad futtasd a `pacman -Syu` vagy a `yay -Syu` parancsot. De akkor lemaradnál a pillanatképről, a migrációkról és a konfigurációs frissítésekről, amelyeket az Omarchy az új csomagokkal együtt futtat. Ezért az Omarchy megállít egy közvetlen rendszerfrissítést, és helyette az `omarchy update` parancsra mutat. (Ha tényleg tudod, mit csinálsz, a védőkorlát megmondja, hogyan kerülheted meg egyetlen tranzakció erejéig.)

### Rossz frissítések visszaállítása

Ha egy frissítés után problémád adódik, állítsd vissza a rendszert a közvetlenül előtte készült pillanatképre. Válaszd a _System > Snapshots_ pontot az Omarchy menüben, vagy tartsd nyomva a `Space` billentyűt a gép indulása közben, és válaszd a frissítés előtti pillanatképet. Régebbi, Limine-nel induló telepítéseken nyomj meg bármilyen billentyűt, amikor a Limine indul, és ott válaszd ki a pillanatképet. A teljes eljáráshoz, beleértve azt is, mit tegyél, ha a gép egyáltalán nem indul el, lásd a [rendszer-pillanatképeket](48-system-snapshots.md).

Ha nem a frissítés, hanem a konfigurációs fájljaid mentek tönkre, lásd az [alapértelmezések visszaállítását](44-dotfiles.md#resetting-to-the-defaults).

### Firmware-frissítések

Nem csak a csomagjaid avulnak el. Sok laptop és periféria a Linux Vendor Firmware Service szolgáltatáson keresztül szállítja a BIOS-, SSD- és dokkoló-firmware-t, és az Omarchy menü _Update > Firmware_ pontja lekéri és telepíti mindazt, ami a hardveredre vár. Első futtatáskor telepíti az `fwupd` csomagot. Sok firmware csak újraindítás közben írható, ezért ne lepődj meg, ha arra kér.

Amikor magában a BIOS-ban kell módosítanod egy beállítást, tartsd nyomva az `Alt` billentyűt a rendszermenüben (`Super + Escape`), és a _Reboot_ pont _Reboot to BIOS_ ponttá változik, amely egyenesen a firmware-beállításba indít újra, anélkül hogy el kellene kapnod a megfelelő billentyűt indításkor. Terminálból ez az `omarchy system firmware`.

### Négy csatorna

Egy csatorna dönti el, mennyire frissek a frissítéseid. A legtöbb embernek érdemes a stable csatornán maradnia.

| Csatorna | Mit kapsz | Kinek való |
| --- | --- | --- |
| stable | A [hivatalos kiadásokat](https://github.com/omacom/omarchy/releases/), plusz a [stabil Omarchy Arch tükröt](https://github.com/omacom-io/omarchy-mirror), amely egy hónappal a legújabb Arch csomagok mögött jár, így az új inkompatibilitások még azelőtt kiderülnek, hogy problémát okoznának neked | Mindenkinek. Az új telepítések itt indulnak (Apple Silicon esetén edge csatornán, ahol a stable az _Update > Channel_ alatt választható). |
| RC | A következő fő kiadás kiadásra jelölt változata, végső ellenőrzésre | Bárkinek, aki segíteni szeretne a végső simításokban. Gyere, lógj velünk a Discord #omarchy-release-candidates csatornáján. |
| edge | A legújabb Omarchy fejlesztői buildeket, és a legújabb Arch csomagokat, amint elérhetővé válnak | Tapasztalt Linux-felhasználóknak, akik tudják, hogyan kell helyreállítani egy problémás rendszert, és korán segíteni szeretnének a hibák kiszúrásában. |
| dev | Az Omarchy-t közvetlenül a forráskód `~/omarchy` mappában lévő git checkoutjához kapcsolva, az edge csomagokkal kombinálva | Tapasztalt Linux-felhasználóknak, akik közvetlenül az Omarchy-n dolgoznak, és hajlandók elviselni a töréseket. |

Válts a csatornák között az Omarchy menü _Update > Channel_ pontjával, vagy terminálban az `omarchy channel set <stable|rc|edge|dev>` paranccsal, az `omarchy channel current` pedig megmutatja, hol vagy éppen.

### Kernelváltás

A kernel a Linux magja, az a rész, amely a hardvereddel beszél. Az Omarchy a saját `linux-omarchy` kernelével indul, de mellette másokat is telepítve tarthatsz, például a gyári Arch `linux` kernelt vagy egy kísérleti buildet, amelyet éppen tesztelsz.

Ha több is van, az Omarchy menü _Update > Kernel_ pontja felsorolja őket, pipával az alapértelmezés szerint induló mellett. Válassz egy másikat, add meg egyszer a jelszavad, és a következő újraindítás után azzal fog indulni. A többi kernel a boot menüben marad, így kézzel továbbra is választhatsz közülük, ha az új alapértelmezett gondot okoz.

Terminálban:

- Az `omarchy kernel` az aktuális alapértelmezettet mutatja.
- Az `omarchy kernel list` a telepítetteket sorolja fel.
- Az `omarchy kernel set <kernel>` vált.
