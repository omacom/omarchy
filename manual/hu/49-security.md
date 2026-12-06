# Biztonság

Az Omarchy rendkívül komolyan veszi a biztonságot. Ennek olyan operációs rendszernek kell lennie, amellyel _Valódi Munkát_ végezhetsz a _Valódi Világban_, ahol egy laptop elvesztése nem vezethet biztonsági vészhelyzethez. Alapból, anélkül, hogy bármit be kellene állítanod:

- **A jelenlegi Omarchy ISO titkosítja a rendszeredet és a fájljaidat.** LUKS-t használ, a szabványos Linux-lemeztitkosítást. A lemezjelszavad védi a fájljaidat, ha a számítógéped elveszik vagy ellopják. A régebbi telepítések előfordulhat, hogy titkosítás nélkül lettek beállítva.
- **A tűzfal be van kapcsolva.** Minden bejövő forgalom blokkolva van, kivéve azt a keveset, amire egy otthoni hálózatnak szüksége van. Lásd [a tűzfalat](#the-firewall).
- **A biztonsági javítások gyorsan érkeznek.** Az Arch, az a disztribúció, amelyre az Omarchy épül, gördülő disztribúció, így bármely sebezhetőség javítása elérhető, amint becsomagolták. Futtasd az `omarchy update` parancsot, és már meg is van.
- **A szoftvered forrásainak listája rövid.** Lásd [honnan származik a szoftvered](#where-your-software-comes-from).

A fejezet további része arról szól, min változtathatsz: a jelszavaidon, azon, mikor kéri őket a gép, hogyan adhatsz tovább egy gépet, valamint a Secure Bootról. Az ujjlenyomatos és FIDO2 bejelentkezéshez lásd a [hardveres hitelesítést](38-hardware-authentication.md).

## A jelszavaid megváltoztatása

Egy titkosított telepítésnek két jelszava van: az egyik rendszerindításkor oldja fel a meghajtót, a másik a bejelentkezéshez és a `sudo`-hoz való. A telepítő azonosra állítja őket, az Omarchy menüben (`Super + Space`) található _Update > Password_ pedig mindkettőt együtt változtatja meg, így azonosak maradnak. Elkéri a jelenlegi meghajtójelszót, majd az újat, megváltoztatja a meghajtóét, majd ahhoz igazítja a bejelentkezési jelszavadat.

- Meghajtótitkosítás nélküli gépen csak a bejelentkezési jelszavadat változtatja meg.
- Ha egy változtatás megszakad, futtasd újra az _Update > Password_ menüpontot. Elkéri azt a jelszót, amely most feloldja a meghajtót, befejezi a változtatást, és arra állítja a bejelentkezési jelszavadat.
- Egy másik titkosított meghajtó jelszavának megváltoztatásához futtasd terminálban az `omarchy drive password` parancsot.

## Jelszó nélküli sudo

Néha azt akarod, hogy a `sudo` ne kérdezősködjön tovább, leggyakrabban akkor, amikor egy AI-ügynök hosszú szakaszon át végez rendszerfeladatokat helyetted. A _Setup > Security > Passwordless Sudo_ megkérdezi, mennyi ideig engedélyezed a hozzáférést: **15 perc**, **1 óra**, **1 nap** vagy **Véglegesen**. Amíg a hozzáférés aktív, egy piros figyelmeztető ikon jelenik meg a felső sávban a többi jelző mellett. Kattints rá, vagy futtasd újra a parancsot a hozzáférés kikapcsolásához. Saját percsszámot is megadhatsz (1 és 1440 között) az `omarchy sudo passwordless 30` paranccsal, vagy használd az `omarchy sudo passwordless permanent` parancsot.

Az időzített hozzáférés automatikusan lejár, közvetlenül azután is, hogy visszatérsz egy olyan felfüggesztésből, amely átlépte a határidőt. A számítógép újraindítása idő előtt véget vet neki. A végleges hozzáférés túléli az újraindításokat, és engedélyezve marad, amíg ki nem kapcsolod.

Egy Omarchy-frissítés idő előtt véget vethet az időzített hozzáférésnek. Ha pedig a parancs engedélyezési vagy takarítási hibát jelent, oldd meg, mielőtt újra próbálkoznál: a hiba nem jelenti azt, hogy a jelszó nélküli hozzáférés ki van kapcsolva.

Lásd ezt tisztán: amíg be van kapcsolva, bármi, ami a felhasználód alatt fut, kérdezés nélkül bármit megtehet rootként. Ez az egész lényege, és ez az egész kockázata is.

## Jelszó nélküli bejelentkezés

Egyes gépeknek úgy kell elindulniuk, hogy nincs ott senki, aki beírná a lemezjelszót: egy távoli gépnek, egy otthoni szervernek, vagy egy olyannak, amelyet átadtál egy ügynöknek. A _Setup > Security > Passwordless Login_ egy, a lemezt feloldó kulcsot tesz a rendszerindító képbe, így a gép egyenesen az asztalodra indul, a **Következő rendszerindítás** alkalmával, a **Következő 3 rendszerindítás** alkalmával vagy **Mindig**. Az alvásból való felébredéskor sem kéri többé a jelszavadat. Futtasd újra a kikapcsolásához, ami eltávolítja a kulcsot a lemezről.

Amíg be van kapcsolva, a titkosítás többé nem védi a gépet attól, aki elveszi: a kulcs vele utazik. Csak addig tartsd bekapcsolva, ameddig szükséged van rá. (Az ilyen gépek kéz érintése nélküli telepítéséhez lásd a [felügyelet nélküli telepítéseket](06-unattended-installs.md).)

## SSH-ügynök

Ha az SSH-kulcsodnak van jelmondata, minden alkalommal elkéri, amikor `ssh`-zol vagy `git push`-olsz. Egy SSH-ügynök megtartja neked a feloldott kulcsot, így csak egyszer írod be a jelmondatot. Az Omarchy alapból nem futtat ilyet, de egyetlen lépéssel bekapcsolhatod:

1. Válaszd az Omarchy menüben a _Setup > Security > SSH Agent_ menüpontot.
2. Jelentkezz ki, majd vissza, hogy minden alkalmazás tudjon róla.

Amikor először használsz egy jelmondattal védett kulcsot, egy párbeszédablak elkéri azt, azzal a lehetőséggel, hogy megjegyezteted a kulcstartóddal, így nem kéri újra.

A kikapcsolásához válaszd a _Remove > Services > SSH Agent_ menüpontot, majd jelentkezz ki és vissza.

Ha 1Passwordöt használsz az SSH-kulcsaidhoz, erre nincs szükséged. A 1Passwordnek saját ügynöke van.

## A tűzfal

A tűzfal alapból be van kapcsolva, és minden bejövő forgalmat blokkol, néhány kivétellel:

| Befelé engedélyezett | Miért |
| --- | --- |
| Port 53317 | [LocalSend](https://localsend.org/) fájlmegosztás |
| Multicast DNS (port 5353) | Lehetővé teszi, hogy a hálózatodon lévő nyomtatók és más eszközök megtalálják egymást. A számítógéped nevét is bejelenti ott. |
| Ping, DHCP és UPnP-felderítés | Az UFW szabványos engedélyei, beleértve a cím lekérését a routeredtől |
| DNS-lekérdezések Docker-konténerekből | Csak a Docker bridge címén (172.17.0.1), a számítógép saját feloldójánál fogadja el, a Docker által a konténereinek adott privát címtartományokból |

Két további dolog is le van zárva, amelyekről azt várhatnád, hogy nyitva vannak:

- **Az SSH ki van kapcsolva**, amíg be nem kapcsolod a _Setup > Security > SSHD_ menüponton keresztül, amely engedélyezi az SSH-kulcsodat, kikapcsolja a jelszavas bejelentkezéseket, és csak ezután nyitja meg a 22-es portot (a nyers erővel történő próbálkozások ellen sebességkorlátozással).
- **A Docker nem nyithat véletlenül portokat a világ felé.** Az Omarchy a [ufw-docker](https://github.com/chaifeng/ufw-docker) beállítást használja, hogy a konténereid ne legyenek kitéve.

## Honnan származik a szoftvered

Alapból az Omarchy csak az Arch saját core/extra/multilib tárolóiból származó csomagokra támaszkodik (ARM gépeken az Arch Linux ARM tárolóira), valamint a saját Omarchy Package Repository tárolójára. Telepíthetsz szoftvert az AUR-ból, de az alapt telepítés nem teszi. Csak néhány opcionális telepítés, például a harmadik féltől származó böngészők, húz be csomagot az AUR-ból.

Az Omarchy terjesztési infrastruktúrája (az ISO-k, az Omarchy-csomagok, az Arch tükör) a Cloudflare CDN-jén fut, a DDoS-védelme mögött, ami elérhetően tartja. Minden alá van írva, lásd az [aláírókulcsokat](#signing-keys).

## Egy már használt gép továbbadása

Ha valaki másnak adod át a gépedet, nem kell újratelepítened. Futtasd az Omarchy menüben a _Remove > Factory Reset_ menüpontot, gépeld be a `reset` szót a megerősítéshez, ha kéri, add meg a meghajtótitkosítási jelszavadat, majd indítsd újra a gépet.

Ez minden felhasználói fiókot és a `/home` alatti mindent töröl, eldobja a telepítés óta hozzáadott összes csomagot és rendszerváltoztatást, és törli a gép identitását: a hálózati kapcsolatokat, a gazdagépkulcsokat, mindent. Ami ezután feljön, az az első rendszerindításkor megjelenő beállításvarázsló, készen arra, hogy az új tulajdonosa megadja a saját nevét és egy jelszót, amely egyben feloldja a meghajtót is, ha az titkosított.

Három dolgot tudj előre:

- Úgy működik, hogy visszaállítja a telepítő által készített alap [pillanatképet](48-system-snapshots.md), ezért csak az Omarchy ISO-ról telepített gépeken érhető el.
- A gyári visszaállítás nem biztonságos törlés. Titkosítatlan meghajtón törli a fájljaidat, titkosítotton pedig úgy változtatja meg a jelszót, hogy nem titkosítja újra azt, ami ott volt. Ha az adatok érzékenyek voltak, a gép továbbadása előtt újratelepítés előtt használd a meghajtó gyártójának biztonságos törlési eljárását.
- Ha bekapcsoltad a Secure Bootot, a visszaállítás előtt [kapcsold ki](#turn-off-secure-boot). Egy olyan gép, amelyet a Secure Boot érdekében systemd-bootra helyeztek át, visszatér az eredeti rendszerbetöltőjéhez, így a következő tulajdonosa az elejétől állítja be a Secure Bootot.

## Aláírókulcsok

Minden Omarchy ISO és csomag alá van írva, így ellenőrizheted, hogy amit letöltöttél, az az, amit az Omarchy közzétett. Az összes ISO-aláíráshoz és az Omarchy tároló csomagjaihoz tartozó nyilvános kulcs a `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ellenőrizd az openpgp.org oldalon](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Az `omarchy/omarchy-keyring` csomag szintén tartalmazza, és ezen keresztül jut el bármely jövőbeli kulcsváltás a gépedre.

Bármely ISO-kiadás aláírását megtalálod, ha a `.sig` kiterjesztést az URL-jéhez fűzöd, például `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vagy `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. A kínai kiadás ISO-i ehelyett `omarchy-cn` előtaggal kezdődnek, például `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

A Secure Boot arra készteti a számítógépedet, hogy ellenőrizze: a rendszerbetöltő (az a kis program, amely elindítja az Omarchyt) és a kernel alá van-e írva, mielőtt elindítaná őket, így semmi megbabrált dolog nem töltődhet be rendszerindításkor. A mindennapi használathoz nincs rá szükséged, de egyes játékoknak igen, például a [Fortnite](23-gaming.md#fortnite) játéknak.

A legtöbb Intel és AMD PC-n működik, valamint olyan UEFI ARM64 gépeken, amelyek TPM 2.0-val, ARM SMMU-val és az aláírt ARM64 kernellel rendelkeznek (`linux-omarchy-efi-signed`, például a támogatott Snapdragon laptopok). Nem érhető el Mac gépeken, Raspberry Pi-n, Steam Decken, HP ZBook Ultra G3a 16-on, sem TPM 2.0 vagy UEFI Secure Boot kulcskezelés nélküli ARM gépeken. A ZBook egy alvási kerülőmegoldást igényel, amely ütközik a Secure Boottal.

A legegyszerűbben az Omarchy menüben (`Super + Space`) található _Setup > Security > Secure Boot_ menüponttal állíthatod be, amely végigvezet az alábbiakon, és minden újraindítás után újra megnyílik. Ha ez a menüpont nincs ott, a Secure Boot nem érhető el ezen a telepítésen. Az alábbi lépések ugyanezt végzik el kézzel.

Több lépés az UEFI-beállításaidban történik, azon a firmware-beállító képernyőn, amelyet régen BIOS-nak hívtak. A `systemctl reboot --firmware-setup` egyenesen oda indít újra.

### Mielőtt elkezded

Tudd, miről mondasz le:

- A hibernálás nem működik, amíg a Secure Boot be van kapcsolva.
- Egyes régebbi pillanatképek nem állíthatók vissza.

Ezután ellenőrizd ezek mindegyikét:

- **Windows BitLockerrel?** Mielőtt bármit megváltoztatnál az UEFI-beállításaidban, [függesszd fel a BitLockert](#windows-and-bitlocker).
- **Naprakész vagy?** Futtasd az `omarchy update` parancsot, és indíts újra, ha kéri.
- **A TPM 2.0 és az IOMMU be van kapcsolva?** Az UEFI-beállításaidban kapcsold be a **TPM 2.0**-t, a számítógépedben lévő biztonsági chipet (gyakran Intel PTT vagy AMD fTPM néven szerepel), valamint az **IOMMU**-t, amely elkeríti, mit érhetnek el az eszközök a memóriában (Intel VT-d vagy AMD-Vi).
- **Törölni tudod a Secure Boot kulcsokat?** Az UEFI-beállításaidnak lehetővé kell tenniük. Egyes laptopok, például sok Razer Blade, nem teszik lehetővé, és egyelőre nem tudják használni a Secure Bootot.
- **Melyik rendszerbetöltő?** Futtasd az `omarchy boot backend` parancsot. Ha azt írja, hogy `limine`, a menüt kell használnod az alábbi lépések helyett, mert az először systemd-bootra helyezi át a számítógépedet, arra a rendszerbetöltőre, amelyre a Secure Bootnak szüksége van. Ez két újraindítást igényel, és nem vonható vissza. Az áthelyezés törli a régebbi pillanatképeidet, és a Windows is lekerülhet a rendszerindító menüből, ezért kezdés előtt győződj meg róla, hogy a számítógéped saját rendszerindító menüje el tudja indítani a Windowst.

### A Secure Boot bekapcsolása

1. Ellenőrizd, készen áll-e a számítógéped.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ha semmit sem ír ki, készen állsz. Ha problémát jelent, javítsd ki (lásd a [Hibaelhárítást](#troubleshooting)), és futtasd újra az ellenőrzést.

2. Ha már beállítottad az Omarchy Secure Bootot és megtartottad a kulcsait, vagy `sbctl` segítségével kezeled a kulcsaidat, ugorj a 3. lépésre. Ha más egyedi Secure Boot kulcsokra támaszkodsz, állj meg itt, és egyeztess azzal, aki azokat a kulcsokat kezeli. A törlésük megakadályozhatja, hogy egy másik operációs rendszer elinduljon. Egyébként indíts újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, töröld az összes Secure Boot kulcsot az alábbi táblázat szerint, majd ments és lépj ki.

3. Visszatérve az Omarchyba, regisztráld a Secure Boot kulcsokat:

   ```bash
   sudo omarchy boot secure enable
   ```

   A Snapdragon X2 HP OmniBook Ultra 14 esetében indíts egyenesen újra az UEFI-beállításokba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** értékét **Enabled** értékre, mielőtt elindítanád az Omarchyt. A **Clear All Secure Boot Keys** utáni első rendszerindításkor a HP firmware egyszer még törölheti az újonnan regisztrált kulcsokat (akkor is, ha közvetlenül az UEFI-be lépsz be); ha az UEFI továbbra is azt mutatja, hogy **Platform Key: Not Enrolled**, lépj ki mentés nélkül, regisztrálj még egyszer, majd engedélyezd a **Secure Boot** funkciót az UEFI-ben. Más modelleken indíts újra a szokásos módon.

4. A legtöbb számítógép ezután magától bekapcsolja a Secure Bootot. Ha a tied nem teszi, kapcsold be az UEFI-beállításaidban. ASUS alaplapokon az **OS Type** értékét is állítsd **Windows UEFI Mode** értékre.

5. Ellenőrizd, hogy működik. Minden sornak `PASS` értéket kell írnia:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ha felfüggesztetted a BitLockert, indulj be a Windowsba, és [kapcsold vissza](#windows-and-bitlocker).

### A Secure Boot kulcsok törlése

Azt a lehetőséget válaszd, amely az **összes** kulcsot törli. Ne a **Restore Factory Keys**, a **Reset All Keys** vagy a **Reset BIOS Defaults** lehetőséget válaszd. A menünevek modellenként eltérnek, ezért ha nem találod, nézd meg a számítógéped kézikönyvét.

| Márka | Hol találod |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: engedélyezd a **Custom Mode** módot, majd válaszd a **Delete All Keys** lehetőséget. Hagyd a Custom Mode módot bekapcsolva. Ha egy grafikus kártyával rendelkező asztali gépen az indítás ezután fekete képernyőnél marad, a monitort ehelyett az alaplaphoz csatlakoztasd. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Egyes modelleken a **Reset to Setup Mode** nem törli az összeset. |
| **ASUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** értékét **Custom** értékre, majd válaszd a _Key Management > Clear Secure Boot Keys_ lehetőséget. |
| **MSI** | _Settings > Security > Secure Boot_: állítsd a **Secure Boot Mode** értékét **Custom** értékre, kapcsold ki a **Provision Factory Default Keys** lehetőséget, majd válaszd a _Key Management > Delete All Secure Boot Variables_ lehetőséget. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** értékét **Custom** értékre, majd válaszd a _Key Management > Reset to Setup Mode_ lehetőséget. Válaszolj nemmel, ha felajánlja a **Reset without saving** lehetőséget. |
| **ASRock** | _Security > Secure Boot_: állítsd a **Secure Boot Mode** értékét **Custom** értékre, majd válaszd a _Key Management > Clear Secure Boot Keys_ lehetőséget. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (vagy OmniBookon _Boot Options_): **Clear All Secure Boot Keys**, majd újraindításkor erősítsd meg. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Hagyd az **Enforce Secure Boot** lehetőséget bekapcsolva. |

### Windows és BitLocker

A BitLocker a Windows lemeztitkosítása, és amikor a rendszerindítási beállítás megváltozik, elkérheti a helyreállítási kulcsát. Ha tehát Windowst is használsz BitLockerrel, a Secure Boot beállítása közben függesszd fel. (Itt a felfüggesztés elegendő. Az Omarchy telepítése a Windows mellé más: ahhoz a BitLockert [teljesen ki kell kapcsolni](04-dual-boot-install.md#bitlocker).)

Először mentsd el a 48 jegyű helyreállítási kulcsodat valahová, ami nem ezen a számítógépen van. Ezután, mielőtt bármilyen UEFI-beállítást megváltoztatnál, nyiss terminált rendszergazdaként a Windowsban, és futtasd:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Amikor készen állsz a BitLocker visszakapcsolására, indítsd el a Windowst a számítógéped saját rendszerindító menüjéből, és futtasd ezt egy rendszergazdai terminálban.

```powershell
manage-bde -protectors -enable C:
```

### A Secure Boot kikapcsolása

1. Ha Windowst használsz BitLockerrel, először [függesszd fel](#windows-and-bitlocker).
2. Indíts újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** értékét **Disabled** értékre.
3. Visszatérve az Omarchyba, futtasd:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ha felfüggesztetted a BitLockert, indulj be a Windowsba, és [kapcsold vissza](#windows-and-bitlocker).

### Hibaelhárítás

| Probléma | Megoldás |
|---|---|
| Az ellenőrzés DKMS-modulokat említ | A DKMS-modulok olyan illesztőprogramok, amelyeket a számítógéped maga épített, és a Secure Boot nem tudja betölteni azokat. Távolítsd el az általa megnevezett `-dkms` csomagot és a `/var/lib/dkms` alatti, visszamaradt mappáját, vagy cseréld le az Omarchy aláírt változatára, például az `nvidia-open-dkms` helyett a `linux-omarchy-nvidia-open` csomagra. Xbox kontrollerekhez futtasd az `omarchy install gaming xbox-controllers` parancsot. Az aláírt illesztőprogramokhoz a `linux-omarchy` kernélnek kell az egyetlen kernelednek lennie, és nem szabad visszatartani a frissítésektől. |
| Hiányzik a TPM 2.0 | Kapcsold be a **TPM 2.0**-t (Intel PTT vagy AMD fTPM) az UEFI-beállításaidban. Ha van PCR bank beállítás, válaszd a **SHA-256** lehetőséget. |
| Az IOMMU nem érhető el | Kapcsold be az **Intel VT-d** vagy az **AMD-Vi** lehetőséget az UEFI-beállításaidban. |
| `iommu.passthrough=0 missing or overridden` | Futtasd a `sudo omarchy boot rebuild` parancsot, és indíts újra. |
| `immutable` kulcshiba a regisztrálás során | Előfordulhat, hogy a firmware csak egy kulcsot törölt. Ha új kulcsokkal állítod be, azt a lehetőséget használd, amely az **összes** Secure Boot kulcsot törli. |
| `SecureBoot=0` az újraindítás után | Kapcsold be a **Secure Boot** lehetőséget az UEFI-beállításaidban. ASUS alaplapokon az **OS Type** értékét is állítsd **Windows UEFI Mode** értékre. |
| `extra signature` hiba | Egy másik eszköz, például az `sbctl sign`, újra aláírta az Omarchy rendszerindító fájljait. Futtasd a `sudo omarchy boot secure status` parancsot, és használd a `sudo sbctl remove-file <path>` parancsot minden olyan útvonalhoz, amely a `sbctl tracking` sorban szerepel. Ha a hiba a kernelt nevezi meg, telepítsd újra a `sudo pacman -S linux-omarchy` paranccsal. Ha a rendszerbetöltőt nevezi meg, futtasd a `sudo pacman -S systemd-boot-omarchy-signed` parancsot. Ezután futtasd a `sudo omarchy boot rebuild` parancsot. Ne használd az `sbctl sign` parancsot az Omarchy fájljain. |
| A gyári visszaállítás vagy a pillanatkép-visszaállítás nem hajlandó futni | Először [kapcsold ki a Secure Bootot](#turn-off-secure-boot). |
