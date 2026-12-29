# Rendszerpillanatképek

Minden Omarchy-frissítéskor automatikusan pillanatképeket készítünk, de ha sajátot szeretne készíteni, használhatja az `omarchy-snapshot create` parancsot.

Az, hogy hogyan indít el és állít vissza egy pillanatképet, attól függ, milyen rendszerindítóval indul a gépe. Az új UEFI-telepítések systemd-bootot használnak; a régebbi telepítések, a BIOS-os gépek és az Intel Mac-ek Limine-t használnak. Az `omarchy-boot-backend` megmondja, melyik van Önnél. Egy régebbi telepítés akkor vált systemd-bootra, amikor lefuttatja a _Setup > Security > Secure Boot_ lehetőséget (lásd: [Biztonságos rendszerindítás](48-security.md#secure-boot)). Ez a váltás nem vonható vissza, és törli az előtte készült pillanatképeket, ezért előbb győződjön meg róla, hogy egyikre sincs szüksége.

## systemd-boottal

Válassza a _System > Snapshots_ lehetőséget az Omarchy menüben, és válassza ki azt a pillanatképet, amelyikbe be szeretne indulni. A gép egyszer abba indul újra. Vagy tartsa lenyomva a Space billentyűt a gép indulása közben, hogy megjelenjen a rendszerindító menü, ahol minden pillanatkép a legújabb elöl szerepel, az Omarchy-verziójával és a dátumával.

A pillanatkép egy ideiglenes réteggel a tetején indul, így normálisan használhatja, de minden változtatása elvész a következő újraindításkor. Ha meg szeretné tartani, tegye a rendszerévé: kattintson a bejelentkezéskor megjelenő értesítésre, válassza a _System > Snapshots > Restore This Snapshot_ lehetőséget, vagy futtassa az `omarchy-snapshot restore` parancsot. A visszaállítás a gép újraindulása közben történik. A korábbi állapotú rendszer _Before restore_ néven a rendszerindító menüben marad, és az `omarchy-snapshot restore backup` parancs állítja azt vissza.

Terminálból:

- az `omarchy-snapshot list` felsorolja az elindítható pillanatképeket;
- az `omarchy-snapshot boot 12` egyszer a 12-es pillanatképbe indul újra;
- az `omarchy-snapshot restore 12` a 12-es pillanatképet teszi a rendszerré a következő újraindításkor, az `omarchy-snapshot restore --cancel` pedig visszavonja ezt az újraindítás előtt.

## Limine-nel

Pillanatkép indításához és visszaállításához a Limine rendszerindítóból kell kiválasztania azt. A rendszerindító menü alapértelmezetten rejtve marad, ezért nyomjon meg bármilyen billentyűt, amint a Limine elindul, hogy előhozza.

Ezen a képernyőn a dátum és a verzió alapján válassza ki azt a pillanatképet, amelyikbe be szeretne indulni. A pillanatkép készítésének idején érvényes Omarchy-verzió a bal alsó sarokban látható.

 ![snapshots-bootloader](images/snapshots-bootloader.webp)

Amikor beérkezik, egy értesítés ugrik fel, amely jelzi, hogy indítható pillanatképben van, és ha rákattint, elindítja a visszaállítási folyamatot. Alternatívaként használhatja az `omarchy-snapshot restore` parancsot.

 ![snapshots-restore](images/snapshots-restore.webp)

## Mire terjed ki a visszaállítás

A visszaállítás a gyökér fájlrendszert hozza vissza, de a `/home` könyvtárat nem. Így egy elromlott rendszerfrissítés visszavonására alkalmas, de elveszett személyes fájlok helyreállítására nem.

Ez azt is jelenti, hogy a `~/.config` könyvtár változatlan marad. Ha tehát egy olyan könyvtár vagy alkalmazás korábbi verziójára áll vissza, amely új formátumban tárolja a konfigurációs fájlokat, azt manuálisan kell rendeznie.

Ugyanez vonatkozik az Omarchy saját feljegyzésére arról, hogy mely migrációk futottak már le: ez a saját könyvtárban található, így túléli a visszaállítást. Azok a migrációk, amelyek a pillanatkép elkészítése után futottak, továbbra is elvégzettként maradnak megjelölve, még akkor is, ha a gyökér fájlrendszeren végrehajtott változtatásaikat visszavonták, és a következő `omarchy update` nem futtatja őket újra. Ha tehát egy visszaállítás után újra frissít, és valami, amit egy korábbi frissítés állított be, továbbra is hiányzik, valószínűleg ez az oka.
