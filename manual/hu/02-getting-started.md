# Első lépések

Az Omarchy egy ISO segítségével telepíthető. Választhatsz a teljes lemezes telepítés között, amely az egész meghajtót elfoglalja, vagy a szabad helyre történő telepítés között, amely az Omarchy-t a meghajtó lefoglalatlan területére helyezi — így tudsz dual boottal indulni Windows vagy egy másik OS mellett (lásd: [dual-boot telepítés](50-dual-boot-install.md) — vedd figyelembe, hogy előbb ki kell kapcsolnod a BitLockert a Windowsban). A telepítés mindkét esetben alapértelmezetten teljes titkosítást használ, a teljes lemezes opció pedig törli a kiválasztott meghajtót, úgyhogy mindenképpen készíts biztonsági mentést, mielőtt egy már meglévő meghajtót használsz!

Apple Silicon Macen ehelyett macOS-ből telepítesz, ISO és USB-pendrive nélkül. Lásd: [Omarchy Apple Siliconra](44-mac-support.md#omarchy-for-apple-silicon).

Először [töltsd le az Omarchy ISO-t](https://omarchy.org/), tedd egy USB-pendrive-ra (Windowson használd a [Rufust](https://rufus.ie/), Macen a [balenaEtchert](https://etcher.balena.io/), Linuxon pedig a [caligulát](https://github.com/ifd3f/caligula)), és indíts a pendrive-ról.

_Ki kell kapcsolnod a Secure Boot és/vagy TPM funkciót a BIOS-ban. Ezeket ki kell kapcsolnod ahhoz, hogy telepíteni tudd az Omarchy-t. Ezek a Microsoft biztonsági megoldásai, amelyeket Windowsra és a Microsofthoz kötődő Linux-disztribúciókra találtak ki._

Ezután válaszolj a konfigurációs kérdésekre, és erősítsd meg őket így:

 ![install-config](images/install-config.webp)

Ezután válassz ki egy meghajtót a telepítéshez, dőlj hátra, és nézd végig a telepítési show-t. A leggyorsabb modern gépeken egy perc alatt végezhet, de egy régebbi számítógépen sem tarthat tovább 5 percnél.

 ![install-done](images/install-done.webp)

Most már készen állsz az Omarchy használatára!

### Használj vezetékes vagy 2.4ghz-es billentyűzetet!

A teljes lemezes titkosítás miatt induláskor nem tudod Bluetooth-billentyűzetről beírni a jelszót. Ahogyan PC-n sem tudsz Bluetooth-billentyűzettel belépni a BIOS-ba. Olyan billentyűzetre lesz szükséged, amely vagy 2.4ghz-es dongle-t, vagy kábelt használ (ami a késleltetés szempontjából egyébként is sokkal jobb!). Én személy szerint imádom a [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) billentyűzetet!

### Telepítés másik tulajdonos számára

Ha valaki másnak — családtagjának, új alkalmazottnak, vevőnek — állítasz be egy gépet, nem neked kellene az ő nevükben megválaszolnod a személyes kérdéseket. Nyomd meg a `Ctrl + C` billentyűkombinációt a telepítő legelső képernyőjén (a billentyűzet kiválasztásánál), és az Omarchy felajánlja, hogy a gépet egy másik tulajdonos számára készíti elő. A rendszer azonnal települ, de minden személyes beállítás — billentyűzetkiosztás, felhasználónév, jelszó — arra az időpontra tolódik, amikor a gép először elindul. A meghajtó továbbra is titkosított, és az új tulajdonos által az első indításkor kiválasztott jelszó lesz egyben a titkosítási jelszó is. (Egy már használatban lévő gépet újratelepítés nélkül is át lehet adni — lásd: [a számítógép visszaállítása](48-security.md).)

### Felügyelet nélküli telepítések

Az ISO teljesen önállóan is tud telepíteni — billentyűzet és varázsló nélkül — ha egy második meghajtón megkapja a konfigurációját. Így lehet az Omarchy-t alap image-ként kezelni VM-ekhez és gépparkokhoz. Lásd: [felügyelet nélküli telepítések](51-unattended-installs.md).

### Titkosítás

Az Omarchy mindig titkosítással települ. Ez a biztonságos, felelős választás minden olyan számítógép esetében, amely esetleg elveszhet vagy ellophatják. Nem akarod, hogy bárki, aki hozzáfér a hardveredhez, hozzáférhessen az adataidhoz!

Egy olyan gép esetében, amelynek úgy kell elindulnia, hogy nincs ott senki, aki beírná a lemez jelszavát, például egy távoli gépnél vagy egy olyannál, amelyet átadtál egy agentnek, ehelyett kapcsold be a [Jelszó nélküli bejelentkezést](48-security.md#passwordless-login).

### Nyelv

Az Omarchy 50 nyelven beszél — ugyanazon a készleten, mint az omarchy.org —, és az alapértelmezett az angol. A váltáshoz nyisd meg az Omarchy menüt, és lépj a _Beállítások > Régió > Nyelv_ menüponthoz, vagy futtasd az `omarchy language <code>` parancsot egy terminálban (`omarchy language list` mutatja a kódokat). A menü, az asztal és az Omarchy saját értesítései azonnal nyelvet váltanak, és minden utána megnyitott alkalmazás is követi ezt. A már megnyitott alkalmazások az újraindításuk után váltanak.

Ha meg akarod tartani a nyelvet, de a dátumokat, időket, számokat, pénzt, mértékegységeket és papírméreteket egy másik régió szokásai szerint akarod írni (például angolt európai dátumokkal és 24 órás órával), válassz régiót a _Beállítások > Régió > Formátumok_ alatt, ahol minden választás mintát is mutat, vagy futtasd az `omarchy region formats <code>` parancsot (`omarchy region formats list` mutatja a kódokat). Az _Ugyanaz, mint a nyelv_ visszavisz a nyelv saját formátumaihoz. A nyelvváltáshoz hasonlóan ez is az utána megnyitott alkalmazásokra hat.

Az Omarchy két kiadásban érhető el. A kínai kiadás az Omarchy kínai tükörszervereit, valamint a blokkolt alkalmazások helyett Kína szárazföldi részén működő alkalmazásokat tartalmaz, azok gyorsbillentyűivel; a globális kiadás minden más. A telepítő Kína szárazföldi időzónája alapján választja a kínai kiadást. A váltáshoz válaszd a _Kína_ vagy a _Globális_ lehetőséget a _Beállítások > Régió > Kiadás_ alatt, vagy futtasd az `omarchy region set cn` vagy az `omarchy region set global` parancsot. Ez azonnal hozzáadja a kiadás alkalmazásait és gyorsbillentyűit, és frissíti a rendszert annak tükörszervereiről; a fejlesztői eszközök, például az npm, a pip és a Go a következő újraindításod után követik.

### Segítség, ha elakadsz

Ha elakadsz, általában találsz valakit, aki szívesen segít a _#omarchy-help_ csatornán a [közösségi Discordon](https://omarchy.org/discord).
