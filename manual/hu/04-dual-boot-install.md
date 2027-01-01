# Kettős indítás Windows mellett

Az Omarchy telepíthető a Windows (vagy egy másik operációs rendszer) mellé ugyanarra a meghajtóra, és a számítógép indításakor választhatsz közöttük. Az Omarchynak csak hozzárendeletlen területre van szüksége, amelyet a Windows-partíció zsugorításával hozol létre. Az Omarchy oldala pontosan ugyanúgy titkosított, mint egy teljes meghajtós telepítés esetén, LUKS használatával, ami a szabványos Linux-lemeztitkosítás.

Az egész négy lépésből áll:

1. Kapcsold ki a [BitLocker](#bitlocker) szolgáltatást Windowsban, ha be van kapcsolva.
2. [Szabadíts fel helyet](#making-space-on-windows) a Windows-partíció zsugorításával.
3. [Telepítsd az Omarchyt](#installing-omarchy) a szabad területre.
4. [Indításkor válaszd ki az operációs rendszeredet](#choosing-your-os-at-boot).

Mielőtt elkezdenéd, készíts biztonsági másolatot mindenről, amit nem engedhetsz meg magadnak, hogy elveszíts. A partíciók átméretezése rutinfeladat, de ettől még műtétet hajtasz végre a meghajtódon.

## BitLocker

A BitLocker a Windows lemeztitkosítása, és az Omarchy telepítője leáll, ha a lemez még mindig ezt használja. Ezért először kapcsold ki:

1. Windowsban kapcsold ki a BitLockert azon a lemezen lévő minden meghajtónál a **Control Panel > BitLocker Drive Encryption** felületen, vagy kapcsold ki a **Settings > Privacy & security > Device encryption** beállítást.
2. Várd meg, amíg befejeződik a visszafejtés, mielőtt zsugorítanád a kötetet.

A BitLocker felfüggesztése itt nem elég. (A felfüggesztés az, amit a [Secure Boot beállítása](49-security.md#windows-and-bitlocker) előtt teszel, ami egy másik feladat.)

![Windows Settings kikapcsolt Device encryption beállítással](images/dual-boot-7.webp)

## Hely felszabadítása Windowsban

1. Írd be a Start menübe a `disk management` kifejezést, és válaszd a **Create and format hard disk partitions** lehetőséget.

   ![A Windows Start menüjében a „disk management” kifejezésre keresve](images/dual-boot-1.webp)

2. Kattints a jobb gombbal a Windows-partícióra, és válaszd a **Shrink Volume** lehetőséget.

   ![Jobb kattintás a C: partícióra a Disk Management felületen és a Shrink Volume kiválasztása](images/dual-boot-2.webp)

3. Add meg, mennyivel szeretnéd zsugorítani a kötetet. Ez lesz a későbbi Omarchy-telepítésed mérete, a rendszerindító partícióját is beleértve.

   ![A zsugorítási párbeszédablak, amelyben 51200 MB szerepel a zsugorítás mértékeként](images/dual-boot-3.webp)

Ha kész vagy, valami ilyesmit kell látnod, ahol ebben a példában az 50GB-os szakasz az a hely, ahová az Omarchy települ majd.

![A Disk Management 50 GB hozzárendeletlen területet mutat a C: partíció után](images/dual-boot-4.webp)

## Az Omarchy telepítése

Indítsd el a rendszert az Omarchy USB-meghajtóról, és haladj végig a telepítőn [Az Omarchy telepítése](02-getting-started.md) leírása szerint. Az egyetlen különbség azután jön, hogy kiválasztottad a lemezedet: megjelenik a **Free space install** lehetőség. Válaszd ezt, hogy a telepítő ne törölje a teljes lemezt.

![A telepítő a „Free space install (alongside existing data)” lehetőség kiválasztásával](images/dual-boot-5.webp)

Ellenőrizd, hogy minden rendben néz-e ki, és várd meg, amíg a telepítés a szokásos módon befejeződik.

![A telepítő megerősítést kér az Omarchy 50 GB szabad területre telepítéséhez](images/dual-boot-6.webp)

## Az operációs rendszer kiválasztása indításkor

Az, hogyan választasz az Omarchy és a Windows között, a rendszerbetöltődtől függ, attól a kis programtól, amely elindítja az operációs rendszert. Futtasd az `omarchy boot backend` parancsot, hogy megtudd, melyik van neked:

| Amit kiír | Hogyan jutsz el a Windows rendszerhez |
| --- | --- |
| `systemd-boot` | A Windows magától megjelenik a rendszerindító menüben. Ha a menü nem jelenik meg, tartsd lenyomva a `Space` billentyűt a számítógép indulása közben. Ha a Windows nem szerepel a listában, ehelyett válaszd a Windows Boot Manager elemet a számítógép saját rendszerindító menüjéből. |
| `limine` | Futtasd a `limine-scan` parancsot, hogy hozzáadd a Windowst a menühöz. Nyomj meg egy billentyűt, amint a Limine elindul, hogy megnyisd a menüt. |

## A BitLocker visszakapcsolása

Ha később visszakapcsolod a BitLockert, a Windowst a számítógép saját rendszerindító menüjéből indítsd el, ne az Omarchy menüjéből. Ha az Omarchy menüjéből indítod, a Windows a BitLocker helyreállítási kulcsát fogja kérni.

És ha utána állítod be a Secure Boot funkciót, előtte [függeszd fel a BitLockert](49-security.md#windows-and-bitlocker).

## A Windows újratelepítése

Ha ez a számítógép Windows rendszerrel érkezett, a termékkulcsa a firmware-ben tárolódik. Futtasd az `omarchy windows key` parancsot a kiírásához, így újra aktiválhatod a Windowst, ha valaha újratelepíted ezen a gépen.
