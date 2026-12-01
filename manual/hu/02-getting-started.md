# Első lépések

Az Omarchy ISO segítségével telepíthető. Választhatsz a teljes lemezes telepítés között, amely átveszi az egész meghajtót, vagy a szabad helyre történő telepítés között, amely az Omarchy-t a meghajtó le nem foglalt területére teszi — így dual bootolsz Windows vagy egy másik OS mellé (lásd [dual-boot telepítés](50-dual-boot-install.md) — vedd figyelembe, hogy ehhez először ki kell kapcsolnod a BitLockert Windowsban). Akárhogy is, a telepítés alapértelmezés szerint teljes titkosítást használ, és a teljes lemezes opció törölni fogja a kiválasztott meghajtót, ezért mindenképp készíts biztonsági mentést, mielőtt egy meglévőt használsz!

Apple Silicon Macen ehelyett macOS-ből telepítesz, ISO és USB-kulcs nélkül. Lásd [Omarchy Apple Siliconra](44-mac-support.md#omarchy-for-apple-silicon).

Először [töltsd le az Omarchy ISO-t](https://omarchy.org/), tedd egy USB-kulcsra (Windowson használd a [Rufust](https://rufus.ie/), Macen a [balenaEtchert](https://etcher.balena.io/), Linuxon pedig a [caligulát](https://github.com/ifd3f/caligula)), és bootolj a kulcsról.

_Ki kell kapcsolnod a Secure Bootot és/vagy a TPM-et a BIOS-ban. Ezeket ki kell kapcsolnod ahhoz, hogy telepíteni tudd az Omarchy-t. Ezek Microsoft biztonsági sémák, amelyek Windowshoz és Microsofthoz kötődő Linux disztribúciókhoz készültek._

Ezután válaszolj a konfigurációs kérdésekre, és erősítsd meg őket így:

 ![install-config](images/install-config.webp)

Ezután válassz egy meghajtót a telepítéshez, majd dőlj hátra, és nézd a telepítés show-ját. A leggyorsabb modern gépeken egy perc alatt kész lehet, de még egy régebbi számítógépen sem tarthat tovább 5 percnél.

 ![install-done](images/install-done.webp)

Most már készen állsz az Omarchy-ra!

### Használj vezetékes vagy 2.4ghz-es billentyűzetet!

A teljes lemezes titkosítás miatt nem tudod Bluetooth billentyűzetről megadni a jelszót indításkor. Ahogy PC-n Bluetooth billentyűzetről a BIOS-ba sem tudsz belépni. Olyan billentyűzetre lesz szükséged, amely vagy 2.4ghz-es dongle-t használ, vagy kábeles (ami késleltetés szempontjából amúgy is sokkal jobb!). Én személy szerint imádom a [Lofree Flow84-et](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Telepítés másik tulajdonosnak

Ha valaki másnak állítasz be egy gépet — egy családtagnak, egy új munkatársnak, egy vevőnek —, nem neked kellene helyettük válaszolnod a személyes kérdésekre. Nyomd meg a `Ctrl + C` billentyűkombinációt a telepítő legelső képernyőjén (a billentyűzet kiválasztásánál), és az Omarchy ehelyett felajánlja, hogy előkészíti a gépet egy másik tulajdonos számára. A rendszer azonnal települ, de minden személyes beállítás — billentyűzetkiosztás, felhasználónév, jelszó — eltolódik addig, amíg a gép először el nem indul. A meghajtó továbbra is alapértelmezés szerint titkosított, és az új tulajdonos által az első indításkor választott jelszó lesz egyben a titkosítási jelszó is. (Egy már használt gépet is át lehet adni újratelepítés nélkül — lásd [a számítógép visszaállítása](48-security.md).)

### Felügyelet nélküli telepítések

Az ISO teljesen önállóan is tud telepíteni — billentyűzet és varázsló nélkül —, ha egy második meghajtón megkapja a konfigurációját. Így kell az Omarchy-t alap image-ként kezelni VM-ekhez és flottagépekhez. Lásd [felügyelet nélküli telepítések](51-unattended-installs.md).

### Titkosítás

Az Omarchy mindig titkosítással települ. Ez a biztonságos, felelős választás minden olyan számítógépnél, amely esetleg elveszhet vagy ellophatják. Nem akarod, hogy bárki, aki hozzáfér a hardveredhez, hozzáférhessen az adataidhoz!

Olyan géphez, amelynek úgy kell elindulnia, hogy nincs ott senki, aki begépelné a lemez jelszavát, például egy távoli géphez vagy egy olyanhoz, amelyet átadtál egy agentnek, ehelyett kapcsold be a [jelszó nélküli bejelentkezést](48-security.md#passwordless-login).

### Nyelv

Az Omarchy 50 nyelven beszél — ugyanazon a készleten, mint az omarchy.org —, és az alapértelmezett az angol. A váltáshoz nyisd meg az Omarchy menüt, és menj a _Beállítás > Régió > Nyelv_ menüpontba, vagy futtasd terminálban az `omarchy language <code>` parancsot (az `omarchy language list` mutatja a kódokat). A menü, az asztal és az Omarchy saját értesítései azonnal nyelvet váltanak, és minden utána megnyitott alkalmazás is követi őket. A már nyitva lévő appok akkor váltanak, amikor újraindítod őket.

Ha meg akarod tartani a nyelvet, de a dátumokat, időket, számokat, pénzt, mértékegységeket és papírméreteket egy másik régió módjára akarod írni (például angol nyelv európai dátumokkal és 24 órás órával), válassz egy régiót a _Beállítás > Régió > Formátumok_ alatt, ahol minden választás mintát is mutat, vagy futtasd az `omarchy region formats <code>` parancsot (az `omarchy region formats list` mutatja a kódokat). A _Ugyanaz, mint a nyelv_ visszaállít a nyelv saját formátumaira. A nyelvválasztáshoz hasonlóan ez is az utána megnyitott appokat éri el.

Az Omarchy két kiadásban érkezik. A kínai kiadás tartalmazza az Omarchy kínai tükreit, és olyan appokat, amelyek Kína szárazföldi részén működnek a blokkoltak helyett, a hozzájuk tartozó gyorsbillentyűkkel; a globális kiadás minden más. A telepítő Kína szárazföldi részéhez tartozó időzóna alapján választja a kínai kiadást. A váltáshoz válaszd a _Kína_ vagy a _Globális_ lehetőséget a _Beállítás > Régió > Kiadás_ alatt, vagy futtasd az `omarchy region set cn` vagy az `omarchy region set global` parancsot. Ez azonnal hozzáadja a kiadás appjait és gyorsbillentyűit, és frissíti a rendszert a saját tükreiről; a fejlesztői eszközök, például az npm, a pip és a Go a következő újraindításod után követik.

### Segítség, ha elakadtál

Ha elakadsz, általában találsz valakit, aki szívesen segít a _#omarchy-help_ csatornán a [közösségi Discordon](https://omarchy.org/discord).
