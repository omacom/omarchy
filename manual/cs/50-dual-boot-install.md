# Instalace v dual bootu

Omarchy můžete nainstalovat na jeden oddíl vedle Windows nebo jiných instalací.

Tato metoda instalace ve výchozím nastavení stále používá šifrování LUKS pro daný oddíl, takže se v podstatě nijak neliší od instalace na celý disk a jednoduše vyžaduje, aby bylo na disku k dispozici volné místo.

## Uvolnění místa ve Windows

Pokud chcete instalaci provést vedle Windows, napište do nabídky Start `disk management` a vyberte možnost **Vytvořit a formátovat oddíly pevného disku**.

 ![dual-boot-1](images/dual-boot-1.webp)

Najděte příslušný oddíl, klikněte na něj pravým tlačítkem a zvolte **Zmenšit svazek**.

![dual-boot-2](images/dual-boot-2.webp)

 Zadejte velikost, o kterou chcete svazek zmenšit. Upozorňujeme, že to bude velikost vaší budoucí instalace Omarchy včetně zaváděcího oddílu.

 ![dual-boot-3](images/dual-boot-3.webp)

Po dokončení byste měli vidět něco jako toto, kde je oddíl o velikosti 50GB v tomto příkladu místem, kam nainstalujeme Omarchy.

 ![dual-boot-4](images/dual-boot-4.webp)

## Instalace Omarchy

Proces instalace Omarchy je v podstatě stejný jako obvykle. Po výběru disku dostanete možnost **Instalace do volného místa**. Vyberte tuto možnost, abyste zabránili vymazání celého disku.

 ![dual-boot-5](images/dual-boot-5.webp)

Zkontrolujte, zda vše vypadá dobře, a počkejte, až se instalace jako obvykle dokončí.
 ![dual-boot-6](images/dual-boot-6.webp)

## Přidání dalších instalací do zavaděče

Po dokončení instalace Omarchy si všimnete, že je nyní výchozím zavaděčem Limine. Pomocí něj můžete do Limine přidat také možnosti pro vaše další instalace, například Windows.

Chcete-li přidat další operační systémy, spusťte `limine-scan` a podle pokynů přidejte požadované položky do konfigurace Limine. Zaváděcí nabídka zůstává ve výchozím nastavení skrytá a po jedné sekundě spustí Omarchy. Chcete-li vybrat Windows nebo jinou položku, stiskněte libovolnou klávesu, jakmile se Limine spustí; po zobrazení nabídky vyberte položku pomocí kláves se šipkami a stiskněte Enter. Pokud se Omarchy spustí dříve, než stisknete klávesu, restartujte počítač a zkuste to znovu.

## Bitlocker

Je důležité si uvědomit, že tato metoda instalace není kompatibilní s nástrojem Bitlocker, protože šifruje celý disk, nejen oddíl. Pokud narazíte na chybu oznamující, že je Bitlocker povolen, nabootujte do Windows, přejděte do **Nastavení -> Soukromí a zabezpečení -> Šifrování zařízení** a Bitlocker vypněte. Dešifrování disku může nějakou dobu trvat.

 ![dual-boot-7](images/dual-boot-7.webp)

## Přeinstalace Windows

Pokud byl tento počítač dodán s Windows, je jeho produktový klíč uložen ve firmwaru. Spuštěním příkazu `omarchy windows key` jej zobrazíte, abyste mohli Windows znovu aktivovat, pokud je někdy na tomto počítači přeinstalujete.
