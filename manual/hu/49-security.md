# Biztonság

Az Omarchy rendkívül komolyan veszi a biztonságot. Ez egy olyan operációs rendszernek készült, amelyet _Valódi Munkára_ használhatsz a _Valódi Világban_, ahol egy elveszett laptop nem vezethet biztonsági vészhelyzethez. Alapból, anélkül, hogy bármit be kellene állítanod:

- **A jelenlegi Omarchy ISO titkosítja a rendszeredet és a fájljaidat.** A LUKS-ot, a szabványos Linux-lemeztitkosítást használja. A lemezjelszavad védi a fájljaidat, ha a számítógéped elveszik vagy ellopják. A régebbi telepítések titkosítás nélkül készülhettek.
- **A tűzfal be van kapcsolva.** Minden bejövő forgalom blokkolva van, kivéve azt a keveset, amire egy otthoni hálózatnak szüksége van. Lásd [a tűzfalat](#the-firewall).
- **A biztonsági javítások gyorsan megérkeznek.** Az Arch, az a disztribúció, amelyre az Omarchy épül, gördülő disztribúció, így bármely sebezhetőség javítása elérhető, amint becsomagolták. Futtasd az `omarchy update` parancsot, és már meg is van.
- **A szoftvered rövid forráslistáról származik.** Lásd [honnan származik a szoftvered](#where-your-software-comes-from).

A fejezet többi része arról szól, mit változtathatsz meg: a jelszavaidat, hogy mikor kéri őket a gép, hogyan adhatsz tovább egy gépet, és a Secure Bootról. Az ujjlenyomatos és FIDO2 bejelentkezésről lásd a [hardveres hitelesítést](38-hardware-authentication.md).

## A jelszavak megváltoztatása

Egy titkosított telepítésnek két jelszava van: az egyik feloldja a meghajtót indításkor, a másik a bejelentkezéshez és a `sudo` használatához kell. A telepítő ugyanazt állítja be mindkettőnek, és az Omarchy menü _Frissítés > Jelszó_ pontja (`Super + Space`) mindkettőt együtt változtatja meg, így ugyanazok maradnak. Rákérdez a jelenlegi meghajtójelszóra, majd az újra, megváltoztatja a meghajtóét, majd ahhoz igazítja a bejelentkezési jelszavadat.

- Titkosítás nélküli gépen csak a bejelentkezési jelszavadat változtatja meg.
- Ha egy módosítás megszakad, futtasd újra a _Frissítés > Jelszó_ pontot. Rákérdez arra a jelszóra, amely jelenleg feloldja a meghajtót, befejezi a módosítást, és arra állítja a bejelentkezési jelszavadat.
- Egy másik titkosított meghajtó jelszavának megváltoztatásához futtasd az `omarchy drive password` parancsot egy terminálban.

## Jelszó nélküli sudo

Néha azt akarod, hogy a `sudo` ne kérdezzen tovább, leggyakrabban akkor, amikor egy AI-ügynök hosszú rendszeres munkát végez helyetted. A _Beállítás > Biztonság > Jelszó nélküli sudo_ megkérdezi, mennyi ideig engedélyezed a hozzáférést: **15 perc**, **1 óra**, **1 nap** vagy **Tartósan**. Amíg a hozzáférés aktív, egy piros figyelmeztető ikon jelenik meg a felső sávban a többi jelző mellett. Kattints rá, vagy futtasd újra a parancsot a hozzáférés kikapcsolásához. Saját percszámot is megadhatsz (1 és 1440 között) az `omarchy security passwordless sudo 30` paranccsal, vagy használd az `omarchy security passwordless sudo permanent` parancsot.

Az időzített hozzáférés automatikusan lejár, azonnal azután is, hogy visszatérsz egy felfüggesztésből, amely átlépte a határidőt. A számítógép újraindítása hamarabb véget vet neki. A tartós hozzáférés túléli az újraindításokat, és addig marad engedélyezve, amíg ki nem kapcsolod.

Egy Omarchy-frissítés hamarabb véget vethet az időzített hozzáférésnek. És ha a parancs hitelesítési vagy takarítási hibát jelez, oldd meg, mielőtt újra próbálkoznál: a hiba nem jelenti azt, hogy a jelszó nélküli hozzáférés ki van kapcsolva.

Lásd tisztán ezt: amíg be van kapcsolva, bármi, ami a felhasználódként fut, bármit megtehet rootként anélkül, hogy rákérdezne. Pontosan ez a lényege, és pontosan ez a kockázata is.

## Jelszó nélküli bejelentkezés

Egyes gépeknek úgy kell elindulniuk, hogy senki sincs ott, aki beírná a lemezjelszót: egy távoli gépnek, egy otthoni szervernek, vagy egy olyannak, amelyet átadtál egy ügynöknek. A _Beállítás > Biztonság > Jelszó nélküli bejelentkezés_ egy, a lemezt feloldó kulcsot tesz a rendszerindító képbe, így a gép egyenesen az asztalodra indul, a **Következő indításra**, a **Következő 3 indításra** vagy **Mindig**. Az alvásból való felébredéskor sem kér többé jelszót. Futtasd újra a kikapcsolásához, ami eltávolítja a kulcsot a lemezről.

Amíg be van kapcsolva, a titkosítás már nem védi a gépet az ellen, aki elviszi: a kulcs vele utazik. Csak addig kapcsold be, ameddig szükséged van rá. (Az ilyen gépek felügyelet nélküli telepítéséről lásd a [felügyelet nélküli telepítéseket](06-unattended-installs.md).)

## SSH agent

Ha az SSH-kulcsodnak van jelmondata, minden alkalommal rákérdez, amikor `ssh`-zol vagy `git push`-olsz. Egy SSH agent eltárolja neked a feloldott kulcsot, így a jelmondatot csak egyszer írod be. Az Omarchy alapból nem futtat egyet, de egy lépésben bekapcsolható:

1. Válaszd a _Beállítás > Biztonság > SSH Agent_ pontot az Omarchy menüben.
2. Jelentkezz ki, majd vissza, hogy minden alkalmazás tudjon róla.

Amikor először használsz egy jelmondattal védett kulcsot, egy párbeszédablak rákérdez, azzal a lehetőséggel, hogy megjegyzed a kulcstartódban, így nem kérdezi újra.

A kikapcsolásához válaszd az _Eltávolítás > Szolgáltatások > SSH Agent_ pontot, majd jelentkezz ki és vissza.

Ha az SSH-kulcsaidhoz 1Passwordöt használsz, erre nincs szükséged. A 1Passwordnek saját agentje van.

## A tűzfal

A tűzfal alapból be van kapcsolva, és minden bejövő forgalmat blokkol, néhány kivétellel:

| Engedélyezett befelé | Miért |
| --- | --- |
| 53317-es port | [LocalSend](https://localsend.org/) fájlmegosztás |
| Multicast DNS (5353-as port) | Lehetővé teszi, hogy a nyomtatók és más eszközök a hálózatodon megtalálják egymást. A számítógéped nevét is bejelenti ott. |
| Ping, DHCP és UPnP-felderítés | A UFW szabványos engedélyei, beleértve a cím lekérését a routeredtől |
| DNS-lekérdezések Docker-konténerekből | Csak a Docker bridge címén (172.17.0.1) elfogadva, a számítógép saját feloldójánál, azokból a privát címtartományokból, amelyeket a Docker a konténereinek ad |

Két további dolog is le van zárva, amelyekről azt várhatnád, hogy nyitva vannak:

- **Az SSH ki van kapcsolva**, amíg be nem kapcsolod a _Beállítás > Biztonság > SSHD_ ponton keresztül, amely engedélyezi az SSH-kulcsodat, kikapcsolja a jelszavas bejelentkezéseket, és csak ezután nyitja meg a 22-es portot (sebességkorlátozással a brute force ellen).
- **A Docker nem nyithat véletlenül portokat a világ felé.** Az Omarchy a [ufw-docker](https://github.com/chaifeng/ufw-docker) beállítást használja, hogy a konténereid ne legyenek kitéve.

## Honnan származik a szoftvered

Alapból az Omarchy csak az Arch saját core/extra/multilib tárolóiból származó csomagokra támaszkodik (ARM gépeken az Arch Linux ARM tárolóira), valamint a saját Omarchy Package Repositoryjára. Telepíthetsz szoftvert az AUR-ból, de az alaptelepítés nem teszi. Csak néhány opcionális telepítés, például a harmadik féltől származó böngészők, húz az AUR-ból.

Az Omarchy terjesztési infrastruktúrája (az ISO-k, az Omarchy-csomagok, az Arch-tükör) a Cloudflare CDN-jén fut, annak DDoS-védelme mögött, ami elérhetően tartja. Minden alá van írva, lásd az [aláírókulcsokat](#signing-keys).

## Egy már használt gép továbbadása

Ha átadod a gépedet valaki másnak, nem kell újratelepítened. Futtasd az _Eltávolítás > Gyári visszaállítás_ pontot az Omarchy menüben, írd be a `reset` szót a megerősítéshez, add meg a meghajtótitkosítási jelszavadat, ha kéri, majd indítsd újra.

Ez töröl minden felhasználói fiókot és mindent a `/home` könyvtárban, eldob minden csomagot és rendszermódosítást, amelyet a telepítés óta végeztél, és törli a gép identitását: hálózati kapcsolatokat, hostkulcsokat, mindent. Ami visszatér, az az első indításkor megjelenő telepítővarázsló, készen arra, hogy új tulajdonosa megadja a saját nevét és egy jelszót, amely akkor is feloldja a meghajtót, ha az titkosított.

Három dolgot tudj meg előtte:

- Úgy működik, hogy visszaállítja a telepítő által készített alap [pillanatképet](48-system-snapshots.md), így csak az Omarchy ISO-ról telepített gépeken érhető el.
- A gyári visszaállítás nem biztonságos törlés. Titkosítatlan meghajtón törli a fájljaidat, titkosítotton pedig megváltoztatja a jelszót anélkül, hogy újratitkosítaná, ami ott volt. Ha az adatok érzékenyek voltak, használd a meghajtó gyártójának biztonságos törlési eljárását, mielőtt újratelepíted és átadod a gépet.
- Ha bekapcsoltad a Secure Bootot, a visszaállítás előtt [kapcsold ki](#turn-off-secure-boot). Egy olyan gép, amelyet a Secure Boot miatt systemd-bootra állítottak át, visszatér az eredeti rendszerbetöltőjéhez, így következő tulajdonosa az elejétől állítja be a Secure Bootot.

## Aláírókulcsok

Minden Omarchy ISO és csomag alá van írva, így ellenőrizheted, hogy amit letöltöttél, az az, amit az Omarchy közzétett. Az összes ISO-aláírás és Omarchy-tárolócsomag nyilvános kulcsa a `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ellenőrzés az openpgp.org oldalon](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Az `omarchy/omarchy-keyring` csomag is tartalmazza, és így jut el hozzád minden jövőbeli kulcsváltozás.

Bármely ISO-kiadás aláírását megtalálod, ha `.sig` kiterjesztést adsz az URL-jéhez, például `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vagy `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. A kínai kiadás ISO-i ehelyett `omarchy-cn` előtaggal kezdődnek, például `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

A Secure Boot arra készteti a számítógépedet, hogy ellenőrizze, a rendszerbetöltő (az a kis program, amely elindítja az Omarchyt) és a kernel alá van-e írva, mielőtt elindítja őket, így semmi manipulált dolog nem töltődhet be indításkor. A mindennapi használathoz nincs rá szükséged, de egyes játékoknak igen, például a [Fortnite](23-gaming.md#fortnite) játéknak.

A legtöbb Intel és AMD PC-n működik, valamint UEFI ARM64 gépeken TPM 2.0-val, ARM SMMU-val és az aláírt ARM64 kernellel (`linux-omarchy-efi-signed`, például a támogatott Snapdragon laptopokon). Nem érhető el Mac gépeken, a Raspberry Pi-n, a Steam Decken, a HP ZBook Ultra G3a 16-on, vagy TPM 2.0 vagy UEFI Secure Boot kulcskezelés nélküli ARM gépeken. A ZBook egy alvási kerülőmegoldást igényel, amely ütközik a Secure Boottal.

A legegyszerűbb beállítási mód az Omarchy menü _Beállítás > Biztonság > Secure Boot_ pontja (`Super + Space`), amely végigvezet az alábbiakon, és minden újraindítás után újra megnyílik. Ha ez a menüpont nincs ott, a Secure Boot nem érhető el ezen a telepítésen. Az alábbi lépések ugyanezt teszik kézzel.

Több lépés az UEFI-beállításaidban történik, azon a firmware-beállító képernyőn, amelyet régen BIOS-nak hívtak. A `systemctl reboot --firmware-setup` egyenesen oda indít újra.

### Mielőtt elkezdenéd

Tudd, miről mondasz le:

- A hibernálás nem működik, amíg a Secure Boot be van kapcsolva.
- Egyes régebbi pillanatképek nem állíthatók vissza.

Ezután ellenőrizd mindegyiket:

- **Windows BitLockerrel?** [Függeszd fel a BitLockert](#windows-and-bitlocker), mielőtt bármit megváltoztatnál az UEFI-beállításaidban.
- **Naprakész?** Futtasd az `omarchy update` parancsot, és indíts újra, ha kéri.
- **TPM 2.0 és IOMMU bekapcsolva?** Az UEFI-beállításaidban kapcsold be a **TPM 2.0**-t, a számítógépedben lévő biztonsági chipet (gyakran Intel PTT vagy AMD fTPM néven), és az **IOMMU**-t, amely elkeríti, hogy az eszközök mihez férhetnek hozzá a memóriában (Intel VT-d vagy AMD-Vi).
- **Törölheted a Secure Boot kulcsokat?** Az UEFI-beállításaidnak engedniük kell. Egyes laptopok, mint sok Razer Blade, nem engedik, és még nem tudják használni a Secure Bootot.
- **Melyik rendszerbetöltő?** Futtasd az `omarchy boot backend` parancsot. Ha azt írja, `limine`, a menüt kell használnod az alábbi lépések helyett, mert először átállítja a számítógépedet systemd-bootra, arra a rendszerbetöltőre, amelyre a Secure Bootnak szüksége van. Ez két újraindítást igényel, és nem vonható vissza. Az átállás törli a régebbi pillanatképeidet, és a Windows lekerülhet a boot menüről, ezért kezdés előtt győződj meg róla, hogy a számítógéped saját boot menüje el tudja indítani a Windowst.

### A Secure Boot bekapcsolása

1. Ellenőrizd, készen áll-e a számítógéped.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ha semmit sem ír ki, készen állsz. Ha problémát jelez, javítsd ki (lásd a [Hibaelhárítást](#troubleshooting)), és futtasd újra az ellenőrzést.

2. Ha már beállítottad az Omarchy Secure Bootot és megőrizted a kulcsait, vagy `sbctl`-lel kezeled a kulcsaidat, ugorj a 3. lépésre. Ha más egyedi Secure Boot kulcsokra támaszkodsz, állj meg itt, és egyeztess azzal, aki azokat a kulcsokat kezeli. A törlésük megakadályozhatja egy másik operációs rendszer indulását. Egyébként indíts újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, törölj minden Secure Boot kulcsot az alábbi táblázat szerint, majd ments és lépj ki.

3. Vissza az Omarchyban írasd be a Secure Boot kulcsokat:

   ```bash
   sudo omarchy boot secure enable
   ```

   A Snapdragon X2 HP OmniBook Ultra 14-en indíts újra egyenesen az UEFI-beállításokba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** opciót **Enabled** értékre, mielőtt elindítod az Omarchyt. A **Clear All Secure Boot Keys** utáni első indításkor a HP firmware egyszer törölheti az újonnan beírt kulcsokat (akkor is, ha közvetlenül az UEFI-be lépsz be); ha az UEFI továbbra is azt mutatja, **Platform Key: Not Enrolled**, lépj ki mentés nélkül, írasd be még egyszer, majd engedélyezd a **Secure Boot** opciót az UEFI-ben. Más modelleken indíts újra normálisan.

4. A legtöbb számítógép ezután magától bekapcsolja a Secure Bootot. Ha a tiéd nem, kapcsold be az UEFI-beállításaidban. ASUS alaplapokon állítsd az **OS Type** opciót is **Windows UEFI Mode** értékre.

5. Ellenőrizd, hogy működik. Minden sornak azt kell írnia, `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ha felfüggesztetted a BitLockert, indítsd el a Windowst, és [kapcsold vissza](#windows-and-bitlocker).

### A Secure Boot kulcsok törlése

Azt az opciót válaszd, amely az **összes** kulcsot törli. Ne válaszd a **Restore Factory Keys**, **Reset All Keys** vagy **Reset BIOS Defaults** opciót. A menünevek modellenként eltérnek, ezért nézd meg a számítógéped kézikönyvét, ha nem találod.

| Márka | Hol találod |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: engedélyezd a **Custom Mode** módot, majd válaszd a **Delete All Keys** opciót. Hagyd bekapcsolva a Custom Mode módot. Ha ezután egy grafikus kártyával rendelkező asztali gépen indításkor fekete marad a képernyő, csatlakoztasd a monitort inkább az alaplaphoz. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Egyes modelleken a **Reset to Setup Mode** nem törli mindet. |
| **ASUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** opciót **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: állítsd a **Secure Boot Mode** opciót **Custom** értékre, kapcsold ki a **Provision Factory Default Keys** opciót, majd _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** opciót **Custom** értékre, majd _Key Management > Reset to Setup Mode_. Válaszolj nemmel, ha felajánlja a **Reset without saving** opciót. |
| **ASRock** | _Security > Secure Boot_: állítsd a **Secure Boot Mode** opciót **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (vagy OmniBookon a _Boot Options_): **Clear All Secure Boot Keys**, majd erősítsd meg újraindításkor. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Hagyd bekapcsolva az **Enforce Secure Boot** opciót. |

### Windows és BitLocker

A BitLocker a Windows lemeztitkosítása, és kérheti a helyreállítási kulcsát, amikor a rendszerindítási beállítás megváltozik. Tehát ha Windowst is használsz BitLockerrel, függeszd fel, amíg beállítod a Secure Bootot. (Itt a felfüggesztés elég. Az Omarchy Windows mellé telepítése más: ahhoz a BitLockert [teljesen ki kell kapcsolni](04-dual-boot-install.md#bitlocker).)

Először mentsd el a 48 számjegyű helyreállítási kulcsodat valahová, ami nem ezen a számítógépen van. Ezután, mielőtt bármilyen UEFI-beállítást megváltoztatnál, nyiss meg egy terminált rendszergazdaként a Windowsban, és futtasd:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Amikor készen állsz a BitLocker visszakapcsolására, indítsd el a Windowst a számítógéped saját boot menüjéből, és futtasd ezt egy rendszergazdai terminálban.

```powershell
manage-bde -protectors -enable C:
```

### A Secure Boot kikapcsolása

1. Ha Windowst használsz BitLockerrel, először [függeszd fel](#windows-and-bitlocker).
2. Indíts újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** opciót **Disabled** értékre.
3. Vissza az Omarchyban futtasd:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ha felfüggesztetted a BitLockert, indítsd el a Windowst, és [kapcsold vissza](#windows-and-bitlocker).

### Hibaelhárítás

| Probléma | Megoldás |
|---|---|
| Az ellenőrzés DKMS-modulokat említ | A DKMS-modulok olyan illesztőprogramok, amelyeket a számítógéped maga épített, és a Secure Boot nem tudja betölteni őket. Távolítsd el az általa megnevezett `-dkms` csomagot és a megmaradt mappáját a `/var/lib/dkms` könyvtárban, vagy cseréld le az Omarchy aláírt változatára, például az `nvidia-open-dkms` helyett a `linux-omarchy-nvidia-open` csomagot. Xbox kontrollerekhez futtasd az `omarchy install gaming xbox-controllers` parancsot. Az aláírt illesztőprogramokhoz a `linux-omarchy` kell, hogy legyen az egyetlen kerneled, és ne legyen visszatartva a frissítésektől. |
| Hiányzik a TPM 2.0 | Kapcsold be a **TPM 2.0**-t (Intel PTT vagy AMD fTPM) az UEFI-beállításaidban. Ha van PCR bank beállítás, válaszd a **SHA-256** opciót. |
| Az IOMMU nem érhető el | Kapcsold be az **Intel VT-d** vagy **AMD-Vi** opciót az UEFI-beállításaidban. |
| `iommu.passthrough=0 missing or overridden` | Futtasd a `sudo omarchy boot rebuild` parancsot, és indíts újra. |
| `immutable` kulcshiba a beírás során | Lehet, hogy a firmware-ed csak egy kulcsot törölt. Ha új kulcsokkal állítod be, azt az opciót használd, amely az **összes** Secure Boot kulcsot törli. |
| `SecureBoot=0` újraindítás után | Kapcsold be a **Secure Boot** opciót az UEFI-beállításaidban. ASUS alaplapokon állítsd az **OS Type** opciót is **Windows UEFI Mode** értékre. |
| `extra signature` hiba | Egy másik eszköz, például a `sbctl sign`, újra aláírta az Omarchy bootfájljait. Futtasd a `sudo omarchy boot secure status` parancsot, és használd a `sudo sbctl remove-file <path>` parancsot a `sbctl tracking` sorban felsorolt minden útvonalhoz. Ha a hiba a kernelt nevezi meg, telepítsd újra a `sudo pacman -S linux-omarchy` paranccsal. Ha a loadert nevezi meg, futtasd a `sudo pacman -S systemd-boot-omarchy-signed` parancsot. Ezután futtasd a `sudo omarchy boot rebuild` parancsot. Ne használd a `sbctl sign` parancsot az Omarchy fájljain. |
| A gyári visszaállítás vagy a pillanatkép-visszaállítás nem hajlandó futni | Először [kapcsold ki a Secure Bootot](#turn-off-secure-boot). |
