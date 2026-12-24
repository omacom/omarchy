# Biztonság

Az Omarchy rendkívül komolyan veszi a biztonságot. Ez egy olyan operációs rendszernek készült, amellyel _Valódi Munkát_ végezhetsz a _Valódi Világban_, ahol egy laptop elvesztése nem vezethet biztonsági vészhelyzethez. Kicsomagolás után, anélkül hogy bármit be kellene állítanod:

- **A jelenlegi Omarchy ISO titkosítja a rendszeredet és a fájljaidat.** LUKS-t használ, a szabványos Linux lemeztitkosítást. A lemezjelszavad védi a fájljaidat, ha a számítógéped elveszik vagy ellopják. A régebbi telepítések titkosítás nélkül készülhettek.
- **A tűzfal be van kapcsolva.** Minden bejövő forgalom blokkolva van, kivéve azt a keveset, amire egy otthoni hálózatnak szüksége van. Lásd [a tűzfalat](#the-firewall).
- **A biztonsági javítások gyorsan megérkeznek.** Az Arch, az a disztribúció, amelyre az Omarchy épül, gördülő disztribúció, így bármely sebezhetőség javítása elérhető, amint becsomagolták. Futtasd az `omarchy update` parancsot, és már meg is van.
- **A szoftvereid forrásainak listája rövid.** Lásd [honnan származnak a szoftvereid](#where-your-software-comes-from).

A fejezet további része arról szól, mit változtathatsz meg: a jelszavaidat, azt, mikor kéri őket a gép, hogyan adhatsz tovább egy gépet, és a Secure Bootot. Az ujjlenyomatos és FIDO2 bejelentkezéshez lásd a [hardveres hitelesítést](38-hardware-authentication.md).

## A jelszavaid megváltoztatása

Egy titkosított telepítésnek két jelszava van: az egyik feloldja a meghajtót indításkor, a másik a bejelentkezéshez és a `sudo`-hoz való. A telepítés során ugyanaz lesz a kettő, és az Omarchy menüben (`Super + Space`) található _Frissítés > Jelszó_ mindkettőt együtt változtatja meg, így ugyanazok maradnak. Elkéri a jelenlegi meghajtójelszót, majd az újat, megváltoztatja a meghajtóét, majd ahhoz igazítja a bejelentkezési jelszavadat.

- Titkosítás nélküli gépen csak a bejelentkezési jelszavadat változtatja meg.
- Ha egy változtatás megszakad, futtasd újra a _Frissítés > Jelszó_ menüpontot. Elkéri azt a jelszót, amely most feloldja a meghajtót, befejezi a változtatást, és ahhoz állítja a bejelentkezési jelszavadat.
- Egy másik titkosított meghajtó jelszavának megváltoztatásához futtasd terminálban az `omarchy drive password` parancsot.

## Jelszó nélküli sudo

Néha azt akarod, hogy a `sudo` ne kérdezzen többet, leggyakrabban akkor, amikor egy AI agent hosszú rendszerszintű munkát végez helyetted. A _Beállítás > Biztonság > Jelszó nélküli sudo_ bekapcsolja ezt, és bekapcsolva is marad, újraindítások után is, amíg ki nem kapcsolod. Egy piros figyelmeztető ikon ül végig a felső sávban a többi jelző mellett. Kattints rá, vagy futtasd újra a parancsot a jelszó nélküli sudo kikapcsolásához. Terminálból ez az `omarchy security passwordless sudo`.

Ha a parancs hitelesítési vagy takarítási hibát jelent, oldd meg, mielőtt újra próbálkozol: a hiba nem jelenti azt, hogy a jelszó nélküli sudo ki van kapcsolva.

Lásd tisztán ezt: amíg be van kapcsolva, bármi, ami a felhasználódként fut, bármit megtehet rootként, kérdezés nélkül. Pontosan ez a lényege, és pontosan ez a kockázata is.

## Lemezzár

TPM 2.0 biztonsági chippel rendelkező számítógépen a _Beállítás > Biztonság > Lemezzár_ ehhez a számítógéphez köti a titkosított lemezedet. Indításkor továbbra is ugyanazt a lemezjelszót írod be, de az csak a chippel együtt működik, így aki kiveszi a lemezt, vagy lemásolja, nem tudja a jelszóval önmagában kinyitni. Egy új telepítés általában magától bekapcsolja ezt, ha a számítógép támogatja, de kikapcsolva hagyja egy általad előkészített titkosított lemezen.

Bekapcsoláskor helyreállítási kulcsot kapsz, kivéve ha a lemeznek már van egy. Mentsd el a jelszókezelődbe: ez nyitja ki a lemezt, ha a chipet valaha visszaállítják vagy kicserélik. Válaszd újra a Lemezzárat a kikapcsolásához, amit meg kell tenned, mielőtt a lemezt másik számítógépbe teszed, vagy kicseréled az alaplapot. Terminálban az `omarchy security tpm` ugyanezt teszi.

## Jelszó nélküli bejelentkezés

Egyes gépeknek úgy kell indulniuk, hogy senki sincs ott a lemezjelszó beírására: egy távoli gépnek, egy otthoni szervernek, vagy egy olyan gépnek, amelyet egy agentnek adtál. A _Beállítás > Biztonság > Jelszó nélküli bejelentkezés_ egy, a lemezt feloldó kulcsot tesz a boot image-be, így a gép egyenesen az asztalodra bootol. Alvásból ébresztéskor sem kér többé jelszót. Bekapcsolva marad, piros figyelmeztető ikonnal a felső sávban, amíg rá nem kattintasz arra az ikonra, vagy újra nem futtatod a kikapcsolásához, ami eltávolítja a kulcsot a lemezről.

Amíg be van kapcsolva, a titkosítás többé nem védi a gépet azzal szemben, aki elviszi: a kulcs vele utazik. Csak addig kapcsold be, amíg szükséged van rá. (Az ilyen gépek felügyelet nélküli telepítéséhez lásd a [felügyelet nélküli telepítéseket](06-unattended-installs.md).)

## SSH-kulcsok

Minden TPM-mel, a 2016 óta a legtöbb laptopba beépített biztonsági chippel rendelkező számítógépnek lehet saját SSH-kulcsa, ahhoz a chiphez kötve. Soha semmilyen titok nem másolódik a számítógépeid között, és egy laptop elvesztése egyetlen kulcs eltávolítását jelenti. Futtasd az `omarchy security ssh key` parancsot ennek a számítógépnek a nyilvános kulcsának megtekintéséhez. Első alkalommal létrehoz egyet.

A kulcs jelszó vagy kérdés nélkül működik, és a fájlja bármely más gépen használhatatlan, így nem másolható le és használható máshol. Egy program, amely ezen a számítógépen a felhasználódként fut, továbbra is használhatja, amíg fut. A TPM-kulcsok ECDSA kulcsok, nem Ed25519, amit a GitHub és az OpenSSH is elfogad.

TPM nélküli számítógép, például egy Apple Silicon Mac, nem kap kulcsot az Omarchytól. Hozd a sajátodat, jelszóval.

A kulcs számítógépeid közötti használatához jelentkezz be a `gh auth login` paranccsal, hogy megjelenjen a Közzététel és a Visszavonás az SSH menüben.

1. Válaszd a _Beállítás > Biztonság > SSH > Kulcs közzététele a GitHubon_ menüpontot minden számítógépen, vagy futtasd az `omarchy security ssh publish` parancsot. Létrehozza a kulcsot, ha még nincs, lemásolja, és megnyitja a GitHub oldalát a hozzáadásához. Nevezd el a számítógép nevével, hogy meg tudd különböztetni őket. Ez teszi lehetővé azt is, hogy SSH-n keresztül `git push`-olj.
2. Egy számítógépen, amelyre be akarsz jelentkezni, válaszd a _Beállítás > Biztonság > SSH > Bejelentkezések engedélyezése_ menüpontot, és válaszd a kulcsaid GitHubról való lekérését.
3. Amikor számítógépet adsz hozzá vagy vonsz ki a használatból, válaszd a _Beállítás > Biztonság > SSH > Kulcsok szinkronizálása a GitHubról_ menüpontot (vagy futtasd az `omarchy security ssh sync` parancsot) azokon, amelyekre bejelentkezel. Hozzáadja az azóta közzétett kulcsokat, és eltávolítja azokat, amelyeket töröltél a GitHubról. A kézzel hozzáadott kulcsokat békén hagyja. Minden fiók a GitHub-fiókazonosítójához van rögzítve, így ha valaki más valaha átvenné a felhasználónevedet, a szinkronizálás elutasítja, ahelyett hogy beengedné a kulcsait. Saját fiókod átnevezése után szinkronizáld az új nevet.

Egy számítógép kivonásához, vagy egy elvesztett lekapcsolásához válaszd a _Beállítás > Biztonság > SSH > Kulcs visszavonása a GitHubon_ menüpontot (vagy futtasd az `omarchy security ssh revoke` parancsot). Megnyitja a GitHub kulcsaidat tartalmazó oldalát, és megmutatja ennek a számítógépnek az ujjlenyomatát, hogy a megfelelőt törölhesd, majd szinkronizálj a 3. lépésben leírtak szerint. Ha törlöd az utolsó kulcsot a GitHub-fiókodon, a szinkronizálás elutasítja, ahelyett hogy kizárna, ezért távolítsd el kézzel a `github:` sorát a `~/.ssh/authorized_keys` fájlból.

Ha egy szinkronizált fiók minden kulcsának már vannak helyi SSH-korlátozásai, a szinkronizálás rögzíti a GitHub-fiókazonosítóját egy `# omarchy-ssh-sync` megjegyzésben a `~/.ssh/authorized_keys` fájlban. Távolítsd el azt a megjegyzést a szinkronizálás leállításához, miközben megtartod a korlátozott kulcsaidat.

A GitHub eltávolítja azokat a kulcsokat, amelyeket egy éve nem használtak vele. Egy számítógép, amely csak a többi számítógépedre jelentkezik be, így fog leesni, és a következő szinkronizálás eltávolítja a hozzáférését.

## SSH agent

TPM-mel rendelkező számítógépen az Omarchy azonnal futtat egy SSH-agentet: a TPM-agentet, amely ennek a számítógépnek a kulcsát tartja. Más kulcsok, amelyeket az `ssh-add` paranccsal adsz hozzá, az OpenSSH saját agentjéhez kerülnek mögötte, így egyetlen agent szolgálja ki mindkettőt, és bejelentkezésenként egyszer írod be egy kulcs jelszavát.

Ha korábban beállítottad a régebbi gcr agentet, az Omarchy békén hagyta. Válaszd a _Beállítás > Biztonság > SSH > Váltás TPM-re_ menüpontot az átálláshoz, majd jelentkezz ki és vissza. Létrehozza ennek a számítógépnek a kulcsát, és ha a `~/.ssh/config` az ssh-t a gcr-hez küldi, azt a sort a TPM-agentre mutatja át, és a régi fájlt `~/.ssh/config.bak` néven megtartja. Futtasd az `ssh-add path/to/private-key` parancsot minden bejelentkezés után egy olyan kulcs feloldásához, amelyet a gcr korábban a kulcstartódból oldott fel.

Ha 1Passwordot használsz SSH-hoz, annak `IdentityAgent` sora a `~/.ssh/config` fájlban ezen számítógép kulcsa mellett küldi el az ssh-t, és az `omarchy security ssh key` ezt jelzi. Távolítsd el azt a sort a TPM-kulcs használatához, vagy tartsd meg mindkettőt: a `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` megmutatja, hogyan engedheted, hogy a TPM-agent elérje az 1Password kulcsait is.

## A tűzfal

A tűzfal alapértelmezetten be van kapcsolva, és minden bejövő forgalmat blokkol, néhány kivétellel:

| Engedélyezett bejövő | Miért |
| --- | --- |
| 53317-es port | [LocalSend](https://localsend.org/) fájlmegosztás |
| Multicast DNS (5353-as port) | Lehetővé teszi, hogy a nyomtatók és más eszközök a hálózatodon megtalálják egymást. A számítógéped nevét is bejelenti ott. |
| Ping, DHCP és UPnP-felderítés | Az UFW szabványos engedélyei, beleértve a cím lekérését a routeredtől |
| DNS-lekérdezések Docker-konténerekből | Csak a Docker bridge címén (172.17.0.1), a számítógép saját feloldójánál fogadva, a Docker által a konténereinek adott privát címtartományokból |

Két további dolog is le van zárva, amelyekről azt várhatnád, hogy nyitva vannak:

- **Az SSH ki van kapcsolva**, amíg be nem kapcsolod a _Beállítás > Biztonság > SSH > Bejelentkezések engedélyezése_ menüponttal, amely engedélyezi az SSH-kulcsodat, kikapcsolja a jelszavas bejelentkezéseket, és csak ezután nyitja meg a 22-es portot (sebességkorlátozással a brute force ellen). Ugyanebben a menüben a _Bejelentkezések leállítása_ újra kikapcsolja.
- **A Docker nem tudja véletlenül portokat nyitni a világ felé.** Az Omarchy a [ufw-docker](https://github.com/chaifeng/ufw-docker) beállítást használja, hogy a konténereid ne legyenek kitéve.

## Honnan származnak a szoftvereid

Alapértelmezetten az Omarchy csak az Arch saját core/extra/multilib tárolóiból származó csomagokra támaszkodik (ARM gépeken az Arch Linux ARM tárolóira), és a saját Omarchy Package Repositoryjára. Telepíthetsz szoftvert az AUR-ból, de az alaptelepítés nem teszi. Csak néhány opcionális telepítés, például a harmadik féltől származó böngészők, húz az AUR-ból.

Az Omarchy disztribúciós infrastruktúrája (az ISO-k, az Omarchy-csomagok, az Arch-tükör) a Cloudflare CDN-jén van hosztolva, annak DDoS-védelme mögött, ami elérhetően tartja. Minden alá van írva, lásd az [aláírókulcsokat](#signing-keys).

## Egy már használt gép továbbadása

Ha valaki másnak adod át a gépedet, nem kell újratelepítened. Futtasd az Omarchy menüben az _Eltávolítás > Gyári visszaállítás_ menüpontot, írd be a `reset` szót a megerősítéshez, add meg a meghajtótitkosítási jelszavadat, ha kéri, és indítsd újra.

Ez töröl minden felhasználói fiókot és mindent a `/home` alatt, kidob minden csomagot és rendszermódosítást, amelyet a telepítés óta tettél, és törli a gép identitását: hálózati kapcsolatokat, hostkulcsokat és mindent. Ami visszajön, az az első indításkor megjelenő telepítővarázsló, készen arra, hogy új tulajdonosa megadja a saját nevét és egy jelszót, amely akkor is feloldja a meghajtót, ha az titkosított.

Három dolog, amelyet előbb tudnod kell:

- Úgy működik, hogy visszaállítja a telepítő által készített alap [pillanatképet](48-system-snapshots.md), így csak az Omarchy ISO-ról telepített gépeken érhető el.
- A gyári visszaállítás nem biztonságos törlés. Titkosítatlan meghajtón törli a fájljaidat, titkosított meghajtón pedig megváltoztatja a jelszót anélkül, hogy újra titkosítaná, ami ott volt. Ha az adatok érzékenyek voltak, használd a meghajtó gyártójának biztonságos törlési eljárását, mielőtt újratelepíted és átadod a gépet.
- Ha bekapcsoltad a Secure Bootot, [kapcsold ki](#turn-off-secure-boot) a visszaállítás előtt. Egy Secure Boot miatt systemd-bootra átállított gép visszatér az eredeti bootloaderéhez, így a következő tulajdonosa a Secure Bootot az elejéről állítja be.

## Aláírókulcsok

Minden Omarchy ISO és csomag alá van írva, így ellenőrizheted, hogy amit letöltöttél, az az, amit az Omarchy közzétett. Az összes ISO-aláírás és Omarchy-tárolócsomag nyilvános kulcsa a `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ellenőrzés az openpgp.org-on](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Az `omarchy/omarchy-keyring` csomag is tartalmazza, és ezen keresztül jut el minden jövőbeli kulcsváltozás a gépedre.

Bármely ISO-kiadás aláírását megtalálod, ha `.sig`-et adsz az URL-jéhez, például `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vagy `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. A kínai kiadás ISO-i ehelyett `omarchy-cn`-nel kezdődnek, például `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

A Secure Boot arra készteti a számítógépedet, hogy ellenőrizze, a bootloader (az Omarchyt indító kis program) és a kernel alá van-e írva, mielőtt elindítja őket, így semmi manipulált nem töltődhet be indításkor. A mindennapi használathoz nincs rá szükséged, de egyes játékoknak igen, például a [Fortnite](23-gaming.md#fortnite) játéknak.

A legtöbb Intel és AMD PC-n működik, valamint UEFI ARM64 gépeken TPM 2.0-val, ARM SMMU-val és az aláírt ARM64 kernellel (`linux-omarchy-efi-signed`, például a támogatott Snapdragon laptopokon). Nem érhető el Mac gépeken, Raspberry Pi-n, Steam Deck-en, HP ZBook Ultra G3a 16-on, vagy TPM 2.0 vagy UEFI Secure Boot kulcskezelés nélküli ARM gépeken. A ZBooknak alvási kerülőmegoldásra van szüksége, amely ütközik a Secure Boottal.

A legegyszerűbb beállítási mód az Omarchy menüben (`Super + Space`) található _Beállítás > Biztonság > Secure Boot_, amely végigvezet a beállításon, és minden újraindítás után újra megnyílik. Ha az a menüpont nincs ott, a Secure Boot nem érhető el ezen a telepítésen. Az alábbi lépések ugyanazt teszik kézzel. MSI alaplapokon ellenőrizd a firmware-előbeállítást is a [Secure Boot bekapcsolása](#turn-on-secure-boot) 4. lépésében.

Több lépés az UEFI-beállításaidban történik, azon a firmware-beállító képernyőn, amelyet korábban BIOS-nak hívtak. A `systemctl reboot --firmware-setup` egyenesen oda indít újra.

### Mielőtt elkezded

Tudd, miről mondasz le:

- A hibernálás nem működik, amíg a Secure Boot be van kapcsolva.
- Egyes régebbi pillanatképek nem állíthatók vissza.

Ezután ellenőrizd mindegyiket:

- **Windows BitLockerrel?** [Függeszd fel a BitLockert](#windows-and-bitlocker), mielőtt bármit megváltoztatnál az UEFI-beállításaidban.
- **Naprakész?** Futtasd az `omarchy update` parancsot, és indíts újra, ha kéri.
- **TPM 2.0 és IOMMU bekapcsolva?** Az UEFI-beállításaidban kapcsold be a **TPM 2.0**-t, a számítógépedben lévő biztonsági chipet (gyakran Intel PTT vagy AMD fTPM néven), és az **IOMMU**-t, amely elkeríti, mit érhetnek el az eszközök a memóriában (Intel VT-d vagy AMD-Vi).
- **Törölheted a Secure Boot kulcsokat?** Az UEFI-beállításaidnak engedniük kell. Egyes laptopok, például sok Razer Blade, nem engedik, és még nem tudják használni a Secure Bootot.
- **Még Limine-t használsz MBR lemezzel?** Mielőtt az Omarchy át tudna váltani systemd-bootra a Secure Boothoz, az EFI rendszerpartíciódnak helyet adó lemeznek GPT-t kell használnia. A váltás megáll, mielőtt változtatna, ha MBR-t (`dos`) talál.
- **Melyik bootloader?** Futtasd az `omarchy boot backend` parancsot. Ha `limine`-t ír, a menüt kell használnod az alábbi lépések helyett, mert először átállítja a számítógépedet systemd-bootra, arra a bootloaderre, amelyre a Secure Bootnak szüksége van. Ez két újraindítást igényel, és nem vonható vissza. Az átállás törli a régebbi pillanatképeidet, és a Windows lekerülhet a boot menüről, ezért győződj meg róla, hogy a számítógéped saját boot menüje el tudja indítani a Windowst, mielőtt elkezded.

### A Secure Boot bekapcsolása

1. Ellenőrizd, készen áll-e a számítógéped.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ha nem ír ki semmit, készen állsz. Ha problémát jelent, javítsd ki (lásd a [Hibaelhárítást](#troubleshooting)), és futtasd újra az ellenőrzést.

2. Ha már beállítottad az Omarchy Secure Bootot és megtartottad a kulcsait, vagy `sbctl`-lel kezeled a kulcsaidat, ugorj a 3. lépésre. Ha más egyedi Secure Boot kulcsokra támaszkodsz, állj meg itt, és egyeztess azzal, aki azokat a kulcsokat kezeli. Törlésük megakadályozhatja egy másik operációs rendszer indulását. Egyébként indíts újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, törölj minden Secure Boot kulcsot az alábbi táblázat szerint, majd ments és lépj ki.

3. Vissza az Omarchyban jegyezd be a Secure Boot kulcsokat:

   ```bash
   sudo omarchy boot secure enable
   ```

   A Snapdragon X2 HP OmniBook Ultra 14-en indíts újra egyenesen az UEFI-beállításokba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** beállítást **Enabled** értékre, mielőtt elindítod az Omarchyt. A **Clear All Secure Boot Keys** utáni első induláskor a HP firmware egyszer törölheti az újonnan bejegyzett kulcsokat (akkor is, ha közvetlenül az UEFI-be lépsz); ha az UEFI továbbra is **Platform Key: Not Enrolled** értéket mutat, lépj ki mentés nélkül, jegyezd be újra még egyszer, majd engedélyezd a **Secure Boot** beállítást az UEFI-ben. Más modelleken indíts újra normálisan.

4. A legtöbb számítógép magától bekapcsolja a Secure Bootot ezután. Ha a tiéd nem, kapcsold be az UEFI-beállításaidban. ASUS alaplapokon állítsd az **OS Type** beállítást **Windows UEFI Mode** értékre is.

   MSI alaplapokon, ha az UEFI-beállításaidban van **Secure Boot Preset** opció, győződj meg róla, hogy **Maximum Security** értékre van állítva, még akkor is, ha a Secure Boot automatikusan bekapcsolt. Tedd ezt meg, mielőtt folytatod a BitLockert, ha felfüggesztetted. A **Hardware/OS Compatibility** előbeállítás engedélyezhet olyan bootösszetevőket, amelyek sikertelenül esnek át az aláírás-ellenőrzésen.

5. Ellenőrizd, hogy működik. Minden sornak `PASS` értéket kell írnia:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ha felfüggesztetted a BitLockert, bootolj Windowsba, és [kapcsold vissza](#windows-and-bitlocker).

### A Secure Boot kulcsok törlése

Azt az opciót válaszd, amely **minden** kulcsot töröl. Ne a **Restore Factory Keys**, **Reset All Keys** vagy **Reset BIOS Defaults** opciót válaszd. A menünevek modellekenként eltérnek, ezért nézd meg a számítógéped kézikönyvét, ha nem találod.

| Márka | Hol találod |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: engedélyezd a **Custom Mode** módot, majd válaszd a **Delete All Keys** lehetőséget. Hagyd bekapcsolva a Custom Mode-ot. InsydeH2O _Security_ menüvel rendelkező modelleken (például XPS 13 DX13260) állítsd a **Secure Boot** beállítást **Enabled**, a **Select Secure Mode** beállítást **Audit Mode** értékre, majd az _Expert Key Management_ alatt engedélyezd a **Custom Mode** módot, és állítsd a **Delete all Keys** beállítást **YES** értékre; fogadj el minden újraindításkor megjelenő megerősítő kódot. Lásd a [Hibaelhárítást](#troubleshooting). Ha ezután indításkor fekete marad a képernyő egy grafikus kártyával rendelkező asztali gépen, dugd a monitort inkább az alaplapba. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Egyes modelleken a **Reset to Setup Mode** nem törli mindet. |
| **ASUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, kapcsold ki a **Provision Factory Default Keys** beállítást, majd _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd _Key Management > Reset to Setup Mode_. Válaszolj nemmel, ha felajánlja a **Reset without saving** lehetőséget. |
| **ASRock** | _Security > Secure Boot_: állítsd a **Secure Boot Mode** beállítást **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (vagy _Boot Options_ OmniBookon): **Clear All Secure Boot Keys**, majd erősítsd meg újraindításkor. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Hagyd bekapcsolva az **Enforce Secure Boot** beállítást. |

### Windows és BitLocker

A BitLocker a Windows lemeztitkosítása, és kérheti a helyreállítási kulcsát, amikor a bootbeállítás megváltozik. Ha tehát Windowst is használsz BitLockerrel, függeszd fel, amíg beállítod a Secure Bootot. (Itt a felfüggesztés elegendő. Az Omarchy Windows mellé telepítése más: ahhoz a BitLockert [teljesen ki kell kapcsolni](04-dual-boot-install.md#bitlocker).)

Először mentsd el a 48 számjegyű helyreállítási kulcsodat valahová, nem erre a számítógépre. Ezután, mielőtt bármilyen UEFI-beállítást megváltoztatnál, nyiss meg egy terminált rendszergazdaként Windowsban, és futtasd:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Amikor készen állsz a BitLocker visszakapcsolására, indítsd a Windowst a számítógéped saját boot menüjéből, és futtasd ezt egy rendszergazdai terminálban.

```powershell
manage-bde -protectors -enable C:
```

### A Secure Boot kikapcsolása

1. Ha Windowst használsz BitLockerrel, először [függeszd fel](#windows-and-bitlocker).
2. Indíts újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** beállítást **Disabled** értékre.
3. Vissza az Omarchyban futtasd:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ha felfüggesztetted a BitLockert, bootolj Windowsba, és [kapcsold vissza](#windows-and-bitlocker).

### Hibaelhárítás

| Probléma | Megoldás |
|---|---|
| Az ellenőrzés DKMS-modulokat említ | A DKMS-modulok olyan driverek, amelyeket a számítógéped maga épített, és a Secure Boot nem tudja betölteni azokat. Távolítsd el az általa megnevezett `-dkms` csomagot és a maradék mappáját a `/var/lib/dkms` alatt, vagy cseréld le az Omarchy aláírt verziójára, például a `linux-omarchy-nvidia-open` csomagra az `nvidia-open-dkms` helyett. Xbox-kontrollerekhez futtasd az `omarchy install gaming xbox-controllers` parancsot. Az aláírt driverekhez a `linux-omarchy`-nak kell az egyetlen kernelednek lennie, és nem szabad visszatartani a frissítésektől. |
| Hiányzik a TPM 2.0 | Kapcsold be a **TPM 2.0**-t (Intel PTT vagy AMD fTPM) az UEFI-beállításaidban. Ha van PCR-bankbeállítás, válaszd az **SHA-256** értéket. |
| Az IOMMU nem érhető el | Kapcsold be az **Intel VT-d** vagy **AMD-Vi** beállítást az UEFI-beállításaidban. |
| `iommu.passthrough=0 missing or overridden` | Futtasd a `sudo omarchy boot rebuild` parancsot, és indíts újra. |
| Egy `immutable` kulcshiba a bejegyzés során | A firmware-ed lehet, hogy csak egy kulcsot törölt. Ha új kulcsokkal állítod be, azt az opciót használd, amely **minden** Secure Boot kulcsot töröl. |
| A beállítás folyamatosan a kulcsok törlését kéri, vagy az UEFI csak **Audit Mode** módot kínál | Az érintett Dell firmware-en törölj minden Secure Boot kulcsot, és válaszd az **Audit Mode** módot az UEFI-ben. Az XPS 13 DX13260 InsydeH2O firmware-en (_Security_ fül) állítsd a **Secure Boot** beállítást **Enabled**, a **Select Secure Mode** beállítást **Audit Mode** értékre, majd az _Expert Key Management_ alatt állítsd a **Custom Mode** beállítást **Enabled**, a **Delete all Keys** beállítást **YES** értékre, és fogadd el az újraindításkor megjelenő megerősítő kódot. A Secure Boot-kényszerítés kikapcsolva marad, amíg a firmware Audit Mode-ban van. Bootold az Omarchyt, és nyisd meg a _Beállítás > Biztonság > Secure Boot_ menüpontot. Válaszd a **Re-enroll Secure Boot keys** lehetőséget, ha felajánlja, majd erősítsd meg az **Enable Secure Boot now?** kérdést, és kövesd a varázsló újraindítási utasításait. |
| `SecureBoot=0` újraindítás után | Kapcsold be a **Secure Boot** beállítást az UEFI-beállításaidban. ASUS alaplapokon állítsd az **OS Type** beállítást **Windows UEFI Mode** értékre is. |
| Egy `extra signature` hiba | Egy másik eszköz, például az `sbctl sign`, újra aláírta az Omarchy bootfájljait. Futtasd a `sudo omarchy boot secure status` parancsot, és használd a `sudo sbctl remove-file <path>` parancsot minden, az `sbctl tracking` sorban felsorolt elérési úthoz. Ha a hiba a kernelt nevezi meg, telepítsd újra a `sudo pacman -S linux-omarchy` paranccsal. Ha a loadert nevezi meg, futtasd a `sudo pacman -S systemd-boot-omarchy-signed` parancsot. Ezután futtasd a `sudo omarchy boot rebuild` parancsot. Ne használd az `sbctl sign` parancsot az Omarchy fájljain. |
| A gyári visszaállítás vagy a pillanatkép-visszaállítás nem hajlandó futni | [Először kapcsold ki a Secure Bootot](#turn-off-secure-boot). |
