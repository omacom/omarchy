# Biztonság

Az Omarchy rendkívül komolyan veszi a biztonságot. Ennek olyan operációs rendszernek kell lennie, amelyet _valódi munkára_ használhatsz a _valódi világban_, ahol egy laptop elvesztése nem vezethet biztonsági vészhelyzethez. Alapból, anélkül hogy bármit be kellene állítanod:

- **A jelenlegi Omarchy ISO titkosítja a rendszert és a fájlokat.** A LUKS-t, a szabványos Linux-lemeztitkosítást használja. A lemezjelszavad védi a fájljaidat, ha a számítógéped elveszik vagy ellopják. A régebbi telepítések titkosítás nélkül készülhettek.
- **A tűzfal be van kapcsolva.** Minden bejövő forgalom blokkolva van, kivéve azt a keveset, amire egy otthoni hálózatnak szüksége van. Lásd [a tűzfalat](#the-firewall).
- **A biztonsági javítások gyorsan megérkeznek.** Az Arch, az a disztribúció, amelyre az Omarchy épül, gördülő disztribúció, így bármely sebezhetőség javítása elérhető, amint becsomagolták. Futtasd az `omarchy update` parancsot, és már meg is van.
- **A szoftvered rövid forráslistáról származik.** Lásd [honnan származik a szoftvered](#where-your-software-comes-from).

A fejezet további része arról szól, mit változtathatsz meg: a jelszavaidat, hogy mikor kéri őket a gép, hogyan adhatsz tovább egy gépet, és a Secure Bootot. Ujjlenyomatos és FIDO2 bejelentkezéshez lásd a [hardveres hitelesítést](38-hardware-authentication.md).

## A jelszavak módosítása

Egy titkosított telepítésnek két jelszava van: az egyik a rendszerindításkor oldja fel a meghajtót, a másik a bejelentkezéshez és a `sudo` használatához kell. A telepítő azonosra állítja őket, és az Omarchy menüben (`Super + Space`) az _Frissítés > Jelszó_ együtt megváltoztatja mindkettőt, így azonosak maradnak. Megkérdezi a jelenlegi meghajtójelszót, majd az újat, megváltoztatja a meghajtóét, majd ahhoz igazítja a bejelentkezési jelszavadat.

- Titkosított meghajtó nélküli gépen csak a bejelentkezési jelszavadat változtatja meg.
- Ha egy módosítás megszakad, futtasd újra az _Frissítés > Jelszó_ lehetőséget. Megkérdezi azt a jelszót, amely jelenleg feloldja a meghajtót, befejezi a módosítást, és arra állítja a bejelentkezési jelszavadat.
- Egy másik titkosított meghajtó jelszavának módosításához futtasd terminálban az `omarchy drive password` parancsot.

## Jelszó nélküli sudo

Néha azt akarod, hogy a `sudo` ne kérdezzen többé, leggyakrabban akkor, amikor egy AI agent hosszú szakaszon át végez rendszerfeladatokat helyetted. A _Beállítás > Biztonság > Jelszó nélküli sudo_ bekapcsolja ezt, és bekapcsolva is marad, újraindítások után is, amíg ki nem kapcsolod. Egész idő alatt piros figyelmeztető ikon ül a felső sávban a többi jelző mellett. Kattints rá, vagy futtasd újra a parancsot a jelszó nélküli sudo kikapcsolásához. Terminálból ez az `omarchy security passwordless sudo`.

Ha a parancs hitelesítési vagy takarítási hibát jelez, oldd meg azt, mielőtt újra próbálkozol: a hiba nem jelenti azt, hogy a jelszó nélküli sudo ki van kapcsolva.

Légy tisztában ezzel: amíg be van kapcsolva, bármi, ami a felhasználódként fut, bármit megtehet rootként anélkül, hogy megkérdeznék. Pontosan ez a lényege, és pontosan ez a kockázata is.

## Lemezzár

TPM 2.0 biztonsági chippel rendelkező számítógépen a _Beállítás > Biztonság > Lemezzár_ ehhez a számítógéphez köti a titkosított lemezt. Indításkor továbbra is ugyanazt a lemezjelszót írod be, de az csak a chippel együtt működik, így aki kiveszi a lemezt, vagy lemásolja, nem tudja egyedül a jelszóval megnyitni. Egy új telepítés általában magától bekapcsolja ezt, amikor a számítógép támogatja, de kikapcsolva hagyja egy általad előkészített titkosított lemezen.

Bekapcsolásakor helyreállítási kulcsot kapsz, hacsak a lemeznek még nincs ilyenje. Mentsd el a jelszókezelődbe: ez nyitja meg a lemezt, ha a chipet valaha visszaállítják vagy kicserélik. Válaszd újra a Lemezzár lehetőséget a kikapcsolásához, amit meg kell tenned, mielőtt a lemezt egy másik számítógépbe helyezed vagy kicseréled az alaplapot. Terminálban az `omarchy security tpm` ugyanezt teszi.

## Jelszó nélküli bejelentkezés

Egyes gépeknek úgy kell elindulniuk, hogy senki sincs ott a lemezjelszó begépeléséhez: egy távoli gép, egy otthoni szerver, vagy egy olyan, amelyet egy agentnek adtál át. A _Beállítás > Biztonság > Jelszó nélküli bejelentkezés_ egy, a lemezt feloldó kulcsot helyez a rendszerindító képfájlba, így a gép egyenesen az asztalra indul. Az alvásból ébredés is abbahagyja a jelszavad kérdezését. Bekapcsolva marad, piros figyelmeztető ikonnal a felső sávban, amíg nem kattintasz arra az ikonra, vagy nem futtatod újra a kikapcsolásához, ami eltávolítja a kulcsot a lemezről.

Amíg be van kapcsolva, a titkosítás többé nem védi a gépet az ellen, aki elviszi: a kulcs vele utazik. Csak addig kapcsold be, amíg szükséged van rá. (Az ilyen gépek kéz nélküli telepítéséhez lásd a [felügyelet nélküli telepítéseket](06-unattended-installs.md).)

## SSH-kulcsok

Minden TPM-mel, a 2016 óta a legtöbb laptopba beépített biztonsági chippel rendelkező számítógépnek lehet saját SSH-kulcsa, ahhoz a chiphez kötve. Soha nem másolódik titok a számítógépeid között, és egy laptop elvesztése egyetlen kulcs eltávolítását jelenti. Futtasd az `omarchy security ssh key` parancsot a számítógép nyilvános kulcsának megtekintéséhez. Első alkalommal létrehoz egyet.

A kulcs jelszó vagy kérdés nélkül működik, és a fájlja bármely más gépen használhatatlan, így nem másolható le és nem használható máshol. Egy program, amely ezen a számítógépen teként fut, továbbra is használhatja, amíg fut. A TPM-kulcsok ECDSA típusúak, nem Ed25519, amit a GitHub és az OpenSSH is elfogad.

TPM nélküli számítógép, például egy Apple Silicon Mac, nem kap kulcsot az Omarchytól. Hozd a sajátodat, jelmondattal.

Ahhoz, hogy a kulcsot a számítógépeid között használd, jelentkezz be a `gh auth login` paranccsal, hogy megjelenjen a Közzététel és a Visszavonás az SSH menüben.

1. Válaszd mindegyik számítógépen a _Beállítás > Biztonság > SSH > Kulcs közzététele a GitHubon_ lehetőséget, vagy futtasd az `omarchy security ssh publish` parancsot. Létrehozza a kulcsot, ha még nincs, kimásolja, és megnyitja a GitHub oldalát a hozzáadásához. Add neki címként a számítógép nevét, hogy meg tudd különböztetni őket. Ez teszi lehetővé azt is, hogy SSH-n keresztül `git push`-olj.
2. Egy olyan számítógépen, amelyre be akarsz jelentkezni, válaszd a _Beállítás > Biztonság > SSH > Bejelentkezések engedélyezése_ lehetőséget, és válaszd a kulcsaid GitHubról való lekérését.
3. Amikor hozzáadsz vagy nyugdíjazol egy számítógépet, válaszd a _Beállítás > Biztonság > SSH > Kulcsok szinkronizálása a GitHubról_ lehetőséget (vagy futtasd az `omarchy security ssh sync` parancsot) azokon, amelyekre bejelentkezel. Hozzáadja az azóta közzétett kulcsokat, és eltávolítja azokat, amelyeket töröltél a GitHubról. A kézzel hozzáadott kulcsokat békén hagyja. Minden fiók a GitHub-fiókazonosítójához van rögzítve, így ha valaki más valaha átvenné a felhasználónevedet, a szinkronizálás elutasítja, ahelyett hogy beengedné a kulcsait. Saját fiókod átnevezése után szinkronizáld az új nevet.

Egy számítógép nyugdíjazásához, vagy egy elveszett levágásához válaszd a _Beállítás > Biztonság > SSH > Kulcs visszavonása a GitHubon_ lehetőséget (vagy futtasd az `omarchy security ssh revoke` parancsot). Megnyitja a GitHub kulcsaidat tartalmazó oldalát, és megmutatja ennek a számítógépnek az ujjlenyomatát, hogy a megfelelőt törölhesd, majd szinkronizálj a 3. lépésben leírtak szerint. Ha törlöd az utolsó kulcsot a GitHub-fiókodon, a szinkronizálás elutasítja, ahelyett hogy kizárna, ezért távolítsd el kézzel a `github:` sorát a `~/.ssh/authorized_keys` fájlból.

Ha egy szinkronizált fiók minden kulcsa már rendelkezik helyi SSH-korlátozásokkal, a szinkronizálás a GitHub-fiókazonosítóját egy `# omarchy-ssh-sync` megjegyzésben rögzíti a `~/.ssh/authorized_keys` fájlban. Távolítsd el azt a megjegyzést a szinkronizálás leállításához, miközben megtartod a korlátozott kulcsaidat.

A GitHub eltávolítja azokat a kulcsokat, amelyeket egy éve nem használtak vele. Egy számítógép, amely csak a többi számítógépedre jelentkezik be, így kiesik, és a következő szinkronizálás eltávolítja a hozzáférését.

## SSH-agent

TPM-mel rendelkező számítógépen az Omarchy alapból futtat egy SSH-agentet: a TPM-agentet, amely ennek a számítógépnek a kulcsát tartja. A `ssh-add` segítségével hozzáadott többi kulcs mögötte az OpenSSH saját agentjéhez kerül, így egyetlen agent szolgálja ki mindkettőt, és bejelentkezésenként egyszer írod be egy kulcs jelmondatát.

Ha korábban a régebbi gcr agentet állítottad be, az Omarchy békén hagyta. Válaszd a _Beállítás > Biztonság > SSH > Váltás TPM-re_ lehetőséget az átálláshoz, majd jelentkezz ki és be újra. Létrehozza ennek a számítógépnek a kulcsát, és ha a `~/.ssh/config` a gcr-hez küldi az ssh-t, azt a sort a TPM-agentre mutatja, és megtartja a régi fájlt `~/.ssh/config.bak` néven. Futtasd az `ssh-add path/to/private-key` parancsot minden bejelentkezés után, hogy feloldj egy olyan kulcsot, amelyet a gcr korábban a kulcstartódból oldott fel.

Ha az 1Passwordöt használod SSH-hoz, annak `IdentityAgent` sora a `~/.ssh/config` fájlban ennek a számítógépnek a kulcsa mellett küldi az ssh-t, és az `omarchy security ssh key` ezt közli. Távolítsd el azt a sort a TPM-kulcs használatához, vagy tartsd meg mindkettőt: a `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` megmutatja, hogyan érheti el a TPM-agent az 1Password kulcsait is.

## A tűzfal

A tűzfal alapból be van kapcsolva, és minden bejövő forgalmat blokkol, néhány kivétellel:

| Engedélyezett befelé | Miért |
| --- | --- |
| 53317-es port | [LocalSend](https://localsend.org/) fájlmegosztás |
| Multicast DNS (5353-as port) | Lehetővé teszi, hogy a nyomtatók és más eszközök a hálózatodon megtalálják egymást. Ott be is jelenti a számítógéped nevét. |
| Ping, DHCP és UPnP-felderítés | Az UFW szokásos engedélyei, beleértve a cím lekérését a routeredtől |
| DNS-lekérdezések Docker-konténerekből | Csak a Docker bridge címén (172.17.0.1) fogadva, a számítógép saját feloldóján, a Docker által a konténereinek adott privát címtartományokból |

Két további dolog is le van zárva, amelyekről azt várhatnád, hogy nyitva vannak:

- **Az SSH ki van kapcsolva**, amíg be nem kapcsolod a _Beállítás > Biztonság > SSH > Bejelentkezések engedélyezése_ segítségével, amely engedélyezi az SSH-kulcsodat, kikapcsolja a jelszavas bejelentkezéseket, és csak ezután nyitja meg a 22-es portot (sebességkorlátozással a nyers erővel történő próbálkozások ellen). A _Bejelentkezések leállítása_ ugyanabban a menüben újra kikapcsolja.
- **A Docker nem tudja véletlenül megnyitni a portokat a világ felé.** Az Omarchy a [ufw-docker](https://github.com/chaifeng/ufw-docker) beállítást használja, hogy a konténereid ne legyenek kitéve.

## Honnan származik a szoftvered

Alapból az Omarchy csak az Arch saját core/extra/multilib tárolóiból (ARM gépeken az Arch Linux ARM tárolóiból) és a saját Omarchy csomagtárolójából származó csomagokra támaszkodik. Telepíthetsz szoftvert az AUR-ból, de az alaptelepítés nem teszi. Csak néhány opcionális telepítés, például a harmadik féltől származó böngészők, húz az AUR-ból.

Az Omarchy terjesztési infrastruktúrája (az ISO-k, az Omarchy csomagok, az Arch tükör) a Cloudflare CDN-jén van hosztolva, annak DDoS-védelme mögött, ami elérhetően tartja. Minden alá van írva, lásd [aláírókulcsok](#signing-keys).

## Egy már használt gép továbbadása

Ha a gépedet valaki másnak adod át, nem kell újratelepítened. Futtasd az Omarchy menüben az _Eltávolítás > Gyári visszaállítás_ lehetőséget, írd be a `reset` szót a megerősítéshez, add meg a meghajtótitkosítási jelszavadat, ha kéri, és indítsd újra.

Ez töröl minden felhasználói fiókot és mindent a `/home` könyvtárban, eldob minden csomagot és rendszermódosítást, amelyet a telepítés óta végeztél, és törli a gép identitását: a hálózati kapcsolatokat, a gazdagépkulcsokat és mindent. Ami visszajön, az az első indításkor megjelenő telepítővarázsló, készen arra, hogy az új tulajdonosa megadja a saját nevét és egy jelszót, amely egyben feloldja a meghajtót is, ha az titkosított.

Három dolgot tudj meg előtte:

- Úgy működik, hogy visszaállítja a telepítő által készített alap [pillanatképet](48-system-snapshots.md), így csak az Omarchy ISO-ról telepített gépeken érhető el.
- A gyári visszaállítás nem biztonságos törlés. Titkosítatlan meghajtón törli a fájljaidat, titkosítottan pedig megváltoztatja a jelszót anélkül, hogy újratitkosítaná, ami ott volt. Ha az adatok érzékenyek voltak, használd a meghajtó gyártójának biztonságos törlési eljárását, mielőtt újratelepíted és továbbadod a gépet.
- Ha bekapcsoltad a Secure Bootot, a visszaállítás előtt [kapcsold ki](#turn-off-secure-boot). Egy Secure Boot miatt systemd-bootra áthelyezett gép visszatér az eredeti rendszerbetöltőjéhez, így a következő tulajdonosa az elejétől állítja be a Secure Bootot.

## Aláírókulcsok

Minden Omarchy ISO és csomag alá van írva, így ellenőrizheted, hogy amit letöltöttél, az az, amit az Omarchy közzétett. Az összes ISO-aláírás és Omarchy tárolócsomag nyilvános kulcsa a `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ellenőrzés az openpgp.org oldalon](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Az `omarchy/omarchy-keyring` csomag szintén tartalmazza, és így jut el minden jövőbeli kulcsváltás a gépedre.

Bármely ISO-kiadás aláírását megtalálod, ha a `.sig` kiterjesztést az URL-jéhez adod, például `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vagy `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. A kínai kiadás ISO-i ehelyett `omarchy-cn` előtaggal kezdődnek, például `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

A Secure Boot arra készteti a számítógépedet, hogy ellenőrizze, a rendszerbetöltő (az Omarchyt elindító kis program) és a kernel alá vannak-e írva, mielőtt elindítja őket, így semmi manipulált nem töltődhet be rendszerindításkor. A mindennapi használathoz nincs rá szükséged, de egyes játékoknak igen, például a [Fortnite](23-gaming.md#fortnite) játéknak.

A legtöbb Intel és AMD PC-n működik, valamint TPM 2.0-val, ARM SMMU-val és az aláírt ARM64 kernellel (`linux-omarchy-efi-signed`, például a támogatott Snapdragon laptopok) rendelkező UEFI ARM64 gépeken. Nem érhető el Mac gépeken, a Raspberry Pi-n, a Steam Decken, vagy TPM 2.0 vagy UEFI Secure Boot kulcskezelés nélküli ARM gépeken.

A legegyszerűbb beállítási mód az Omarchy menüben (`Super + Space`) a _Beállítás > Biztonság > Secure Boot_, amely végigvezet a beállításon, és minden újraindítás után újra megnyílik. Ha az a menüpont nincs ott, a Secure Boot nem érhető el ezen a telepítésen. Az alábbi lépések ugyanezt teszik kézzel. MSI alaplapokon ellenőrizd a firmware-előbeállítást is [A Secure Boot bekapcsolása](#turn-on-secure-boot) 4. lépésében.

Több lépés az UEFI-beállításaidban történik, azon a firmware-beállító képernyőn, amelyet korábban BIOS-nak hívtak. A `systemctl reboot --firmware-setup` egyenesen oda indít újra.

### Mielőtt elkezded

Tudd, miről mondasz le:

- A hibernálás nem működik, amíg a Secure Boot be van kapcsolva.
- Egyes régebbi pillanatképek nem állíthatók vissza.

Ezután ellenőrizd ezek mindegyikét:

- **Windows BitLockerrel?** [Függeszd fel a BitLockert](#windows-and-bitlocker), mielőtt bármit megváltoztatnál az UEFI-beállításaidban.
- **Naprakész?** Futtasd az `omarchy update` parancsot, és indíts újra, ha kéri.
- **TPM 2.0 és IOMMU be van kapcsolva?** Az UEFI-beállításaidban kapcsold be a **TPM 2.0**-t, a számítógépedben lévő biztonsági chipet (gyakran Intel PTT vagy AMD fTPM néven), és az **IOMMU**-t, amely elkeríti, mit érhetnek el az eszközök a memóriában (Intel VT-d vagy AMD-Vi).
- **Tudod törölni a Secure Boot kulcsokat?** Az UEFI-beállításaidnak lehetővé kell tenniük. Egyes laptopok, például sok Razer Blade, nem teszik lehetővé, és még nem tudják használni a Secure Bootot.
- **Még Limine-t használsz MBR lemezzel?** Mielőtt az Omarchy systemd-bootra válthatna a Secure Boothoz, az EFI rendszerpartíciót tartalmazó lemeznek GPT-t kell használnia. A váltás megáll, mielőtt változtatásokat végezne, ha MBR-t (`dos`) talál.
- **Melyik rendszerbetöltő?** Futtasd az `omarchy boot backend` parancsot. Ha azt mondja, `limine`, a menüt kell használnod az alábbi lépések helyett, mert az először systemd-bootra helyezi át a számítógépedet, arra a rendszerbetöltőre, amelyre a Secure Bootnak szüksége van. Ez két újraindítást igényel, és nem vonható vissza. Az áthelyezés törli a régebbi pillanatképeidet, és a Windows lekerülhet a rendszerindító menüről, ezért kezdés előtt győződj meg róla, hogy a számítógéped saját rendszerindító menüje el tudja indítani a Windowst.

### A Secure Boot bekapcsolása

1. Ellenőrizd, készen áll-e a számítógéped.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ha semmit sem ír ki, készen állsz. Ha problémát jelez, javítsd ki (lásd [Hibaelhárítás](#troubleshooting)), és futtasd újra az ellenőrzést.

2. Ha már beállítottad az Omarchy Secure Bootot és megtartottad a kulcsait, vagy a `sbctl` segítségével kezeled a kulcsaidat, ugorj a 3. lépésre. Ha más egyéni Secure Boot kulcsokra támaszkodsz, állj meg itt, és egyeztess azzal, aki azokat a kulcsokat kezeli. Törlésük megakadályozhatja egy másik operációs rendszer indulását. Egyébként indíts újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, töröld az összes Secure Boot kulcsot az alábbi táblázat szerint, majd ments és lépj ki.

3. Vissza az Omarchyban írasd be a Secure Boot kulcsokat:

   ```bash
   sudo omarchy boot secure enable
   ```

   A Snapdragon X2 HP OmniBook Ultra 14 gépen indíts újra egyenesen az UEFI-beállításokba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** értékét **Enabled** értékre, mielőtt elindítod az Omarchyt. A **Clear All Secure Boot Keys** utáni első induláskor a HP firmware egyszer törölheti az újonnan beírt kulcsokat (még közvetlen UEFI-belépés esetén is); ha az UEFI továbbra is azt mutatja, **Platform Key: Not Enrolled**, lépj ki mentés nélkül, írasd be újra egyszer, majd engedélyezd a **Secure Boot** lehetőséget az UEFI-ben. Más modelleken indíts újra normálisan.

4. A legtöbb számítógép ezután magától bekapcsolja a Secure Bootot. Ha a tiéd nem, kapcsold be az UEFI-beállításaidban. ASUS alaplapokon állítsd az **OS Type** értékét **Windows UEFI Mode** értékre is.

   MSI alaplapokon, ha az UEFI-beállításaidban van **Secure Boot Preset** lehetőség, győződj meg róla, hogy **Maximum Security** értékre van állítva, még akkor is, ha a Secure Boot automatikusan bekapcsolt. Ezt tedd meg a BitLocker folytatása előtt, ha felfüggesztetted. A **Hardware/OS Compatibility** előbeállítás engedélyezhet olyan rendszerindító összetevőket, amelyek nem mennek át az aláírás-ellenőrzésen.

5. Ellenőrizd, hogy működik-e. Minden sornak azt kell mondania, `PASS`:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ha felfüggesztetted a BitLockert, indítsd el a Windowst, és [kapcsold vissza](#windows-and-bitlocker).

### A Secure Boot kulcsok törlése

Válaszd azt a lehetőséget, amely az **összes** kulcsot törli. Ne válaszd a **Restore Factory Keys**, a **Reset All Keys** vagy a **Reset BIOS Defaults** lehetőséget. A menünevek modellenként eltérnek, ezért nézd meg a számítógéped kézikönyvét, ha nem találod.

| Márka | Hol találod |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: engedélyezd a **Custom Mode** lehetőséget, majd a **Delete All Keys** lehetőséget. Hagyd bekapcsolva a Custom Mode-ot. InsydeH2O _Security_ menüvel rendelkező modelleken (például az XPS 13 DX13260) állítsd a **Secure Boot** értékét **Enabled** értékre, a **Select Secure Mode** értékét **Audit Mode** értékre, majd az _Expert Key Management_ alatt engedélyezd a **Custom Mode** lehetőséget, és állítsd a **Delete all Keys** értékét **YES** értékre; fogadd el az újraindításkor megjelenő megerősítő kódot. Lásd [Hibaelhárítás](#troubleshooting). Ha ezután egy grafikus kártyával rendelkező asztali gépen a képernyő induláskor fekete marad, csatlakoztasd a monitort ehelyett az alaplaphoz. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Egyes modelleken a **Reset to Setup Mode** nem törli mindet. |
| **ASUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** értékét **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: állítsd a **Secure Boot Mode** értékét **Custom** értékre, kapcsold ki a **Provision Factory Default Keys** lehetőséget, majd _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** értékét **Custom** értékre, majd _Key Management > Reset to Setup Mode_. Válaszolj nemmel, ha felajánlja a **Reset without saving** lehetőséget. |
| **ASRock** | _Security > Secure Boot_: állítsd a **Secure Boot Mode** értékét **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (vagy _Boot Options_ az OmniBookon): **Clear All Secure Boot Keys**, majd erősítsd meg újraindításkor. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Hagyd bekapcsolva az **Enforce Secure Boot** lehetőséget. |

### Windows és BitLocker

A BitLocker a Windows lemeztitkosítása, és követelheti a helyreállítási kulcsát, amikor a rendszerindítási beállítás megváltozik. Ezért ha a Windowst is használod BitLockerrel, függeszd fel, amíg beállítod a Secure Bootot. (A felfüggesztés itt elegendő. Az Omarchy Windows mellé telepítése más: ahhoz a BitLockert [teljesen ki kell kapcsolni](04-dual-boot-install.md#bitlocker).)

Először mentsd el a 48 jegyű helyreállítási kulcsodat valahová, ami nem ezen a számítógépen van. Ezután, mielőtt bármilyen UEFI-beállítást megváltoztatnál, nyiss meg egy terminált rendszergazdaként a Windowsban, és futtasd:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Amikor készen állsz a BitLocker visszakapcsolására, indítsd el a Windowst a számítógéped saját rendszerindító menüjéből, és futtasd ezt egy rendszergazdai terminálban.

```powershell
manage-bde -protectors -enable C:
```

### A Secure Boot kikapcsolása

1. Ha Windowst használsz BitLockerrel, először [függeszd fel](#windows-and-bitlocker).
2. Indíts újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** értékét **Disabled** értékre.
3. Vissza az Omarchyban futtasd:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ha felfüggesztetted a BitLockert, indítsd el a Windowst, és [kapcsold vissza](#windows-and-bitlocker).

### Hibaelhárítás

| Probléma | Javítás |
|---|---|
| Az ellenőrzés DKMS-modulokat említ | A DKMS-modulok olyan illesztőprogramok, amelyeket a számítógéped maga épített, és a Secure Boot nem tudja betölteni azokat. Távolítsd el az általa megnevezett `-dkms` csomagot és a `/var/lib/dkms` könyvtárban lévő megmaradt mappáját, vagy cseréld le az Omarchy aláírt változatára, például az `linux-omarchy-nvidia-open` csomagra az `nvidia-open-dkms` helyett. Xbox kontrollerekhez futtasd az `omarchy install gaming xbox-controllers` parancsot. Az aláírt illesztőprogramokhoz a `linux-omarchy` kell legyen az egyetlen kerneled, és nem szabad visszatartani a frissítésektől. |
| Hiányzik a TPM 2.0 | Kapcsold be a **TPM 2.0**-t (Intel PTT vagy AMD fTPM) az UEFI-beállításaidban. Ha van PCR bank beállítás, válaszd a **SHA-256** lehetőséget. |
| Az IOMMU nem érhető el | Kapcsold be az **Intel VT-d** vagy az **AMD-Vi** lehetőséget az UEFI-beállításaidban. |
| `iommu.passthrough=0 missing or overridden` | Futtasd a `sudo omarchy boot rebuild` parancsot, és indíts újra. |
| `immutable` kulcshiba a beírás során | A firmware-ed lehet, hogy csak egyetlen kulcsot törölt. Ha új kulcsokkal állítod be, használd azt a lehetőséget, amely az **összes** Secure Boot kulcsot törli. |
| A telepítő folyamatosan a kulcsok törlését kéri, vagy az UEFI csak **Audit Mode** lehetőséget kínál | Az érintett Dell firmware-en töröld az összes Secure Boot kulcsot, és válaszd az **Audit Mode** lehetőséget az UEFI-ben. Az XPS 13 DX13260 InsydeH2O firmware-ében (_Security_ fül) állítsd a **Secure Boot** értékét **Enabled** értékre, a **Select Secure Mode** értékét **Audit Mode** értékre, majd az _Expert Key Management_ alatt állítsd a **Custom Mode** értékét **Enabled** értékre és a **Delete all Keys** értékét **YES** értékre, és fogadd el az újraindításkor megjelenő megerősítő kódot. A Secure Boot kényszerítése kikapcsolva marad, amíg a firmware Audit Mode-ban van. Indítsd el az Omarchyt, és nyisd meg a _Beállítás > Biztonság > Secure Boot_ lehetőséget. Válaszd a **Re-enroll Secure Boot keys** lehetőséget, ha felajánlja, majd erősítsd meg az **Enable Secure Boot now?** kérdést, és kövesd a varázsló újraindítási utasításait. |
| `SecureBoot=0` újraindítás után | Kapcsold be a **Secure Boot** lehetőséget az UEFI-beállításaidban. ASUS alaplapokon állítsd az **OS Type** értékét **Windows UEFI Mode** értékre is. |
| `extra signature` hiba | Egy másik eszköz, például a `sbctl sign`, újra aláírta az Omarchy rendszerindító fájljait. Futtasd a `sudo omarchy boot secure status` parancsot, és használd a `sudo sbctl remove-file <path>` parancsot a `sbctl tracking` sorban felsorolt minden útvonalhoz. Ha a hiba a kernelt nevezi meg, telepítsd újra a `sudo pacman -S linux-omarchy` paranccsal. Ha a betöltőt nevezi meg, futtasd a `sudo pacman -S systemd-boot-omarchy-signed` parancsot. Ezután futtasd a `sudo omarchy boot rebuild` parancsot. Ne használd a `sbctl sign` parancsot az Omarchy fájljain. |
| A gyári visszaállítás vagy a pillanatkép-visszaállítás nem hajlandó futni | Először [kapcsold ki a Secure Bootot](#turn-off-secure-boot). |
