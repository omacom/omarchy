# Első lépések

Az Omarchy telepítése ISO-ból történik. Választhatsz a teljes lemezes telepítés között, amely átveszi az egész meghajtót, vagy a szabad helyre történő telepítés között, amely az Omarchy-t a meghajtó fel nem osztott területére helyezi — így tudsz dual bootot használni Windows vagy egy másik OS mellett (lásd [dual-boot telepítés](50-dual-boot-install.md) — vedd figyelembe, hogy ehhez előbb ki kell kapcsolnod a BitLockert a Windowsban). Akárhogy is, a telepítés alapértelmezés szerint teljes titkosítással történik, és a teljes lemezes opció törli a kiválasztott meghajtót, szóval mindenképp készíts biztonsági mentést, mielőtt egy meglévőt használnál!

Apple Silicon Macen ehelyett macOS-ből telepítesz, ISO és USB stick nélkül. Lásd [Omarchy Apple Siliconra](44-mac-support.md#omarchy-for-apple-silicon).

Előbb [töltsd le az Omarchy ISO-t](https://omarchy.org/), tedd rá egy USB stickre (használj [Rufus](https://rufus.ie/)-t Windowson, [balenaEtcher](https://etcher.balena.io/)-t Macen, vagy [caligula](https://github.com/ifd3f/caligula)-t Linuxon), és bootolj róla.

_Ki kell kapcsolnod a Secure Bootot és/vagy a TPM-et a BIOS-ban. Ezeket ki kell kapcsolnod ahhoz, hogy telepíteni tudd az Omarchy-t. Ezek Microsoft biztonsági sémák, amelyeket a Windowshoz és a Microsofthoz kötődő Linux disztribúciókhoz találtak ki._

Ezután válaszolj a konfigurációs kérdésekre, és erősítsd meg őket így:

 ![install-config](images/install-config.webp)

Ezután válassz ki egy meghajtót a telepítéshez, dőlj hátra, és nézd a telepítés show-ját. A leggyorsabb modern gépeken egy perc alatt megvan, de még egy régebbi számítógépen sem tarthat tovább 5 percnél.

 ![install-done](images/install-done.webp)

Most már készen állsz az Omarchy-ra!

### Használj vezetékes vagy 2.4ghz-es billentyűzetet!

A teljes lemezes titkosítás nem engedi, hogy indításkor Bluetooth billentyűzetről add meg a jelszót. Pont úgy, ahogy PC-n sem tudsz Bluetooth billentyűzetet használni a BIOS-ba lépéshez. Olyan billentyűzetre lesz szükséged, amely vagy 2.4ghz-es dongle-t használ, vagy kábelt (ami amúgy is sokkal jobb a latency miatt!). Én személy szerint imádom a [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard)-et!

### Telepítés egy másik tulajdonos számára

Ha valaki másnak állítasz be egy gépet — egy családtagnak, egy új alkalmazottnak, egy vevőnek —, nem neked kellene helyettük megválaszolnod a személyes kérdéseket. Nyomj `Ctrl + C`-t a telepítő legelső képernyőjén (a billentyűzet kiválasztásánál), és az Omarchy felajánlja, hogy ehelyett egy másik tulajdonos számára készíti elő a gépet. A rendszer azonnal települ, de minden személyes beállítás — billentyűzetkiosztás, felhasználónév, jelszó — arra az időpontra tolódik, amikor a gép először bootol. A meghajtó alapértelmezés szerint továbbra is titkosított, és az a jelszó, amelyet az új tulajdonos azon az első boot során választ, lesz a titkosítási jelszó is. (Egy olyan gép is átadható újratelepítés nélkül, amelyet már használtál — lásd [a számítógép alaphelyzetbe állítása](48-security.md).)

### Felügyelet nélküli telepítések

Az ISO teljesen magától is tud telepíteni — billentyűzet nélkül, varázsló nélkül —, ha egy második meghajtón megkapja a konfigurációját. Így érdemes az Omarchy-t alap image-ként kezelni VM-ekhez és flottában lévő gépekhez. Lásd [felügyelet nélküli telepítések](51-unattended-installs.md).

### Titkosítás

Az Omarchy mindig titkosítással települ. Ez a biztonságos, felelős választás minden olyan számítógépnél, amelyet esetleg elveszíthetnek vagy ellophatnak. Nem akarod, hogy bárki, aki hozzáfér a hardveredhez, hozzá tudjon férni az adataidhoz!

Egy olyan gépnél, amelynek úgy kell bootolnia, hogy nincs ott senki, aki beírná a lemez jelszavát, például egy távoli gépnél vagy egy olyannál, amelyet átadtál egy agentnek, ehelyett kapcsold be a [Passwordless login](48-security.md#passwordless-login) funkciót.

### Nyelv

Az Omarchy 50 nyelven beszél — ugyanazt a készletet, mint az omarchy.org —, és az alapértelmezett az angol. A váltáshoz nyisd meg az Omarchy menüt, és menj a _Setup > Region > Language_ menüpontra, vagy futtasd terminálban az `omarchy language <code>` parancsot (az `omarchy language list` mutatja a kódokat). A menü, az asztal és az Omarchy saját értesítései azonnal nyelvet váltanak, és minden alkalmazás is követi őket, amelyet ezután nyitsz meg. A már nyitva lévő appok akkor váltanak, ha újraindítod őket.

Ha meg akarod tartani a nyelvet, de a dátumokat, időpontokat, számokat, pénzt, mértékegységeket és papírméreteket egy másik régió szokásai szerint akarod írni (például angol nyelv európai dátumokkal és 24 órás órával), válassz ki egy régiót a _Setup > Region > Formats_ alatt, ahol minden választásnál minta is szerepel, vagy futtasd az `omarchy region formats <code>` parancsot (az `omarchy region formats list` mutatja a kódokat). A _Same as language_ visszaállít a nyelv saját formátumaira. Ahogy a nyelvválasztásnál is, ez az ezután megnyitott appokat éri el.

### Segítség, ha elakadtál

Ha elakadsz, a _#omarchy-help_ csatornán a [közösségi Discordon](https://omarchy.org/discord) általában találsz valakit, aki szívesen segít.
