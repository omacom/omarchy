# Biztonság

Az Omarchy rendkívül komolyan veszi a biztonságot. Ennek olyan operációs rendszernek kell lennie, amelyet _Valódi Munka_ végzésére használhatsz a _Valódi Világban_. Ahol egy laptop elvesztése nem vezethet biztonsági vészhelyzethez. Íme, ezt tesszük:

1. *A teljes lemeztitkosítás mindig be van kapcsolva*: Ez a legfontosabb lépés az adataid fizikai védelmének biztosításához. Ha a számítógéped elveszik vagy ellopják, az adatok teljesen titkosítva vannak a szabványos LUKS (Linux Unified Key Setup) használatával.
2. *A tűzfal alapértelmezetten engedélyezve van*: Minden bejövő forgalom alapértelmezetten le van tiltva, néhány kivétellel: az 53317-es port a [LocalSend](https://localsend.org/) számára; a DNS-lekérdezések a számítógép saját feloldójához a Docker bridge címén (172.17.0.1), amelyeket a Docker a konténereinek adott privát címtartományokból fogad; valamint a multicast DNS (5353-as port), amely lehetővé teszi, hogy a nyomtatók és más eszközök a hálózatodon megtalálják egymást, és ott a számítógéped nevét is bejelenti. Ezeken felül a tűzfal megtartja az UFW szokásos engedélyeit a pingre, a cím lekérésére az útválasztódtól (DHCP) és az UPnP-felderítésre. Még az ssh is ki van kapcsolva, amíg be nem kapcsolod a _Beállítás > Biztonság > SSHD_ menüpontban, amely engedélyezi az SSH-kulcsodat, kikapcsolja a jelszavas bejelentkezéseket, és csak ezután nyitja meg a 22-es portot (a nyers erővel történő próbálkozások ellen sebességkorlátozással). Még a Docker-hozzáférést is lezárjuk a [ufw-docker](https://github.com/chaifeng/ufw-docker) beállítással, hogy megakadályozzuk, hogy a konténereid véletlenül ki legyenek téve a világnak.
3. *Az Arch mindig a legfrissebb frissítésekkel rendelkezik*: Az Arch, az a mögöttes disztribúció, amelyre az Omarchy épül, gördülő disztribúció. Ez azt jelenti, hogy bármely biztonsági sebezhetőség, amelyet felfedeznek és kijavítanak bármely csomagban, gyorsan elérhetővé válik telepítésre az `omarchy-update` használatával. Így mindig mindenből a legújabb, legbiztonságosabb verziókat futtatod.
4. *Az Omarchy saját csomagokat és tükröt tart fenn*: Az Omarchy alapértelmezetten csak az Arch saját core/extra/multilib tárolóiból származó csomagokra támaszkodik (ARM gépeken az Arch Linux ARM tárolóira, Apple Siliconon pedig az Asahi ALARM tárolóira), valamint a saját Omarchy Package Repository tárolójára. Telepíthetsz szoftvert közvetlenül az AUR-ból, de az alaptelepítés nem teszi ezt — csak néhány opcionális telepítés, például a harmadik féltől származó böngészők, szerez be az AUR-ból.
5. *A Cloudflare megvéd minket a DDoS-tól*: Az Omarchy terjesztési infrastruktúrája — az ISO-k, az Omarchy-csomagok, az Arch-tükör — a Cloudflare félelmetes DDoS-pajzsa mögött védett, és a CDN-jén üzemel. Ez kiváló rendelkezésre állást biztosít.

## A jelszavak megváltoztatása

Titkosított telepítésen két jelszavad van: az egyik, amely indításkor feloldja a meghajtót, és az, amellyel bejelentkezel és a `sudo`-t használod. A telepítő azonosra állítja őket. Az Omarchy menü _Frissítés > Jelszó_ menüpontja egyszerre változtatja meg mindkettőt, így azonosak maradnak: kéri a jelenlegi meghajtójelszót, majd az újat, megváltoztatja a meghajtóét, majd a bejelentkezési jelszavadat is ahhoz igazítja. Meghajtótitkosítás nélkül csak a bejelentkezési jelszavadat változtatja meg. Ha egy változtatás megszakad, futtasd újra a _Frissítés > Jelszó_ menüpontot: azt a jelszót kéri, amely most feloldja a meghajtót, befejezi a változtatást, és arra állítja a bejelentkezési jelszavadat. Egy másik titkosított meghajtó jelszavának megváltoztatásához futtasd az `omarchy-drive-password` parancsot egy terminálban.

## Egy már használt gép továbbadása

Ha a gépedet átadod valaki másnak, nem kell újratelepítened. Futtasd az Omarchy menü _Eltávolítás > Gyári visszaállítás_ menüpontját, írd be a `reset` szót a megerősítéshez, add meg a meghajtótitkosítási jelszavadat, ha kéri, és indítsd újra. Ez töröl minden felhasználói fiókot és mindent a `/home` könyvtárban, eldobja az összes csomagot és rendszerváltoztatást, amelyet a telepítés óta végrehajtottál, és törli a gép identitását — a hálózati kapcsolatokat, a gazdagépkulcsokat és mindent. Ami ezután elindul, az az első indításkor megjelenő beállítóvarázsló, készen arra, hogy az új tulajdonosa megadja a saját nevét, jelszavát és titkosítási jelszavát.

Ez úgy működik, hogy visszaállítja a telepítő által készített alapállapot-pillanatképet, ezért csak az Omarchy ISO-ról telepített gépeken érhető el. És egy titkosítás nélkül telepített meghajtón, ahogyan azt a régebbi telepítők lehetővé tették, a visszaállítás törlés, nem pedig biztonságos törlés, ezért ha az adatok érzékenyek voltak, végezz inkább friss telepítést.

## Jelszó nélküli sudo

Néha azt szeretnéd, hogy a `sudo` ne kérdezzen tovább, leggyakrabban akkor, amikor egy AI-ügynök hosszú szakaszon át rendszerfeladatokat végez helyetted. A _Beállítás > Biztonság > Jelszó nélküli Sudo_ megkérdezi, mennyi ideig engedélyezed a hozzáférést: **15 perc**, **1 óra**, **1 nap** vagy **Állandóan**. Egy piros figyelmeztető ikon jelenik meg a többi menüsávjelző mellett, amíg a hozzáférés aktív. Kattints rá, vagy futtasd újra a parancsot a hozzáférés kikapcsolásához. Saját percek számát is megadhatod (1-től 1440-ig) az `omarchy-sudo-passwordless 30` paranccsal, vagy használhatod az `omarchy-sudo-passwordless permanent` parancsot.

Az időzített hozzáférés automatikusan lejár, beleértve közvetlenül azután is, hogy visszatérsz egy felfüggesztésből, amely átlépte a határidőt. A számítógép újraindítása idő előtt leállítja. Az állandó hozzáférés túléli az újraindításokat, és engedélyezve marad, amíg ki nem kapcsolod.

Az Omarchy beállításcsomagjának frissítése vagy eltávolítása leállít minden ideiglenes engedélyt, mielőtt annak lejárati támogatása megváltozna. Ha a parancs engedélyezési vagy takarítási hibát jelez, oldd meg azt, mielőtt újabb engedélyt próbálnál engedélyezni; a hiba nem jelenti azt, hogy a jelszó nélküli hozzáférés inaktív.

Légy tisztában ezzel: amíg be van kapcsolva, bármi, ami a felhasználód alatt fut, bármit megtehet rootként anélkül, hogy megkérdeznék. Ez az egész lényege, és ez az egész kockázata is.

## Jelszó nélküli bejelentkezés

Egyes gépeknek úgy kell elindulniuk, hogy senki sincs ott, aki beírná a lemez jelszavát: egy távoli gépnek, egy otthoni szervernek, vagy egy olyan gépnek, amelyet átadtál egy ügynöknek. A _Beállítás > Biztonság > Jelszó nélküli bejelentkezés_ egy olyan kulcsot helyez a rendszerindító képbe, amely feloldja a lemezt, így a gép egyenesen az asztalra indul, a **Következő indításkor**, a **Következő 3 indításkor** vagy **Mindig**. Az alvásból való felébredéskor sem kér többé jelszót. Futtasd újra a kikapcsoláshoz, amely eltávolítja a kulcsot a lemezről.

Amíg be van kapcsolva, a titkosítás már nem védi a gépet valakivel szemben, aki elviszi: a kulcs vele utazik. Csak addig kapcsold be, ameddig szükséged van rá.

## Aláíró kulcsok

Az összes ISO-aláírás és az Omarchy repo csomag nyilvános kulcsa a `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ellenőrzés az openpgp.org oldalon](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Az `omarchy/omarchy-keyring` csomag szintén tartalmazza ezt, és ezt használják majd az esetleges frissítések zökkenőmentes bevezetésére.

Bármely ISO-kiadás aláírását megtalálhatod, ha hozzáadod a `.sig` kiterjesztést az URL-jéhez, például `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` vagy `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
