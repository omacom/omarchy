# Omarchy telepítése

Apple Silicon Macen macOS-ből telepítesz helyette, ISO és USB-meghajtó nélkül. Lásd: [Omarchy Apple Siliconra](05-mac-support.md#omarchy-for-apple-silicon).

Más támogatott gépeken az Omarchy USB-meghajtóról települ, a leggyorsabb modern gépeken kevesebb mint egy perc alatt, még egy régebbi számítógépen is legfeljebb 5 perc alatt. A telepítés mindig teljesen titkosított, a teljes lemezes telepítés pedig törli a kiválasztott meghajtót, ezért ha egy meglévőt használsz, előtte mindenképpen készíts róla biztonsági másolatot!

1. [Töltsd le az Omarchy ISO-t](https://omarchy.org/) a gépedhez (lásd alább: [melyik ISO](#which-iso)).
2. Tedd egy USB-meghajtóra. Windowson használd a [Rufus](https://rufus.ie/) alkalmazást, Macen a [balenaEtcher](https://etcher.balena.io/) alkalmazást, Linuxon pedig a [caligula](https://github.com/ifd3f/caligula) alkalmazást.
3. Kapcsold ki a **Secure Boot** funkciót az UEFI beállításokban (azon a firmware-képernyőn, amelyet a régebbi PC-k BIOS-nak neveznek), a **TPM 2.0** funkciót viszont hagyd bekapcsolva. Az Omarchy támogatja a Secure Boot funkciót, de maga az USB-meghajtó egyelőre nem tud elindulni bekapcsolt állapotában, ezért [állítsd be](49-security.md#secure-boot), miután az Omarchy települt.
4. Indítsd el a rendszert a meghajtóról.
5. Válaszold meg a konfigurációs kérdéseket, majd erősítsd meg őket így:

![A telepítő áttekintő táblázata a válaszaidról, alatta az Igen és a „Nem, módosítom” lehetőségekkel](images/install-config.webp)

6. Válassz ki egy meghajtót a telepítéshez, majd dőlj hátra, és nézd a telepítés műsorát.

![A telepítő jelzi, hogy az Omarchy 2.51 másodperc alatt települt, egy Újraindítás most gombbal](images/install-done.webp)

Most már készen állsz az Omarchyra!

Még nem állsz készen a telepítésre? Nyomd meg a `Space` billentyűt a telepítő üdvözlőképernyőjén, hogy a teljes Omarchy asztali környezetet kipróbáld a lemezeid érintése nélkül. A géped hardverei és illesztőprogramjai be vannak állítva erre a munkamenetre, így valóban kipróbálhatod a Wi-Fi-t, a hangot, a témákat és az alkalmazásokat.

### Melyik ISO

Három ISO érhető el, ezért válaszd a gépedhez valót:

- **x86** Intel vagy AMD processzoros PC-khez.
- **ARM** az NVIDIA DGX Sparkhoz, az ASUS és a Dell RTX Spark laptopjaihoz, valamint a Raspberry Pi 4-hez.
- **Snapdragon** Qualcomm Snapdragon processzoros laptopokhoz.

Kína szárazföldi részén helyette a kínai kiadás ISO-it töltsd le az [omarchy.cn](https://omarchy.cn/) oldalról.

### Teljes lemez vagy dual boot

A telepítő kétféle telepítést kínál:

- A **teljes lemezes telepítés** átveszi az egész meghajtót, és törli azt.
- A **szabad helyre telepítés** egy meghajtó lefoglalatlan területére teszi az Omarchyt. Így tudsz dual bootot használni Windows vagy egy másik OS mellett. Előbb ki kell kapcsolnod a BitLockert a Windowsban. Lásd: [dual boot telepítés](04-dual-boot-install.md).

### Használj vezetékes vagy 2.4ghz billentyűzetet!

A teljes lemezes titkosítás nem engedi, hogy indításkor Bluetooth billentyűzetről írd be a jelszót, ahogyan PC-n sem tudsz Bluetooth billentyűzettel belépni a BIOS-ba. Olyan billentyűzetre lesz szükséged, amely vagy 2.4ghz dongle-t, vagy kábelt használ (ami a késleltetés szempontjából amúgy is sokkal kellemesebb!). Én személy szerint imádom a [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) billentyűzetet!

### Telepítés másik tulajdonosnak

Ha valaki másnak állítasz be egy gépet (egy családtagnak, egy új alkalmazottnak, egy vevőnek), nem a személyes kérdéseket kellene megválaszolnod helyette. Nyomd meg a `Ctrl + C` billentyűkombinációt a telepítő legelső képernyőjén (a billentyűzet kiválasztásánál), és az Omarchy felajánlja, hogy helyette egy másik tulajdonosnak készíti elő a gépet.

A rendszer azonnal települ, de az összes személyes beállítás (billentyűzetkiosztás, felhasználónév, jelszó) elhalasztódik a gép első elindulásáig. A meghajtó továbbra is titkosított, és az új tulajdonos által azon az első indításkor kiválasztott jelszó lesz a titkosítási jelszó is.

Egy már használt gépet újratelepítés nélkül is át lehet adni. Lásd: [a számítógép alaphelyzetbe állítása](49-security.md).

### Felügyelet nélküli telepítések

Az ISO teljesen magától is tud települni, billentyűzet és varázsló nélkül, ha egy második meghajtón megkapja a konfigurációját. Így érdemes az Omarchyt alapképként kezelni VM-ekhez és flottagépekhez. Lásd: [felügyelet nélküli telepítések](06-unattended-installs.md).

### Titkosítás

Nincs lehetőség titkosítás nélkül telepíteni. Ez a biztonságos, felelős választás minden olyan számítógépnél, amely esetleg elveszhet vagy ellopható. Nem akarod, hogy bárki, aki hozzáfér a hardveredhez, hozzáférhessen az adataidhoz!

Olyan gépnél, amelynek úgy kell elindulnia, hogy senki sincs ott a lemezjelszó beírására, például egy távoli gépnél vagy egy olyannál, amelyet egy agentnek adtál át, kapcsold be helyette a [Jelszó nélküli bejelentkezés](49-security.md#passwordless-login) funkciót.

### Nyelv

Az Omarchy 50 nyelven beszél, ugyanazon a készleten, mint az omarchy.org, és az alapértelmezett nyelv az angol. A váltáshoz nyisd meg az Omarchy menüt, és lépj a _Beállítás > Régió > Nyelv_ menüpontra, vagy futtasd az `omarchy language <code>` parancsot egy terminálban (az `omarchy language list` mutatja a kódokat). A menü, az asztal és az Omarchy saját értesítései azonnal nyelvet váltanak, és minden utána megnyitott alkalmazás is követi őket. A már megnyitott alkalmazások az újraindításuk után váltanak.

![Az Omarchy menü angol, katalán, görög, lengyel és szingaléz között vált](images/language-menu.webp)

Ha meg akarod tartani a nyelvet, de a dátumokat, időket, számokat, pénzt, mértékegységeket és papírméreteket egy másik régió szokásai szerint akarod írni (például angolt európai dátumokkal és 24 órás órával), válassz egy régiót a _Beállítás > Régió > Formátumok_ alatt, ahol minden választáshoz tartozik egy minta, vagy futtasd az `omarchy region formats <code>` parancsot (az `omarchy region formats list` mutatja a kódokat). A _Ugyanaz, mint a nyelv_ visszatér a nyelv saját formátumaihoz. A nyelváltáshoz hasonlóan ez is az utána megnyitott alkalmazásokat éri el.

Az Omarchy két kiadásban érkezik. A kínai kiadásban az Omarchy kínai tükrei (azok a szerverek, amelyekről a frissítések letöltődnek) találhatók, valamint olyan alkalmazások a blokkoltak helyett, amelyek Kína szárazföldi részén is működnek, a gyorsbillentyűikkel együtt. A globális kiadás minden más. A telepítő egy Kína szárazföldi időzónája alapján választja a kínai kiadást.

A váltáshoz válaszd a _Kína_ vagy a _Globális_ lehetőséget a _Beállítás > Régió > Kiadás_ alatt, vagy futtasd az `omarchy region set cn` vagy az `omarchy region set global` parancsot. Ez azonnal hozzáadja a kiadás alkalmazásait és gyorsbillentyűit, és frissíti a rendszert a tükreiből; az olyan fejlesztői eszközök, mint az npm, a pip és a Go, a következő újraindításod után követik.

### Segítség, ha elakadtál

Ha elakadsz, általában találsz valakit, aki szívesen segít az _#omarchy-help_ csatornán a [közösségi Discordon](https://omarchy.org/discord).
