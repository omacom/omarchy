# GYIK

Rövid válaszok az első hetekben felmerülő kérdésekre, a teljes leírást tartalmazó fejezetre mutató hivatkozással. Ha valami inkább elromlott, mintsem ismeretlen, lásd a [Hibaelhárítás](50-troubleshooting.md) című fejezetet.

## Az első nap

### Hogyan nyitom meg a menüt vagy indítok el egy alkalmazást?

Nyomd meg a `Super + Space` billentyűkombinációt. Ez megnyitja az Omarchy menüt, amely egyben az alkalmazásindító is: kezdd el beírni egy alkalmazás nevét, majd nyomd meg az `Enter` billentyűt. A `Super + Alt + Space` minden alkalmazást rácsként jelenít meg. Lásd az [ablakok és munkaterületek](08-navigation.md) című fejezetet.

### Hogyan zárok be egy ablakot?

Használd a `Super + W` billentyűkombinációt. A mozgatáshoz, átméretezéshez és a többihez lásd az [ablakok és munkaterületek](08-navigation.md) című fejezetet.

### Hogyan látom az összes gyorsbillentyűt?

A `Super + K` a képernyőn megjeleníti az összes fontosabbat. A teljes referenciához lásd a [gyorsbillentyűk](10-hotkeys.md) című fejezetet.

### Hogyan telepítek egy alkalmazást?

Válaszd az _Telepítés > Csomag_ lehetőséget az Omarchy menüben, és írd be a nevét. Ha ott nincs, próbáld az _Telepítés > AUR_ lehetőséget. Lásd a [szoftverek telepítése és eltávolítása](17-other-packages.md) című fejezetet.

### Hogyan szabadulok meg az összes felesleges szoftvertől?

Ha nem szeretnél olyan programokat, mint az Obsidian vagy a LibreOffice, vagy bármelyik másik előre telepített dolgot, nagyon könnyen eltávolíthatod őket:

- **Egy csomag egyszerre:** futtasd az _Eltávolítás > Csomag_ lehetőséget, hogy lásd minden telepített csomagot. A `Tab` billentyűvel válaszd ki mindazokat, amelyeket el szeretnél távolítani, majd a `Return` billentyűvel távolítsd el az összes kiválasztottat.
- **Webalkalmazások:** az _Eltávolítás > Webalkalmazás_ lehetőséggel eltávolíthatod bármelyik előre telepített webalkalmazást, amelyet nem szeretnél.
- **Minden egyszerre:** futtasd az _Eltávolítás > Előre telepített elemek_ lehetőséget, hogy egyszerre kisöpörd az összes előre telepített extrát (webalkalmazásokat, TUIs elemeket és opcionális alkalmazásokat). Az őket indító gyorsbillentyűk is eltűnnek velük együtt, így tiszta lappal indulsz a billentyűkombinációk terén, amelyeket a sajátjaiddal tölthetsz meg a _Beállítás > Billentyűzet > Billentyűkombinációk_ alatt.

### Hogyan vonok vissza egy félresikerült frissítést?

Indítsd a rendszert az Omarchy által a frissítés előtt készített pillanatképből. Lásd a [rendszer-pillanatképek](48-system-snapshots.md) című fejezetet.

### Hogyan változtatom meg a jelszavamat?

