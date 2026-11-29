# Biztonság

Az Omarchy rendkívül komolyan veszi a biztonságot. Ennek olyan operációs rendszernek kell lennie, amelyet _Valódi Munkára_ használhatsz a _Valódi Világban_. Ahol egy laptop elvesztése nem vezethet biztonsági vészhelyzethez. Íme, ezt tesszük:

1. *A teljes lemezes titkosítás alapértelmezés szerint be van kapcsolva*: Ez a legfontosabb lépés az adataid fizikai védelmének biztosításához. Ha a számítógéped elvész vagy ellopják, az adatok teljesen titkosítva vannak a szabványos LUKS (Linux Unified Key Setup) használatával. A telepítő lehetővé teszi, hogy eldobható gépek esetén lemondj erről (lásd: [Első lépések](02-getting-started.md)); a titkosítás nélküli telepítés nem rendelkezik ezzel a védelemmel, és bárki, akinél a meghajtó van, elolvashatja azt.
2. *A tűzfal alapértelmezés szerint engedélyezve van*: Minden bejövő forgalom alapértelmezés szerint blokkolva van, néhány kivétellel: az 53317-es port a [LocalSend](https://localsend.org/) számára; a DNS-lekérdezések a számítógép saját feloldójához a Docker bridge címén (172.17.0.1), amelyeket a Docker által a konténereinek adott privát címtartományokból fogad el; és a multicast DNS (5353-as port), amely lehetővé teszi, hogy a nyomtatók és más eszközök a hálózatodon megtalálják egymást, és ott a számítógéped nevét is bejelenti. Ezeken felül a tűzfal megtartja az UFW szokásos engedélyeit a pingre, a routeredtől való címkérésre (DHCP) és az UPnP-felderítésre. Még az ssh is ki van kapcsolva, amíg be nem kapcsolod a _Setup > Security > SSHD_ menüponton keresztül, amely engedélyezi az SSH-kulcsodat, kikapcsolja a jelszavas bejelentkezéseket, és csak ezután nyitja meg a 22-es portot (brute force elleni sebességkorlátozással). Még a Docker-hozzáférést is lezárjuk a [ufw-docker](https://github.com/chaifeng/ufw-docker) beállítással, hogy megakadályozzuk, hogy a konténereid véletlenül ki legyenek téve a világnak.
3. *Az Arch mindig a legfrissebb frissítésekkel rendelkezik*: Az Arch, az Omarchy alapjául szolgáló disztribúció, gördülő disztribúció. Ez azt jelenti, hogy bármely csomagban felfedezett és javított biztonsági sebezhetőség gyorsan elérhetővé válik telepítésre az `omarchy-update` használatával. Így mindig mindenből a legfrissebb, legbiztonságosabb verziókat futtatod.
4. *Az Omarchy saját csomagokat és tükröt tart fenn*: Az Omarchy alapértelmezés szerint csak az Arch saját core/extra/multilib tárolóiból származó csomagokra támaszkodik (ARM gépeken az Arch Linux ARM tárolóira, valamint Apple Siliconon az Asahi ALARM tárolóra) és a saját Omarchy Package Repository tárolójára. Telepíthetsz szoftvert közvetlenül az AUR-ból, de az alaptelepítés nem teszi ezt — csak néhány opcionális telepítés, például a harmadik féltől származó böngészők, húz az AUR-ból.
5. *A Cloudflare véd minket a DDoS ellen*: Az Omarchy terjesztési infrastruktúrája — az ISO-k, az Omarchy-csomagok, az Arch-tükör — a Cloudflare félelmetes DDoS-pajzsa mögött védett, és az ő CDN-jükön van hosztolva. Ez kiváló rendelkezésre állást biztosít.

## A jelszavaid megváltoztatása

Egy titkosított telepítésen két jelszavad van: az egyik, amely rendszerindításkor feloldja a meghajtót, és az, amellyel bejelentkezel és `sudo`-zol. A beállítás ugyanarra állítja őket. Az Omarchy menüben az _Update > Password_ egyszerre megváltoztatja mindkettőt, így ugyanazok maradnak: kéri a jelenlegi meghajtójelszót, majd az újat, megváltoztatja a meghajtóét, majd a bejelentkezési jelszavadat is arra állítja. Meghajtótitkosítás nélkül csak a bejelentkezési jelszavadat változtatja meg. Ha egy módosítás megszakad, futtasd újra az _Update > Password_ menüpontot: kéri azt a jelszót, amely most feloldja a meghajtót, befejezi a módosítást, és arra állítja a bejelentkezési jelszavadat. Egy másik titkosított meghajtó jelszavának megváltoztatásához futtasd az `omarchy-drive-password` parancsot egy terminálban.

## Egy már használt gép továbbadása

Ha átadod a gépedet valaki másnak, nem kell újratelepítened. Futtasd az _Remove > Factory Reset_ menüpontot az Omarchy menüben, írd be a `reset` szót a megerősítéshez, add meg a meghajtótitkosítási jelszavadat, ha kéri, és indítsd újra a gépet. Ez töröl minden felhasználói fiókot és mindent a `/home` könyvtárban, eldob minden csomagot és rendszermódosítást, amelyet a telepítés óta végrehajtottál, és törli a gép identitását — a hálózati kapcsolatokat, a hostkulcsokat és mindent. Ami ezután elindul, az az első rendszerindításkor megjelenő beállítási varázsló, amely készen áll arra, hogy az új tulajdonos megadja a saját nevét, jelszavát és titkosítási jelszavát.

Ez úgy működik, hogy visszaállítja a telepítő által készített alap pillanatképet, ezért csak az Omarchy ISO-ról telepített gépeken érhető el. Titkosítás nélküli meghajtón pedig a visszaállítás törlés, nem pedig biztonságos törlés, ezért ha az adatok érzékenyek voltak, végezz inkább friss telepítést.

## Jelszó nélküli sudo

Néha azt szeretnéd, hogy a `sudo` ne kérdezősködjön tovább, leggyakrabban akkor, amikor egy AI agent hosszú rendszer munkát végez helyetted. A _Setup > Security > Passwordless Sudo_ megkérdezi, mennyi ideig engedélyezed a hozzáférést: **15 perc**, **1 óra**, **1 nap** vagy **Véglegesen**. Egy piros figyelmeztető ikon jelenik meg a többi menüsávjelző mellett, amíg a hozzáférés aktív. Kattints rá, vagy futtasd újra a parancsot a hozzáférés kikapcsolásához. Saját percek számát is megadhatod (1-től 1440-ig) az `omarchy-sudo-passwordless 30` paranccsal, vagy használd az `omarchy-sudo-passwordless permanent` parancsot.

Az időzített hozzáférés automatikusan lejár, beleértve közvetlenül a határidőt átlépő felfüggesztésből való visszatérés után is. A számítógép újraindítása idő előtt véget vet neki. A végleges hozzáférés túléli az újraindításokat, és engedélyezve marad, amíg ki nem kapcsolod.

Az Omarchy beállításcsomagjának frissítése vagy eltávolítása minden ideiglenes engedélyt megszüntet, mielőtt annak lejárati támogatása megváltozna. Ha a parancs engedélyezési vagy tisztítási hibát jelez, oldd meg azt, mielőtt megpróbálsz engedélyezni egy másik engedélyt; a hiba nem jelenti azt, hogy a jelszó nélküli hozzáférés inaktív.

Légy tisztában ezzel: amíg be van kapcsolva, bármi, ami a felhasználódként fut, bármit megtehet rootként anélkül, hogy megkérdeznék. Ez az egész lényege, és ez az egész kockázata is.

## Aláírókulcsok

Az összes ISO-aláírás és az Omarchy repo csomag nyilvános kulcsa a `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ellenőrzés az openpgp.org oldalon](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Az `omarchy/omarchy-keyring` csomag ezt is tartalmazza, és a lehetséges frissítések zökkenőmentes bevezetésére lesz használva.

Bármely ISO-kiadás aláírását megtalálod, ha hozzáadod a `.sig` kiterjesztést az URL-jéhez, például `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` vagy `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
