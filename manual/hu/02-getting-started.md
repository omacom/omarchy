# Első lépések

Az Omarchy ISO segítségével telepíthető. Választhatsz a teljes lemezes telepítés között, amely átveszi az egész meghajtót, vagy a szabad helyre történő telepítés között, amely az Omarchy rendszert a meghajtó ki nem osztott területére helyezi — így használhatsz dual bootot Windows vagy egy másik OS mellett (lásd [dual-boot telepítés](50-dual-boot-install.md) — figyelj arra, hogy Windows alatt először ki kell kapcsolnod a BitLockert). Akárhogy is döntesz, a telepítés alapértelmezetten teljes titkosítást használ, a teljes lemezes opció pedig törli a kiválasztott meghajtót, úgyhogy mindenképp készíts biztonsági mentést, mielőtt egy már használatban lévőt választasz!

Apple Silicon Mac gépen ehelyett macOS alól telepítesz, ISO és USB-stick nélkül. Lásd [Omarchy Apple Siliconra](44-mac-support.md#omarchy-for-apple-silicon).

Először [töltsd le az Omarchy ISO-t](https://omarchy.org/), tedd egy USB-stickre (Windowshoz használd a [Rufus](https://rufus.ie/) alkalmazást, Macen a [balenaEtcher](https://etcher.balena.io/) alkalmazást, Linuxon pedig a [caligula](https://github.com/ifd3f/caligula) alkalmazást), majd indítsd el a rendszert a stickről.

_Ki kell kapcsolnod a Secure Boot és/vagy TPM funkciót a BIOS-ban. Ezeket ki kell kapcsolnod ahhoz, hogy telepíteni tudd az Omarchy rendszert. Ezek Microsoft biztonsági megoldások, amelyeket Windowsra és Microsoft-közeli Linux disztribúciókra terveztek._

Ezután válaszolj a konfigurációs kérdésekre, és erősítsd meg őket így:

 ![install-config](images/install-config.webp)

Majd válassz egy meghajtót a telepítéshez, dőlj hátra, és nézd a telepítés műsorát. A leggyorsabb modern gépeken egy perc alatt kész lehet, de még egy régebbi számítógépen sem tarthat tovább 5 percnél.

 ![install-done](images/install-done.webp)

Most már készen állsz az Omarchy használatára!

### Használj vezetékes vagy 2.4ghz-es billentyűzetet!

A teljes lemezes titkosítás nem engedi, hogy Bluetooth-billentyűzetről írd be a jelszót induláskor. Ahogy PC-n sem tudsz Bluetooth-billentyűzettel belépni a BIOS-ba. Olyan billentyűzetre lesz szükséged, amely vagy 2.4ghz-es dongle-t, vagy kábelt használ (ami késleltetés szempontjából amúgy is sokkal jobb!). Én személy szerint imádom a [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) billentyűzetet!

### Telepítés másik tulajdonos számára

Ha valaki másnak állítasz be egy gépet — egy családtagnak, egy új alkalmazottnak, egy vevőnek —, ne az ő nevükben válaszold meg a személyes kérdéseket. Nyomd meg a `Ctrl + C` billentyűkombinációt a telepítő legelső képernyőjén (a billentyűzet kiválasztásánál), és az Omarchy felajánlja, hogy a gépet egy másik tulajdonos számára készíti elő. A rendszer azonnal települ, de minden személyes beállítás — billentyűzetkiosztás, felhasználónév, jelszó — elhalasztódik addig, amíg a gép először el nem indul. A meghajtó továbbra is alapértelmezetten titkosított, és az új tulajdonos által az első induláskor választott jelszó lesz egyben a titkosítási jelszó is. (Egy már használt gépet is át lehet adni újratelepítés nélkül — lásd [a számítógép alaphelyzetbe állítása](48-security.md).)

### Felügyelet nélküli telepítések

Az ISO teljesen magától is tud telepíteni — billentyűzet és varázsló nélkül —, ha egy második meghajtón megkapja a konfigurációját. Így kell az Omarchy rendszert alap image-ként kezelni VM-ekhez és gépflottákhoz. Lásd [felügyelet nélküli telepítések](51-unattended-installs.md).

### Titkosítás

Az Omarchy mindig titkosítással települ. Ez a biztonságos, felelős választás minden olyan számítógéphez, amely esetleg elveszhet vagy ellophatják. Nem akarod, hogy bárki, aki hozzáfér a hardveredhez, hozzáférhessen az adataidhoz is!

Olyan géphez, amelynek úgy kell elindulnia, hogy senki sincs ott a lemez jelszavának begépeléséhez, például egy távoli géphez vagy egy olyanhoz, amelyet egy agentnek adtál át, kapcsold be inkább a [Passwordless login](48-security.md#passwordless-login) funkciót.

### Nyelv

Az Omarchy 50 nyelven beszél — ugyanazon a készleten, mint az omarchy.org —, és az alapértelmezett az angol. A váltáshoz nyisd meg az Omarchy menüt, és menj a _Beállítás > Régió > Nyelv_ menüponthoz, vagy futtasd az `omarchy language <code>` parancsot egy terminálban (az `omarchy language list` kilistázza a kódokat). A menü, az asztal és az Omarchy saját értesítései azonnal nyelvet váltanak, és minden alkalmazás, amelyet utána megnyitsz, követi őket. A már nyitva lévő alkalmazások az újraindításuk után váltanak át.

Ha meg akarod tartani a nyelvet, de a dátumokat, időket, számokat, pénzt, mértékegységeket és papírméreteket egy másik régió szokásai szerint akarod megjeleníteni (például angol nyelvet európai dátumokkal és 24 órás órával), válassz egy régiót a _Beállítás > Régió > Formátumok_ alatt, ahol minden választás mintát is mutat, vagy futtasd az `omarchy region formats <code>` parancsot (az `omarchy region formats list` kilistázza a kódokat). A _Ugyanaz, mint a nyelv_ beállítás visszaállít a nyelv saját formátumaira. A nyelvváláshoz hasonlóan ez is az utána megnyitott alkalmazásokra vonatkozik.

Az Omarchy két kiadásban érkezik. A kínai kiadás az Omarchy kínai tükörszervereit használja, és a blokkolt alkalmazások helyett Kína szárazföldi részén működő alkalmazásokat tartalmaz, azok gyorsbillentyűivel együtt; a globális kiadás minden más. A telepítő a szárazföldi kínai időzóna alapján választja ki a kínai kiadást. A váltáshoz válaszd a _Kína_ vagy a _Globális_ lehetőséget a _Beállítás > Régió > Kiadás_ alatt, vagy futtasd az `omarchy region set cn` vagy az `omarchy region set global` parancsot. Ez azonnal hozzáadja a kiadás alkalmazásait és gyorsbillentyűit, és a saját tükörszervereiről frissíti a rendszert; a fejlesztői eszközök, például az npm, a pip és a Go, a következő újraindításod után követik. Apple Siliconon az Asahi csomagok továbbra is a GitHubról érkeznek, így az ottani frissítéshez a GitHub elérhetőségére van szükség.

### Segítség, ha elakadsz

Ha elakadsz, általában találsz valakit, aki szívesen segít a _#omarchy-help_ csatornán a [közösségi Discordon](https://omarchy.org/discord).
