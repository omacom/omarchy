# Biztonság

Omarchy rendkívül komolyan veszi a biztonságot. Ennek olyan operációs rendszernek kell lennie, amelyet _Valódi Munkára_ tudsz használni a _Valódi Világban_. Ahol egy laptop elvesztése nem vezethet biztonsági vészhelyzethez. Íme, mit teszünk tehát:

1. *A teljes lemez titkosítása mindig be van kapcsolva*: Ez a legfontosabb lépés az adataid fizikai védelmének biztosításához. Ha a számítógéped elveszik vagy ellopják, az adatok teljes mértékben titkosítva vannak a szabványos LUKS (Linux Unified Key Setup) használatával.
2. *A tűzfal alapértelmezés szerint engedélyezve van*: Minden bejövő forgalom alapértelmezés szerint le van tiltva, néhány kivétellel: az 53317-es port a [LocalSend](https://localsend.org/) számára; a DNS-lekérdezések a számítógép saját feloldójához a Docker bridge címén (172.17.0.1), amelyeket a Docker a tárolóinak adott privát címtartományokból fogad el; és a multicast DNS (5353-as port), amely lehetővé teszi, hogy a nyomtatók és más eszközök a hálózatodon megtalálják egymást, és ott a számítógéped nevét is bejelenti. Ezeken felül a tűzfal megtartja az UFW szabványos engedélyeit a pingre, a cím lekérésére az útválasztódtól (DHCP) és az UPnP-felderítésre. Még az ssh is ki van kapcsolva, amíg be nem kapcsolod a _Setup > Security > SSHD_ menüpontban, amely engedélyezi az SSH-kulcsodat, kikapcsolja a jelszavas bejelentkezéseket, és csak ezután nyitja meg a 22-es portot (a brute force elleni sebességkorlátozással). A Docker-hozzáférést is lezárjuk a [ufw-docker](https://github.com/chaifeng/ufw-docker) beállítás használatával, hogy megakadályozzuk, hogy a tárolóid véletlenül ki legyenek téve a világnak.
3. *Az Arch mindig a legújabb frissítésekkel rendelkezik*: Az Arch, az Omarchy alapjául szolgáló disztribúció, gördülő disztribúció. Ez azt jelenti, hogy bármely biztonsági sebezhetőség, amelyet felfedeznek és bármely csomagban javítanak, gyorsan elérhető telepítésre az `omarchy-update` használatával. Így mindig mindenből a legújabb, legbiztonságosabb verziót futtatod.
4. *Az Omarchy saját csomagokat és tükröt tart fenn*: Az Omarchy alapértelmezés szerint csak az Arch saját core/extra/multilib tárolóiból (ARM gépeken az Arch Linux ARM tárolóiból) és a saját Omarchy Package Repository tárolójából származó csomagokra támaszkodik. Telepíthetsz szoftvert közvetlenül az AUR-ból, de az alaptelepítés nem teszi — csak néhány opcionális telepítés, például a harmadik féltől származó böngészők, húz az AUR-ból.
5. *A Cloudflare véd minket a DDoS ellen*: Az Omarchy terjesztési infrastruktúráját — az ISO-kat, az Omarchy csomagokat, az Arch tükröt — a Cloudflare félelmetes DDoS-pajzsa védi, és a CDN-jükön hosztolják. Ez kiváló rendelkezésre állást biztosít.

## A jelszavaid megváltoztatása

Titkosított telepítésen két jelszavad van: az egyik, amely rendszerindításkor feloldja a meghajtót, és az, amellyel bejelentkezel és `sudo`-zol. A Setup ugyanazzá teszi őket. Az Omarchy menüben az _Update > Password_ mindkettőt egyszerre megváltoztatja, így ugyanazok maradnak: kéri a jelenlegi meghajtójelszót, majd az újat, megváltoztatja a meghajtóét, majd beállítja a bejelentkezési jelszavadat, hogy megegyezzen. Meghajtótitkosítás nélkül csak a bejelentkezési jelszavadat változtatja meg. Ha egy módosítás megszakad, futtasd újra az _Update > Password_ menüpontot: azt a jelszót kéri, amely most feloldja a meghajtót, befejezi a módosítást, és arra állítja be a bejelentkezési jelszavadat. Egy másik titkosított meghajtó jelszavának megváltoztatásához futtasd az `omarchy-drive-password` parancsot egy terminálban.

## Egy általad már használt gép továbbadása

Ha valaki másnak adod át a gépedet, nem kell újratelepítened. Futtasd az Omarchy menüben a _Remove > Factory Reset_ menüpontot, írd be a `reset` szót a megerősítéshez, add meg a meghajtótitkosítási jelszavadat, ha kéri, és indítsd újra a gépet. Ez töröl minden felhasználói fiókot és mindent a `/home` könyvtárban, eldob minden csomagot és rendszermódosítást, amelyet a telepítés óta végeztél, és törli a gép identitását — a hálózati kapcsolatokat, a hostkulcsokat és mindent. Ami visszajön, az az első rendszerindításkor megjelenő beállításvarázsló, amely készen áll arra, hogy az új tulajdonosa megadja a saját nevét és egy jelszót, amely akkor is feloldja a meghajtót, ha az titkosított.

Úgy működik, hogy visszaállítja a telepítő által készített alapállapot-pillanatképet, így csak az Omarchy ISO-ról telepített gépeken érhető el. És egy titkosítás nélkül telepített meghajtón, ahogy azt a régebbi telepítők lehetővé tették, a visszaállítás törlés, nem pedig biztonságos törlés, így ha az adatok érzékenyek voltak, végezz inkább friss telepítést. Ha bekapcsoltad a Secure Bootot, [kapcsold ki](#turn-off-secure-boot) a visszaállítás előtt. Egy olyan gép, amelyet a Secure Boot érdekében systemd-bootra helyeztek át, visszatér az eredeti rendszerbetöltőjéhez, így a következő tulajdonosa az elejétől állítja be a Secure Bootot.

## Jelszó nélküli sudo

Néha azt szeretnéd, hogy a `sudo` ne kérdezzen tovább, leggyakrabban akkor, amikor egy AI agent hosszú szakaszon át rendszerfeladatokat végez helyetted. A _Setup > Security > Passwordless Sudo_ megkérdezi, mennyi ideig engedélyezed a hozzáférést: **15 perc**, **1 óra**, **1 nap** vagy **Véglegesen**. Egy piros figyelmeztető ikon jelenik meg a többi menüsávjelző mellett, amíg a hozzáférés aktív. Kattints rá, vagy futtasd újra a parancsot a hozzáférés kikapcsolásához. Saját percek számát is megadhatod (1-től 1440-ig) az `omarchy-sudo-passwordless 30` paranccsal, vagy használd az `omarchy-sudo-passwordless permanent` parancsot.

Az időzített hozzáférés automatikusan lejár, beleértve közvetlenül azután is, hogy visszatérsz egy olyan felfüggesztésből, amely átlépte a határidőt. A számítógép újraindítása korán véget vet neki. A végleges hozzáférés túléli az újraindításokat, és engedélyezve marad, amíg ki nem kapcsolod.

Az Omarchy beállításcsomagjának frissítése vagy eltávolítása véget vet bármely ideiglenes engedélynek, mielőtt annak lejárati támogatása megváltozna. Ha a parancs engedélyezési vagy tisztítási hibát jelent, oldd meg azt, mielőtt megpróbálnál engedélyezni egy másik engedélyt; egy hiba nem jelenti azt, hogy a jelszó nélküli hozzáférés inaktív.

Légy tisztában ezzel: amíg be van kapcsolva, bármi, ami a felhasználódként fut, bármit megtehet rootként anélkül, hogy megkérdeznék. Ez az egész lényege, és ez az egész kockázata is.

## Jelszó nélküli bejelentkezés

Egyes gépeknek úgy kell indulniuk, hogy senki sincs ott, aki beírná a lemez jelszavát: egy távoli gépnek, egy otthoni szervernek, vagy egy olyannak, amelyet egy agentnek adtál át. A _Setup > Security > Passwordless Login_ egy kulcsot helyez a rendszerindító lemezképbe, amely feloldja a lemezt, így a gép egyenesen az asztalodra indul, a **Következő rendszerindításkor**, a **Következő 3 rendszerindításkor** vagy **Mindig**. Az alvásból való felébredéskor sem kér többé jelszót. Futtasd újra a kikapcsolásához, amely eltávolítja a kulcsot a lemezről.

Amíg be van kapcsolva, a titkosítás már nem védi a gépet valakivel szemben, aki elviszi: a kulcs vele utazik. Csak addig kapcsold be, ameddig szükséged van rá.

## Secure Boot

A Secure Boot arra készteti a számítógépedet, hogy ellenőrizze, a rendszerbetöltő és a kernel alá van-e írva, mielőtt elindítaná őket. Egyes játékoknak szükségük van rá, például a [Fortnite](26-gaming.md#fortnite) játéknak. A legtöbb Intel és AMD PC-n működik. Nem érhető el ARM gépeken (RTX Spark laptopokon, a DGX Sparkon, Snapdragon laptopokon, a Raspberry Pi-n), Maceken, a Steam Decken vagy a HP ZBook Ultra G3a 16-on. A ZBooknak szüksége van egy alvási kerülőmegoldásra, amely ütközik a Secure Boottal.

### Mielőtt elkezdenéd

- Ha a Windowst BitLockerrel is használod, [függeszd fel a BitLockert](#windows-and-bitlocker), mielőtt bármit megváltoztatnál az UEFI-beállításaidban.
- Futtasd az `omarchy update` parancsot, és indítsd újra a gépet, ha kéri.
- Az UEFI-beállításaidban kapcsold be a **TPM 2.0**-t (gyakran Intel PTT vagy AMD fTPM néven szerepel) és az **IOMMU**-t (Intel VT-d vagy AMD-Vi).
- Az UEFI-beállításaidnak lehetővé kell tenniük a Secure Boot kulcsok törlését. Egyes laptopok, például sok Razer Blade, nem teszik lehetővé, és még nem tudják használni a Secure Bootot.
- A legegyszerűbb mód az Omarchy menüben a _Setup > Security > Secure Boot_ (`Super + Space`), amely végigvezet az alábbiak mindegyikén, és minden újraindítás után újra megnyílik. Ha ez a menüpont nincs ott, a Secure Boot nem érhető el ezen a telepítésen.
- Először futtasd az `omarchy-boot-backend` parancsot. Ha azt mondja, hogy `limine`, akkor a menüt kell használnod, mert először áthelyezi a számítógépedet a systemd-bootra, arra a rendszerbetöltőre, amelyre a Secure Bootnak szüksége van. Ez két újraindítást igényel, és nem vonható vissza. Az áthelyezés törli a régebbi pillanatképeidet, és a Windows kikerülhet a rendszerindító menüből, ezért győződj meg róla, hogy a számítógéped saját rendszerindító menüje el tudja indítani a Windowst, mielőtt elkezdenéd.
- A hibernálás nem működik, amíg a Secure Boot be van kapcsolva, és egyes régebbi pillanatképek nem állíthatók vissza.

### A Secure Boot bekapcsolása

1. Ellenőrizd, készen áll-e a számítógéped.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ha nem ír ki semmit, készen állsz. Ha problémát jelent, javítsd ki (lásd: [Hibaelhárítás](#troubleshooting)), és futtasd újra az ellenőrzést.

2. Ha már beállítottad az Omarchy Secure Bootot és megtartottad a kulcsait, vagy az `sbctl` segítségével kezeled a kulcsaidat, ugorj a 3. lépésre. Ha más egyéni Secure Boot kulcsokra támaszkodsz, állj meg itt, és egyeztess azzal, aki azokat a kulcsokat kezeli. A törlésük megakadályozhatja egy másik operációs rendszer elindulását. Egyébként indítsd újra a gépet az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, töröld az összes Secure Boot kulcsot az alábbi táblázatban látható módon, majd ments és lépj ki.

3. Vissza az Omarchyban kapcsold be a Secure Bootot, és indítsd újra a gépet:

   ```bash
   sudo omarchy boot secure enable
   ```

4. A legtöbb számítógép ezután magától bekapcsolja a Secure Bootot. Ha a tiéd nem teszi, kapcsold be az UEFI-beállításaidban. ASUS alaplapokon az **OS Type** beállítást is állítsd **Windows UEFI Mode** értékre.

5. Ellenőrizd, hogy működik-e. Minden sornak azt kell mondania, hogy `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ha felfüggesztetted a BitLockert, indítsd el a Windowst, és [kapcsold vissza](#windows-and-bitlocker).

### A Secure Boot kulcsok törlése

Válaszd azt a lehetőséget, amely **az összes** kulcsot törli. Ne válaszd a **Restore Factory Keys**, a **Reset All Keys** vagy a **Reset BIOS Defaults** lehetőséget. A menünevek modellekenként eltérnek, ezért nézd meg a számítógéped kézikönyvét, ha nem találod.

| Márka | Hol találod |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: engedélyezd a **Custom Mode** módot, majd a **Delete All Keys** lehetőséget. Hagyd bekapcsolva a Custom Mode módot. Ha az indítás után a képernyő fekete marad egy grafikus kártyával rendelkező asztali gépen, dugd a monitort inkább az alaplapba. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Egyes modelleken a **Reset to Setup Mode** nem törli az összeset. |
| **ASUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, kapcsold ki a **Provision Factory Default Keys** beállítást, majd _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd _Key Management > Reset to Setup Mode_. Válaszolj nemmel, ha felajánlja a **Reset without saving** lehetőséget. |
| **ASRock** | _Security > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, majd erősítsd meg, amikor újraindítod a gépet. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Hagyd bekapcsolva az **Enforce Secure Boot** beállítást. |

### Windows és BitLocker

Ha a Windowst BitLockerrel is használod, mentsd el a 48 számjegyű helyreállítási kulcsodat valahová, ami nem ezen a számítógépen van. Bármely UEFI-beállítás megváltoztatása előtt nyiss meg egy terminált rendszergazdaként a Windowsban, és futtasd:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Amikor készen állsz a BitLocker visszakapcsolására, indítsd el a Windowst a számítógéped saját rendszerindító menüjéből, és futtasd ezt egy rendszergazdai terminálban.

```powershell
manage-bde -protectors -enable C:
```

### A Secure Boot kikapcsolása

1. Ha a Windowst BitLockerrel használod, először [függeszd fel](#windows-and-bitlocker).
2. Indítsd újra a gépet az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** beállítást **Disabled** értékre.
3. Vissza az Omarchyban futtasd:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ha felfüggesztetted a BitLockert, indítsd el a Windowst, és [kapcsold vissza](#windows-and-bitlocker).

### Hibaelhárítás

| Probléma | Javítás |
|---|---|
| Az ellenőrzés DKMS modulokat említ | A Secure Boot nem tud olyan illesztőprogramokat betölteni, amelyeket a számítógéped maga épített. Távolítsd el az általa megnevezett `-dkms` csomagot és annak megmaradt mappáját a `/var/lib/dkms` könyvtárban, vagy cseréld le az Omarchy aláírt verziójára, például az `nvidia-open-dkms` helyett a `linux-omarchy-nvidia-open` csomagra. Xbox kontrollerekhez futtasd az `omarchy install gaming xbox-controllers` parancsot. Az aláírt illesztőprogramokhoz a `linux-omarchy`-nak kell az egyetlen kernelednek lennie, és nem szabad visszatartani a frissítésektől. |
| Hiányzik a TPM 2.0 | Kapcsold be a **TPM 2.0**-t (Intel PTT vagy AMD fTPM) az UEFI-beállításaidban. Ha van PCR bank beállítás, válaszd a **SHA-256** lehetőséget. |
| Az IOMMU nem érhető el | Kapcsold be az **Intel VT-d** vagy az **AMD-Vi** beállítást az UEFI-beállításaidban. |
| `iommu.passthrough=0 missing or overridden` | Futtasd a `sudo omarchy-boot-rebuild` parancsot, és indítsd újra a gépet. |
| `immutable` kulcshiba a kulcsregisztráció során | Előfordulhat, hogy a firmware-ed csak egy kulcsot törölt. Ha új kulcsokkal állítod be, használd azt a lehetőséget, amely **az összes** Secure Boot kulcsot törli. |
| `SecureBoot=0` újraindítás után | Kapcsold be a **Secure Boot** beállítást az UEFI-beállításaidban. ASUS alaplapokon az **OS Type** beállítást is állítsd **Windows UEFI Mode** értékre. |
| `extra signature` hiba | Egy másik eszköz, például az `sbctl sign`, újra aláírta az Omarchy rendszerindító fájljait. Futtasd a `sudo omarchy boot secure status` parancsot, és használd a `sudo sbctl remove-file <path>` parancsot minden olyan útvonalhoz, amely a `sbctl tracking` sorban szerepel. Ha a hiba a kernelt nevezi meg, telepítsd újra a `sudo pacman -S linux-omarchy` paranccsal. Ha a rendszerbetöltőt nevezi meg, futtasd a `sudo pacman -S systemd-boot-omarchy-signed` parancsot. Ezután futtasd a `sudo omarchy-boot-rebuild` parancsot. Ne használd az `sbctl sign` parancsot az Omarchy fájljain. |
| A gyári visszaállítás vagy a pillanatkép visszaállítása nem hajlandó futni | Először [kapcsold ki a Secure Bootot](#turn-off-secure-boot). |

## Aláírókulcsok

Az összes ISO-aláírás és Omarchy tárolócsomag nyilvános kulcsa a `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ellenőrizd az openpgp.org oldalon](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Az `omarchy/omarchy-keyring` csomag szintén tartalmazza ezt, és bármely lehetséges frissítés zökkenőmentes bevezetésére lesz használva.

Bármely ISO-kiadás aláírását megtalálhatod, ha hozzáadod a `.sig` kiterjesztést az URL-jéhez, például `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vagy `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. A kínai kiadás ISO-i ehelyett `omarchy-cn` előtaggal kezdődnek, például `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.
