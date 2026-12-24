# Biztonság

Az Omarchy rendkívül komolyan veszi a biztonságot. Ez egy olyan operációs rendszer, amelyet _Valódi Munkára_ használhatsz a _Valódi Világban_, ahol egy laptop elvesztése nem vezethet biztonsági vészhelyzethez. Alapból, anélkül, hogy bármit be kellene állítanod:

- **A jelenlegi Omarchy ISO titkosítja a rendszeredet és a fájljaidat.** A LUKS-t használja, a szabványos Linux-lemeztitkosítást. A lemezjelszavad védi a fájljaidat, ha a számítógéped elveszik vagy ellopják. A régebbi telepítések titkosítás nélkül készülhettek.
- **A tűzfal be van kapcsolva.** Minden bejövő forgalom blokkolva van, kivéve azt a keveset, amelyre egy otthoni hálózatnak szüksége van. Lásd [a tűzfalat](#the-firewall).
- **A biztonsági javítások gyorsan érkeznek.** Az Arch, az a disztribúció, amelyre az Omarchy épül, gördülő disztribúció, így bármely sebezhetőség javítása elérhető, amint becsomagolták. Futtasd az `omarchy update` parancsot, és már meg is van.
- **A szoftvereid forrásainak listája rövid.** Lásd [honnan származik a szoftvered](#where-your-software-comes-from).

E fejezet további része arról szól, mit változtathatsz meg: a jelszavaidat, azt, mikor kérdez rájuk a gép, hogyan adhatsz tovább egy gépet, és a Secure Bootot. Az ujjlenyomatos és FIDO2 bejelentkezéshez lásd a [hardveres hitelesítést](38-hardware-authentication.md).

## A jelszavaid megváltoztatása

Egy titkosított telepítésnek két jelszava van: az egyik rendszerindításkor oldja fel a meghajtót, a másik a bejelentkezéshez és a `sudo` használatához kell. A telepítő azonosra állítja őket, az Omarchy menüben (`Super + Space`) pedig az _Update > Password_ mindkettőt együtt változtatja meg, így azonosak maradnak. Rákérdez a jelenlegi meghajtójelszóra, majd az újra, megváltoztatja a meghajtóét, azután ahhoz igazítja a bejelentkezési jelszavadat.

- Meghajtótitkosítás nélküli gépen csak a bejelentkezési jelszavadat változtatja meg.
- Ha egy változtatás megszakad, futtasd újra az _Update > Password_ lehetőséget. Rákérdez arra a jelszóra, amely most feloldja a meghajtót, befejezi a változtatást, és arra állítja a bejelentkezési jelszavadat.
- Egy másik titkosított meghajtó jelszavának megváltoztatásához futtasd az `omarchy drive password` parancsot egy terminálban.

## Jelszó nélküli sudo

Néha azt akarod, hogy a `sudo` ne kérdezzen többé, leggyakrabban akkor, amikor egy AI agent hosszú szakaszon át végez rendszerfeladatokat helyetted. A _Setup > Security > Passwordless Sudo_ kapcsolja be ezt, és bekapcsolva is marad, újraindítások után is, amíg ki nem kapcsolod. Egy piros figyelmeztető ikon ül végig a többi jelző mellett a felső sávban. Kattints rá, vagy futtasd újra a parancsot, hogy kikapcsold a jelszó nélküli sudo használatát. Terminálból ez az `omarchy security passwordless sudo`.

Ha a parancs engedélyezési vagy takarítási hibát jelez, oldd meg azt, mielőtt újra próbálkoznál: a hiba nem azt jelenti, hogy a jelszó nélküli sudo ki van kapcsolva.

Nézz szembe ezzel tisztán: amíg be van kapcsolva, bármi, ami a felhasználódként fut, bármit megtehet rootként, kérdés nélkül. Pontosan ez a lényege, és pontosan ez a kockázata is.

## Lemezzár

TPM 2.0 biztonsági chippel rendelkező számítógépen a _Setup > Security > Disk Lock_ ehhez a számítógéphez köti a titkosított lemezedet. Indításkor továbbra is ugyanazt a lemezjelszót írod be, de az csak a chippel együtt működik, így aki kiveszi vagy lemásolja a lemezt, nem tudja egyedül a jelszóval megnyitni. Egy új telepítés ezt általában magától bekapcsolja, ha a számítógép támogatja, de kikapcsolva hagyja egy általad előkészített titkosított lemezen.

A bekapcsolásakor helyreállítási kulcsot kapsz, kivéve, ha a lemeznek már van ilyenje. Mentsd el a jelszókezelődbe: ez nyitja meg a lemezt, ha a chipet valaha alaphelyzetbe állítják vagy kicserélik. A kikapcsoláshoz válaszd újra a Disk Lock lehetőséget; ezt meg kell tenned, mielőtt a lemezt másik számítógépbe tennéd vagy kicserélnéd az alaplapot. Terminálban az `omarchy security tpm` ugyanezt teszi.

## Jelszó nélküli bejelentkezés

Egyes gépeknek úgy kell elindulniuk, hogy senki sincs ott, aki beírná a lemezjelszót: egy távoli gépnek, egy otthoni szervernek, vagy egy olyan gépnek, amelyet egy agentnek adtál át. A _Setup > Security > Passwordless Login_ egy, a lemezt feloldó kulcsot tesz a boot image-be, így a gép egyenesen az asztalodra indul. Alvó állapotból ébredve sem kérdezi többé a jelszavadat. Bekapcsolva marad, egy piros figyelmeztető ikonnal a felső sávban, amíg rá nem kattintasz arra az ikonra, vagy újra nem futtatod a kikapcsoláshoz, ami eltávolítja a kulcsot a lemezről.

Amíg be van kapcsolva, a titkosítás többé nem védi a gépet attól, aki elviszi: a kulcs vele utazik. Csak addig tartsd bekapcsolva, amíg szükséged van rá. (Az ilyen gépek felügyelet nélküli telepítéséhez lásd a [felügyelet nélküli telepítéseket](06-unattended-installs.md).)

## SSH-kulcsok

Minden TPM-mel, a legtöbb laptopba 2016 óta beépített biztonsági chippel rendelkező számítógépnek lehet saját SSH-kulcsa, amely ahhoz a chiphez kötődik. Soha nem másolódik semmi titkos a számítógépeid között, és egy laptop elvesztése egyetlen kulcs eltávolítását jelenti. Futtasd az `omarchy security ssh key` parancsot e számítógép nyilvános kulcsának megtekintéséhez. Első alkalommal létrehoz egyet.

A kulcs jelmondat vagy kérdés nélkül működik, a fájlja pedig minden más gépen használhatatlan, így nem másolható le és használható máshol. Egy program, amely ezen a számítógépen a nevedben fut, futás közben továbbra is használhatja. A TPM-kulcsok ECDSA kulcsok, nem Ed25519, amit a GitHub és az OpenSSH is elfogad.

TPM nélküli számítógép, például egy Apple Silicon Mac, nem kap kulcsot az Omarchytól. Hozz sajátot, jelmondattal.

Ahhoz, hogy a kulcsot a számítógépeid között használhasd, jelentkezz be a `gh auth login` paranccsal, hogy megjelenjen a Publish és a Revoke az SSH menüben.

1. Válaszd a _Setup > Security > SSH > Publish SSH Key to GitHub_ lehetőséget minden számítógépen, vagy futtasd az `omarchy security ssh publish` parancsot. Létrehozza a kulcsot, ha még nincs, kimásolja, és megnyitja a GitHub hozzáadásra szolgáló oldalát. Nevezd el a számítógép nevével, hogy meg tudd különböztetni őket. Ez teszi lehetővé azt is, hogy SSH-n keresztül `git push` műveletet végezz.
2. Azon a számítógépen, amelyre be akarsz jelentkezni, válaszd a _Setup > Security > SSH > Allow SSH Logins_ lehetőséget, és válaszd azt, hogy a kulcsaidat a GitHubról kéri le.
3. Amikor számítógépet adsz hozzá vagy vonulsz vissza egy géptől, válaszd a _Setup > Security > SSH > Sync SSH Keys from GitHub_ lehetőséget (vagy futtasd az `omarchy security ssh sync` parancsot) azokon, amelyekre bejelentkezel. Hozzáadja az azóta közzétett kulcsokat, és eltávolítja azokat, amelyeket töröltél a GitHubról. A kézzel hozzáadott kulcsokat békén hagyja. Minden fiók a saját GitHub-fiókazonosítójához van rögzítve, így ha valaki más valaha átveszi a felhasználónevedet, a sync inkább elutasítja a műveletet, mintsem beengedje a kulcsait. A saját fiókod átnevezése után szinkronizáld az új nevet.

Egy számítógép visszavonásához, vagy egy elvesztett gép kizárásához válaszd a _Setup > Security > SSH > Revoke SSH Key on GitHub_ lehetőséget (vagy futtasd az `omarchy security ssh revoke` parancsot). Megnyitja a GitHub kulcsaidat tartalmazó oldalát, és megmutatja e számítógép ujjlenyomatát, hogy a megfelelőt törölhesd, majd szinkronizálj a 3. lépésben leírtak szerint. Ha törlöd az utolsó kulcsot a GitHub-fiókodon, a sync inkább elutasítja a műveletet, mintsem kizárjon, ezért kézzel távolítsd el annak `github:` sorát a `~/.ssh/authorized_keys` fájlból.

Ha egy szinkronizált fiók minden kulcsa már rendelkezik helyi SSH-korlátozásokkal, a sync a GitHub-fiókazonosítóját egy `# omarchy-ssh-sync` megjegyzésben rögzíti a `~/.ssh/authorized_keys` fájlban. Távolítsd el azt a megjegyzést, hogy leállítsd a szinkronizálást, miközben megtartod a korlátozott kulcsaidat.

A GitHub eltávolítja azokat a kulcsokat, amelyeket egy éve nem használtak vele. Egy számítógép, amely csak a többi számítógépedre jelentkezik be, így fog kiesni, és a következő sync eltávolítja a hozzáférését.

## SSH-agent

TPM-mel rendelkező számítógépen az Omarchy alapból futtat egy SSH agentet: a TPM agentet, amely e számítógép kulcsát tartja. A `ssh-add` paranccsal hozzáadott más kulcsok az OpenSSH saját, mögötte lévő agentjéhez kerülnek, így egyetlen agent szolgálja ki mindkettőt, és egy kulcs jelmondatát bejelentkezésenként egyszer írod be.

Ha korábban a régebbi gcr agentet állítottad be, az Omarchy békén hagyta. Az átálláshoz válaszd a _Setup > Security > SSH > Switch SSH to TPM_ lehetőséget, majd jelentkezz ki és vissza. Létrehozza e számítógép kulcsát, és ha a `~/.ssh/config` a gcr-hez küldi az ssh-t, azt a sort a TPM agentre mutatja át, a régi fájlt pedig `~/.ssh/config.bak` néven megtartja. Minden bejelentkezés után futtasd az `ssh-add path/to/private-key` parancsot egy olyan kulcs feloldásához, amelyet a gcr korábban a kulcstartódból oldott fel.

Ha az 1Passwordöt használod SSH-hoz, annak `IdentityAgent` sora a `~/.ssh/config` fájlban e számítógép kulcsa mellett küldi el az ssh-t, és az `omarchy security ssh key` ezt jelzi is. Távolítsd el azt a sort a TPM-kulcs használatához, vagy tartsd meg mindkettőt: a `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` megmutatja, hogyan érheti el a TPM agent az 1Password kulcsait is.

## A tűzfal

A tűzfal alapból be van kapcsolva, és minden bejövő forgalmat blokkol, néhány kivétellel:

| Beengedve | Miért |
| --- | --- |
| 53317-es port | [LocalSend](https://localsend.org/) fájlmegosztás |
| Multicast DNS (5353-as port) | Lehetővé teszi, hogy a hálózatodon lévő nyomtatók és más eszközök megtalálják egymást. A számítógéped nevét is bejelenti ott. |
| Ping, DHCP és UPnP-felderítés | Az UFW szabványos engedélyei, beleértve a cím lekérését a routeredtől |
| Docker konténerek DNS-lekérdezései | Csak a Docker bridge címén (172.17.0.1), a számítógép saját feloldójánál fogadja el, azokból a privát címtartományokból, amelyeket a Docker a konténereinek ad |

Két további dolog is le van zárva, amelyekről azt várhatnád, hogy nyitva vannak:

- **Az SSH ki van kapcsolva**, amíg be nem kapcsolod a _Setup > Security > SSH > Allow SSH Logins_ útvonalon, ami engedélyezi az SSH-kulcsodat, kikapcsolja a jelszavas bejelentkezéseket, és csak ezután nyitja meg a 22-es portot (brute force ellen sebességkorlátozással). Ugyanebben a menüben a _Stop SSH Logins_ kapcsolja ki újra.
- **A Docker nem nyithat véletlenül portokat a világ felé.** Az Omarchy a [ufw-docker](https://github.com/chaifeng/ufw-docker) beállítást használja, hogy a konténereid ne legyenek kitéve.

## Honnan származik a szoftvered

Alapból az Omarchy csak az Arch saját core/extra/multilib tárolóiból származó csomagokra támaszkodik (ARM gépeken az Arch Linux ARM tárolóira) és a saját Omarchy Package Repository tárolójára. Telepíthetsz szoftvert az AUR-ból, de az alaptelepítés nem teszi. Csak néhány választható telepítés, például a harmadik féltől származó böngészők, húz be onnan.

Az Omarchy terjesztési infrastruktúrája (az ISO-k, az Omarchy csomagok, az Arch mirror) a Cloudflare CDN-jén fut, annak DDoS-védelme mögött, ami elérhetően tartja. Minden alá van írva, lásd az [aláírókulcsokat](#signing-keys).

## Egy már használt gép továbbadása

Ha valaki másnak adod át a gépedet, nem kell újratelepítened. Futtasd a _Remove > Factory Reset_ lehetőséget az Omarchy menüben, megerősítésként írd be a `reset` szót, kérésre add meg a meghajtótitkosítási jelszavadat, és indítsd újra a gépet.

Ez töröl minden felhasználói fiókot és mindent a `/home` könyvtárban, eldob minden csomagot és rendszerváltoztatást, amelyet a telepítés óta tettél, és törli a gép identitását: a hálózati kapcsolatokat, a host kulcsokat és mindent. Ami ezután elindul, az az első indításkor megjelenő telepítővarázsló, készen arra, hogy az új tulajdonosa megadja a saját nevét és egy jelszót, ami a meghajtót is feloldja, ha az titkosított.

Három dolgot tudj meg előtte:

- Úgy működik, hogy visszaállítja az alap [snapshotot](48-system-snapshots.md), amelyet a telepítő készít, így csak az Omarchy ISO-ról telepített gépeken érhető el.
- A gyári visszaállítás nem biztonságos törlés. Titkosítatlan meghajtón törli a fájljaidat, titkosított meghajtón pedig megváltoztatja a jelszót anélkül, hogy újra titkosítaná, ami ott volt. Ha az adatok érzékenyek voltak, használd a meghajtó gyártójának biztonságos törlési eljárását, mielőtt újratelepíted és továbbadod a gépet.
- Ha bekapcsoltad a Secure Bootot, a visszaállítás előtt [kapcsold ki](#turn-off-secure-boot). Egy gép, amelyet a Secure Boot miatt systemd-bootra állítottak át, visszatér az eredeti bootloaderéhez, így a következő tulajdonosa az elejétől állítja be a Secure Bootot.

## Aláírókulcsok

Minden Omarchy ISO és csomag alá van írva, így ellenőrizheted, hogy amit letöltöttél, az az, amit az Omarchy közzétett. Minden ISO-aláírás és Omarchy repo csomag nyilvános kulcsa a `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ellenőrizd az openpgp.org oldalon](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Az `omarchy/omarchy-keyring` csomag is tartalmazza, és ezen keresztül jut el minden jövőbeli kulcsváltás a gépedre.

Bármely ISO-kiadás aláírását megtalálod, ha az URL-jéhez hozzáadod a `.sig` kiterjesztést, például `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vagy `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. A kínai kiadás ISO-i ehelyett `omarchy-cn` előtaggal kezdődnek, például `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

A Secure Boot arra készteti a számítógépedet, hogy ellenőrizze, a bootloader (az a kis program, amely elindítja az Omarchyt) és a kernel alá van-e írva, mielőtt elindítaná őket, így semmi manipulált nem töltődhet be indításkor. A mindennapi használathoz nincs rá szükséged, de egyes játékoknak igen, például a [Fortnite](23-gaming.md#fortnite) játéknak.

A legtöbb Intel és AMD PC-n működik, valamint UEFI ARM64 gépeken TPM 2.0-val, ARM SMMU-val és az aláírt ARM64 kernellel (`linux-omarchy-efi-signed`, például a támogatott Snapdragon laptopokon). Nem érhető el Mac gépeken, a Raspberry Pi eszközön, a Steam Decken, a HP ZBook Ultra G3a 16 eszközön, vagy TPM 2.0 vagy UEFI Secure Boot kulcskezelés nélküli ARM gépeken. A ZBooknak olyan alvási kerülőmegoldásra van szüksége, amely ütközik a Secure Boottal.

A legegyszerűbben az Omarchy menüben (`Super + Space`) a _Setup > Security > Secure Boot_ útvonalon állíthatod be, ami végigvezet a beállításon, és minden újraindítás után újra megnyílik. Ha az a menüpont nincs ott, a Secure Boot nem érhető el ezen a telepítésen. Az alábbi lépések ugyanazt teszik kézzel elvégezve. MSI alaplapokon ellenőrizd a firmware előbeállítását is [A Secure Boot bekapcsolása](#turn-on-secure-boot) rész 4. lépésében.

Több lépés az UEFI-beállításaidban történik, azon a firmware-beállító képernyőn, amelyet régen BIOS-nak hívtak. A `systemctl reboot --firmware-setup` egyenesen oda indít újra.

### Mielőtt elkezded

Tudd, miről mondasz le:

- A hibernálás nem működik, amíg a Secure Boot be van kapcsolva.
- Egyes régebbi snapshotok nem állíthatók vissza.

Ezután ellenőrizd ezek mindegyikét:

- **Windows BitLockerrel?** [Függeszd fel a BitLockert](#windows-and-bitlocker), mielőtt bármit megváltoztatnál az UEFI-beállításaidban.
- **Naprakész?** Futtasd az `omarchy update` parancsot, és indíts újra, ha kéri.
- **A TPM 2.0 és az IOMMU be van kapcsolva?** Az UEFI-beállításaidban kapcsold be a **TPM 2.0**-t, a számítógéped biztonsági chipjét (gyakran Intel PTT vagy AMD fTPM néven) és az **IOMMU**-t, ami elkeríti, mit érhetnek el az eszközök a memóriában (Intel VT-d vagy AMD-Vi).
- **Tudod törölni a Secure Boot kulcsokat?** Az UEFI-beállításaidnak engedniük kell. Egyes laptopok, például sok Razer Blade, nem engedik, és még nem tudják használni a Secure Bootot.
- **Még Limine-t használsz MBR lemezzel?** Mielőtt az Omarchy át tudna váltani systemd-bootra a Secure Boothoz, az EFI rendszerpartíciódnak helyet adó lemeznek GPT-t kell használnia. A váltás megáll, mielőtt változtatna bármin, ha MBR-t (`dos`) talál.
- **Melyik bootloader?** Futtasd az `omarchy boot backend` parancsot. Ha azt mondja, `limine`, akkor az alábbi lépések helyett a menüt kell használnod, mert az először átállítja a számítógépedet systemd-bootra, arra a bootloaderre, amelyre a Secure Bootnak szüksége van. Ez két újraindítást igényel, és nem vonható vissza. Az átállás törli a régebbi snapshotjaidat, és a Windows lekerülhet a boot menüből, ezért kezdés előtt győződj meg róla, hogy a számítógéped saját boot menüje el tudja indítani a Windowst.

### A Secure Boot bekapcsolása

1. Ellenőrizd, készen áll-e a számítógéped.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ha semmit sem ír ki, készen állsz. Ha problémát jelez, javítsd ki (lásd a [Hibaelhárítást](#troubleshooting)), és futtasd újra az ellenőrzést.

2. Ha már beállítottad az Omarchy Secure Bootot és megtartottad a kulcsait, vagy a kulcsaidat a `sbctl` segítségével kezeled, ugorj a 3. lépésre. Ha más egyéni Secure Boot kulcsokra támaszkodsz, állj meg itt, és egyeztess azzal, aki azokat a kulcsokat kezeli. A törlésük megakadályozhatja egy másik operációs rendszer indulását. Egyébként indíts újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, töröld az összes Secure Boot kulcsot az alábbi táblázat szerint, majd ments és lépj ki.

3. Vissza az Omarchyban, írasd be a Secure Boot kulcsokat:

   ```bash
   sudo omarchy boot secure enable
   ```

   A Snapdragon X2 HP OmniBook Ultra 14 esetén indíts újra egyenesen az UEFI-beállításokba a `systemctl reboot --firmware-setup` paranccsal, és az Omarchy indítása előtt állítsd a **Secure Boot** értékét **Enabled** értékre. A **Clear All Secure Boot Keys** utáni közvetlen első indításkor a HP firmware egyszer törölheti az újonnan beírt kulcsokat (még akkor is, ha közvetlenül az UEFI-be lépsz be); ha az UEFI továbbra is azt mutatja, **Platform Key: Not Enrolled**, lépj ki mentés nélkül, írasd be még egyszer, majd engedélyezd a **Secure Boot** lehetőséget az UEFI-ben. Más modelleken indíts újra normálisan.

4. A legtöbb számítógép ezután magától bekapcsolja a Secure Bootot. Ha a tiéd nem, kapcsold be az UEFI-beállításaidban. ASUS alaplapokon az **OS Type** értékét is állítsd **Windows UEFI Mode** értékre.

   MSI alaplapokon, ha az UEFI-beállításaidban van **Secure Boot Preset** opció, győződj meg róla, hogy **Maximum Security** értékre van állítva, még akkor is, ha a Secure Boot automatikusan bekapcsolt. Ezt tedd meg a BitLocker folytatása előtt, ha felfüggesztetted. A **Hardware/OS Compatibility** előbeállítás engedélyezhet olyan boot komponenseket, amelyek nem felelnek meg az aláírás-ellenőrzéseken.

5. Ellenőrizd, hogy működik-e. Minden sornak azt kell mondania, `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ha felfüggesztetted a BitLockert, indítsd el a Windowst, és [kapcsold vissza](#windows-and-bitlocker).

### A Secure Boot kulcsok törlése

Azt az opciót válaszd, amely az **összes** kulcsot törli. Ne a **Restore Factory Keys**, a **Reset All Keys** vagy a **Reset BIOS Defaults** lehetőséget válaszd. A menünevek modellenként eltérnek, ezért nézd meg a számítógéped kézikönyvét, ha nem találod.

| Márka | Hol találod |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: engedélyezd a **Custom Mode** módot, majd a **Delete All Keys** lehetőséget. Hagyd bekapcsolva a Custom Mode módot. Az InsydeH2O _Security_ menüvel rendelkező modelleken (például az XPS 13 DX13260 esetén) állítsd a **Secure Boot** értékét **Enabled** értékre, a **Select Secure Mode** értékét **Audit Mode** értékre, majd az _Expert Key Management_ alatt engedélyezd a **Custom Mode** módot, és állítsd a **Delete all Keys** értékét **YES** értékre; fogadd el az újraindításkor megjelenő megerősítő kódot. Lásd a [Hibaelhárítást](#troubleshooting). Ha ezután egy grafikus kártyával rendelkező asztali gépen indításkor fekete marad a képernyő, dugd a monitort az alaplapba. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Egyes modelleken a **Reset to Setup Mode** nem törli mindet. |
| **ASUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** értékét **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: állítsd a **Secure Boot Mode** értékét **Custom** értékre, kapcsold ki a **Provision Factory Default Keys** lehetőséget, majd _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** értékét **Custom** értékre, majd _Key Management > Reset to Setup Mode_. Válaszolj nemmel, ha felajánlja a **Reset without saving** lehetőséget. |
| **ASRock** | _Security > Secure Boot_: állítsd a **Secure Boot Mode** értékét **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (vagy OmniBookon a _Boot Options_): **Clear All Secure Boot Keys**, majd erősítsd meg újraindításkor. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Hagyd bekapcsolva az **Enforce Secure Boot** lehetőséget. |

### Windows és BitLocker

A BitLocker a Windows lemeztitkosítása, és kérheti a helyreállítási kulcsát, amikor a boot beállítás megváltozik. Ezért ha a Windowst is használod BitLockerrel, függeszd fel, amíg beállítod a Secure Bootot. (Itt a felfüggesztés elegendő. Az Omarchy Windows mellé telepítése más: ahhoz a BitLockert [teljesen ki kell kapcsolni](04-dual-boot-install.md#bitlocker).)

Először mentsd el a 48 számjegyű helyreállítási kulcsodat máshová, ne erre a számítógépre. Ezután, mielőtt bármilyen UEFI-beállítást megváltoztatnál, nyiss terminált rendszergazdaként a Windowsban, és futtasd ezt:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Amikor készen állsz a BitLocker visszakapcsolására, indítsd el a Windowst a számítógéped saját boot menüjéből, és futtasd ezt egy rendszergazdai terminálban.

```powershell
manage-bde -protectors -enable C:
```

### A Secure Boot kikapcsolása

1. Ha a Windowst BitLockerrel használod, először [függeszd fel](#windows-and-bitlocker).
2. Indíts újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** értékét **Disabled** értékre.
3. Vissza az Omarchyban futtasd ezt:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ha felfüggesztetted a BitLockert, indítsd el a Windowst, és [kapcsold vissza](#windows-and-bitlocker).

### Hibaelhárítás

| Probléma | Megoldás |
|---|---|
| Az ellenőrzés DKMS modulokat említ | A DKMS modulok olyan driverek, amelyeket a számítógéped maga épített, és a Secure Boot nem tudja betölteni azokat. Távolítsd el az általa megnevezett `-dkms` csomagot és annak megmaradt mappáját a `/var/lib/dkms` könyvtárban, vagy cseréld le az Omarchy aláírt verziójára, például az `nvidia-open-dkms` helyett a `linux-omarchy-nvidia-open` csomagra. Xbox kontrollerekhez futtasd az `omarchy install gaming xbox-controllers` parancsot. Az aláírt driverekhez a `linux-omarchy` kernnek kell az egyetlen kernelednek lennie, és nem szabad visszatartani a frissítésektől. |
| Hiányzik a TPM 2.0 | Kapcsold be a **TPM 2.0**-t (Intel PTT vagy AMD fTPM) az UEFI-beállításaidban. Ha van PCR bank beállítás, válaszd a **SHA-256** lehetőséget. |
| Az IOMMU nem érhető el | Kapcsold be az **Intel VT-d** vagy az **AMD-Vi** lehetőséget az UEFI-beállításaidban. |
| `iommu.passthrough=0 missing or overridden` | Futtasd a `sudo omarchy boot rebuild` parancsot, és indíts újra. |
| `immutable` kulcshiba a beírás során | Lehet, hogy a firmware csak egy kulcsot törölt. Ha új kulcsokkal állítod be, azt az opciót használd, amely az **összes** Secure Boot kulcsot törli. |
| A beállítás újra és újra a kulcsok törlését kéri, vagy az UEFI csak **Audit Mode** módot kínál | Az érintett Dell firmware-en töröld az összes Secure Boot kulcsot, és válaszd az **Audit Mode** módot az UEFI-ben. Az XPS 13 DX13260 InsydeH2O firmware-en (_Security_ fül) állítsd a **Secure Boot** értékét **Enabled** értékre, a **Select Secure Mode** értékét **Audit Mode** értékre, majd az _Expert Key Management_ alatt állítsd a **Custom Mode** értékét **Enabled** értékre és a **Delete all Keys** értékét **YES** értékre, és fogadd el az újraindításkor megjelenő megerősítő kódot. A Secure Boot kényszerítése kikapcsolva marad, amíg a firmware Audit Mode módban van. Indítsd el az Omarchyt, és nyisd meg a _Setup > Security > Secure Boot_ lehetőséget. Válaszd a **Re-enroll Secure Boot keys** lehetőséget, ha felajánlja, majd erősítsd meg az **Enable Secure Boot now?** kérdést, és kövesd a varázsló újraindítási utasításait. |
| `SecureBoot=0` újraindítás után | Kapcsold be a **Secure Boot** lehetőséget az UEFI-beállításaidban. ASUS alaplapokon az **OS Type** értékét is állítsd **Windows UEFI Mode** értékre. |
| `extra signature` hiba | Egy másik eszköz, például a `sbctl sign`, újra aláírta az Omarchy boot fájljait. Futtasd a `sudo omarchy boot secure status` parancsot, és használd a `sudo sbctl remove-file <path>` parancsot a `sbctl tracking` sorban felsorolt minden útvonalhoz. Ha a hiba a kernelt nevezi meg, telepítsd újra a `sudo pacman -S linux-omarchy` paranccsal. Ha a loadert nevezi meg, futtasd a `sudo pacman -S systemd-boot-omarchy-signed` parancsot. Ezután futtasd a `sudo omarchy boot rebuild` parancsot. Ne használd a `sbctl sign` parancsot az Omarchy fájljain. |
| A gyári visszaállítás vagy a snapshot visszaállítása nem hajlandó futni | Először [kapcsold ki a Secure Bootot](#turn-off-secure-boot). |
