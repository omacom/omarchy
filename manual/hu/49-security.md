# Biztonság

Az Omarchy rendkívül komolyan veszi a biztonságot. Ez egy olyan operációs rendszernek készült, amelyet _Valódi Munkára_ használhatsz a _Valódi Világban_, ahol egy laptop elvesztése nem vezethet biztonsági vészhelyzethez. A dobozból kivéve, mindenféle beállítás nélkül:

- **A jelenlegi Omarchy ISO titkosítja a rendszeredet és a fájljaidat.** LUKS-t, a szabványos Linux lemeztitkosítást használja. A lemezjelszavad védi a fájljaidat, ha a számítógéped elveszik vagy ellopják. A régebbi telepítések titkosítás nélkül készülhettek.
- **A tűzfal be van kapcsolva.** Minden bejövő forgalom blokkolva van, kivéve azt a keveset, amire egy otthoni hálózatnak szüksége van. Lásd [a tűzfalat](#the-firewall).
- **A biztonsági javítások gyorsan megérkeznek.** Az Arch, az a disztribúció, amelyre az Omarchy épül, gördülő disztribúció, így bármely sebezhetőség javítása elérhető, amint becsomagolták. Futtasd az `omarchy update` parancsot, és már meg is van.
- **A szoftvereid forrásainak listája rövid.** Lásd [honnan származik a szoftvered](#where-your-software-comes-from).

A fejezet többi része arról szól, mit változtathatsz meg: a jelszavaidat, hogy mikor kéri őket a gép, hogyan adhatsz tovább egy gépet, és a Secure Bootról. Az ujjlenyomatos és FIDO2 bejelentkezéshez lásd a [hardveres hitelesítést](38-hardware-authentication.md).

## Jelszavak megváltoztatása

Egy titkosított telepítésnek két jelszava van: az egyik rendszerindításkor feloldja a meghajtót, a másik a bejelentkezéshez és a `sudo` használatához való. A telepítő mindkettőhöz ugyanazt állítja be, és az Omarchy menüben (`Super + Space`) található _Update > Password_ mindkettőt együtt megváltoztatja, így ugyanazok maradnak. Elkéri a jelenlegi meghajtójelszót, majd az újat, megváltoztatja a meghajtóét, majd ehhez igazítja a bejelentkezési jelszavadat.

- Egy meghajtótitkosítás nélküli gépen csak a bejelentkezési jelszavadat változtatja meg.
- Ha egy változtatás megszakad, futtasd újra az _Update > Password_ lehetőséget. Elkéri azt a jelszót, amely most feloldja a meghajtót, befejezi a változtatást, és ehhez állítja be a bejelentkezési jelszavadat.
- Egy másik titkosított meghajtó jelszavának megváltoztatásához futtasd az `omarchy drive password` parancsot egy terminálban.

## Számítógép megosztása

A _Setup > Users > Add_ valaki másnak ad fiókot a számítógépeden. Mindenki saját jelszót választ, és csak erre a jelszóra van szükség annak megmondásához, ki vagy: írd be a tiédet a számítógép indulásakor, és megnyílik az asztalod, írd be az övét, és az övé nyílik meg. A bejelentkezési képernyő ugyanígy működik.

Ha másik személyre akarsz váltani, zárold a képernyőt, és kérd meg, hogy írja be a jelszavát. Az asztalod nyitva marad az övé mögött, és úgy tér vissza, ahogy hagytad, amikor zárolod az övét és beírod a tiédet. A felső sáv jobb végén lévő emberek ikon megmutatja, ki van bejelentkezve, és mennyi helyet foglalnak mindenki fájljai; ha ott kiválasztasz valakit, a képernyő zárolódik számodra. A leállítás vagy újraindítás figyelmeztet, ha valaki más még be van jelentkezve.

- **A rendszergazdák** megváltoztathatják a rendszert, és hozzáadhatnak vagy törölhetnek embereket. **A normál** felhasználók nem tehetik meg.
- Minden jelszónak különböznie kell mindenki másétól. Egy rendszergazda bárki számára újat állíthat be a _Setup > Users_ alatt. A normál felhasználók a sajátjukat az _Update > Password_ alatt változtatják meg, kivéve, ha a számítógép titkosított, ahol ezt egy rendszergazda teszi meg.
- Egy titkosított számítógépen minden személy jelszava feloldja a lemezt, így a lemez csak annyira biztonságos, mint a leggyengébb jelszó. A fiókok a mindennapi használatban távol tartják az embereket egymás fájljaitól, de aki fel tudja oldani a lemezt és ért hozzá, mindent elolvashat rajta, ezért csak olyanokkal ossz meg egy számítógépet, akikben megbízol.
- A Lemezzár (alább) egy személy számára működik. Egy második hozzáadása kikapcsolja, a helyreállítási kulcsával együtt.
- Amikor törölsz valakit, a jelszava többé nem oldja fel a lemezt. Megtarthatod a fájljait, amelyek ezután a tieid lesznek.

## Jelszó nélküli sudo

Néha azt szeretnéd, hogy a `sudo` ne kérdezzen többet, leggyakrabban akkor, amikor egy AI-ügynök hosszú rendszerszintű munkát végez neked. A _Setup > Security > Passwordless Sudo_ ezt kapcsolja be, és bekapcsolva marad, újraindításokon át is, amíg ki nem kapcsolod. Egy figyelmeztető ikon, a legtöbb témában piros, végig ott ül a többi jelző mellett a felső sávban. Kattints rá, vagy futtasd újra a parancsot, hogy kikapcsold a jelszó nélküli sudót. Terminálból ez az `omarchy security passwordless sudo`.

Ha a parancs hitelesítési vagy takarítási hibát jelez, oldd meg, mielőtt újra próbálkoznál: a hiba nem azt jelenti, hogy a jelszó nélküli sudo ki van kapcsolva.

Lásd ezt tisztán: amíg be van kapcsolva, bármi, ami a felhasználódként fut, bármit megtehet rootként, kérdezés nélkül. Pontosan ez a lényege, és pontosan ez a kockázata is.

## Lemezzár

Egy TPM 2.0 biztonsági chippel rendelkező számítógépen a _Setup > Security > Disk Lock_ ehhez a számítógéphez köti a titkosított lemezedet. Indításkor továbbra is ugyanazt a lemezjelszót írod be, de az csak a chippel együtt működik, így aki kiveszi a lemezt, vagy lemásolja, nem tudja feloldani pusztán a jelszóval. Egy új telepítés ezt általában magától bekapcsolja, ha a számítógép támogatja, de kikapcsolva hagyja egy olyan titkosított lemezen, amelyet te magad készítettél elő.

A bekapcsolás helyreállítási kulcsot ad, kivéve, ha a lemeznek már van egy. Mentsd el a jelszókezelődbe: feloldja a lemezt, ha a chipet valaha visszaállítják vagy kicserélik. Válaszd újra a Disk Lock lehetőséget a kikapcsolásához, amit meg kell tenned, mielőtt a lemezt egy másik számítógépbe helyezed vagy kicseréled az alaplapot. Terminálban az `omarchy security tpm` ugyanezt teszi.

## Jelszó nélküli bejelentkezés

Egyes gépeknek úgy kell indulniuk, hogy senki sincs ott, aki beírná a lemezjelszót: egy távoli gépnek, egy otthoni szervernek, vagy egy olyannak, amelyet egy ügynöknek adtál át. A _Setup > Security > Passwordless Login_ egy, a lemezt feloldó kulcsot helyez a rendszerindító képfájlba, így a gép egyenesen az asztalodra indul. Az alvásból vagy egy üresjárati képernyőről való ébredés sem kér többé jelszót, így csak akkor kér, amikor te magad zároltad a képernyőt. Bekapcsolva marad, figyelmeztető ikonnal a felső sávban, amíg rá nem kattintasz az ikonra, vagy újra nem futtatod a kikapcsolásához, ami eltávolítja a kulcsot a lemezről.

Amíg be van kapcsolva, a titkosítás többé nem védi a gépet azzal szemben, aki elviszi: a kulcs vele utazik. Csak addig kapcsold be, amíg szükséged van rá. (Az ilyen gépek beavatkozás nélküli telepítéséhez lásd a [felügyelet nélküli telepítéseket](06-unattended-installs.md).)

## SSH-kulcsok

Minden TPM-mel rendelkező számítógépnek, ez az a biztonsági chip, amelyet 2016 óta a legtöbb laptopba beépítenek, lehet saját, ahhoz a chiphez kötött SSH-kulcsa. Soha semmilyen titok nem másolódik a számítógépeid között, és egy laptop elvesztése egyetlen kulcs eltávolítását jelenti. Futtasd az `omarchy security ssh key` parancsot, hogy lásd ennek a számítógépnek a nyilvános kulcsát. Az első alkalommal létrehoz egyet.

A kulcs jelmondat vagy kérés nélkül működik, és a fájlja bármely más gépen használhatatlan, így nem másolható le és nem használható máshol. Egy program, amely ezen a számítógépen a te felhasználódként fut, továbbra is használhatja, amíg fut. A TPM-kulcsok ECDSA kulcsok, nem Ed25519, és mind a GitHub, mind az OpenSSH elfogadja őket.

Egy TPM nélküli számítógép, például egy Apple Silicon Mac, nem kap kulcsot az Omarchytól. Hozd a sajátodat, jelmondattal.

Ha a kulcsot a számítógépeid között akarod használni, jelentkezz be a `gh auth login` paranccsal, hogy megjelenjen a Publish és a Revoke az SSH menüben.

1. Válaszd a _Setup > Security > SSH > Publish Key to GitHub_ lehetőséget minden számítógépen, vagy futtasd az `omarchy security ssh publish` parancsot. Létrehozza a kulcsot, ha még nincs, lemásolja, és megnyitja a GitHub oldalát a hozzáadásához. Nevezd el a számítógép nevével, hogy meg tudd különböztetni őket. Ez teszi lehetővé azt is, hogy SSH-n keresztül `git push` parancsot adj ki.
2. Egy számítógépen, amelyre be akarsz jelentkezni, válaszd a _Setup > Security > SSH > Allow Logins_ lehetőséget, és válaszd azt, hogy a GitHubról szerzi be a kulcsaidat.
3. Amikor hozzáadsz vagy nyugdíjazol egy számítógépet, válaszd a _Setup > Security > SSH > Sync Keys from GitHub_ lehetőséget (vagy futtasd az `omarchy security ssh sync` parancsot) azokon a gépeken, amelyekre bejelentkezel. Hozzáadja az azóta közzétett kulcsokat, és eltávolítja azokat, amelyeket töröltél a GitHubról. A kézzel hozzáadott kulcsokat békén hagyja. Minden fiók a GitHub-fiókazonosítójához van rögzítve, így ha valaki más valaha átveszi a felhasználónevedet, a szinkronizálás visszautasítja, ahelyett, hogy beengedné a kulcsait. A saját fiókod átnevezése után szinkronizáld az új nevet.

Egy számítógép nyugdíjazásához, vagy egy elveszett gép kizárásához válaszd a _Setup > Security > SSH > Revoke Key on GitHub_ lehetőséget (vagy futtasd az `omarchy security ssh revoke` parancsot). Megnyitja a GitHub kulcsaidat tartalmazó oldalát, és megmutatja ennek a számítógépnek az ujjlenyomatát, hogy a megfelelőt törölhesd, majd szinkronizálj a 3. lépésben leírtak szerint. Ha törlöd az utolsó kulcsot a GitHub-fiókodon, a szinkronizálás visszautasít, ahelyett, hogy kizárna, ezért távolítsd el a `github:` sorát a `~/.ssh/authorized_keys` fájlból kézzel.

Ha egy szinkronizált fiók minden kulcsának már vannak helyi SSH-korlátozásai, a szinkronizálás rögzíti a GitHub-fiókazonosítóját egy `# omarchy-ssh-sync` megjegyzésben a `~/.ssh/authorized_keys` fájlban. Távolítsd el ezt a megjegyzést, hogy leállítsd a szinkronizálást, miközben megtartod a korlátozott kulcsaidat.

A GitHub eltávolítja azokat a kulcsokat, amelyeket egy éve nem használtak vele. Egy számítógép, amely csak a többi számítógépedre jelentkezik be, így kiesik, és a következő szinkronizálás megszünteti a hozzáférését.

## SSH-ügynök

Egy TPM-mel rendelkező számítógépen az Omarchy a dobozból SSH-ügynököt futtat: a TPM-ügynököt, amely ennek a számítógépnek a kulcsát tartja. A `ssh-add` paranccsal hozzáadott más kulcsok az OpenSSH saját, mögötte lévő ügynökéhez kerülnek, így egy ügynök szolgálja ki mindkettőt, és egy kulcs jelmondatát bejelentkezésenként egyszer írod be.

Ha korábban a régebbi gcr ügynököt állítottad be, az Omarchy békén hagyta. Válaszd a _Setup > Security > SSH > Switch to TPM_ lehetőséget az átálláshoz, majd jelentkezz ki és vissza. Létrehozza ennek a számítógépnek a kulcsát, és ha a `~/.ssh/config` az ssh-t a gcr-hez küldi, azt a sort a TPM-ügynökre irányítja, és a régi fájlt `~/.ssh/config.bak` néven őrzi meg. Minden bejelentkezés után futtasd az `ssh-add path/to/private-key` parancsot egy olyan kulcs feloldásához, amelyet a gcr korábban a kulcstartódból oldott fel.

Ha 1Passwordöt használsz SSH-hoz, annak `IdentityAgent` sora a `~/.ssh/config` fájlban az ssh-t ennek a számítógépnek a kulcsa mellett küldi el, és az `omarchy security ssh key` ezt jelzi is. Távolítsd el ezt a sort a TPM-kulcs használatához, vagy tartsd meg mindkettőt: a `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` megmutatja, hogyan érheti el a TPM-ügynök az 1Password kulcsait is.

## A tűzfal

A tűzfal alapértelmezés szerint be van kapcsolva, és minden bejövő forgalmat blokkol, néhány kivétellel:

| Beengedett forgalom | Miért |
| --- | --- |
| 53317-as port | [LocalSend](https://localsend.org/) fájlmegosztás |
| Multicast DNS (5353-as port) | Lehetővé teszi, hogy a nyomtatók és más eszközök a hálózatodon megtalálják egymást. A számítógéped nevét is bejelenti ott. |
| Ping, DHCP és UPnP-felderítés | A UFW szabványos engedélyei, beleértve a címszerzést az útválasztódtól |
| DNS-lekérdezések Docker-konténerektől | Csak a Docker híd címén (172.17.0.1), a számítógép saját feloldójánál fogadja el őket, a Docker által a konténereinek adott privát címtartományokból |

Két további dolog is le van zárva, amelyekről azt várhatnád, hogy nyitva vannak:

- **Az SSH ki van kapcsolva**, amíg be nem kapcsolod a _Setup > Security > SSH > Allow Logins_ segítségével, amely engedélyezi az SSH-kulcsodat, kikapcsolja a jelszavas bejelentkezéseket, és csak ezután nyitja meg a 22-es portot (a nyers erő elleni védelem érdekében sebességkorlátozással). Ugyanebben a menüben a _Stop Logins_ újra kikapcsolja.
- **A Docker nem nyithat véletlenül portokat a világ felé.** Az Omarchy a [ufw-docker](https://github.com/chaifeng/ufw-docker) beállítást használja, hogy a konténereid ne legyenek kitéve.

## Honnan származik a szoftvered

Alapértelmezés szerint az Omarchy csak az Arch saját core/extra/multilib tárolóiból származó csomagokra támaszkodik (ARM gépeken az Arch Linux ARM tárolóira), valamint saját Omarchy Package Repository tárolójára. A beépített böngésző- és szerkesztőtelepítők is ezeket a tárolókat használják. Az AUR-ból továbbra is telepíthetsz szoftvert az _Install > AUR_ segítségével.

Az Omarchy terjesztési infrastruktúrája (az ISO-k, az Omarchy csomagok, az Arch tükör) a Cloudflare CDN-jén fut, annak DDoS-védelme mögött, amely elérhetően tartja. Minden alá van írva, lásd az [aláírókulcsokat](#signing-keys).

## Használt gép továbbadása

Ha a gépedet valaki másnak adod át, nem kell újratelepítened. Futtasd az _Remove > Factory Reset_ lehetőséget az Omarchy menüben, írd be a `reset` szót a megerősítéshez, add meg a meghajtótitkosítási jelszavadat, ha kéri, és indíts újra.

Ez töröl minden felhasználói fiókot és mindent a `/home` alatt, eldobja az összes csomagot és rendszerváltoztatást, amelyet a telepítés óta tettél, és törli a gép identitását: a hálózati kapcsolatokat, a gazdagépkulcsokat és mindent. Ami visszatér, az az első indításkor megjelenő beállítási varázsló, készen arra, hogy új tulajdonosa megadja saját nevét és egy jelszót, amely akkor is feloldja a meghajtót, ha az titkosított.

Három dolgot tudj előre:

- Úgy működik, hogy visszaállítja a telepítő által készített alap [pillanatképet](48-system-snapshots.md), így csak az Omarchy ISO-ról telepített gépeken érhető el.
- A gyári visszaállítás nem biztonságos törlés. Egy titkosítatlan meghajtón törli a fájljaidat, egy titkosítotton pedig megváltoztatja a jelszót anélkül, hogy újratitkosítaná, ami ott volt. Ha az adatok érzékenyek voltak, használd a meghajtó gyártójának biztonságos törlési eljárását, mielőtt újratelepíted és átadod a gépet.
- Ha bekapcsoltad a Secure Bootot, [kapcsold ki](#turn-off-secure-boot) a visszaállítás előtt. Egy olyan gép, amelyet a Secure Boot miatt systemd-bootra helyeztek át, visszatér az eredeti rendszerbetöltőjéhez, így a következő tulajdonosa az elejétől állítja be a Secure Bootot.

## Aláírókulcsok

Minden Omarchy ISO és csomag alá van írva, így ellenőrizheted, hogy amit letöltöttél, az az, amit az Omarchy közzétett. Az összes ISO-aláírás és Omarchy tárolócsomag nyilvános kulcsa a `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ellenőrzés az openpgp.org oldalon](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Az `omarchy/omarchy-keyring` csomag is tartalmazza, és ezen keresztül jut el minden jövőbeli kulcsváltás a gépedre.

Bármely ISO-kiadás aláírását úgy találod meg, hogy hozzáadod a `.sig` kiterjesztést az URL-jéhez, például `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vagy `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. A kínai kiadás ISO-i ehelyett `omarchy-cn` előtaggal kezdődnek, például `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

A Secure Boot arra készteti a számítógépedet, hogy ellenőrizze, a rendszerbetöltő (az a kis program, amely elindítja az Omarchyt) és a kernel alá van-e írva, mielőtt elindítaná őket, így semmi manipulált nem töltődhet be indításkor. A mindennapi használathoz nincs rá szükséged, de egyes játékoknak igen, például a [Fortnite](23-gaming.md#fortnite) esetében.

A legtöbb Intel és AMD PC-n működik, valamint UEFI ARM64 gépeken TPM 2.0-val, ARM SMMU-val és az aláírt ARM64 kernellel (`linux-omarchy-efi-signed`, például a támogatott Snapdragon laptopokon). Nem érhető el Mac gépeken, a Raspberry Pi eszközön, a Steam Decken, vagy TPM 2.0 vagy UEFI Secure Boot kulcskezelés nélküli ARM gépeken.

A beállítás legegyszerűbb módja az Omarchy menüben (`Super + Space`) található _Setup > Security > Secure Boot_, amely végigvezet a beállításon, és minden újraindítás után újra megnyílik. Ha ez a menüpont nincs ott, a Secure Boot nem érhető el ezen a telepítésen. Az alábbi lépések ugyanazt végzik el kézzel. MSI alaplapokon ellenőrizd a firmware előbeállítását is [A Secure Boot bekapcsolása](#turn-on-secure-boot) 4. lépésében.

Számos lépés az UEFI-beállításaidban történik, azon a firmware-beállító képernyőn, amelyet régen BIOS-nak hívtak. A `systemctl reboot --firmware-setup` egyenesen oda indít újra.

### Mielőtt elkezded

Tudd, miről mondasz le:

- A hibernálás nem működik, amíg a Secure Boot be van kapcsolva.
- Egyes régebbi pillanatképek nem állíthatók vissza.

Ezután ellenőrizd ezek mindegyikét:

- **Windows BitLockerrel?** [Függeszd fel a BitLockert](#windows-and-bitlocker), mielőtt bármit megváltoztatnál az UEFI-beállításaidban.
- **Naprakész?** Futtasd az `omarchy update` parancsot, és indíts újra, ha kéri.
- **TPM 2.0 és IOMMU be van kapcsolva?** Az UEFI-beállításaidban kapcsold be a **TPM 2.0**-t, a számítógépedben lévő biztonsági chipet (gyakran Intel PTT vagy AMD fTPM néven szerepel), és az **IOMMU**-t, amely elkeríti, mit érhetnek el az eszközök a memóriában (Intel VT-d vagy AMD-Vi).
- **Tudod törölni a Secure Boot kulcsokat?** Az UEFI-beállításaidnak lehetővé kell tenniük. Egyes laptopok, például sok Razer Blade, nem teszik lehetővé, és még nem tudják használni a Secure Bootot.
- **Még mindig Limine-t használsz MBR lemezzel?** Mielőtt az Omarchy át tudna váltani systemd-bootra a Secure Boot érdekében, az EFI rendszerpartíciódnak otthont adó lemeznek GPT-t kell használnia. A váltás megáll, mielőtt változtatásokat végezne, ha MBR-t (`dos`) talál.
- **Melyik rendszerbetöltő?** Futtasd az `omarchy boot backend` parancsot. Ha azt mondja, `limine`, akkor a menüt kell használnod az alábbi lépések helyett, mert először systemd-bootra helyezi át a számítógépedet, arra a rendszerbetöltőre, amelyre a Secure Bootnak szüksége van. Ez két újraindítást igényel, és nem vonható vissza. Az áthelyezés törli a régebbi pillanatképeidet, és a Windows kieshet az indítómenüből, ezért kezdés előtt győződj meg róla, hogy a számítógéped saját indítómenüje el tudja indítani a Windowst.

### A Secure Boot bekapcsolása

1. Ellenőrizd, készen áll-e a számítógéped.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ha semmit sem ír ki, készen állsz. Ha problémát jelez, javítsd ki (lásd a [Hibaelhárítást](#troubleshooting)), és futtasd újra az ellenőrzést.

2. Ha már beállítottad az Omarchy Secure Bootot és megtartottad a kulcsait, vagy a kulcsaidat `sbctl` segítségével kezeled, ugorj a 3. lépésre. Ha más egyéni Secure Boot kulcsokra támaszkodsz, állj meg itt, és egyeztess azzal, aki azokat a kulcsokat kezeli. Ezek megváltoztatása megakadályozhatja egy másik operációs rendszer indulását. Egyébként indíts újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, és kövesd az alábbi, a firmware-edre vonatkozó lépéseket a Setup Mode eléréséhez. Mentsd el a végső változtatásaidat, és indítsd el az Omarchyt.

3. Visszatérve az Omarchyba, regisztráld a Secure Boot kulcsokat:

   ```bash
   sudo omarchy boot secure enable
   ```

   A Snapdragon X2 HP OmniBook Ultra 14 esetében indíts újra egyenesen az UEFI-beállításokba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** értékét **Enabled** értékre, mielőtt elindítanád az Omarchyt. A **Clear All Secure Boot Keys** utáni közvetlen első indításkor a HP firmware egyszer törölheti az újonnan regisztrált kulcsokat (akkor is, ha közvetlenül az UEFI-be lépsz be); ha az UEFI még mindig azt mutatja, **Platform Key: Not Enrolled**, lépj ki mentés nélkül, regisztrálj újra még egyszer, majd engedélyezd a **Secure Boot** lehetőséget az UEFI-ben. Más modelleken indíts újra normálisan.

4. A legtöbb számítógép ezután magától bekapcsolja a Secure Bootot. Ha a tiéd nem, kapcsold be az UEFI-beállításaidban. ASUS alaplapokon állítsd az **OS Type** értékét is **Windows UEFI Mode** értékre.

   MSI alaplapokon, ha az UEFI-beállításaidban van **Secure Boot Preset** lehetőség, győződj meg róla, hogy **Maximum Security** értékre van állítva, még akkor is, ha a Secure Boot automatikusan bekapcsolt. Ezt tedd meg, mielőtt folytatnád a BitLockert, ha felfüggesztetted. A **Hardware/OS Compatibility** előbeállítás olyan rendszerindító összetevőket engedélyezhet, amelyek nem felelnek meg az aláírás-ellenőrzéseken.

5. Ellenőrizd, hogy működik-e. Minden sornak azt kell mondania, `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ha felfüggesztetted a BitLockert, indítsd el a Windowst, és [kapcsold vissza](#windows-and-bitlocker).

### A Secure Boot kulcsok törlése

Használd a firmware-edre vonatkozó lépéseket a Setup Mode eléréséhez. Más márkákon válaszd azt a lehetőséget, amely **minden** Secure Boot kulcsot töröl. Csak akkor válaszd a **Restore Factory Keys** lehetőséget, amikor ezek a lépések ezt írják elő. Kerüld a **Reset All Keys** és a **Reset BIOS Defaults** lehetőségeket. A menünevek modellekenként változnak, ezért nézd meg a számítógéped kézikönyvét, ha nem találod a lehetőséget.

| Márka | Hol találod |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: kapcsold be a **Custom Mode** módot, majd válaszd a **Delete All Keys** lehetőséget. Hagyd bekapcsolva a Custom Mode módot. Az InsydeH2O _Security_ menüvel rendelkező modelleken (például az XPS 13 DX13260 esetében) állítsd a **Secure Boot** értékét **Enabled** értékre, a **Select Secure Mode** értékét **Audit Mode** értékre, majd az _Expert Key Management_ alatt kapcsold be a **Custom Mode** módot, és állítsd a **Delete all Keys** értékét **YES** értékre; fogadd el az újraindításkor megjelenő esetleges megerősítő kódot. Lásd a [Hibaelhárítást](#troubleshooting). Ha egy grafikus kártyával rendelkező asztali gépen az indítás ezután fekete képernyővel történik, csatlakoztasd a monitort inkább az alaplaphoz. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Egyes modelleken a **Reset to Setup Mode** nem törli mindet. |
| **ASUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** értékét **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: állítsd a **Secure Boot Mode** értékét **Custom** értékre, kapcsold ki a **Provision Factory Default Keys** lehetőséget, majd _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** értékét **Custom** értékre, majd _Key Management > Reset to Setup Mode_. Válaszolj nemmel, ha felajánlja a **Reset without saving** lehetőséget. |
| **ASRock** | _Security > Secure Boot_: állítsd a **Secure Boot Mode** értékét **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (vagy _Boot Options_ az OmniBook esetében): **Clear All Secure Boot Keys**, majd erősítsd meg újraindításkor. |
| **Framework** | _Security > Secure Boot > PK Options_: töröld csak a **Platform Key (PK)** kulcsot. A PK törlése közben hagyd úgy az **Enforce Secure Boot** beállítást, ahogy van. Kerüld az **Erase all Secure Boot Settings** lehetőséget, amely az érintett firmware-eken elrejtheti a Secure Boot állapotát a Linux elől. Ha már törölted a kulcsokat, kapcsold ki az **Enforce Secure Boot** lehetőséget, válaszd a **Restore Secure Boot to Factory Settings** lehetőséget, majd ments és indítsd el egyszer az Omarchyt. Térj vissza a firmware-be a PK törléséhez, és hagyd kikapcsolva az **Enforce Secure Boot** lehetőséget, amíg az Omarchy nem regisztrálja a kulcsait. A regisztrálás és újraindítás után kapcsold vissza az **Enforce Secure Boot** lehetőséget az UEFI-ben, ha a Secure Boot kikapcsolva marad. |

### Windows és BitLocker

A BitLocker a Windows lemeztitkosítása, és követelheti a helyreállítási kulcsát, amikor a rendszerindítási beállítás megváltozik. Ezért ha a Windowst is használod BitLockerrel, függeszd fel, amíg beállítod a Secure Bootot. (A felfüggesztés itt elegendő. Az Omarchy telepítése a Windows mellé más: ahhoz a BitLockert [teljesen ki kell kapcsolni](04-dual-boot-install.md#bitlocker).)

Először mentsd el a 48 számjegyű helyreállítási kulcsodat máshová, mint erre a számítógépre. Ezután, mielőtt bármilyen UEFI-beállítást megváltoztatnál, nyiss meg egy terminált rendszergazdaként a Windowsban, és futtasd:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Amikor készen állsz a BitLocker visszakapcsolására, indítsd el a Windowst a számítógéped saját indítómenüjéből, és futtasd ezt egy rendszergazdai terminálban.

```powershell
manage-bde -protectors -enable C:
```

### A Secure Boot kikapcsolása

1. Ha BitLockerrel használod a Windowst, először [függeszd fel](#windows-and-bitlocker).
2. Indíts újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** értékét **Disabled** értékre.
3. Visszatérve az Omarchyba, futtasd:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ha felfüggesztetted a BitLockert, indítsd el a Windowst, és [kapcsold vissza](#windows-and-bitlocker).

### Hibaelhárítás

| Probléma | Megoldás |
|---|---|
| Az ellenőrzés DKMS-modulokat említ | A DKMS-modulok olyan illesztőprogramok, amelyeket a számítógéped maga épített, és a Secure Boot nem tudja betölteni azokat. Távolítsd el az általa megnevezett `-dkms` csomagot és a maradék mappáját a `/var/lib/dkms` alatt, vagy cseréld le az Omarchy aláírt változatára, például az `linux-omarchy-nvidia-open` csomagra az `nvidia-open-dkms` helyett. Xbox kontrollerekhez futtasd az `omarchy install gaming xbox-controllers` parancsot. Az aláírt illesztőprogramoknak az `linux-omarchy` kell, hogy legyen az egyetlen kerneled, és nem szabad visszatartani a frissítésektől. |
| Hiányzik a TPM 2.0 | Kapcsold be a **TPM 2.0**-t (Intel PTT vagy AMD fTPM) az UEFI-beállításaidban. Ha van PCR bank beállítás, válaszd a **SHA-256** lehetőséget. |
| Az IOMMU nem érhető el | Kapcsold be az **Intel VT-d** vagy az **AMD-Vi** lehetőséget az UEFI-beállításaidban. |
| `iommu.passthrough=0 missing or overridden` | Futtasd a `sudo omarchy boot rebuild` parancsot, és indíts újra. |
| Egy `immutable` kulcshiba a regisztráció során | Egy meglévő firmware-kulcs akadályozhatja a regisztrációt. Ha új kulcsokkal állítod be, kövesd [a firmware-edre vonatkozó utasításokat](#clearing-secure-boot-keys) a Setup Mode eléréséhez. |
| A beállítás folyton arra kér, hogy töröld a kulcsokat, vagy az UEFI csak **Audit Mode** lehetőséget kínál | Az érintett Dell firmware-eken törölj minden Secure Boot kulcsot, és válaszd az **Audit Mode** lehetőséget az UEFI-ben. Az XPS 13 DX13260 InsydeH2O firmware-ében (_Security_ lap) állítsd a **Secure Boot** értékét **Enabled** értékre, a **Select Secure Mode** értékét **Audit Mode** értékre, majd az _Expert Key Management_ alatt állítsd a **Custom Mode** értékét **Enabled** értékre és a **Delete all Keys** értékét **YES** értékre, és fogadd el az újraindításkor megjelenő megerősítő kódot. A Secure Boot kényszerítése kikapcsolva marad, amíg a firmware Audit Mode módban van. Indítsd el az Omarchyt, és nyisd meg a _Setup > Security > Secure Boot_ lehetőséget. Válaszd a **Re-enroll Secure Boot keys** lehetőséget, ha felajánlja, majd erősítsd meg az **Enable Secure Boot now?** kérdést, és kövesd a varázsló újraindítási utasításait. |
| `SecureBoot=0` újraindítás után | Kapcsold be a **Secure Boot** lehetőséget az UEFI-beállításaidban. ASUS alaplapokon állítsd az **OS Type** értékét is **Windows UEFI Mode** értékre. |
| Egy `extra signature` hiba | Egy másik eszköz, például a `sbctl sign`, újra aláírta az Omarchy rendszerindító fájljait. Futtasd a `sudo omarchy boot secure status` parancsot, és használd a `sudo sbctl remove-file <path>` parancsot a `sbctl tracking` sorban felsorolt minden útvonalhoz. Ha a hiba a kernelt nevezi meg, telepítsd újra a `sudo pacman -S linux-omarchy` paranccsal. Ha a betöltőt nevezi meg, futtasd a `sudo pacman -S systemd-boot-omarchy-signed` parancsot. Ezután futtasd a `sudo omarchy boot rebuild` parancsot. Ne használd a `sbctl sign` parancsot az Omarchy fájljain. |
| A gyári visszaállítás vagy a pillanatkép-visszaállítás nem hajlandó futni | Először [kapcsold ki a Secure Bootot](#turn-off-secure-boot). |
