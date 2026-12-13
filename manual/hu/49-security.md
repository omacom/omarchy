# Biztonság

Az Omarchy rendkívül komolyan veszi a biztonságot. Ennek olyan operációs rendszernek kell lennie, amellyel _Valódi Munkát_ végezhetsz a _Valódi Világban_, ahol egy laptop elvesztése nem vezethet biztonsági vészhelyzethez. Kicsomagolás után, mindenféle beállítás nélkül:

- **A jelenlegi Omarchy ISO titkosítja a rendszeredet és a fájljaidat.** A LUKS-t használja, a szabványos Linux-lemeztitkosítást. A lemezjelszavad védi a fájljaidat, ha a számítógéped elveszik vagy ellopják. A régebbi telepítések titkosítás nélkül készülhettek.
- **A tűzfal be van kapcsolva.** Minden bejövő forgalom blokkolva van, kivéve azt a keveset, amire egy otthoni hálózatnak szüksége van. Lásd [a tűzfalat](#the-firewall).
- **A biztonsági javítások gyorsan érkeznek.** Az Arch, az a disztribúció, amelyre az Omarchy épül, gördülő disztribúció, így bármely sebezhetőség javítása azonnal elérhető, amint becsomagolták. Futtasd az `omarchy update` parancsot, és már meg is van.
- **A szoftvereid rövid forráslistáról származnak.** Lásd [honnan származnak a szoftvereid](#where-your-software-comes-from).

Ennek a fejezetnek a további része arról szól, mit változtathatsz meg: a jelszavaidat, mikor kéri őket a gép, hogyan adhatsz tovább egy gépet, és a Secure Bootról. Az ujjlenyomatos és FIDO2 bejelentkezésről lásd a [hardveres hitelesítést](38-hardware-authentication.md).

## A jelszavaid megváltoztatása

Egy titkosított telepítésnek két jelszava van: az egyik rendszerindításkor oldja fel a meghajtót, a másik a bejelentkezéshez és a `sudo`-hoz való. A telepítő ugyanazt állítja be mindkettőhöz, és az Omarchy menüben (`Super + Space`) az _Update > Password_ mindkettőt együtt változtatja meg, így továbbra is ugyanazok maradnak. Elkéri a jelenlegi meghajtójelszót, majd az újat, megváltoztatja a meghajtóét, majd ahhoz igazítja a bejelentkezési jelszavadat.

- Meghajtótitkosítás nélküli gépen csak a bejelentkezési jelszavadat változtatja meg.
- Ha egy változtatás megszakad, futtasd újra az _Update > Password_ lehetőséget. Elkéri azt a jelszót, amely most feloldja a meghajtót, befejezi a változtatást, és arra állítja a bejelentkezési jelszavadat.
- Egy másik titkosított meghajtó jelszavának megváltoztatásához futtasd az `omarchy drive password` parancsot egy terminálban.

## Jelszó nélküli sudo

Néha azt akarod, hogy a `sudo` ne kérdezzen tovább, leggyakrabban akkor, amikor egy AI agent hosszú rendszerfeladatot végez helyetted. A _Setup > Security > Passwordless Sudo_ megkérdezi, mennyi ideig engedélyezed a hozzáférést: **15 perc**, **1 óra**, **1 nap** vagy **Véglegesen**. Amíg a hozzáférés aktív, egy piros figyelmeztető ikon jelenik meg a felső sávban a többi jelző mellett. Kattints rá, vagy futtasd újra a parancsot a hozzáférés kikapcsolásához. Saját percek számát is megadhatod (1-től 1440-ig) az `omarchy security passwordless sudo 30` paranccsal, vagy használd az `omarchy security passwordless sudo permanent` parancsot.

Az időzített hozzáférés automatikusan lejár, többek között közvetlenül azután is, hogy visszatérsz egy olyan felfüggesztésből, amely átlépte a határidőt. A számítógép újraindítása idő előtt véget vet neki. A végleges hozzáférés túléli az újraindításokat, és engedélyezve marad, amíg ki nem kapcsolod.

Egy Omarchy-frissítés idő előtt véget vethet az időzített hozzáférésnek. És ha a parancs engedélyezési vagy takarítási hibát jelent, oldd meg azt, mielőtt újra próbálkoznál: a hiba nem azt jelenti, hogy a jelszó nélküli hozzáférés ki van kapcsolva.

Lásd ezt tisztán: amíg be van kapcsolva, bármi, ami a felhasználódként fut, bármit megtehet rootként anélkül, hogy megkérdeznék. Ez az egész lényege, és ez az egész kockázata is.

## Jelszó nélküli bejelentkezés

Egyes gépeknek úgy kell elindulniuk, hogy senki sincs ott, aki beírná a lemezjelszót: egy távoli gép, egy otthoni szerver, vagy egy olyan, amelyet átadtál egy agentnek. A _Setup > Security > Passwordless Login_ egy, a lemezt feloldó kulcsot tesz a rendszerindító képfájlba, így a gép egyenesen az asztalodra indul, a **Következő rendszerindítás**, a **Következő 3 rendszerindítás** vagy a **Mindig** lehetőség szerint. Az alvásból való felébredéskor sem kéri többé a jelszavadat. Futtasd újra a kikapcsolásához, ami eltávolítja a kulcsot a lemezről.

Amíg be van kapcsolva, a titkosítás már nem védi a gépet azzal szemben, aki magával viszi: a kulcs vele utazik. Csak addig tartsd bekapcsolva, ameddig szükséged van rá. (Az ilyen gépek felügyelet nélküli telepítéséről lásd a [felügyelet nélküli telepítéseket](06-unattended-installs.md).)

## SSH-kulcsok

Minden TPM-mel, a 2016 óta a legtöbb laptopba beépített biztonsági chippel rendelkező számítógépnek lehet saját SSH-kulcsa, amely ahhoz a chiphez van kötve. Soha semmilyen titok nem másolódik a számítógépeid között, egy laptop elvesztése pedig egyetlen kulcs eltávolítását jelenti. Futtasd az `omarchy security ssh key` parancsot ennek a számítógépnek a nyilvános kulcsa megtekintéséhez. Első alkalommal létrehoz egyet.

A kulcs jelmondat vagy kérdés nélkül működik, a fájlja pedig bármely másik gépen használhatatlan, így nem lehet lemásolni és máshol felhasználni. Egy program, amely ezen a számítógépen teként fut, továbbra is használhatja, amíg fut. A TPM-kulcsok ECDSA típusúak, nem Ed25519, amit a GitHub és az OpenSSH is elfogad.

Egy TPM nélküli számítógép, például egy Apple Silicon Mac, nem kap kulcsot az Omarchytól. Hozd a sajátodat, jelmondattal.

Ahhoz, hogy a kulcsot a számítógépeid között használd, jelentkezz be a `gh auth login` paranccsal, hogy megjelenjen a Publish és a Revoke az SSH menüben.

1. Válaszd a _Setup > Security > SSH > Publish SSH Key to GitHub_ lehetőséget minden számítógépen, vagy futtasd az `omarchy security ssh publish` parancsot. Létrehozza a kulcsot, ha még nincs, másolja, és megnyitja a GitHub oldalát a hozzáadásához. Nevezd el a számítógép nevével, hogy meg tudd különböztetni őket. Ez az is, ami lehetővé teszi, hogy SSH-n keresztül `git push`-olj.
2. Egy olyan számítógépen, amelyre be akarsz jelentkezni, válaszd a _Setup > Security > SSH > Allow SSH Logins_ lehetőséget, és válaszd azt, hogy a GitHubról szerzi be a kulcsaidat.
3. Amikor számítógépet adsz hozzá vagy vonultatsz vissza, válaszd a _Setup > Security > SSH > Sync SSH Keys from GitHub_ lehetőséget (vagy futtasd az `omarchy security ssh sync` parancsot) azokon, amelyekre bejelentkezel. Hozzáadja az azóta közzétett kulcsokat, és eltávolítja azokat, amelyeket töröltél a GitHubról. A kézzel hozzáadott kulcsokat békén hagyja. Minden fiók a GitHub-fiókazonosítójához van rögzítve, így ha valaki más valaha átveszi a felhasználónevedet, a szinkronizálás inkább visszautasít, mintsem beengedje az ő kulcsait. A saját fiókod átnevezése után szinkronizáld az új nevet.

Egy számítógép visszavonultatásához, vagy egy elveszett levágásához válaszd a _Setup > Security > SSH > Revoke SSH Key on GitHub_ lehetőséget (vagy futtasd az `omarchy security ssh revoke` parancsot). Megnyitja a GitHub oldalát a kulcsaiddal, és megmutatja ennek a számítógépnek az ujjlenyomatát, így törölheted a megfelelőt, majd szinkronizálj a 3. lépésben leírtak szerint. Ha törlöd az utolsó kulcsot a GitHub-fiókodon, a szinkronizálás inkább visszautasít, mintsem kizárjon, ezért kézzel távolítsd el a `github:` sorát a `~/.ssh/authorized_keys` fájlból.

Ha egy szinkronizált fiók minden kulcsa már rendelkezik helyi SSH-korlátozásokkal, a szinkronizálás a GitHub-fiókazonosítóját egy `# omarchy-ssh-sync` megjegyzésben rögzíti a `~/.ssh/authorized_keys` fájlban. Távolítsd el ezt a megjegyzést a szinkronizálás leállításához, miközben megtartod a korlátozott kulcsaidat.

A GitHub eltávolítja azokat a kulcsokat, amelyeket egy éve nem használtak vele. Egy számítógép, amely csak a többi számítógépedre jelentkezik be, így fog leesni, és a következő szinkronizálás eltávolítja a hozzáférését.

## SSH agent

Egy TPM-mel rendelkező számítógépen az Omarchy dobozból kivéve SSH agentet futtat: a TPM agentet, amely ennek a számítógépnek a kulcsát tartja. A `ssh-add` paranccsal hozzáadott többi kulcs mögötte az OpenSSH saját agentjéhez kerül, így egyetlen agent szolgálja ki mindkettőt, és egy kulcs jelmondatát bejelentkezésenként egyszer írod be.

Ha korábban a régebbi gcr agentet állítottad be, az Omarchy békén hagyta. Válaszd a _Setup > Security > SSH > Switch SSH to TPM_ lehetőséget az átálláshoz, majd jelentkezz ki és vissza. Létrehozza ennek a számítógépnek a kulcsát, és ha a `~/.ssh/config` a gcr-hez küldi az ssh-t, azt a sort a TPM agentre irányítja, és a régi fájlt `~/.ssh/config.bak` néven megtartja. Futtasd az `ssh-add path/to/private-key` parancsot minden bejelentkezés után egy olyan kulcs feloldásához, amelyet a gcr korábban a kulcstartódból oldott fel.

Ha az 1Passwordöt használod SSH-hoz, annak `IdentityAgent` sora a `~/.ssh/config` fájlban ennek a számítógépnek a kulcsa mellett küldi el az ssh-t, és az `omarchy security ssh key` ezt jelzi is. Távolítsd el azt a sort a TPM-kulcs használatához, vagy tartsd meg mindkettőt: a `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` megmutatja, hogyan engedheted, hogy a TPM agent az 1Password kulcsait is elérje.

## A tűzfal

A tűzfal alapértelmezetten be van kapcsolva, és minden bejövő forgalmat blokkol, néhány kivétellel:

| Beengedve | Miért |
| --- | --- |
| 53317-es port | [LocalSend](https://localsend.org/) fájlmegosztás |
| Multicast DNS (5353-as port) | Lehetővé teszi, hogy a nyomtatók és más eszközök a hálózatodon megtalálják egymást. A számítógéped nevét is bejelenti ott. |
| Ping, DHCP és UPnP-felderítés | Az UFW szabványos engedélyei, beleértve a cím lekérését a routeredtől |
| DNS-lekérdezések Docker-konténerekből | Csak a Docker bridge címén (172.17.0.1), a számítógép saját feloldóján fogadva, a Docker által a konténereinek adott privát címtartományokból |

További két dolog le van zárva, amelyekről azt várhatnád, hogy nyitva vannak:

- **Az SSH ki van kapcsolva**, amíg be nem kapcsolod a _Setup > Security > SSH > Allow SSH Logins_ lehetőségen keresztül, amely engedélyezi az SSH-kulcsodat, kikapcsolja a jelszavas bejelentkezéseket, és csak ezután nyitja meg a 22-es portot (sebességkorlátozással a brute force ellen). Ugyanebben a menüben a _Stop SSH Logins_ újra kikapcsolja.
- **A Docker nem tud véletlenül portokat nyitni a világ felé.** Az Omarchy a [ufw-docker](https://github.com/chaifeng/ufw-docker) beállítást használja, hogy a konténereid ne legyenek kitéve.

## Honnan származnak a szoftvereid

Alapértelmezetten az Omarchy csak az Arch saját core/extra/multilib tárolóiból (ARM-gépeken az Arch Linux ARM-éiből) és a saját Omarchy Package Repositoryjából származó csomagokra támaszkodik. Telepíthetsz szoftvert az AUR-ból, de az alaptelepítés nem teszi. Csak néhány választható telepítés, mint a harmadik féltől származó böngészők, húz az AUR-ból.

Az Omarchy terjesztési infrastruktúrája (az ISO-k, az Omarchy-csomagok, az Arch-tükör) a Cloudflare CDN-jén van hosztolva, annak DDoS-védelme mögött, ami elérhetően tartja. Minden alá van írva, lásd az [aláírókulcsokat](#signing-keys).

## Egy már használt gép továbbadása

Ha átadod a gépedet valaki másnak, nem kell újratelepítened. Futtasd az Omarchy menüben a _Remove > Factory Reset_ lehetőséget, írd be a `reset` szót a megerősítéshez, add meg a meghajtótitkosítási jelszavadat, ha kéri, és indítsd újra.

Ez töröl minden felhasználói fiókot és mindent a `/home` alatt, kidob minden csomagot és rendszerváltoztatást, amelyet a telepítés óta tettél, és törli a gép identitását: hálózati kapcsolatokat, hostkulcsokat és mindent. Ami visszajön, az az első indításkor megjelenő beállítóvarázsló, készen arra, hogy az új tulajdonosa megadja a saját nevét és egy jelszót, amely a meghajtót is feloldja, ha az titkosított.

Három dolgot tudj meg előtte:

- Úgy működik, hogy visszaállítja a telepítő által készített alap [pillanatképet](48-system-snapshots.md), így csak az Omarchy ISO-ról telepített gépeken érhető el.
- A gyári visszaállítás nem biztonságos törlés. Titkosítatlan meghajtón törli a fájljaidat, titkosítotton pedig megváltoztatja a jelszót anélkül, hogy újratitkosítaná, ami ott volt. Ha az adatok érzékenyek voltak, használd a meghajtó gyártójának biztonságos törlési eljárását, mielőtt újratelepíted és átadod a gépet.
- Ha bekapcsoltad a Secure Bootot, [kapcsold ki](#turn-off-secure-boot) a visszaállítás előtt. Egy olyan gép, amelyet a Secure Boot miatt systemd-bootra állítottak át, visszatér az eredeti rendszerbetöltőjéhez, így a következő tulajdonosa az elejétől állítja be a Secure Bootot.

## Aláírókulcsok

Minden Omarchy ISO és csomag alá van írva, így ellenőrizheted, hogy amit letöltöttél, az az, amit az Omarchy közzétett. Az összes ISO-aláírás és Omarchy-tárolócsomag nyilvános kulcsa a `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ellenőrzés az openpgp.org oldalon](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Az `omarchy/omarchy-keyring` csomag is tartalmazza, és ezen keresztül jut el a gépedre minden jövőbeli kulcsváltozás.

Bármely ISO-kiadás aláírását megtalálod, ha `.sig` kiterjesztést adsz az URL-jéhez, például `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vagy `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. A kínai kiadás ISO-i ehelyett `omarchy-cn` előtaggal kezdődnek, például `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

A Secure Boot arra készteti a számítógépedet, hogy ellenőrizze, a rendszerbetöltő (az a kis program, amely elindítja az Omarchyt) és a kernel alá van-e írva, mielőtt elindítaná őket, így semmi manipulált nem töltődhet be rendszerindításkor. A mindennapi használathoz nincs rá szükséged, de néhány játéknak igen, például a [Fortnite](23-gaming.md#fortnite)-nak.

A legtöbb Intel és AMD PC-n működik, valamint UEFI ARM64 gépeken TPM 2.0-val, ARM SMMU-val és az aláírt ARM64 kernellel (`linux-omarchy-efi-signed`, például a támogatott Snapdragon laptopokon). Nem érhető el Macen, Raspberry Pi-n, Steam Decken, HP ZBook Ultra G3a 16-on, vagy TPM 2.0 vagy UEFI Secure Boot kulcskezelés nélküli ARM-gépeken. A ZBooknak szüksége van egy alvási kerülőmegoldásra, amely ütközik a Secure Boottal.

A legegyszerűbb beállítási mód az Omarchy menüben (`Super + Space`) a _Setup > Security > Secure Boot_, amely végigvezet az alábbiak mindegyikén, és minden újraindítás után újra megnyílik. Ha az a menüpont nincs ott, a Secure Boot nem érhető el ezen a telepítésen. Az alábbi lépések ugyanezt teszik kézzel.

Több lépés az UEFI-beállításaidban történik, azon a firmware-beállító képernyőn, amelyet régen BIOS-nak hívtak. A `systemctl reboot --firmware-setup` egyenesen oda indít újra.

### Mielőtt elkezdenéd

Tudd, miről mondasz le:

- A hibernálás nem működik, amíg a Secure Boot be van kapcsolva.
- Néhány régebbi pillanatkép nem állítható vissza.

Ezután ellenőrizd ezek mindegyikét:

- **Windows BitLockerrel?** [Függeszd fel a BitLockert](#windows-and-bitlocker), mielőtt bármit megváltoztatnál az UEFI-beállításaidban.
- **Naprakész?** Futtasd az `omarchy update` parancsot, és indítsd újra, ha kéri.
- **TPM 2.0 és IOMMU bekapcsolva?** Az UEFI-beállításaidban kapcsold be a **TPM 2.0**-t, a számítógéped biztonsági chipjét (gyakran Intel PTT-nek vagy AMD fTPM-nek hívják), és az **IOMMU**-t, amely elkeríti, mit érhetnek el az eszközök a memóriában (Intel VT-d vagy AMD-Vi).
- **Törölheted a Secure Boot kulcsokat?** Az UEFI-beállításaidnak engedniük kell. Néhány laptop, például sok Razer Blade, nem engedi, és még nem tud Secure Bootot használni.
- **Még mindig Limine-on vagy MBR-lemezzel?** Mielőtt az Omarchy át tudna váltani systemd-bootra a Secure Boothoz, az EFI rendszerpartíciódnak otthont adó lemeznek GPT-t kell használnia. Az átváltás megáll, mielőtt változtatásokat tenne, ha MBR-t (`dos`) talál.
- **Melyik rendszerbetöltő?** Futtasd az `omarchy boot backend` parancsot. Ha azt mondja, `limine`, a menüt kell használnod az alábbi lépések helyett, mert először átállítja a számítógépedet systemd-bootra, arra a rendszerbetöltőre, amelyre a Secure Bootnak szüksége van. Ez két újraindítást igényel, és nem vonható vissza. Az átállás törli a régebbi pillanatképeidet, és a Windows kieshet a rendszerindító menüből, ezért kezdés előtt győződj meg róla, hogy a számítógéped saját rendszerindító menüje el tudja indítani a Windowst.

### A Secure Boot bekapcsolása

1. Ellenőrizd, készen áll-e a számítógéped.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ha nem ír ki semmit, készen állsz. Ha problémát jelent, javítsd ki (lásd a [Hibaelhárítást](#troubleshooting)), és futtasd újra az ellenőrzést.

2. Ha már beállítottad az Omarchy Secure Bootot és megtartottad a kulcsait, vagy `sbctl`-lel kezeled a kulcsaidat, ugorj a 3. lépésre. Ha más egyéni Secure Boot kulcsokra támaszkodsz, állj meg itt, és egyeztess azzal, aki azokat a kulcsokat kezeli. A törlésük megakadályozhatja egy másik operációs rendszer elindulását. Egyébként indíts újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, törölj minden Secure Boot kulcsot az alábbi táblázat szerint, majd ments és lépj ki.

3. Vissza az Omarchyban regisztráld a Secure Boot kulcsokat:

   ```bash
   sudo omarchy boot secure enable
   ```

   A Snapdragon X2 HP OmniBook Ultra 14-en indíts újra egyenesen az UEFI-beállításokba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** opciót **Enabled** értékre, mielőtt elindítanád az Omarchyt. A **Clear All Secure Boot Keys** utáni első rendszerindításkor a HP firmware egyszer törölheti az újonnan regisztrált kulcsokat (akkor is, ha közvetlenül az UEFI-be lépsz); ha az UEFI továbbra is **Platform Key: Not Enrolled** feliratot mutat, lépj ki mentés nélkül, regisztrálj újra még egyszer, majd engedélyezd a **Secure Boot** opciót az UEFI-ben. Más modelleken indíts újra normál módon.

4. A legtöbb számítógép ezután magától bekapcsolja a Secure Bootot. Ha a tiéd nem, kapcsold be az UEFI-beállításaidban. ASUS alaplapokon állítsd az **OS Type** opciót is **Windows UEFI Mode** értékre.

5. Ellenőrizd, hogy működik. Minden sornak azt kell mondania: `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ha felfüggesztetted a BitLockert, indítsd el a Windowst, és [kapcsold vissza](#windows-and-bitlocker).

### A Secure Boot kulcsok törlése

Válaszd azt az opciót, amely **minden** kulcsot töröl. Ne válaszd a **Restore Factory Keys**, a **Reset All Keys** vagy a **Reset BIOS Defaults** opciót. A menünevek modellenként eltérnek, ezért nézd meg a számítógéped kézikönyvét, ha nem találod.

| Márka | Hol találod |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: engedélyezd a **Custom Mode** opciót, majd **Delete All Keys**. Hagyd bekapcsolva a Custom Mode-ot. Ha ezután egy grafikus kártyával rendelkező asztali gépen indításkor fekete marad a képernyő, csatlakoztasd a monitort inkább az alaplaphoz. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Néhány modellen a **Reset to Setup Mode** nem törli mindet. |
| **ASUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** opciót **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: állítsd a **Secure Boot Mode** opciót **Custom** értékre, kapcsold ki a **Provision Factory Default Keys** opciót, majd _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** opciót **Custom** értékre, majd _Key Management > Reset to Setup Mode_. Válaszolj nemmel, ha felajánlja a **Reset without saving** opciót. |
| **ASRock** | _Security > Secure Boot_: állítsd a **Secure Boot Mode** opciót **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (vagy _Boot Options_ az OmniBookon): **Clear All Secure Boot Keys**, majd erősítsd meg, amikor újraindítasz. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Hagyd bekapcsolva az **Enforce Secure Boot** opciót. |

### Windows és BitLocker

A BitLocker a Windows lemeztitkosítása, és kérheti a helyreállítási kulcsát, amikor a rendszerindítási beállítás megváltozik. Tehát ha BitLockerrel használod a Windowst is, függeszd fel, amíg beállítod a Secure Bootot. (Itt a felfüggesztés elég. Az Omarchy telepítése a Windows mellé más: ahhoz a BitLockert [teljesen ki kell kapcsolni](04-dual-boot-install.md#bitlocker).)

Először mentsd a 48 jegyű helyreállítási kulcsodat valahová máshová, mint ez a számítógép. Ezután, mielőtt bármilyen UEFI-beállítást megváltoztatnál, nyiss terminált rendszergazdaként a Windowsban, és futtasd:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Amikor készen állsz a BitLocker visszakapcsolására, indítsd el a Windowst a számítógéped saját rendszerindító menüjéből, és futtasd ezt egy rendszergazdai terminálban.

```powershell
manage-bde -protectors -enable C:
```

### A Secure Boot kikapcsolása

1. Ha BitLockerrel használod a Windowst, először [függeszd fel](#windows-and-bitlocker).
2. Indíts újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** opciót **Disabled** értékre.
3. Vissza az Omarchyban futtasd:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ha felfüggesztetted a BitLockert, indítsd el a Windowst, és [kapcsold vissza](#windows-and-bitlocker).

### Hibaelhárítás

| Probléma | Javítás |
|---|---|
| Az ellenőrzés DKMS-modulokat említ | A DKMS-modulok olyan illesztőprogramok, amelyeket a számítógéped maga épített, és a Secure Boot nem tudja betölteni őket. Távolítsd el az általa megnevezett `-dkms` csomagot és a megmaradt mappáját a `/var/lib/dkms` alatt, vagy cseréld le az Omarchy aláírt változatára, például az `nvidia-open-dkms` helyett a `linux-omarchy-nvidia-open` csomagra. Xbox-kontrollerekhez futtasd az `omarchy install gaming xbox-controllers` parancsot. Az aláírt illesztőprogramok megkövetelik, hogy a `linux-omarchy` legyen az egyetlen kerneled, és ne legyen visszatartva a frissítésektől. |
| Hiányzik a TPM 2.0 | Kapcsold be a **TPM 2.0**-t (Intel PTT vagy AMD fTPM) az UEFI-beállításaidban. Ha van PCR bank beállítás, válaszd a **SHA-256** opciót. |
| Az IOMMU nem érhető el | Kapcsold be az **Intel VT-d** vagy az **AMD-Vi** opciót az UEFI-beállításaidban. |
| `iommu.passthrough=0 missing or overridden` | Futtasd a `sudo omarchy boot rebuild` parancsot, és indítsd újra. |
| `immutable` kulcshiba a regisztrálás során | A firmware-ed lehet, hogy csak egyetlen kulcsot törölt. Ha új kulcsokkal állítod be, használd azt az opciót, amely **minden** Secure Boot kulcsot töröl. |
| `SecureBoot=0` újraindítás után | Kapcsold be a **Secure Boot** opciót az UEFI-beállításaidban. ASUS alaplapokon állítsd az **OS Type** opciót is **Windows UEFI Mode** értékre. |
| `extra signature` hiba | Egy másik eszköz, például az `sbctl sign`, újra aláírta az Omarchy rendszerindító fájljait. Futtasd a `sudo omarchy boot secure status` parancsot, és használd a `sudo sbctl remove-file <path>` parancsot minden olyan útvonalhoz, amely a `sbctl tracking` sorban szerepel. Ha a hiba a kernelt nevezi meg, telepítsd újra a `sudo pacman -S linux-omarchy` paranccsal. Ha a rendszerbetöltőt nevezi meg, futtasd a `sudo pacman -S systemd-boot-omarchy-signed` parancsot. Ezután futtasd a `sudo omarchy boot rebuild` parancsot. Ne használd az `sbctl sign` parancsot az Omarchy fájljain. |
| A gyári visszaállítás vagy a pillanatkép-visszaállítás nem hajlandó futni | Először [kapcsold ki a Secure Bootot](#turn-off-secure-boot). |
