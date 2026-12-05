# Instalace dual boot

Omarchy můžete nainstalovat na jeden oddíl vedle Windows nebo jiných instalací.

Tato metoda instalace oddíl stále šifruje pomocí LUKS, takže se fakticky neliší od instalace na celý disk a jednoduše vyžaduje, aby bylo na disku k dispozici volné místo.

## Uvolnění místa ve Windows

Chcete-li instalovat vedle Windows, napište do nabídky Start `disk management` a vyberte možnost **Vytvořit a formátovat oddíly pevného disku**.

 ![dual-boot-1](images/dual-boot-1.webp)

Pokud Windows používá BitLocker, nejprve ho [vypněte](#bitlocker). Pak klikněte pravým tlačítkem na oddíl a zvolte **Zmenšit svazek**.

![dual-boot-2](images/dual-boot-2.webp)

 Zadejte velikost, o kterou chcete svazek zmenšit. Upozorňujeme, že to bude velikost vaší budoucí instalace Omarchy včetně spouštěcího oddílu.

 ![dual-boot-3](images/dual-boot-3.webp)

Až budete hotovi, měli byste vidět něco jako toto, kde je v tomto příkladu úsek o velikosti 50 GB místem, kam nainstalujeme Omarchy.

 ![dual-boot-4](images/dual-boot-4.webp)

## Instalace Omarchy

Proces instalace Omarchy je fakticky stejný jako obvykle. Poté, co vyberete svůj disk, dostanete možnost **Free space install**. Vyberte tuto možnost, abyste zabránili vymazání celého disku.

 ![dual-boot-5](images/dual-boot-5.webp)

Potvrďte, že vše vypadá dobře, a počkejte, až instalace jako obvykle skončí.
 ![dual-boot-6](images/dual-boot-6.webp)

## Výběr operačního systému při spuštění

Spusťte `omarchy-boot-backend`, abyste zjistili, kterou spouštěcí nabídku máte:

- **`systemd-boot`:** Windows se v nabídce zobrazí samo. Pokud se nabídka nezobrazí, podržte při spouštění počítače `Space`. Pokud Windows není v seznamu, vyberte místo toho Windows Boot Manager z vlastní spouštěcí nabídky vašeho počítače.
- **`limine`:** Spusťte `limine-scan`, abyste Windows přidali do nabídky. Jakmile se Limine spustí, stiskněte libovolnou klávesu pro otevření nabídky.

## BitLocker

Instalační program se zastaví, pokud disk stále používá BitLocker. Ve Windows vypněte BitLocker pro každou jednotku na daném disku v **Ovládací panely > Šifrování jednotek BitLocker** nebo vypněte **Nastavení > Soukromí a zabezpečení > Šifrování zařízení**. Než budete zmenšovat svazek, počkejte, dokud nebude dešifrování dokončeno. Pozastavit BitLocker nestačí.

 ![dual-boot-7](images/dual-boot-7.webp)

Pokud BitLocker později znovu zapnete, spouštějte Windows z vlastní spouštěcí nabídky vašeho počítače, nikoli z nabídky Omarchy. Při spuštění z nabídky Omarchy Windows požádá o svůj obnovovací klíč BitLocker. A před nastavením Secure Boot [pozastavte BitLocker](48-security.md#windows-and-bitlocker).

## Přeinstalace Windows

Pokud byl tento počítač dodán s Windows, je jeho produktový klíč uložen ve firmwaru. Spusťte `omarchy windows key` pro jeho vypsání, abyste mohli Windows znovu aktivovat, pokud je na tomto počítači někdy přeinstalujete.
