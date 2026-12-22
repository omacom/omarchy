# Dual Boot s Windows

Můžete nainstalovat Omarchy vedle Windows (nebo jiného OS) na stejný disk a při spuštění počítače si mezi nimi vybírat. Omarchy potřebuje pouze nepřidělené místo, které vytvoříte zmenšením Windows. Strana s Omarchy je šifrovaná úplně stejně jako při instalaci na celý disk, pomocí LUKS, standardního linuxového šifrování disku.

Celý postup má čtyři kroky:

1. Vypněte ve Windows [BitLocker](#bitlocker), pokud je zapnutý.
2. [Vytvořte místo](#making-space-on-windows) zmenšením oddílu Windows.
3. [Nainstalujte Omarchy](#installing-omarchy) do volného místa.
4. [Vyberte si svůj OS](#choosing-your-os-at-boot) při spuštění.

Než začnete, zálohujte si vše, o co si nemůžete dovolit přijít. Změna velikosti oddílů je rutina, ale pořád je to operace na vašem disku.

## BitLocker

BitLocker je šifrování disku ve Windows a instalátor Omarchy se zastaví, pokud ho disk stále používá. Takže ho nejprve vypněte:

1. Ve Windows vypněte BitLocker pro každou jednotku na tomto disku v **Ovládací panely > Šifrování jednotky BitLocker** nebo vypněte **Nastavení > Soukromí a zabezpečení > Šifrování zařízení**.
2. Než svazek zmenšíte, počkejte, dokud nebude dešifrování hotové.

Pozastavení BitLockeru tady nestačí. (Pozastavení je to, co děláte před [nastavením Secure Boot](49-security.md#windows-and-bitlocker), což je jiná práce.)

![Nastavení Windows s vypnutým šifrováním zařízení](images/dual-boot-7.webp)

## Vytvoření místa ve Windows

1. Do nabídky Start napište `disk management` a vyberte možnost **Vytvořit a formátovat oddíly pevného disku**.

![Vyhledávání „disk management“ v nabídce Start ve Windows](images/dual-boot-1.webp)

2. Klikněte pravým tlačítkem na oddíl Windows a zvolte **Zmenšit svazek**.

![Kliknutí pravým tlačítkem na oddíl C: ve Správě disků a výběr Zmenšit svazek](images/dual-boot-2.webp)

3. Zadejte množství, o které chcete svazek zmenšit. To bude velikost vaší budoucí instalace Omarchy, včetně jejího spouštěcího oddílu.

![Dialog Zmenšit s hodnotou 51200 MB zadanou jako množství ke zmenšení](images/dual-boot-3.webp)

Když budete hotovi, měli byste vidět něco podobného, kde je 50GB sekce v tomto příkladu místem, kam se Omarchy nainstaluje.

![Správa disků zobrazující 50 GB nepřiděleného místa za oddílem C:](images/dual-boot-4.webp)

## Instalace Omarchy

Nabootujte z USB flash disku Omarchy a projděte instalátorem stejně jako v [Instalace Omarchy](02-getting-started.md). Jediný rozdíl přijde poté, co vyberete svůj disk: dostanete možnost **Free space install**. Vyberte ji, aby instalátor nesmazal celý disk.

![Instalátor s vybranou možností „Free space install (alongside existing data)“](images/dual-boot-5.webp)

Potvrďte, že vše vypadá dobře, a počkejte, až instalace jako obvykle doběhne.

![Instalátor žádající o potvrzení instalace Omarchy do 50 GB volného místa](images/dual-boot-6.webp)

## Výběr OS při spuštění

Jak si vyberete mezi Omarchy a Windows, závisí na vašem bootloaderu, malém programu, který spouští operační systém. Spusťte `omarchy boot backend`, abyste viděli, který máte:

| Co vypíše | Jak se dostat do Windows |
| --- | --- |
| `systemd-boot` | Windows se v spouštěcí nabídce objeví samo. Pokud se nabídka neobjeví, držte při spouštění počítače `Space`. Pokud Windows není v seznamu, vyberte místo toho Windows Boot Manager z vlastní spouštěcí nabídky počítače. |
| `limine` | Spuštěním `limine-scan` přidáte Windows do nabídky. Jakmile se Limine spustí, stiskněte libovolnou klávesu, aby se nabídka otevřela. |

## Opětovné zapnutí BitLockeru

Pokud BitLocker později znovu zapnete, spouštějte Windows z vlastní spouštěcí nabídky počítače, nikoli z nabídky Omarchy. Při spuštění z nabídky Omarchy Windows požádá o svůj obnovovací klíč BitLockeru.

A pokud poté nastavíte Secure Boot, předtím [pozastavte BitLocker](49-security.md#windows-and-bitlocker).

## Přeinstalace Windows

Pokud byl tento počítač dodán s Windows, jeho produktový klíč je uložený ve firmwaru. Spusťte `omarchy windows key`, který vám ho vytiskne, takže můžete Windows znovu aktivovat, pokud ho na tomto počítači někdy přeinstalujete.
