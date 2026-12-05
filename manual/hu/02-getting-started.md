# Első lépések

Az Omarchy ISO segítségével telepíthető. Választhatsz a teljes lemezes telepítés között, amely átveszi az egész meghajtót, vagy a szabad helyre történő telepítés között, amely az Omarchy-t a meghajtó nem lefoglalt területére helyezi — így telepíthetsz dupla rendszerindítást Windows vagy egy másik operációs rendszer mellé (lásd: [dupla rendszerindításos telepítés](50-dual-boot-install.md) — vedd figyelembe, hogy előbb ki kell kapcsolnod a BitLockert a Windowsban). Mindkét esetben a telepítés mindig teljesen titkosított, a teljes lemezes opció pedig törli a kiválasztott meghajtót, ezért ha egy meglévőt használsz, előtte mindenképpen készíts biztonsági mentést!

Apple Silicon Macen ehelyett macOS-ből telepítesz, ISO vagy USB-kulcs nélkül. Lásd: [Omarchy Apple Siliconra](44-mac-support.md#omarchy-for-apple-silicon).

Először [töltsd le az Omarchy ISO-t](https://omarchy.org/), tedd egy USB-kulcsra (Windowson használd a [Rufust](https://rufus.ie/), Macen a [balenaEtchert](https://etcher.balena.io/), Linuxon pedig a [caligulát](https://github.com/ifd3f/caligula)), és indítsd el a rendszert a kulcsról.

Három ISO van, ezért válaszd a gépednek megfelelőt:

- **x86** Intel vagy AMD processzoros PC-khez.
- **ARM** az NVIDIA DGX Sparkhoz, az ASUS és a Dell RTX Spark laptopjaihoz, valamint a Raspberry Pi 4-hez.
- **Snapdragon** Qualcomm Snapdragon processzoros laptopokhoz.

Kontinentális Kínában ehelyett az [omarchy.cn](https://omarchy.cn/) oldalról töltsd le a kínai kiadás ISO-it.

Az Omarchy támogatja a Secure Bootot, és az Omarchy telepítése után [állíthatod be](48-security.md#secure-boot). Maga az USB-kulcs még nem tud elindulni bekapcsolt állapotában, ezért a kulcsról történő indítás előtt kapcsold ki a **Secure Boot** opciót az UEFI beállításaiban, de a **TPM 2.0**-t hagyd bekapcsolva.

Nem állsz készen a telepítésre? Nyomd meg a `Space` billentyűt a telepítő üdvözlőképernyőjén, hogy a teljes Omarchy asztali környezetet kipróbálhasd anélkül, hogy hozzáérnél a lemezeidhez. A géped hardvere és illesztőprogramjai beállításra kerülnek a munkamenethez, így valóban tesztelheted a Wi-Fi-t, a hangot, a témákat és az alkalmazásokat.

Ezután válaszolj a beállítási kérdésekre, és erősítsd meg őket így:

 ![install-config](images/install-config.webp)

Ezután válaszd ki a telepítéshez használni kívánt meghajtót, dőlj hátra, és nézd a telepítés műsorát. A leggyorsabb modern gépeken egy perc alatt végezhet, de még egy régebbi számítógépen sem tarthat tovább 5 percnél.

 ![install-done](images/install-done.webp)

Most már készen állsz az Omarchy használatára!

### Használj vezetékes vagy 2.4ghz-es billentyűzetet!

A teljes lemez titkosítása miatt indításkor nem tudod Bluetooth-billentyűzetről megadni a jelszót. Ahogyan PC-n sem tudsz Bluetooth-billentyűzettel belépni a BIOS-ba. Olyan billentyűzetre lesz szükséged, amely vagy 2.4ghz-es dongle-t, vagy kábelt használ (ami a késleltetés szempontjából egyébként is sokkal jobb!). Nekem személy szerint nagyon bejön a [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)!

### Telepítés egy másik tulajdonos számára

Ha valaki más számára állítasz be egy gépet — egy családtag, egy új alkalmazott vagy egy vásárló számára —, nem neked kellene az ő nevükben válaszolnod a személyes kérdésekre. Nyomd meg a `Ctrl + C` billentyűkombinációt a telepítő legelső képernyőjén (a billentyűzetkiosztás kiválasztásánál), és az Omarchy felajánlja, hogy a gépet egy másik tulajdonos számára készíti elő. A rendszer azonnal települ, de minden személyes beállítás — billentyűzetkiosztás, felhasználónév, jelszó — addig elhalasztódik, amíg a gép először el nem indul. A meghajtó továbbra is titkosított, és az új tulajdonos által az első indításkor kiválasztott jelszó lesz egyben a titkosítási jelszó is. (Egy már használt gép újratelepítés nélkül is átadható — lásd: [a számítógép visszaállítása](48-security.md).)

### Felügyelet nélküli telepítések

Az ISO teljesen egyedül is tud telepíteni — billentyűzet és varázsló nélkül —, ha egy második meghajtón megkapja a beállításait. Így kezelheted az Omarchy-t VM-ek és gépcsoportok alaprendszerképeként. Lásd: [felügyelet nélküli telepítések](51-unattended-installs.md).

### Titkosítás

Az Omarchy mindig titkosítással települ. Ez a biztonságos, felelős választás minden olyan számítógép esetében, amelyet esetleg elveszíthetnek vagy ellophatnak. Nem szeretnéd, hogy bárki, aki hozzáfér a hardveredhez, hozzáférhessen az adataidhoz is!

Egy olyan gép esetében, amelynek úgy kell elindulnia, hogy nincs ott senki, aki beírná a lemez jelszavát, például egy távoli gép vagy egy olyan esetében, amelyet átadtál egy agentnek, ehelyett kapcsold be a [jelszó nélküli bejelentkezést](48-security.md#passwordless-login).

### Nyelv

Az Omarchy 50 nyelven beszél — ugyanazon a készleten, mint az omarchy.org —, és az angol az alapértelmezett. A váltáshoz nyisd meg az Omarchy menüt, és lépj a _Setup > Region > Language_ menüpontra, vagy futtasd az `omarchy language <code>` parancsot egy terminálban (az `omarchy language list` mutatja a kódokat). A menü, az asztali környezet és az Omarchy saját értesítései azonnal nyelvet váltanak, és minden, ezután megnyitott alkalmazás is követi őket. A már megnyitott alkalmazások újraindítás után váltanak.

Ha meg szeretnéd tartani a nyelvet, de a dátumokat, időket, számokat, pénzt, mértékegységeket és papírméreteket egy másik régió szerint szeretnéd megjeleníteni (például angolt európai dátumokkal és 24 órás órával), válassz egy régiót a _Setup > Region > Formats_ menüpontban, ahol minden választásnál egy minta is megjelenik, vagy futtasd az `omarchy region formats <code>` parancsot (az `omarchy region formats list` mutatja a kódokat). A _Same as language_ visszaállít a nyelv saját formátumaira. A nyelvváltáshoz hasonlóan ez is az ezután megnyitott alkalmazásokra hat.

Az Omarchy két kiadásban érhető el. A kínai kiadás tartalmazza az Omarchy kínai tükreit, valamint a kontinentális Kínában működő alkalmazásokat a letiltottak helyett, a hozzájuk tartozó gyorsbillentyűkkel együtt; a globális kiadás minden más. A telepítő a kontinentális kínai időzóna alapján választja a kínai kiadást. A váltáshoz válaszd a _China_ vagy a _Global_ lehetőséget a _Setup > Region > Edition_ menüpontban, vagy futtasd az `omarchy region set cn` vagy az `omarchy region set global` parancsot. Azonnal hozzáadja a kiadás alkalmazásait és gyorsbillentyűit, és frissíti a rendszert a saját tükreiről; a fejlesztői eszközök, például az npm, a pip és a Go, a következő újraindítás után követik.

### Segítség, ha elakadtál

Ha elakadsz, a [közösségi Discordon](https://omarchy.org/discord) található _#omarchy-help_ csatornán általában találsz valakit, aki szívesen segít.
