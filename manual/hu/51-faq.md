# GYIK

Rövid válaszok azokra a kérdésekre, amelyeket az emberek az első hetekben feltesznek, egy hivatkozással ahhoz a fejezethez, amelyben a teljes történet szerepel. Ha valami inkább elromlott, mintsem ismeretlen, lásd: [Hibaelhárítás](50-troubleshooting.md).

## Első nap

### Hogyan nyitom meg a menüt vagy indítok el egy alkalmazást?

Nyomd meg a `Super + Space` billentyűkombinációt. Ez megnyitja az Omarchy menüt, amely egyben az alkalmazásindító is: kezd el gépelni egy alkalmazás nevét, majd nyomd meg az `Enter` billentyűt. A `Super + Alt + Space` minden alkalmazást rácsként jelenít meg. Lásd: [ablakok és munkaterületek](08-navigation.md).

### Hogyan zárok be egy ablakot?

`Super + W`. Az áthelyezésről, az átméretezésről és a többiről lásd: [ablakok és munkaterületek](08-navigation.md).

### Hogyan láthatom az összes gyorsbillentyűt?

A `Super + K` a főbbeket mind megjeleníti a képernyőn. A teljes referenciáért lásd: [gyorsbillentyűk](10-hotkeys.md).

### Hogyan telepítek egy alkalmazást?

Válaszd a _Telepítés > Csomag_ lehetőséget az Omarchy menüben, és gépeld be a nevét. Ha nincs ott, próbáld a _Telepítés > AUR_ lehetőséget. Lásd: [szoftverek telepítése és eltávolítása](17-other-packages.md).

### Hogyan szabadulok meg az összes felesleges szoftvertől?

Ha nem akarsz olyan programokat, mint az Obsidian vagy a LibreOffice, vagy bármelyik más előre telepített cuccot, nagyon könnyen eltávolíthatod őket:

- **Egyszerre egy csomag:** indítsd el az _Eltávolítás > Csomag_ elemet, hogy lásd az összes telepített csomagot. A `Tab` billentyűvel válaszd ki mindazokat, amelyeket el szeretnél távolítani, majd a `Return` billentyűvel távolítsd el az összes kiválasztottat.
- **Webalkalmazások:** használd az _Eltávolítás > Webalkalmazás_ elemet bármelyik olyan előre telepített webalkalmazás eltávolításához, amelyet nem akarsz.
- **Minden egyszerre:** indítsd el az _Eltávolítás > Előre telepítettek_ elemet, hogy egy menetben kisöpörd az összes előre telepített extrát (webalkalmazásokat, TUI alkalmazásokat és opcionális alkalmazásokat). Az őket indító gyorsbillentyűk velük együtt eltűnnek, így tiszta lappal maradsz a billentyűkiosztások terén, amelyet a _Beállítás > Billentyűzet > Billentyűkiosztások_ alatt tölthetsz fel a sajátjaiddal.

### Hogyan vonhatok vissza egy félresikerült frissítést?

Indítsd el a rendszert arról a pillanatképről, amelyet az Omarchy a frissítés előtt készített. Lásd: [rendszerpillanatképek](48-system-snapshots.md).

### Hogyan változtatom meg a jelszavamat?

