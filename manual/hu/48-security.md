# Biztonság

Az Omarchy rendkívül komolyan veszi a biztonságot. Ennek olyan operációs rendszernek kell lennie, amelyet _Valódi Munkára_ használhatsz a _Valódi Világban_. Ahol egy laptop elvesztése nem vezethet biztonsági vészhelyzethez. Íme, ezt tesszük:

1. *A teljes lemeztitkosítás mindig be van kapcsolva*: Ez a legfontosabb lépés az adataid fizikai védelmének biztosításához. Ha a számítógéped elveszik vagy ellopják, az adatok teljesen titkosítva vannak a szabványos LUKS (Linux Unified Key Setup) használatával.
2. *A tűzfal alapértelmezetten engedélyezve van*: Alapértelmezetten minden bejövő forgalom le van tiltva, néhány kivétellel: az 53317-es port a [LocalSend](https://localsend.org/) számára; a DNS-lekérdezések a számítógép saját feloldójához a Docker bridge címén (172.17.0.1), amelyeket a Docker a konténereinek adott privát címtartományokból fogad el; és a multicast DNS (5353-as port), amely lehetővé teszi, hogy a nyomtatók és más eszközök a hálózatodon megtalálják egymást, és ott a számítógéped nevét is bejelenti. Ezeken felül a tűzfal megtartja az UFW szabványos engedélyeit a pingre, a címszerzésre az útválasztódtól (DHCP) és az UPnP-felderítésre. Még az ssh is ki van kapcsolva, amíg be nem kapcsolod a _Beállítás > Biztonság > SSHD_ menüponton keresztül, amely engedélyezi az SSH-kulcsodat, kikapcsolja a jelszavas bejelentkezéseket, és csak ezután nyitja meg a 22-es portot (sebességkorlátozással a brute force ellen). Még a Docker-hozzáférést is lezárjuk a [ufw-docker](https://github.com/chaifeng/ufw-docker) beállítás használatával, hogy megakadályozzuk, hogy a konténereid véletlenül ki legyenek téve a világnak.
3. *Az Arch mindig a legfrissebb frissítésekkel rendelkezik*: Az Arch, az alapul szolgáló disztribúció, amelyre az Omarchy épül, gördülő disztribúció. Ez azt jelenti, hogy bármely biztonsági sebezhetőség, amelyet felfedeznek és kijavítanak bármely csomagban, gyorsan elérhetővé válik telepítésre az `omarchy-update` használatával. Így mindig mindenből a legfrissebb, legbiztonságosabb verziókat futtatod.
4. *Az Omarchy saját csomagokat és tükröt tart fenn*: Az Omarchy alapértelmezetten csak az Arch saját core/extra/multilib tárolóiból (ARM gépeken az Arch Linux ARM tárolóiból) és a saját Omarchy Package Repository tárolójából származó csomagokra támaszkodik. Telepíthetsz szoftvert közvetlenül az AUR-ból, de az alaptelepítés nem teszi — csak néhány opcionális telepítés, például a harmadik féltől származó böngészők, húz be csomagokat az AUR-ból.
5. *A Cloudflare véd minket a DDoS ellen*: Az Omarchy terjesztési infrastruktúráját — az ISO-kat, az Omarchy csomagokat, az Arch tükröt — a Cloudflare félelmetes DDoS-pajzsa védi, és a CDN-jükön hosztolják. Ez kiváló rendelkezésre állást biztosít.

## Jelszavaid megváltoztatása

Titkosított telepítésen két jelszavad van: az egyik, amely indításkor feloldja a meghajtót, és az, amellyel bejelentkezel és `sudo`-zol. A beállítás ugyanarra állítja őket. Az Omarchy menüben az _Frissítés > Jelszó_ egyszerre megváltoztatja mindkettőt, így ugyanazok maradnak: kéri a jelenlegi meghajtójelszót, majd az újat, megváltoztatja a meghajtóét, majd a bejelentkezési jelszavadat is arra állítja. Meghajtótitkosítás nélkül csak a bejelentkezési jelszavadat változtatja meg. Ha egy módosítás megszakad, futtasd újra az _Frissítés > Jelszó_ menüpontot: azt a jelszót kéri, amely most feloldja a meghajtót, befejezi a módosítást, és arra állítja a bejelentkezési jelszavadat. Egy másik titkosított meghajtó jelszavának megváltoztatásához futtasd az `omarchy-drive-password` parancsot egy terminálban.

## Egy már használt gép továbbadása

Ha valaki másnak adod át a gépedet, nem kell újratelepítened. Futtasd az _Eltávolítás > Gyári visszaállítás_ menüpontot az Omarchy menüben, írd be a `reset` szót a megerősítéshez, add meg a meghajtótitkosítási jelszavadat, ha kéri, és indítsd újra. Ez töröl minden felhasználói fiókot és mindent a `/home` alatt, eldob minden csomagot és rendszermódosítást, amelyet a telepítés óta végeztél, és törli a gép identitását — a hálózati kapcsolatokat, a hostkulcsokat, mindent. Ami újraindul, az az első indításkor megjelenő beállítási varázsló, készen arra, hogy az új tulajdonos megadja a saját nevét, jelszavát és titkosítási jelszavát.

Úgy működik, hogy visszaállítja az alapállapot-pillanatképet, amelyet a telepítő készít, ezért csak az Omarchy ISO-ról telepített gépeken érhető el. Titkosítás nélkül telepített meghajtón pedig, ahogy a régebbi telepítők megengedték, a visszaállítás törlés, nem biztonságos törlés, ezért ha az adatok érzékenyek voltak, végezz inkább friss telepítést.

## Jelszó nélküli sudo

Néha azt akarod, hogy a `sudo` ne kérdezzen többet, leggyakrabban akkor, amikor egy AI agent hosszú szakaszon át végez rendszermunkát helyetted. A _Beállítás > Biztonság > Jelszó nélküli sudo_ megkérdezi, mennyi ideig engedélyezed a hozzáférést: **15 perc**, **1 óra**, **1 nap** vagy **Véglegesen**. Egy piros figyelmeztető ikon jelenik meg a többi menüsávjelző mellett, amíg a hozzáférés aktív. Kattints rá, vagy futtasd újra a parancsot a hozzáférés kikapcsolásához. Saját percek számát is megadhatod (1-től 1440-ig) az `omarchy-sudo-passwordless 30` paranccsal, vagy használd az `omarchy-sudo-passwordless permanent` parancsot.

Az időzített hozzáférés automatikusan lejár, beleértve közvetlenül azután is, hogy visszatérsz egy felfüggesztésből, amely átlépte a határidőt. A számítógép újraindítása korán véget vet neki. A végleges hozzáférés túléli az újraindításokat, és engedélyezve marad, amíg ki nem kapcsolod.

Az Omarchy beállításcsomagjának frissítése vagy eltávolítása lezár minden ideiglenes engedélyt, mielőtt megváltozna annak lejárati támogatása. Ha a parancs engedélyezési vagy takarítási hibát jelez, oldd meg, mielőtt újabb engedélyt próbálnál engedélyezni; a hiba nem jelenti azt, hogy a jelszó nélküli hozzáférés inaktív.

Lásd tisztán ezt az egyet: amíg be van kapcsolva, bármi, ami a felhasználódként fut, bármit megtehet rootként anélkül, hogy megkérdeznék. Ez az egész lényege, és ez az egész kockázata is.

## Jelszó nélküli bejelentkezés

Egyes gépeknek úgy kell elindulniuk, hogy senki sincs ott, aki beírná a lemez jelszavát: egy távoli gépnek, egy otthoni szervernek, vagy egy olyannak, amelyet átadtál egy agentnek. A _Beállítás > Biztonság > Jelszó nélküli bejelentkezés_ egy kulcsot helyez a boot image-be, amely feloldja a lemezt, így a gép egyenesen az asztalra indul, a **Következő indításra**, a **Következő 3 indításra** vagy **Mindig**. Az alvásból való felébredéskor sem kéri többé a jelszavadat. Futtasd újra a kikapcsolásához, ami eltávolítja a kulcsot a lemezről.

Amíg be van kapcsolva, a titkosítás már nem védi a gépet azzal szemben, aki elveszi: a kulcs vele utazik. Csak addig kapcsold be, ameddig szükséged van rá.

## Aláírókulcsok

Minden ISO-aláírás és Omarchy repo csomag nyilvános kulcsa a `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ellenőrzés az openpgp.org oldalon](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Az `omarchy/omarchy-keyring` csomag is tartalmazza ezt, és az esetleges frissítések zökkenőmentes bevezetésére szolgál majd.

Bármely ISO-kiadás aláírását úgy találod meg, hogy `.sig` kiterjesztést adsz az URL-jéhez, például `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` vagy `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
