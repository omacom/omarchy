# Első lépések

Az Omarchy egy ISO segítségével telepíthető. Választhatsz a teljes lemezes telepítés, amely átveszi az egész meghajtót, és a szabad helyes telepítés között, amely az Omarchy rendszert a meghajtón lévő ki nem osztott területre teszi — így tudsz kettős rendszerindítást használni a Windows vagy egy másik OS mellett (lásd a [kettős rendszerindításos telepítés](50-dual-boot-install.md) leírását — vedd figyelembe, hogy előbb ki kell kapcsolnod a BitLockert a Windowsban). Akárhogy is, a telepítés alapértelmezés szerint teljes titkosítást használ, a teljes lemezes lehetőség pedig törölni fogja a kiválasztott meghajtót, úgyhogy mindenképp készíts biztonsági mentést, mielőtt egy meglévő meghajtót használnál!

Apple Silicon Mac gépen ezt macOS alól telepíted, ISO és USB-kulcs nélkül. Lásd az [Omarchy for Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) leírását.

Először [töltsd le az Omarchy ISO-t](https://omarchy.org/), tedd rá egy USB-kulcsra (használj [Rufus](https://rufus.ie/) programot Windowson, [balenaEtcher](https://etcher.balena.io/) programot Macen vagy [caligula](https://github.com/ifd3f/caligula) programot Linuxon), és indítsd el a rendszert a kulcsról.

_Ki kell kapcsolnod a Secure Boot és/vagy a TPM funkciót a BIOS-ban. Ki kell kapcsolnod ezeket ahhoz, hogy telepíteni tudd az Omarchy rendszert. Ezek a Microsoft biztonsági megoldásai, amelyeket a Windowsra és a Microsofthoz kötődő Linux-disztribúciókra szántak._

Ezután válaszold meg a konfigurációs kérdéseket, és erősítsd meg őket így:

 ![install-config](images/install-config.webp)

Ezután válassz ki egy meghajtót a telepítéshez, dőlj hátra, és nézd végig a telepítés műsorát. A leggyorsabb modern gépeken egy percen belül kész lehet, de egy régebbi számítógépen sem szabad 5 percnél tovább tartania.

 ![install-done](images/install-done.webp)

Most már készen állsz az Omarchy használatára!

### Használj vezetékes vagy 2.4ghz billentyűzetet!

A teljes lemezes titkosítás miatt induláskor nem tudod Bluetooth-billentyűzetről beírni a jelszót. Ugyanúgy, ahogy egy PC-n sem tudsz Bluetooth-billentyűzetet használni a BIOS-ba való belépéshez. Olyan billentyűzetre lesz szükséged, amely vagy 2.4ghz dongle-t, vagy kábelt használ (ami a késleltetés szempontjából amúgy is sokkal kellemesebb!). Én személy szerint imádom a [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) billentyűzetet!

### Telepítés egy másik tulajdonos számára

Ha valaki másnak állítasz be egy gépet — egy családtagnak, egy új alkalmazottnak, egy vevőnek —, nem neked kellene helyettük megválaszolnod a személyes kérdéseket. Nyomd meg a `Ctrl + C` billentyűkombinációt a telepítő legelső képernyőjén (a billentyűzetkiosztás kiválasztásánál), és az Omarchy helyette felajánlja, hogy a gépet egy másik tulajdonos számára készíti elő. A rendszer azonnal települ, de minden személyes beállítás — billentyűzetkiosztás, felhasználónév, jelszó — arra az időpontra marad, amikor a gép először elindul. A meghajtó továbbra is alapértelmezés szerint titkosított, és az a jelszó, amelyet az új tulajdonos azon az első indításkor választ, lesz a titkosítási jelszó is. (Egy már használt gépet újratelepítés nélkül is át lehet adni — lásd a [számítógép visszaállítása](48-security.md) leírását.)

### Felügyelet nélküli telepítések

Az ISO teljesen önállóan is tud telepíteni — billentyűzet és varázsló nélkül —, ha egy második meghajtón megkapja a konfigurációját. Így kell az Omarchy rendszert VM-ek és gépparkok alapképfájljaként kezelni. Lásd a [felügyelet nélküli telepítések](51-unattended-installs.md) leírását.

### Titkosítás

Az Omarchy mindig titkosítással települ. Ez a biztonságos, felelősségteljes választás minden olyan számítógép esetében, amelyet esetleg elveszíthetnek vagy ellophatnak. Nem akarod, hogy bárki, aki hozzáfér a hardveredhez, hozzá tudjon férni az adataidhoz!

Olyan gép esetében, amelynek úgy kell elindulnia, hogy senki sincs ott a lemez jelszavának beírásához, például egy távoli gép vagy egy olyan gép esetében, amelyet egy agentnek adtál át, ehelyett kapcsold be a [Jelszó nélküli bejelentkezés](48-security.md#passwordless-login) funkciót.

### Nyelv

Az Omarchy 50 nyelven beszél — ugyanazon a készleten, mint az omarchy.org —, és az alapértelmezett nyelv az angol. A váltáshoz nyisd meg az Omarchy menüt, és menj a _Setup > Region > Language_ menüpontra, vagy futtasd az `omarchy language <code>` parancsot egy terminálban (az `omarchy language list` mutatja a kódokat). A menü, az asztal és az Omarchy saját értesítései azonnal nyelvet váltanak, és minden alkalmazás is követi őket, amelyet ezután megnyitsz. A már megnyitott alkalmazások akkor váltanak, amikor újraindítod őket.

Ha meg akarod tartani a nyelvet, de a dátumokat, időket, számokat, pénzt, mértékegységeket és papírméreteket egy másik régió szokásai szerint akarod írni (például angol nyelvet európai dátumokkal és 24 órás órával), válassz egy régiót a _Setup > Region > Formats_ alatt, ahol minden választásnál egy minta is látható, vagy futtasd az `omarchy region formats <code>` parancsot (az `omarchy region formats list` mutatja a kódokat). A _Same as language_ lehetőség visszaáll a nyelv saját formátumaira. A nyelvváltáshoz hasonlóan ez is az ezután megnyitott alkalmazásokra hat.

Az Omarchy két kiadásban érhető el. A China kiadás az Omarchy kínai tükörszervereit tartalmazza, valamint olyan alkalmazásokat a blokkoltak helyett, a gyorsbillentyűikkel együtt, amelyek Kína szárazföldi részén működnek; a globális kiadás minden más. A telepítő a China kiadást egy kínai szárazföldi időzóna alapján választja ki. A váltáshoz válaszd a _China_ vagy a _Global_ lehetőséget a _Setup > Region > Edition_ alatt, vagy futtasd az `omarchy region set cn` vagy az `omarchy region set global` parancsot. Ez azonnal hozzáadja a kiadás alkalmazásait és gyorsbillentyűit, és a saját tükörszervereiről frissíti a rendszert; a fejlesztői eszközök, például az npm, a pip és a Go, a következő újraindításod után követik. ARM gépeken a rendszercsomagok továbbra is a globális tükörszerverekről érkeznek, mivel a kínaiak egyelőre csak x86 csomagokat tartalmaznak.

### Segítség, ha elakadsz

Ha elakadsz, a [közösségi Discord](https://omarchy.org/discord) _#omarchy-help_ csatornáján általában találsz valakit, aki szívesen segít.