Az Omarchy menü _Frissítés > Jelszó_ eleme együtt változtatja meg a bejelentkezési jelszavadat és a lemez jelszavát. Lásd: [biztonság](49-security.md#changing-your-passwords).

### Hogyan futtathatom az Omarchyt a Windows mellett?

Lásd: [kettős rendszerindítás Windowsszal](04-dual-boot-install.md). Ha ehelyett a Windowst futtatnád az Omarchyn belül, lásd: [Windows VM](24-windows-vm.md).

## Billentyűzet, óra és régió

### Hogyan válthatok a billentyűzetkiosztások között?

Válaszd ki a kívánt kiosztásokat az Omarchy menü _Beállítás > Billentyűzet > Kiosztások_ pontjában, majd nyomd meg a `Super + I` billentyűkombinációt a közöttük való lépegetéshez, a `Super + Shift + I` billentyűkombinációt pedig a visszafelé lépéshez. A felső sáv mutatja az aktuális kiosztásodat, amint egynél több van, és rákattintva is válthatsz. Lásd: [Billentyűzet, egér, érintőpad](35-keyboard-mouse-trackpad.md).

### Hogyan állítom át az óra formátumát 12 órásra?

Kattints jobb gombbal a felső sávban lévő órára, hogy végiglépegess a gyakori formátumokon, köztük a 12 órásakon is. Közvetlenül is beállíthatod a formátumot:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Ez a következőt fogja megjeleníteni: Vasárnap 10:55 AM.

### Hogyan változtatom meg az időzónámat?

Indítsd el az Omarchy menüben a _Beállítás > Régió > Időzóna_ elemet, és válassz a listából. Ha az időzóna helyes, de maga az óra elcsúszott, a _Frissítés > Idő_ újraindítja neked az időszinkronizálást.

## Hálózat és lemezek

### Hogyan változtatom meg a DNS-emet, osztom meg a Wi-Fi-met, vagy ellenőrzöm a kapcsolatom sebességét?

A DNS a _Beállítás > Hálózat > DNS_ alatt található, a _Beállítás > Hálózat > QR Code_ egy olyan kódot mutat, amelyet egy telefon beolvashat, hogy csatlakozzon a Wi-Fi-dhez, a _Indítás > Sebességteszt > Hálózat_ pedig megméri a kapcsolatodat. Lásd: [hálózatkezelés](36-networking.md).

### Hogyan ellenőrizhetem, milyen gyors a lemezem?

Az _Indítás > Sebességteszt > Lemez_ a meghajtód valós olvasási és írási sebességét méri, vagy a terminálból az `omarchy disk speedtest` parancs.

## Nyomtatók és kijelzők

### Hogyan adok hozzá nyomtatót?

A nyomtatás be van állítva és azonnal működik, de a hálózaton lévő nyomtatók nem jelennek meg maguktól, ezért mindegyiket magadnak kell hozzáadnod:

1. Nyisd meg a _Nyomtatási beállítások_ alkalmazást az alkalmazásrácsból (`Super + Alt + Space`).
2. Válaszd a _Hozzáadás_ lehetőséget, és adj neki egy pillanatot a keresésre. Egy USB kapcsolaton keresztül csatlakoztatott nyomtatót és a legtöbb hálózati nyomtatót megtalálja neked.
3. Ha a tiéd nincs a listában, válaszd a _Hálózati nyomtató > Internet Printing Protocol (ipp)_ lehetőséget, és add meg a címét. A nyomtató saját kijelzője vagy a weboldala megmondja, mi az, általában valami olyasmi, mint a `192.168.1.50`, `ipp/print` várólistával.
4. Válaszd a _Tovább_ lehetőséget, és válassz egy illesztőprogramot. Egy modern nyomtató az illesztőprogram nélküli _IPP Everywhere_ profillal működik a legjobban, egy régebbi pedig a modell saját illesztőprogramját igényli.

Kattints jobb gombbal egy nyomtatóra, és válaszd a _Beállítás alapértelmezettként_ lehetőséget annak kiválasztásához, melyiket érjék el először az alkalmazásaid, a _Tulajdonságok_ lehetőséget pedig a papírméret, a kétoldalas nyomtatás és a minőség beállításához.

A PDF fájlba történő nyomtatás egyáltalán semmilyen nyomtató nélkül működik.

### Hogyan hozom működésre a hangszórókat + a webkamerát az Apple Studio Display esetében?

Azt hinné az ember, hogy mindez működik pusztán az USB-C csatlakoztatásával, de sajnos nem ez a helyzet. A megoldás, amelyet a megbízható működésre találtam, [a WJESOG DisplayPort + USB-A => USB-C kábel](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/) használata. Ezután a hangszórók és a webkamera remekül működnek.

Az Apple kijelzők (mind a Studio, mind az XDR) fényerejének szabályozása be van építve, a szokásos billentyűzeti fényerőbillentyűkön. Lásd: [monitorok](34-monitors.md#apple-displays).

## Fájlok

### Hogyan változtatom meg, hová mentődnek a képernyőképek vagy a képernyőfelvételek?

Az elmentett képernyőképek alapértelmezés szerint a `~/Pictures/Screenshots` mappába kerülnek. Másik könyvtár használatához add hozzá ezt egy fájlhoz a `~/.config/uwsm/env.d/` alatt (például a `~/.config/uwsm/env.d/capture` fájlhoz):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Ugyanezt megteheted a képernyőfelvételekhez is az `OMARCHY_SCREENRECORD_DIR` használatával.

Az Omasnap, a képernyőkép-készítő eszköz automatikusan létrehozza a képernyőképek könyvtárát. A képernyőfelvételek könyvtárát magad hozd létre, majd indítsd újra az Omarchyt, hogy bármelyik változtatás életbe lépjen.
