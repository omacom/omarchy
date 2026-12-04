# Biztonság

Az Omarchy rendkívül komolyan veszi a biztonságot. Arra készült, hogy olyan operációs rendszer legyen, amellyel _Valódi Munkát_ végezhetsz a _Valódi Világban_. Ahol egy laptop elvesztése nem vezethet biztonsági vészhelyzethez. Íme, ezt tesszük:

1. *A teljes lemez titkosítása mindig be van kapcsolva*: Ez a legfontosabb lépés adataid fizikai védelmének biztosításához. Ha számítógéped elveszik vagy ellopják, az adatok teljes mértékben titkosítva vannak a szabványos LUKS (Linux Unified Key Setup) használatával.
2. *A tűzfal alapértelmezés szerint engedélyezve van*: Minden bejövő forgalom alapértelmezés szerint blokkolva van, néhány kivétellel: az 53317-es port a [LocalSend](https://localsend.org/) számára; DNS-lekérdezések a számítógép saját feloldójához a Docker bridge címén (172.17.0.1), amelyeket a Docker által a konténereinek adott privát címtartományokból fogad el; és a multicast DNS (5353-as port), amely lehetővé teszi, hogy a nyomtatók és más eszközök a hálózatodon megtalálják egymást, és ott a számítógéped nevét is bejelenti. Ezeken felül a tűzfal megtartja a UFW szokásos engedélyeit a pingre, arra, hogy címet kapj a routeredtől (DHCP), és az UPnP-felderítésre. Még az ssh is ki van kapcsolva, amíg be nem kapcsolod a _Setup > Security > SSHD_ menüpontban, amely engedélyezi az SSH-kulcsodat, kikapcsolja a jelszavas bejelentkezéseket, és csak ezután nyitja meg a 22-es portot (sebességkorlátozással a brute force ellen). Még a Docker-hozzáférést is lezárjuk a [ufw-docker](https://github.com/chaifeng/ufw-docker) beállítással, hogy megakadályozzuk, hogy konténereid véletlenül ki legyenek téve a világnak.
3. *Az Arch mindig a legfrissebb frissítésekkel rendelkezik*: Az Arch, az alapul szolgáló disztribúció, amelyre az Omarchy épül, gördülő disztribúció. Ez azt jelenti, hogy bármely biztonsági sebezhetőség, amelyet felfedeznek és javítanak bármely csomagban, gyorsan elérhető telepítésre az `omarchy-update` használatával. Így mindig mindenből a legfrissebb, legbiztonságosabb verziót futtatod.
4. *Az Omarchy saját csomagokat és tükröt tart fenn*: Az Omarchy alapértelmezés szerint csak az Arch saját core/extra/multilib tárolóiból (ARM gépeken az Arch Linux ARM tárolóiból) és a saját Omarchy Package Repository tárolójából származó csomagokra támaszkodik. Telepíthetsz szoftvert közvetlenül az AUR-ból, de az alaptelepítés nem teszi — csak néhány opcionális telepítés, például a harmadik féltől származó böngészők, húz az AUR-ból.
5. *A Cloudflare véd minket a DDoS ellen*: Az Omarchy terjesztési infrastruktúrája — az ISO-k, az Omarchy csomagok, az Arch tükör — a Cloudflare félelmetes DDoS-pajzsa mögött védett, és a CDN-jükön van hosztolva. Ez kiváló rendelkezésre állást biztosít.

## Jelszavaid megváltoztatása

Titkosított telepítésen két jelszavad van: az egyik, amely rendszerindításkor feloldja a meghajtót, és az, amellyel bejelentkezel és `sudo`-zol. A telepítő azonosra állítja őket. Az Omarchy menüben az _Update > Password_ mindkettőt egyszerre megváltoztatja, így azonosak maradnak: kéri a jelenlegi meghajtójelszót, majd az újat, megváltoztatja a meghajtóét, majd arra állítja a bejelentkezési jelszavadat. Meghajtótitkosítás nélkül csak a bejelentkezési jelszavadat változtatja meg. Ha egy változtatás megszakad, futtasd újra az _Update > Password_ menüpontot: azt a jelszót kéri, amely most feloldja a meghajtót, befejezi a változtatást, és arra állítja a bejelentkezési jelszavadat. Egy másik titkosított meghajtó jelszavának megváltoztatásához futtasd az `omarchy-drive-password` parancsot egy terminálban.

## Egy már használt gép továbbadása

Ha gépedet valaki másnak adod át, nem kell újratelepítened. Futtasd az Omarchy menüben a _Remove > Factory Reset_ menüpontot, írd be a `reset` szót a megerősítéshez, add meg a meghajtótitkosítási jelszavadat, ha kéri, és indítsd újra. Ez töröl minden felhasználói fiókot és mindent a `/home` könyvtárban, eldobja az összes csomagot és rendszerbeli változtatást, amelyet a telepítés óta tettél, és törli a gép identitását — a hálózati kapcsolatokat, a host keys kulcsokat és mindent. Ami újraindul, az az első indításkor megjelenő telepítővarázsló, készen arra, hogy új tulajdonosa megadja a saját nevét és egy jelszót, amely akkor is feloldja a meghajtót, ha az titkosított.

Úgy működik, hogy visszaállítja az alap pillanatképet, amelyet a telepítő készít, ezért csak az Omarchy ISO-ról telepített gépeken érhető el. És egy titkosítás nélkül telepített meghajtón, ahogy azt a régebbi telepítők engedték, a visszaállítás törlés, nem pedig biztonságos törlés, ezért ha az adatok érzékenyek voltak, végezz inkább friss telepítést.

## Jelszó nélküli sudo

Néha azt szeretnéd, hogy a `sudo` ne kérdezzen többet, leggyakrabban akkor, amikor egy AI agent hosszú rendszerbeli munkát végez helyetted. A _Setup > Security > Passwordless Sudo_ megkérdezi, mennyi ideig engedélyezed a hozzáférést: **15 perc**, **1 óra**, **1 nap** vagy **Véglegesen**. Piros figyelmeztető ikon jelenik meg a többi menüsávjelző mellett, amíg a hozzáférés aktív. Kattints rá, vagy futtasd újra a parancsot a hozzáférés kikapcsolásához. Saját percszámot is megadhatsz (1-től 1440-ig) az `omarchy-sudo-passwordless 30` paranccsal, vagy használd az `omarchy-sudo-passwordless permanent` parancsot.

Az időzített hozzáférés automatikusan lejár, beleértve közvetlenül azután is, hogy visszatérsz egy felfüggesztésből, amely átlépte a határidőt. A számítógép újraindítása idő előtt lezárja. A végleges hozzáférés túléli az újraindításokat, és engedélyezve marad, amíg ki nem kapcsolod.

Az Omarchy settings csomagjának frissítése vagy eltávolítása minden ideiglenes engedélyt lezár, mielőtt annak lejárati támogatása megváltozna. Ha a parancs engedélyezési vagy tisztítási hibát jelent, oldd meg, mielőtt másik engedélyt próbálnál engedélyezni; a hiba nem jelenti azt, hogy a jelszó nélküli hozzáférés inaktív.

Lásd ezt tisztán: amíg be van kapcsolva, bármi, ami a felhasználódként fut, bármit megtehet rootként anélkül, hogy megkérdeznék. Ez az egész lényege, és ez az egész kockázata is.

## Jelszó nélküli bejelentkezés

Néhány gépnek úgy kell elindulnia, hogy senki sincs ott a lemezjelszó beírására: egy távoli gépnek, egy otthoni szervernek, vagy egy olyan gépnek, amelyet egy agentnek adtál át. A _Setup > Security > Passwordless Login_ egy kulcsot tesz a boot image-be, amely feloldja a lemezt, így a gép egyenesen az asztalodra bootol, a **Következő indítás** alkalmával, a **Következő 3 indítás** alkalmával vagy **Mindig**. Az alvásból való felébredéskor sem kéri többé a jelszavadat. Futtasd újra a kikapcsolásához, amely eltávolítja a kulcsot a lemezről.

Amíg be van kapcsolva, a titkosítás már nem védi a gépet az ellen, aki elviszi: a kulcs vele együtt utazik. Csak addig kapcsold be, amíg szükséged van rá.

## Secure Boot

A Secure Boot arra készteti a számítógépedet, hogy ellenőrizze, a bootloader és a kernel alá van-e írva, mielőtt elindítja őket. Néhány játéknak szüksége van rá, például a [Fortnite](26-gaming.md#fortnite) játéknak. A legtöbb Intel és AMD PC-n működik. A Mac gépek, a Steam Deck és a HP ZBook Ultra G3a 16 ki vannak zárva. A ZBooknak alvási kerülőmegoldásra van szüksége, amely ütközik a Secure Boottal.

### Mielőtt elkezdenéd

- Ha Windowst is használsz BitLockerrel, [függeszd fel a BitLockert](#windows-and-bitlocker), mielőtt bármit megváltoztatnál az UEFI-beállításaidban.
- Futtasd az `omarchy update` parancsot, és indítsd újra, ha kéri.
- Az UEFI-beállításaidban kapcsold be a **TPM 2.0**-t (gyakran Intel PTT vagy AMD fTPM néven szerepel) és az **IOMMU**-t (Intel VT-d vagy AMD-Vi).
- Az UEFI-beállításaidnak lehetővé kell tenniük a Secure Boot kulcsok törlését. Néhány laptop, például sok Razer Blade, nem teszi lehetővé, és még nem tudja használni a Secure Bootot.
- Futtasd az `omarchy-boot-backend` parancsot. Ha azt írja, hogy `limine`, használd az alábbi lépések helyett az Omarchy menüben a _Setup > Security > Secure Boot_ menüpontot (`Super + Space`). Először átállítja a számítógépedet a systemd-bootra, arra a boot loaderre, amelyre a Secure Bootnak szüksége van, ami két újraindítást igényel, és nem vonható vissza, majd végigvezet a Secure Boot bekapcsolásán. Az átállás törli a régebbi pillanatképeidet, és a Windows lekerülhet a boot menüről, ezért mielőtt elkezdenéd, győződj meg róla, hogy a számítógéped saját boot menüje el tudja indítani a Windowst. Ha az a menüpont nincs ott, a Secure Boot nem érhető el ezen a telepítésen.
- A hibernálás nem működik, amíg a Secure Boot be van kapcsolva, és néhány régebbi pillanatkép nem állítható vissza.

### A Secure Boot bekapcsolása

1. Ellenőrizd, készen áll-e a számítógéped.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ha nem ír ki semmit, készen állsz. Ha problémát jelent, javítsd ki (lásd: [Hibaelhárítás](#troubleshooting)), és futtasd újra az ellenőrzést.

2. Ha már beállítottad az Omarchy Secure Bootot, és megtartottad a kulcsait, vagy a `sbctl` segítségével kezeled a kulcsaidat, ugorj a 3. lépésre. Ha más egyedi Secure Boot kulcsokra támaszkodsz, állj meg itt, és egyeztess azzal, aki azokat a kulcsokat kezeli. A törlésük megakadályozhatja egy másik operációs rendszer indulását. Egyébként indítsd újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, töröld az összes Secure Boot kulcsot az alábbi táblázat szerint, majd ments és lépj ki.

3. Visszatérve az Omarchyba, kapcsold be a Secure Bootot, és indítsd újra:

   ```bash
   sudo omarchy boot secure enable
   ```

4. A legtöbb számítógép ezután magától bekapcsolja a Secure Bootot. Ha a tiéd nem, kapcsold be az UEFI-beállításaidban. Az ASUS alaplapokon az **OS Type** beállítást is állítsd **Windows UEFI Mode** értékre.

5. Ellenőrizd, hogy működik-e. Minden sornak `PASS` értéket kell írnia:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ha felfüggesztetted a BitLockert, indítsd el a Windowst, és [kapcsold vissza](#windows-and-bitlocker).

### A Secure Boot kulcsok törlése

Válaszd azt a lehetőséget, amely az **összes** kulcsot törli. Ne válaszd a **Restore Factory Keys**, **Reset All Keys** vagy **Reset BIOS Defaults** lehetőséget. A menünevek modellenként eltérnek, ezért nézd meg a számítógéped kézikönyvét, ha nem találod.

| Márka | Hol találod |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: engedélyezd a **Custom Mode** módot, majd válaszd a **Delete All Keys** lehetőséget. Hagyd bekapcsolva a Custom Mode módot. Ha ezután egy grafikus kártyával rendelkező asztali gépen indításkor fekete marad a képernyő, dugd a monitort inkább az alaplapba. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Néhány modellen a **Reset to Setup Mode** nem törli mindet. |
| **ASUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd válaszd a _Key Management > Clear Secure Boot Keys_ lehetőséget. |
| **MSI** | _Settings > Security > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, kapcsold ki a **Provision Factory Default Keys** beállítást, majd válaszd a _Key Management > Delete All Secure Boot Variables_ lehetőséget. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd válaszd a _Key Management > Reset to Setup Mode_ lehetőséget. Válaszolj nemmel, ha felajánlja a **Reset without saving** lehetőséget. |
| **ASRock** | _Security > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd válaszd a _Key Management > Clear Secure Boot Keys_ lehetőséget. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, majd erősítsd meg, amikor újraindítasz. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Hagyd bekapcsolva az **Enforce Secure Boot** beállítást. |

### Windows és BitLocker

Ha Windowst is használsz BitLockerrel, mentsd el a 48 számjegyű helyreállítási kulcsodat máshová, ne erre a számítógépre. Mielőtt bármilyen UEFI-beállítást megváltoztatnál, nyiss meg egy terminált rendszergazdaként a Windowsban, és futtasd:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Amikor készen állsz a BitLocker visszakapcsolására, indítsd el a Windowst a számítógéped saját boot menüjéből, és futtasd ezt egy rendszergazdai terminálban.

```powershell
manage-bde -protectors -enable C:
```

### A Secure Boot kikapcsolása

1. Ha Windowst használsz BitLockerrel, először [függeszd fel](#windows-and-bitlocker).
2. Indítsd újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** beállítást **Disabled** értékre.
3. Visszatérve az Omarchyba, futtasd:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ha felfüggesztetted a BitLockert, indítsd el a Windowst, és [kapcsold vissza](#windows-and-bitlocker).

### Hibaelhárítás

| Probléma | Megoldás |
|---|---|
| Az ellenőrzés DKMS modulokat említ | A Secure Boot nem tudja betölteni azokat az illesztőprogramokat, amelyeket a számítógéped maga épített. Távolítsd el az általa megnevezett `-dkms` csomagot és annak megmaradt mappáját a `/var/lib/dkms` könyvtárban, vagy cseréld le az Omarchy aláírt változatára, például a `linux-omarchy-nvidia-open` csomagot a `nvidia-open-dkms` helyett. Az Xbox kontrollerekhez futtasd az `omarchy install gaming xbox-controllers` parancsot. Az aláírt illesztőprogramokhoz a `linux-omarchy` kernelnek kell az egyetlen kernelednek lennie, és nem szabad visszatartani a frissítésektől. |
| Hiányzik a TPM 2.0 | Kapcsold be a **TPM 2.0**-t (Intel PTT vagy AMD fTPM) az UEFI-beállításaidban. Ha van PCR bank beállítás, válaszd a **SHA-256** lehetőséget. |
| Az IOMMU nem érhető el | Kapcsold be az **Intel VT-d** vagy **AMD-Vi** beállítást az UEFI-beállításaidban. |
| `iommu.passthrough=0 missing or overridden` | Futtasd a `sudo omarchy-boot-rebuild` parancsot, és indítsd újra. |
| `immutable` kulcshiba a regisztráció során | Előfordulhat, hogy a firmware csak egy kulcsot törölt. Ha új kulcsokkal állítod be, használd azt a lehetőséget, amely az **összes** Secure Boot kulcsot törli. |
| Újraindítás után `SecureBoot=0` | Kapcsold be a **Secure Boot** beállítást az UEFI-beállításaidban. Az ASUS alaplapokon az **OS Type** beállítást is állítsd **Windows UEFI Mode** értékre. |
| `extra signature` hiba | Egy másik eszköz, például a `sbctl sign`, újra aláírta az Omarchy boot fájljait. Futtasd a `sudo omarchy boot secure status` parancsot, és használd a `sudo sbctl remove-file <path>` parancsot minden olyan elérési úthoz, amely a `sbctl tracking` sorban szerepel. Ha a hiba a kernelt nevezi meg, telepítsd újra a `sudo pacman -S linux-omarchy` paranccsal. Ha a loadert nevezi meg, futtasd a `sudo pacman -S systemd-boot-omarchy-signed` parancsot. Ezután futtasd a `sudo omarchy-boot-rebuild` parancsot. Ne használd a `sbctl sign` parancsot az Omarchy fájljain. |
| A gyári visszaállítás vagy a pillanatkép-visszaállítás nem hajlandó futni | Először [kapcsold ki a Secure Bootot](#turn-off-secure-boot). |

## Aláírókulcsok

Az összes ISO-aláíráshoz és az Omarchy repo csomaghoz tartozó nyilvános kulcs a `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ellenőrzés az openpgp.org oldalon](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Az `omarchy/omarchy-keyring` csomag is tartalmazza ezt, és arra lesz használva, hogy minden lehetséges frissítést zökkenőmentesen bevezessen.

Bármely ISO-kiadás aláírását megtalálod, ha hozzáadod a `.sig` kiterjesztést az URL-jéhez, például `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` vagy `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