Az Omarchy menü _Frissítés > Jelszó_ menüpontja együtt változtatja meg a bejelentkezési jelszavadat és a lemez jelszavát. Lásd a [biztonság](49-security.md#changing-your-passwords) című fejezetet.

### Hogyan futtatom az Omarchy rendszert a Windows mellett?

Lásd a [kettős rendszerindítás Windowsszal](04-dual-boot-install.md) című fejezetet. Ha ehelyett a Windowst szeretnéd az Omarchy belsejében futtatni, lásd a [Windows VM](24-windows-vm.md) című fejezetet.

## Billentyűzet, óra és régió

### Hogyan váltok a billentyűzetkiosztások között?

Válaszd ki a kívánt kiosztásokat az Omarchy menü _Beállítás > Billentyűzet > Kiosztások_ pontja alatt, majd nyomd meg a `Super + I` billentyűkombinációt a közöttük való léptetéshez, a `Super + Shift + I` billentyűkombinációt pedig a visszafelé lépéshez. A felső sáv mutatja az aktuális kiosztásodat, amint egynél több van, és rákattintva is válthatsz. Lásd a [Billentyűzet, egér, érintőpad](35-keyboard-mouse-trackpad.md) című fejezetet.

### Hogyan állítom az óraformátumot 12 órásra?

Kattints jobb gombbal az órára a felső sávban, hogy végiglépkedj a gyakori formátumokon, beleértve a 12 órásakat is. A formátumot közvetlenül is beállíthatod:

```
omarchy bar set omarchy.clock format "dddd h:mm AP"
```

Ez így jelenik meg: Vasárnap 10:55 AM.

### Hogyan változtatom meg az időzónámat?

Futtasd az _Beállítás > Régió > Időzóna_ lehetőséget az Omarchy menüben, és válassz a listából. Amikor utazol, az Omarchy észreveszi, hogy a helyi idő eltér, és felajánlja a váltást. Ha az időzóna helyes, de maga az óra elcsúszott, az _Frissítés > Idő_ újraindítja neked az időszinkronizálást.

## Hálózat és lemezek

### Hogyan változtatom meg a DNS-emet, osztom meg a Wi-Fi-met, vagy ellenőrzöm a kapcsolatom sebességét?

A DNS a _Beállítás > Hálózat > DNS_ alatt található, a _Beállítás > Hálózat > QR Code_ egy olyan kódot mutat, amelyet egy telefon beolvashat, hogy csatlakozzon a Wi-Fi-dhez, az _Indítás > Sebességteszt > Hálózat_ pedig megméri a kapcsolatodat. Lásd a [hálózatkezelés](36-networking.md) című fejezetet.

### Hogyan ellenőrizhetem, milyen gyors a lemezem?

Az _Indítás > Sebességteszt > Lemez_ a meghajtód élő olvasási és írási sebességét méri, vagy használd az `omarchy disk speedtest` parancsot a terminálból.

## Nyomtatók és kijelzők

### Hogyan adok hozzá egy nyomtatót?

A nyomtatás gyárilag be van állítva és fut, de a hálózaton lévő nyomtatók nem jelennek meg maguktól, ezért mindegyiket magadnak kell hozzáadnod:

1. Nyisd meg a _Nyomtatási beállítások_ alkalmazást az alkalmazásrácsból (`Super + Alt + Space`).
2. Válaszd a _Hozzáadás_ lehetőséget, és adj neki egy pillanatot a keresésre. Az USB-n keresztül csatlakoztatott nyomtatót és a legtöbb hálózati nyomtatót megtalálja neked.
3. Ha a tiéd nincs a listában, válaszd a _Hálózati nyomtató > Internet Printing Protocol (ipp)_ lehetőséget, és add meg a címét. A nyomtató saját kijelzője vagy a weboldala megmondja, mi az, általában valami olyasmi, mint `192.168.1.50`, `ipp/print` sorral.
4. Válaszd a _Tovább_ lehetőséget, és válassz egy illesztőprogramot. Egy modern nyomtató az illesztőprogram nélküli _IPP Everywhere_ profillal működik a legjobban, egy régebbihez pedig a modell saját illesztőprogramja kell.

Kattints jobb gombbal egy nyomtatóra, és válaszd a _Beállítás alapértelmezettként_ lehetőséget annak kiválasztásához, amelyiket az alkalmazásaid elsőként érjenek el, a _Tulajdonságok_ lehetőséget pedig a papírméret, a duplex és a minőség beállításához.

A PDF-fájlba nyomtatás nyomtató nélkül is működik.

### Hogyan tudom működésre bírni a hangszórókat + webkamerát az Apple Studio Display kijelzőmön?

Azt hinné az ember, hogy elég bedugni az USB-C-t, és minden működik, de sajnos nem ez a helyzet. A megoldás, amit megbízhatóan működőnek találtam, [a WJESOG DisplayPort + USB-A => USB-C kábel](https://www.amazon.com/WJESOG-DisplayPort-Adapter-Converter-Thunderbolt/dp/B0BNX7MS6N/) használata. Onnantól a hangszórók és a webkamera is hibátlanul működnek.

Az Apple kijelzők (mind a Studio, mind az XDR) fényerejének szabályozása be van építve, a szokásos billentyűzetes fényerőgombokon. Lásd a [monitorok](34-monitors.md#apple-displays) című fejezetet.

## Fájlok

### Hogyan változtatom meg, hová mentődnek a képernyőképek vagy a képernyőfelvételek?

A mentett képernyőképek alapértelmezés szerint a `~/Pictures/Screenshots` helyre kerülnek. Más könyvtár használatához add ezt hozzá egy fájlhoz a `~/.config/uwsm/env.d/` alatt (például a `~/.config/uwsm/env.d/capture` fájlhoz):

```
export OMASNAP_SCREENSHOT_DIR="$HOME/Pictures/Captures"
```

Ugyanezt megteheted a képernyőfelvételekkel is az `OMARCHY_SCREENRECORD_DIR` használatával.

Az Omasnap, a képernyőkép-készítő eszköz automatikusan létrehozza a képernyőképek könyvtárát. A képernyőfelvételek könyvtárát magadnak kell létrehoznod, majd indítsd újra az Omarchy rendszert, hogy bármelyik módosítás életbe lépjen.
