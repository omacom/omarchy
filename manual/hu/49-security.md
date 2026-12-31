# Biztonság

Az Omarchy rendkívül komolyan veszi a biztonságot. Ez egy olyan operációs rendszernek készült, amelyet _Valódi Munkára_ használhatsz a _Valódi Világban_, ahol egy laptop elvesztése nem vezethet biztonsági vészhelyzethez. Alapból, anélkül, hogy bármit be kellene állítanod:

- **A jelenlegi Omarchy ISO titkosítja a rendszeredet és a fájljaidat.** A LUKS-t, a szabványos Linux-lemeztitkosítást használja. A lemezjelszavad védi a fájljaidat, ha a számítógéped elveszik vagy ellopják. A régebbi telepítések titkosítás nélkül készülhettek.
- **A tűzfal be van kapcsolva.** Minden bejövő forgalom blokkolva van, kivéve azt a keveset, amire egy otthoni hálózatnak szüksége van. Lásd [a tűzfalat](#the-firewall).
- **A biztonsági javítások gyorsan megérkeznek.** Az Arch, az a disztribúció, amelyre az Omarchy épül, gördülő disztribúció, így bármely sebezhetőség javítása elérhető, amint becsomagolták. Futtasd az `omarchy update` parancsot, és máris a tiéd.
- **A szoftvereid rövid forráslistáról származnak.** Lásd [honnan származik a szoftvered](#where-your-software-comes-from).

A fejezet további része arról szól, mit változtathatsz meg: a jelszavaidat, hogy mikor kéri őket a gép, hogyan adhatsz tovább egy gépet, és a Secure Bootról. Az ujjlenyomatos és FIDO2 bejelentkezéshez lásd [hardveres hitelesítés](38-hardware-authentication.md).

## A jelszavaid megváltoztatása

Egy titkosított telepítésnek két jelszava van: az egyik indításkor feloldja a meghajtót, a másik a bejelentkezéshez és a `sudo` használatához kell. A telepítő ugyanazt állítja be mindkettőnek, és az Omarchy menü _Frissítés > Jelszó_ pontja (`Super + Space`) mindkettőt együtt változtatja meg, így azonosak maradnak. Elkéri a jelenlegi meghajtójelszót, majd az újat, megváltoztatja a meghajtóét, majd ahhoz igazítja a bejelentkezési jelszavadat.

- Titkosítás nélküli gépen csak a bejelentkezési jelszavadat változtatja meg.
- Ha egy módosítás megszakad, futtasd újra az _Frissítés > Jelszó_ pontot. Azt a jelszót kéri, amely most feloldja a meghajtót, befejezi a módosítást, és arra állítja a bejelentkezési jelszavadat.
- Egy másik titkosított meghajtó jelszavának megváltoztatásához futtasd az `omarchy drive password` parancsot egy terminálban.

## Jelszó nélküli sudo

Néha azt akarod, hogy a `sudo` ne kérdezzen tovább, leggyakrabban akkor, amikor egy AI agent hosszú szakaszon át végez rendszermunkát helyetted. A _Beállítás > Biztonság > Jelszó nélküli sudo_ bekapcsolja ezt, és bekapcsolva marad, újraindítások után is, amíg ki nem kapcsolod. Egy figyelmeztető ikon, a legtöbb témában piros, végig ott ül a felső sávban a többi jelző mellett. Kattints rá, vagy futtasd újra a parancsot a jelszó nélküli sudo kikapcsolásához. Terminálból ez az `omarchy security passwordless sudo`.

Ha a parancs hitelesítési vagy takarítási hibát jelez, oldd meg azt, mielőtt újra próbálkoznál: a hiba nem jelenti azt, hogy a jelszó nélküli sudo ki van kapcsolva.

Légy tisztában ezzel: amíg be van kapcsolva, bármi, ami a felhasználódként fut, kérdezés nélkül bármit megtehet rootként. Ez az egész lényege, és ez az egész kockázata is.

## Lemezzár

TPM 2.0 biztonsági chippel rendelkező számítógépen a _Beállítás > Biztonság > Lemezzár_ ehhez a számítógéphez köti a titkosított lemezedet. Indításkor továbbra is ugyanazt a lemezjelszót írod be, de az csak a chippel együtt működik, így aki kiveszi a lemezt, vagy lemásolja azt, nem tudja egyedül a jelszóval megnyitni. Egy új telepítés rendszerint magától bekapcsolja ezt, amikor a számítógép támogatja, de kikapcsolva hagyja egy általad előkészített titkosított lemezen.

A bekapcsolás helyreállítási kulcsot ad, hacsak a lemeznek nincs már ilyenje. Mentsd el a jelszókezelődbe: ez nyitja meg a lemezt, ha a chipet valaha visszaállítják vagy kicserélik. Válaszd újra a Lemezzárat a kikapcsolásához, amit meg kell tenned, mielőtt a lemezt másik számítógépbe teszed vagy kicseréled az alaplapot. Terminálban az `omarchy security tpm` ugyanezt teszi.

## Jelszó nélküli bejelentkezés

Egyes gépeknek úgy kell indulniuk, hogy senki nincs ott a lemezjelszó beírására: egy távoli gép, egy otthoni szerver, vagy egy, amelyet egy agentnek adtál át. A _Beállítás > Biztonság > Jelszó nélküli bejelentkezés_ egy, a lemezt feloldó kulcsot tesz a boot image-be, így a gép egyenesen az asztalodra indul. Az alvásból vagy üresjárati képernyőről való ébredés sem kér többé jelszót, így csak akkor kér, amikor magad zároltad a képernyőt. Bekapcsolva marad, figyelmeztető ikonnal a felső sávban, amíg nem kattintasz arra az ikonra vagy futtatod újra a kikapcsolásához, ami eltávolítja a kulcsot a lemezről.

Amíg be van kapcsolva, a titkosítás már nem védi a gépet azzal szemben, aki elviszi: a kulcs vele utazik. Csak addig kapcsold be, amíg szükséged van rá. (Az ilyen gépek felügyelet nélküli telepítéséhez lásd [felügyelet nélküli telepítések](06-unattended-installs.md).)

## SSH-kulcsok

Minden TPM-mel, a 2016 óta a legtöbb laptopba beépített biztonsági chippel rendelkező számítógépnek lehet saját SSH-kulcsa, ahhoz a chiphez kötve. Soha nem másolódik titok a számítógépeid között, és egy laptop elvesztése egyetlen kulcs eltávolítását jelenti. Futtasd az `omarchy security ssh key` parancsot ennek a számítógépnek a nyilvános kulcsának megtekintéséhez. Első alkalommal létrehoz egyet.

A kulcs jelszó vagy kérdés nélkül működik, és a fájlja bármely más gépen használhatatlan, így nem másolható le és használható máshol. Egy program, amely ezen a számítógépen a te felhasználódként fut, futása közben továbbra is használhatja. A TPM-kulcsok ECDSA kulcsok, nem Ed25519, amit a GitHub és az OpenSSH is elfogad.

TPM nélküli számítógép, például egy Apple Silicon Mac, nem kap kulcsot az Omarchy-tól. Hozd a sajátodat, jelmondattal.

A kulcs számítógépeid közötti használatához jelentkezz be a `gh auth login` paranccsal, hogy megjelenjen a Közzététel és a Visszavonás az SSH menüben.

1. Válaszd a _Beállítás > Biztonság > SSH > Kulcs közzététele a GitHubon_ pontot minden számítógépen, vagy futtasd az `omarchy security ssh publish` parancsot. Létrehozza a kulcsot, ha még nincs, másolja, és megnyitja a GitHub oldalát a hozzáadásához. Címezd meg a számítógép nevével, hogy meg tudd különböztetni őket. Ez teszi lehetővé azt is, hogy SSH-n keresztül `git push`-olj.
2. Azon a számítógépen, amelyre be akarsz jelentkezni, válaszd a _Beállítás > Biztonság > SSH > Bejelentkezések engedélyezése_ pontot, és válaszd a kulcsaid GitHubról való lekérését.
3. Amikor számítógépet adsz hozzá vagy vonulsz vissza vele, válaszd a _Beállítás > Biztonság > SSH > Kulcsok szinkronizálása a GitHubról_ pontot (vagy futtasd az `omarchy security ssh sync` parancsot) azokon, amelyekre bejelentkezel. Hozzáadja az azóta közzétett kulcsokat, és eltávolítja azokat, amelyeket töröltél a GitHubról. A kézzel hozzáadott kulcsokat békén hagyja. Minden fiók a GitHub-fiókazonosítójához van rögzítve, így ha valaki más valaha átveszi a felhasználónevedet, a szinkronizálás visszautasít, ahelyett hogy beengedné a kulcsait. Saját fiókod átnevezése után szinkronizáld az új nevet.

Egy számítógép visszavonásához, vagy egy elveszett lekapcsolásához válaszd a _Beállítás > Biztonság > SSH > Kulcs visszavonása a GitHubon_ pontot (vagy futtasd az `omarchy security ssh revoke` parancsot). Megnyitja a GitHub kulcsaidat tartalmazó oldalát, és megmutatja ennek a számítógépnek az ujjlenyomatát, hogy a megfelelőt törölhesd, majd szinkronizálj a 3. lépés szerint. Ha törlöd az utolsó kulcsot a GitHub-fiókodon, a szinkronizálás visszautasít, ahelyett hogy kizárna, ezért kézzel távolítsd el annak `github:` sorát a `~/.ssh/authorized_keys` fájlból.

Ha egy szinkronizált fiók minden kulcsának már vannak helyi SSH-korlátozásai, a szinkronizálás rögzíti a GitHub-fiókazonosítóját egy `# omarchy-ssh-sync` megjegyzésben a `~/.ssh/authorized_keys` fájlban. Távolítsd el azt a megjegyzést a szinkronizálás leállításához, miközben megtartod a korlátozott kulcsaidat.

A GitHub eltávolítja azokat a kulcsokat, amelyeket egy éve nem használtak vele. Egy számítógép, amely csak a többi számítógépedre jelentkezik be, így fog leesni, és a következő szinkronizálás eltávolítja a hozzáférését.

## SSH agent

TPM-mel rendelkező számítógépen az Omarchy alapból futtat egy SSH agentet: a TPM agentet, amely ennek a számítógépnek a kulcsát tartja. A `ssh-add` paranccsal hozzáadott más kulcsok az OpenSSH saját agentjéhez kerülnek mögötte, így egyetlen agent szolgálja ki mindkettőt, és bejelentkezésenként egyszer írod be egy kulcs jelmondatát.

Ha korábban a régebbi gcr agentet állítottad be, az Omarchy békén hagyta. Válaszd a _Beállítás > Biztonság > SSH > Váltás TPM-re_ pontot az átálláshoz, majd jelentkezz ki és vissza. Létrehozza ennek a számítógépnek a kulcsát, és ha a `~/.ssh/config` a gcr-hez küldi az ssh-t, azt a sort a TPM agentre mutat, és a régi fájlt `~/.ssh/config.bak` néven megtartja. Futtasd az `ssh-add path/to/private-key` parancsot minden bejelentkezés után egy olyan kulcs feloldásához, amelyet a gcr a kulcstartódból oldott fel.

Ha 1Password-t használsz SSH-hoz, annak `IdentityAgent` sora a `~/.ssh/config` fájlban ennél a számítógépnél a kulcs mellett küldi el az ssh-t, és az `omarchy security ssh key` ezt jelzi. Távolítsd el azt a sort a TPM-kulcs használatához, vagy tartsd meg mindkettőt: a `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` megmutatja, hogyan engedheted, hogy a TPM agent elérje az 1Password kulcsait is.

## A tűzfal

A tűzfal alapból be van kapcsolva, és minden bejövő forgalmat blokkol, néhány kivétellel:

| Engedélyezett bejövő | Miért |
| --- | --- |
| 53317-es port | [LocalSend](https://localsend.org/) fájlmegosztás |
| Multicast DNS (5353-as port) | Lehetővé teszi, hogy a nyomtatók és más eszközök a hálózatodon megtalálják egymást. A számítógéped nevét is bejelenti ott. |
| Ping, DHCP és UPnP-felderítés | Az UFW szabványos engedélyei, beleértve a cím lekérését a routeredtől |
| DNS-lekérdezések Docker-konténerekből | Csak a Docker bridge címén (172.17.0.1), a számítógép saját feloldóján fogadva, a Docker által a konténereinek adott privát címtartományokból |

Két további dolog is le van zárva, amelyekről azt várnád, hogy nyitva legyenek:

- **Az SSH ki van kapcsolva**, amíg be nem kapcsolod a _Beállítás > Biztonság > SSH > Bejelentkezések engedélyezése_ ponton keresztül, amely engedélyezi az SSH-kulcsodat, kikapcsolja a jelszavas bejelentkezéseket, és csak ezután nyitja meg a 22-es portot (brute force elleni sebességkorlátozással). Ugyanebben a menüben a _Bejelentkezések leállítása_ újra kikapcsolja.
- **A Docker nem tud véletlenül portokat nyitni a világ felé.** Az Omarchy az [ufw-docker](https://github.com/chaifeng/ufw-docker) beállítást használja, hogy a konténereid ne legyenek kitéve.

## Honnan származik a szoftvered

Alapból az Omarchy csak az Arch saját core/extra/multilib tárolóiból származó csomagokra támaszkodik (ARM gépeken az Arch Linux ARM tárolóira) és a saját Omarchy Package Repository tárolójára. A beépített böngésző- és szerkesztőtelepítők is ezeket a tárolókat használják. Továbbra is telepíthetsz szoftvert az AUR-ból a _Telepítés > AUR_ segítségével.

Az Omarchy disztribúciós infrastruktúrája (az ISO-k, az Omarchy csomagok, az Arch tükör) a Cloudflare CDN-jén fut, annak DDoS-védelme mögött, ami elérhetően tartja. Minden alá van írva, lásd [aláírókulcsok](#signing-keys).

## Egy már használt gép továbbadása

Ha valaki másnak adod át a gépedet, nem kell újratelepítened. Futtasd az _Eltávolítás > Gyári visszaállítás_ pontot az Omarchy menüben, írd be a `reset` szót a megerősítéshez, add meg a meghajtótitkosítási jelszavadat, ha kéri, és indíts újra.

Ez töröl minden felhasználói fiókot és mindent a `/home` könyvtárban, eldobja az összes csomagot és rendszermódosítást, amelyet telepítés óta végeztél, és törli a gép identitását: hálózati kapcsolatokat, hostkulcsokat és mindent. Ami visszajön, az az első indítás varázslója, készen arra, hogy új tulajdonosa megadja a saját nevét és egy jelszót, amely egyben feloldja a meghajtót is, ha titkosított.

Három dolgot tudj előtte:

- A telepítő által készített alap [pillanatkép](48-system-snapshots.md) visszaállításával működik, így csak az Omarchy ISO-ról telepített gépeken érhető el.
- A gyári visszaállítás nem biztonságos törlés. Titkosítatlan meghajtón törli a fájljaidat, titkosított meghajtón pedig megváltoztatja a jelszót anélkül, hogy újra titkosítaná, ami ott volt. Ha az adatok érzékenyek voltak, használd a meghajtó gyártójának biztonságos törlési eljárását, mielőtt újratelepíted és átadod a gépet.
- Ha bekapcsoltad a Secure Bootot, [kapcsold ki](#turn-off-secure-boot) a visszaállítás előtt. Egy Secure Boot miatt systemd-bootra áttért gép visszatér az eredeti bootloaderéhez, így következő tulajdonosa az elejétől állítja be a Secure Bootot.

## Aláírókulcsok

Minden Omarchy ISO és csomag alá van írva, így ellenőrizheted, hogy amit letöltöttél, azt tette közzé az Omarchy. Az összes ISO-aláírás és Omarchy tárolócsomag nyilvános kulcsa a `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ellenőrzés az openpgp.org oldalon](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Az `omarchy/omarchy-keyring` csomag is tartalmazza, és ezen keresztül jut el minden jövőbeli kulcsváltozás a gépedre.

Bármely ISO-kiadás aláírását megtalálod, ha `.sig` kiterjesztést adsz az URL-jéhez, például `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vagy `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. A kínai kiadás ISO-i helyett `omarchy-cn` előtaggal kezdődnek, például `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

A Secure Boot arra készteti a számítógépedet, hogy indítás előtt ellenőrizze, a bootloader (az Omarchy-t indító kis program) és a kernel alá van-e írva, így semmi manipulált nem töltődhet be indításkor. Nincs szükséged rá mindennapi használathoz, de egyes játékoknak igen, például a [Fortnite](23-gaming.md#fortnite) játéknak.

A legtöbb Intel és AMD PC-n működik, valamint TPM 2.0-val, ARM SMMU-val és az aláírt ARM64 kernellel (`linux-omarchy-efi-signed`, például támogatott Snapdragon laptopok) rendelkező UEFI ARM64 gépeken. Nem érhető el Mac gépeken, Raspberry Pi-n, Steam Decken, vagy TPM 2.0 vagy UEFI Secure Boot kulcskezelés nélküli ARM gépeken.

A legegyszerűbb beállítási mód az Omarchy menü _Beállítás > Biztonság > Secure Boot_ pontja (`Super + Space`), amely végigvezet a beállításon, és minden újraindítás után újra megnyílik. Ha az a menüpont nincs ott, a Secure Boot nem érhető el ezen a telepítésen. Az alábbi lépések ugyanezt teszik kézzel. MSI alaplapokon ellenőrizd a firmware előbeállítást is a [Secure Boot bekapcsolása](#turn-on-secure-boot) 4. lépésében.

Több lépés az UEFI-beállításaidban történik, azon a firmware-beállító képernyőn, amelyet korábban BIOS-nak hívtak. A `systemctl reboot --firmware-setup` egyenesen oda indít újra.

### Mielőtt elkezded

Tudd, miről mondasz le:

- A hibernálás nem működik, amíg a Secure Boot be van kapcsolva.
- Egyes régebbi pillanatképek nem állíthatók vissza.

Ezután ellenőrizd ezek mindegyikét:

- **Windows BitLockerrel?** [Függeszd fel a BitLockert](#windows-and-bitlocker), mielőtt bármit megváltoztatnál az UEFI-beállításaidban.
- **Naprakész?** Futtasd az `omarchy update` parancsot, és indíts újra, ha kéri.
- **TPM 2.0 és IOMMU be van kapcsolva?** Az UEFI-beállításaidban kapcsold be a **TPM 2.0**-t, a számítógépedben lévő biztonsági chipet (gyakran Intel PTT vagy AMD fTPM néven), és az **IOMMU**-t, amely elkeríti, mit érhetnek el az eszközök a memóriában (Intel VT-d vagy AMD-Vi).
- **Tudod törölni a Secure Boot kulcsokat?** Az UEFI-beállításaidnak engedniük kell. Egyes laptopok, például sok Razer Blade, nem engedik, és még nem tudják használni a Secure Bootot.
- **Még Limine-t használsz MBR lemezzel?** Mielőtt az Omarchy át tudna váltani systemd-bootra a Secure Boothoz, az EFI rendszerpartíciódnak helyet adó lemeznek GPT-t kell használnia. A váltás leáll, mielőtt változtatna, ha MBR-t (`dos`) talál.
- **Melyik bootloader?** Futtasd az `omarchy boot backend` parancsot. Ha azt mondja, `limine`, a menüt kell használnod az alábbi lépések helyett, mert először systemd-bootra, a Secure Boothoz szükséges bootloaderre mozgatja a számítógépedet. Ez két újraindítást igényel, és nem vonható vissza. A mozgatás törli a régebbi pillanatképeidet, és a Windows kieshet a boot menüből, ezért kezdés előtt győződj meg róla, hogy a számítógéped saját boot menüje el tudja indítani a Windowst.

### Secure Boot bekapcsolása

1. Ellenőrizd, kész-e a számítógéped.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ha nem ír ki semmit, készen állsz. Ha problémát jelez, javítsd ki (lásd [Hibaelhárítás](#troubleshooting)), és futtasd újra az ellenőrzést.

2. Ha már beállítottad az Omarchy Secure Bootot és megtartottad a kulcsait, vagy `sbctl` segítségével kezeled a kulcsaidat, ugorj a 3. lépésre. Ha más egyedi Secure Boot kulcsokra támaszkodsz, állj meg itt, és egyeztess azzal, aki azokat a kulcsokat kezeli. Megváltoztatásuk megakadályozhatja egy másik operációs rendszer indulását. Egyébként indíts újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, és kövesd az alábbi, a firmware-edre vonatkozó lépéseket a Setup Mode-ba lépéshez. Mentsd el a végső változtatásaidat, és indítsd az Omarchy-t.

3. Vissza az Omarchy-ban írasd be a Secure Boot kulcsokat:

   ```bash
   sudo omarchy boot secure enable
   ```

   A Snapdragon X2 HP OmniBook Ultra 14 modellen indíts újra egyenesen az UEFI-beállításokba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** opciót **Enabled** értékre az Omarchy indítása előtt. Az **Clear All Secure Boot Keys** utáni első indításkor a HP firmware egyszer törölheti az újonnan beírt kulcsokat (még közvetlen UEFI-belépéskor is); ha az UEFI továbbra is **Platform Key: Not Enrolled** állapotot mutat, lépj ki mentés nélkül, írasd be még egyszer, majd engedélyezd a **Secure Boot** opciót az UEFI-ben. Más modelleken indíts újra normálisan.

4. A legtöbb számítógép ezután magától bekapcsolja a Secure Bootot. Ha a tiéd nem, kapcsold be az UEFI-beállításaidban. ASUS alaplapokon állítsd az **OS Type** opciót is **Windows UEFI Mode** értékre.

   MSI alaplapokon, ha az UEFI-beállításaidban van **Secure Boot Preset** opció, győződj meg róla, hogy **Maximum Security** értékre van állítva, még akkor is, ha a Secure Boot automatikusan bekapcsolt. Tedd ezt a BitLocker folytatása előtt, ha felfüggesztetted. A **Hardware/OS Compatibility** előbeállítás engedélyezhet olyan bootösszetevőket, amelyek sikertelenek az aláírás-ellenőrzésen.

5. Ellenőrizd, hogy működik. Minden sornak `PASS` értéket kell mondania:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ha felfüggesztetted a BitLockert, indíts Windowsba, és [kapcsold vissza](#windows-and-bitlocker).

### Secure Boot kulcsok törlése

Használd a firmware-edre vonatkozó lépéseket a Setup Mode-ba lépéshez. Más márkáknál válaszd azt az opciót, amely törli az **összes** Secure Boot kulcsot. Csak akkor válaszd a **Restore Factory Keys** opciót, amikor azok a lépések ezt írják elő. Kerüld a **Reset All Keys** és a **Reset BIOS Defaults** opciót. A menünevek modellek között eltérnek, ezért nézd meg a számítógéped kézikönyvét, ha nem találod az opciót.

| Márka | Hol találod |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: engedélyezd a **Custom Mode** opciót, majd **Delete All Keys**. Hagyd bekapcsolva a Custom Mode-ot. InsydeH2O _Security_ menüvel rendelkező modelleken (például az XPS 13 DX13260) állítsd a **Secure Boot** opciót **Enabled** értékre, a **Select Secure Mode** opciót **Audit Mode** értékre, majd az _Expert Key Management_ alatt engedélyezd a **Custom Mode** opciót, és állítsd a **Delete all Keys** opciót **YES** értékre; fogadd el az újraindításkor megjelenő bármely megerősítő kódot. Lásd [Hibaelhárítás](#troubleshooting). Ha az indítás utána fekete marad egy asztali gépen grafikus kártyával, dugd a monitort inkább az alaplapba. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Egyes modelleken a **Reset to Setup Mode** nem törli mindet. |
| **ASUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** opciót **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: állítsd a **Secure Boot Mode** opciót **Custom** értékre, kapcsold ki a **Provision Factory Default Keys** opciót, majd _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** opciót **Custom** értékre, majd _Key Management > Reset to Setup Mode_. Válaszolj nemmel, ha felajánlja a **Reset without saving** opciót. |
| **ASRock** | _Security > Secure Boot_: állítsd a **Secure Boot Mode** opciót **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (vagy _Boot Options_ OmniBookon): **Clear All Secure Boot Keys**, majd erősítsd meg újraindításkor. |
| **Framework** | _Security > Secure Boot > PK Options_: töröld csak a **Platform Key (PK)** kulcsot. Hagyd az **Enforce Secure Boot** opciót úgy, ahogy van, miközben törlöd a PK-t. Kerüld az **Erase all Secure Boot Settings** opciót, amely elrejtheti a Secure Boot állapotát a Linux elől az érintett firmware-en. Ha már törölted a kulcsokat, kapcsold ki az **Enforce Secure Boot** opciót, válaszd a **Restore Secure Boot to Factory Settings** opciót, majd ments és indítsd egyszer az Omarchy-t. Térj vissza a firmware-be a PK törléséhez, és hagyd kikapcsolva az **Enforce Secure Boot** opciót, amíg az Omarchy be nem írja a kulcsait. Beírás és újraindítás után kapcsold vissza az **Enforce Secure Boot** opciót az UEFI-ben, ha a Secure Boot kikapcsolva marad. |

### Windows és BitLocker

A BitLocker a Windows lemeztitkosítása, és kérheti a helyreállítási kulcsát, amikor a boot beállítás megváltozik. Ezért ha Windowst is használsz BitLockerrel, függeszd fel, miközben beállítod a Secure Bootot. (A felfüggesztés itt elég. Az Omarchy Windows mellé telepítése más: ahhoz a BitLockert [teljesen ki kell kapcsolni](04-dual-boot-install.md#bitlocker).)

Először mentsd el a 48 számjegyű helyreállítási kulcsodat máshová, nem erre a számítógépre. Ezután, bármely UEFI-beállítás megváltoztatása előtt, nyiss terminált rendszergazdaként Windowsban, és futtasd:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Amikor készen állsz a BitLocker visszakapcsolására, indítsd a Windowst a számítógéped saját boot menüjéből, és futtasd ezt egy rendszergazdai terminálban.

```powershell
manage-bde -protectors -enable C:
```

### Secure Boot kikapcsolása

1. Ha Windowst használsz BitLockerrel, [függeszd fel](#windows-and-bitlocker) először.
2. Indíts újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** opciót **Disabled** értékre.
3. Vissza az Omarchy-ban futtasd:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ha felfüggesztetted a BitLockert, indíts Windowsba, és [kapcsold vissza](#windows-and-bitlocker).

### Hibaelhárítás

| Probléma | Javítás |
|---|---|
| A DKMS modulokat említi az ellenőrzés | A DKMS modulok olyan driverek, amelyeket a számítógéped maga épített, és a Secure Boot nem tudja betölteni azokat. Távolítsd el az általa megnevezett `-dkms` csomagot és annak megmaradt mappáját a `/var/lib/dkms` könyvtárban, vagy cseréld le az Omarchy aláírt verziójára, például az `nvidia-open-dkms` helyett a `linux-omarchy-nvidia-open` csomagra. Xbox kontrollerekhez futtasd az `omarchy install gaming xbox-controllers` parancsot. Az aláírt driverekhez a `linux-omarchy` kell legyen az egyetlen kerneled, és nem szabad visszatartani a frissítésektől. |
| Hiányzik a TPM 2.0 | Kapcsold be a **TPM 2.0** opciót (Intel PTT vagy AMD fTPM) az UEFI-beállításaidban. Ha van PCR bank beállítás, válaszd a **SHA-256** opciót. |
| Az IOMMU nem érhető el | Kapcsold be az **Intel VT-d** vagy **AMD-Vi** opciót az UEFI-beállításaidban. |
| `iommu.passthrough=0 missing or overridden` | Futtasd a `sudo omarchy boot rebuild` parancsot, és indíts újra. |
| `immutable` kulcshiba beírás közben | Egy meglévő firmware-kulcs blokkolhatja a beírást. Ha új kulcsokkal állítod be, kövesd a [firmware-edre vonatkozó utasításokat](#clearing-secure-boot-keys) a Setup Mode-ba lépéshez. |
| A beállítás folyamatosan a kulcsok törlését kéri, vagy az UEFI csak **Audit Mode** opciót kínál | Érintett Dell firmware-en töröld az összes Secure Boot kulcsot, és válaszd az **Audit Mode** opciót az UEFI-ben. Az XPS 13 DX13260 InsydeH2O firmware-en (_Security_ fül) állítsd a **Secure Boot** opciót **Enabled** értékre, a **Select Secure Mode** opciót **Audit Mode** értékre, majd az _Expert Key Management_ alatt állítsd a **Custom Mode** opciót **Enabled** értékre és a **Delete all Keys** opciót **YES** értékre, és fogadd el az újraindításkor megjelenő megerősítő kódot. A Secure Boot kikényszerítése kikapcsolva marad, amíg a firmware Audit Mode-ban van. Indítsd az Omarchy-t, és nyisd meg a _Beállítás > Biztonság > Secure Boot_ pontot. Válaszd a **Re-enroll Secure Boot keys** opciót, ha felajánlja, majd erősítsd meg az **Enable Secure Boot now?** kérdést, és kövesd a varázsló újraindítási utasításait. |
| `SecureBoot=0` újraindítás után | Kapcsold be a **Secure Boot** opciót az UEFI-beállításaidban. ASUS alaplapokon állítsd az **OS Type** opciót is **Windows UEFI Mode** értékre. |
| `extra signature` hiba | Egy másik eszköz, például az `sbctl sign`, újra aláírta az Omarchy bootfájljait. Futtasd a `sudo omarchy boot secure status` parancsot, és használd a `sudo sbctl remove-file <path>` parancsot az `sbctl tracking` sorban felsorolt minden útvonalhoz. Ha a hiba a kernelt nevezi meg, telepítsd újra a `sudo pacman -S linux-omarchy` paranccsal. Ha a loadert nevezi meg, futtasd a `sudo pacman -S systemd-boot-omarchy-signed` parancsot. Ezután futtasd a `sudo omarchy boot rebuild` parancsot. Ne használd az `sbctl sign` parancsot az Omarchy fájljain. |
| A gyári visszaállítás vagy a pillanatkép-visszaállítás nem hajlandó futni | Először [kapcsold ki a Secure Bootot](#turn-off-secure-boot). |
