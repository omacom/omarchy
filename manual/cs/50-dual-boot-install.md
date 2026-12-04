# Instalace v dual bootu

Omarchy můžete nainstalovat na jeden oddíl vedle Windows nebo jiných instalací.

Tato metoda instalace ve výchozím nastavení stále zahrnuje šifrování oddílu pomocí LUKS, takže se v praxi nijak neliší od instalace na celý disk a jednoduše vyžaduje, aby bylo na disku k dispozici volné místo.

## Uvolnění místa ve Windows

Chcete-li provést instalaci vedle Windows, zadejte do nabídky Start `disk management` a vyberte možnost **Vytvořit a formátovat oddíly na pevném disku**.

 ![dual-boot-1](images/dual-boot-1.webp)

Pokud Windows používají BitLocker, nejprve ho [vypněte](#bitlocker). Poté klikněte na oddíl pravým tlačítkem a zvolte **Zmenšit svazek**.

![dual-boot-2](images/dual-boot-2.webp)

 Zadejte velikost, o kterou chcete svazek zmenšit. Upozorňujeme, že to bude velikost vaší budoucí instalace Omarchy včetně spouštěcího oddílu.

 ![dual-boot-3](images/dual-boot-3.webp)

Po dokončení byste měli vidět něco podobného, kde 50GB část je v tomto příkladu místo, kam nainstalujeme Omarchy.

 ![dual-boot-4](images/dual-boot-4.webp)

## Instalace Omarchy

Proces instalace Omarchy je v praxi stejný jako obvykle. Po výběru disku dostanete možnost **Instalace do volného místa**. Vyberte tuto možnost, abyste zabránili vymazání celého disku.

 ![dual-boot-5](images/dual-boot-5.webp)

Zkontrolujte, zda vše vypadá dobře, a počkejte, až instalace jako obvykle skončí.
 ![dual-boot-6](images/dual-boot-6.webp)

## Výběr operačního systému při spouštění

Spuštěním `omarchy-boot-backend` zjistíte, jakou spouštěcí nabídku máte:

- **`systemd-boot`:** Windows se v nabídce zobrazí samy od sebe. Pokud se nabídka nezobrazí, podržte během spouštění počítače `Space`. Pokud Windows nejsou v seznamu, vyberte místo toho Windows Boot Manager z vlastní spouštěcí nabídky počítače.
- **`limine`:** Spuštěním `limine-scan` přidáte Windows do nabídky. Nabídku otevřete stisknutím libovolné klávesy hned, jakmile se Limine spustí.

## BitLocker

Instalační program se zastaví, pokud disk stále používá BitLocker. Ve Windows vypněte BitLocker pro každou jednotku na daném disku v **Ovládací panely > Šifrování jednotek BitLocker** nebo vypněte **Nastavení > Soukromí a zabezpečení > Šifrování zařízení**. Než svazek zmenšíte, počkejte, dokud se dešifrování nedokončí. Pozastavení BitLockeru nestačí.

 ![dual-boot-7](images/dual-boot-7.webp)

Pokud BitLocker později znovu zapnete, před nastavením Secure Boot ho [pozastavte](48-security.md#windows-and-bitlocker).

## Přeinstalace Windows

Pokud byl tento počítač dodán s Windows, je jeho produktový klíč uložen ve firmwaru. Spuštěním `omarchy windows key` ho vypíšete, abyste mohli Windows znovu aktivovat, pokud je na tomto počítači někdy přeinstalujete.
