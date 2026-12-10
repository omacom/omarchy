# GYIK

Rövid válaszok azokra a kérdésekre, amelyeket az emberek az első néhány hetükben feltesznek, a teljes történetet tartalmazó fejezetre mutató hivatkozással. Ha valami inkább elromlott, mintsem ismeretlen, lásd: [Hibaelhárítás](50-troubleshooting.md).

## Első nap

### Hogyan nyitom meg a menüt vagy indítok el egy alkalmazást?

Nyomd le a `Super + Space` billentyűkombinációt. Ezzel megnyílik az Omarchy menü, amely egyben az alkalmazásindító is: kezdd el beírni egy alkalmazás nevét, és nyomd le az `Enter` billentyűt. A `Super + Alt + Space` minden alkalmazást rácsként jelenít meg. Lásd: [ablakok és munkaterületek](08-navigation.md).

### Hogyan zárok be egy ablakot?

`Super + W`. Az áthelyezésről, az átméretezésről és a többiről lásd: [ablakok és munkaterületek](08-navigation.md).

### Hogyan jelenítem meg az összes gyorsbillentyűt?

A `Super + K` megjeleníti az összes fő gyorsbillentyűt a képernyőn. A teljes referenciát lásd: [gyorsbillentyűk](10-hotkeys.md).

### Hogyan telepítek egy alkalmazást?

Válaszd az _Telepítés > Csomag_ lehetőséget az Omarchy menüben, és írd be a nevét. Ha nincs ott, próbáld ki a _Telepítés > AUR_ lehetőséget. Lásd: [szoftverek telepítése és eltávolítása](17-other-packages.md).

### Hogyan szabadulok meg az összes extra szoftvertől?

Ha nem kellenek az olyan programok, mint az Obsidian vagy a LibreOffice, vagy bármelyik más előre telepített dolog, nagyon könnyen eltávolíthatod őket:

- **Egyszerre egy csomag:** futtasd az _Eltávolítás > Csomag_ lehetőséget, hogy megnézd az összes telepített csomagot. Válaszd ki a `Tab` billentyűvel mindazokat, amelyeket el szeretnél távolítani, majd távolíts el minden kiválasztottat a `Return` billentyűvel.
- **Webalkalmazások:** a _Eltávolítás > Webalkalmazás_ lehetőséggel távolíthatsz el bármelyik előre telepített webalkalmazást, amelyre nincs szükséged.
- **Mindent egyszerre:** futtasd az _Eltávolítás > Előre telepítettek_ lehetőséget, hogy egy mozdulattal kisöpörd az összes előre telepített extrát (webalkalmazásokat, TUI-kat és opcionális alkalmazásokat). Az őket elindító gyorsbillentyűk is eltűnnek velük együtt, így tiszta lappal kezdhetsz, amelyet a saját gyorsbillentyűiddel tölthetsz meg a _Beállítás > Billentyűzet > Billentyűkombinációk_ alatt.

### Hogyan vonhatok vissza egy rosszul sikerült frissítést?

Indítsd el újra a rendszert abból a pillanatképből, amelyet az Omarchy a frissítés előtt készített. Lásd: [rendszerpillanatképek](48-system-snapshots.md).

### Hogyan változtatom meg a jelszavamat?

