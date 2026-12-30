# Kettős indítás Windowsszal

Telepítheted az Omarchyt a Windows (vagy egy másik operációs rendszer) mellé ugyanarra a meghajtóra, és a számítógép indításakor választhatsz közöttük. Az Omarchynak csak nem lefoglalt területre van szüksége, amelyet a Windows összezsugorításával hozol létre. Az Omarchy oldala pontosan ugyanúgy titkosított, mint egy teljes meghajtós telepítésnél, LUKS-szal, a szabványos Linux-lemeztitkosítással.

Az egész négy lépésből áll:

1. Kapcsold ki a [BitLockert](#bitlocker) a Windowsban, ha be van kapcsolva.
2. [Szabadíts fel helyet](#making-space-on-windows) a Windows-partíció összezsugorításával.
3. [Telepítsd az Omarchyt](#installing-omarchy) a szabad területre.
4. Indításkor [válaszd ki az operációs rendszeredet](#choosing-your-os-at-boot).

Ments le mindent, aminek az elvesztését nem engedheted meg magadnak, mielőtt elkezdenéd. A partíciók átméretezése rutinfeladat, de attól még műtét a meghajtódon.

## BitLocker

A BitLocker a Windows lemeztitkosítása, és az Omarchy telepítője leáll, ha a lemez még használja. Ezért először kapcsold ki:

1. A Windowsban kapcsold ki a BitLockert az adott lemezen lévő minden meghajtónál a **Control Panel > BitLocker Drive Encryption** helyen, vagy kapcsold ki a **Settings > Privacy & security > Device encryption** lehetőséget.
2. Várd meg, amíg befejezi a visszafejtést, mielőtt összezsugorítod a kötetet.

A BitLocker felfüggesztése itt nem elég. (A felfüggesztés az, amit [a Secure Boot beállítása](49-security.md#windows-and-bitlocker) előtt csinálsz, ami egy másik feladat.)

![A Windows beállításai kikapcsolt Device encryption mellett](images/dual-boot-7.webp)

## Hely felszabadítása Windowsban

1. Írd be a `disk management` kifejezést a Start menübe, és válaszd a **Create and format hard disk partitions** lehetőséget.

![A Windows Start menüjében a „disk management” kifejezésre keresés](images/dual-boot-1.webp)

2. Kattints a jobb gombbal a Windows-partícióra, és válaszd a **Shrink Volume** lehetőséget.

![Jobb kattintás a C: partícióra a Disk Management felületén, a Shrink Volume kiválasztása](images/dual-boot-2.webp)

3. Add meg, mekkora mérettel szeretnéd összezsugorítani a kötetet. Ez lesz a későbbi Omarchy-telepítésed mérete, beleértve a rendszerindító partícióját is.

![A Shrink párbeszédablak 51200 MB értékkel az összezsugorítás mértékeként megadva](images/dual-boot-3.webp)

Ha végeztél, valami ilyesmit kell látnod, ahol ebben a példában az 50 GB-os szakasz az, ahová az Omarchy települni fog.

![A Disk Management 50 GB nem lefoglalt területet mutat a C: partíció után](images/dual-boot-4.webp)

## Az Omarchy telepítése

Indítsd el a rendszert az Omarchy USB-meghajtóról, és menj végig a telepítőn [Az Omarchy telepítése](02-getting-started.md) részben leírtak szerint. Az egyetlen különbség azután jön, hogy kiválasztottad a lemezedet: megkapod a **Free space install** lehetőséget. Válaszd ezt, hogy a telepítő ne törölje a teljes lemezt.

![A telepítő a „Free space install (alongside existing data)” lehetőséggel kiválasztva](images/dual-boot-5.webp)

Erősítsd meg, hogy minden rendben néz ki, és várd meg, amíg a telepítés a szokásos módon befejeződik.

![A telepítő megerősítést kér az Omarchy telepítéséhez az 50 GB szabad területre](images/dual-boot-6.webp)

## Az operációs rendszer kiválasztása indításkor

Az, hogy hogyan választasz az Omarchy és a Windows között, a rendszerbetöltődtől függ, attól a kis programtól, amely elindítja az operációs rendszert. Futtasd az `omarchy boot backend` parancsot, hogy lásd, melyik van neked:

| Amit kiír | Hogyan jutsz el a Windowshoz |
| --- | --- |
| `systemd-boot` | A Windows magától megjelenik a rendszerindító menüben. Ha a menü nem jelenik meg, tartsd lenyomva a `Space` billentyűt a számítógép indítása közben. Ha a Windows nem szerepel a listában, helyette válaszd a Windows Boot Manager lehetőséget a számítógéped saját rendszerindító menüjéből. |
| `limine` | Futtasd a `limine-scan` parancsot, hogy hozzáadd a Windowst a menühöz. Nyomj meg egy billentyűt, amint a Limine elindul, hogy megnyisd a menüt. |

## A BitLocker visszakapcsolása

Ha később visszakapcsolod a BitLockert, a Windowst a számítógéped saját rendszerindító menüjéből indítsd, ne az Omarchyéból. Az Omarchy menüjéből indítva a Windows a BitLocker helyreállítási kulcsát kéri.

És ha utána állítod be a Secure Bootot, előtte [függeszd fel a BitLockert](49-security.md#windows-and-bitlocker).

## A Windows újratelepítése

Ha ezt a számítógépet Windowsszal szállították, a termékkulcsa a firmware-ben van tárolva. Futtasd az `omarchy windows key` parancsot a kiírásához, hogy újra aktiválhasd a Windowst, ha valaha újratelepíted ezen a gépen.
