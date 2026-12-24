# Biztonság

Az Omarchy rendkívül komolyan veszi a biztonságot. Ennek az operációs rendszernek az a célja, hogy _Valódi Munkát_ végezhess vele a _Valódi Világban_, ahol egy laptop elvesztése nem vezethet biztonsági vészhelyzethez. Kicsomagolás után, mindenféle beállítás nélkül:

- **A jelenlegi Omarchy ISO titkosítja a rendszeredet és a fájljaidat.** LUKS-t használ, a szabványos Linux-lemeztitkosítást. A lemezjelszavad védi a fájljaidat, ha a számítógéped elveszik vagy ellopják. A régebbi telepítések titkosítás nélkül készülhettek.
- **A tűzfal be van kapcsolva.** Minden bejövő forgalom blokkolva van, kivéve azt a keveset, amire egy otthoni hálózatnak szüksége van. Lásd [a tűzfalat](#the-firewall).
- **A biztonsági javítások gyorsan megérkeznek.** Az Arch, az a disztribúció, amelyre az Omarchy épül, gördülő disztribúció, így bármely sebezhetőség javítása elérhető, amint becsomagolták. Futtasd az `omarchy update` parancsot, és már meg is van.
- **A szoftvereid egy rövid forráslistáról érkeznek.** Lásd [honnan érkezik a szoftvered](#where-your-software-comes-from).

A fejezet többi része arról szól, min változtathatsz: a jelszavaidon, azon, mikor kéri őket a gép, azon, hogyan adj tovább egy gépet, és a Secure Bootról. Az ujjlenyomatos és FIDO2-es bejelentkezésről lásd a [hardveres hitelesítést](38-hardware-authentication.md).

## A jelszavaid megváltoztatása

Egy titkosított telepítésnek két jelszava van: az egyik feloldja a meghajtót rendszerindításkor, a másik a bejelentkezéshez és a `sudo`-hoz való. A telepítő azonosnak állítja be őket, és az Omarchy menüben (`Super + Space`) található _Update > Password_ mindkettőt együtt változtatja meg, így azonosak maradnak. Elkéri a jelenlegi meghajtójelszót, majd az újat, megváltoztatja a meghajtóét, majd hozzá igazítja a bejelentkezési jelszavadat.

- Titkosítással nem rendelkező gépen csak a bejelentkezési jelszavadat változtatja meg.
- Ha egy változtatás megszakad, futtasd újra az _Update > Password_ lehetőséget. Elkéri azt a jelszót, amely most feloldja a meghajtót, befejezi a változtatást, és arra állítja a bejelentkezési jelszavadat.
- Egy másik titkosított meghajtó jelszavának megváltoztatásához futtasd az `omarchy drive password` parancsot egy terminálban.

## Jelszó nélküli sudo

Néha azt szeretnéd, hogy a `sudo` ne kérdezzen többet, leggyakrabban akkor, amikor egy AI-ügynök hosszú rendszerfeladatot végez helyetted. A _Setup > Security > Passwordless Sudo_ kapcsolja ezt be, és bekapcsolva is marad, újraindítások után is, amíg ki nem kapcsolod. Egész idő alatt piros figyelmeztető ikon ül a felső sávban a többi jelző mellett. Kattints rá, vagy futtasd újra a parancsot, hogy kikapcsold a jelszó nélküli sudót. Terminálból ez az `omarchy security passwordless sudo`.

Ha a parancs hitelesítési vagy takarítási hibát jelez, oldd meg, mielőtt újra próbálkozol: a hiba nem jelenti azt, hogy a jelszó nélküli sudo ki van kapcsolva.

Légy tisztában ezzel: amíg be van kapcsolva, bármi, ami a felhasználódként fut, bármit megtehet rootként anélkül, hogy megkérdeznének. Pontosan ez a lényege, és pontosan ez a kockázata is.

## Jelszó nélküli bejelentkezés

Némelyik gépnek úgy kell elindulnia, hogy nincs ott senki, aki beírná a lemezjelszót: egy távoli gépnek, egy otthoni szervernek, vagy egy olyan gépnek, amelyet egy ügynökre bíztál. A _Setup > Security > Passwordless Login_ egy, a lemezt feloldó kulcsot tesz a rendszerindító képbe, így a gép egyenesen az asztalodra indul. Az alvásból való felébredés sem kér többé jelszót. Bekapcsolva marad, piros figyelmeztető ikonnal a felső sávban, amíg rá nem kattintasz arra az ikonra, vagy újra nem futtatod a kikapcsoláshoz, ami eltávolítja a kulcsot a lemezről.

Amíg be van kapcsolva, a titkosítás már nem védi a gépet az ellen, aki elviszi: a kulcs vele utazik. Csak addig tartsd bekapcsolva, amíg szükséged van rá. (Az ilyen gépek felügyelet nélküli telepítéséről lásd a [felügyelet nélküli telepítéseket](06-unattended-installs.md).)

## SSH-kulcsok

Minden TPM-mel, a legtöbb laptopba 2016 óta beépített biztonsági chippel rendelkező számítógépnek lehet saját, ahhoz a chiphez kötött SSH-kulcsa. Soha semmilyen titkot nem kell másolni a számítógépeid között, és egy laptop elvesztése egyetlen kulcs eltávolítását jelenti. Futtasd az `omarchy security ssh key` parancsot, hogy lásd ennek a számítógépnek a nyilvános kulcsát. Az első alkalommal létrehoz egyet.

A kulcs jelszó vagy kérdés nélkül működik, és a fájlja bármely más gépen használhatatlan, így nem másolható le és nem használható máshol. Egy olyan program, amely ezen a számítógépen a felhasználódként fut, továbbra is használhatja, amíg fut. A TPM-kulcsok ECDSA-kulcsok, nem Ed25519-kulcsok, amelyeket a GitHub és az OpenSSH is elfogad.

Egy TPM nélküli számítógép, például egy Apple Silicon Mac, nem kap kulcsot az Omarchytól. Hozz sajátot, jelszóval.

A kulcs számítógépeid közötti használatához jelentkezz be a `gh auth login` paranccsal, hogy megjelenjen a Publish és a Revoke az SSH menüben.

1. Válaszd a _Setup > Security > SSH > Publish SSH Key to GitHub_ lehetőséget minden számítógépen, vagy futtasd az `omarchy security ssh publish` parancsot. Létrehozza a kulcsot, ha még nincs, kimásolja, és megnyitja a GitHub oldalát a hozzáadásához. Nevezd el a számítógép nevével, hogy meg tudd különböztetni őket. Ez az is, ami lehetővé teszi, hogy SSH-n keresztül `git push`-olj.
2. Egy olyan számítógépen, amelyre be szeretnél jelentkezni, válaszd a _Setup > Security > SSH > Allow SSH Logins_ lehetőséget, és válaszd azt, hogy a kulcsaidat a GitHubról szerzi be.
3. Amikor hozzáadsz vagy nyugdíjazol egy számítógépet, válaszd a _Setup > Security > SSH > Sync SSH Keys from GitHub_ lehetőséget (vagy futtasd az `omarchy security ssh sync` parancsot) azokon, amelyekre bejelentkezel. Hozzáadja az azóta közzétett kulcsokat, és eltávolítja azokat, amelyeket töröltél a GitHubról. A kézzel hozzáadott kulcsokat békén hagyja. Minden fiók a GitHub-fiókazonosítójához van rögzítve, így ha valaki más valaha átveszi a felhasználónevedet, a szinkronizálás megtagadja, ahelyett hogy beengedné a kulcsaikat. A saját fiókod átnevezése után szinkronizáld az új nevet.

Egy számítógép nyugdíjazásához, vagy egy elvesztett számítógép kizárásához válaszd a _Setup > Security > SSH > Revoke SSH Key on GitHub_ lehetőséget (vagy futtasd az `omarchy security ssh revoke` parancsot). Megnyitja a GitHub oldalát a kulcsaiddal, és megmutatja ennek a számítógépnek az ujjlenyomatát, hogy a megfelelőt törölhesd, majd szinkronizálj a 3. lépésben leírtak szerint. Ha törlöd az utolsó kulcsot a GitHub-fiókodon, a szinkronizálás megtagadja, ahelyett hogy kizárna, ezért távolítsd el kézzel a `github:` sorát a `~/.ssh/authorized_keys` fájlból.

Ha egy szinkronizált fiók minden kulcsa már rendelkezik helyi SSH-korlátozásokkal, a szinkronizálás rögzíti a GitHub-fiókazonosítóját egy `# omarchy-ssh-sync` megjegyzésben a `~/.ssh/authorized_keys` fájlban. Távolítsd el azt a megjegyzést, hogy leállítsd a szinkronizálást, miközben megtartod a korlátozott kulcsaidat.

A GitHub eltávolítja azokat a kulcsokat, amelyeket egy éve nem használtak vele. Egy olyan számítógép, amely csak a többi számítógépedre jelentkezik be, így fog kiesni, és a következő szinkronizálás eltávolítja a hozzáférését.

## SSH-ügynök

Egy TPM-mel rendelkező számítógépen az Omarchy rögtön futtat egy SSH-ügynököt: a TPM-ügynököt, amely ennek a számítógépnek a kulcsát tartja. A `ssh-add` paranccsal hozzáadott többi kulcs mögötte az OpenSSH saját ügynökéhez kerül, így egy ügynök szolgálja ki mindkettőt, és bejelentkezésenként egyszer írod be egy kulcs jelszavát.

Ha korábban a régebbi gcr ügynököt állítottad be, az Omarchy békén hagyta. Válaszd a _Setup > Security > SSH > Switch SSH to TPM_ lehetőséget az átálláshoz, majd jelentkezz ki és vissza. Létrehozza ennek a számítógépnek a kulcsát, és ha a `~/.ssh/config` a gcr-hez küldi az ssh-t, azt a sort a TPM-ügynökre mutatja át, és megtartja a régi fájlt `~/.ssh/config.bak` néven. Futtasd a `ssh-add path/to/private-key` parancsot minden bejelentkezés után, hogy feloldd azt a kulcsot, amelyet a gcr korábban a kulcstartódból oldott fel.

Ha a 1Passwordöt használod SSH-hoz, annak a `~/.ssh/config` fájlban lévő `IdentityAgent` sora ennek a számítógépnek a kulcsa mellett küldi el az ssh-t, és az `omarchy security ssh key` ezt közli is. Távolítsd el azt a sort a TPM-kulcs használatához, vagy tartsd meg mindkettőt: a `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` megmutatja, hogyan engedd, hogy a TPM-ügynök a 1Password kulcsait is elérje.

## A tűzfal

A tűzfal alapértelmezés szerint be van kapcsolva, és minden bejövő forgalmat blokkol, néhány kivétellel:

| Beengedve | Miért |
| --- | --- |
| 53317-es port | [LocalSend](https://localsend.org/) fájlmegosztás |
| Multicast DNS (5353-as port) | Lehetővé teszi, hogy a nyomtatók és más eszközök a hálózatodon megtalálják egymást. A számítógéped nevét is bejelenti ott. |
| Ping, DHCP és UPnP-felderítés | Az UFW szokásos engedélyei, beleértve a cím lekérését az útválasztódtól |
| DNS-lekérdezések Docker-konténerekből | Csak a Docker bridge címén (172.17.0.1), a számítógép saját feloldóján fogadva, a Docker által a konténereinek adott privát címtartományokból |

Két további dolog is le van zárva, amelyekről azt várhatnád, hogy nyitva vannak:

- **Az SSH ki van kapcsolva**, amíg be nem kapcsolod a _Setup > Security > SSH > Allow SSH Logins_ segítségével, amely engedélyezi az SSH-kulcsodat, kikapcsolja a jelszavas bejelentkezéseket, és csak ezután nyitja meg a 22-es portot (a nyers erő elleni védelem érdekében sebességkorlátozással). Ugyanebben a menüben a _Stop SSH Logins_ kapcsolja ki újra.
- **A Docker nem nyithat véletlenül portokat a világ felé.** Az Omarchy az [ufw-docker](https://github.com/chaifeng/ufw-docker) beállítást használja, hogy a konténereid ne legyenek kitéve.

## Honnan érkezik a szoftvered

Alapértelmezés szerint az Omarchy csak az Arch saját core/extra/multilib tárolóiból (ARM-gépeken az Arch Linux ARM tárolóiból) és a saját Omarchy Package Repository tárolójából származó csomagokra támaszkodik. Telepíthetsz szoftvert az AUR-ból, de az alapt telepítés nem teszi. Csak néhány választható telepítés, például a harmadik féltől származó böngészők, húz az AUR-ból.

Az Omarchy terjesztési infrastruktúrája (az ISO-k, az Omarchy-csomagok, az Arch-tükör) a Cloudflare CDN-jén, annak DDoS-védelme mögött található, ami elérhetően tartja. Minden alá van írva, lásd az [aláíró kulcsokat](#signing-keys).

## Egy már használt gép továbbadása

Ha valaki másnak adod át a gépedet, nem kell újratelepítened. Futtasd a _Remove > Factory Reset_ lehetőséget az Omarchy menüben, írd be a `reset` szót a megerősítéshez, add meg a meghajtótitkosítási jelszavadat, ha kéri, és indítsd újra.

Ez töröl minden felhasználói fiókot és mindent a `/home` könyvtárban, eldobja az összes csomagot és rendszer-módosítást, amelyet a telepítés óta végeztél, és törli a gép identitását: a hálózati kapcsolatokat, a gazdagépkulcsokat és mindent. Ami visszajön, az az első indításkor megjelenő beállítóvarázsló, készen arra, hogy új tulajdonosa megadja a saját nevét és egy jelszót, amely a meghajtót is feloldja, ha az titkosított.

Három dolgot tudj meg előtte:

- Úgy működik, hogy visszaállítja a telepítő által készített alap [pillanatképet](48-system-snapshots.md), így csak az Omarchy ISO-ról telepített gépeken érhető el.
- A gyári visszaállítás nem biztonságos törlés. Titkosítatlan meghajtón törli a fájljaidat, titkosított meghajtón pedig megváltoztatja a jelszót anélkül, hogy újratitkosítaná, ami ott volt. Ha az adatok érzékenyek voltak, használd a meghajtó gyártójának biztonságos törlési eljárását, mielőtt újratelepítenéd és továbbadnád a gépet.
- Ha bekapcsoltad a Secure Bootot, [kapcsold ki](#turn-off-secure-boot) a visszaállítás előtt. Egy olyan gép, amelyet a Secure Boot miatt systemd-bootra állítottak át, visszatér az eredeti rendszerbetöltőjéhez, így a következő tulajdonosa az elejétől állítja be a Secure Bootot.

## Aláíró kulcsok

Minden Omarchy ISO és csomag alá van írva, így ellenőrizheted, hogy amit letöltöttél, az az, amit az Omarchy közzétett. Az összes ISO-aláírás és Omarchy-tárolócsomag nyilvános kulcsa a `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ellenőrzés az openpgp.org oldalon](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Az `omarchy/omarchy-keyring` csomag is tartalmazza, és így jut el minden jövőbeli kulcsváltozás a gépedre.

Bármely ISO-kiadás aláírását úgy találod meg, hogy hozzáadod a `.sig` kiterjesztést az URL-jéhez, például `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vagy `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. A kínai kiadás ISO-i ehelyett `omarchy-cn` előtaggal kezdődnek, például `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

A Secure Boot arra készteti a számítógépedet, hogy ellenőrizze, a rendszerbetöltő (az a kis program, amely elindítja az Omarchyt) és a kernel alá van-e írva, mielőtt elindítaná őket, így semmi manipulált nem töltődhet be rendszerindításkor. A mindennapi használathoz nincs rá szükséged, de néhány játéknak van, például a [Fortnite](23-gaming.md#fortnite) játéknak.

A legtöbb Intel és AMD PC-n működik, valamint TPM 2.0-val, ARM SMMU-val és az aláírt ARM64-kernellel (`linux-omarchy-efi-signed`, például a támogatott Snapdragon laptopok) rendelkező UEFI ARM64-gépeken. Nem érhető el Mac gépeken, a Raspberry Pi gépen, a Steam Decken, a HP ZBook Ultra G3a 16 gépen, vagy TPM 2.0 vagy UEFI Secure Boot kulcskezelés nélküli ARM-gépeken. A ZBooknak szüksége van egy alvási kerülőmegoldásra, amely ütközik a Secure Boottal.

A beállítás legegyszerűbb módja az Omarchy menüben (`Super + Space`) található _Setup > Security > Secure Boot_, amely végigvezet a beállításon, és minden újraindítás után újra megnyílik. Ha az a menüelem nincs ott, a Secure Boot nem érhető el ezen a telepítésen. Az alábbi lépések ugyanazt kézzel elvégezve. MSI alaplapokon ellenőrizd a firmware-előbeállítást is [A Secure Boot bekapcsolása](#turn-on-secure-boot) 4. lépésében.

Több lépés az UEFI-beállításaidban történik, azon a firmware-beállító képernyőn, amelyet régen BIOS-nak hívtak. A `systemctl reboot --firmware-setup` egyenesen oda indít újra.

### Mielőtt elkezded

Tudd, miről mondasz le:

- A hibernálás nem működik, amíg a Secure Boot be van kapcsolva.
- Néhány régebbi pillanatkép nem állítható vissza.

Ezután ellenőrizd mindegyiket:

- **Windows BitLockerrel?** [Függeszd fel a BitLockert](#windows-and-bitlocker), mielőtt bármit megváltoztatnál az UEFI-beállításaidban.
- **Naprakész?** Futtasd az `omarchy update` parancsot, és indítsd újra, ha kéri.
- **TPM 2.0 és IOMMU bekapcsolva?** Az UEFI-beállításaidban kapcsold be a **TPM 2.0**-t, a számítógépedben lévő biztonsági chipet (gyakran Intel PTT-nek vagy AMD fTPM-nek hívják), és az **IOMMU**-t, amely elkeríti, mit érhetnek el az eszközök a memóriában (Intel VT-d vagy AMD-Vi).
- **Törölheted a Secure Boot kulcsokat?** Az UEFI-beállításaidnak engedniük kell. Néhány laptop, például sok Razer Blade, nem engedi, és még nem tud Secure Bootot használni.
- **Még Limine-t használsz MBR-lemezzel?** Mielőtt az Omarchy át tudna váltani systemd-bootra a Secure Boothoz, az EFI rendszerpartíciódnak helyet adó lemeznek GPT-t kell használnia. A váltás leáll, mielőtt változtatásokat végezne, ha MBR-t (`dos`) talál.
- **Melyik rendszerbetöltő?** Futtasd az `omarchy boot backend` parancsot. Ha `limine` értéket ad, a menüt kell használnod az alábbi lépések helyett, mert először átállítja a számítógépedet systemd-bootra, arra a rendszerbetöltőre, amelyre a Secure Bootnak szüksége van. Ez két újraindítást igényel, és nem vonható vissza. Az átállás törli a régebbi pillanatképeidet, és a Windows kieshet a rendszerindító menüből, ezért kezdés előtt győződj meg róla, hogy a számítógéped saját rendszerindító menüje el tudja indítani a Windowst.

### A Secure Boot bekapcsolása

1. Ellenőrizd, készen áll-e a számítógéped.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ha semmit sem ír ki, készen állsz. Ha problémát jelez, javítsd ki (lásd a [Hibaelhárítást](#troubleshooting)), és futtasd újra az ellenőrzést.

2. Ha már beállítottad az Omarchy Secure Bootot és megtartottad a kulcsait, vagy a kulcsaidat a `sbctl` segítségével kezeled, ugorj a 3. lépésre. Ha más egyedi Secure Boot kulcsokra támaszkodsz, állj meg itt, és egyeztess azzal, aki azokat a kulcsokat kezeli. A törlésük megakadályozhatja egy másik operációs rendszer indulását. Egyébként indíts újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, töröld az összes Secure Boot kulcsot az alábbi táblázat szerint, majd ments és lépj ki.

3. Vissza az Omarchyban iratkozz fel a Secure Boot kulcsokkal:

   ```bash
   sudo omarchy boot secure enable
   ```

   A Snapdragon X2 HP OmniBook Ultra 14 gépen indíts újra egyenesen az UEFI-beállításokba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** értékét **Enabled** értékre, mielőtt elindítanád az Omarchyt. A **Clear All Secure Boot Keys** utáni közvetlen első indításkor a HP firmware egyszer törölheti az újonnan feliratkozott kulcsokat (még akkor is, ha közvetlenül az UEFI-be lépsz); ha az UEFI továbbra is **Platform Key: Not Enrolled** értéket mutat, lépj ki mentés nélkül, iratkozz fel még egyszer, majd engedélyezd a **Secure Boot** lehetőséget az UEFI-ben. Más modelleken indíts újra normálisan.

4. A legtöbb számítógép ezután magától bekapcsolja a Secure Bootot. Ha a tiéd nem, kapcsold be az UEFI-beállításaidban. ASUS alaplapokon állítsd az **OS Type** értékét is **Windows UEFI Mode** értékre.

   MSI alaplapokon, ha az UEFI-beállításaidban van **Secure Boot Preset** lehetőség, győződj meg róla, hogy **Maximum Security** értékre van állítva, még akkor is, ha a Secure Boot automatikusan bekapcsolt. Tedd ezt, mielőtt folytatnád a BitLockert, ha felfüggesztetted. A **Hardware/OS Compatibility** előbeállítás engedélyezhet olyan rendszerindító összetevőket, amelyek nem felelnek meg az aláírás-ellenőrzéseken.

5. Ellenőrizd, hogy működik. Minden sornak `PASS` értéket kell mondania:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ha felfüggesztetted a BitLockert, indítsd el a Windowst, és [kapcsold vissza](#windows-and-bitlocker).

### A Secure Boot kulcsok törlése

Válaszd azt a lehetőséget, amely **az összes** kulcsot törli. Ne válaszd a **Restore Factory Keys**, a **Reset All Keys** vagy a **Reset BIOS Defaults** lehetőséget. A menünevek modellekként eltérnek, ezért nézd meg a számítógéped kézikönyvét, ha nem találod.

| Márka | Hol találod |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: engedélyezd a **Custom Mode** módot, majd a **Delete All Keys** lehetőséget. Hagyd bekapcsolva a Custom Mode módot. Az InsydeH2O _Security_ menüvel rendelkező modelleken (például az XPS 13 DX13260 gépen) állítsd a **Secure Boot** értékét **Enabled** értékre, a **Select Secure Mode** értékét **Audit Mode** értékre, majd az _Expert Key Management_ alatt engedélyezd a **Custom Mode** módot, és állítsd a **Delete all Keys** értékét **YES** értékre; fogadj el minden, újraindításkor megjelenő megerősítő kódot. Lásd a [Hibaelhárítást](#troubleshooting). Ha utána egy grafikus kártyával rendelkező asztali gépen indításkor fekete marad a képernyő, csatlakoztasd a monitort helyette az alaplaphoz. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Néhány modellen a **Reset to Setup Mode** nem törli az összeset. |
| **ASUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** értékét **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: állítsd a **Secure Boot Mode** értékét **Custom** értékre, kapcsold ki a **Provision Factory Default Keys** lehetőséget, majd _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** értékét **Custom** értékre, majd _Key Management > Reset to Setup Mode_. Válaszolj nemmel, ha felajánlja a **Reset without saving** lehetőséget. |
| **ASRock** | _Security > Secure Boot_: állítsd a **Secure Boot Mode** értékét **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (vagy _Boot Options_ az OmniBook gépen): **Clear All Secure Boot Keys**, majd erősítsd meg újraindításkor. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Hagyd bekapcsolva az **Enforce Secure Boot** lehetőséget. |

### Windows és BitLocker

A BitLocker a Windows lemeztitkosítása, és követelheti a helyreállítási kulcsát, amikor a rendszerindítási beállítás megváltozik. Tehát ha a Windowst is használod BitLockerrel, függeszd fel, amíg beállítod a Secure Bootot. (Itt a felfüggesztés elegendő. Az Omarchy Windows mellé telepítése más: ahhoz a BitLockert [teljesen ki kell kapcsolni](04-dual-boot-install.md#bitlocker).)

Először mentsd el a 48 számjegyű helyreállítási kulcsodat máshová, mint ez a számítógép. Ezután, mielőtt bármilyen UEFI-beállítást megváltoztatnál, nyiss egy terminált rendszergazdaként a Windowsban, és futtasd:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Amikor készen állsz a BitLocker visszakapcsolására, indítsd el a Windowst a számítógéped saját rendszerindító menüjéből, és futtasd ezt egy rendszergazdai terminálban.

```powershell
manage-bde -protectors -enable C:
```

### A Secure Boot kikapcsolása

1. Ha a Windowst BitLockerrel használod, előbb [függeszd fel](#windows-and-bitlocker).
2. Indíts újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** értékét **Disabled** értékre.
3. Vissza az Omarchyban futtasd:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ha felfüggesztetted a BitLockert, indítsd el a Windowst, és [kapcsold vissza](#windows-and-bitlocker).

### Hibaelhárítás

| Probléma | Megoldás |
|---|---|
| Az ellenőrzés DKMS-modulokat említ | A DKMS-modulok olyan illesztőprogramok, amelyeket a számítógéped maga épített, és a Secure Boot nem tudja betölteni azokat. Távolítsd el az általa megnevezett `-dkms` csomagot és a maradék mappáját a `/var/lib/dkms` könyvtárban, vagy cseréld le az Omarchy aláírt változatára, például az `linux-omarchy-nvidia-open` csomagra az `nvidia-open-dkms` helyett. Xbox-kontrollerekhez futtasd az `omarchy install gaming xbox-controllers` parancsot. Az aláírt illesztőprogramokhoz a `linux-omarchy` kernnek kell az egyetlen kernelednek lennie, és nem szabad visszatartani a frissítésektől. |
| Hiányzik a TPM 2.0 | Kapcsold be a **TPM 2.0**-t (Intel PTT vagy AMD fTPM) az UEFI-beállításaidban. Ha van PCR-bankbeállítás, válaszd a **SHA-256** értéket. |
| Az IOMMU nem érhető el | Kapcsold be az **Intel VT-d** vagy az **AMD-Vi** lehetőséget az UEFI-beállításaidban. |
| `iommu.passthrough=0 missing or overridden` | Futtasd a `sudo omarchy boot rebuild` parancsot, és indítsd újra. |
| `immutable` kulcshiba a feliratkozás során | A firmware-ed lehet, hogy csak egy kulcsot törölt. Ha új kulcsokkal állítod be, használd azt a lehetőséget, amely az **összes** Secure Boot kulcsot törli. |
| A beállítás folyton a kulcsok törlését kéri, vagy az UEFI csak **Audit Mode** módot kínál | Az érintett Dell firmware-en töröld az összes Secure Boot kulcsot, és válaszd az **Audit Mode** módot az UEFI-ben. Az XPS 13 DX13260 InsydeH2O firmware-en (_Security_ fül) állítsd a **Secure Boot** értékét **Enabled** értékre, a **Select Secure Mode** értékét **Audit Mode** értékre, majd az _Expert Key Management_ alatt állítsd a **Custom Mode** értékét **Enabled** értékre és a **Delete all Keys** értékét **YES** értékre, és fogadd el az újraindításkor megjelenő megerősítő kódot. A Secure Boot kényszerítése kikapcsolva marad, amíg a firmware Audit Mode módban van. Indítsd el az Omarchyt, és nyisd meg a _Setup > Security > Secure Boot_ lehetőséget. Válaszd a **Re-enroll Secure Boot keys** lehetőséget, ha felajánlja, majd erősítsd meg az **Enable Secure Boot now?** kérdést, és kövesd a varázsló újraindítási utasításait. |
| `SecureBoot=0` újraindítás után | Kapcsold be a **Secure Boot** lehetőséget az UEFI-beállításaidban. ASUS alaplapokon állítsd az **OS Type** értékét is **Windows UEFI Mode** értékre. |
| `extra signature` hiba | Egy másik eszköz, például a `sbctl sign`, újra aláírta az Omarchy rendszerindító fájljait. Futtasd a `sudo omarchy boot secure status` parancsot, és használd a `sudo sbctl remove-file <path>` parancsot minden, a `sbctl tracking` sorban felsorolt elérési úthoz. Ha a hiba a kernelt nevezi meg, telepítsd újra a `sudo pacman -S linux-omarchy` paranccsal. Ha a rendszerbetöltőt nevezi meg, futtasd a `sudo pacman -S systemd-boot-omarchy-signed` parancsot. Ezután futtasd a `sudo omarchy boot rebuild` parancsot. Ne használd a `sbctl sign` parancsot az Omarchy fájljain. |
| A gyári visszaállítás vagy a pillanatkép-visszaállítás nem hajlandó futni | Előbb [kapcsold ki a Secure Bootot](#turn-off-secure-boot). |
