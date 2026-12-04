# Kettős rendszerindítású telepítés

Az Omarchy egyetlen partícióra is telepíthető a Windows vagy más telepítések mellé.

Ez a telepítési módszer alapértelmezés szerint továbbra is LUKS titkosítást biztosít a partícióhoz, így gyakorlatilag semmiben nem különbözik a teljes meghajtós telepítéstől, és egyszerűen csak szabad helyre van szükség a lemezen.

## Hely felszabadítása Windows alatt

A Windows mellé történő telepítéshez írd be a `disk management` kifejezést a Start menübe, és válaszd a **Merevlemezpartíciók létrehozása és formázása** lehetőséget.

 ![dual-boot-1](images/dual-boot-1.webp)

Ha a Windows BitLockert használ, először [kapcsold ki](#bitlocker). Ezután kattints jobb gombbal a partícióra, és válaszd a **Kötet zsugorítása** lehetőséget.

![dual-boot-2](images/dual-boot-2.webp)

 Add meg, mennyivel szeretnéd zsugorítani a kötetet. Vedd figyelembe, hogy ez lesz a jövőbeli Omarchy telepítésed mérete, beleértve a rendszerindító partíciót is.

 ![dual-boot-3](images/dual-boot-3.webp)

Amikor elkészültél, valami ehhez hasonlót kell látnod, ahol ebben a példában az 50GB-os rész az, ahová az Omarchyt telepítjük.

 ![dual-boot-4](images/dual-boot-4.webp)

## Az Omarchy telepítése

Az Omarchy telepítési folyamata gyakorlatilag ugyanaz, mint normál esetben. Miután kiválasztottad a lemezt, megjelenik a **Telepítés szabad helyre** lehetőség. Válaszd ezt a lehetőséget, hogy elkerüld a teljes lemez törlését.

 ![dual-boot-5](images/dual-boot-5.webp)

Erősítsd meg, hogy minden rendben van, és várd meg, amíg a telepítés a szokásos módon befejeződik.
 ![dual-boot-6](images/dual-boot-6.webp)

## Az operációs rendszer kiválasztása rendszerindításkor

Futtasd az `omarchy-boot-backend` parancsot, hogy megnézd, melyik rendszerindító menüd van:

- **`systemd-boot`:** A Windows magától megjelenik a menüben. Ha a menü nem jelenik meg, tartsd nyomva a `Space` billentyűt a számítógép indulása közben. Ha a Windows nem szerepel a listában, helyette válaszd a Windows Boot Manager lehetőséget a számítógép saját rendszerindító menüjéből.
- **`limine`:** Futtasd a `limine-scan` parancsot a Windows hozzáadásához a menühöz. Nyomj meg bármilyen billentyűt, amint a Limine elindul, a menü megnyitásához.

## BitLocker

A telepítő leáll, ha a lemez még mindig BitLockert használ. Windows alatt kapcsold ki a BitLockert az adott lemezen lévő minden meghajtónál a **Vezérlőpult > BitLocker meghajtótitkosítás** felületen, vagy kapcsold ki a **Beállítások > Adatvédelem és biztonság > Eszköztitkosítás** lehetőséget. Várd meg, amíg befejeződik a visszafejtés, mielőtt zsugorítod a kötetet. A BitLocker felfüggesztése nem elég.

 ![dual-boot-7](images/dual-boot-7.webp)

Ha később visszakapcsolod a BitLockert, [függeszd fel](48-security.md#windows-and-bitlocker) a Secure Boot beállítása előtt.

## A Windows újratelepítése

Ha ez a számítógép Windowsszal érkezett, a termékkulcsa a firmware-ben van tárolva. Futtasd az `omarchy windows key` parancsot a kiírásához, így újra aktiválhatod a Windowst, ha valaha újratelepíted ezen a gépen.
