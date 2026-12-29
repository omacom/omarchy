# Biztonság

Az Omarchy rendkívül komolyan veszi a biztonságot. Ennek olyan operációs rendszernek kell lennie, amelyet _Valódi Munkára_ használhat a _Valódi Világban_, ahol egy laptop elvesztése nem vezethet biztonsági vészhelyzethez. Alapból, anélkül, hogy bármit be kellene állítania:

- **A jelenlegi Omarchy ISO titkosítja a rendszert és a fájlokat.** A LUKS-t, a szabványos Linux-lemeztitkosítást használja. A lemezjelszó megvédi a fájlokat, ha a számítógép elveszik vagy ellopják. A régebbi telepítések titkosítás nélkül készülhettek.
- **A tűzfal be van kapcsolva.** Minden bejövő forgalom le van tiltva, kivéve azt a keveset, amire egy otthoni hálózatnak szüksége van. Lásd [a tűzfalat](#the-firewall).
- **A biztonsági javítások gyorsan megérkeznek.** Az Arch, az a disztribúció, amelyre az Omarchy épül, gördülő disztribúció, így bármely sebezhetőség javítása elérhető, amint becsomagolták. Futtassa az `omarchy update` parancsot, és már meg is kapta.
- **A szoftverei rövid forráslistáról származnak.** Lásd: [honnan származik a szoftvere](#where-your-software-comes-from).

A fejezet többi része arról szól, mit változtathat meg: a jelszavait, azt, mikor kéri őket a gép, hogyan adhat tovább egy gépet, és a Secure Bootot. Az ujjlenyomatos és FIDO2-es bejelentkezésről lásd a [hardveres hitelesítést](38-hardware-authentication.md).

## A jelszavak megváltoztatása

Egy titkosított telepítésnek két jelszava van: az egyik feloldja a meghajtót rendszerindításkor, a másik a bejelentkezéshez és a `sudo` használatához kell. A beállítás során a kettő ugyanaz lesz, és az Omarchy menüben (`Super + Space`) található _Frissítés > Jelszó_ menüpont mindkettőt együtt változtatja meg, így továbbra is ugyanazok maradnak. Először a jelenlegi meghajtójelszót kéri, majd az újat, megváltoztatja a meghajtóét, majd ahhoz igazítja a bejelentkezési jelszavát.

- Meghajtótitkosítás nélküli gépen csak a bejelentkezési jelszót változtatja meg.
- Ha egy változtatás megszakad, futtassa újra a _Frissítés > Jelszó_ menüpontot. Azt a jelszót kéri, amely most feloldja a meghajtót, befejezi a változtatást, és arra állítja a bejelentkezési jelszavát.
- Egy másik titkosított meghajtó jelszavának megváltoztatásához futtassa az `omarchy drive password` parancsot egy terminálban.

## Jelszó nélküli sudo

Néha azt szeretné, hogy a `sudo` ne kérdezzen többet, leggyakrabban akkor, amikor egy AI-ügynök hosszú, rendszerszintű munkát végez Ön helyett. Ezt a _Beállítás > Biztonság > Jelszó nélküli sudo_ menüpont kapcsolja be, és bekapcsolva is marad, újraindítások után is, amíg ki nem kapcsolja. Egy figyelmeztető ikon, a legtöbb témában piros, végig ott ül a felső sávban a többi jelző mellett. Kattintson rá, vagy futtassa újra a parancsot a jelszó nélküli sudo kikapcsolásához. Terminálból ez az `omarchy security passwordless sudo`.

Ha a parancs hitelesítési vagy takarítási hibát jelent, oldja meg azt, mielőtt újra próbálkozna: a hiba nem jelenti azt, hogy a jelszó nélküli sudo ki van kapcsolva.

Legyen tisztában ezzel: amíg be van kapcsolva, bármi, ami az Ön felhasználójaként fut, bármit megtehet rootként, kérdezés nélkül. Pontosan ez a lényege, és pontosan ez a kockázata is.

## Lemezzárolás

Egy TPM 2.0 biztonsági chippel rendelkező számítógépen a _Beállítás > Biztonság > Lemezzárolás_ menüpont a titkosított lemezt ehhez a számítógéphez köti. Indításkor továbbra is ugyanazt a lemezjelszót írja be, de az csak a chippel együtt működik, így aki kiveszi a lemezt, vagy lemásolja azt, nem nyithatja meg pusztán a jelszóval. Egy új telepítés általában magától bekapcsolja ezt, ha a számítógép támogatja, de kikapcsolva hagyja egy olyan titkosított lemezen, amelyet Ön készített elő.

A bekapcsoláskor helyreállítási kulcsot kap, hacsak a lemeznek még nincs ilyenje. Mentse el a jelszókezelőjébe: ez nyitja meg a lemezt, ha a chipet valaha visszaállítják vagy kicserélik. A kikapcsoláshoz válassza újra a Lemezzárolás menüpontot; ezt meg kell tennie, mielőtt a lemezt másik számítógépbe helyezi, vagy kicseréli az alaplapot. Terminálban az `omarchy security tpm` ugyanezt teszi.

## Jelszó nélküli bejelentkezés

Egyes gépeknek úgy kell elindulniuk, hogy senki nincs ott a lemezjelszó beírására: egy távoli gépnek, egy otthoni szervernek, vagy egy olyan gépnek, amelyet egy ügynökre bízott. A _Beállítás > Biztonság > Jelszó nélküli bejelentkezés_ menüpont egy, a lemezt feloldó kulcsot helyez a rendszerindító lemezképbe, így a gép egyenesen az asztalra indul. Az alvásból való felébredéskor sem kér többé jelszót. Bekapcsolva marad, egy figyelmeztető ikonnal a felső sávban, amíg rá nem kattint arra az ikonra, vagy újra nem futtatja a kikapcsoláshoz, ami eltávolítja a kulcsot a lemezről.

Amíg be van kapcsolva, a titkosítás már nem védi a gépet attól, aki elveszi: a kulcs vele együtt utazik. Csak addig kapcsolja be, amíg szüksége van rá. (Az ilyen gépek felügyelet nélküli telepítéséről lásd a [felügyelet nélküli telepítéseket](06-unattended-installs.md).)

## SSH-kulcsok

Minden TPM-mel, a 2016 óta a legtöbb laptopba beépített biztonsági chippel rendelkező számítógépnek lehet saját SSH-kulcsa, amely ahhoz a chiphez van kötve. Soha semmilyen titkot nem kell másolni a számítógépei között, és egy laptop elvesztése egyetlen kulcs eltávolítását jelenti. Futtassa az `omarchy security ssh key` parancsot ennek a számítógépnek a nyilvános kulcsa megtekintéséhez. Első alkalommal létrehoz egyet.

A kulcs jelmondat vagy kérdés nélkül működik, és a fájlja bármely más gépen használhatatlan, így nem másolható le és használható máshol. Egy Ön felhasználójaként futó program ezen a számítógépen továbbra is használhatja, amíg fut. A TPM-kulcsok ECDSA kulcsok, nem Ed25519, amit a GitHub és az OpenSSH is elfogad.

Egy TPM nélküli számítógép, például egy Apple Silicon Mac, nem kap kulcsot az Omarchytól. Hozza a sajátját, jelmondattal.

A kulcs számítógépei közötti használatához jelentkezzen be a `gh auth login` paranccsal, hogy megjelenjen a Közzététel és a Visszavonás az SSH menüben.

1. Válassza a _Beállítás > Biztonság > SSH > Kulcs közzététele a GitHubon_ menüpontot minden számítógépen, vagy futtassa az `omarchy security ssh publish` parancsot. Létrehozza a kulcsot, ha még nincs, kimásolja, és megnyitja a GitHub oldalát a hozzáadásához. Nevezze el a számítógép nevével, hogy meg tudja különböztetni őket. Ez teszi lehetővé azt is, hogy SSH-n keresztül `git push` műveletet végezzen.
2. Egy olyan számítógépen, amelyre be szeretne jelentkezni, válassza a _Beállítás > Biztonság > SSH > Bejelentkezések engedélyezése_ menüpontot, és válassza a kulcsok GitHubról való lekérését.
3. Amikor számítógépet ad hozzá vagy von vissza, válassza a _Beállítás > Biztonság > SSH > Kulcsok szinkronizálása a GitHubról_ menüpontot (vagy futtassa az `omarchy security ssh sync` parancsot) azokon, amelyekre bejelentkezik. Hozzáadja az azóta közzétett kulcsokat, és eltávolítja azokat, amelyeket törölt a GitHubról. A kézzel hozzáadott kulcsokat békén hagyja. Minden fiók a GitHub-fiókazonosítójához van rögzítve, így ha valaki más valaha átveszi a felhasználónevét, a szinkronizálás visszautasítja, ahelyett hogy beengedné a kulcsait. Saját fiókja átnevezése után szinkronizálja az új nevet.

Egy számítógép visszavonásához, vagy egy elveszett számítógép kizárásához válassza a _Beállítás > Biztonság > SSH > Kulcs visszavonása a GitHubon_ menüpontot (vagy futtassa az `omarchy security ssh revoke` parancsot). Megnyitja a GitHub kulcsait tartalmazó oldalát, és megmutatja ennek a számítógépnek az ujjlenyomatát, hogy a megfelelőt törölhesse, majd szinkronizáljon a 3. lépésben leírtak szerint. Ha törli az utolsó kulcsot a GitHub-fiókján, a szinkronizálás visszautasítja, ahelyett hogy kizárná Önt, ezért kézzel távolítsa el annak `github:` sorát a `~/.ssh/authorized_keys` fájlból.

Ha egy szinkronizált fiók minden kulcsa már rendelkezik helyi SSH-korlátozásokkal, a szinkronizálás rögzíti a GitHub-fiókazonosítóját egy `# omarchy-ssh-sync` megjegyzésben a `~/.ssh/authorized_keys` fájlban. Távolítsa el azt a megjegyzést a szinkronizálás leállításához, miközben megtartja a korlátozott kulcsait.

A GitHub eltávolítja azokat a kulcsokat, amelyeket egy éve nem használtak vele. Egy olyan számítógép, amely csak a többi számítógépére jelentkezik be, így fog leesni, és a következő szinkronizálás eltávolítja a hozzáférését.

## SSH-ügynök

Egy TPM-mel rendelkező számítógépen az Omarchy alapból futtat egy SSH-ügynököt: a TPM-ügynököt, amely ennek a számítógépnek a kulcsát tartja. A `ssh-add` paranccsal hozzáadott további kulcsok mögötte az OpenSSH saját ügynökéhez kerülnek, így egyetlen ügynök szolgálja ki mindkettőt, és bejelentkezésenként egyszer írja be egy kulcs jelmondatát.

Ha korábban beállította a régebbi gcr ügynököt, az Omarchy békén hagyta. Válassza a _Beállítás > Biztonság > SSH > Váltás TPM-re_ menüpontot az átálláshoz, majd jelentkezzen ki és újra be. Létrehozza ennek a számítógépnek a kulcsát, és ha a `~/.ssh/config` az ssh-t a gcr-hez küldi, azt a sort a TPM-ügynökre irányítja, és a régi fájlt `~/.ssh/config.bak` néven megtartja. Futtassa az `ssh-add path/to/private-key` parancsot minden bejelentkezés után egy olyan kulcs feloldásához, amelyet a gcr korábban a kulcstartójából oldott fel.

Ha az 1Password alkalmazást használja SSH-hoz, annak `IdentityAgent` sora a `~/.ssh/config` fájlban az ssh-t ennek a számítógépnek a kulcsa mellett küldi el, és az `omarchy security ssh key` ezt jelzi. Távolítsa el azt a sort a TPM-kulcs használatához, vagy tartsa meg mindkettőt: a `~/.config/systemd/user/ssh-tpm-agent.service.d/10-omarchy.conf` megmutatja, hogyan engedheti meg a TPM-ügynöknek, hogy az 1Password kulcsait is elérje.

## A tűzfal

A tűzfal alapból be van kapcsolva, és minden bejövő forgalmat blokkol, néhány kivétellel:

| Beengedve | Miért |
| --- | --- |
| 53317-es port | [LocalSend](https://localsend.org/) fájlmegosztás |
| Multicast DNS (5353-as port) | Lehetővé teszi, hogy a nyomtatók és más eszközök a hálózatán megtalálják egymást. Ott a számítógépe nevét is bejelenti. |
| Ping, DHCP és UPnP felderítés | Az UFW szabványos engedélyei, beleértve a cím lekérését a routertől |
| DNS-lekérdezések Docker-konténerekből | Csak a Docker bridge címén (172.17.0.1), a számítógép saját feloldójánál fogadja el, a Docker által a konténereinek adott privát címtartományokból |

Két további dolog is le van zárva, amelyekről azt várná, hogy nyitva vannak:

- **Az SSH ki van kapcsolva**, amíg be nem kapcsolja a _Beállítás > Biztonság > SSH > Bejelentkezések engedélyezése_ menüponttal, amely engedélyezi az SSH-kulcsát, kikapcsolja a jelszavas bejelentkezéseket, és csak ezután nyitja meg a 22-es portot (a nyers erővel történő próbálkozások ellen korlátozott sebességgel). Ugyanebben a menüben a _Bejelentkezések leállítása_ menüpont újra kikapcsolja.
- **A Docker nem nyithat véletlenül portokat a világ felé.** Az Omarchy a [ufw-docker](https://github.com/chaifeng/ufw-docker) beállítást használja, hogy a konténerei ne legyenek kitéve.

## Honnan származik a szoftvere

Alapból az Omarchy csak az Arch saját core/extra/multilib tárolóiból (ARM gépeken az Arch Linux ARM tárolóiból) és a saját Omarchy Package Repository tárolójából származó csomagokra támaszkodik. Telepíthet szoftvert az AUR-ból, de az alaptelepítés nem teszi. Csak néhány opcionális telepítés, például a harmadik féltől származó böngészők, húz az AUR-ból.

Az Omarchy terjesztési infrastruktúrája (az ISO-k, az Omarchy-csomagok, az Arch tükör) a Cloudflare CDN-jén van hosztolva, annak DDoS-védelme mögött, ami elérhetően tartja. Minden alá van írva, lásd az [aláíró kulcsokat](#signing-keys).

## Egy már használt gép továbbadása

Ha a gépét valaki másnak adja át, nem kell újratelepítenie. Futtassa az Omarchy menüben az _Eltávolítás > Gyári visszaállítás_ menüpontot, írja be a `reset` szót a megerősítéshez, adja meg a meghajtótitkosítási jelszavát, ha kéri, és indítsa újra.

Ez töröl minden felhasználói fiókot és mindent a `/home` könyvtárban, eldob minden csomagot és rendszerváltoztatást, amelyet a telepítés óta végzett, és törli a gép identitását: a hálózati kapcsolatokat, a gazdagépkulcsokat és mindent. Ami visszajön, az az első indításkor megjelenő beállítóvarázsló, készen arra, hogy új tulajdonosa megadja a saját nevét és egy jelszót, amely a meghajtót is feloldja, ha az titkosított.

Három dolgot tudnia kell előtte:

- Úgy működik, hogy visszaállítja a telepítő által készített alap [pillanatképet](48-system-snapshots.md), így csak az Omarchy ISO-ról telepített gépeken érhető el.
- A gyári visszaállítás nem biztonságos törlés. Titkosítatlan meghajtón törli a fájlokat, titkosított meghajtón pedig megváltoztatja a jelszót anélkül, hogy újratitkosítaná, ami ott volt. Ha az adatok érzékenyek voltak, használja a meghajtó gyártójának biztonságos törlési eljárását, mielőtt újratelepíti és átadja a gépet.
- Ha bekapcsolta a Secure Bootot, a visszaállítás előtt [kapcsolja ki](#turn-off-secure-boot). Egy olyan gép, amelyet a Secure Boot miatt systemd-bootra helyeztek át, visszatér az eredeti rendszerbetöltőjéhez, így következő tulajdonosa az elejétől állítja be a Secure Bootot.

## Aláíró kulcsok

Minden Omarchy ISO és csomag alá van írva, így ellenőrizheti, hogy amit letöltött, az az, amit az Omarchy közzétett. Az összes ISO-aláírás és Omarchy tárolócsomag nyilvános kulcsa a `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ellenőrizze az openpgp.org oldalon](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Az `omarchy/omarchy-keyring` csomag is tartalmazza, és ezen keresztül jut el Önhöz minden jövőbeli kulcsváltozás.

Bármely ISO-kiadás aláírását megtalálja, ha hozzáadja a `.sig` kiterjesztést az URL-jéhez, például `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig`, `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig` vagy `https://iso.omarchy.org/omarchy-x.x.x-snapdragon.iso.sig`. A kínai kiadás ISO-i ehelyett `omarchy-cn` előtaggal kezdődnek, például `https://iso.omarchy.cn/omarchy-cn-x.x.x-x86.iso.sig`.

## Secure Boot

A Secure Boot arra készteti a számítógépet, hogy indulás előtt ellenőrizze, a rendszerbetöltő (az Omarchyt elindító kis program) és a kernel alá van-e írva, így semmi manipulált nem töltődhet be rendszerindításkor. A mindennapi használathoz nincs rá szüksége, de egyes játékoknak igen, például a [Fortnite](23-gaming.md#fortnite) játéknak.

A legtöbb Intel és AMD PC-n működik, valamint TPM 2.0-val, ARM SMMU-val és az aláírt ARM64 kernellel (`linux-omarchy-efi-signed`, például a támogatott Snapdragon laptopokon) rendelkező UEFI ARM64 gépeken. Nem érhető el Mac gépeken, Raspberry Pi-n, Steam Decken, valamint TPM 2.0 vagy UEFI Secure Boot kulcskezelés nélküli ARM gépeken.

Beállításának legegyszerűbb módja az Omarchy menüben (`Super + Space`) található _Beállítás > Biztonság > Secure Boot_ menüpont, amely végigvezeti a beállításon, és minden újraindítás után újra megnyílik. Ha az a menüpont nincs ott, a Secure Boot nem érhető el ezen a telepítésen. Az alábbi lépések ugyanazt teszik kézzel. MSI alaplapokon ellenőrizze a firmware-előbeállítást is a [A Secure Boot bekapcsolása](#turn-on-secure-boot) 4. lépésében.

Több lépés az UEFI-beállításokban történik, azon a firmware-beállító képernyőn, amelyet korábban BIOS-nak hívtak. A `systemctl reboot --firmware-setup` közvetlenül oda indít újra.

### Mielőtt elkezdené

Tudja, miről mond le:

- A hibernálás nem működik, amíg a Secure Boot be van kapcsolva.
- Egyes régebbi pillanatképek nem állíthatók vissza.

Ezután ellenőrizze ezeket:

- **Windows BitLockerrel?** [Függessze fel a BitLockert](#windows-and-bitlocker), mielőtt bármit megváltoztat az UEFI-beállításokban.
- **Naprakész?** Futtassa az `omarchy update` parancsot, és indítson újra, ha kéri.
- **TPM 2.0 és IOMMU be van kapcsolva?** Az UEFI-beállításokban kapcsolja be a **TPM 2.0**-t, a számítógépében lévő biztonsági chipet (gyakran Intel PTT vagy AMD fTPM néven), és az **IOMMU**-t, amely elkeríti, mit érhetnek el az eszközök a memóriában (Intel VT-d vagy AMD-Vi).
- **Törölheti a Secure Boot kulcsokat?** Az UEFI-beállításoknak lehetővé kell tenniük. Egyes laptopok, például sok Razer Blade, nem teszik lehetővé, és még nem használhatják a Secure Bootot.
- **Még mindig Limine-t használ MBR-lemezzel?** Mielőtt az Omarchy átválthatna systemd-bootra a Secure Boothoz, az EFI rendszerpartíciót tartalmazó lemeznek GPT-t kell használnia. A váltás leáll, mielőtt változtatásokat végezne, ha MBR-t (`dos`) talál.
- **Melyik rendszerbetöltő?** Futtassa az `omarchy boot backend` parancsot. Ha `limine` értéket ad, a menüt kell használnia az alábbi lépések helyett, mert először áthelyezi a számítógépet a systemd-bootra, arra a rendszerbetöltőre, amelyre a Secure Bootnak szüksége van. Ez két újraindítást igényel, és nem vonható vissza. Az áthelyezés törli a régebbi pillanatképeket, és a Windows lekerülhet a rendszerindító menüről, ezért kezdés előtt győződjön meg arról, hogy a számítógép saját rendszerindító menüje el tudja indítani a Windowst.

### A Secure Boot bekapcsolása

1. Ellenőrizze, készen áll-e a számítógépe.

   ```bash
   sudo omarchy boot secure --check
   ```

   Ha nem ír ki semmit, készen áll. Ha problémát jelent, javítsa ki (lásd a [Hibaelhárítást](#troubleshooting)), és futtassa újra az ellenőrzést.

2. Ha már beállította az Omarchy Secure Bootot és megtartotta a kulcsait, vagy a `sbctl` segítségével kezeli a kulcsait, ugorjon a 3. lépésre. Ha más egyedi Secure Boot kulcsokra támaszkodik, álljon meg itt, és egyeztessen azzal, aki azokat a kulcsokat kezeli. Törlésük megakadályozhatja egy másik operációs rendszer indulását. Egyébként indítson újra az UEFI-beállításokba a `systemctl reboot --firmware-setup` paranccsal, törölje az összes Secure Boot kulcsot az alábbi táblázat szerint, majd mentse és lépjen ki.

3. Visszatérve az Omarchyba, vegye fel a Secure Boot kulcsokat:

   ```bash
   sudo omarchy boot secure enable
   ```

   A Snapdragon X2 HP OmniBook Ultra 14 gépen indítson újra egyenesen az UEFI-beállításokba a `systemctl reboot --firmware-setup` paranccsal, és állítsa a **Secure Boot** beállítást **Enabled** értékre az Omarchy indítása előtt. A **Clear All Secure Boot Keys** művelet utáni első indításkor a HP firmware egyszer törölheti az újonnan felvett kulcsokat (akkor is, ha közvetlenül az UEFI-be lép); ha az UEFI továbbra is **Platform Key: Not Enrolled** értéket mutat, lépjen ki mentés nélkül, vegye fel még egyszer, majd engedélyezze a **Secure Boot** beállítást az UEFI-ben. Más modelleken indítson újra normálisan.

4. A legtöbb számítógép ezután magától bekapcsolja a Secure Bootot. Ha az Öné nem, kapcsolja be az UEFI-beállításokban. ASUS alaplapokon állítsa az **OS Type** beállítást is **Windows UEFI Mode** értékre.

   MSI alaplapokon, ha az UEFI-beállításokban van **Secure Boot Preset** opció, győződjön meg arról, hogy **Maximum Security** értékre van állítva, még akkor is, ha a Secure Boot automatikusan bekapcsolt. Ezt tegye meg a BitLocker folytatása előtt, ha felfüggesztette. A **Hardware/OS Compatibility** előbeállítás engedélyezhet olyan rendszerindító összetevőket, amelyek nem felelnek meg az aláírás-ellenőrzéseken.

5. Ellenőrizze, hogy működik-e. Minden sornak `PASS` értéket kell mondania:

   ```bash
   sudo omarchy boot secure status
   ```

6. Ha felfüggesztette a BitLockert, induljon Windowsba, és [kapcsolja vissza](#windows-and-bitlocker).

### A Secure Boot kulcsok törlése

Válassza azt az opciót, amely az **összes** kulcsot törli. Ne válassza a **Restore Factory Keys**, a **Reset All Keys** vagy a **Reset BIOS Defaults** opciót. A menünevek modellenként eltérnek, ezért nézze meg a számítógépe kézikönyvét, ha nem találja.

| Márka | Hol találja |
|---|---|
| **Dell / Alienware** | _Boot Configuration > Secure Boot > Expert Key Management_: engedélyezze a **Custom Mode** módot, majd a **Delete All Keys** opciót. Hagyja bekapcsolva a Custom Mode módot. InsydeH2O _Security_ menüvel rendelkező modelleken (például az XPS 13 DX13260), állítsa a **Secure Boot** beállítást **Enabled** értékre, a **Select Secure Mode** beállítást **Audit Mode** értékre, majd az _Expert Key Management_ alatt engedélyezze a **Custom Mode** módot, és állítsa a **Delete all Keys** beállítást **YES** értékre; fogadja el az újraindításkor megjelenő megerősítő kódot. Lásd a [Hibaelhárítást](#troubleshooting). Ha ezután egy grafikus kártyával rendelkező asztali gépen indításkor fekete marad a képernyő, csatlakoztassa a monitort inkább az alaplaphoz. |
| **Lenovo / ThinkPad** | _Security > Secure Boot_: **Clear All Secure Boot Keys**. Egyes modelleken a **Reset to Setup Mode** nem törli mindet. |
| **ASUS** | _Boot > Secure Boot_: állítsa a **Secure Boot Mode** beállítást **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **MSI** | _Settings > Security > Secure Boot_: állítsa a **Secure Boot Mode** beállítást **Custom** értékre, kapcsolja ki a **Provision Factory Default Keys** beállítást, majd _Key Management > Delete All Secure Boot Variables_. |
| **Gigabyte / AORUS** | _Boot > Secure Boot_: állítsa a **Secure Boot Mode** beállítást **Custom** értékre, majd _Key Management > Reset to Setup Mode_. Válaszoljon nemmel, ha felajánlja a **Reset without saving** opciót. |
| **ASRock** | _Security > Secure Boot_: állítsa a **Secure Boot Mode** beállítást **Custom** értékre, majd _Key Management > Clear Secure Boot Keys_. |
| **HP / OMEN** | _Security > Secure Boot Configuration_ (vagy OmniBookon a _Boot Options_): **Clear All Secure Boot Keys**, majd erősítse meg újraindításkor. |
| **Framework** | _Security > Secure Boot > Erase all Secure Boot Settings_. Hagyja bekapcsolva az **Enforce Secure Boot** beállítást. |

### Windows és BitLocker

A BitLocker a Windows lemeztitkosítása, és kérheti a helyreállítási kulcsát, amikor a rendszerindítási beállítás megváltozik. Ezért ha a Windowst is használja BitLockerrel, függessze fel, amíg beállítja a Secure Bootot. (A felfüggesztés itt elegendő. Az Omarchy Windows mellé telepítése más: ahhoz a BitLockert [teljesen ki kell kapcsolni](04-dual-boot-install.md#bitlocker).)

Először mentse el a 48 számjegyű helyreállítási kulcsát máshová, nem erre a számítógépre. Ezután, mielőtt bármilyen UEFI-beállítást megváltoztatna, nyisson meg egy terminált rendszergazdaként a Windowsban, és futtassa:

```powershell
manage-bde -protectors -disable C: -RebootCount 0
```

Amikor készen áll a BitLocker visszakapcsolására, indítsa el a Windowst a számítógép saját rendszerindító menüjéből, és futtassa ezt egy rendszergazdai terminálban.

```powershell
manage-bde -protectors -enable C:
```

### A Secure Boot kikapcsolása

1. Ha a Windowst BitLockerrel használja, először [függessze fel](#windows-and-bitlocker).
2. Indítson újra az UEFI-beállításokba a `systemctl reboot --firmware-setup` paranccsal, és állítsa a **Secure Boot** beállítást **Disabled** értékre.
3. Visszatérve az Omarchyba, futtassa:

   ```bash
   sudo omarchy boot secure disable
   ```

4. Ha felfüggesztette a BitLockert, induljon Windowsba, és [kapcsolja vissza](#windows-and-bitlocker).

### Hibaelhárítás

| Probléma | Megoldás |
|---|---|
| Az ellenőrzés DKMS modulokat említ | A DKMS modulok olyan illesztőprogramok, amelyeket a számítógépe maga épített, és a Secure Boot nem tudja betölteni azokat. Távolítsa el az általa megnevezett `-dkms` csomagot és annak megmaradt mappáját a `/var/lib/dkms` könyvtárban, vagy cserélje ki az Omarchy aláírt változatára, például az `nvidia-open-dkms` helyett a `linux-omarchy-nvidia-open` csomagra. Xbox kontrollerekhez futtassa az `omarchy install gaming xbox-controllers` parancsot. Az aláírt illesztőprogramokhoz a `linux-omarchy` kell legyen az egyetlen kernelle, és nem szabad visszatartani a frissítésektől. |
| Hiányzik a TPM 2.0 | Kapcsolja be a **TPM 2.0**-t (Intel PTT vagy AMD fTPM) az UEFI-beállításokban. Ha van PCR bank beállítás, válassza a **SHA-256** értéket. |
| Az IOMMU nem érhető el | Kapcsolja be az **Intel VT-d** vagy az **AMD-Vi** beállítást az UEFI-beállításokban. |
| `iommu.passthrough=0 missing or overridden` | Futtassa a `sudo omarchy boot rebuild` parancsot, és indítson újra. |
| `immutable` kulcshiba a felvétel során | Előfordulhat, hogy a firmware csak egy kulcsot törölt. Ha új kulcsokkal állítja be, használja azt az opciót, amely az **összes** Secure Boot kulcsot törli. |
| A beállítás folyamatosan a kulcsok törlését kéri, vagy az UEFI csak **Audit Mode** módot kínál | Az érintett Dell firmware-en törölje az összes Secure Boot kulcsot, és válassza az **Audit Mode** módot az UEFI-ben. Az XPS 13 DX13260 InsydeH2O firmware-en (_Security_ fül), állítsa a **Secure Boot** beállítást **Enabled** értékre, a **Select Secure Mode** beállítást **Audit Mode** értékre, majd az _Expert Key Management_ alatt állítsa a **Custom Mode** beállítást **Enabled** értékre és a **Delete all Keys** beállítást **YES** értékre, és fogadja el az újraindításkor megjelenő megerősítő kódot. A Secure Boot kényszerítése kikapcsolva marad, amíg a firmware Audit Mode módban van. Indítsa el az Omarchyt, és nyissa meg a _Beállítás > Biztonság > Secure Boot_ menüpontot. Válassza a **Secure Boot kulcsok újrafelvétele** lehetőséget, ha felajánlja, majd erősítse meg az **Engedélyezi most a Secure Bootot?** kérdést, és kövesse a varázsló újraindítási utasításait. |
| `SecureBoot=0` újraindítás után | Kapcsolja be a **Secure Boot** beállítást az UEFI-beállításokban. ASUS alaplapokon állítsa az **OS Type** beállítást is **Windows UEFI Mode** értékre. |
| `extra signature` hiba | Egy másik eszköz, például a `sbctl sign`, újra aláírta az Omarchy rendszerindító fájljait. Futtassa a `sudo omarchy boot secure status` parancsot, és használja a `sudo sbctl remove-file <path>` parancsot a `sbctl tracking` sorban felsorolt minden útvonalhoz. Ha a hiba a kernelt nevezi meg, telepítse újra a `sudo pacman -S linux-omarchy` paranccsal. Ha a rendszerbetöltőt nevezi meg, futtassa a `sudo pacman -S systemd-boot-omarchy-signed` parancsot. Ezután futtassa a `sudo omarchy boot rebuild` parancsot. Ne használja a `sbctl sign` parancsot az Omarchy fájljain. |
| A gyári visszaállítás vagy a pillanatkép visszaállítása nem hajlandó futni | Először [kapcsolja ki a Secure Bootot](#turn-off-secure-boot). |
