# Dual boot s Windows

Omarchy můžete nainstalovat vedle Windows (nebo jiného OS) na stejný disk a při spuštění počítače si mezi nimi vybírat. Omarchy potřebuje jen nepřidělené místo, které vytvoříte zmenšením Windows. Část s Omarchy je šifrovaná úplně stejně jako při instalaci na celý disk, pomocí LUKS, standardního linuxového šifrování disku.

Celé to má čtyři kroky:

1. Vypněte ve Windows [BitLocker](#bitlocker), pokud je zapnutý.
2. [Uvolněte místo](#making-space-on-windows) zmenšením oddílu Windows.
3. [Nainstalujte Omarchy](#installing-omarchy) do volného místa.
4. [Vyberte si OS](#choosing-your-os-at-boot) při spouštění.

Než začnete, zálohujte si vše, o co si nemůžete dovolit přijít. Změna velikosti oddílů je rutinní záležitost, ale pořád je to operace na vašem disku.

## BitLocker

BitLocker je šifrování disku ve Windows a instalační program Omarchy se zastaví, pokud ho disk stále používá. Proto ho nejdřív vypněte:

1. Ve Windows vypněte BitLocker pro každou jednotku na tom disku v **Ovládací panely > Šifrování jednotek BitLocker**, nebo vypněte **Nastavení > Soukromí a zabezpečení > Šifrování zařízení**.
2. Než budete svazek zmenšovat, počkejte, dokud neskončí dešifrování.

Pozastavení BitLockeru tady nestačí. (Pozastavení je to, co uděláte před [nastavením Secure Boot](49-security.md#windows-and-bitlocker), a to je jiná práce.)

![Nastavení Windows s vypnutým šifrováním zařízení](images/dual-boot-7.webp)

## Uvolnění místa ve Windows

1. Do nabídky Start napište `disk management` a vyberte možnost **Vytvořit a formátovat oddíly pevného disku**.

   ![Vyhledávání „disk management“ v nabídce Start ve Windows](images/dual-boot-1.webp)

2. Klikněte pravým tlačítkem na oddíl Windows a zvolte **Zmenšit svazek**.

   ![Kliknutí pravým tlačítkem na oddíl C: ve Správě disků a volba Zmenšit svazek](images/dual-boot-2.webp)

3. Zadejte, o kolik chcete svazek zmenšit. To bude velikost vaší budoucí instalace Omarchy včetně jejího spouštěcího oddílu.

   ![Dialog pro zmenšení s hodnotou 51200 MB zadanou jako velikost zmenšení](images/dual-boot-3.webp)

Až budete hotovi, měli byste vidět něco takového, kde je v tomto příkladu část o velikosti 50 GB místem, kam se Omarchy nainstaluje.

![Správa disků zobrazující 50 GB nepřiděleného místa za oddílem C:](images/dual-boot-4.webp)

## Instalace Omarchy

Spusťte počítač z USB klíčenky Omarchy a projděte instalačním programem jako v [Instalace Omarchy](02-getting-started.md). Jediný rozdíl přijde poté, co vyberete disk: dostanete na výběr možnost **Free space install**. Vyberte ji, aby instalační program nesmazal celý disk.

![Instalační program s vybranou možností „Free space install (alongside existing data)“](images/dual-boot-5.webp)

Potvrďte, že vše vypadá dobře, a počkejte, než instalace jako obvykle doběhne.

![Instalační program žádající o potvrzení instalace Omarchy do 50 GB volného místa](images/dual-boot-6.webp)

## Výběr OS při spouštění

To, jak si vybíráte mezi Omarchy a Windows, závisí na vašem zavaděči, malém programu, který spouští operační systém. Spusťte `omarchy boot backend` a uvidíte, který máte:

| Co vypíše | Jak se dostat do Windows |
| --- | --- |
| `systemd-boot` | Windows se ve spouštěcí nabídce objeví samo. Pokud se nabídka neobjeví, držte při spouštění počítače `Space`. Pokud Windows v seznamu není, vyberte místo toho Windows Boot Manager z vlastní spouštěcí nabídky počítače. |
| `limine` | Spusťte `limine-scan`, čímž Windows přidáte do nabídky. Jakmile se Limine spustí, stiskněte libovolnou klávesu a nabídka se otevře. |

## Opětovné zapnutí BitLockeru

Pokud BitLocker později znovu zapnete, spouštějte Windows z vlastní spouštěcí nabídky počítače, ne z nabídky Omarchy. Když se Windows spustí z nabídky Omarchy, vyžádá si svůj obnovovací klíč BitLockeru.

A pokud budete poté nastavovat Secure Boot, [pozastavte předtím BitLocker](49-security.md#windows-and-bitlocker).

## Přeinstalace Windows

Pokud se tento počítač dodával s Windows, jeho produktový klíč je uložený ve firmwaru. Spusťte `omarchy windows key` a klíč se vypíše, abyste mohli Windows znovu aktivovat, pokud je na tomto počítači někdy přeinstalujete.
