# Biztonság

Az Omarchy rendkívül komolyan veszi a biztonságot. Arra tervezték, hogy olyan operációs rendszer legyen, amelyet _valódi munkára_ használhatsz a _valódi világban_, ahol egy laptop elvesztése nem vezethet biztonsági vészhelyzethez. Azonnal, minden beállítás nélkül:

- **A jelenlegi Omarchy ISO titkosítja a rendszert és a fájljaidat.** A LUKS rendszert használja, a szokásos Linux-lemeztitkosítást. A lemezjelszavad védi a fájljaidat, ha a számítógéped elveszik vagy ellopják. A régebbi telepítések titkosítás nélkül készülhettek.
- **A tűzfal be van kapcsolva.** Minden bejövő forgalom blokkolva van, kivéve azt a keveset, amire egy otthoni hálózatnak szüksége van. Lásd [a tűzfalat](#the-firewall).
- **A biztonsági javítások gyorsan megérkeznek.** Az Arch, az a disztribúció, amelyre az Omarchy épül, gördülő disztribúció, ezért bármely sebezhetőség javítása elérhető, amint becsomagolták. Futtasd az `omarchy update` parancsot, és már meg is van.
- **A szoftvereid rövid forráslistáról érkeznek.** Lásd [honnan érkeznek a szoftvereid](#where-your-software-comes-from).

E fejezet további része arról szól, mit változtathatsz meg: a jelszavaidat, azt, mikor kéri őket a gép, hogyan adhatsz tovább egy gépet, és a Secure Boot beállítását. Az ujjlenyomatos és FIDO2 bejelentkezéshez lásd a [hardveres hitelesítést](38-hardware-authentication.md).

## A jelszavaid megváltoztatása

Egy titkosított telepítésnek két jelszava van: az egyik rendszerindításkor oldja fel a meghajtót, a másik a bejelentkezéshez és a `sudo` használatához kell. A telepítő azonosra állítja őket, és az Omarchy menüben (`Super + Space`) található _Update > Password_ mindkettőt együtt változtatja meg, így azonosak maradnak. Először a jelenlegi meghajtójelszót kéri, majd az újat, megváltoztatja a meghajtó jelszavát, majd ehhez igazítja a bejelentkezési jelszavadat.

- Meghajtótitkosítás nélküli gépen csak a bejelentkezési jelszavadat változtatja meg.
- Ha egy módosítás megszakad, futtasd újra az _Update > Password_ menüpontot. Azt a jelszót kéri, amely most feloldja a meghajtót, befejezi a módosítást, és arra állítja a bejelentkezési jelszavadat.
- Egy másik titkosított meghajtó jelszavának megváltoztatásához futtasd az `omarchy drive password` parancsot egy terminálban.

## Jelszó nélküli sudo

Néha azt akarod, hogy a `sudo` ne kérdezzen többet, leggyakrabban akkor, amikor egy AI-ügynök hosszú rendszerfeladatot végez helyetted. A _Setup > Security > Passwordless Sudo_ megkérdezi, mennyi ideig engedélyezed a hozzáférést: **15 perc**, **1 óra**, **1 nap** vagy **véglegesen**. Amíg a hozzáférés aktív, egy piros figyelmeztető ikon jelenik meg a felső sávban a többi jelző mellett. Kattints rá, vagy futtasd újra a parancsot a hozzáférés kikapcsolásához. Saját percszámot is megadhatsz (1 és 1440 között) az `omarchy security passwordless sudo 30` paranccsal, vagy használd az `omarchy security passwordless sudo permanent` parancsot.

Az időzített hozzáférés automatikusan lejár, azonnal azután is, hogy a gép felfüggesztésből ébred, amely átlépte a határidőt. A számítógép újraindítása hamarabb véget vet neki. A végleges hozzáférés túléli az újraindításokat, és engedélyezve marad, amíg ki nem kapcsolod.

Egy Omarchy-frissítés hamarabb véget vethet az időzített hozzáférésnek. Ha pedig a parancs engedélyezési vagy takarítási hibát jelez, oldd meg azt, mielőtt újra próbálkozol: a hiba nem azt jelenti, hogy a jelszó nélküli hozzáférés ki van kapcsolva.

Lásd tisztán ezt az egyet: amíg be van kapcsolva, bármi, ami a felhasználódként fut, bármit megtehet rootként anélkül, hogy megkérdezné. Pontosan ez a lényege, és pontosan ez a kockázata is.

## Jelszó nélküli bejelentkezés

Egyes gépeknek úgy kell elindulniuk, hogy senki nincs ott, aki beírná a lemezjelszót: egy távoli gépnek, egy otthoni szervernek, vagy egy olyan gépnek, amelyet egy ügynöknek adtál át. A _Setup > Security > Passwordless Login_ egy olyan kulcsot helyez a rendszerindító képfájlba, amely feloldja a lemezt, így a gép egyenesen az asztalodra indul, a **következő rendszerindításra**, a **következő 3 rendszerindításra** vagy **mindig**. Az alvásból való ébredéskor sem kéri többé a jelszavadat. Futtasd újra a kikapcsolásához, ami eltávolítja a kulcsot a lemezről.

Amíg be van kapcsolva, a titkosítás már nem védi a gépet attól, aki elveszi: a kulcs vele együtt utazik. Csak addig tartsd bekapcsolva, amíg szükséged van rá. (Az ilyen gépek felügyelet nélküli telepítéséhez lásd a [felügyelet nélküli telepítéseket](06-unattended-installs.md).)

## SSH-kulcsok

Minden TPM-mel rendelkező számítógépnek, ez az a biztonsági chip, amelyet 2016 óta a legtöbb laptopba beépítenek, lehet saját SSH-kulcsa, amely ahhoz a chiphez kötődik. Soha nem másolódik semmi titkos a számítógépeid között, és egy laptop elvesztése egyetlen kulcs eltávolítását jelenti. Futtasd az `omarchy security ssh key` parancsot ennek a számítógépnek a nyilvános kulcsának megtekintéséhez. Első alkalommal létrehoz egyet.

A kulcs jelmondat és kérdés nélkül működik, és a fájlja bármely más gépen használhatatlan, ezért nem másolható le és nem használható máshol. Egy program, amely ezen a számítógépen a felhasználódként fut, továbbra is használhatja, amíg fut. A TPM-kulcsok ECDSA típusúak, nem Ed25519 típusúak, és a GitHub és az OpenSSH is elfogadja őket.

A TPM nélküli számítógép, például egy Apple Silicon Mac, nem kap kulcsot az Omarchytól. Hozd a sajátodat, jelmondattal.

Ha a kulcsot a számítógépeid között akarod használni, jelentkezz be a `gh auth login` paranccsal, hogy megjelenjen a Publish és a Revoke az SSH menüben.

1. Válaszd a _Setup > Security > SSH > Publish SSH Key to GitHub_ menüpontot minden számítógépen, vagy futtasd az `omarchy security ssh publish` parancsot. Létrehozza a kulcsot, ha még nincs, kimásolja, és megnyitja a GitHub oldalát a hozzáadásához. Nevezd el a számítógép nevével, hogy meg tudd különböztetni őket. Ez teszi lehetővé azt is, hogy SSH-n keresztül `git push` parancsot futtass.
2. Azon a számítógépen, amelyre be akarsz jelentkezni, válaszd a _Setup > Security > SSH > Allow SSH Logins_ menüpontot, és válaszd a kulcsaid GitHubról való lekérését.
3. Amikor új számítógépet adsz hozzá vagy egyet kivonsz a használatból, válaszd a _Setup > Security > SSH > Sync SSH Keys from GitHub_ menüpontot (vagy futtasd az `omarchy security ssh sync` parancsot) azokon a gépeken, amelyekre bejelentkezel. Hozzáadja az azóta közzétett kulcsokat, és eltávolítja azokat, amelyeket töröltél a GitHubról. A kézzel hozzáadott kulcsokat békén hagyja. Minden fiók a GitHub-fiókazonosítójához van rögzítve, így ha valaki más valaha átveszi a felhasználónevedet, a szinkronizálás megtagadja a műveletet, ahelyett hogy beengedné a kulcsait. A saját fiókod átnevezése után szinkronizáld az új nevet.

Egy számítógép kivonásához, vagy egy elvesztett számítógép hozzáférésének megszüntetéséhez válaszd a _Setup > Security > SSH > Revoke SSH Key on GitHub_ menüpontot (vagy futtasd az `omarchy security ssh revoke` parancsot). Megnyitja a GitHub kulcsaidat tartalmazó oldalát, és megmutatja ennek a számítógépnek az ujjlenyomatát, így a megfelelőt törölheted, majd szinkronizálj a 3. lépésben leírtak szerint. Ha törlöd az utolsó kulcsot a GitHub-fiókodon, a szinkronizálás megtagadja a műveletet, ahelyett hogy kizárna, ezért távolítsd el kézzel a hozzá tartozó `github:` sort a `~/.ssh/authorized_keys` fájlból.

Ha egy szinkronizált fiók minden kulcsa már rendelkezik helyi SSH-korlátozásokkal, a szinkronizálás rögzíti a GitHub-fiókazonosítóját egy `# omarchy-ssh-sync` megjegyzésben a `~/.ssh/authorized_keys` fájlban. Távolítsd el azt a megjegyzést a szinkronizálás leállításához, miközben megtartod a korlátozott kulcsaidat.

A GitHub eltávolítja azokat a kulcsokat, amelyeket egy éve nem használtak vele. Egy olyan számítógép, amely csak a többi számítógépedre jelentkezik be, így kiesik, és a következő szinkronizálás eltávolítja a hozzáférését.

## SSH-ügynök

TPM-mel rendelkező számítógépen az Omarchy azonnal futtat egy SSH-ügynököt: a TPM-ügynököt, amely ennek a számítógépnek a kulcsát tartja. A többi, `ssh-add` paranccsal hozzáadott kulcs mögötte az OpenSSH saját ügynökéhez kerül, így egy ügynök szolgálja ki mindkettőt, és bejelentkezésenként egyszer írod be egy kulcs jelmondatát.

Ha korábban a régebbi gcr ügynököt állítottad be, az Omarchy békén hagyta. Válaszd a _Setup > Security > SSH > Switch SSH to TPM_ menüpontot az átálláshoz, majd jelentkezz ki és vissza. Létrehozza ennek a számítógépnek a kulcsát, és ha a `~/.ssh/config` a gcr felé irányítja az ssh-t, azt a sort a TPM-ügynökre mutatja át, és megtartja a régi fájlt `~/.ssh/config.bak` néven. Futtasd az `ssh-add path/to/private-key` parancsot minden bejelentkezés után egy olyan kulcs feloldásához, amelyet a gcr korábban a kulcstartódból oldott fel.

Ha az 1Passwordöt használod SSH-hoz, annak `IdentityAgent` sora a `~/.ssh/config` fájlban megkerüli ennek a számítógépnek a kulcsát az ssh számára, és ezt az `omarchy security ssh key` is jelzi. Távolítsd el azt a sort a TPM-kulcs használatához, vagy tartsd meg mindkettőt: a `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` megmutatja, hogyan érheti el a TPM-ügynök az 1Password kulcsait is.

## A tűzfal

A tűzfal alapértelmezetten be van kapcsolva, és minden bejövő forgalmat blokkol, néhány kivétellel:

| Beengedve | Miért |
| --- | --- |
| 53317-es port | [LocalSend](https://localsend.org/) fájlmegosztás |
| Multicast DNS (5353-as port) | Lehetővé teszi, hogy a nyomtatók és más eszközök a hálózatodon megtalálják egymást. A számítógéped nevét is bejelenti ott. |
| Ping, DHCP és UPnP-felderítés | Az UFW szokásos engedélyei, beleértve a cím lekérését a routeredtől |
| DNS-lekérdezések Docker-konténerekből | Csak a Docker híd címén (172.17.0.1) fogadva, a számítógép saját feloldóján, a Docker által a konténereinek adott privát címtartományokból |

Két további dolog is le van zárva, amelyekről azt várnád, hogy nyitva vannak:

- **Az SSH ki van kapcsolva**, amíg be nem kapcsolod a _Setup > Security > SSH > Allow SSH Logins_ menüponttal, amely engedélyezi az SSH-kulcsodat, kikapcsolja a jelszavas bejelentkezéseket, és csak ezután nyitja meg a 22-es portot (sebességkorlátozással a nyers erő elleni védelem érdekében). Ugyanabban a menüben a _Stop SSH Logins_ újra kikapcsolja.
- **A Docker nem nyithat véletlenül portokat a világ felé.** Az Omarchy az [ufw-docker](https://github.com/chaifeng/ufw-docker) beállítást használja, hogy a konténereid ne legyenek kitéve.

## Honnan érkeznek a szoftvereid

Alapértelmezetten az Omarchy csak az Arch saját core/extra/multilib tárolóiból származó csomagokra támaszkodik (ARM gépeken az Arch Linux ARM tárolóira) és a saját Omarchy Package Repository tárolójára. Telepíthetsz szoftvert az AUR-ból, de az alaptelepítés nem teszi. Csak néhány választható telepítés, például a harmadik féltől származó böngészők, húz az AUR-ból.

Az Omarchy terjesztési infrastruktúrája (az ISO-k, az Omarchy-csomagok, az Arch-tükör) a Cloudflare CDN-jén fut, annak DDoS-védelme mögött, ami elérhetően tartja. Minden alá van írva, lásd az [aláírókulcsokat](#signing-keys).

## Egy már használt gép továbbadása

Ha átadod a gépedet valaki másnak, nem kell újratelepítened. Futtasd az Omarchy menüben a _Remove > Factory Reset_ menüpontot, írd be a `reset` szót a megerősítéshez, add meg a meghajtótitkosítási jelszavadat, ha kéri, és indítsd újra.

Ez töröl minden felhasználói fiókot és mindent a `/home` könyvtárban, eldobja az összes csomagot és rendszermódosítást, amelyet a telepítés óta végeztél, és törli a gép identitását: a hálózati kapcsolatokat, a gazdagépkulcsokat és mindent. Ami ezután elindul, az az első rendszerindításkori telepítővarázsló, amely készen áll arra, hogy az új tulajdonos megadja a saját nevét és egy jelszót, amely akkor is feloldja a meghajtót, ha az titkosított.

Három dolgot tudj meg előtte:

- Úgy működik, hogy visszaállítja a telepítő által készített alap [pillanatképet](48-system-snapshots.md), ezért csak az Omarchy ISO-ról telepített gépeken elérhető.
- A gyári visszaállítás nem biztonságos törlés. Titkosítatlan meghajtón törli a fájljaidat, titkosított meghajtón pedig megváltoztatja a jelszót anélkül, hogy újra titkosítaná, ami ott volt. Ha az adatok érzékenyek voltak, használd a meghajtó gyártójának biztonságos törlési eljárását, mielőtt újratelepíted és átadod a gépet.
- Ha bekapcsoltad a Secure Boot funkciót, a visszaállítás előtt [kapcsold ki](#turn-off-secure-boot). Egy olyan gép, amelyet a Secure Boot érdekében systemd-boot rendszerre állítottak át, visszatér az eredeti rendszerbetöltőjéhez, így a következő tulajdonosa az elejétől állítja be a Secure Boot funkciót.

## Aláírókulcsok

Minden Omarchy ISO és csomag alá van írva, így ellenőrizheted, hogy amit letöltöttél, az az, amit az Omarchy közzétett. Az összes ISO-aláírás és Omarchy-tárolóbeli csomag nyilvános kulcsa a `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ellenőrzés az openpgp.org oldalon](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Az `omarchy/omarchy-keyring` csomag is tartalmazza, és ezen keresztül jut el minden jövőbeli kulcsváltás a gépedre.

Bármely ISO-kiadás aláírását megtalálod, ha hozzáadod a `.sig` kiterjesztést az URL-jéhez, például `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vagy `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. A kínai kiadás ISO-i ehelyett `omarchy-cn` előtaggal kezdődnek, például `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

A Secure Boot arra készteti a számítógépedet, hogy ellenőrizze, a rendszerbetöltő (az a kis program, amely elindítja az Omarchyt) és a kernel alá van-e írva, mielőtt elindítja őket, így semmi manipulált dolog nem töltődhet be rendszerindításkor. A mindennapi használathoz nincs rá szükséged, de egyes játékoknak igen, például a [Fortnite](23-gaming.md#fortnite) játéknak.

A legtöbb Intel és AMD PC-n működik, valamint UEFI ARM64 gépeken TPM 2.0-val, ARM SMMU-val és az aláírt ARM64 kernellel (`linux-omarchy-efi-signed`, például a támogatott Snapdragon laptopokon). Nem elérhető Mac gépeken, a Raspberry Pi eszközön, a Steam Deck eszközön, a HP ZBook Ultra G3a 16 eszközön, vagy TPM 2.0 vagy UEFI Secure Boot kulcskezelés nélküli ARM gépeken. A ZBook egy alvási kerülőmegoldást igényel, amely ütközik a Secure Boot funkcióval.

A beállítás legegyszerűbb módja az Omarchy menüben (`Super + Space`) található _Setup > Security > Secure Boot_, amely végigvezet az alábbiak mindegyikén, és minden újraindítás után újra megnyílik. Ha az a menüpont nincs ott, a Secure Boot nem elérhető ezen a telepítésen. Az alábbi lépések ugyanazt írják le kézzel elvégezve.

Több lépés az UEFI-beállításokban történik, azon a firmware-beállító képernyőn, amelyet korábban BIOS-nak hívtak. A `systemctl reboot --firmware-setup` közvetlenül oda indít újra.

### Mielőtt elkezdenéd

Tudd, miről mondasz le:

- A hibernálás nem működik, amíg a Secure Boot be van kapcsolva.
- Egyes régebbi pillanatképek nem állíthatók vissza.

Ezután ellenőrizd ezek mindegyikét:

- **Windows BitLockerrel?** [Függeszd fel a BitLockert](#windows-and-bitlocker), mielőtt bármit megváltoztatnál az UEFI-beállításokban.
- **Naprakész?** Futtasd az `omarchy update` parancsot, és indítsd újra, ha kéri.
- **A TPM 2.0 és az IOMMU be van kapcsolva?** Az UEFI-beállításokban kapcsold be a **TPM 2.0** funkciót, a számítógépedben lévő biztonsági chipet (gyakran Intel PTT vagy AMD fTPM néven szerepel), és az **IOMMU** funkciót, amely elkeríti, mit érhetnek el az eszközök a memóriában (Intel VT-d vagy AMD-Vi).
- **Törölheted a Secure Boot kulcsokat?** Az UEFI-beállításaidnak lehetővé kell tenniük. Egyes laptopok, például sok Razer Blade, nem teszik lehetővé, és még nem használhatják a Secure Boot funkciót.
- **Még mindig Limine rendszeren vagy MBR lemezzel?** Mielőtt az Omarchy átválthatna systemd-boot rendszerre a Secure Boot érdekében, az EFI rendszerpartíciót tartalmazó lemeznek GPT-t kell használnia. Az átváltás leáll, mielőtt változtatásokat végezne, ha MBR-t (`dos`) talál.
- **Melyik rendszerbetöltő?** Futtasd az `omarchy boot backend` parancsot. Ha azt írja, hogy `limine`, a menüt kell használnod az alábbi lépések helyett, mert először átállítja a számítógépedet systemd-boot rendszerre, arra a rendszerbetöltőre, amelyre a Secure Bootnak szüksége van. Ez két újraindítást igényel, és nem vonható vissza. Az átállás törli a régebbi pillanatképeidet, és a Windows lekerülhet a rendszerindító menüről, ezért kezdés előtt győződj meg arról, hogy a számítógéped saját rendszerindító menüje el tudja indítani a Windowst.

### A Secure Boot bekapcsolása

1. Ellenőrizd, készen áll-e a számítógéped.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ha semmit nem ír ki, készen állsz. Ha problémát jelez, javítsd ki (lásd a [Hibaelhárítást](#troubleshooting)), és futtasd újra az ellenőrzést.

2. Ha már beállítottad az Omarchy Secure Boot funkciót és megtartottad a kulcsait, vagy a `sbctl` eszközzel kezeled a kulcsaidat, ugorj a 3. lépésre. Ha más egyéni Secure Boot kulcsokra támaszkodsz, állj meg itt, és egyeztess azzal, aki azokat a kulcsokat kezeli. A törlésük megakadályozhatja egy másik operációs rendszer elindulását. Egyébként indíts újra az UEFI-beállításokba a `systemctl reboot --firmware-setup` paranccsal, töröld az összes Secure Boot kulcsot az alábbi táblázat szerint, majd ments és lépj ki.

3. Visszatérve az Omarchyba, regisztráld a Secure Boot kulcsokat:

   ```bash
   sudo omarchy boot secure enable
   ```

   A Snapdragon X2 HP OmniBook Ultra 14 eszközön indíts újra közvetlenül az UEFI-beállításokba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** beállítást **Enabled** értékre az Omarchy indítása előtt. A **Clear All Secure Boot Keys** utáni első rendszerindításkor a HP firmware egyszer törölheti az újonnan regisztrált kulcsokat (akkor is, ha közvetlenül az UEFI-be lépsz be); ha az UEFI továbbra is azt mutatja, hogy **Platform Key: Not Enrolled**, lépj ki mentés nélkül, regisztráld újra még egyszer, majd engedélyezd a **Secure Boot** funkciót az UEFI-ben. Más modelleken indíts újra a szokásos módon.

4. A legtöbb számítógép ezután magától bekapcsolja a Secure Boot funkciót. Ha a tiéd nem teszi, kapcsold be az UEFI-beállításokban. ASUS alaplapokon állítsd az **OS Type** beállítást is **Windows UEFI Mode** értékre.

5. Ellenőrizd, hogy működik. Minden sornak azt kell írnia, hogy `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ha felfüggesztetted a BitLockert, indítsd el a Windowst, és [kapcsold vissza](#windows-and-bitlocker).

### A Secure Boot kulcsok törlése

Válaszd azt a lehetőséget, amely **minden** kulcsot töröl. Ne válaszd a **Restore Factory Keys**, a **Reset All Keys** vagy a **Reset BIOS Defaults** lehetőséget. A menünevek modellenként eltérnek, ezért nézd meg a számítógéped kézikönyvét, ha nem találod.

| Márka | Hol találod |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: engedélyezd a **Custom Mode** beállítást, majd a **Delete All Keys** lehetőséget. Hagyd bekapcsolva a Custom Mode beállítást. Az InsydeH2O _Security_ menüvel rendelkező modelleken (például az XPS 13 DX13260 eszközön) állítsd a **Secure Boot** beállítást **Enabled** értékre, a **Select Secure Mode** beállítást **Audit Mode** értékre, majd az _Expert Key Management_ alatt engedélyezd a **Custom Mode** beállítást, és állítsd a **Delete all Keys** beállítást **YES** értékre; fogadd el az újraindításkor megjelenő megerősítő kódot. Lásd a [Hibaelhárítást](#troubleshooting). Ha ezután egy grafikus kártyával rendelkező asztali gépen a képernyő fekete marad indításkor, csatlakoztasd a monitort inkább az alaplaphoz. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Egyes modelleken a **Reset to Setup Mode** nem törli mindet. |
| **ASUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, kapcsold ki a **Provision Factory Default Keys** beállítást, majd _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd _Key Management > Reset to Setup Mode_. Válaszolj nemmel, ha felajánlja a **Reset without saving** lehetőséget. |
| **ASRock** | _Security > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (vagy _Boot Options_ az OmniBook eszközön): **Clear All Secure Boot Keys**, majd erősítsd meg újraindításkor. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Hagyd bekapcsolva az **Enforce Secure Boot** beállítást. |

### Windows és BitLocker

A BitLocker a Windows lemeztitkosítása, és kérheti a helyreállítási kulcsát, amikor a rendszerindítási beállítás megváltozik. Ezért ha a Windowst BitLockerrel is használod, függeszd fel, amíg beállítod a Secure Boot funkciót. (Itt a felfüggesztés elegendő. Az Omarchy Windows mellé telepítése más: ahhoz a BitLockert [teljesen ki kell kapcsolni](04-dual-boot-install.md#bitlocker).)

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
3. Visszatérve az Omarchyba, futtasd:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ha felfüggesztetted a BitLockert, indítsd el a Windowst, és [kapcsold vissza](#windows-and-bitlocker).

### Hibaelhárítás

| Probléma | Javítás |
|---|---|
| Az ellenőrzés DKMS-modulokat említ | A DKMS-modulok olyan illesztőprogramok, amelyeket a számítógéped maga épített, és a Secure Boot nem tudja betölteni őket. Távolítsd el az általa megnevezett `-dkms` csomagot és annak megmaradt mappáját a `/var/lib/dkms` könyvtárban, vagy cseréld le az Omarchy aláírt változatára, például a `linux-omarchy-nvidia-open` csomagra az `nvidia-open-dkms` helyett. Xbox-kontrollerekhez futtasd az `omarchy install gaming xbox-controllers` parancsot. Az aláírt illesztőprogramokhoz a `linux-omarchy` kernelt kell egyedüli kernelként használnod, és nem szabad visszatartanod a frissítésektől. |
| Hiányzik a TPM 2.0 | Kapcsold be a **TPM 2.0** funkciót (Intel PTT vagy AMD fTPM) az UEFI-beállításokban. Ha van PCR bank beállítás, válaszd a **SHA-256** lehetőséget. |
| Az IOMMU nem elérhető | Kapcsold be az **Intel VT-d** vagy az **AMD-Vi** funkciót az UEFI-beállításokban. |
| `iommu.passthrough=0 missing or overridden` | Futtasd a `sudo omarchy boot rebuild` parancsot, és indíts újra. |
| `immutable` kulcshiba a regisztráció során | Lehet, hogy a firmware csak egy kulcsot törölt. Ha új kulcsokkal állítod be, használd azt a lehetőséget, amely **minden** Secure Boot kulcsot töröl. |
| A telepítő folyamatosan a kulcsok törlését kéri, vagy az UEFI csak **Audit Mode** lehetőséget kínál | Az érintett Dell firmware-en töröld az összes Secure Boot kulcsot, és válaszd az **Audit Mode** lehetőséget az UEFI-ben. Az XPS 13 DX13260 InsydeH2O firmware-en (a _Security_ lapon) állítsd a **Secure Boot** beállítást **Enabled** értékre, a **Select Secure Mode** beállítást **Audit Mode** értékre, majd az _Expert Key Management_ alatt állítsd a **Custom Mode** beállítást **Enabled** értékre és a **Delete all Keys** beállítást **YES** értékre, és fogadd el az újraindításkor megjelenő megerősítő kódot. A Secure Boot kényszerítése kikapcsolva marad, amíg a firmware Audit Mode módban van. Indítsd el az Omarchyt, és nyisd meg a _Setup > Security > Secure Boot_ menüpontot. Válaszd a **Re-enroll Secure Boot keys** lehetőséget, ha felajánlja, majd erősítsd meg az **Enable Secure Boot now?** kérdést, és kövesd a varázsló újraindítási utasításait. |
| `SecureBoot=0` újraindítás után | Kapcsold be a **Secure Boot** funkciót az UEFI-beállításokban. ASUS alaplapokon állítsd az **OS Type** beállítást is **Windows UEFI Mode** értékre. |
| `extra signature` hiba | Egy másik eszköz, például a `sbctl sign`, újra aláírta az Omarchy rendszerindító fájljait. Futtasd a `sudo omarchy boot secure status` parancsot, és használd a `sudo sbctl remove-file <path>` parancsot a `sbctl tracking` sorban felsorolt minden útvonalhoz. Ha a hiba a kernelt nevezi meg, telepítsd újra a `sudo pacman -S linux-omarchy` paranccsal. Ha a rendszerbetöltőt nevezi meg, futtasd a `sudo pacman -S systemd-boot-omarchy-signed` parancsot. Ezután futtasd a `sudo omarchy boot rebuild` parancsot. Ne használd a `sbctl sign` parancsot az Omarchy fájljain. |
| A gyári visszaállítás vagy a pillanatkép-visszaállítás nem hajlandó futni | Először [kapcsold ki a Secure Boot funkciót](#turn-off-secure-boot). |
