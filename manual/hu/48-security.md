# Biztonság

Az Omarchy rendkívül komolyan veszi a biztonságot. Ennek olyan operációs rendszernek kell lennie, amellyel _Valódi Munkát_ végezhetsz a _Valódi Világban_. Ahol egy laptop elvesztése nem vezethet biztonsági vészhelyzethez. Íme, ezt tesszük:

1. *A teljes lemezes titkosítás mindig be van kapcsolva*: Ez a legfontosabb lépés az adataid fizikai védelmének biztosításához. Ha a számítógéped elveszik vagy ellopják, az adatok teljesen titkosítva vannak a szabványos LUKS (Linux Unified Key Setup) használatával.
2. *A tűzfal alapértelmezetten engedélyezve van*: Minden bejövő forgalom alapértelmezetten le van tiltva, néhány kivétellel: az 53317-es port a [LocalSend](https://localsend.org/) számára; a DNS-lekérdezések a számítógép saját feloldójához a Docker bridge címén (172.17.0.1), elfogadva azokból a privát címtartományokból, amelyeket a Docker a konténereinek ad; és a multicast DNS (5353-as port), amely lehetővé teszi, hogy a nyomtatók és a hálózatodon lévő egyéb eszközök megtalálják egymást, és ott a számítógéped nevét is bejelenti. Ezeken felül a tűzfal megtartja az UFW szabványos engedélyeit a pingre, a címszerzésre az útválasztódtól (DHCP) és az UPnP-felderítésre. Még az ssh is ki van kapcsolva, amíg be nem kapcsolod a _Beállítás > Biztonság > SSHD_ menüponton keresztül, amely engedélyezi az SSH-kulcsodat, kikapcsolja a jelszavas bejelentkezéseket, és csak ezután nyitja meg a 22-es portot (a brute force elleni sebességkorlátozással). Még a Docker-hozzáférést is lezárjuk a [ufw-docker](https://github.com/chaifeng/ufw-docker) beállítással, hogy megakadályozzuk, hogy a konténereid véletlenül ki legyenek téve a világnak.
3. *Az Arch mindig a legfrissebb frissítésekkel rendelkezik*: Az Arch, az alapul szolgáló disztribúció, amelyre az Omarchy épül, rolling disztribúció. Ez azt jelenti, hogy bármilyen biztonsági sebezhetőség, amelyet felfedeznek és kijavítanak bármely csomagban, gyorsan elérhetővé válik telepítésre az `omarchy-update` használatával. Így mindig mindenből a legújabb, legbiztonságosabb verziót futtatod.
4. *Az Omarchy saját csomagokat és tükröt tart fenn*: Az Omarchy alapértelmezetten csak az Arch saját core/extra/multilib tárolóiból (ARM gépeken az Arch Linux ARM tárolóiból) és a saját Omarchy Package Repository tárolójából származó csomagokra támaszkodik. Telepíthetsz szoftvert közvetlenül az AUR-ból, de az alaptelepítés nem teszi — csak néhány opcionális telepítés, például a harmadik féltől származó böngészők, húz az AUR-ból.
5. *A Cloudflare megvéd minket a DDoS-tól*: Az Omarchy terjesztési infrastruktúrája — az ISO-k, az Omarchy-csomagok, az Arch-tükör — a Cloudflare félelmetes DDoS-pajzsa mögött védett, és a CDN-jükön hosztolt. Ez kiváló rendelkezésre állást biztosít.

## A jelszavaid megváltoztatása

Titkosított telepítés esetén két jelszavad van: az egyik, amelyik feloldja a meghajtót rendszerindításkor, és az, amellyel bejelentkezel és `sudo`-zol. A telepítő ugyanazt állítja be mindkettőnek. Az Omarchy menüben az _Frissítés > Jelszó_ mindkettőt egyszerre megváltoztatja, így ugyanazok maradnak: kéri a jelenlegi meghajtójelszót, majd az újat, megváltoztatja a meghajtóét, majd ahhoz igazítja a bejelentkezési jelszavadat. Meghajtótitkosítás nélkül csak a bejelentkezési jelszavadat változtatja meg. Ha egy változtatás megszakad, futtasd újra az _Frissítés > Jelszó_ menüpontot: kéri azt a jelszót, amelyik most feloldja a meghajtót, befejezi a változtatást, és arra állítja be a bejelentkezési jelszavadat. Egy másik titkosított meghajtó jelszavának megváltoztatásához futtasd az `omarchy-drive-password` parancsot egy terminálban.

## Egy már használt gép továbbadása

Ha átadod a gépedet valaki másnak, nem kell újratelepítened. Futtasd az Omarchy menüben az _Eltávolítás > Gyári visszaállítás_ menüpontot, írd be a `reset` szót a megerősítéshez, add meg a meghajtótitkosítási jelszavadat, ha kéri, és indítsd újra a gépet. Ez töröl minden felhasználói fiókot és mindent a `/home` könyvtárban, eldobja az összes csomagot és rendszer-módosítást, amelyet a telepítés óta végeztél, és törli a gép identitását — a hálózati kapcsolatokat, a hostkulcsokat és mindent. Ami ezután elindul, az az első rendszerindításkor megjelenő beállítási varázsló, készen arra, hogy az új tulajdonos megadja a saját nevét és egy jelszót, amely a meghajtót is feloldja, ha az titkosított.

Úgy működik, hogy visszaállítja azt az alap pillanatképet, amelyet a telepítő készít, ezért csak az Omarchy ISO-ról telepített gépeken érhető el. És egy titkosítás nélkül telepített meghajtón, ahogy azt a régebbi telepítők megengedték, a visszaállítás törlés, nem pedig biztonságos törlés, ezért ha az adatok érzékenyek voltak, végezz inkább friss telepítést.

## Jelszó nélküli sudo

Néha azt akarod, hogy a `sudo` ne kérdezzen tovább, leggyakrabban akkor, amikor egy AI ügynök hosszú szakaszon át végez rendszer-munkát helyetted. A _Beállítás > Biztonság > Jelszó nélküli sudo_ megkérdezi, mennyi ideig engedélyezed a hozzáférést: **15 perc**, **1 óra**, **1 nap**, vagy **Tartósan**. Egy piros figyelmeztető ikon jelenik meg a többi menüsávjelző mellett, amíg a hozzáférés aktív. Kattints rá, vagy futtasd újra a parancsot a hozzáférés kikapcsolásához. Saját percsszámot is megadhatsz (1 és 1440 között) az `omarchy-sudo-passwordless 30` paranccsal, vagy használd az `omarchy-sudo-passwordless permanent` parancsot.

Az időzített hozzáférés automatikusan lejár, azonnal azután is, hogy visszatérsz egy olyan felfüggesztésből, amely átlépte a határidőt. A számítógép újraindítása idő előtt megszünteti. A tartós hozzáférés túléli az újraindításokat, és engedélyezve marad, amíg ki nem kapcsolod.

Az Omarchy beállításcsomagjának frissítése vagy eltávolítása megszüntet minden ideiglenes engedélyt, mielőtt megváltozna annak lejáratkezelése. Ha a parancs hitelesítési vagy takarítási hibát jelez, oldd meg azt, mielőtt újabb engedélyt próbálnál engedélyezni; a hiba nem jelenti azt, hogy a jelszó nélküli hozzáférés inaktív.

Nézd ezt józanul: amíg be van kapcsolva, bármi, ami a felhasználódként fut, bármit megtehet rootként, kérdezés nélkül. Pontosan ez a lényege, és pontosan ez a kockázata is.

## Jelszó nélküli bejelentkezés

Egyes gépeknek úgy kell elindulniuk, hogy senki sincs ott, aki beírná a lemez jelszavát: egy távoli gépnek, egy otthoni szervernek, vagy egy olyannak, amelyet átadtál egy ügynöknek. A _Beállítás > Biztonság > Jelszó nélküli bejelentkezés_ egy, a lemezt feloldó kulcsot tesz a rendszerindító képfájlba, így a gép egyenesen az asztalodra indul, a **Következő rendszerindításkor**, a **Következő 3 rendszerindításkor**, vagy **Mindig**. Az alvásból való felébredéskor sem kéri többé a jelszavadat. Futtasd újra a kikapcsolásához, ami eltávolítja a kulcsot a lemezről.

Amíg be van kapcsolva, a titkosítás többé nem védi a gépet azzal szemben, aki megszerzi: a kulcs vele együtt utazik. Csak addig kapcsold be, amíg szükséged van rá.

## Secure Boot

A Secure Boot ráveszi a számítógépedet, hogy ellenőrizze, a rendszerbetöltő és a kernel alá van-e írva, mielőtt elindítja őket. Egyes játékoknak szükségük van rá, például a [Fortnite](26-gaming.md#fortnite) játéknak. A legtöbb Intel és AMD PC-n működik. A Mac gépek, a Steam Deck és a HP ZBook Ultra G3a 16 ki vannak zárva. A ZBooknak egy alvási kerülőmegoldásra van szüksége, amely ütközik a Secure Boottal.

### Mielőtt elkezded

- Ha Windowst is használsz BitLockerrel, [függeszd fel a BitLockert](#windows-and-bitlocker), mielőtt bármit megváltoztatnál az UEFI-beállításaidban.
- Futtasd az `omarchy update` parancsot, és indítsd újra a gépet, ha kéri.
- Az UEFI-beállításaidban kapcsold be a **TPM 2.0**-t (gyakran Intel PTT vagy AMD fTPM néven szerepel) és az **IOMMU**-t (Intel VT-d vagy AMD-Vi).
- Futtasd az `omarchy-boot-backend` parancsot. Ha azt mondja, hogy `limine`, válts először systemd-bootra az Omarchy menüben (`Super + Space`) a _Frissítés > Biztonságos rendszerbetöltő_ menüponttal, és indítsd újra a gépet kétszer, amikor kéri. A váltás törli a régebbi pillanatképeidet, és a Windows eltűnhet a rendszerindító menüből (továbbra is elindíthatod a számítógéped saját rendszerindító menüjéből). Ha az a menüpont nincs ott, a Secure Boot nem érhető el ezen a telepítésen.
- Az UEFI-beállításaidnak engedniük kell, hogy töröld a Secure Boot-kulcsokat. Egyes laptopok, például sok Razer Blade, nem engedik, és még nem tudják használni a Secure Bootot.
- A hibernálás nem működik, amíg a Secure Boot be van kapcsolva, és egyes régebbi pillanatképek nem állíthatók vissza.

### A Secure Boot bekapcsolása

1. Ellenőrizd, készen áll-e a számítógéped.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ha semmit sem ír ki, készen állsz. Ha problémát jelez, javítsd ki (lásd: [Hibaelhárítás](#troubleshooting)), és futtasd újra az ellenőrzést.

2. Ha már beállítottad az Omarchy Secure Bootot és megtartottad a kulcsait, vagy a kulcsaidat az `sbctl` segítségével kezeled, ugorj a 3. lépésre. Ha más egyéni Secure Boot-kulcsokra támaszkodsz, állj meg itt, és egyeztess azzal, aki azokat a kulcsokat kezeli. A törlésük megakadályozhatja, hogy egy másik operációs rendszer elinduljon. Egyébként indítsd újra a gépet az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, törölj minden Secure Boot-kulcsot az alábbi táblázat szerint, majd ments és lépj ki.

3. Vissza az Omarchyban kapcsold be a Secure Bootot, és indítsd újra a gépet:

   ```bash
   sudo omarchy boot secure enable
   ```

4. A legtöbb számítógép ezután magától bekapcsolja a Secure Bootot. Ha a tiéd nem, kapcsold be az UEFI-beállításaidban. ASUS alaplapokon állítsd az **OS Type** beállítást is **Windows UEFI Mode** értékre.

5. Ellenőrizd, hogy működik-e. Minden sornak azt kell mondania, hogy `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ha felfüggesztetted a BitLockert, indulj be a Windowsba, és [kapcsold vissza](#windows-and-bitlocker).

### A Secure Boot-kulcsok törlése

Azt a lehetőséget válaszd, amely **minden** kulcsot töröl. Ne válaszd a **Restore Factory Keys**, a **Reset All Keys** vagy a **Reset BIOS Defaults** lehetőséget. A menünevek modellenként eltérnek, ezért nézd meg a számítógéped kézikönyvét, ha nem találod.

| Márka | Hol találod |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: engedélyezd a **Custom Mode** módot, majd **Delete All Keys**. Hagyd bekapcsolva a Custom Mode módot. Ha ezután egy grafikus kártyával rendelkező asztali gépen indításkor fekete marad a képernyő, csatlakoztasd a monitort inkább az alaplaphoz. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Egyes modelleken a **Reset to Setup Mode** nem törli mindet. |
| **ASUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, kapcsold ki a **Provision Factory Default Keys** beállítást, majd _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd _Key Management > Reset to Setup Mode_. Válaszolj nemmel, ha felajánlja a **Reset without saving** lehetőséget. |
| **ASRock** | _Security > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, majd erősítsd meg újraindításkor. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Hagyd bekapcsolva az **Enforce Secure Boot** beállítást. |

### Windows és BitLocker

Ha Windowst is használsz BitLockerrel, mentsd el a 48 számjegyű helyreállítási kulcsodat máshová, ne erre a számítógépre. Mielőtt bármilyen UEFI-beállítást megváltoztatnál, nyiss meg egy terminált rendszergazdaként a Windowsban, és futtasd ezt:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Amikor készen állsz arra, hogy visszakapcsold a BitLockert, indítsd el a Windowst a számítógéped saját rendszerindító menüjéből, és futtasd ezt egy rendszergazdai terminálban.

```powershell
manage-bde -protectors -enable C:
```

### A Secure Boot kikapcsolása

1. Ha Windowst használsz BitLockerrel, [függeszd fel először](#windows-and-bitlocker).
2. Indítsd újra a gépet az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** beállítást **Disabled** értékre.
3. Vissza az Omarchyban futtasd ezt:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ha felfüggesztetted a BitLockert, indulj be a Windowsba, és [kapcsold vissza](#windows-and-bitlocker).

### Hibaelhárítás

| Probléma | Megoldás |
|---|---|
| Az ellenőrzés DKMS-modulokat említ | A Secure Boot nem tud olyan illesztőprogramokat betölteni, amelyeket a számítógéped maga épített. Távolítsd el az általa megnevezett `-dkms` csomagot és annak megmaradt mappáját a `/var/lib/dkms` könyvtárban, vagy cseréld le az Omarchy aláírt verziójára, például a `linux-omarchy-nvidia-open` csomagra az `nvidia-open-dkms` helyett. Xbox kontrollerekhez futtasd az `omarchy install gaming xbox-controllers` parancsot. Az aláírt illesztőprogramokhoz a `linux-omarchy` kell, hogy legyen az egyetlen kerneled, és ne legyen visszatartva a frissítésektől. |
| Hiányzik a TPM 2.0 | Kapcsold be a **TPM 2.0**-t (Intel PTT vagy AMD fTPM) az UEFI-beállításaidban. Ha van PCR bank beállítás, válaszd a **SHA-256** lehetőséget. |
| Az IOMMU nem érhető el | Kapcsold be az **Intel VT-d** vagy az **AMD-Vi** beállítást az UEFI-beállításaidban. |
| `iommu.passthrough=0 missing or overridden` | Futtasd a `sudo omarchy-boot-rebuild` parancsot, és indítsd újra a gépet. |
| Egy `immutable` kulcshiba a regisztráció során | Lehet, hogy a firmware-ed csak egy kulcsot törölt. Ha új kulcsokkal állítod be, azt a lehetőséget használd, amely **minden** Secure Boot-kulcsot töröl. |
| `SecureBoot=0` újraindítás után | Kapcsold be a **Secure Boot** beállítást az UEFI-beállításaidban. ASUS alaplapokon állítsd az **OS Type** beállítást is **Windows UEFI Mode** értékre. |
| Egy `extra signature` hiba | Egy másik eszköz, például az `sbctl sign`, újra aláírta az Omarchy rendszerindító fájljait. Futtasd a `sudo omarchy boot secure status` parancsot, és használd a `sudo sbctl remove-file <path>` parancsot minden olyan útvonalhoz, amely a `sbctl tracking` sorban szerepel. Ha a hiba a kernelt nevezi meg, telepítsd újra a `sudo pacman -S linux-omarchy` paranccsal. Ha a rendszerbetöltőt nevezi meg, futtasd a `sudo pacman -S systemd-boot-omarchy-signed` parancsot. Ezután futtasd a `sudo omarchy-boot-rebuild` parancsot. Ne használd az `sbctl sign` parancsot az Omarchy fájljain. |
| A gyári visszaállítás vagy a pillanatkép-visszaállítás nem hajlandó futni | Először [kapcsold ki a Secure Bootot](#turn-off-secure-boot). |

## Aláírókulcsok

Az összes ISO-aláírás és az Omarchy repo csomag nyilvános kulcsa a `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ellenőrizd az openpgp.org oldalon](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Az `omarchy/omarchy-keyring` csomag is tartalmazza ezt, és az esetleges frissítések zökkenőmentes bevezetésére szolgál majd.

Bármely ISO-kiadás aláírását úgy találod meg, hogy `.sig` kiterjesztést adsz az URL-jéhez, például `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` vagy `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
