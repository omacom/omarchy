# Biztonság

Az Omarchy rendkívül komolyan veszi a biztonságot. Ennek olyan operációs rendszernek kell lennie, amellyel _Valódi Munkát_ végezhetsz a _Valódi Világban_, ahol egy laptop elvesztése nem vezethet biztonsági vészhelyzethez. Dobozból kivéve, semmit sem kell beállítanod:

- **A jelenlegi Omarchy ISO titkosítja a rendszeredet és a fájljaidat.** A LUKS-t használja, a szokásos Linux lemeztitkosítást. A lemezjelszavad védi a fájljaidat, ha a számítógéped elveszik vagy ellopják. A régebbi telepítések titkosítás nélkül készülhettek.
- **A tűzfal be van kapcsolva.** Minden bejövő forgalom blokkolva van, kivéve azt a keveset, amire egy otthoni hálózatnak szüksége van. Lásd [a tűzfalat](#the-firewall).
- **A biztonsági javítások gyorsan megérkeznek.** Az Arch, az a disztribúció, amelyre az Omarchy épül, gördülő disztribúció, így bármely sebezhetőség javítása elérhető, amint becsomagolták. Futtasd az `omarchy update` parancsot, és már meg is van.
- **A szoftvered rövid forráslistáról származik.** Lásd [honnan származik a szoftvered](#where-your-software-comes-from).

A fejezet többi része arról szól, mit változtathatsz meg: a jelszavaidat, hogy mikor kéri őket a gép, hogyan adhatsz tovább egy gépet, és a Secure Bootról. Az ujjlenyomatos és FIDO2 bejelentkezésről lásd a [hardveres hitelesítést](38-hardware-authentication.md).

## A jelszavak megváltoztatása

Egy titkosított telepítésnek két jelszava van: az egyik rendszerindításkor oldja fel a meghajtót, a másik a bejelentkezéshez és a `sudo` parancshoz való. A telepítő azonosra állítja őket, az Omarchy menüben (`Super + Space`) található _Update > Password_ pedig mindkettőt együtt változtatja meg, így azonosak maradnak. Elkéri a jelenlegi meghajtójelszót, majd az újat, megváltoztatja a meghajtóét, majd ahhoz igazítja a bejelentkezési jelszavadat.

- Meghajtótitkosítás nélküli gépen csak a bejelentkezési jelszavadat változtatja meg.
- Ha egy változtatás megszakad, futtasd újra az _Update > Password_ menüpontot. Elkéri azt a jelszót, amely most feloldja a meghajtót, befejezi a változtatást, és arra állítja a bejelentkezési jelszavadat.
- Egy másik titkosított meghajtó jelszavának megváltoztatásához futtasd terminálban az `omarchy drive password` parancsot.

## Jelszó nélküli sudo

Néha azt akarod, hogy a `sudo` ne kérdezzen többet, leggyakrabban akkor, amikor egy AI-ügynök hosszú rendszerszintű munkát végez helyetted. Az _Setup > Security > Passwordless Sudo_ megkérdezi, mennyi ideig engedélyezed a hozzáférést: **15 perc**, **1 óra**, **1 nap** vagy **Véglegesen**. Egy piros figyelmeztető ikon jelenik meg a felső sávban a többi jelző mellett, amíg a hozzáférés aktív. Kattints rá, vagy futtasd újra a parancsot a hozzáférés kikapcsolásához. Saját percszámot is megadhatsz (1 és 1440 között) az `omarchy security passwordless sudo 30` paranccsal, vagy használd az `omarchy security passwordless sudo permanent` parancsot.

Az időzített hozzáférés automatikusan lejár, azonnal azután is, hogy visszatérsz egy felfüggesztésből, amely átlépte a határidőt. A számítógép újraindítása hamarabb véget vet neki. A végleges hozzáférés túléli az újraindításokat, és engedélyezve marad, amíg ki nem kapcsolod.

Egy Omarchy-frissítés hamarabb véget vethet az időzített hozzáférésnek. Ha pedig a parancs hitelesítési vagy takarítási hibát jelez, oldd meg, mielőtt újra próbálkozol: a hiba nem jelenti azt, hogy a jelszó nélküli hozzáférés ki van kapcsolva.

Lásd ezt tisztán: amíg be van kapcsolva, bármi, ami a felhasználódként fut, bármit megtehet rootként anélkül, hogy rákérdezne. Pontosan ez a lényege, és pontosan ez a kockázata is.

## Jelszó nélküli bejelentkezés

Egyes gépeknek úgy kell indulniuk, hogy senki sincs ott, aki beírná a lemezjelszót: egy távoli gépnek, egy otthoni szervernek, vagy egy olyannak, amelyet átadtál egy ügynöknek. Az _Setup > Security > Passwordless Login_ egy, a lemezt feloldó kulcsot tesz a rendszerindító képfájlba, így a gép egyenesen az asztalra indul, a **Következő indításra**, a **Következő 3 indításra** vagy **Mindig**. Az alvásból való felébresztés sem kér többé jelszót. Futtasd újra a kikapcsolásához, ami eltávolítja a kulcsot a lemezről.

Amíg be van kapcsolva, a titkosítás többé nem védi a gépet azzal szemben, aki elveszi: a kulcs vele utazik. Csak addig kapcsold be, amíg szükséged van rá. (Az ilyen gépek kéz nélküli telepítéséről lásd a [felügyelet nélküli telepítéseket](06-unattended-installs.md).)

## SSH-ügynök

Ha az SSH-kulcsodnak van jelmondata, minden alkalommal elkéri, amikor `ssh`-zol vagy `git push`-olsz. Egy SSH-ügynök tartja helyetted a feloldott kulcsot, így csak egyszer írod be a jelmondatot. Az Omarchy dobozból kivéve nem futtat ilyet, de egyetlen lépéssel bekapcsolható:

1. Válaszd az Omarchy menüben az _Setup > Security > SSH Agent_ menüpontot.
2. Jelentkezz ki és vissza, hogy minden alkalmazás tudjon róla.

Amikor először használsz egy jelmondatos kulcsot, egy párbeszédablak elkéri azt, azzal a lehetőséggel, hogy megjegyzi a kulcstartódban, így nem kéri újra.

A kikapcsolásához válaszd a _Remove > Services > SSH Agent_ menüpontot, majd jelentkezz ki és vissza.

Ha az SSH-kulcsaidhoz a 1Passwordöt használod, erre nincs szükséged. A 1Passwordnek saját ügynöke van.

## A tűzfal

A tűzfal alapértelmezés szerint be van kapcsolva, és minden bejövő forgalmat blokkol, néhány kivétellel:

| Beengedve | Miért |
| --- | --- |
| 53317-es port | [LocalSend](https://localsend.org/) fájlmegosztás |
| Multicast DNS (5353-as port) | Lehetővé teszi, hogy a nyomtatók és más eszközök a hálózatodon megtalálják egymást. A számítógéped nevét is bejelenti ott. |
| Ping, DHCP és UPnP-felderítés | A UFW szokásos engedélyei, beleértve a cím lekérését a routeredtől |
| DNS-lekérdezések Docker-konténerekből | Csak a Docker bridge címén (172.17.0.1), a számítógép saját feloldóján fogadva, a Docker által a konténereinek adott privát címtartományokból |

Még két dolog le van zárva, amelyekről azt várhatnád, hogy nyitva vannak:

- **Az SSH ki van kapcsolva**, amíg be nem kapcsolod az _Setup > Security > SSHD_ menüpontban, amely engedélyezi az SSH-kulcsodat, kikapcsolja a jelszavas bejelentkezéseket, és csak ezután nyitja meg a 22-es portot (sebességkorlátozással a brute force ellen).
- **A Docker nem nyithat véletlenül portokat a világ felé.** Az Omarchy a [ufw-docker](https://github.com/chaifeng/ufw-docker) beállítást használja, hogy a konténereid ne legyenek kitéve.

## Honnan származik a szoftvered

Alapértelmezés szerint az Omarchy csak az Arch saját core/extra/multilib tárolóiból származó csomagokra támaszkodik (ARM gépeken az Arch Linux ARM tárolóira), valamint a saját Omarchy Package Repositoryjára. Telepíthetsz szoftvert az AUR-ból, de az alaptelepítés nem teszi. Csak néhány opcionális telepítés, például a harmadik féltől származó böngészők, húz az AUR-ból.

Az Omarchy terjesztési infrastruktúráját (az ISO-kat, az Omarchy-csomagokat, az Arch-tükröt) a Cloudflare CDN-je hosztolja, a DDoS-védelme mögött, ami elérhetően tartja. Minden alá van írva, lásd az [aláírókulcsokat](#signing-keys).

## Egy már használt gép továbbadása

Ha átadod a gépedet valaki másnak, nem kell újratelepítened. Futtasd az Omarchy menüben a _Remove > Factory Reset_ menüpontot, írd be a `reset` szót a megerősítéshez, add meg a meghajtótitkosítási jelszavadat, ha kéri, majd indítsd újra.

Ez töröl minden felhasználói fiókot és mindent a `/home` könyvtárban, eldobja az összes csomagot és rendszerváltoztatást, amelyet a telepítés óta végeztél, és törli a gép identitását: a hálózati kapcsolatokat, a hostkulcsokat és mindent. Ami visszajön, az az első indításkor megjelenő beállításvarázsló, készen arra, hogy új tulajdonosa megadja a saját nevét és egy jelszót, amely egyben feloldja a meghajtót is, ha titkosított.

Három dolgot tudj meg előtte:

- Úgy működik, hogy visszaállítja a telepítő által készített alap [pillanatképet](48-system-snapshots.md), így csak az Omarchy ISO-ról telepített gépeken érhető el.
- A gyári visszaállítás nem biztonságos törlés. Titkosítatlan meghajtón törli a fájljaidat, titkosítotton pedig megváltoztatja a jelszót anélkül, hogy újra titkosítaná, ami ott volt. Ha az adatok érzékenyek voltak, újratelepítés és a gép átadása előtt használd a meghajtó gyártójának biztonságos törlési eljárását.
- Ha bekapcsoltad a Secure Bootot, a visszaállítás előtt [kapcsold ki](#turn-off-secure-boot). Az a gép, amelyet a Secure Boot miatt systemd-bootra állítottak át, visszatér az eredeti rendszerbetöltőjéhez, így következő tulajdonosa az elejétől állítja be a Secure Bootot.

## Aláírókulcsok

Minden Omarchy ISO és csomag alá van írva, így ellenőrizheted, hogy amit letöltöttél, az az, amit az Omarchy közzétett. Az összes ISO-aláírás és Omarchy-tárolóbeli csomag nyilvános kulcsa a `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ellenőrzés az openpgp.org oldalon](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Az `omarchy/omarchy-keyring` csomag szintén tartalmazza, és ezen keresztül jut el gépedre bármely jövőbeli kulcscsere.

Bármely ISO-kiadás aláírását megtalálod, ha hozzáadod a `.sig` kiterjesztést az URL-jéhez, például `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vagy `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. A kínai kiadás ISO-i ehelyett `omarchy-cn` előtaggal kezdődnek, például `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

A Secure Boot ráveszi a számítógépedet, hogy indulás előtt ellenőrizze, alá van-e írva a rendszerbetöltő (az a kis program, amely elindítja az Omarchyt) és a kernel, így rendszerindításkor semmi meghamisított nem töltődhet be. A mindennapi használathoz nincs rá szükséged, de egyes játékoknak igen, például a [Fortnite](23-gaming.md#fortnite) játéknak.

A legtöbb Intel és AMD PC-n működik, valamint azokon az UEFI ARM64 gépeken, amelyek TPM 2.0-val, ARM SMMU-val és az aláírt ARM64 kernellel (`linux-omarchy-efi-signed`) rendelkeznek, például a támogatott Snapdragon laptopokon. Nem érhető el Macen, Raspberry Pi-n, Steam Decken, HP ZBook Ultra G3a 16-on, valamint TPM 2.0 vagy UEFI Secure Boot kulcskezelés nélküli ARM gépeken. A ZBooknak olyan alvási kerülőmegoldásra van szüksége, amely ütközik a Secure Boottal.

Beállításának legegyszerűbb módja az Omarchy menüben (`Super + Space`) található _Setup > Security > Secure Boot_, amely végigvezet az alábbiak mindegyikén, és minden újraindítás után újra megnyílik. Ha az a menüpont nincs ott, a Secure Boot nem érhető el ezen a telepítésen. Az alábbi lépések ugyanazt írják le kézzel elvégezve.

Több lépés az UEFI-beállításaidban történik, azon a firmware-beállítási képernyőn, amelyet régen BIOS-nak hívtak. A `systemctl reboot --firmware-setup` egyenesen oda indít újra.

### Mielőtt elkezded

Tudd, miről mondasz le:

- A hibernálás nem működik, amíg a Secure Boot be van kapcsolva.
- Egyes régebbi pillanatképek nem állíthatók vissza.

Ezután ellenőrizd mindegyiket:

- **Windows BitLockerrel?** [Függeszd fel a BitLockert](#windows-and-bitlocker), mielőtt bármit megváltoztatnál az UEFI-beállításaidban.
- **Naprakész?** Futtasd az `omarchy update` parancsot, és indítsd újra, ha kéri.
- **A TPM 2.0 és az IOMMU be van kapcsolva?** Az UEFI-beállításaidban kapcsold be a **TPM 2.0**-t, a számítógéped biztonsági chipjét (gyakran Intel PTT vagy AMD fTPM néven szerepel), valamint az **IOMMU**-t, amely elkeríti, mit érhetnek el az eszközök a memóriában (Intel VT-d vagy AMD-Vi).
- **Tudod törölni a Secure Boot kulcsokat?** Az UEFI-beállításaidnak engedniük kell. Egyes laptopok, például sok Razer Blade, nem engedik, és még nem tudják használni a Secure Bootot.
- **Még Limine-t használsz MBR lemezzel?** Mielőtt az Omarchy átállhatna systemd-bootra a Secure Boothoz, az EFI rendszerpartíciódat tartalmazó lemeznek GPT-t kell használnia. Az átállás még a változtatások előtt leáll, ha MBR-t (`dos`) talál.
- **Melyik rendszerbetöltő?** Futtasd az `omarchy boot backend` parancsot. Ha azt mondja, `limine`, a menüt kell használnod az alábbi lépések helyett, mert az először átállítja a számítógépedet systemd-bootra, arra a rendszerbetöltőre, amelyre a Secure Bootnak szüksége van. Ez két újraindítást igényel, és nem vonható vissza. Az átállás törli a régebbi pillanatképeidet, és a Windows lekerülhet a rendszerindító menüből, ezért kezdés előtt győződj meg róla, hogy a számítógéped saját rendszerindító menüje el tudja indítani a Windowst.

### A Secure Boot bekapcsolása

1. Ellenőrizd, készen áll-e a számítógéped.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ha semmit sem ír ki, készen állsz. Ha problémát jelez, javítsd ki (lásd a [Hibaelhárítást](#troubleshooting)), és futtasd újra az ellenőrzést.

2. Ha már beállítottad az Omarchy Secure Bootot és megtartottad a kulcsait, vagy `sbctl` segítségével kezeled a kulcsaidat, ugorj a 3. lépésre. Ha más egyéni Secure Boot kulcsokra támaszkodsz, állj meg itt, és egyeztess azzal, aki azokat a kulcsokat kezeli. A törlésük megakadályozhatja egy másik operációs rendszer indulását. Egyébként indíts újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, töröld az összes Secure Boot kulcsot az alábbi táblázat szerint, majd ments és lépj ki.

3. Vissza az Omarchyban regisztráld a Secure Boot kulcsokat:

   ```bash
   sudo omarchy boot secure enable
   ```

   A Snapdragon X2 HP OmniBook Ultra 14 esetén indíts újra egyenesen az UEFI-beállításokba a `systemctl reboot --firmware-setup` paranccsal, és az Omarchy indítása előtt állítsd a **Secure Boot** beállítást **Enabled** értékre. A **Clear All Secure Boot Keys** utáni első indításkor a HP firmware egyszer törölheti az újonnan regisztrált kulcsokat (akkor is, ha közvetlenül az UEFI-be lépsz); ha az UEFI továbbra is azt mutatja, **Platform Key: Not Enrolled**, lépj ki mentés nélkül, regisztráld újra még egyszer, majd engedélyezd a **Secure Boot** beállítást az UEFI-ben. Más modelleken indíts újra a szokásos módon.

4. A legtöbb számítógép ezután magától bekapcsolja a Secure Bootot. Ha a tiéd nem, kapcsold be az UEFI-beállításaidban. ASUS alaplapokon állítsd az **OS Type** beállítást is **Windows UEFI Mode** értékre.

5. Ellenőrizd, hogy működik. Minden sornak azt kell mondania: `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ha felfüggesztetted a BitLockert, indítsd el a Windowst, és [kapcsold vissza](#windows-and-bitlocker).

### A Secure Boot kulcsok törlése

Válaszd azt a lehetőséget, amely az **összes** kulcsot törli. Ne válaszd a **Restore Factory Keys**, a **Reset All Keys** vagy a **Reset BIOS Defaults** lehetőséget. A menünevek modellenként eltérnek, ezért nézd meg a számítógéped kézikönyvét, ha nem találod.

| Márka | Hol találod |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: engedélyezd a **Custom Mode** módot, majd válaszd a **Delete All Keys** lehetőséget. Hagyd bekapcsolva a Custom Mode-ot. Ha ezután egy videokártyás asztali gépen indításkor fekete marad a képernyő, csatlakoztasd helyette a monitort az alaplaphoz. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Egyes modelleken a **Reset to Setup Mode** nem törli mindet. |
| **ASUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd válaszd a _Key Management > Clear Secure Boot Keys_ lehetőséget. |
| **MSI** | _Settings > Security > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, kapcsold ki a **Provision Factory Default Keys** beállítást, majd válaszd a _Key Management > Delete All Secure Boot Variables_ lehetőséget. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd válaszd a _Key Management > Reset to Setup Mode_ lehetőséget. Válaszolj nemmel, ha felajánlja a **Reset without saving** lehetőséget. |
| **ASRock** | _Security > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd válaszd a _Key Management > Clear Secure Boot Keys_ lehetőséget. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (vagy OmniBook esetén _Boot Options_): **Clear All Secure Boot Keys**, majd újraindításkor erősítsd meg. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Hagyd bekapcsolva az **Enforce Secure Boot** beállítást. |

### Windows és BitLocker

A BitLocker a Windows lemeztitkosítása, és elkérheti a helyreállítási kulcsát, amikor a rendszerindítási beállítás megváltozik. Ezért ha a Windowst BitLockerrel is használod, függeszd fel, amíg beállítod a Secure Bootot. (Itt a felfüggesztés elég. Az Omarchy Windows mellé telepítése más: ahhoz a BitLockert [teljesen ki kell kapcsolni](04-dual-boot-install.md#bitlocker).)

Először mentsd el a 48 számjegyű helyreállítási kulcsodat valahova máshova, ne erre a számítógépre. Ezután, mielőtt bármilyen UEFI-beállítást megváltoztatnál, nyiss meg egy terminált rendszergazdaként a Windowsban, és futtasd:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Amikor készen állsz a BitLocker visszakapcsolására, indítsd el a Windowst a számítógéped saját rendszerindító menüjéből, és futtasd ezt egy rendszergazdai terminálban.

```powershell
manage-bde -protectors -enable C:
```

### A Secure Boot kikapcsolása

1. Ha a Windowst BitLockerrel használod, először [függeszd fel](#windows-and-bitlocker).
2. Indíts újra az UEFI-beállításokba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** beállítást **Disabled** értékre.
3. Vissza az Omarchyban futtasd:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ha felfüggesztetted a BitLockert, indítsd el a Windowst, és [kapcsold vissza](#windows-and-bitlocker).

### Hibaelhárítás

| Probléma | Javítás |
|---|---|
| Az ellenőrzés DKMS-modulokat említ | A DKMS-modulok olyan illesztőprogramok, amelyeket a számítógéped maga épített, és a Secure Boot nem tudja betölteni őket. Távolítsd el az általa megnevezett `-dkms` csomagot és a megmaradt mappáját a `/var/lib/dkms` könyvtárban, vagy cseréld le az Omarchy aláírt változatára, például az `nvidia-open-dkms` helyett a `linux-omarchy-nvidia-open` csomagra. Xbox-kontrollerekhez futtasd az `omarchy install gaming xbox-controllers` parancsot. Az aláírt illesztőprogramokhoz a `linux-omarchy` kell legyen az egyetlen kerneled, és nem szabad visszatartani a frissítésektől. |
| Hiányzik a TPM 2.0 | Kapcsold be a **TPM 2.0**-t (Intel PTT vagy AMD fTPM) az UEFI-beállításaidban. Ha van PCR bank beállítás, válaszd a **SHA-256** lehetőséget. |
| Az IOMMU nem érhető el | Kapcsold be az **Intel VT-d** vagy az **AMD-Vi** beállítást az UEFI-beállításaidban. |
| `iommu.passthrough=0 missing or overridden` | Futtasd a `sudo omarchy boot rebuild` parancsot, és indítsd újra. |
| `immutable` kulcshiba a regisztráció során | Lehet, hogy a firmware-ed csak egy kulcsot törölt. Ha új kulcsokkal állítod be, használd azt a lehetőséget, amely az **összes** Secure Boot kulcsot törli. |
| `SecureBoot=0` újraindítás után | Kapcsold be a **Secure Boot** beállítást az UEFI-beállításaidban. ASUS alaplapokon állítsd az **OS Type** beállítást is **Windows UEFI Mode** értékre. |
| `extra signature` hiba | Egy másik eszköz, például az `sbctl sign`, újra aláírta az Omarchy rendszerindító fájljait. Futtasd a `sudo omarchy boot secure status` parancsot, és használd a `sudo sbctl remove-file <path>` parancsot minden olyan útvonalra, amely a `sbctl tracking` sorban szerepel. Ha a hiba a kernelt nevezi meg, telepítsd újra a `sudo pacman -S linux-omarchy` paranccsal. Ha a rendszerbetöltőt nevezi meg, futtasd a `sudo pacman -S systemd-boot-omarchy-signed` parancsot. Ezután futtasd a `sudo omarchy boot rebuild` parancsot. Ne használj `sbctl sign` parancsot az Omarchy fájljain. |
| A gyári visszaállítás vagy a pillanatkép visszaállítása nem hajlandó futni | Először [kapcsold ki a Secure Bootot](#turn-off-secure-boot). |
