# Biztonság

Az Omarchy rendkívül komolyan veszi a biztonságot. Ez egy olyan operációs rendszernek készült, amellyel _Valódi Munkát_ végezhetsz a _Valódi Világban_, ahol egy laptop elvesztése nem vezethet biztonsági vészhelyzethez. Alapból, anélkül, hogy bármit be kellene állítanod:

- **A jelenlegi Omarchy ISO titkosítja a rendszeredet és a fájljaidat.** A LUKS-t, a szabványos Linux lemeztitkosítást használja. A lemezjelszavad védi a fájljaidat, ha a számítógéped elveszik vagy ellopják. Régebbi telepítések titkosítás nélkül készülhettek.
- **A tűzfal be van kapcsolva.** Minden bejövő forgalom blokkolva van, kivéve azt a keveset, amire egy otthoni hálózatnak szüksége van. Lásd [a tűzfalat](#the-firewall).
- **A biztonsági javítások gyorsan megérkeznek.** Az Arch, az a disztribúció, amelyre az Omarchy épül, gördülő disztribúció, így bármely sebezhetőség javítása elérhető, amint becsomagolták. Futtasd az `omarchy update` parancsot, és máris a tiéd.
- **A szoftvered forrásainak listája rövid.** Lásd [honnan származik a szoftvered](#where-your-software-comes-from).

A fejezet többi része arról szól, mit változtathatsz meg: a jelszavaidat, hogy mikor kéri őket a gép, hogyan adhatsz tovább egy gépet, és a Secure Bootról. Az ujjlenyomatos és FIDO2 bejelentkezésről lásd a [hardveres hitelesítést](38-hardware-authentication.md).

## A jelszavak megváltoztatása

Egy titkosított telepítésnek két jelszava van: az egyik feloldja a meghajtót indításkor, a másik a bejelentkezéshez és a `sudo`-hoz való. A beállítás során ugyanazt kapják, és az Omarchy menüben (`Super + Space`) az _Frissítés > Jelszó_ mindkettőt együtt változtatja meg, így ugyanazok maradnak. Elkéri a jelenlegi meghajtójelszót, majd az újat, megváltoztatja a meghajtóét, majd beállítja a bejelentkezési jelszavadat, hogy egyezzen.

- Titkosítás nélküli gépen csak a bejelentkezési jelszavadat változtatja meg.
- Ha egy módosítás megszakad, futtasd újra az _Frissítés > Jelszó_ lehetőséget. Elkéri azt a jelszót, amely most feloldja a meghajtót, befejezi a módosítást, és arra állítja a bejelentkezési jelszavadat.
- Egy másik titkosított meghajtó jelszavának megváltoztatásához futtasd az `omarchy drive password` parancsot egy terminálban.

## Jelszó nélküli sudo

Néha azt akarod, hogy a `sudo` ne kérdezzen tovább, leggyakrabban akkor, amikor egy AI agent hosszú rendszeres munkát végez helyetted. A _Beállítás > Biztonság > Jelszó nélküli Sudo_ bekapcsolja ezt, és bekapcsolva marad, újraindítások után is, amíg ki nem kapcsolod. Egy figyelmeztető ikon, a legtöbb témában piros, végig ott ül a felső sávban a többi jelző mellett. Kattints rá, vagy futtasd újra a parancsot a jelszó nélküli sudo kikapcsolásához. Terminálból ez az `omarchy security passwordless sudo`.

Ha a parancs hitelesítési vagy takarítási hibát jelez, oldd meg, mielőtt újra próbálkozol: egy hiba nem jelenti azt, hogy a jelszó nélküli sudo ki van kapcsolva.

Légy tisztában ezzel: amíg be van kapcsolva, bármi, ami a felhasználódként fut, bármit megtehet rootként, kérdezés nélkül. Pontosan ez a lényege, és pontosan ez a kockázata is.

## Lemezzár

TPM 2.0 biztonsági chippel rendelkező számítógépen a _Beállítás > Biztonság > Lemezzár_ ehhez a számítógéphez köti a titkosított lemezedet. Továbbra is ugyanazt a lemezjelszót írod be indításkor, de az csak a chippel együtt működik, így aki kiveszi a lemezt, vagy lemásolja, nem tudja kinyitni pusztán a jelszóval. Egy új telepítés általában magától bekapcsolja ezt, ha a számítógép támogatja, de kikapcsolva hagyja egy általad előkészített titkosított lemezen.

Bekapcsolása helyreállítási kulcsot ad, hacsak a lemeznek nincs már egy. Mentsd el a jelszókezelődbe: ez nyitja ki a lemezt, ha a chipet valaha visszaállítják vagy kicserélik. Válaszd újra a Lemezzár lehetőséget a kikapcsolásához, amit meg kell tenned, mielőtt a lemezt másik számítógépbe teszed vagy kicseréled az alaplapot. Terminálban az `omarchy security tpm` ugyanezt teszi.

## Jelszó nélküli bejelentkezés

Egyes gépeknek úgy kell indulniuk, hogy senki sincs ott a lemezjelszó beírására: egy távoli gépnek, egy otthoni szervernek, vagy egy olyannak, amelyet egy agentnek adtál át. A _Beállítás > Biztonság > Jelszó nélküli bejelentkezés_ egy, a lemezt feloldó kulcsot tesz az indító képfájlba, így a gép egyenesen az asztalodra indul. Az alvásból ébredéskor sem kér többé jelszót. Bekapcsolva marad, figyelmeztető ikonnal a felső sávban, amíg rá nem kattintasz arra az ikonra, vagy újra nem futtatod a kikapcsolásához, ami eltávolítja a kulcsot a lemezről.

Amíg be van kapcsolva, a titkosítás többé nem védi a gépet az ellen, aki elviszi: a kulcs vele utazik. Csak addig kapcsold be, amíg szükséged van rá. (Az ilyen gépek felügyelet nélküli telepítéséről lásd a [felügyelet nélküli telepítéseket](06-unattended-installs.md).)

## SSH-kulcsok

Minden TPM-mel, a legtöbb 2016 óta gyártott laptopba beépített biztonsági chippel rendelkező számítógépnek lehet saját SSH-kulcsa, ahhoz a chiphez kötve. Soha semmi titkos nem másolódik a számítógépeid között, és egy laptop elvesztése egyetlen kulcs eltávolítását jelenti. Futtasd az `omarchy security ssh key` parancsot ennek a számítógépnek a nyilvános kulcsa megtekintéséhez. Első alkalommal létrehoz egyet.

A kulcs jelmondat vagy kérés nélkül működik, és a fájlja bármely másik gépen használhatatlan, így nem másolható le és használható máshol. Egy program, amely ezen a számítógépen a te felhasználóddal fut, továbbra is használhatja futás közben. A TPM-kulcsok ECDSA típusúak, nem Ed25519, amit a GitHub és az OpenSSH is elfogad.

TPM nélküli számítógép, például egy Apple Silicon Mac, nem kap kulcsot az Omarchytól. Hozd a sajátodat, jelmondattal.

Ahhoz, hogy a kulcsot a számítógépeid között használd, jelentkezz be a `gh auth login` paranccsal, hogy megjelenjen a Publish és a Revoke az SSH menüben.

1. Válaszd a _Beállítás > Biztonság > SSH > Kulcs közzététele a GitHubon_ lehetőséget minden számítógépen, vagy futtasd az `omarchy security ssh publish` parancsot. Létrehozza a kulcsot, ha még nincs, kimásolja, és megnyitja a GitHub oldalát a hozzáadásához. Nevezd el a számítógép nevével, hogy meg tudd különböztetni őket. Ez teszi lehetővé azt is, hogy SSH-n keresztül `git push`-olj.
2. Egy számítógépen, amelyre be akarsz jelentkezni, válaszd a _Beállítás > Biztonság > SSH > Bejelentkezések engedélyezése_ lehetőséget, és válaszd azt, hogy a GitHubról szerzi be a kulcsaidat.
3. Amikor számítógépet adsz hozzá vagy vonulsz vissza, válaszd a _Beállítás > Biztonság > SSH > Kulcsok szinkronizálása a GitHubról_ lehetőséget (vagy futtasd az `omarchy security ssh sync` parancsot) azokon, amelyekre bejelentkezel. Hozzáadja az azóta közzétett kulcsokat, és eltávolítja azokat, amelyeket töröltél a GitHubról. A kézzel hozzáadott kulcsokat békén hagyja. Minden fiók a GitHub-fiókazonosítójához van rögzítve, így ha valaki más valaha átveszi a felhasználónevedet, a szinkronizálás elutasítja, ahelyett hogy beengedné a kulcsait. Saját fiókod átnevezése után szinkronizáld az új nevet.

Egy számítógép visszavonásához, vagy egy elveszett levágásához válaszd a _Beállítás > Biztonság > SSH > Kulcs visszavonása a GitHubon_ lehetőséget (vagy futtasd az `omarchy security ssh revoke` parancsot). Megnyitja a GitHub kulcsaidat tartalmazó oldalát, és megmutatja ennek a számítógépnek az ujjlenyomatát, hogy a megfelelőt törölhesd, majd szinkronizálj a 3. lépésben leírtak szerint. Ha törlöd az utolsó kulcsot a GitHub-fiókodon, a szinkronizálás elutasítja, ahelyett hogy kizárna, ezért távolítsd el kézzel a `github:` sorát a `~/.ssh/authorized_keys` fájlból.

Ha egy szinkronizált fiók minden kulcsa már rendelkezik helyi SSH-korlátozásokkal, a szinkronizálás a GitHub-fiókazonosítóját egy `# omarchy-ssh-sync` megjegyzésben rögzíti a `~/.ssh/authorized_keys` fájlban. Távolítsd el azt a megjegyzést a szinkronizálás leállításához, miközben megtartod a korlátozott kulcsaidat.

A GitHub eltávolítja azokat a kulcsokat, amelyeket egy éve nem használtak vele. Egy számítógép, amely csak a többi számítógépedre jelentkezik be, így kiesik, és a következő szinkronizálás eltávolítja a hozzáférését.

## SSH agent

TPM-mel rendelkező számítógépen az Omarchy alapból futtat egy SSH agentet: a TPM agentet, amely ennek a számítógépnek a kulcsát tartja. Más kulcsok, amelyeket az `ssh-add` paranccsal adsz hozzá, továbbkerülnek az OpenSSH saját agentjéhez mögötte, így egyetlen agent szolgál ki mindkettőt, és egy kulcs jelmondatát bejelentkezésenként egyszer írod be.

Ha korábban beállítottad a régebbi gcr agentet, az Omarchy békén hagyta. Válaszd a _Beállítás > Biztonság > SSH > Váltás TPM-re_ lehetőséget az átálláshoz, majd jelentkezz ki és vissza. Létrehozza ennek a számítógépnek a kulcsát, és ha a `~/.ssh/config` a gcr-hez küldi az ssh-t, azt a sort a TPM agentre mutat, és a régi fájlt `~/.ssh/config.bak` néven megtartja. Futtasd az `ssh-add path/to/private-key` parancsot minden bejelentkezés után egy olyan kulcs feloldásához, amelyet a gcr korábban a kulcstartódból oldott fel.

Ha 1Passwordot használsz SSH-hoz, annak `IdentityAgent` sora a `~/.ssh/config` fájlban ezen számítógép kulcsa mellett küldi az ssh-t, és az `omarchy security ssh key` ezt jelzi. Távolítsd el azt a sort a TPM-kulcs használatához, vagy tartsd meg mindkettőt: a `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` megmutatja, hogyan engedheted, hogy a TPM agent az 1Password kulcsait is elérje.

## A tűzfal

A tűzfal alapból be van kapcsolva és minden bejövő forgalmat blokkol, néhány kivétellel:

| Engedélyezett bejövő | Miért |
| --- | --- |
| 53317-es port | [LocalSend](https://localsend.org/) fájlmegosztás |
| Multicast DNS (5353-as port) | Engedi, hogy a nyomtatók és más eszközök a hálózatodon megtalálják egymást. Ott a számítógéped nevét is bejelenti. |
| Ping, DHCP és UPnP felderítés | Az UFW szabványos engedélyei, beleértve a cím megszerzését a routeredtől |
| DNS-lekérdezések Docker konténerektől | Csak a Docker bridge címén (172.17.0.1), a számítógép saját feloldóján fogadva, azokból a privát címtartományokból, amelyeket a Docker a konténereinek ad |

Két további dolog is le van zárva, amelyekről azt várhatnád, hogy nyitva vannak:

- **Az SSH ki van kapcsolva**, amíg be nem kapcsolod a _Beállítás > Biztonság > SSH > Bejelentkezések engedélyezése_ lehetőséggel, amely engedélyezi az SSH-kulcsodat, kikapcsolja a jelszavas bejelentkezéseket, és csak ezután nyitja meg a 22-es portot (brute force ellen sebességkorlátozással). Ugyanabban a menüben a _Bejelentkezések leállítása_ újra kikapcsolja.
- **A Docker nem tud véletlenül portokat nyitni a világ felé.** Az Omarchy a [ufw-docker](https://github.com/chaifeng/ufw-docker) beállítást használja, hogy a konténereid ne legyenek kitéve.

## Honnan származik a szoftvered

Alapból az Omarchy csak az Arch saját core/extra/multilib tárolóiból származó csomagokra támaszkodik (ARM gépeken az Arch Linux ARM tárolóira), valamint saját Omarchy Package Repositoryjára. A beépített böngésző- és szerkesztőtelepítők is ezeket a tárolókat használják. Az AUR-ból továbbra is telepíthetsz szoftvert a _Telepítés > AUR_ lehetőséggel.

Az Omarchy terjesztési infrastruktúrája (az ISO-k, az Omarchy csomagok, az Arch tükör) a Cloudflare CDN-jén fut, annak DDoS-védelme mögött, ami elérhetően tartja. Minden alá van írva, lásd az [aláírókulcsokat](#signing-keys).

## Egy már használt gép továbbadása

Ha másnak adod át a gépedet, nem kell újratelepítened. Futtasd az Omarchy menüben a _Eltávolítás > Gyári visszaállítás_ lehetőséget, írd be a `reset` szót a megerősítéshez, add meg a meghajtótitkosítási jelszavadat, ha kéri, és indítsd újra.

Ez töröl minden felhasználói fiókot és mindent a `/home` alatt, kidob minden csomagot és rendszermódosítást, amelyet a telepítés óta tettél, és törli a gép identitását: hálózati kapcsolatokat, host kulcsokat és mindent. Ami visszajön, az az első indításkor megjelenő beállítóvarázsló, készen arra, hogy új tulajdonosa megadja a saját nevét és egy jelszót, amely feloldja a meghajtót is, ha titkosított.

Három dolgot tudj meg előtte:

- Úgy működik, hogy visszaállítja a telepítő által készített alap [pillanatképet](48-system-snapshots.md), így csak az Omarchy ISO-ról telepített gépeken elérhető.
- A gyári visszaállítás nem biztonságos törlés. Titkosítatlan meghajtón törli a fájljaidat, titkosítottan pedig megváltoztatja a jelszót anélkül, hogy újra titkosítaná, ami ott volt. Ha az adatok érzékenyek voltak, használd a meghajtó gyártójának biztonságos törlési eljárását, mielőtt újratelepíted és átadod a gépet.
- Ha bekapcsoltad a Secure Bootot, a visszaállítás előtt [kapcsold ki](#turn-off-secure-boot). Egy Secure Boot miatt systemd-bootra állított gép visszakerül az eredeti bootloaderére, így következő tulajdonosa a nulláról állítja be a Secure Bootot.

## Aláírókulcsok

Minden Omarchy ISO és csomag alá van írva, így ellenőrizheted, hogy amit letöltöttél, az az, amit az Omarchy közzétett. Az összes ISO-aláírás és Omarchy tárolócsomag nyilvános kulcsa a `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ellenőrzés az openpgp.org oldalon](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Az `omarchy/omarchy-keyring` csomag is tartalmazza, és ezen keresztül jut el hozzád bármilyen jövőbeli kulcscsere.

Bármely ISO-kiadás aláírását megtalálod, ha `.sig` kiterjesztést adsz az URL-jéhez, például `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vagy `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. A kínai kiadás ISO-i helyette `omarchy-cn` előtaggal kezdődnek, például `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

A Secure Boot ráveszi a számítógépedet, hogy ellenőrizze, a bootloader (az Omarchy indítását végző kis program) és a kernel alá van-e írva, mielőtt elindítja őket, így semmi manipulált nem töltődhet be indításkor. A mindennapi használathoz nincs rá szükséged, de néhány játéknak igen, például a [Fortnite](23-gaming.md#fortnite) játéknak.

A legtöbb Intel és AMD PC-n működik, valamint UEFI ARM64 gépeken TPM 2.0-val, ARM SMMU-val és az aláírt ARM64 kernellel (`linux-omarchy-efi-signed`, például támogatott Snapdragon laptopokon). Nem elérhető Mac gépeken, Raspberry Pi-n, Steam Decken, vagy TPM 2.0 vagy UEFI Secure Boot kulcskezelés nélküli ARM gépeken.

A beállítás legegyszerűbb módja az Omarchy menüben (`Super + Space`) a _Beállítás > Biztonság > Secure Boot_, amely végigvezet a beállításon, és minden újraindítás után újra megnyílik. Ha ez a menüpont nincs ott, a Secure Boot nem elérhető ezen a telepítésen. Az alábbi lépések ugyanezt teszik kézzel. MSI alaplapokon ellenőrizd a firmware előbeállítást is a [A Secure Boot bekapcsolása](#turn-on-secure-boot) 4. lépésében.

Több lépés az UEFI-beállításokban történik, azon a firmware-beállító képernyőn, amelyet régen BIOS-nak hívtak. A `systemctl reboot --firmware-setup` egyenesen oda indít újra.

### Mielőtt elkezded

Tudd, miről mondasz le:

- A hibernálás nem működik, amíg a Secure Boot be van kapcsolva.
- Néhány régebbi pillanatkép nem állítható vissza.

Ezután ellenőrizd mindegyiket:

- **Windows BitLockerrel?** [Függeszd fel a BitLockert](#windows-and-bitlocker), mielőtt bármit megváltoztatnál az UEFI-beállításaidban.
- **Naprakész?** Futtasd az `omarchy update` parancsot, és indíts újra, ha kéri.
- **A TPM 2.0 és az IOMMU be van kapcsolva?** Az UEFI-beállításaidban kapcsold be a **TPM 2.0**-t, a számítógépedben lévő biztonsági chipet (gyakran Intel PTT vagy AMD fTPM néven), és az **IOMMU**-t, amely elkeríti, mit érhetnek el az eszközök a memóriában (Intel VT-d vagy AMD-Vi).
- **Tudod törölni a Secure Boot kulcsokat?** Az UEFI-beállításaidnak engedniük kell. Néhány laptop, például sok Razer Blade, nem engedi, és még nem tudja használni a Secure Bootot.
- **Még mindig Limine-t használsz MBR lemezzel?** Mielőtt az Omarchy át tudna váltani systemd-bootra a Secure Boothoz, az EFI rendszerpartíciódnak otthont adó lemeznek GPT-t kell használnia. A váltás megáll, mielőtt módosításokat végezne, ha MBR-t (`dos`) talál.
- **Melyik bootloader?** Futtasd az `omarchy boot backend` parancsot. Ha `limine`-t mond, a menüt kell használnod az alábbi lépések helyett, mert először systemd-bootra, a Secure Boothoz szükséges bootloaderre állítja át a számítógépedet. Ez két újraindítást igényel, és nem vonható vissza. Az átállás törli a régebbi pillanatképeidet, és a Windows lekerülhet a boot menüből, ezért kezdés előtt győződj meg róla, hogy a számítógéped saját boot menüje el tudja indítani a Windowst.

### A Secure Boot bekapcsolása

1. Ellenőrizd, készen áll-e a számítógéped.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ha semmit sem ír ki, készen állsz. Ha problémát jelez, javítsd ki (lásd a [Hibaelhárítást](#troubleshooting)), és futtasd újra az ellenőrzést.

2. Ha már beállítottad az Omarchy Secure Bootot és megtartottad a kulcsait, vagy `sbctl`-lel kezeled a kulcsaidat, ugorj a 3. lépésre. Ha más egyéni Secure Boot kulcsokra támaszkodsz, állj meg itt, és egyeztess azzal, aki azokat a kulcsokat kezeli. Megváltoztatásuk megakadályozhatja egy másik operációs rendszer indítását. Egyébként indíts újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, és kövesd az alábbi, a firmware-edre vonatkozó lépéseket a Setup Mode-ba lépéshez. Mentsd el a végső módosításaidat, és indítsd el az Omarchyt.

3. Vissza az Omarchyban regisztráld a Secure Boot kulcsokat:

   ```bash
   sudo omarchy boot secure enable
   ```

   A Snapdragon X2 HP OmniBook Ultra 14 esetében indíts újra egyenesen az UEFI-beállításokba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** lehetőséget **Enabled** értékre, mielőtt elindítod az Omarchyt. Az első indításkor közvetlenül a **Clear All Secure Boot Keys** után a HP firmware egyszer törölheti az újonnan regisztrált kulcsokat (még közvetlen UEFI-belépés esetén is); ha az UEFI továbbra is **Platform Key: Not Enrolled** értéket mutat, lépj ki mentés nélkül, regisztrálj még egyszer, majd engedélyezd a **Secure Boot** lehetőséget az UEFI-ben. Más modelleken indíts újra normálisan.

4. A legtöbb számítógép ezután magától bekapcsolja a Secure Bootot. Ha a tiéd nem, kapcsold be az UEFI-beállításaidban. ASUS alaplapokon állítsd az **OS Type** lehetőséget **Windows UEFI Mode** értékre is.

   MSI alaplapokon, ha az UEFI-beállításaidban van **Secure Boot Preset** lehetőség, győződj meg róla, hogy **Maximum Security** értékre van állítva, még akkor is, ha a Secure Boot automatikusan bekapcsolt. Ezt tedd meg a BitLocker folytatása előtt, ha felfüggesztetted. A **Hardware/OS Compatibility** előbeállítás engedélyezhet olyan boot összetevőket, amelyek elbuknak az aláírás-ellenőrzéseken.

5. Ellenőrizd, hogy működik. Minden sornak `PASS` értéket kell mondania:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ha felfüggesztetted a BitLockert, indítsd el a Windowst, és [kapcsold vissza](#windows-and-bitlocker).

### A Secure Boot kulcsok törlése

A firmware-edre vonatkozó lépésekkel lépj Setup Mode-ba. Más márkáknál válaszd azt a lehetőséget, amely törli az **összes** Secure Boot kulcsot. A **Restore Factory Keys** lehetőséget csak akkor válaszd, ha azok a lépések azt írják. Kerüld a **Reset All Keys** és a **Reset BIOS Defaults** lehetőségeket. A menünevek modellekenként eltérnek, ezért nézd meg a számítógéped kézikönyvét, ha nem találod a lehetőséget.

| Márka | Hol találod |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: engedélyezd a **Custom Mode** lehetőséget, majd a **Delete All Keys** lehetőséget. Hagyd bekapcsolva a Custom Mode-ot. InsydeH2O _Security_ menüvel rendelkező modelleken (például az XPS 13 DX13260), állítsd a **Secure Boot** lehetőséget **Enabled**, a **Select Secure Mode** lehetőséget **Audit Mode** értékre, majd az _Expert Key Management_ alatt engedélyezd a **Custom Mode** lehetőséget, és állítsd a **Delete all Keys** lehetőséget **YES** értékre; fogadd el az újraindításkor megjelenő megerősítő kódot. Lásd a [Hibaelhárítást](#troubleshooting). Ha ezután egy grafikus kártyával rendelkező asztali gépen indításkor fekete marad a képernyő, dugd a monitort inkább az alaplapba. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Néhány modellen a **Reset to Setup Mode** nem törli mindet. |
| **ASUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** lehetőséget **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: állítsd a **Secure Boot Mode** lehetőséget **Custom** értékre, kapcsold ki a **Provision Factory Default Keys** lehetőséget, majd _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: állítsd a **Secure Boot Mode** lehetőséget **Custom** értékre, majd _Key Management > Reset to Setup Mode_. Válaszolj nemmel, ha felajánlja a **Reset without saving** lehetőséget. |
| **ASRock** | _Security > Secure Boot_: állítsd a **Secure Boot Mode** lehetőséget **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (vagy OmniBookon a _Boot Options_): **Clear All Secure Boot Keys**, majd erősítsd meg újraindításkor. |
| **Framework** | _Security > Secure Boot > PK Options_: töröld csak a **Platform Key (PK)** kulcsot. A PK törlése közben hagyd a **Enforce Secure Boot** lehetőséget úgy, ahogy van. Kerüld az **Erase all Secure Boot Settings** lehetőséget, amely elrejtheti a Secure Boot állapotát a Linux elől az érintett firmware-en. Ha már törölted a kulcsokat, kapcsold ki az **Enforce Secure Boot** lehetőséget, válaszd a **Restore Secure Boot to Factory Settings** lehetőséget, majd ments és indítsd el egyszer az Omarchyt. Térj vissza a firmware-be a PK törléséhez, és hagyd kikapcsolva az **Enforce Secure Boot** lehetőséget, amíg az Omarchy regisztrálja a kulcsait. A regisztrálás és újraindítás után kapcsold vissza az **Enforce Secure Boot** lehetőséget az UEFI-ben, ha a Secure Boot kikapcsolva marad. |

### Windows and BitLocker

A BitLocker a Windows lemeztitkosítása, és kérheti a helyreállítási kulcsát, amikor a boot beállítás megváltozik. Így ha a Windowst is használod BitLockerrel, függeszd fel, amíg beállítod a Secure Bootot. (Itt a felfüggesztés elegendő. Az Omarchy Windows mellé telepítése más: ahhoz a BitLockert [teljesen ki kell kapcsolni](04-dual-boot-install.md#bitlocker).)

Először mentsd el a 48 számjegyű helyreállítási kulcsodat valahova, ne erre a számítógépre. Ezután, mielőtt bármilyen UEFI-beállítást megváltoztatnál, nyiss meg egy terminált rendszergazdaként Windowsban, és futtasd:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Amikor készen állsz a BitLocker visszakapcsolására, indítsd el a Windowst a számítógéped saját boot menüjéből, és futtasd ezt egy rendszergazdai terminálban.

```powershell
manage-bde -protectors -enable C:
```

### A Secure Boot kikapcsolása

1. Ha a Windowst BitLockerrel használod, először [függeszd fel](#windows-and-bitlocker).
2. Indíts újra az UEFI-beállításaidba a `systemctl reboot --firmware-setup` paranccsal, és állítsd a **Secure Boot** lehetőséget **Disabled** értékre.
3. Vissza az Omarchyban futtasd:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ha felfüggesztetted a BitLockert, indítsd el a Windowst, és [kapcsold vissza](#windows-and-bitlocker).

### Hibaelhárítás

| Probléma | Javítás |
|---|---|
| Az ellenőrzés DKMS modulokat említ | A DKMS modulok olyan driverek, amelyeket a számítógéped maga épített, és a Secure Boot nem tudja betölteni őket. Távolítsd el az általa megnevezett `-dkms` csomagot és a megmaradt mappáját a `/var/lib/dkms` alatt, vagy cseréld le az Omarchy aláírt változatára, például az `nvidia-open-dkms` helyett a `linux-omarchy-nvidia-open` csomagra. Xbox kontrollerekhez futtasd az `omarchy install gaming xbox-controllers` parancsot. Az aláírt driverekhez a `linux-omarchy` kernelt kell használnod egyetlen kernelként, és nem szabad visszatartanod a frissítésektől. |
| Hiányzik a TPM 2.0 | Kapcsold be a **TPM 2.0** lehetőséget (Intel PTT vagy AMD fTPM) az UEFI-beállításaidban. Ha van PCR bank beállítás, válaszd a **SHA-256** lehetőséget. |
| Az IOMMU nem elérhető | Kapcsold be az **Intel VT-d** vagy az **AMD-Vi** lehetőséget az UEFI-beállításaidban. |
| `iommu.passthrough=0 missing or overridden` | Futtasd a `sudo omarchy boot rebuild` parancsot, és indíts újra. |
| `immutable` kulcshiba a regisztrálás során | Egy meglévő firmware-kulcs blokkolhatja a regisztrációt. Ha új kulcsokkal állítod be, kövesd a [firmware-edre vonatkozó utasításokat](#clearing-secure-boot-keys) a Setup Mode-ba lépéshez. |
| A beállítás folyamatosan kéri a kulcsok törlését, vagy az UEFI csak **Audit Mode** lehetőséget kínál | Érintett Dell firmware-en töröld az összes Secure Boot kulcsot, és válaszd az **Audit Mode** lehetőséget az UEFI-ben. Az XPS 13 DX13260 InsydeH2O firmware-en (_Security_ lap), állítsd a **Secure Boot** lehetőséget **Enabled**, a **Select Secure Mode** lehetőséget **Audit Mode** értékre, majd az _Expert Key Management_ alatt állítsd a **Custom Mode** lehetőséget **Enabled**, a **Delete all Keys** lehetőséget **YES** értékre, és fogadd el az újraindításkor megjelenő megerősítő kódot. A Secure Boot kikényszerítése kikapcsolva marad, amíg a firmware Audit Mode-ban van. Indítsd el az Omarchyt, és nyisd meg a _Beállítás > Biztonság > Secure Boot_ lehetőséget. Válaszd a **Re-enroll Secure Boot keys** lehetőséget, ha felajánlja, majd erősítsd meg az **Enable Secure Boot now?** kérdést, és kövesd a varázsló újraindítási utasításait. |
| `SecureBoot=0` újraindítás után | Kapcsold be a **Secure Boot** lehetőséget az UEFI-beállításaidban. ASUS alaplapokon állítsd az **OS Type** lehetőséget **Windows UEFI Mode** értékre is. |
| `extra signature` hiba | Egy másik eszköz, például a `sbctl sign`, újra aláírta az Omarchy boot fájljait. Futtasd a `sudo omarchy boot secure status` parancsot, és használd a `sudo sbctl remove-file <path>` parancsot minden, az `sbctl tracking` sorban felsorolt útvonalhoz. Ha a hiba a kernelt nevezi meg, telepítsd újra a `sudo pacman -S linux-omarchy` paranccsal. Ha a loadert nevezi meg, futtasd a `sudo pacman -S systemd-boot-omarchy-signed` parancsot. Ezután futtasd a `sudo omarchy boot rebuild` parancsot. Ne használd a `sbctl sign` parancsot az Omarchy fájljain. |
| A gyári visszaállítás vagy a pillanatkép-visszaállítás nem hajlandó futni | Először [kapcsold ki a Secure Bootot](#turn-off-secure-boot). |
