# Az Omarchy telepítése

Apple Silicon Macen a macOS alól telepítesz, ISO és pendrive nélkül. Lásd: [Omarchy Apple Siliconra](05-mac-support.md#omarchy-for-apple-silicon).

Más támogatott gépeken az Omarchy pendrive-ról települ: a leggyorsabb modern gépeken akár néhány másodperc alatt, egy régebbi számítógépen pedig legfeljebb 30 másodperc alatt. A telepítés mindig teljesen titkosított, a teljes lemezes telepítés pedig törli a kiválasztott meghajtót, ezért ha meglévőt használsz, előtte mindenképpen készíts biztonsági mentést!

1. [Töltsd le az Omarchy ISO-t](https://omarchy.org/) a gépedhez (lásd alább: [melyik ISO](#which-iso)).
2. Tedd rá egy pendrive-ra. Használd a [Rufus](https://rufus.ie/) alkalmazást Windowson, a [balenaEtcher](https://etcher.balena.io/) alkalmazást Macen, vagy a [caligula](https://github.com/ifd3f/caligula) alkalmazást Linuxon.
3. Kapcsold ki a **Secure Boot** funkciót az UEFI-beállításokban (azon a firmware-képernyőn, amelyet a régebbi PC-k BIOS-nak hívnak), de a **TPM 2.0**-t hagyd bekapcsolva. Az Omarchy támogatja a Secure Bootot, de maga a pendrive egyelőre nem tud elindulni bekapcsolt állapotában, ezért az Omarchy telepítése után [állítsd be](49-security.md#secure-boot).
4. Indítsd el a rendszert a pendrive-ról.
5. Válaszolj a konfigurációs kérdésekre, majd erősítsd meg őket így:

   ![A telepítő összesítő táblázata a válaszaidról, alatta az Yes és a „No, change it” felirattal](images/install-config.webp)

6. Válassz meghajtót a telepítéshez, majd dőlj hátra, és nézd a telepítési műsort.

   ![A telepítő azt jelzi, hogy az Omarchy 2.51 másodperc alatt települt, egy Reboot Now gombbal](images/install-done.webp)

Most már készen állsz az Omarchyra!

Még nem állsz készen a telepítésre? Nyomd meg a `Space` billentyűt a telepítő üdvözlőképernyőjén, hogy a teljes Omarchy-asztalt kipróbáld anélkül, hogy a lemezeidhez hozzáérnél. A géped hardvere és illesztőprogramjai be vannak állítva a munkamenethez, így élesben tesztelheted a Wi-Fi-t, a hangot, a témákat és az alkalmazásokat.

### Melyik ISO

Három ISO érhető el, ezért azt válaszd, amelyik a gépedhez való:

- **x86** Intel vagy AMD processzorral rendelkező PC-khez.
- **ARM** az NVIDIA DGX Sparkhoz, az ASUS és a Dell RTX Spark laptopjaihoz, valamint a Raspberry Pi 4-hez.
- **Snapdragon** Qualcomm Snapdragon processzorral rendelkező laptopokhoz.

Kína szárazföldi területén a kínai kiadás ISO-fájljait töltsd le inkább az [omarchy.cn](https://omarchy.cn/) oldalról.

### Teljes lemezes telepítés vagy dual boot

A telepítő kétféle telepítést kínál:

- A **teljes lemezes telepítés** átveszi az egész meghajtót, és mindent töröl róla.
- A **szabad helyre történő telepítés** az Omarchyt a meghajtó lefoglalatlan területére teszi. Így tudsz dual bootot használni a Windows vagy egy másik OS mellett. Előbb ki kell kapcsolnod a BitLockert a Windowsban. Lásd: [dual-boot telepítés](04-dual-boot-install.md).

### Használj vezetékes vagy 2.4ghz-es billentyűzetet!

A teljes lemezes titkosítás miatt induláskor nem tudod Bluetooth-billentyűzetről megadni a jelszót, ahogy PC-n sem tudsz Bluetooth-billentyűzettel belépni a BIOS-ba. Olyan billentyűzetre lesz szükséged, amely 2.4ghz-es dongle-t vagy kábelt használ (ami a késleltetés szempontjából amúgy is sokkal jobb!). Én személy szerint imádom a [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) billentyűzetet!

### Telepítés másik tulajdonos számára

Ha valaki másnak állítasz be egy gépet (családtagnak, új alkalmazottnak, vevőnek), nem neked kellene helyettük válaszolnod a személyes kérdésekre. Nyomd meg a `Ctrl + C` billentyűkombinációt a telepítő legelső képernyőjén (a billentyűzet kiválasztásánál), és az Omarchy felajánlja, hogy inkább másik tulajdonos számára készíti elő a gépet.

A rendszer azonnal települ, de minden személyes beállítás (billentyűzetkiosztás, felhasználónév, jelszó) arra az időpontra marad, amikor a gép először elindul. A meghajtó továbbra is titkosított, és az új tulajdonos által az első induláskor választott jelszó lesz a titkosítási jelszó is.

Egy már használt gépet is átadhatsz újratelepítés nélkül. Lásd: [a számítógép visszaállítása](49-security.md).

### Felügyelet nélküli telepítések

Az ISO teljesen önállóan is tud telepíteni, billentyűzet és varázsló nélkül, ha egy második meghajtón megkapja a konfigurációját. Így kezelheted az Omarchyt VM-ek és gépflották alapképfájljaként. Lásd: [felügyelet nélküli telepítések](06-unattended-installs.md).

### Titkosítás

Nincs lehetőség titkosítás nélküli telepítésre. Ez a biztonságos, felelős választás minden olyan számítógépnél, amely elveszhet vagy ellophatják. Nem akarod, hogy bárki, aki hozzáfér a hardveredhez, hozzáférhessen az adataidhoz is!

Olyan gépnél, amelynek úgy kell elindulnia, hogy nincs ott senki, aki beírná a lemez jelszavát — például egy távoli gépnél vagy egy agentnek átadott gépnél —, inkább kapcsold be a [Jelszó nélküli bejelentkezés](49-security.md#passwordless-login) funkciót.

### Segítség, ha elakadsz

Ha elakadsz, általában találsz valakit, aki szívesen segít a _#omarchy-help_ csatornán a [közösségi Discordon](https://omarchy.org/discord).
