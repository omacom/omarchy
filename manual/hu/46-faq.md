# GYIK

### Hogyan válthatok a billentyűzetkiosztások között?

Válaszd ki a kívánt kiosztásokat az Omarchy menü _Setup > Keyboard > Keyboard Inputs_ pontja alatt, majd nyomd meg a `Super + I` billentyűkombinációt a közöttük való lépegetéshez, a `Super + Shift + I` billentyűkombinációt pedig a visszafelé lépegetéshez. A sáv mutatja az aktuális kiosztást, amint egynél több van beállítva, és kattintással is válthatsz rajta. További részletekért lásd: [Billentyűzet, egér, érintőpad](34-keyboard-mouse-trackpad.md).

### Hogyan állíthatom át az óra formátumát 12 órásra?

Kattints jobb gombbal a sávban lévő órára az elterjedt formátumok közötti lépegetéshez, beleértve a 12 órásokat is. A formátumot közvetlenül is beállíthatod:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Ez vasárnap 10:55 AM formában jeleníti meg az időt.

### Hogyan állíthatom át az időzónámat?

Futtasd az Omarchy menü _Setup > Region > Timezone_ pontját, és válassz a listából. Ha az időzóna helyes, de maga az óra elcsúszott, az _Update > Time_ újraindítja neked az időszinkronizálást.

### Hogyan állíthatom át a DNS-emet, oszthatom meg a Wi-Fi-met, vagy ellenőrizhetem a kapcsolatom sebességét?

Mindez a [hálózatkezelés](35-networking.md) alatt található.

### Hogyan ellenőrizhetem, milyen gyors a lemezem?

A _Trigger > Speed Test > Disk Speed Test_ élő olvasási és írási sebességet mér a meghajtódon, vagy terminálból az `omarchy disk speedtest` parancs használható.

### Hogyan adhatok hozzá nyomtatót?

A nyomtatás alapból be van állítva és fut, és minden nyomtatót magad adsz hozzá az alkalmazásindító _Print Settings_ pontjából (`Super + Alt + Space`).

Válaszd az _Add_ lehetőséget, és adj neki egy pillanatot a keresésre: az USB-n keresztül csatlakoztatott nyomtatót és a legtöbb hálózati nyomtatót megtalálja neked. Ha a tiéd nincs a listán, válaszd a _Network Printer > Internet Printing Protocol (ipp)_ lehetőséget, és add meg a címét — a nyomtató saját kijelzője vagy a weboldala megmondja, mi az, általában valami olyasmi, mint `192.168.1.50`, `ipp/print` sorral. A _Forward_ ezután illesztőprogramot kínál, ahol egy modern nyomtató az illesztőprogram nélküli _IPP Everywhere_ profillal működik a legjobban, egy régebbi pedig a modell saját illesztőprogramját igényli.

Kattints jobb gombbal egy nyomtatóra, és válaszd a _Set as Default_ lehetőséget annak kiválasztásához, melyiket használják először az alkalmazásaid, a _Properties_ lehetőséget pedig a papírméret, a kétoldalas nyomtatás és a minőség beállításához.

Az automatikus felderítés, ahol a hálózaton lévő nyomtatók hozzáadás nélkül jelennek meg, ideiglenesen ki van kapcsolva, amíg átdolgozzák, ezért a fenti első lépés a tiéd, nem automatikus. PDF-fájlba nyomtatni bármilyen nyomtató nélkül is lehet.

### Hogyan változtathatom meg, hová mentődnek a képernyőképek vagy a képernyőfelvételek?

A mentett képernyőképek alapértelmezés szerint a `~/Pictures/Screenshots` mappába kerülnek. Másik könyvtár használatához add hozzá ezt a `~/.config/uwsm/env.d/` alatti fájlhoz (például `~/.config/uwsm/env.d/capture`):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Ugyanezt megteheted a képernyőfelvételek esetében is az `OMARCHY_SCREENRECORD_DIR` használatával.

Az Omasnap automatikusan létrehozza a képernyőképek könyvtárát. A képernyőfelvételek könyvtárát hozd létre magad, majd indítsd újra az Omarchy rendszert, hogy bármelyik környezeti változtatás életbe lépjen.

### Hogyan tudom működésre bírni a hangszórókat + a webkamerát az Apple Studio Displayemen?

Azt hinnéd, hogy mindez egyszerűen az USB C csatlakoztatásával működik, de sajnos nem ez a helyzet. A megoldás, amelyet megbízhatóan működőnek találtam, [a WJESOG DisplayPort + USB-A => USB-C kábel](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/) használata. Ezután a hangszórók és a webkamera csodálatosan működnek.

Ne feledd, hogy az Omarchyban beépített fényerő-szabályozás érhető el az Apple kijelzőkhöz (a Studio és az XDR esetében is) a szokásos billentyűzeti fényerőgombokkal.

### Hogyan szabadulhatok meg az összes extra szoftvertől?

Ha nem akarsz olyan programokat, mint az Obsidian vagy a LibreOffice, vagy bármely más előre telepített cuccot, nagyon könnyen eltávolíthatod őket.

Futtasd a _Remove > Package_ lehetőséget az összes telepített csomag megtekintéséhez. Ezután a tab billentyűvel kiválaszthatod bármelyik eltávolítani kívánt csomagot, és a return billentyűvel megkezdheted az összes kiválasztott elem eltávolítását.

A _Remove > Web App_ lehetőséget az Omarchy menüből is használhatod bármelyik előre telepített webalkalmazás eltávolítására, amelyet nem akarsz.

Vagy futtasd a _Remove > Preinstalls_ lehetőséget, hogy egy menetben kisöpörd az összes előre telepített extrát — a webalkalmazásokat, a TUI-kat és az opcionális alkalmazásokat. Az őket indító gyorsbillentyűk velük együtt eltűnnek, így tiszta lappal maradsz a billentyűkiosztások terén, amelyet a sajátjaiddal tölthetsz meg a `~/.config/hypr/bindings.lua` fájlban.

---

Hibák és elromlott dolgok esetén lásd [a Hibaelhárítás szakaszt](45-troubleshooting.md).
