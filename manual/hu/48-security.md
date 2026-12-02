# Biztonság

Az Omarchy rendkívül komolyan veszi a biztonságot. Ennek egy olyan operációs rendszernek kell lennie, amelyet _Valódi Munkára_ használhatsz a _Valódi Világban_. Ahol egy laptop elvesztése nem vezethet biztonsági vészhelyzethez. Íme tehát, amit teszünk:

1. *A teljes lemeztitkosítás mindig be van kapcsolva*: Ez a legfontosabb lépés adataid fizikai védelmének biztosításához. Ha a számítógéped elveszik vagy ellopják, az adatok teljesen titkosítva vannak a szabványos LUKS (Linux Unified Key Setup) használatával.
2. *A tűzfal alapértelmezés szerint engedélyezve van*: Minden bejövő forgalom alapértelmezés szerint blokkolva van, néhány kivétellel: az 53317-es port a [LocalSend](https://localsend.org/) számára; DNS-lekérdezések a számítógép saját feloldójához a Docker bridge címén (172.17.0.1), elfogadva a Docker által a konténereinek adott privát címtartományokból; és a multicast DNS (5353-as port), amely lehetővé teszi, hogy a nyomtatók és más eszközök a hálózatodon megtalálják egymást, és ott a számítógéped nevét is bejelenti. Ezeken felül a tűzfal megtartja az UFW szokásos engedélyeit a pingre, a cím lekérésére az útválasztódtól (DHCP) és az UPnP-felderítésre. Még az ssh is ki van kapcsolva, amíg be nem kapcsolod a _Setup > Security > SSHD_ menüponton keresztül, amely engedélyezi az SSH-kulcsodat, kikapcsolja a jelszavas bejelentkezéseket, és csak ezután nyitja meg a 22-es portot (sebességkorlátozással a brute force ellen). Még a Docker-hozzáférést is lezárjuk a [ufw-docker](https://github.com/chaifeng/ufw-docker) beállítással, hogy megakadályozzuk, hogy a konténereid véletlenül ki legyenek téve a világnak.
3. *Az Archnak mindig a legfrissebb frissítései vannak*: Az Arch, az alapul szolgáló disztribúció, amelyre az Omarchy épül, gördülő kiadású disztribúció. Ez azt jelenti, hogy bármely biztonsági sebezhetőség, amelyet bármely csomagban felfedeznek és kijavítanak, gyorsan elérhetővé válik telepítésre az `omarchy-update` használatával. Így mindig mindenből a legfrissebb, legbiztonságosabb verziókat futtatod.
4. *Az Omarchy saját csomagokat és tükröt tart fenn*: Az Omarchy alapértelmezés szerint csak az Arch saját core/extra/multilib tárolóiból (ARM gépeken az Arch Linux ARM tárolóiból) és a saját Omarchy Package Repository tárolójából származó csomagokra támaszkodik. Telepíthetsz szoftvert közvetlenül az AUR-ból, de az alaptelepítés nem teszi — csak néhány opcionális telepítés, például a harmadik féltől származó böngészők, húz az AUR-ból.
5. *A Cloudflare véd minket a DDoS ellen*: Az Omarchy terjesztési infrastruktúráját — az ISO-kat, az Omarchy-csomagokat, az Arch-tükröt — a Cloudflare félelmetes DDoS-pajzsa védi, és a CDN-jükön hosztolják. Ez kiváló rendelkezésre állást biztosít.

## Jelszavaid megváltoztatása

Két jelszavad van egy titkosított telepítésen: az egyik, amely rendszerindításkor feloldja a meghajtót, és az, amellyel bejelentkezel és `sudo`-zol. A telepítő ugyanazt állítja be mindkettőhöz. Az Omarchy menü _Update > Password_ menüpontja mindkettőt egyszerre megváltoztatja, így ugyanazok maradnak: kéri a jelenlegi meghajtójelszót, majd az újat, megváltoztatja a meghajtóét, majd beállítja a bejelentkezési jelszavadat, hogy megegyezzen. Meghajtótitkosítás nélkül csak a bejelentkezési jelszavadat változtatja meg. Ha egy módosítás megszakad, futtasd újra az _Update > Password_ menüpontot: kéri azt a jelszót, amely most feloldja a meghajtót, befejezi a módosítást, és arra állítja be a bejelentkezési jelszavadat. Egy másik titkosított meghajtó jelszavának megváltoztatásához futtasd az `omarchy-drive-password` parancsot egy terminálban.

## Egy már használt gép továbbadása

Ha átadod a gépedet valaki másnak, nem kell újratelepítened. Futtasd az Omarchy menü _Remove > Factory Reset_ menüpontját, írd be a `reset` szót a megerősítéshez, add meg a meghajtótitkosítási jelszavadat, ha kéri, és indítsd újra. Ez minden felhasználói fiókot és mindent töröl a `/home` könyvtárban, eldob minden csomagot és rendszermódosítást, amelyet a telepítés óta végrehajtottál, és törli a gép identitását — a hálózati kapcsolatokat, a gazdagépkulcsokat és mindent. Ami újraindul, az az első indításkor megjelenő telepítővarázsló, készen arra, hogy az új tulajdonosa megadja a saját nevét és egy jelszót, amely akkor is feloldja a meghajtót, ha az titkosított.

Úgy működik, hogy visszaállítja az alapállapot-pillanatképet, amelyet a telepítő készít, így csak az Omarchy ISO-ról telepített gépeken érhető el. És egy titkosítás nélkül telepített meghajtón, ahogy a régebbi telepítők lehetővé tették, a visszaállítás törlés, nem pedig biztonságos törlés, így ha az adatok érzékenyek voltak, végezz inkább friss telepítést.

## Jelszó nélküli sudo

Néha azt akarod, hogy a `sudo` ne kérdezzen tovább, leggyakrabban akkor, amikor egy AI agent hosszú szakaszon át rendszermunkát végez neked. A _Setup > Security > Passwordless Sudo_ megkérdezi, mennyi ideig engedélyezed a hozzáférést: **15 perc**, **1 Hour**, **1 Day** vagy **Permanently**. Egy piros figyelmeztető ikon jelenik meg a többi menüsávjelző mellett, amíg a hozzáférés aktív. Kattints rá, vagy futtasd újra a parancsot a hozzáférés kikapcsolásához. Saját percszámot is megadhatsz (1-től 1440-ig) az `omarchy-sudo-passwordless 30` paranccsal, vagy használd az `omarchy-sudo-passwordless permanent` parancsot.

Az időzített hozzáférés automatikusan lejár, beleértve közvetlenül azután is, hogy egy olyan felfüggesztésből térsz vissza, amely átlépte a határidőt. A számítógép újraindítása korán véget vet neki. A végleges hozzáférés túléli az újraindításokat, és engedélyezve marad, amíg ki nem kapcsolod.

Az Omarchy beállításcsomagjának frissítése vagy eltávolítása minden ideiglenes engedélyt megszüntet, mielőtt annak lejárati támogatása megváltozna. Ha a parancs hitelesítési vagy takarítási hibát jelez, oldd meg azt, mielőtt megpróbálnál egy másik engedélyt engedélyezni; a hiba nem jelenti azt, hogy a jelszó nélküli hozzáférés inaktív.

Légy tisztában ezzel: amíg be van kapcsolva, bármi, ami a felhasználódként fut, bármit megtehet rootként, anélkül, hogy megkérdeznék. Ez az egész lényege, és ez az egész kockázata is.

## Jelszó nélküli bejelentkezés

Egyes gépeknek úgy kell indulniuk, hogy senki sincs ott, aki beírná a lemezjelszót: egy távoli gépnek, egy otthoni szervernek, vagy egynek, amelyet egy agentnek adtál át. A _Setup > Security > Passwordless Login_ egy, a lemezt feloldó kulcsot tesz a rendszerindító képbe, így a gép egyenesen az asztalodra indul, a **Next boot**, a **Next 3 boots** vagy az **Always** lehetőséggel. Az alvásból való felébredéskor sem kér többé jelszót. Futtasd újra a kikapcsolásához, amely eltávolítja a kulcsot a lemezről.

Amíg be van kapcsolva, a titkosítás többé nem védi a gépet az ellen, aki elviszi: a kulcs vele utazik. Csak addig kapcsold be, amíg szükséged van rá.

## Secure Boot

Az Omarchy opcionális UEFI Secure Bootot kínál x86_64-en, Omarchy által aláírt rendszerbetöltőkkel és kernelekkel. Nem te generálsz, tárolsz vagy forgatsz kernelaláíró kulcsokat a gépeden: az Omarchy központilag írja alá a rendszerbetöltőt és a kernelt, és az `omarchy-boot-secure` bejegyzi az Omarchy nyilvános Root CA-ját a Microsoft kulcsai mellé.

A Secure Boot engedélyezése előtt győződj meg róla, hogy a géped megfelel ezeknek a követelményeknek:

- **x86_64 UEFI firmware** **TPM 2.0**-val és **hardveres IOMMU**-val (Intel VT-d vagy AMD-Vi) engedélyezve az UEFI-beállításokban. A BIOS/legacy boot, az Intel és T2 Mac gépek, a Steam Deck, a HP ZBook Ultra G3a 16 és az ARM (`aarch64`) ma még nem támogatott.
- **`systemd-boot` aktív:** ellenőrizd az `omarchy-boot-backend` paranccsal. Ha a géped Limine-t használ, először válts az _Update > Secure Bootloader_ (`omarchy-update-secure-bootloader`) menüponttal, amely két sikeres indítást igényel a befejezéshez, és erősítsd meg a `Switch: active` állapotot az `omarchy-boot-switch status` paranccsal. A váltás eltávolítja a Limine-pillanatképeket, és más OS-bejegyzéseket is kiejthet a rendszerindító menüből.
- **Nincsenek aktív DKMS modulok:** kernel lockdown alatt a helyben fordított, aláíratlan DKMS modulok nem tölthetők be. Távolíts el minden `*-dkms` csomagot és megmaradt fát a `/var/lib/dkms` alatt, vagy válts előre fordított Omarchy illesztőprogram-csomagokra (`linux-omarchy-nvidia-open`, `linux-omarchy-nvidia-580xx`, `linux-omarchy-ipu7`, `linux-omarchy-v4l2loopback`, `linux-omarchy-openrazer`).
- **UEFI Setup Mode (vagy meglévő `sbctl` kulcsok):** a firmware-ednek lehetővé kell tennie a Secure Boot kulcsok törlését Setup Mode-ba, hogy az `omarchy-boot-secure` be tudja jegyezni az Omarchy Root CA-ját. Azok a laptopok, amelyek firmware-e elrejti a Secure Boot kulcskezelését (például sok Razer Blade modell), nem tudnak egyéni CA-kat bejegyezni, amíg az Omarchy nem szállít Microsoft által aláírt shimet.
- **Hibernálási kompromisszum:** a kernel lockdown blokkolja az ellenőrizetlen hibernálási képek folytatását, így a hibernálás nem érhető el, amíg a Secure Boot engedélyezve van.

### A Secure Boot engedélyezése

1. Futtasd az `omarchy update` parancsot, és indíts újra, ha új kernel lett telepítve.

2. Telepítsd a beállítóeszközt, és ellenőrizd a gépedet, mielőtt hozzányúlnál az UEFI-beállításokhoz:

   ```bash
   omarchy-pkg-add omarchy-boot-secure
   sudo omarchy-boot-secure --check
   ```

3. Ha Windowszal dual-bootolsz **BitLocker** mellett, függeszd fel a BitLockert egy emelt szintű Windows PowerShellben **mielőtt** bármilyen Secure Boot kulcsot vagy beállítást megváltoztatnál (beleértve a User Mode kulcsfrissítéseket is), és tartsd kéznél a 48 számjegyű BitLocker helyreállító kulcsodat:

   ```powershell
   Suspend-BitLocker -MountPoint C: -RebootCount 0
   ```

4. **Lépj be az UEFI Setup Mode-ba (egyszeri BIOS-lépés).** Hagyd ki ezt a lépést, ha már `sbctl`-lel kezeled a kulcsokat User Mode-ban, vagy ha az Omarchy Root CA-ja már be van jegyezve. Mentsd el a megtartani kívánt egyéni kulcsokat, indíts újra az UEFI-beállításokba a `systemctl reboot --firmware-setup` paranccsal, és törölj **minden** Secure Boot kulcsot (ne válaszd a _Restore Factory Keys_, a Dell _Reset All Keys_ vagy a _Reset BIOS Defaults_ lehetőségét):

   | Firmware / gyártó | Hol lépj be a Setup Mode-ba |
   |---|---|
   | **Framework (InsydeH2O)** | _Security > Secure Boot > Erase all Secure Boot Settings_ (tartsd engedélyezve az _Enforce Secure Boot_ beállítást). |
   | **Dell** | _Boot Configuration > Secure Boot > Expert Key Management > Enable Custom Mode > Delete All Keys_. Hagyd engedélyezve a _Custom Mode_ módot, és kerüld a _Reset All Keys_ lehetőséget. Különálló GPU-val rendelkező Dell XPS asztali gépeken (például XPS 8950/8960) válts a monitorral az integrált kijelzőkimenetre, ha a POST üressé válik a kulcsok törlése után. |
   | **ThinkPad / Lenovo** | Használd a modell-specifikus lehetőséget a _Security > Secure Boot_ alatt, amely törli **minden** Secure Boot kulcsot. Csak a `PK` törlése változtathatatlanná teheti a `KEK` és a `db` elemeket. |
   | **AMI Aptio (ASUS, MSI, Gigabyte, asztali gépek)** | _Security_ vagy _Boot > Secure Boot > Secure Boot Mode: Custom > Key Management > Clear Secure Boot Keys_ (vagy _Delete all Secure Boot variables_). |

5. Indíts vissza Omarchyba, és engedélyezd a Secure Bootot:

   ```bash
   sudo omarchy-boot-secure enable
   ```

6. Indíts újra. Sok alaplap automatikusan bekapcsolja a Secure Bootot a bejegyzés után; ha a tiéd kikapcsolva hagyja, nyisd meg az UEFI-beállításokat, és állítsd a **Secure Boot** beállítást **Enabled** értékre. Miután visszaindultál Omarchyba, ellenőrizd, hogy mind a 14 ellenőrzés sikeres:

   ```bash
   sudo omarchy-boot-secure status
   ```

7. Ha Windowszal dual-bootolsz, indítsd a Windowst a firmware rendszerindító menüjén keresztül, hogy megerősítsd, tisztán indul. Ha a BitLockert felfüggesztetted a 3. lépésben, ellenőrizd, hogy a `Confirm-SecureBootUEFI` `True` értéket ad vissza egy emelt szintű PowerShellben, és folytasd a BitLockert, hogy újra lezárja magát a frissített Secure Boot adatbázishoz:

   ```powershell
   Resume-BitLocker -MountPoint C:
   ```

Soha ne futtass `sbctl sign` parancsot az Omarchy kernelén vagy a `systemd-boot` rendszeren — mindkettő Omarchy által előre aláírva érkezik, és az `omarchy-boot-secure` elutasítja a helyben újra aláírt másolatokat.

### A Secure Boot letiltása

1. Ha Windowszal dual-bootolsz BitLocker mellett, függeszd fel a BitLockert (`Suspend-BitLocker -MountPoint C: -RebootCount 0`), mielőtt megváltoztatnád az UEFI Secure Boot beállításait vagy visszaállítanád a gyári kulcsokat.
2. Indíts újra az UEFI firmware-beállításokba, és állítsd a **Secure Boot** beállítást **Disabled** értékre.
3. Indíts vissza Omarchyba, és futtasd:

   ```bash
   sudo omarchy-boot-secure disable
   ```

Az `omarchy-boot-secure disable` visszautasítja a műveletet, amíg a firmware még mindig engedélyezett Secure Bootot jelez, így nem tudod véletlenül indíthatatlanná tenni a gépedet. Letiltás után opcionálisan visszaállíthatod a gyári kulcsokat a BIOS-ban, majd elindíthatod a Windowst a BitLocker folytatásához.

### Hibaelhárítás

- **`Active DKMS modules (...) cannot load under lockdown=integrity`:** Távolítsd el a felsorolt `*-dkms` csomagot és a megmaradt könyvtárat a `/var/lib/dkms` alatt, vagy válts egy előre fordított aláírt csomagra, például `linux-omarchy-nvidia-open` vagy `linux-omarchy-nvidia-580xx`, majd futtasd újra a `sudo omarchy-boot-secure --check` parancsot.
- **`File is immutable: .../KEK-...` vagy `db-...`:** Csak a `PK` lett törölve. Használd azt a firmware-lehetőséget, amely törli **minden** Secure Boot kulcsot, indíts újra, és próbáld újra a `sudo omarchy-boot-secure enable` parancsot.
- **`Stored kernel image has an extra signature` vagy `Signed systemd-boot loader has an extra signature`:** Szüntesd meg a jelentett elérési út követését a `sudo sbctl remove-file <path>` paranccsal, telepítsd újra a `linux-omarchy` vagy a `systemd-boot-omarchy-signed` csomagot, futtasd a `sudo omarchy-boot-rebuild` parancsot, és próbáld újra.
- **`Omarchy Secure Boot is enabled` gyári visszaállítás vagy régi pillanatkép-visszaállítás során:** Kapcsold ki a Secure Bootot a firmware-ben, és először futtasd a `sudo omarchy-boot-secure disable` parancsot.

## Aláírókulcsok

Minden ISO-aláírás és az Omarchy tárolócsomag nyilvános kulcsa a `40DFB630FF42BCFFB047046CF0134EE680CAC571` ([ellenőrzés az openpgp.org oldalon](https://keys.openpgp.org/search?q=pkgs%40omarchy.org)). Az `omarchy/omarchy-keyring` csomag szintén tartalmazza ezt, és arra lesz használva, hogy az esetleges frissítéseket zökkenőmentesen bevezesse.

Bármely ISO-kiadás aláírását megtalálhatod, ha `.sig` kiterjesztést adsz az URL-jéhez, például `https://iso.omarchy.org/omarchy-x.x.x-x86.iso.sig` vagy `https://iso.omarchy.org/omarchy-x.x.x-aarch64.iso.sig`.
