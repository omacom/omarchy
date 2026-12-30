# Biztonság

Az Omarchy rendkívül komolyan veszi a biztonságot. Ennek olyan operációs rendszernek kell lennie, amellyel _Valódi Munkát_ végezhetsz a _Valódi Világban_, ahol egy laptop elvesztése nem vezethet biztonsági vészhelyzethez. Alapból, anélkül, hogy bármit be kellene állítanod:

- **A jelenlegi Omarchy ISO titkosítja a rendszeredet és a fájljaidat.** LUKS-t használ, a szokásos Linux-lemeztitkosítást. A lemezjelszavad védi a fájljaidat, ha a számítógéped elveszik vagy ellopják. A régebbi telepítések titkosítás nélkül készülhettek.
- **A tűzfal be van kapcsolva.** Minden bejövő forgalom le van tiltva, kivéve azt a keveset, amire egy otthoni hálózatnak szüksége van. Lásd [a tűzfalat](#the-firewall).
- **A biztonsági javítások gyorsan megérkeznek.** Az Arch, az a disztribúció, amelyre az Omarchy épül, gördülő disztribúció, így bármely sebezhetőség javítása elérhető, amint becsomagolták. Futtasd az `omarchy update` parancsot, és már meg is kaptad.
- **A szoftvereid forrásainak listája rövid.** Lásd [honnan származik a szoftvered](#where-your-software-comes-from).

A fejezet többi része arról szól, mit változtathatsz meg: a jelszavaidat, azt, mikor kéri őket a gép, hogyan adhatsz tovább egy gépet, és a Secure Bootot. Az ujjlenyomatos és FIDO2 bejelentkezésről lásd a [hardveres hitelesítést](38-hardware-authentication.md).

## A jelszavaid megváltoztatása

Egy titkosított telepítésnek két jelszava van: az egyik a rendszerindításkor oldja fel a meghajtót, a másik a bejelentkezéshez és a `sudo` használatához kell. A telepítő ugyanazt állítja be mindkettőnek, és az Omarchy menü _Update > Password_ menüpontja (`Super + Space`) mindkettőt együtt változtatja meg, így továbbra is ugyanazok maradnak. Elkéri a jelenlegi meghajtójelszót, majd az újat, megváltoztatja a meghajtóét, majd a bejelentkezési jelszavadat is arra állítja.

- Titkosított meghajtó nélküli gépen csak a bejelentkezési jelszavadat változtatja meg.
- Ha egy változtatás megszakad, futtasd újra az _Update > Password_ menüpontot. Elkéri azt a jelszót, amely most feloldja a meghajtót, befejezi a változtatást, és a bejelentkezési jelszavadat is arra állítja.
- Egy másik titkosított meghajtó jelszavának megváltoztatásához futtasd az `omarchy drive password` parancsot egy terminálban.

## Jelszó nélküli sudo

Néha azt szeretnéd, hogy a `sudo` ne kérdezzen többet, leggyakrabban akkor, amikor egy AI agent hosszú rendszerfeladatot végez helyetted. A _Setup > Security > Passwordless Sudo_ bekapcsolja ezt, és bekapcsolva is marad, újraindítások után is, amíg ki nem kapcsolod. Egy figyelmeztető ikon, a legtöbb témában piros, végig ott ül a felső sávban a többi jelző mellett. Kattints rá, vagy futtasd újra a parancsot, hogy kikapcsold a jelszó nélküli sudót. Terminálból ez az `omarchy security passwordless sudo`.

Ha a parancs hitelesítési vagy takarítási hibát jelez, oldd meg, mielőtt újra próbálkoznál: a hiba nem jelenti azt, hogy a jelszó nélküli sudo ki van kapcsolva.

Légy tisztában ezzel: amíg be van kapcsolva, bármi, ami a felhasználódként fut, bármit megtehet rootként, kérdezés nélkül. Pontosan ez a lényege, és pontosan ez a kockázata is.

## Lemez zárolása

Egy TPM 2.0 biztonsági chippel rendelkező számítógépen a _Setup > Security > Disk Lock_ ehhez a számítógéphez köti a titkosított lemezedet. Indításkor továbbra is ugyanazt a lemezjelszót írod be, de az csak a chippel együtt működik, így aki kiveszi a lemezt, vagy lemásolja, nem tudja a jelszóval önmagában kinyitni. Egy új telepítés általában magától bekapcsolja ezt, amikor a számítógép támogatja, de kikapcsolva hagyja egy olyan titkosított lemezen, amelyet te magad készítettél elő.

A bekapcsoláskor kapsz egy helyreállítási kulcsot, hacsak a lemeznek nincs már ilyenje. Mentsd el a jelszókezelődbe: ez nyitja ki a lemezt, ha a chipet valaha visszaállítják vagy kicserélik. Válaszd újra a Disk Lock lehetőséget a kikapcsolásához, amit meg kell tenned, mielőtt a lemezt másik számítógépbe teszed vagy kicseréled az alaplapot. Terminálban az `omarchy security tpm` ugyanezt teszi.

## Jelszó nélküli bejelentkezés

Egyes gépeknek úgy kell indulniuk, hogy senki sincs ott, aki beírná a lemezjelszót: egy távoli gépnek, egy otthoni szervernek, vagy egy olyannak, amelyet egy agentnek adtál át. A _Setup > Security > Passwordless Login_ egy, a lemezt feloldó kulcsot tesz a rendszerindító képfájlba, így a gép egyenesen az asztalodra indul. Az alvásból való felébredéskor sem kér többé jelszót. Bekapcsolva marad, figyelmeztető ikonnal a felső sávban, amíg rá nem kattintasz arra az ikonra, vagy újra nem futtatod a kikapcsoláshoz, ami eltávolítja a kulcsot a lemezről.

Amíg be van kapcsolva, a titkosítás már nem védi a gépet attól, aki elveszi: a kulcs vele utazik. Csak addig kapcsold be, amíg szükséged van rá. (Az ilyen gépek felügyelet nélküli telepítéséről lásd a [felügyelet nélküli telepítéseket](06-unattended-installs.md).)

## SSH-kulcsok

Minden TPM-mel, a 2016 óta a legtöbb laptopba beépített biztonsági chippel rendelkező számítógépnek lehet saját SSH-kulcsa, ahhoz a chiphez kötve. Soha nem másolódik titkos anyag a számítógépeid között, és egy laptop elvesztése egyetlen kulcs eltávolítását jelenti. Futtasd az `omarchy security ssh key` parancsot ennek a számítógépnek a nyilvános kulcsának megtekintéséhez. Első alkalommal létrehoz egyet.

A kulcs jelszó vagy kérdés nélkül működik, és a fájlja bármely más gépen használhatatlan, így nem másolható le és nem használható máshol. Egy program, amely ezen a számítógépen te­ként fut, továbbra is használhatja, amíg fut. A TPM-kulcsok ECDSA kulcsok, nem Ed25519, amit a GitHub és az OpenSSH is elfogad.

Egy TPM nélküli számítógép, például egy Apple Silicon Mac, nem kap kulcsot az Omarchytól. Hozd a sajátodat, jelszóval.

A kulcs számítógépeid közötti használatához jelentkezz be a `gh auth login` paranccsal, hogy megjelenjen a Publish és a Revoke az SSH menüben.

1. Válaszd a _Setup > Security > SSH > Publish Key to GitHub_ menüpontot minden számítógépen, vagy futtasd az `omarchy security ssh publish` parancsot. Létrehozza a kulcsot, ha még nincs, kimásolja, és megnyitja a GitHub oldalát a hozzáadásához. Nevezd el a számítógép nevével, hogy meg tudd különböztetni őket. Ez teszi lehetővé azt is, hogy SSH-n keresztül `git push`-olj.
2. Egy olyan számítógépen, amelyre be szeretnél jelentkezni, válaszd a _Setup > Security > SSH > Allow Logins_ menüpontot, és válaszd a kulcsaid GitHubról való beszerzését.
3. Amikor számítógépet adsz hozzá vagy vonulsz vissza vele, válaszd a _Setup > Security > SSH > Sync Keys from GitHub_ menüpontot (vagy futtasd az `omarchy security ssh sync` parancsot) azokon, amelyekre bejelentkezel. Hozzáadja az azóta közzétett kulcsokat, és eltávolítja azokat, amelyeket töröltél a GitHubról. A kézzel hozzáadott kulcsokat békén hagyja. Minden fiók a GitHub-fiókazonosítójához van rögzítve, így ha valaki más valaha átveszi a felhasználónevedet, a szinkronizálás visszautasítja, ahelyett, hogy beengedné a kulcsait. A saját fiókod átnevezése után szinkronizáld az új nevet.

Egy számítógép visszavonásához, vagy egy elvesztett számítógép kizárásához válaszd a _Setup > Security > SSH > Revoke Key on GitHub_ menüpontot (vagy futtasd az `omarchy security ssh revoke` parancsot). Megnyitja a GitHub oldalát a kulcsaiddal, és megmutatja ennek a számítógépnek az ujjlenyomatát, hogy a megfelelőt törölhesd, majd szinkronizálj a 3. lépésben leírtak szerint. Ha törlöd az utolsó kulcsot a GitHub-fiókodon, a szinkronizálás visszautasítja, ahelyett, hogy kizárna, ezért távolítsd el a `github:` sorát a `~/.ssh/authorized_keys` fájlból kézzel.

Ha egy szinkronizált fiók minden kulcsa már rendelkezik helyi SSH-korlátozásokkal, a szinkronizálás rögzíti a GitHub-fiókazonosítóját egy `# omarchy-ssh-sync` megjegyzésben a `~/.ssh/authorized_keys` fájlban. Távolítsd el azt a megjegyzést a szinkronizálás leállításához, miközben megtartod a korlátozott kulcsaidat.

A GitHub eltávolítja azokat a kulcsokat, amelyeket egy éve nem használtak vele. Egy számítógép, amely csak a többi számítógépedre jelentkezik be, így fog leesni, és a következő szinkronizálás eltávolítja a hozzáférését.

## SSH-ügynök

Egy TPM-mel rendelkező számítógépen az Omarchy alapból futtat egy SSH-ügynököt: a TPM-ügynököt, amely ennek a számítógépnek a kulcsát tartja. A többi kulcs, amelyet az `ssh-add` paranccsal adsz hozzá, az OpenSSH saját ügynökéhez kerül mögé, így egyetlen ügynök szolgál ki mindkettőt, és bejelentkezésenként egyszer írod be egy kulcs jelszavát.

Ha korábban a régebbi gcr ügynököt állítottad be, az Omarchy békén hagyta. Válaszd a _Setup > Security > SSH > Switch to TPM_ menüpontot az átálláshoz, majd jelentkezz ki és vissza. Létrehozza ennek a számítógépnek a kulcsát, és ha a `~/.ssh/config` a gcr-hez küldi az ssh-t, azt a sort a TPM-ügynökre irányítja, és a régi fájlt `~/.ssh/config.bak` néven megtartja. Futtasd az `ssh-add path/to/private-key` parancsot minden bejelentkezés után egy olyan kulcs feloldásához, amelyet a gcr korábban a kulcstartódból oldott fel.

Ha 1Passwordot használsz SSH-hoz, annak `IdentityAgent` sora a `~/.ssh/config` fájlban az ssh-t ezen számítógép kulcsa mellett küldi el, és az `omarchy security ssh key` ezt jelzi. Távolítsd el azt a sort a TPM-kulcs használatához, vagy tartsd meg mindkettőt: a `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` megmutatja, hogyan érheti el a TPM-ügynök a 1Password kulcsait is.

## A tűzfal

A tűzfal alapból be van kapcsolva, és minden bejövő forgalmat blokkol, néhány kivétellel:

| Beengedve | Miért |
| --- | --- |
| 53317-es port | [LocalSend](https://localsend.org/) fájlmegosztás |
| Multicast DNS (5353-as port) | Lehetővé teszi, hogy a nyomtatók és más eszközök a hálózatodon megtalálják egymást. Ott be is jelenti a számítógéped nevét. |
| Ping, DHCP és UPnP felderítés | Az UFW szokásos engedélyei, beleértve a cím lekérését a routeredtől |
| DNS-lekérdezések Docker-konténerekből | Csak a Docker bridge címén (172.17.0.1), a számítógép saját feloldójánál fogadva, azokból a privát címtartományokból, amelyeket a Docker a konténereinek ad |

Két további dolog is le van zárva, amelyekről azt várhatnád, hogy nyitva vannak:

- **Az SSH ki van kapcsolva**, amíg be nem kapcsolod a _Setup > Security > SSH > Allow Logins_ menüponton keresztül, amely engedélyezi az SSH-kulcsodat, kikapcsolja a jelszavas bejelentkezéseket, és csak ezután nyitja meg a 22-es portot (brute force ellen sebességkorlátozva). Az ugyanabban a menüben lévő _Stop Logins_ újra kikapcsolja.
- **A Docker nem nyithat véletlenül portokat a világ felé.** Az Omarchy a [ufw-docker](https://github.com/chaifeng/ufw-docker) beállítást használja, hogy a konténereid ne legyenek kitéve.

## Honnan származik a szoftvered

Alapból az Omarchy csak az Arch saját core/extra/multilib tárolóiból származó csomagokra támaszkodik (ARM gépeken az Arch Linux ARM tárolóira) és a saját Omarchy Package Repositoryjára. Telepíthetsz szoftvert az AUR-ból, de az alaptelepítés nem teszi. Csak néhány opcionális telepítés, például a harmadik féltől származó böngészők, húz az AUR-ból.

Az Omarchy terjesztési infrastruktúrája (az ISO-k, az Omarchy-csomagok, az Arch tükör) a Cloudflare CDN-jén fut, annak DDoS-védelme mögött, ami elérhetően tartja. Minden alá van írva, lásd az [aláírókulcsokat](#signing-keys).

## Használt gép továbbadása

Ha valaki másnak adod át a gépedet, nem kell újratelepítened. Futtasd a _Remove > Factory Reset_ menüpontot az Omarchy menüben, írd be a `reset` szót a megerősítéshez, add meg a meghajtótitkosítási jelszavadat, ha kéri, és indítsd újra.

Ez minden felhasználói fiókot és mindent a `/home` könyvtárban töröl, eldob minden csomagot és rendszerváltoztatást, amelyet a telepítés óta végeztél, és törli a gép identitását: a hálózati kapcsolatokat, a gazdagépkulcsokat és mindent. Ami visszajön, az az első indítás varázslója, készen arra, hogy új tulajdonosa megadja a saját nevét és jelszavát, amely a meghajtót is feloldja, ha az titkosított.

Három dolgot tudj előtte:

- Úgy működik, hogy visszaállítja a telepítő által készített alap [pillanatképet](48-system-snapshots.md), így csak az Omarchy ISO-ról telepített gépeken érhető el.
- A gyári visszaállítás nem biztonságos törlés. Titkosítatlan meghajtón törli a fájljaidat, titkosított meghajtón pedig megváltoztatja a jelszót anélkül, hogy újratitkosítaná, ami ott volt. Ha az adatok érzékenyek voltak, használd a meghajtó gyártójának biztonságos törlési eljárását az újratelepítés és a gép átadása előtt.
- Ha bekapcsoltad a Secure Bootot, [kapcsold ki](#turn-off-secure-boot) a visszaállítás előtt. Egy olyan gép, amelyet Secure Boot miatt systemd-bootra állítottak át, visszatér az eredeti rendszerbetöltőjéhez, így következő tulajdonosa az elejétől állítja be a Secure Bootot.

## Aláírókulcsok

Minden Omarchy ISO és csomag alá van írva, így ellenőrizheted, hogy amit letöltöttél, az az, amit az Omarchy közzétett. Az összes ISO-aláírás és Omarchy tárolócsomag nyilvános kulcsa a `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ellenőrzés az openpgp.org oldalon](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Az `omarchy/omarchy-keyring` csomag is tartalmazza, és így jut el hozzád minden jövőbeli kulcsváltoztatás.

Bármely ISO-kiadás aláírását úgy találod meg, hogy `.sig` kiterjesztést adsz az URL-jéhez, például `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vagy `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. A kínai kiadás ISO-i ehelyett `omarchy-cn` előtaggal kezdődnek, például `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

A Secure Boot arra készteti a számítógépedet, hogy ellenőrizze, a rendszerbetöltő (az Omarchyt indító kis program) és a kernel alá van-e írva, mielőtt elindítja őket, így semmi manipulált nem töltődhet be rendszerindításkor. Nem kell a mindennapi használathoz, de egyes játékoknak igen, például a [Fortnite](23-gaming.md#fortnite)-nak.

A legtöbb Intel és AMD PC-n működik, valamint UEFI ARM64 gépeken TPM 2.0-val, ARM SMMU-val és az aláírt ARM64 kernellel (`linux-omarchy-efi-signed`, például a támogatott Snapdragon laptopokon). Nem érhető el Mac gépeken, Raspberry Pi-n, Steam Decken, vagy TPM 2.0 vagy UEFI Secure Boot kulcskezelés nélküli ARM gépeken.

A legegyszerűbb beállítási mód az Omarchy menü _Setup > Security > Secure Boot_ menüpontja (`Super + Space`), amely végigvezet a beállításon, és minden újraindítás után újra megnyílik. Ha az a menüpont nincs ott, a Secure Boot nem érhető el ezen a telepítésen. Az alábbi lépések ugyanazt jelentik kézzel elvégezve. MSI alaplapokon ellenőrizd a firmware-előbeállítást is a [Secure Boot bekapcsolása](#turn-on-secure-boot) 4. lépésében.

Több lépés történik az UEFI-beállításaidban, azon a firmware-beállító képernyőn, amelyet korábban BIOS-nak hívtak. A `systemctl reboot --firmware-setup` egyenesen oda indít újra.

### Mielőtt elkezdenéd

Tudd, miről mondasz le:

- A hibernálás nem működik, amíg a Secure Boot be van kapcsolva.
- Egyes régebbi pillanatképek nem állíthatók vissza.

Ezután ellenőrizd ezek mindegyikét:

- **Windows BitLockerrel?** [Függeszd fel a BitLockert](#windows-and-bitlocker), mielőtt bármit megváltoztatnál az UEFI-beállításaidban.
- **Naprakész?** Futtasd az `omarchy update` parancsot, és indíts újra, ha kéri.
- **Be van kapcsolva a TPM 2.0 és az IOMMU?** Az UEFI-beállításaidban kapcsold be a **TPM 2.0**-t, a számítógépedben lévő biztonsági chipet (gyakran Intel PTT vagy AMD fTPM néven), és az **IOMMU**-t, amely elkeríti, mit érhetnek el az eszközök a memóriában (Intel VT-d vagy AMD-Vi).
- **Tudod törölni a Secure Boot kulcsokat?** Az UEFI-beállításaidnak engedniük kell. Egyes laptopok, például sok Razer Blade, nem engedik, és még nem tudják használni a Secure Bootot.
- **Még mindig Limine-t használsz MBR lemezzel?** Mielőtt az Omarchy át tudna váltani systemd-bootra a Secure Boothoz, az EFI rendszerpartíciót tartalmazó lemeznek GPT-t kell használnia. A váltás megáll, mielőtt változtatást végezne, ha MBR-t (`dos`) talál.
- **Melyik rendszerbetöltő?** Futtasd az `omarchy boot backend` parancsot. Ha azt mondja, `limine`, a menüt kell használnod az alábbi lépések helyett, mert először átállítja a számítógépedet systemd-bootra, arra a rendszerbetöltőre, amelyre a Secure Bootnak szüksége van. Ez két újraindítást igényel, és nem vonható vissza. Az átállás törli a régebbi pillanatképeidet, és a Windows lekerülhet a boot menüből, ezért győződj meg róla, hogy a számítógéped saját boot menüje el tudja indítani a Windowst, mielőtt elkezded.

### A Secure Boot bekapcsolása

1. Ellenőrizd, készen áll-e a számítógéped.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ha semmit sem ír ki, készen állsz. Ha problémát jelez, javítsd ki (lásd a [Hibaelhárítást](#troubleshooting)), és futtasd újra az ellenőrzést.

2. Ha már beállítottad az Omarchy Secure Bootot és megtartottad a kulcsait, vagy az `sbctl` segítségével kezeled a kulcsaidat, ugorj a 3. lépésre. Ha más egyedi Secure Boot kulcsokra támaszkodsz, állj meg itt, és egyeztess azzal, aki azokat a kulcsokat kezeli. Megváltoztatásuk megakadályozhatja egy másik operációs rendszer indulását. Egyébként indíts újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, és kövesd az alábbi, a firmware-edre vonatkozó lépéseket a Setup Mode-ba lépéshez. Mentsd el a végső változtatásaidat, és indítsd el az Omarchyt.

3. Vissza az Omarchyban iratkozz fel a Secure Boot kulcsokra:

   ```bash
   sudo omarchy boot secure enable
   ```

   A Snapdragon X2 HP OmniBook Ultra 14 gépen indíts újra egyenesen az UEFI-beállításokba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** beállítást **Enabled** értékre az Omarchy indítása előtt. A **Clear All Secure Boot Keys** utáni első indításkor a HP firmware egyszer törölheti az újonnan feliratkozott kulcsokat (akkor is, ha közvetlenül az UEFI-be lépsz); ha az UEFI továbbra is azt mutatja, **Platform Key: Not Enrolled**, lépj ki mentés nélkül, iratkozz fel még egyszer, majd engedélyezd a **Secure Boot** beállítást az UEFI-ben. Más modelleken indíts újra normálisan.

4. A legtöbb számítógép ezután magától bekapcsolja a Secure Bootot. Ha a tiéd nem, kapcsold be az UEFI-beállításaidban. ASUS alaplapokon állítsd az **OS Type** beállítást is **Windows UEFI Mode** értékre.

   MSI alaplapokon, ha az UEFI-beállításaidban van **Secure Boot Preset** opció, győződj meg róla, hogy **Maximum Security** értékre van állítva, még akkor is, ha a Secure Boot automatikusan bekapcsolt. Tedd ezt meg, mielőtt folytatnád a BitLockert, ha felfüggesztetted. A **Hardware/OS Compatibility** előbeállítás engedélyezhet olyan bootösszetevőket, amelyek sikertelenül esnek át az aláírás-ellenőrzésen.

5. Ellenőrizd, hogy működik. Minden sornak azt kell mondania, `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ha felfüggesztetted a BitLockert, indítsd el a Windowst, és [kapcsold vissza](#windows-and-bitlocker).

### A Secure Boot kulcsok törlése

Használd a firmware-edre vonatkozó lépéseket a Setup Mode-ba lépéshez. Más márkáknál válaszd azt az opciót, amely törli az **összes** Secure Boot kulcsot. Csak akkor válaszd a **Restore Factory Keys** lehetőséget, amikor azok a lépések azt írják. Kerüld a **Reset All Keys** és a **Reset BIOS Defaults** lehetőségeket. A menünevek modellekként eltérnek, ezért nézd meg a számítógéped kézikönyvét, ha nem találod az opciót.

| Márka | Hol találod |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: engedélyezd a **Custom Mode** módot, majd a **Delete All Keys** lehetőséget. Hagyd bekapcsolva a Custom Mode-ot. InsydeH2O _Security_ menüvel rendelkező modelleken (például az XPS 13 DX13260), állítsd a **Secure Boot** beállítást **Enabled** értékre, a **Select Secure Mode** beállítást **Audit Mode** értékre, majd az _Expert Key Management_ alatt engedélyezd a **Custom Mode** módot, és állítsd a **Delete all Keys** beállítást **YES** értékre; fogadj el minden, az újraindításkor megjelenő megerősítő kódot. Lásd a [Hibaelhárítást](#troubleshooting). Ha azután a képernyő fekete marad indításkor egy grafikus kártyával rendelkező asztali gépen, dugd a monitort az alaplapba helyette. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Egyes modelleken a **Reset to Setup Mode** nem törli mindet. |
| **ASUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, kapcsold ki a **Provision Factory Default Keys** beállítást, majd _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd _Key Management > Reset to Setup Mode_. Válaszolj nemmel, ha felajánlja a **Reset without saving** lehetőséget. |
| **ASRock** | _Security > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (vagy _Boot Options_ OmniBookon): **Clear All Secure Boot Keys**, majd erősítsd meg újraindításkor. |
| **Framework** | _Security > Secure Boot > PK Options_: töröld csak a **Platform Key (PK)** kulcsot. A PK törlése közben hagyd az **Enforce Secure Boot** beállítást úgy, ahogy van. Kerüld az **Erase all Secure Boot Settings** lehetőséget, amely az érintett firmware-en elrejtheti a Secure Boot állapotát a Linux elől. Ha már törölted a kulcsokat, kapcsold ki az **Enforce Secure Boot** beállítást, válaszd a **Restore Secure Boot to Factory Settings** lehetőséget, majd ments és indítsd el egyszer az Omarchyt. Térj vissza a firmware-be a PK törléséhez, és hagyd az **Enforce Secure Boot** beállítást kikapcsolva, amíg az Omarchy fel nem iratkozza a kulcsait. A feliratkozás és újraindítás után kapcsold vissza az **Enforce Secure Boot** beállítást az UEFI-ben, ha a Secure Boot kikapcsolva marad. |

### Windows és BitLocker

A BitLocker a Windows lemeztitkosítása, és kérheti a helyreállítási kulcsát, amikor a bootbeállítás megváltozik. Így ha a Windowst is használod BitLockerrel, függeszd fel, amíg beállítod a Secure Bootot. (A felfüggesztés itt elég. Az Omarchy Windows mellé telepítése más: ahhoz a BitLockert [teljesen ki kell kapcsolni](04-dual-boot-install.md#bitlocker).)

Először mentsd el a 48 számjegyű helyreállítási kulcsodat máshová, mint ez a számítógép. Ezután, mielőtt bármilyen UEFI-beállítást megváltoztatnál, nyiss terminált rendszergazdaként a Windowsban, és futtasd:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Amikor készen állsz a BitLocker visszakapcsolására, indítsd el a Windowst a számítógéped saját boot menüjéből, és futtasd ezt egy rendszergazdai terminálban.

```powershell
manage-bde -protectors -enable C:
```

### A Secure Boot kikapcsolása

1. Ha a Windowst BitLockerrel használod, először [függeszd fel](#windows-and-bitlocker).
2. Indíts újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** beállítást **Disabled** értékre.
3. Vissza az Omarchyban futtasd:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ha felfüggesztetted a BitLockert, indítsd el a Windowst, és [kapcsold vissza](#windows-and-bitlocker).

### Hibaelhárítás

| Probléma | Javítás |
|---|---|
| Az ellenőrzés DKMS modulokat említ | A DKMS modulok olyan illesztőprogramok, amelyeket a számítógéped maga épített, és a Secure Boot nem tudja betölteni azokat. Távolítsd el az általa megnevezett `-dkms` csomagot és annak megmaradt mappáját a `/var/lib/dkms` könyvtárban, vagy cseréld le az Omarchy aláírt verziójára, például az `linux-omarchy-nvidia-open` csomagra az `nvidia-open-dkms` helyett. Xbox kontrollerekhez futtasd az `omarchy install gaming xbox-controllers` parancsot. Az aláírt illesztőprogramokhoz az `linux-omarchy` kell, hogy legyen az egyetlen kerneled, és ne legyen visszatartva a frissítésektől. |
| Hiányzik a TPM 2.0 | Kapcsold be a **TPM 2.0**-t (Intel PTT vagy AMD fTPM) az UEFI-beállításaidban. Ha van PCR bank beállítás, válaszd a **SHA-256** lehetőséget. |
| Az IOMMU nem érhető el | Kapcsold be az **Intel VT-d** vagy az **AMD-Vi** beállítást az UEFI-beállításaidban. |
| `iommu.passthrough=0 missing or overridden` | Futtasd a `sudo omarchy boot rebuild` parancsot, és indíts újra. |
| `immutable` kulcshiba a feliratkozás során | Egy meglévő firmware-kulcs akadályozhatja a feliratkozást. Ha új kulcsokkal állítod be, kövesd a [firmware-edre vonatkozó utasításokat](#clearing-secure-boot-keys) a Setup Mode-ba lépéshez. |
| A beállítás folyamatosan arra kér, hogy töröld a kulcsokat, vagy az UEFI csak **Audit Mode** módot kínál | Az érintett Dell firmware-en törölj minden Secure Boot kulcsot, és válaszd az **Audit Mode** módot az UEFI-ben. Az XPS 13 DX13260 InsydeH2O firmware-en (_Security_ fül), állítsd a **Secure Boot** beállítást **Enabled** értékre, a **Select Secure Mode** beállítást **Audit Mode** értékre, majd az _Expert Key Management_ alatt állítsd a **Custom Mode** beállítást **Enabled** értékre és a **Delete all Keys** beállítást **YES** értékre, és fogadd el az újraindításkor megjelenő megerősítő kódot. A Secure Boot kikényszerítése kikapcsolva marad, amíg a firmware Audit Mode-ban van. Indítsd el az Omarchyt, és nyisd meg a _Setup > Security > Secure Boot_ menüpontot. Válaszd a **Re-enroll Secure Boot keys** lehetőséget, ha felajánlja, majd erősítsd meg az **Enable Secure Boot now?** kérdést, és kövesd a varázsló újraindítási utasításait. |
| `SecureBoot=0` újraindítás után | Kapcsold be a **Secure Boot** beállítást az UEFI-beállításaidban. ASUS alaplapokon állítsd az **OS Type** beállítást is **Windows UEFI Mode** értékre. |
| `extra signature` hiba | Egy másik eszköz, például az `sbctl sign`, újra aláírta az Omarchy bootfájljait. Futtasd a `sudo omarchy boot secure status` parancsot, és használd a `sudo sbctl remove-file <path>` parancsot minden, az `sbctl tracking` sorban felsorolt útvonalhoz. Ha a hiba a kernelt nevezi meg, telepítsd újra a `sudo pacman -S linux-omarchy` paranccsal. Ha a rendszerbetöltőt nevezi meg, futtasd a `sudo pacman -S systemd-boot-omarchy-signed` parancsot. Ezután futtasd a `sudo omarchy boot rebuild` parancsot. Ne használd az `sbctl sign` parancsot az Omarchy fájljain. |
| A gyári visszaállítás vagy a pillanatkép visszaállítása nem hajlandó futni | Először [kapcsold ki a Secure Bootot](#turn-off-secure-boot). |
