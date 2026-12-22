# Rendszer-pillanatképek

A pillanatkép a rendszered elmentett másolata, amelybe visszaindulhatsz, ha valami elromlik. Az Omarchy minden frissítés előtt automatikusan készít egyet, így egy rossz frissítést mindig vissza lehet vonni egyetlen újraindítással. Bármikor készíthetsz sajátot is az `omarchy snapshot create` paranccsal.

A pillanatkép a rendszerre vonatkozik, a saját fájljaidra nem. A gyökérfájlrendszert hozza vissza, ahol az operációs rendszer és a csomagjai élnek, de a `/home` könyvtárat nem. Így ez egy elromlott rendszerfrissítés javítására való, nem elveszett személyes fájlok visszaszerzésére. Azokhoz saját biztonsági mentésre van szükséged: lásd [a pillanatképek nem biztonsági mentések](#snapshots-are-not-backups).

## Melyik bootloadert használod?

A bootloader az a kis program, amely elindítja az Omarchyt, amikor a gép bekapcsol, és bootoláskor itt vannak felsorolva a pillanatképek is. Az Omarchy kettő közül az egyiket használja, és a lépések eltérnek. Futtasd az `omarchy boot backend` parancsot, hogy megtudd, melyik van neked:

| Ezt írja ki | Ezt használod | Itt fordul elő |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Új UEFI telepítések |
| `limine` | Limine | Régebbi telepítések, BIOS gépek és Intel Mac gépek |

## systemd-boot esetén

1. **Indítsd a pillanatképet.** Válaszd a _System > Snapshots_ menüpontot az Omarchy menüben (`Super + Space`), és válaszd ki azt a pillanatképet, amelybe be szeretnél indulni. A gép egyszer újraindul bele. Ha a rendszer nem indul el elég messzire ehhez, tartsd nyomva a `Space` billentyűt a gép indulása közben, hogy megjelenjen a boot menü, ahol minden pillanatkép fel van sorolva, a legújabb elöl, az Omarchy verziójával és a dátummal.
2. **Próbáld ki.** A pillanatkép egy ideiglenes réteggel a tetején indul, így normálisan használhatod, de bármi, amit megváltoztatsz, a következő újraindításkor eltűnik.
3. **Tedd a rendszereddé.** Kattints a bejelentkezéskor megjelenő értesítésre, válaszd a _System > Snapshots > Restore This Snapshot_ menüpontot, vagy futtasd az `omarchy snapshot restore` parancsot. A visszaállítás a gép újraindulása közben történik meg.

A visszaállítás előtti rendszer _Before restore_ néven a boot menüben marad, és az `omarchy snapshot restore backup` parancs állítja vissza.

Terminálból:

| Parancs | Mit csinál |
| --- | --- |
| `omarchy snapshot list` | Felsorolja a bootolható pillanatképeket |
| `omarchy snapshot boot 12` | Egyszer újraindul a 12-es pillanatképbe |
| `omarchy snapshot restore 12` | A 12-es pillanatképet teszi a rendszerré a következő újraindításkor |
| `omarchy snapshot restore --cancel` | Meggondolod magad az újraindítás előtt |

## Limine esetén

1. **Nyisd meg a boot menüt.** Alapból rejtve marad, ezért nyomj meg bármilyen billentyűt, amint a Limine elindul, hogy előhozd.
2. **Indítsd a pillanatképet.** Válaszd ki azt a pillanatképet, amelybe be szeretnél indulni, a dátum és a verzió alapján. A pillanatkép készítésekor használt Omarchy verziója a bal alsó sarokban látható.

![A Limine boot menü dátumozott pillanatképek listájával az Omarchy alatt](images/snapshots-bootloader.webp)

3. **Tedd a rendszereddé.** Miután bejelentkeztél, felugrik egy értesítés, amely közli, hogy bootolható pillanatképben vagy. Kattints rá a visszaállítás elindításához, vagy futtasd az `omarchy snapshot restore` parancsot.

![Értesítés arról, hogy pillanatképben vagy, és vissza kell állítanod újraindítás előtt](images/snapshots-restore.webp)

Egy Limine telepítés átáll systemd-bootra, amikor lefuttatod a _Setup > Security > Secure Boot_ menüpontot (lásd [Secure Boot](49-security.md#secure-boot)). Ez az átállás nem vonható vissza, és törli az előtte készült pillanatképeket, ezért előbb győződj meg róla, hogy egyikre sincs szükséged.

## Amit a visszaállítás nem érint

Mivel a `/home` nem áll vissza, két dolog meglephet egy visszaállítás után:

- **A `~/.config` könyvtárad változatlan marad.** Ha egy olyan könyvtár vagy alkalmazás korábbi verziójára állsz vissza, amely újabb formátumban tárolja a konfigurációs fájljait, azt kézzel kell majd rendbe tenned.
- **Az Omarchy nyilvántartása arról is megmarad, mely migrációk futottak már le.** Ez a home könyvtáradban él, így azok a migrációk, amelyek a pillanatkép készítése után futottak le, elvégzettként maradnak megjelölve, pedig a gyökérfájlrendszeren végzett módosításaikat visszavonták, és a következő `omarchy update` nem futtatja le őket újra. Tehát ha egy visszaállítás után újra frissítesz, és valami, amit egy korábbi frissítés beállított, továbbra is hiányzik, valószínűleg ez az oka.

## A pillanatképek nem biztonsági mentések

A pillanatképek a rendszert védik, nem a munkádat. Nem tartalmazzák a home könyvtáradat, és ugyanazon a meghajtón élnek, mint minden más, így nem tudnak visszahozni egy törölt fájlt, és eltűnnek, ha a meghajtó tönkremegy, vagy ellopják a laptopot. Az Omarchy nem készít biztonsági mentést a fájljaidról helyetted. Neked kell kiválasztanod egy módszert, és beállítanod.

Minden megőrzésre érdemes dolog a home könyvtáradban van: a dokumentumaid, képeid és projektjeid, a beállításaid a `~/.config` könyvtárban, és a kulcsaid a `~/.ssh` könyvtárban. Három egyszerű módja egy második példány megőrzésének:

- **Szinkronizálás a felhőbe.** Telepítsd a Dropboxot az _Install > Service > Dropbox_ menüponttal, és tartsd a dokumentumaidat a mappájában. Lásd [kereskedelmi alkalmazások és szolgáltatások](22-commercial-apps-services.md).
- **Másolás külső meghajtóra.** Csatlakoztasd, és nézd meg, hol jelenik meg a Files alkalmazásban. Ha a `/run/media/$USER/Backup` helyen csatlakozik fel, futtasd az `rsync -a ~/ "/run/media/$USER/Backup/home/"` parancsot. A későbbi futtatások átmásolják a megváltozott fájlokat, és megtartják azokat a fájlokat, amelyeket töröltél a laptopról. Használj titkosított meghajtót, ha érzékeny fájlokat, például SSH kulcsokat másolsz.
- **Másolás másik gépre.** Ugyanez az `rsync` SSH-n keresztül is működik: `rsync -a ~/Work/ nas:Work/`. Egy olyan mappához, amelyet munka közben folyamatosan tükrözve szeretnél tartani, lásd az `rsw` parancsot a [shellfüggvények](28-shell-functions.md) részben.

A kód akkor van a legnagyobb biztonságban, ha feltolod egy git remote-ra. Hogy mely beállításfájlok a tieid, amelyeket érdemes megőrizni, lásd [dotfiles](44-dotfiles.md).

Bármit is választasz, egy biztonsági mentés, amely ugyanabban a táskában ül, mint a laptop, csak a lehetséges bajok felét fedi le.
