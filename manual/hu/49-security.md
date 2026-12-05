# Biztonság

Az Omarchy rendkívül komolyan veszi a biztonságot. Ez arra készült, hogy olyan operációs rendszer legyen, amelyet _valódi munkára_ használhatsz a _valódi világban_, ahol egy laptop elvesztése nem vezethet biztonsági vészhelyzethez. Kicsomagolás után, anélkül, hogy bármit be kellene állítanod:

- **A jelenlegi Omarchy ISO titkosítja a rendszeredet és a fájljaidat.** A LUKS-ot használja, a szokásos Linux-lemeztitkosítást. A lemezjelszavad védi a fájljaidat, ha a számítógéped elveszik vagy ellopják. A régebbi telepítések titkosítás nélkül készülhettek.
- **A tűzfal be van kapcsolva.** Minden bejövő forgalom blokkolva van, kivéve azt a keveset, amire egy otthoni hálózatnak szüksége van. Lásd [a tűzfalat](#the-firewall).
- **A biztonsági javítások gyorsan érkeznek.** Az Arch, az a disztribúció, amelyre az Omarchy épül, gördülő disztribúció, így bármely sebezhetőség javítása elérhető, amint becsomagolták. Futtasd az `omarchy update` parancsot, és már meg is van.
- **A szoftvereid rövid forráslistáról származnak.** Lásd [honnan származnak a szoftvereid](#where-your-software-comes-from).

A fejezet további része arról szól, mit változtathatsz meg: a jelszavaidat, hogy mikor kérdezi őket a gép, hogyan adj tovább egy gépet, és a Secure Bootot. Az ujjlenyomatos és FIDO2 bejelentkezéshez lásd a [hardware authentication](38-hardware-authentication.md) részt.

## A jelszavaid megváltoztatása

Egy titkosított telepítésnek két jelszava van: az egyik bootkor feloldja a meghajtót, a másik a bejelentkezéshez és a `sudo`-hoz kell. A telepítő azonosra állítja őket, és az Omarchy menüben (`Super + Space`) az _Update > Password_ mindkettőt együtt változtatja meg, így azonosak maradnak. Megkérdezi a jelenlegi meghajtójelszót, majd az újat, megváltoztatja a meghajtóét, majd ahhoz igazítja a bejelentkezési jelszavadat.

- Titkosítatlan meghajtójú gépen csak a bejelentkezési jelszavadat változtatja meg.
- Ha egy változtatás megszakad, futtasd újra az _Update > Password_ lehetőséget. Megkérdezi azt a jelszót, amely most feloldja a meghajtót, befejezi a változtatást, és arra állítja a bejelentkezési jelszavadat.
- Egy másik titkosított meghajtó jelszavának megváltoztatásához futtasd terminálban az `omarchy drive password` parancsot.

## Jelszó nélküli sudo

Néha azt akarod, hogy a `sudo` ne kérdezzen tovább, leggyakrabban akkor, amikor egy AI agent hosszú rendszerfeladatot végez helyetted. A _Setup > Security > Passwordless Sudo_ megkérdezi, mennyi ideig engedélyezed a hozzáférést: **15 minutes**, **1 Hour**, **1 Day** vagy **Permanently**. Amíg a hozzáférés aktív, egy piros figyelmeztető ikon jelenik meg a felső sávban a többi jelző mellett. Kattints rá, vagy futtasd újra a parancsot a hozzáférés kikapcsolásához. Saját percszámot is megadhatsz (1 és 1440 között) az `omarchy sudo passwordless 30` paranccsal, vagy használd az `omarchy sudo passwordless permanent` parancsot.

Az időzített hozzáférés automatikusan lejár, azonnal azután is, hogy visszatérsz egy felfüggesztésből, amely átlépte a határidőt. A számítógép újraindítása idő előtt véget vet neki. A végleges hozzáférés túléli az újraindításokat, és addig marad bekapcsolva, amíg ki nem kapcsolod.

Egy Omarchy-frissítés idő előtt véget vethet az időzített hozzáférésnek. És ha a parancs hitelesítési vagy takarítási hibát jelez, oldd meg azt, mielőtt újra próbálkoznál: a hiba nem jelenti azt, hogy a jelszó nélküli hozzáférés ki van kapcsolva.

Lásd tisztán ezt az egyet: amíg be van kapcsolva, bármi, ami a te felhasználódként fut, bármit megtehet rootként anélkül, hogy rákérdezne. Ez az egész lényege, és ez az egész kockázata is.

## Jelszó nélküli bejelentkezés

Egyes gépeknek úgy kell elindulniuk, hogy senki sincs ott, aki beírná a lemezjelszót: egy távoli gépnek, egy otthoni szervernek, vagy egy olyannak, amelyet átadtál egy agentnek. A _Setup > Security > Passwordless Login_ egy kulcsot helyez a boot image-be, amely feloldja a lemezt, így a gép egyenesen az asztalodra bootol, a **Next boot**, a **Next 3 boots** vagy az **Always** lehetőség szerint. Az alvásból való felébredéskor sem kéri többé a jelszavadat. Futtasd újra a kikapcsolásához, ami eltávolítja a kulcsot a lemezről.

Amíg be van kapcsolva, a titkosítás már nem védi a gépet az ellen, aki elviszi: a kulcs vele utazik. Csak addig tartsd bekapcsolva, ameddig szükséged van rá. (Az ilyen gépek felügyelet nélküli telepítéséhez lásd a [felügyelet nélküli telepítések](06-unattended-installs.md) részt.)

## SSH agent

Ha az SSH-kulcsodnak van passphrase-e, minden alkalommal megkérdezi, amikor `ssh`-zol vagy `git push`-olsz. Egy SSH agent megtartja neked a feloldott kulcsot, így csak egyszer írod be a passphrase-t. Az Omarchy alapból nem futtat egyet, de egy lépésben bekapcsolható:

1. Válaszd az Omarchy menüben a _Setup > Security > SSH Agent_ lehetőséget.
2. Jelentkezz ki és vissza, hogy minden app tudjon róla.

Amikor először használsz egy passphrase-szel ellátott kulcsot, egy párbeszédablak megkérdezi azt, azzal a lehetőséggel, hogy megjegyzed a keyringedben, így nem kérdezi újra.

A kikapcsolásához válaszd a _Remove > Services > SSH Agent_ lehetőséget, és jelentkezz ki és vissza.

Ha 1Passwordöt használsz az SSH-kulcsaidhoz, erre nincs szükséged. A 1Passwordnek saját agentje van.

## A tűzfal

A tűzfal alapértelmezés szerint be van kapcsolva, és minden bejövő forgalmat blokkol, néhány kivétellel:

| Beengedve | Miért |
| --- | --- |
| 53317-es port | [LocalSend](https://localsend.org/) fájlmegosztás |
| Multicast DNS (5353-as port) | Lehetővé teszi, hogy a nyomtatók és más eszközök a hálózatodon megtalálják egymást. A számítógéped nevét is bejelenti ott. |
| Ping, DHCP és UPnP-felderítés | Az UFW szokásos engedélyei, beleértve a cím lekérését a routeredtől |
| DNS-lekérdezések Docker-konténerekből | Csak a Docker bridge címén (172.17.0.1) fogadva, a számítógép saját feloldójánál, azokból a privát címtartományokból, amelyeket a Docker a konténereinek ad |

Két további dolog is le van zárva, amelyekről azt várhatnád, hogy nyitva vannak:

- **Az SSH ki van kapcsolva**, amíg be nem kapcsolod a _Setup > Security > SSHD_ segítségével, amely engedélyezi az SSH-kulcsodat, kikapcsolja a jelszavas bejelentkezéseket, és csak ezután nyitja meg a 22-es portot (sebességkorlátozással a brute force ellen).
- **A Docker nem tud véletlenül portokat nyitni a világ felé.** Az Omarchy a [ufw-docker](https://github.com/chaifeng/ufw-docker) beállítást használja, hogy a konténereid ne legyenek kitéve.

## Honnan származnak a szoftvereid

Alapértelmezés szerint az Omarchy csak az Arch saját core/extra/multilib tárolóiból (ARM gépeken az Arch Linux ARM tárolóiból) és a saját Omarchy Package Repository tárolójából származó csomagokra támaszkodik. Telepíthetsz szoftvert az AUR-ból, de az alaptelepítés nem teszi. Csak néhány opcionális telepítés, például a harmadik féltől származó böngészők, húz az AUR-ból.

Az Omarchy terjesztési infrastruktúrája (az ISO-k, az Omarchy-csomagok, az Arch-tükör) a Cloudflare CDN-jén fut, annak DDoS-védelme mögött, ami elérhetően tartja. Minden alá van írva, lásd az [aláírókulcsokat](#signing-keys).

## Egy már használt gép továbbadása

Ha átadod a gépedet valaki másnak, nem kell újratelepítened. Futtasd az Omarchy menüben a _Remove > Factory Reset_ lehetőséget, írd be a `reset` szót a megerősítéshez, add meg a meghajtótitkosítási jelszavadat, ha kéri, és indítsd újra.

Ez töröl minden felhasználói fiókot és mindent a `/home` alatt, eldob minden csomagot és rendszerváltoztatást, amelyet a telepítés óta végeztél, és törli a gép identitását: hálózati kapcsolatokat, hostkulcsokat, mindent. Ami visszajön, az az első bootkori telepítővarázsló, készen arra, hogy az új tulajdonosa megadja a saját nevét és egy jelszót, amely fel is oldja a meghajtót, ha az titkosított.

Három dolgot tudj előtte:

- Úgy működik, hogy visszaállítja azt az alap [snapshot](48-system-snapshots.md)-ot, amelyet a telepítő készít, így csak az Omarchy ISO-ról telepített gépeken érhető el.
- A gyári visszaállítás nem biztonságos törlés. Titkosítatlan meghajtón törli a fájljaidat, titkosítotton pedig megváltoztatja a jelszót anélkül, hogy újra titkosítaná, ami ott volt. Ha az adatok érzékenyek voltak, használd a meghajtó gyártójának biztonságos törlési eljárását, mielőtt újratelepíted és átadod a gépet.
- Ha bekapcsoltad a Secure Bootot, [kapcsold ki](#turn-off-secure-boot) a visszaállítás előtt. Az a gép, amelyet a Secure Boot kedvéért systemd-bootra állítottak át, visszatér az eredeti bootloaderéhez, így a következő tulajdonosa az elejétől állítja be a Secure Bootot.

## Aláírókulcsok

Minden Omarchy ISO és csomag alá van írva, így ellenőrizheted, hogy amit letöltöttél, az az, amit az Omarchy közzétett. Minden ISO-aláíráshoz és Omarchy-tárolócsomaghoz tartozó nyilvános kulcs a `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ellenőrzés az openpgp.org oldalon](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Az `omarchy/omarchy-keyring` csomag is tartalmazza, és ezen keresztül jut el hozzád minden jövőbeli kulcsváltás.

Bármely ISO-kiadás aláírását megtalálod, ha `.sig`-et teszel az URL-je végére, például `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vagy `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. A kínai kiadás ISO-i helyette `omarchy-cn` előtaggal kezdődnek, például `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

A Secure Boot arra készteti a számítógépedet, hogy ellenőrizze, a bootloader (az a kis program, amely elindítja az Omarchyt) és a kernel alá van-e írva, mielőtt elindítaná őket, így semmi manipulált dolog nem töltődhet be bootkor. A mindennapi használathoz nincs rá szükséged, de egyes játékoknak igen, például a [Fortnite](23-gaming.md#fortnite) játéknak.

A legtöbb Intel és AMD PC-n működik. Nem érhető el ARM gépeken (RTX Spark laptopok, a DGX Spark, Snapdragon laptopok, a Raspberry Pi), Maceken, a Steam Decken vagy a HP ZBook Ultra G3a 16-on. A ZBooknak olyan alvási kerülőmegoldásra van szüksége, amely ütközik a Secure Boottal.

A legegyszerűbb beállítási mód az Omarchy menüben (`Super + Space`) a _Setup > Security > Secure Boot_, amely végigvezet az alábbiakon, és minden újraindítás után újra megnyílik. Ha az a menüpont nincs ott, a Secure Boot nem érhető el ezen a telepítésen. Az alábbi lépések ugyanazt jelentik kézzel elvégezve.

Több lépés az UEFI-beállításaidban történik, azon a firmware-beállító képernyőn, amelyet régen BIOS-nak hívtak. A `systemctl reboot --firmware-setup` egyenesen oda indít újra.

### Mielőtt elkezdenéd

Tudd, miről mondasz le:

- A hibernálás nem működik, amíg a Secure Boot be van kapcsolva.
- Egyes régebbi snapshotok nem állíthatók vissza.

Ezután ellenőrizd mindegyiket:

- **Windows BitLockerrel?** [Függeszd fel a BitLockert](#windows-and-bitlocker), mielőtt bármit megváltoztatnál az UEFI-beállításaidban.
- **Naprakész?** Futtasd az `omarchy update` parancsot, és indítsd újra, ha kéri.
- **TPM 2.0 és IOMMU bekapcsolva?** Az UEFI-beállításaidban kapcsold be a **TPM 2.0**-t, a számítógépedben lévő biztonsági chipet (gyakran Intel PTT vagy AMD fTPM néven), és az **IOMMU**-t, amely elkeríti, mit érhetnek el az eszközök a memóriában (Intel VT-d vagy AMD-Vi).
- **Tudod törölni a Secure Boot kulcsokat?** Az UEFI-beállításaidnak engedniük kell. Egyes laptopok, például sok Razer Blade, nem engedik, és még nem tudják használni a Secure Bootot.
- **Melyik bootloader?** Futtasd az `omarchy boot backend` parancsot. Ha azt mondja, `limine`, a menüt kell használnod az alábbi lépések helyett, mert az először átállítja a számítógépedet systemd-bootra, arra a bootloaderre, amelyre a Secure Bootnak szüksége van. Ez két újraindítást igényel, és nem vonható vissza. Az átállás törli a régebbi snapshotjaidat, és a Windows lekerülhet a bootmenüről, ezért kezdés előtt győződj meg róla, hogy a számítógéped saját bootmenüje el tudja indítani a Windowst.

### A Secure Boot bekapcsolása

1. Ellenőrizd, készen áll-e a számítógéped.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ha semmit sem ír ki, készen állsz. Ha problémát jelez, javítsd ki (lásd a [Hibaelhárítás](#troubleshooting) részt), és futtasd újra az ellenőrzést.

2. Ha már beállítottad az Omarchy Secure Bootot és megtartottad a kulcsait, vagy `sbctl`-lel kezeled a kulcsaidat, ugorj a 3. lépésre. Ha más egyéni Secure Boot kulcsokra támaszkodsz, állj meg itt, és egyeztess azzal, aki azokat a kulcsokat kezeli. A törlésük megakadályozhatja egy másik operációs rendszer bootolását. Egyébként indíts újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, törölj minden Secure Boot kulcsot az alábbi táblázat szerint, majd ments és lépj ki.

3. Vissza az Omarchyban kapcsold be a Secure Bootot, és indíts újra:

   ```bash
   sudo omarchy boot secure enable
   ```

4. A legtöbb számítógép ezután magától bekapcsolja a Secure Bootot. Ha a tiéd nem, kapcsold be az UEFI-beállításaidban. ASUS alaplapokon állítsd az **OS Type** beállítást is **Windows UEFI Mode** értékre.

5. Ellenőrizd, hogy működik. Minden sornak azt kell mondania: `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ha felfüggesztetted a BitLockert, bootolj Windowsba, és [kapcsold vissza](#windows-and-bitlocker).

### A Secure Boot kulcsok törlése

Válaszd azt a lehetőséget, amely **minden** kulcsot töröl. Ne válaszd a **Restore Factory Keys**, a **Reset All Keys** vagy a **Reset BIOS Defaults** lehetőséget. A menünevek modellenként eltérnek, ezért nézd meg a számítógéped kézikönyvét, ha nem találod.

| Márka | Hol találod |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: kapcsold be a **Custom Mode** módot, majd válaszd a **Delete All Keys** lehetőséget. Hagyd bekapcsolva a Custom Mode módot. Ha ezután egy grafikus kártyás asztali gépen fekete marad a képernyő indításkor, dugd a monitort inkább az alaplapba. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Egyes modelleken a **Reset to Setup Mode** nem törli mindet. |
| **ASUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, kapcsold ki a **Provision Factory Default Keys** beállítást, majd _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd _Key Management > Reset to Setup Mode_. Válaszolj nemmel, ha felajánlja a **Reset without saving** lehetőséget. |
| **ASRock** | _Security > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_: **Clear All Secure Boot Keys**, majd erősítsd meg újraindításkor. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Hagyd bekapcsolva az **Enforce Secure Boot** beállítást. |

### Windows és BitLocker

A BitLocker a Windows lemeztitkosítása, és kérheti a helyreállítási kulcsát, amikor a bootbeállítás megváltozik. Tehát ha Windowst is használsz BitLockerrel, függeszd fel, amíg beállítod a Secure Bootot. (Itt elég felfüggeszteni. Az Omarchy Windows mellé telepítése más: ahhoz a BitLockert [teljesen ki kell kapcsolni](04-dual-boot-install.md#bitlocker).)

Először mentsd el a 48 számjegyű helyreállítási kulcsodat valahová, nem erre a számítógépre. Ezután, mielőtt bármilyen UEFI-beállítást megváltoztatnál, nyiss meg egy terminált rendszergazdaként Windowsban, és futtasd:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Amikor készen állsz a BitLocker visszakapcsolására, indítsd a Windowst a számítógéped saját bootmenüjéből, és futtasd ezt egy rendszergazdai terminálban.

```powershell
manage-bde -protectors -enable C:
```

### A Secure Boot kikapcsolása

1. Ha Windowst használsz BitLockerrel, először [függeszd fel](#windows-and-bitlocker).
2. Indíts újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** beállítást **Disabled** értékre.
3. Vissza az Omarchyban futtasd:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ha felfüggesztetted a BitLockert, bootolj Windowsba, és [kapcsold vissza](#windows-and-bitlocker).

### Hibaelhárítás

| Probléma | Megoldás |
|---|---|
| Az ellenőrzés DKMS-modulokat említ | A DKMS-modulok olyan driverek, amelyeket a számítógéped maga épített, és a Secure Boot nem tudja betölteni őket. Távolítsd el az általa megnevezett `-dkms` csomagot és annak megmaradt mappáját a `/var/lib/dkms` alatt, vagy cseréld le az Omarchy aláírt változatára, például a `linux-omarchy-nvidia-open` csomagra a `nvidia-open-dkms` helyett. Xbox-kontrollerekhez futtasd az `omarchy install gaming xbox-controllers` parancsot. Az aláírt driverekhez a `linux-omarchy`-nak kell lennie az egyetlen kernelednek, és nem szabad visszatartani a frissítésektől. |
| Hiányzik a TPM 2.0 | Kapcsold be a **TPM 2.0**-t (Intel PTT vagy AMD fTPM) az UEFI-beállításaidban. Ha van PCR bank beállítás, válaszd a **SHA-256** lehetőséget. |
| Az IOMMU nem érhető el | Kapcsold be az **Intel VT-d** vagy az **AMD-Vi** beállítást az UEFI-beállításaidban. |
| `iommu.passthrough=0 missing or overridden` | Futtasd a `sudo omarchy boot rebuild` parancsot, és indíts újra. |
| `immutable` kulcshiba a regisztráció során | Lehet, hogy a firmware-ed csak egy kulcsot törölt. Ha új kulcsokkal állítod be, azt a lehetőséget használd, amely **minden** Secure Boot kulcsot töröl. |
| `SecureBoot=0` újraindítás után | Kapcsold be a **Secure Boot** beállítást az UEFI-beállításaidban. ASUS alaplapokon állítsd az **OS Type** beállítást is **Windows UEFI Mode** értékre. |
| `extra signature` hiba | Egy másik eszköz, például a `sbctl sign`, újra aláírta az Omarchy bootfájljait. Futtasd a `sudo omarchy boot secure status` parancsot, és használd a `sudo sbctl remove-file <path>` parancsot minden olyan útvonalhoz, amely a `sbctl tracking` sorban szerepel. Ha a hiba a kernelt nevezi meg, telepítsd újra a `sudo pacman -S linux-omarchy` paranccsal. Ha a loadert nevezi meg, futtasd a `sudo pacman -S systemd-boot-omarchy-signed` parancsot. Ezután futtasd a `sudo omarchy boot rebuild` parancsot. Ne használd a `sbctl sign` parancsot az Omarchy fájljain. |
| A gyári visszaállítás vagy a snapshot-visszaállítás nem hajlandó futni | Először [kapcsold ki a Secure Bootot](#turn-off-secure-boot). |
