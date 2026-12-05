# Telepítés kettős rendszerindítással

Az Omarchy egyetlen partícióra is telepíthető a Windows vagy más telepítések mellé.

Ez a telepítési módszer továbbra is LUKS használatával titkosítja a partíciót, így gyakorlatilag semmiben sem különbözik a teljes meghajtóra történő telepítéstől, és egyszerűen csak szabad helyre van szükség hozzá a lemezen.

## Hely felszabadítása Windowsban

Ha a Windows mellé szeretné telepíteni, írja be a `disk management` kifejezést a Start menübe, és válassza a **Merevlemez-partíciók létrehozása és formázása** lehetőséget.

 ![dual-boot-1](images/dual-boot-1.webp)

Ha a Windows BitLockert használ, először [kapcsolja ki](#bitlocker). Ezután kattintson jobb gombbal a partícióra, és válassza a **Kötet zsugorítása** lehetőséget.

![dual-boot-2](images/dual-boot-2.webp)

 Adja meg, mekkora mérettel szeretné zsugorítani a kötetet. Vegye figyelembe, hogy ez lesz a jövőbeli Omarchy-telepítés mérete, a rendszerindító partíciót is beleértve.

 ![dual-boot-3](images/dual-boot-3.webp)

Ha végzett, valami ehhez hasonlót kell látnia, ahol ebben a példában az 50GB-os részre telepítjük majd az Omarchy-t.

 ![dual-boot-4](images/dual-boot-4.webp)

## Az Omarchy telepítése

Az Omarchy telepítési folyamata gyakorlatilag ugyanaz, mint normál esetben. Miután kiválasztotta a lemezt, megjelenik a **Telepítés szabad helyre** lehetőség. Válassza ezt a lehetőséget, hogy elkerülje a teljes lemez törlését.

 ![dual-boot-5](images/dual-boot-5.webp)

Ellenőrizze, hogy minden rendben van-e, és várja meg, amíg a telepítés a szokásos módon befejeződik.
 ![dual-boot-6](images/dual-boot-6.webp)

## Az operációs rendszer kiválasztása rendszerindításkor

Futtassa az `omarchy-boot-backend` parancsot, hogy megnézze, melyik rendszerindító menüvel rendelkezik:

- **`systemd-boot`:** A Windows magától megjelenik a menüben. Ha a menü nem jelenik meg, tartsa lenyomva a `Space` billentyűt a számítógép indulása közben. Ha a Windows nem szerepel a listában, helyette válassza a Windows Boot Manager lehetőséget a számítógép saját rendszerindító menüjéből.
- **`limine`:** Futtassa a `limine-scan` parancsot a Windows menühöz adásához. Nyomjon meg egy tetszőleges billentyűt, amint a Limine elindul, a menü megnyitásához.

## BitLocker

A telepítő leáll, ha a lemez továbbra is BitLockert használ. Windowsban kapcsolja ki a BitLockert az adott lemezen lévő minden meghajtón a **Vezérlőpult > BitLocker meghajtótitkosítás** alatt, vagy kapcsolja ki a **Gépház > Adatvédelem és biztonság > Eszköztitkosítás** lehetőséget. Várja meg, amíg a visszafejtés befejeződik, mielőtt zsugorítaná a kötetet. A BitLocker felfüggesztése nem elég.

 ![dual-boot-7](images/dual-boot-7.webp)

Ha később újra bekapcsolja a BitLockert, a Windowst a számítógép saját rendszerindító menüjéből indítsa, ne az Omarchy menüjéből. Az Omarchy menüjéből indítva a Windows elkéri a BitLocker helyreállítási kulcsát. A Secure Boot beállítása előtt pedig [függessze fel a BitLockert](48-security.md#windows-and-bitlocker).

## A Windows újratelepítése

Ha ez a számítógép Windowsszal érkezett, a termékkulcsa a firmware-ben van tárolva. Futtassa az `omarchy windows key` parancsot a kiíratásához, így újra aktiválhatja a Windowst, ha valaha újratelepíti ezen a gépen.
