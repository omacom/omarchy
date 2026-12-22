# Biztonság

Az Omarchy rendkívül komolyan veszi a biztonságot. Ez egy olyan operációs rendszernek készült, amelyet _Valódi Munkára_ használhatsz a _Valódi Világban_, ahol egy laptop elvesztése nem vezethet biztonsági vészhelyzethez. A dobozból kivéve, anélkül, hogy bármit is be kellene állítanod:

- **A jelenlegi Omarchy ISO titkosítja a rendszert és a fájlokat.** A LUKS-t használja, a szokásos Linux-lemeztitkosítást. A lemezjelszavad védi a fájljaidat, ha a számítógéped elvész vagy ellopják. A régebbi telepítések titkosítás nélkül készülhettek.
- **A tűzfal be van kapcsolva.** Minden bejövő forgalom blokkolva van, kivéve azt a keveset, amire egy otthoni hálózatnak szüksége van. Lásd [a tűzfalat](#the-firewall).
- **A biztonsági javítások gyorsan megérkeznek.** Az Arch, az a disztribúció, amelyre az Omarchy épül, gördülő disztribúció, így bármely sebezhetőség javítása elérhető, amint becsomagolták. Futtasd az `omarchy update` parancsot, és már meg is kaptad.
- **A szoftvereid forrásainak listája rövid.** Lásd [honnan származik a szoftvered](#where-your-software-comes-from).

A fejezet többi része arról szól, amit megváltoztathatsz: a jelszavaidról, arról, mikor kéri őket a gép, hogyan adhatsz tovább egy gépet, és a Secure Bootról. Az ujjlenyomatos és FIDO2 bejelentkezéshez lásd a [hardveres hitelesítést](38-hardware-authentication.md).

## Jelszavak módosítása

Egy titkosított telepítésnek két jelszava van: az egyik a rendszerindításkor oldja fel a meghajtót, a másik a bejelentkezéshez és a `sudo` használatához kell. A telepítés ugyanarra állítja be őket, és az Omarchy menüben (`Super + Space`) található _Update > Password_ együtt módosítja mindkettőt, így azonosak maradnak. Elkéri a jelenlegi meghajtójelszót, majd az újat, megváltoztatja a meghajtóét, majd a bejelentkezési jelszavadat is arra állítja.

- Titkosított meghajtó nélküli gépen csak a bejelentkezési jelszavadat módosítja.
- Ha egy módosítás megszakad, futtasd újra az _Update > Password_ lehetőséget. Elkéri azt a jelszót, amely most feloldja a meghajtót, befejezi a módosítást, és a bejelentkezési jelszavadat is arra állítja.
- Egy másik titkosított meghajtó jelszavának módosításához futtasd az `omarchy drive password` parancsot egy terminálban.

## Jelszó nélküli sudo

Néha azt szeretnéd, hogy a `sudo` ne kérdezzen tovább, leggyakrabban akkor, amikor egy AI-ügynök hosszú rendszerfeladatot végez helyetted. A _Setup > Security > Passwordless Sudo_ megkérdezi, mennyi ideig engedélyezed a hozzáférést: **15 minutes**, **1 Hour**, **1 Day** vagy **Permanently**. Egy piros figyelmeztető ikon jelenik meg a felső sáv többi jelzője mellett, amíg a hozzáférés aktív. Kattints rá, vagy futtasd újra a parancsot a hozzáférés kikapcsolásához. Saját percszámot is megadhatsz (1 és 1440 között) az `omarchy security passwordless sudo 30` paranccsal, vagy használd az `omarchy security passwordless sudo permanent` parancsot.

Az időzített hozzáférés automatikusan lejár, azonnal azután is, hogy a gép olyan felfüggesztésből ébred, amely átlépte a határidőt. A számítógép újraindítása idő előtt véget vet neki. Az állandó hozzáférés túléli az újraindításokat, és mindaddig engedélyezve marad, amíg ki nem kapcsolod.

Egy Omarchy-frissítés idő előtt véget vethet az időzített hozzáférésnek. Ha pedig a parancs engedélyezési vagy takarítási hibát jelent, oldd meg azt, mielőtt újra próbálkoznál: a hiba nem jelenti azt, hogy a jelszó nélküli hozzáférés ki van kapcsolva.

Légy tisztában ezzel: amíg be van kapcsolva, bármi, ami a felhasználódként fut, bármit megtehet rootként anélkül, hogy megkérdezné. Ez az egész lényege, és ez az egész kockázata is.

## Jelszó nélküli bejelentkezés

Egyes gépeknek úgy kell elindulniuk, hogy senki sincs ott a lemezjelszó beírására: egy távoli gépnek, egy otthoni szervernek, vagy egy olyan gépnek, amelyet egy ügynökre bíztál. A _Setup > Security > Passwordless Login_ egy, a lemezt feloldó kulcsot helyez a rendszerindító képbe, így a gép egyenesen az asztalra indul, a **Next boot**, a **Next 3 boots** vagy az **Always** beállítás szerint. Az alvásból való ébredés sem kér többé jelszót. Futtasd újra a kikapcsolásához, ami eltávolítja a kulcsot a lemezről.

Amíg be van kapcsolva, a titkosítás többé nem védi a gépet az ellen, aki elviszi: a kulcs vele utazik. Csak addig kapcsold be, amíg szükséged van rá. (Az ilyen gépek felügyelet nélküli telepítéséhez lásd a [felügyelet nélküli telepítéseket](06-unattended-installs.md).)

## SSH-kulcsok

Minden TPM-mel, a legtöbb 2016 óta készült laptopba beépített biztonsági chippel rendelkező számítógépnek lehet saját SSH-kulcsa, amely ahhoz a chiphez van kötve. Soha nem másolódik semmi titkos a számítógépeid között, és egy laptop elvesztése egyetlen kulcs eltávolítását jelenti. Futtasd az `omarchy security ssh key` parancsot a számítógép nyilvános kulcsának megtekintéséhez. Első alkalommal létrehoz egyet.

A kulcs jelmondat vagy kérés nélkül működik, és a fájlja bármely más gépen használhatatlan, így nem másolható le és nem használható máshol. Egy program, amely rajtad keresztül fut ezen a számítógépen, továbbra is használhatja, amíg fut. A TPM-kulcsok ECDSA típusúak, nem Ed25519, amit a GitHub és az OpenSSH is elfogad.

Egy TPM nélküli számítógép, például egy Apple Silicon Mac, nem kap kulcsot az Omarchytól. Hozz sajátot, jelmondattal.

A kulcs számítógépek közötti használatához jelentkezz be a `gh auth login` paranccsal, hogy megjelenjen a Publish és a Revoke az SSH menüben.

1. Válaszd a _Setup > Security > SSH > Publish SSH Key to GitHub_ lehetőséget minden számítógépen, vagy futtasd az `omarchy security ssh publish` parancsot. Létrehozza a kulcsot, ha még nincs, kimásolja, és megnyitja a GitHub oldalát a hozzáadásához. Add neki a számítógép nevét címként, hogy meg tudd különböztetni őket. Ez teszi lehetővé azt is, hogy SSH-n keresztül `git push` parancsot adj ki.
2. Egy olyan számítógépen, amelyre be szeretnél jelentkezni, válaszd a _Setup > Security > SSH > Allow SSH Logins_ lehetőséget, és válaszd azt, hogy a kulcsaidat a GitHubról szerzi be.
3. Amikor számítógépet adsz hozzá vagy vonulsz vissza vele, válaszd a _Setup > Security > SSH > Sync SSH Keys from GitHub_ lehetőséget (vagy futtasd az `omarchy security ssh sync` parancsot) azokon, amelyekre bejelentkezel. Hozzáadja az azóta közzétett kulcsokat, és eltávolítja azokat, amelyeket töröltél a GitHubról. A kézzel hozzáadott kulcsokat békén hagyja. Minden fiók a GitHub-fiókazonosítójához van rögzítve, így ha valaki más valaha átveszi a felhasználónevedet, a szinkronizálás megtagadja a műveletet, ahelyett hogy beengedné a kulcsait. A saját fiókod átnevezése után szinkronizáld az új nevet.

Egy számítógép visszavonásához, vagy egy elvesztett számítógép elzárásához válaszd a _Setup > Security > SSH > Revoke SSH Key on GitHub_ lehetőséget (vagy futtasd az `omarchy security ssh revoke` parancsot). Megnyitja a GitHub oldalát a kulcsaiddal, és megmutatja ennek a számítógépnek az ujjlenyomatát, hogy a megfelelőt törölhesd, majd szinkronizálj a 3. lépés szerint. Ha törlöd az utolsó kulcsot a GitHub-fiókodon, a szinkronizálás megtagadja a műveletet, ahelyett hogy kizárna, ezért távolítsd el kézzel a `github:` sorát a `~/.ssh/authorized_keys` fájlból.

Ha egy szinkronizált fiók minden kulcsa már rendelkezik helyi SSH-korlátozásokkal, a szinkronizálás rögzíti a GitHub-fiókazonosítóját egy `# omarchy-ssh-sync` megjegyzésben a `~/.ssh/authorized_keys` fájlban. Távolítsd el azt a megjegyzést a szinkronizálás leállításához, miközben megtartod a korlátozott kulcsaidat.

A GitHub eltávolítja azokat a kulcsokat, amelyeket egy éve nem használtak vele. Egy számítógép, amely csak a többi számítógépedre jelentkezik be, így leesik róla, és a következő szinkronizálás eltávolítja a hozzáférését.

## SSH-ügynök

TPM-mel rendelkező számítógépen az Omarchy a dobozból kivéve futtat egy SSH-ügynököt: a TPM-ügynököt, amely ennek a számítógépnek a kulcsát tartja. Az `ssh-add` paranccsal hozzáadott további kulcsok mögötte az OpenSSH saját ügynökére kerülnek, így egyetlen ügynök szolgálja ki mindkettőt, és bejelentkezésenként egyszer írod be egy kulcs jelmondatát.

Ha korábban a régebbi gcr ügynököt állítottad be, az Omarchy békén hagyta azt. Válaszd a _Setup > Security > SSH > Switch SSH to TPM_ lehetőséget az átálláshoz, majd jelentkezz ki és vissza. Létrehozza ennek a számítógépnek a kulcsát, és ha a `~/.ssh/config` az ssh-t a gcr felé küldi, azt a sort a TPM-ügynökre mutatja át, és a régi fájlt `~/.ssh/config.bak` néven megtartja. Futtasd az `ssh-add path/to/private-key` parancsot minden bejelentkezés után egy olyan kulcs feloldásához, amelyet a gcr korábban a kulcstartódból oldott fel.

Ha az 1Passwordot használod SSH-hoz, a `~/.ssh/config` fájlban lévő `IdentityAgent` sora az ssh-t ezen számítógép kulcsa mellett küldi el, és az `omarchy security ssh key` ezt jelzi is. Távolítsd el azt a sort a TPM-kulcs használatához, vagy tartsd meg mindkettőt: a `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` megmutatja, hogyan engedheted, hogy a TPM-ügynök az 1Password kulcsait is elérje.

## A tűzfal

A tűzfal alapértelmezés szerint be van kapcsolva, és minden bejövő forgalmat blokkol, néhány kivétellel:

| Engedélyezett bejövő | Miért |
| --- | --- |
| 53317-es port | [LocalSend](https://localsend.org/) fájlmegosztás |
| Multicast DNS (5353-as port) | Lehetővé teszi, hogy a nyomtatók és más eszközök a hálózatodon megtalálják egymást. A számítógéped nevét is bejelenti ott. |
| Ping, DHCP és UPnP felderítés | Az UFW szokásos engedélyei, beleértve a cím megszerzését a routeredtől |
| DNS-lekérdezések Docker-konténerekből | Csak a Docker híd címén (172.17.0.1) fogadva, a számítógép saját feloldójánál, a Docker által a konténereinek adott privát címtartományokból |

További két dolog is le van zárva, amelyekről azt várhatnád, hogy nyitva vannak:

- **Az SSH ki van kapcsolva**, amíg be nem kapcsolod a _Setup > Security > SSH > Allow SSH Logins_ lehetőséggel, amely engedélyezi az SSH-kulcsodat, kikapcsolja a jelszavas bejelentkezéseket, és csak ezután nyitja meg a 22-es portot (brute force ellen sebességkorlátozva). Az ugyanabban a menüben lévő _Stop SSH Logins_ újra kikapcsolja.
- **A Docker véletlenül sem nyithat portokat a világ felé.** Az Omarchy a [ufw-docker](https://github.com/chaifeng/ufw-docker) beállítást használja, hogy a konténereid ne legyenek kitéve.

## Honnan származik a szoftvered

Alapértelmezés szerint az Omarchy csak az Arch saját core/extra/multilib tárolóiból származó csomagokra támaszkodik (ARM gépeken az Arch Linux ARM tárolóira) és a saját Omarchy Package Repositoryjára. Telepíthetsz szoftvert az AUR-ból, de az alap telepítés nem teszi ezt. Csak néhány opcionális telepítés, például a külső böngészők, húz be az AUR-ból.

Az Omarchy terjesztési infrastruktúrája (az ISO-k, az Omarchy-csomagok, az Arch tükör) a Cloudflare CDN-jén van hosztolva, annak DDoS-védelme mögött, ami elérhetően tartja. Minden alá van írva, lásd az [aláírókulcsokat](#signing-keys).

## Egy már használt gép továbbadása

Ha valaki másnak adod át a gépedet, nem kell újratelepítened. Futtasd a _Remove > Factory Reset_ lehetőséget az Omarchy menüben, írd be a `reset` szót a megerősítéshez, add meg a meghajtótitkosítási jelszavadat, ha kéri, és indítsd újra.

Ez eltöröl minden felhasználói fiókot és mindent a `/home` könyvtárban, eldob minden csomagot és rendszermódosítást, amelyet a telepítés óta végeztél, és törli a gép identitását: a hálózati kapcsolatokat, a hostkulcsokat és mindent. Ami ezután elindul, az első rendszerindításkor megjelenő beállítási varázsló, amely készen áll arra, hogy az új tulajdonosa megadja a saját nevét és egy jelszót, amely a meghajtót is feloldja, ha az titkosított.

Három dolgot tudj meg előtte:

- Úgy működik, hogy visszaállítja a telepítő által készített alap [pillanatképet](48-system-snapshots.md), így csak azokon a gépeken érhető el, amelyeket az Omarchy ISO-ról telepítettek.
- A gyári visszaállítás nem biztonságos törlés. Titkosítatlan meghajtón törli a fájljaidat, titkosított meghajtón pedig megváltoztatja a jelszót anélkül, hogy újra titkosítaná, ami ott volt. Ha az adat érzékeny volt, használd a meghajtó gyártójának biztonságos törlési eljárását az újratelepítés és a gép átadása előtt.
- Ha bekapcsoltad a Secure Bootot, [kapcsold ki](#turn-off-secure-boot) a visszaállítás előtt. Egy gép, amelyet a Secure Boot érdekében systemd-bootra állítottak át, visszatér az eredeti rendszerbetöltőjéhez, így a következő tulajdonosa az elejétől állítja be a Secure Bootot.

## Aláírókulcsok

Minden Omarchy ISO és csomag alá van írva, így ellenőrizheted, hogy amit letöltöttél, az az, amit az Omarchy közzétett. Az összes ISO-aláírás és Omarchy-tárolóbeli csomag nyilvános kulcsa a `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ellenőrzés az openpgp.org oldalon](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Az `omarchy/omarchy-keyring` csomag szintén tartalmazza, és így jut el a gépedre bármely jövőbeli kulcsváltás.

Bármely ISO-kiadás aláírását megtalálod, ha a `.sig` kiterjesztést adod az URL-jéhez, például `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vagy `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. A kínai kiadás ISO-i ehelyett `omarchy-cn` előtaggal kezdődnek, például `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

A Secure Boot arra készteti a számítógépedet, hogy ellenőrizze: a rendszerbetöltő (az a kis program, amely elindítja az Omarchyt) és a kernel alá van-e írva, mielőtt elindítaná őket, így semmi manipulált nem töltődhet be rendszerindításkor. A mindennapi használathoz nincs rá szükséged, de egyes játékoknak igen, például a [Fortnite](23-gaming.md#fortnite) játéknak.

A legtöbb Intel és AMD PC-n működik, valamint olyan UEFI ARM64 gépeken, amelyek TPM 2.0-val, ARM SMMU-val és az aláírt ARM64 kernellel (`linux-omarchy-efi-signed`, például a támogatott Snapdragon laptopok) rendelkeznek. Mac gépeken, a Raspberry Pi-n, a Steam Decken, a HP ZBook Ultra G3a 16-on és TPM 2.0 vagy UEFI Secure Boot kulcskezelés nélküli ARM gépeken nem érhető el. A ZBooknak szüksége van egy alvási kerülőmegoldásra, amely ütközik a Secure Boottal.

A legegyszerűbb beállítási mód az Omarchy menüben (`Super + Space`) található _Setup > Security > Secure Boot_, amely végigvezet a beállításon, és minden újraindítás után újra megnyílik. Ha az a menüpont nincs ott, a Secure Boot nem érhető el ezen a telepítésen. Az alábbi lépések ugyanezt teszik kézzel. MSI alaplapokon ellenőrizd a firmware-előbeállítást is [A Secure Boot bekapcsolása](#turn-on-secure-boot) 4. lépésében.

Több lépés az UEFI-beállításokban történik, azon a firmware-beállító képernyőn, amelyet régen BIOS-nak hívtak. A `systemctl reboot --firmware-setup` egyenesen oda indít újra.

### Mielőtt elkezded

Tudd, miről mondasz le:

- A hibernálás nem működik, amíg a Secure Boot be van kapcsolva.
- Egyes régebbi pillanatképek nem állíthatók vissza.

Ezután ellenőrizd ezek mindegyikét:

- **Windows BitLockerrel?** [Függeszd fel a BitLockert](#windows-and-bitlocker), mielőtt bármit is megváltoztatnál az UEFI-beállításokban.
- **Naprakész?** Futtasd az `omarchy update` parancsot, és indíts újra, ha kéri.
- **TPM 2.0 és IOMMU bekapcsolva?** Az UEFI-beállításokban kapcsold be a **TPM 2.0**-t, a számítógéped biztonsági chipjét (gyakran Intel PTT vagy AMD fTPM néven szerepel), és az **IOMMU**-t, amely elkeríti, mit érhetnek el az eszközök a memóriában (Intel VT-d vagy AMD-Vi).
- **Tudod törölni a Secure Boot kulcsokat?** Az UEFI-beállításaidnak engedniük kell. Egyes laptopok, például sok Razer Blade, nem engedik, és még nem tudják használni a Secure Bootot.
- **Még mindig Limine-t használsz MBR lemezzel?** Mielőtt az Omarchy átállhatna a systemd-bootra a Secure Boot érdekében, az EFI rendszerpartíciódnak helyet adó lemeznek GPT-t kell használnia. Az átállás megáll, mielőtt módosításokat végezne, ha MBR-t (`dos`) talál.
- **Melyik rendszerbetöltő?** Futtasd az `omarchy boot backend` parancsot. Ha azt mondja, `limine`, a menüt kell használnod az alábbi lépések helyett, mert először a systemd-bootra állítja át a számítógépedet, arra a rendszerbetöltőre, amelyre a Secure Bootnak szüksége van. Ez két újraindítást igényel, és nem vonható vissza. Az átállás törli a régebbi pillanatképeidet, és a Windows kieshet a rendszerindító menüből, ezért győződj meg róla, hogy a számítógéped saját rendszerindító menüje el tudja indítani a Windowst, mielőtt elkezded.

### A Secure Boot bekapcsolása

1. Ellenőrizd, készen áll-e a számítógéped.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ha nem ír ki semmit, készen állsz. Ha problémát jelent, javítsd ki (lásd a [Hibaelhárítást](#troubleshooting)), és futtasd újra az ellenőrzést.

2. Ha már beállítottad az Omarchy Secure Bootot és megtartottad a kulcsait, vagy a kulcsaidat a `sbctl` segítségével kezeled, ugorj a 3. lépésre. Ha más egyéni Secure Boot kulcsokra támaszkodsz, állj meg itt, és egyeztess azzal, aki azokat a kulcsokat kezeli. A törlésük megakadályozhatja egy másik operációs rendszer indulását. Egyébként indíts újra az UEFI-beállításokba a `systemctl reboot --firmware-setup` paranccsal, töröld az összes Secure Boot kulcsot az alábbi táblázat szerint, majd ments és lépj ki.

3. Vissza az Omarchyban iratkozz fel a Secure Boot kulcsokkal:

   ```bash
   sudo omarchy boot secure enable
   ```

   A Snapdragon X2 HP OmniBook Ultra 14 gépen indíts újra egyenesen az UEFI-beállításokba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** beállítást **Enabled** értékre, mielőtt elindítanád az Omarchyt. Az első rendszerindításkor közvetlenül a **Clear All Secure Boot Keys** után a HP firmware egyszer törölheti az újonnan feliratkozott kulcsokat (még akkor is, ha közvetlenül az UEFI-be lépsz); ha az UEFI továbbra is azt mutatja, **Platform Key: Not Enrolled**, lépj ki mentés nélkül, iratkozz fel még egyszer, majd engedélyezd a **Secure Boot** beállítást az UEFI-ben. Más modelleken indíts újra a szokásos módon.

4. A legtöbb számítógép magától bekapcsolja ezután a Secure Bootot. Ha a tiéd nem, kapcsold be az UEFI-beállításokban. ASUS alaplapokon állítsd az **OS Type** beállítást is **Windows UEFI Mode** értékre.

   MSI alaplapokon, ha az UEFI-beállításaidban van **Secure Boot Preset** lehetőség, győződj meg róla, hogy **Maximum Security** értékre van állítva, még akkor is, ha a Secure Boot automatikusan bekapcsolt. Tedd ezt, mielőtt folytatnád a BitLockert, ha felfüggesztetted. A **Hardware/OS Compatibility** előbeállítás engedélyezhet olyan rendszerindító összetevőket, amelyek sikertelenek az aláírás-ellenőrzéseken.

5. Ellenőrizd, hogy működik. Minden sornak azt kell mondania: `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ha felfüggesztetted a BitLockert, indítsd el a Windowst, és [kapcsold vissza](#windows-and-bitlocker).

### A Secure Boot kulcsok törlése

Válaszd azt a lehetőséget, amely **minden** kulcsot töröl. Ne válaszd a **Restore Factory Keys**, a **Reset All Keys** vagy a **Reset BIOS Defaults** lehetőséget. A menünevek modellekként eltérnek, ezért nézd meg a számítógéped kézikönyvét, ha nem találod.

| Márka | Hol található |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: engedélyezd a **Custom Mode** módot, majd a **Delete All Keys** lehetőséget. Hagyd bekapcsolva a Custom Mode módot. InsydeH2O _Security_ menüvel rendelkező modelleken (például az XPS 13 DX13260), állítsd a **Secure Boot** beállítást **Enabled** értékre, a **Select Secure Mode** beállítást **Audit Mode** értékre, majd az _Expert Key Management_ alatt engedélyezd a **Custom Mode** módot, és állítsd a **Delete all Keys** beállítást **YES** értékre; fogadd el az újraindításkor megjelenő megerősítő kódot. Lásd a [Hibaelhárítást](#troubleshooting). Ha ezután egy grafikus kártyával rendelkező asztali gépen a képernyő fekete marad indításkor, csatlakoztasd a monitort ehelyett az alaplaphoz. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Egyes modelleken a **Reset to Setup Mode** nem törli mindet. |
| **ASUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, kapcsold ki a **Provision Factory Default Keys** beállítást, majd _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd _Key Management > Reset to Setup Mode_. Válaszolj nemmel, ha felajánlja a **Reset without saving** lehetőséget. |
| **ASRock** | _Security > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (vagy OmniBookon _Boot Options_): **Clear All Secure Boot Keys**, majd erősítsd meg újraindításkor. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Hagyd bekapcsolva az **Enforce Secure Boot** beállítást. |

### Windows és BitLocker

A BitLocker a Windows lemeztitkosítása, és követelheti a helyreállítási kulcsát, amikor a rendszerindítási beállítás megváltozik. Ezért ha a Windowst is használod BitLockerrel, függeszd fel, amíg beállítod a Secure Bootot. (A felfüggesztés itt elegendő. Az Omarchy telepítése a Windows mellé más: ahhoz a BitLockert [teljesen ki kell kapcsolni](04-dual-boot-install.md#bitlocker).)

Először mentsd el a 48 számjegyű helyreállítási kulcsodat valahova ezen a számítógépen kívülre. Ezután, mielőtt bármilyen UEFI-beállítást megváltoztatnál, nyiss terminált rendszergazdaként a Windowsban, és futtasd:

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

| Probléma | Megoldás |
|---|---|
| Az ellenőrzés DKMS-modulokat említ | A DKMS-modulok olyan illesztőprogramok, amelyeket a számítógéped maga épített, és a Secure Boot nem tudja betölteni azokat. Távolítsd el az általa megnevezett `-dkms` csomagot és a megmaradt mappáját a `/var/lib/dkms` könyvtárban, vagy cseréld le az Omarchy aláírt változatára, például az `linux-omarchy-nvidia-open` csomagra az `nvidia-open-dkms` helyett. Xbox-kontrollerekhez futtasd az `omarchy install gaming xbox-controllers` parancsot. Az aláírt illesztőprogramok megkövetelik, hogy a `linux-omarchy` legyen az egyetlen kerneled, és ne legyen visszatartva a frissítésektől. |
| Hiányzik a TPM 2.0 | Kapcsold be a **TPM 2.0**-t (Intel PTT vagy AMD fTPM) az UEFI-beállításokban. Ha van PCR-bankbeállítás, válaszd a **SHA-256** lehetőséget. |
| Az IOMMU nem érhető el | Kapcsold be az **Intel VT-d** vagy az **AMD-Vi** lehetőséget az UEFI-beállításokban. |
| `iommu.passthrough=0 missing or overridden` | Futtasd a `sudo omarchy boot rebuild` parancsot, és indíts újra. |
| `immutable` kulcshiba a feliratkozás során | A firmware-ed lehet, hogy csak egyetlen kulcsot törölt. Ha új kulcsokkal állítod be, használd azt a lehetőséget, amely **minden** Secure Boot kulcsot töröl. |
| A beállítás folyamatosan arra kér, hogy töröld a kulcsokat, vagy az UEFI csak **Audit Mode** módot kínál | Az érintett Dell firmware-eken töröld az összes Secure Boot kulcsot, és válaszd az **Audit Mode** módot az UEFI-ben. Az XPS 13 DX13260 InsydeH2O firmware-en (_Security_ fül) állítsd a **Secure Boot** beállítást **Enabled** értékre, a **Select Secure Mode** beállítást **Audit Mode** értékre, majd az _Expert Key Management_ alatt állítsd a **Custom Mode** beállítást **Enabled** értékre és a **Delete all Keys** beállítást **YES** értékre, és fogadd el az újraindításkor megjelenő megerősítő kódot. A Secure Boot érvényesítése kikapcsolva marad, amíg a firmware Audit Mode módban van. Indítsd el az Omarchyt, és nyisd meg a _Setup > Security > Secure Boot_ lehetőséget. Válaszd a **Re-enroll Secure Boot keys** lehetőséget, ha felajánlja, majd erősítsd meg az **Enable Secure Boot now?** kérdést, és kövesd a varázsló újraindítási utasításait. |
| `SecureBoot=0` újraindítás után | Kapcsold be a **Secure Boot** beállítást az UEFI-beállításokban. ASUS alaplapokon állítsd az **OS Type** beállítást is **Windows UEFI Mode** értékre. |
| `extra signature` hiba | Egy másik eszköz, például a `sbctl sign`, újra aláírta az Omarchy rendszerindító fájljait. Futtasd a `sudo omarchy boot secure status` parancsot, és használd a `sudo sbctl remove-file <path>` parancsot minden olyan útvonalra, amely a `sbctl tracking` sorban szerepel. Ha a hiba a kernelt nevezi meg, telepítsd újra a `sudo pacman -S linux-omarchy` paranccsal. Ha a rendszerbetöltőt nevezi meg, futtasd a `sudo pacman -S systemd-boot-omarchy-signed` parancsot. Ezután futtasd a `sudo omarchy boot rebuild` parancsot. Ne használd a `sbctl sign` parancsot az Omarchy fájljain. |
| A gyári visszaállítás vagy a pillanatkép-visszaállítás nem hajlandó futni | Először [kapcsold ki a Secure Bootot](#turn-off-secure-boot). |
