# Rendszerpillanatképek

A pillanatkép a rendszered mentett másolata, amelybe vissza tudsz indulni, amikor valami elromlik. Az Omarchy minden frissítés előtt automatikusan készít egyet, így egy rossz frissítés sosem több egyetlen újraindításnál attól, hogy visszavond. Bármikor készíthetsz sajátot is az `omarchy snapshot create` paranccsal.

A pillanatkép a rendszerre vonatkozik, nem a saját fájljaidra. A gyökérfájlrendszert hozza vissza, ahol az operációs rendszer és a csomagjai élnek, de a `/home` könyvtárat nem. Tehát ez a hibás rendszerfrissítés javítása, és nem a módja az elveszett személyes fájlok visszaszerzésének. Azokhoz saját biztonsági mentésre van szükséged: lásd [a pillanatképek nem biztonsági mentések](#snapshots-are-not-backups).

## Melyik rendszerbetöltőd van?

A rendszerbetöltő az a kis program, amely elindítja az Omarchy-t, amikor a gép bekapcsol, és ott sorakoznak a pillanatképek is induláskor. Az Omarchy kettő közül az egyiket használja, és a lépések eltérnek. Futtasd az `omarchy boot backend` parancsot, hogy lásd, melyik van neked:

| Amit kiír | Ami neked van | Hol található |
| --- | --- | --- |
| `systemd-boot` | systemd-boot | Új UEFI telepítések |
| `limine` | Limine | Régebbi telepítések, BIOS gépek és Intel Mac gépek |

## systemd-boot esetén

1. **Indulj be a pillanatképbe.** Válaszd a _System > Snapshots_ pontot az Omarchy menüben (`Super + Space`), és válaszd ki a pillanatképet, amelybe be szeretnél indulni. A gép egyszer újraindul bele. Ha a rendszer nem indul el eléggé ahhoz, hogy ezt megtedd, tartsd nyomva a `Space` billentyűt a gép indulása közben, hogy lásd az indítómenüt, ahol minden pillanatkép a legújabb elöl szerepel az Omarchy verziójával és dátumával.
2. **Próbáld ki.** A pillanatkép egy ideiglenes réteggel a tetején indul, így normálisan használhatod, de bármi, amit megváltoztatsz, eltűnik a következő újraindításkor.
3. **Tedd a rendszereddé.** Kattints az értesítésre, amely bejelentkezéskor megjelenik, válaszd a _System > Snapshots > Restore This Snapshot_ pontot, vagy futtasd az `omarchy snapshot restore` parancsot. A visszaállítás a gép újraindulása közben történik.

A rendszer, ahogy a visszaállítás előtt volt, az indítómenüben marad _Before restore_ néven, és az `omarchy snapshot restore backup` parancs visszahozza.

Terminálból:

| Parancs | Mit csinál |
| --- | --- |
| `omarchy snapshot list` | Felsorolja azokat a pillanatképeket, amelyekbe be tudsz indulni |
| `omarchy snapshot boot 12` | Egyszer újraindul a 12-es pillanatképbe |
| `omarchy snapshot restore 12` | A 12-es pillanatképet teszi a rendszerré a következő újraindításkor |
| `omarchy snapshot restore --cancel` | Meggondolod magad az újraindítás előtt |

## Limine esetén

1. **Nyisd meg az indítómenüt.** Alapértelmezetten rejtve marad, ezért nyomj meg bármilyen billentyűt, amint a Limine elindul, hogy előhozd.
2. **Indulj be a pillanatképbe.** Válaszd ki a pillanatképet, amelybe be szeretnél indulni, a dátum és a verzió alapján. Az Omarchy pillanatkép készítésekor használt verziója a bal alsó sarokban látható.

   ![A Limine indítómenü keltezett pillanatképek listájával az Omarchy alatt](images/snapshots-bootloader.webp)

3. **Tedd a rendszereddé.** Miután bejelentkeztél, egy értesítés ugrik fel, amely közli, hogy egy indítható pillanatképben vagy. Kattints rá a visszaállítás elindításához, vagy futtasd az `omarchy snapshot restore` parancsot.

   ![Egy értesítés, amely azt mondja, hogy pillanatképben vagy, és újraindítás előtt vissza kell állítanod](images/snapshots-restore.webp)

Egy Limine telepítés átáll systemd-bootra, amikor lefuttatod a _Setup > Security > Secure Boot_ pontot (lásd [Secure Boot](49-security.md#secure-boot)). Ez az átállás nem vonható vissza, és törli az előtte készített pillanatképeket, ezért először győződj meg róla, hogy egyikre sincs szükséged.

## Amit a visszaállítás nem érint

Mivel a `/home` nem áll vissza, két dolog meglephet egy visszaállítás után:

- **A `~/.config` könyvtárad úgy marad, ahogy van.** Ha egy olyan könyvtár vagy alkalmazás korábbi verziójára állsz vissza, amely a konfigurációs fájljait újabb formátumban tárolja, azt kézzel kell rendbe tenned.
- **Az Omarchy nyilvántartása arról, hogy mely migrációk futottak le, szintén megmarad.** Ez az otthoni könyvtáradban él, így a pillanatkép készítése után lefutott migrációk továbbra is lefutottként maradnak megjelölve, pedig a gyökérfájlrendszeren végrehajtott változtatásaik vissza lettek vonva, és a következő `omarchy update` nem futtatja őket újra. Tehát ha egy visszaállítás után újra frissítesz, és valami, amit egy korábbi frissítés beállított, továbbra is hiányzik, valószínűleg ez az oka.

## A pillanatképek nem biztonsági mentések

A pillanatképek a rendszert védik, nem a munkádat. Nem tartalmazzák az otthoni könyvtáradat, és ugyanazon a meghajtón élnek, mint minden más, így nem tudnak visszahozni egy törölt fájlt, és eltűnnek, ha a meghajtó meghal vagy a laptopot ellopják. Az Omarchy nem készít biztonsági mentést a fájljaidról helyetted. Neked kell módot választanod és beállítanod.

A megőrzésre érdemes dolgok mind az otthoni könyvtáradban vannak: a dokumentumaid, képeid és projektjeid, a beállításaid a `~/.config` könyvtárban, és a kulcsaid a `~/.ssh` könyvtárban. Három egyszerű mód egy második másolat megőrzésére:

- **Szinkronizálás a felhőbe.** Telepítsd a Dropboxot az _Install > Service > Dropbox_ ponttal, és tartsd a dokumentumaidat a mappájában. Lásd [commercial apps and services](22-commercial-apps-services.md).
- **Másolás külső meghajtóra.** Csatlakoztasd, és nézd meg, hol jelenik meg a Files alkalmazásban. Ha a `/run/media/$USER/Backup` helyre csatlakozik fel, futtasd az `rsync -a ~/ "/run/media/$USER/Backup/home/"` parancsot. A későbbi futtatások a megváltozott fájlokat másolják, és megtartják azokat a fájlokat, amelyeket töröltél a laptopról. Titkosított meghajtót használj, ha érzékeny fájlokat, például SSH kulcsokat másolsz.
- **Másolás egy másik gépre.** Ugyanaz az `rsync` SSH-n keresztül is működik: `rsync -a ~/Work/ nas:Work/`. Egy olyan mappához, amelyet munka közben folyamatosan tükrözni szeretnél, lásd az `rsw` függvényt a [shell functions](28-shell-functions.md) oldalon.

A kód akkor a legbiztonságosabb, ha git távoli tárhelyre van feltolva. Arról, hogy mely beállításfájlok a tieid megőrzésre, lásd [dotfiles](44-dotfiles.md).

Bármit is választasz, egy biztonsági mentés, amely ugyanabban a táskában ül, mint a laptop, csak a baj felét fedi le.