Az Omarchy menü _Frissítés > Jelszó_ lehetősége együtt változtatja meg a bejelentkezési jelszavadat és a lemez jelszavát. Lásd: [biztonság](49-security.md#changing-your-passwords).

### Hogyan futtatom az Omarchy-t a Windows mellett?

Lásd: [kettős indítás a Windowsszal](04-dual-boot-install.md). Ha helyette a Windowst szeretnéd az Omarchy belsejében futtatni, lásd: [Windows VM](24-windows-vm.md).

## Billentyűzet, óra és régió

### Hogyan válthatok a billentyűzetkiosztások között?

Válaszd ki a kívánt kiosztásokat az Omarchy menü _Beállítás > Billentyűzet > Billentyűzetbevitelek_ lehetősége alatt, majd nyomd le a `Super + I` billentyűkombinációt közöttük való váltogatáshoz, a `Super + Shift + I` billentyűkombinációt pedig a visszafelé váltáshoz. A felső sáv mutatja az aktuális kiosztásodat, amint egynél több is van, és kattintással is válthatsz. Lásd: [Billentyűzet, egér, érintőpad](35-keyboard-mouse-trackpad.md).

### Hogyan változtatom meg az óra formátumát 12 órásra?

Kattints a jobb gombbal a felső sávban lévő órára az általános formátumok, köztük a 12 órásak közötti váltogatáshoz. A formátumot közvetlenül is beállíthatod:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Ez a következőt jeleníti meg: Vasárnap 10:55 AM.

### Hogyan változtatom meg az időzónámat?

Futtasd az Omarchy menü _Beállítás > Régió > Időzóna_ lehetőségét, és válassz a listából. Ha az időzóna megfelelő, de maga az óra eltért, az _Frissítés > Idő_ újraindítja neked az időszinkronizálást.

## Hálózat és lemezek

### Hogyan változtatom meg a DNS-emet, osztom meg a Wi-Fi-met, vagy ellenőrzöm a kapcsolat sebességét?

A DNS a _Beállítás > Hálózat > DNS_ alatt található, a _Beállítás > Hálózat > QR Code_ egy olyan kódot jelenít meg, amelyet egy telefon beolvashat a Wi-Fi-hálózatodhoz való csatlakozáshoz, a _Indítás > Sebességteszt > Hálózati sebességteszt_ pedig a kapcsolatodat méri. Lásd: [hálózatkezelés](36-networking.md).

### Hogyan ellenőrizhetem, milyen gyors a lemezem?

A _Indítás > Sebességteszt > Lemezsebesség-teszt_ valós időben méri a meghajtód olvasási és írási sebességét, vagy használd a `omarchy disk speedtest` parancsot a terminálból.

## Nyomtatók és kijelzők

### Hogyan adok hozzá egy nyomtatót?

A nyomtatás készen van beállítva és fut, amint kicsomagolod a rendszert, de a hálózaton lévő nyomtatók nem jelennek meg maguktól, ezért mindegyiket magadnak kell hozzáadnod:

1. Nyisd meg a _Nyomtatási beállítások_ lehetőséget az alkalmazásrácsból (`Super + Alt + Space`).
2. Válaszd a _Hozzáadás_ lehetőséget, és adj neki egy pillanatot a keresésre. Az USB-n keresztül csatlakoztatott nyomtatót és a legtöbb hálózati nyomtatót megtalálja neked.
3. Ha a tiéd nincs a listában, válaszd a _Hálózati nyomtató > Internet Printing Protocol (ipp)_ lehetőséget, és add meg a címét. A nyomtató saját kijelzője vagy a weboldala megmondja, mi az, általában valami olyasmi, mint a `192.168.1.50` egy `ipp/print` sorral.
4. Válaszd a _Tovább_ lehetőséget, és válassz egy illesztőprogramot. Egy modern nyomtató az illesztőprogram nélküli _IPP Everywhere_ profillal működik a legjobban, egy régebbi pedig a modell saját illesztőprogramját igényli.

Kattints a jobb gombbal egy nyomtatóra, és válaszd az _Beállítás alapértelmezettként_ lehetőséget annak kiválasztásához, hogy az alkalmazásaid elsőként melyiket használják, valamint a _Tulajdonságok_ lehetőséget a papírméret, a duplex és a minőség beállításához.

A PDF-fájlba nyomtatás nyomtató nélkül is működik.

### Hogyan hozom működésbe a hangszórókat és a webkamerát az Apple Studio Display kijelzőmön?

Azt hinné az ember, hogy mindennek működnie kell egyszerűen az USB-C csatlakoztatása után, de ez sajnos nem így van. Az a megoldás, amelyet megbízhatóan működőnek találtam, [a WJESOG DisplayPort + USB-A => USB-C kábel](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/) használata. Ezután a hangszórók és a webkamera hibátlanul működnek.

Az Apple-kijelzők (mind a Studio, mind az XDR) fényerő-szabályozása be van építve, a szokásos billentyűzeti fényerőgombokra. Lásd: [monitorok](34-monitors.md#apple-displays).

## Fájlok

### Hogyan változtatom meg, hová mentődnek a képernyőképek vagy a képernyőfelvételek?

A mentett képernyőképek alapértelmezés szerint a `~/Pictures/Screenshots` mappába kerülnek. Egy másik könyvtár használatához add hozzá ezt egy fájlhoz a `~/.config/uwsm/env.d/` alatt (például a `~/.config/uwsm/env.d/capture` fájlhoz):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Ugyanezt megteheted a képernyőfelvételek esetén is az `OMARCHY_SCREENRECORD_DIR` használatával.

Az Omasnap, a képernyőkép-készítő eszköz, automatikusan létrehozza a képernyőképeinek könyvtárát. A képernyőfelvételek könyvtárát magadnak kell létrehoznod, majd indítsd újra az Omarchy-t, hogy bármelyik változtatás életbe lépjen.
