# Biztonság

Az Omarchy rendkívül komolyan veszi a biztonságot. Ennek olyan operációs rendszernek kell lennie, amellyel _Valós Munkát_ végezhetsz a _Valós Világban_. Ahol egy laptop elvesztése nem vezethet biztonsági vészhelyzethez. Íme, mit teszünk ezért:

1. *A teljes lemez titkosítása mindig be van kapcsolva*: Ez a legfontosabb lépés az adataid fizikai védelmének biztosításához. Ha a számítógéped elveszik vagy ellopják, az adatok teljesen titkosítva vannak a szabványos LUKS (Linux Unified Key Setup) használatával.
2. *A tűzfal alapértelmezés szerint engedélyezve van*: Alapértelmezés szerint minden bejövő forgalom blokkolva van, néhány kivétellel: az 53317-es port a [LocalSend](https://localsend.org/) számára; a DNS-lekérdezések a számítógép saját feloldójához a Docker bridge címén (172.17.0.1), amelyeket a Docker által a konténereinek adott privát címtartományokból fogad el; és a multicast DNS (5353-as port), amely lehetővé teszi, hogy a nyomtatók és a hálózatodon lévő egyéb eszközök megtalálják egymást, és ott a számítógéped nevét is bejelenti. Ezeken felül a tűzfal megtartja az UFW szabványos engedélyeit a pingre, a címszerzésre az útválasztódtól (DHCP) és az UPnP-felderítésre. Még az ssh is ki van kapcsolva, amíg be nem kapcsolod a _Beállítás > Biztonság > SSHD_ menüpontban, amely engedélyezi az SSH-kulcsodat, kikapcsolja a jelszavas bejelentkezéseket, és csak ezután nyitja meg a 22-es portot (a brute force elleni sebességkorlátozással). Még a Docker-hozzáférést is korlátozzuk az [ufw-docker](https://github.com/chaifeng/ufw-docker) beállítással, hogy megakadályozzuk, hogy a konténereid véletlenül elérhetővé váljanak a világ számára.
3. *Az Arch mindig a legfrissebb frissítésekkel rendelkezik*: Az Arch, az Omarchy alapjául szolgáló disztribúció, gördülő disztribúció. Ez azt jelenti, hogy minden felfedezett és bármely csomagban javított biztonsági sebezhetőség gyorsan elérhetővé válik telepítésre az `omarchy-update` használatával. Így mindig mindenből a legfrissebb, legbiztonságosabb verziót futtatod.
4. *Az Omarchy saját csomagokat és tükröt tart fenn*: Az Omarchy alapértelmezés szerint csak az Arch saját core/extra/multilib tárolóiból (ARM gépeken az Arch Linux ARM tárolóiból) és a saját Omarchy Package Repository tárolójából származó csomagokra támaszkodik. Telepíthetsz szoftvert közvetlenül az AUR-ból, de az alaptelepítés nem teszi ezt — csak néhány opcionális telepítés, például a harmadik féltől származó böngészők, húz be csomagokat az AUR-ból.
5. *A Cloudflare véd minket a DDoS ellen*: Az Omarchy terjesztési infrastruktúráját — az ISO-kat, az Omarchy csomagokat, az Arch tükröt — a Cloudflare félelmetes DDoS-pajzsa védi, és a CDN-jükön hosztoljuk. Ez kiváló rendelkezésre állást biztosít.

## A jelszavaid megváltoztatása

Egy titkosított telepítésen két jelszavad van: az egyik, amely rendszerindításkor feloldja a meghajtót, és az, amellyel bejelentkezel és `sudo`-zol. A beállítás ugyanarra állítja őket. Az Omarchy menüben az _Frissítés > Jelszó_ egyszerre megváltoztatja mindkettőt, így ugyanazok maradnak: kéri a jelenlegi meghajtójelszót, majd az újat, megváltoztatja a meghajtóét, majd arra állítja a bejelentkezési jelszavadat. Meghajtótitkosítás nélkül csak a bejelentkezési jelszavadat változtatja meg. Ha egy változtatás megszakad, futtasd újra az _Frissítés > Jelszó_ menüpontot: azt a jelszót kéri, amely most feloldja a meghajtót, befejezi a változtatást, és arra állítja a bejelentkezési jelszavadat. Egy másik titkosított meghajtó jelszavának megváltoztatásához futtasd az `omarchy-drive-password` parancsot egy terminálban.

## Egy már használt gép továbbadása

Ha átadod a gépedet valaki másnak, nem kell újratelepítened. Futtasd az _Eltávolítás > Gyári visszaállítás_ menüpontot az Omarchy menüben, gépeld be a `reset` szót a megerősítéshez, add meg a meghajtótitkosítási jelszavadat, ha kéri, és indítsd újra a gépet. Ez töröl minden felhasználói fiókot és mindent a `/home` könyvtárban, eldob minden csomagot és rendszerbeli változtatást, amelyet a telepítés óta végeztél, és törli a gép identitását — a hálózati kapcsolatokat, a hostkulcsokat és mindent. Ami ezután elindul, az az első rendszerindításkor megjelenő beállításvarázsló, amely készen áll arra, hogy az új tulajdonos megadja a saját nevét és egy jelszót, amely egyben fel is oldja a meghajtót, ha az titkosított.

Ez úgy működik, hogy visszaállítja a telepítő által készített alapállapot-pillanatképet, ezért csak az Omarchy ISO-ról telepített gépeken érhető el. Egy titkosítás nélkül telepített meghajtón pedig, ahogyan azt a régebbi telepítők lehetővé tették, a visszaállítás törlés, nem biztonságos törlés, ezért ha az adatok érzékenyek voltak, végezz inkább friss telepítést.

## Jelszó nélküli sudo

Néha azt akarod, hogy a `sudo` ne kérdezzen többet, leggyakrabban akkor, amikor egy AI agent hosszú ideig végez rendszerbeli munkát helyetted. A _Beállítás > Biztonság > Jelszó nélküli Sudo_ megkérdezi, mennyi ideig engedélyezed a hozzáférést: **15 perc**, **1 óra**, **1 nap** vagy **Véglegesen**. Egy piros figyelmeztető ikon jelenik meg a többi menüsávjelző mellett, amíg a hozzáférés aktív. Kattints rá, vagy futtasd újra a parancsot a hozzáférés kikapcsolásához. Saját percek számát is megadhatod (1 és 1440 között) az `omarchy-sudo-passwordless 30` paranccsal, vagy használhatod az `omarchy-sudo-passwordless permanent` parancsot.

Az időzített hozzáférés automatikusan lejár, azonnal azután is, hogy visszatérsz egy olyan felfüggesztésből, amely átlépte a határidőt. A számítógép újraindítása idő előtt véget vet neki. A végleges hozzáférés túléli az újraindításokat, és engedélyezve marad, amíg ki nem kapcsolod.

Az Omarchy beállításcsomagjának frissítése vagy eltávolítása minden ideiglenes engedélyt megszüntet, mielőtt megváltozna annak lejárati támogatása. Ha a parancs engedélyezési vagy takarítási hibát jelez, oldd meg azt, mielőtt megpróbálnál engedélyezni egy másik engedélyt; egy hiba nem jelenti azt, hogy a jelszó nélküli hozzáférés inaktív.

Lásd ezt tisztán: amíg be van kapcsolva, bármi, ami a felhasználódként fut, bármit megtehet rootként anélkül, hogy megkérdeznék. Ez az egész lényege, és ez az egész kockázata is.

## Jelszó nélküli bejelentkezés

Egyes gépeknek úgy kell elindulniuk, hogy senki sincs ott, aki begépelné a lemez jelszavát: egy távoli gépnek, egy otthoni szervernek, vagy egy olyan gépnek, amelyet átadtál egy agentnek. A _Beállítás > Biztonság > Jelszó nélküli bejelentkezés_ egy, a lemezt feloldó kulcsot tesz a rendszerindító képbe, így a gép egyenesen az asztalodra indul, a **Következő rendszerindításra**, a **Következő 3 rendszerindításra** vagy **Mindig**. Az alvásból való felébredéskor sem kér többé jelszót. Futtasd újra a kikapcsolásához, ami eltávolítja a kulcsot a lemezről.

Amíg be van kapcsolva, a titkosítás többé nem védi a gépet azzal szemben, aki megszerzi: a kulcs vele együtt utazik. Csak addig kapcsold be, amíg szükséged van rá.

## Aláírókulcsok

Az összes ISO-aláírás és az Omarchy tároló csomagjainak nyilvános kulcsa a `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ellenőrzés az openpgp.org oldalon](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Az `omarchy/omarchy-keyring` csomag szintén tartalmazza ezt, és ezzel vezetjük be zökkenőmentesen az esetleges frissítéseket.

Bármely ISO-kiadás aláírását megtalálod, ha hozzáadod a `.sig` kiterjesztést az URL-jéhez, például `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` vagy `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
